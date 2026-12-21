TARGET := iphone:clang:7.0:9.0
INSTALL_TARGET_PROCESSES = akd itunesstored
ARCHS = armv7 armv7s arm64


include $(THEOS)/makefiles/common.mk

TWEAK_NAME = GSAConnectionPatch

GSAConnectionPatch_FILES = Tweak.x
GSAConnectionPatch_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
