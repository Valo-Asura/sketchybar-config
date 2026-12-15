#include <CoreFoundation/CoreFoundation.h>
#include <CoreGraphics/CoreGraphics.h>
#include <lauxlib.h>
#include "event_providers/sketchybar.h"

// Share SbarLua's main run loop so the timer ends with the configuration.
// Poll the pointer, not keyboard or general mouse activity: only rail hover and
// a Space change restart the timeout. The short poll interval keeps reveal fast.
static double timeout, railWidth, inset, edgeWidth;
static CFAbsoluteTime hideAt;
static bool hidden, hovering;

static CGPoint pointerPosition(void) {
    CGEventRef event = CGEventCreate(NULL);
    if (!event) return CGPointZero;
    CGPoint point = CGEventGetLocation(event);
    CFRelease(event);
    return point;
}

static bool overRail(CGPoint point) {
    CGDirectDisplayID display;
    uint32_t count = 0;
    if (CGGetDisplaysWithPoint(point, 1, &display, &count) != kCGErrorSuccess || !count)
        return false;

    CGRect bounds = CGDisplayBounds(display);
    // While hidden, watch only the 8-point edge exposed beside the app windows.
    double width = hidden ? edgeWidth : railWidth;
    return point.x < CGRectGetMinX(bounds) + width &&
           point.y >= CGRectGetMinY(bounds) + inset &&
           point.y < CGRectGetMaxY(bounds) - inset;
}

static void reveal(void) {
    if (hidden) sketchybar("--bar hidden=off --trigger rail_visibility HIDDEN=off");
    hidden = false;
    hideAt = CFAbsoluteTimeGetCurrent() + timeout;
}

static void checkRail(CFRunLoopTimerRef source, void *context) {
    bool inside = overRail(pointerPosition());
    if (inside != hovering) {
        hovering = inside;
        // Reveal on entry and start a fresh 8-second countdown on exit.
        reveal();
    }
    if (!hovering && !hidden && CFAbsoluteTimeGetCurrent() >= hideAt) {
        hidden = true;
        sketchybar("--bar hidden=on --trigger rail_visibility HIDDEN=on");
    }
}

static int workspaceChanged(lua_State *state) {
    reveal();
    return 0;
}

int start_autohide(lua_State *state) {
    timeout = luaL_checknumber(state, 1);
    railWidth = luaL_checknumber(state, 2);
    inset = luaL_checknumber(state, 3);
    edgeWidth = luaL_checknumber(state, 4);
    reveal();
    CFRunLoopTimerRef timer = CFRunLoopTimerCreate(NULL, CFAbsoluteTimeGetCurrent(),
                                                 0.08, 0, 0, checkRail, NULL);
    CFRunLoopAddTimer(CFRunLoopGetMain(), timer, kCFRunLoopDefaultMode);
    CFRelease(timer);
    lua_pushcfunction(state, workspaceChanged);
    return 1;
}
