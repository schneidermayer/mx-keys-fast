APP := build/MX Gesture.app
INSTALLED := $(HOME)/Applications/MX Gesture.app
SIGN_IDENTITY ?= $(shell git config --get mxgesture.signIdentity || echo -)
VERSION := $(shell git describe --tags --long --match 'v[0-9]*' 2>/dev/null | sed -E 's/^v//; s/-g[0-9a-f]+$$//; s/-0$$//')

.PHONY: app install test stress

app: build/AppIcon.icns
	mkdir -p "$(APP)/Contents/MacOS" "$(APP)/Contents/Resources"
	cp Info.plist "$(APP)/Contents/"
ifneq ($(VERSION),)
	plutil -replace CFBundleShortVersionString -string "$(VERSION)" "$(APP)/Contents/Info.plist"
endif
	cp build/AppIcon.icns "$(APP)/Contents/Resources/"
	xcrun clang $(addprefix -arch ,$(ARCHS)) -fobjc-arc -fmodules -Wall -Wextra -Werror -Os -mmacosx-version-min=13.0 \
		-framework AppKit -framework ApplicationServices -framework IOKit -framework ServiceManagement \
		Sources/main.m Sources/Gesture.c -o "$(APP)/Contents/MacOS/MXGesture"
	codesign --force --sign "$(SIGN_IDENTITY)" --options runtime "$(APP)"

build/AppIcon.icns: Assets/AppIcon.png
	mkdir -p build/AppIcon.iconset
	@for size in 16 32 128 256; do \
		sips -z $$size $$size "$<" --out "build/AppIcon.iconset/icon_$${size}x$${size}.png" >/dev/null && \
		sips -z $$((size * 2)) $$((size * 2)) "$<" --out "build/AppIcon.iconset/icon_$${size}x$${size}@2x.png" >/dev/null || exit 1; \
	done
	cp "$<" build/AppIcon.iconset/icon_512x512.png
	iconutil --convert icns --output "$@" build/AppIcon.iconset

install: app
	@requirement=$$(codesign -d -r- "$(INSTALLED)" 2>&1 | sed -n 's/^designated => //p'); \
	if [ -n "$$requirement" ]; then \
		codesign --verify -R="$$requirement" "$(APP)" || { \
			echo "Signing identity changed. Check mxgesture.signIdentity before replacing the installed app."; \
			exit 1; \
		}; \
	fi
	@if pgrep -x MXGesture >/dev/null 2>&1; then \
		osascript -e 'tell application id "com.inndevs.mx-gesture" to quit' >/dev/null 2>&1 || true; \
		for i in $$(seq 25); do pgrep -x MXGesture >/dev/null 2>&1 || break; sleep 0.2; done; \
	fi
	@if pgrep -x MXGesture >/dev/null 2>&1; then pkill -x MXGesture || true; sleep 0.3; fi
	mkdir -p "$(HOME)/Applications"
	rm -rf "$(INSTALLED)"
	ditto "$(APP)" "$(INSTALLED)"
	codesign --verify --strict "$(INSTALLED)"
	open -g -a "$(INSTALLED)" --args --background

test:
	mkdir -p build
	xcrun clang -Wall -Wextra -Werror -I Sources Sources/Gesture.c Tests/GestureTest.c -o build/gesture-test
	./build/gesture-test

stress:
	mkdir -p build
	xcrun clang -O2 -Wall -Wextra -Werror -I Sources Sources/Gesture.c Tests/GestureStress.c -o build/gesture-stress
	./build/gesture-stress
