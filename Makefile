TOP?=../xamarin-macios
include $(TOP)/Make.config

XCODE_OLD=/Applications/Xcode101-beta1.app
XCODE_NEW=/Applications/Xcode101-beta2.app

BRANCH?=$(PACKAGE_HEAD_BRANCH)
WIKI=.
SUFFIX=beta2
DIFF_DIR=$(WIKI)/$(BRANCH)/$(SUFFIX)

# remove frameworks that we do not support (e.g. macOS) since bindings cannnot be done using the diffs
UNSUPPORTED_FRAMEWORKS =	\
	AE						\
	AppKitScripting			\
	ATS						\
	AudioVideoBridging		\
	Automator				\
	CarbonCore				\
	CarbonSound				\
	ColorSync				\
	CoreMediaIO				\
	CryptoTokenKit			\
	HIServices				\
	HIToolbox				\
	Hypervisor				\
	ICADevices				\
	IOBluetooth				\
	IOKit					\
	ImageCaptureCore		\
	Ink						\
	Kerberos				\
	Kernel					\
	Metadata				\
	NavigationServices		\
	OSServices				\
	PCSC					\
	Ruby					\
	Scripting				\
	SecurityFoundation		\
	SecurityInterface		\
	ServiceManagement		\
	SharedFileList			\
	ScreenSaver				\
	TWAIN					\
	vecLib					\
	VideoDecodeAcceleration	\

# unique name: {xcode}/{beta}/{platform}/{framework}-{platform}-{xcode}-{beta}.md

diff:
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/iOS
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ $(DIFF_DIR)/macOS
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/tvOS
	csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/watchOS

all:
	csharp update.csharp $(BRANCH)
	for fx in $(UNSUPPORTED_FRAMEWORKS); do \
		find $(BRANCH) -name $$fx* -delete;	\
	done
