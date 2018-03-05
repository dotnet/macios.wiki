TOP=../xamarin-macios
include $(TOP)/Make.config

XCODE_OLD=/Applications/Xcode93-beta3.app
XCODE_NEW=/Applications/Xcode93-beta4.app

BRANCH?=$(PACKAGE_HEAD_BRANCH)
WIKI=.
SUFFIX=beta4
DIFF_DIR=$(WIKI)/$(BRANCH)/$(SUFFIX)

# remove frameworks that we do not support (e.g. macOS) since bindings cannnot be done using the diffs
UNSUPPORTED_FRAMEWORKS =	\
	AudioVideoBridging		\
	Automator				\
	IOBluetooth				\
	IOKit					\
	Kernel					\
	ScreenSaver				\

# unique name: {xcode}/{beta}/{platform}/{framework}-{platform}-{xcode}-{beta}.md

diff:
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/iOS
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX$(OSX_SDK_VERSION).sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX$(OSX_SDK_VERSION).sdk/System/Library/Frameworks/ $(DIFF_DIR)/macOS
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/tvOS
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/watchOS

all:
	csharp update.csharp $(BRANCH)
	for fx in $(UNSUPPORTED_FRAMEWORKS); do \
		find $(BRANCH) -name $$fx* -delete;	\
	done
