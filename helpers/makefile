all: bin/autohide.so
	(cd event_providers && $(MAKE)) >/dev/null
	(cd menus && $(MAKE)) >/dev/null

# Lua-loadable helper for hover-driven visibility and the 8-second timer.
bin/autohide.so: autohide.c event_providers/sketchybar.h
	mkdir -p bin
	clang -O2 -Wall -bundle -undefined dynamic_lookup -I/opt/homebrew/include/lua \
		-framework CoreFoundation -framework CoreGraphics $< -o $@
