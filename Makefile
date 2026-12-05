APP_NAME := Spotlight Search
EXEC_NAME := SpotlightSearch
BUILD_DIR := build
BIN_PATH := $(BUILD_DIR)/$(EXEC_NAME)
APP_DIR := $(BUILD_DIR)/$(APP_NAME).app
CONTENTS_DIR := $(APP_DIR)/Contents

CC := clang
CFLAGS := -Wall -Wextra -O2
FRAMEWORKS := -framework ApplicationServices -framework CoreGraphics -framework CoreFoundation

.PHONY: all app clean install

all: app

$(BIN_PATH): main.c
	@mkdir -p "$(BUILD_DIR)"
	$(CC) $(CFLAGS) $< -o $@ $(FRAMEWORKS)

app: $(BIN_PATH) Info.plist resources/applet.icns
	@mkdir -p "$(CONTENTS_DIR)/MacOS" "$(CONTENTS_DIR)/Resources"
	cp "$(BIN_PATH)" "$(CONTENTS_DIR)/MacOS/$(EXEC_NAME)"
	cp Info.plist "$(CONTENTS_DIR)/Info.plist"
	printf 'APPLaplt' > "$(CONTENTS_DIR)/PkgInfo"
	cp resources/applet.icns "$(CONTENTS_DIR)/Resources/applet.icns"
	codesign --force --sign - "$(APP_DIR)"

install: app
	@mkdir -p "$(HOME)/Applications"
	rm -rf "$(HOME)/Applications/$(APP_NAME).app"
	cp -R "$(APP_DIR)" "$(HOME)/Applications/$(APP_NAME).app"

clean:
	rm -rf "$(BUILD_DIR)"
