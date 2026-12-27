# POP_SOT on Recomp-Framework (framework/, target win32): a 32-bit Windows game recompiled to native arm64 macOS.
#   make gen           translate orig.exe -> gen/*.c
#   make -j8 build     build build/POPSOT
#   make package       build/POPSOT.app
#   make runtime       compile the framework's runtime and src/ without the game (a quick check)
FW        = framework
BUILD     = build
GAME_EXE  = orig.exe
APP_NAME  = POPSOT
APP_DISPLAY = POP_SOT
BUNDLE_ID = com.example.pop-sot-recomp
GAME_SRC  = src/game.c
NATIVE    = native.txt
PATCHES   = patches.txt
PYTHON    = .venv/bin/python
export PATH := $(CURDIR)/.venv/bin:$(PATH)
# dxvk: the game's Direct3D 9 calls run on DXVK, for getting the game going; none: the project renders natively
D3D9_BACKEND = metal
WMV = 0
DISCOVER2 = 1
include $(FW)/win32/win32.mk

build: boot
package: app
.PHONY: build package
# make play:   compile what changed, then run the game
# make replay: translate the game again first (after editing patches.txt or native.txt)
play:
	$(MAKE) -s -j8 build
	$(BUILD)/$(APP_NAME) --image $(GAME_EXE)
replay:
	$(MAKE) -s gen
	$(MAKE) play
.PHONY: play replay
