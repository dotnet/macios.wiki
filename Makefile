TOP=../xamarin-macios
include $(TOP)/Make.config

#XCODE_OLD=/Applications/Xcode82.app
#XCODE_NEW=/Applications/Xcode83-beta1.app
XCODE_OLD=/Applications/Xcode83-beta1.app
XCODE_NEW=/Applications/Xcode83-beta2.app

MACOS_SDK_SUBVERSION=.4

WIKI=.
#SUFFIX=beta1
SUFFIX=beta2
DIFF_DIR=$(WIKI)/$(PACKAGE_HEAD_BRANCH)/$(SUFFIX)

# unique name: {xcode}/{beta}/{platform}/{framework}-{platform}-{xcode}-{beta}.md

diff:
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/iOS
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX$(OSX_SDK_VERSION).sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX$(OSX_SDK_VERSION).sdk/System/Library/Frameworks/ $(DIFF_DIR)/macOS
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/tvOS
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/watchOS

all:
	csharp update.csharp $(PACKAGE_HEAD_BRANCH)