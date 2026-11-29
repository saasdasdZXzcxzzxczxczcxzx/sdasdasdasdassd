# Sideload-friendly build: plain App Store-style app, no private entitlements.
# The ImGui menu renders inside the app's own window.
ARCHS := arm64
TARGET := iphone:clang:16.5:14.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME := ImGuiApp

ImGuiApp_FILES  = main.mm
ImGuiApp_FILES += ../sources/TSImGuiView.mm ../sources/TSEspView.mm
ImGuiApp_FILES += $(wildcard ../sources/imgui/*.cpp)
ImGuiApp_FILES += ../sources/imgui/backends/imgui_impl_metal.mm

ImGuiApp_CFLAGS += -fobjc-arc -DDISABLE_PATH_REDIRECTION
ImGuiApp_CFLAGS += -I../headers -I../sources -I../sources/imgui
ImGuiApp_CFLAGS += -include ../supports/hudapp-prefix.pch
ImGuiApp_CXXFLAGS += -std=c++14

ImGuiApp_FRAMEWORKS += UIKit CoreGraphics QuartzCore Metal MetalKit
ImGuiApp_CODESIGN_FLAGS = -S

include $(THEOS_MAKE_PATH)/application.mk
