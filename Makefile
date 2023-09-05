TOP?=../xamarin-macios
include $(TOP)/Make.config

XCODE_OLD?=/Applications/Xcode_15.0.0-beta7.app
XCODE_NEW?=/Applications/Xcode_15.0.0-beta8.app

BRANCH?=xcode15.0
WIKI=.
SUFFIX?=b8
DIFF_DIR=$(WIKI)/$(BRANCH)/$(SUFFIX)

# remove frameworks that we do not support (e.g. macOS) since bindings cannnot be done using the diffs
UNSUPPORTED_FRAMEWORKS =	\
	_AuthenticationServices_SwiftUI \
	_AVKit_SwiftUI			\
	_ClockKit_SwiftUI		\
	_CoreData_CloudKit		\
	_CoreLocationUI_SwiftUI	\
	_DeviceDiscoveryUI_SwiftUI \
	_HomeKit_SwiftUI		\
	_QuickLook_SwiftUI		\
	_SceneKit_SwiftUI		\
	_SpriteKit_SwiftUI		\
	_StoreKit_SwiftUI		\
	_WatchKit_SwiftUI		\
	AE						\
	AppKitScripting			\
	ATS						\
	AudioVideoBridging		\
	Automator				\
	CarbonCore				\
	CarbonSound				\
	CFOpenDirectory			\
	ColorSync				\
	CoreMediaIO				\
	CryptoTokenKit			\
	DeveloperToolsSupport	\
	DictionaryServices		\
	DiskArbitration			\
	DiscRecording			\
	DiscRecordingUI			\
	DriverKit				\
	DVDPlayback				\
	ForceFeedback			\
	HIDDriverKit			\
	HIServices				\
	HIToolbox				\
	Hypervisor				\
	ICADevices				\
	IOBluetooth				\
	IOKit					\
	IOUSBHost				\
	ImageCaptureCore		\
	Ink						\
	JavaFrameEmbedding		\
	JavaNativeFoundation	\
	JavaRuntimeSupport		\
	JavaVM					\
	Kerberos				\
	Kernel					\
	LangAnalysis			\
	LatentSemanticMapping	\
	Metadata				\
	NavigationServices		\
	NetFS					\
	NetworkingDriverKit		\
	OSAKit					\
	OSServices				\
	ParavirtualizedGraphics	\
	PCIDriverKit			\
	PCSC					\
	PreferencePanes			\
	Python					\
	QD						\
	QuartzFilters			\
	Ruby					\
	Scripting				\
	SearchKit				\
	SecurityFoundation		\
	SecurityInterface		\
	ServiceManagement		\
	SharedFileList			\
	ScreenSaver				\
	SyncServices			\
	SystemExtensions		\
	Tk						\
	TWAIN					\
	USBDriverKit			\
	USBSerialDriverKit		\
	vecLib					\
	VideoDecodeAcceleration	\
	Virtualization			\
	vmnet					\
	XGBoostFramework		\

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
