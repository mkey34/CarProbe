TARGET := iphone:clang:latest:15.0
ARCHS = arm64e
INSTALL_TARGET_PROCESSES = CarPlay

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = CarProbe
CarProbe_FILES = Tweak.x
CarProbe_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
