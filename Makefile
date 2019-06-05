TOP?=../xamarin-macios
include $(TOP)/Make.config

XCODE_OLD=/Applications/Xcode102.app
XCODE_NEW=/Applications/Xcode11-beta1.app

BRANCH?=$(PACKAGE_HEAD_BRANCH)
WIKI=.
SUFFIX=beta1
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
	CFOpenDirectory			\
	ColorSync				\
	CoreMediaIO				\
	CryptoTokenKit			\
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
	ImageCaptureCore		\
	Ink						\
	JavaNativeFoundation	\
	JavaRuntimeSupport		\
	Kerberos				\
	Kernel					\
	LangAnalysis			\
	LatentSemanticMapping	\
	Metadata				\
	NavigationServices		\
	NetFS					\
	NetworkingDriverKit		\
	OSServices				\
	PCSC					\
	Python					\
	QD						\
	Ruby					\
	Scripting				\
	SearchKit				\
	SecurityFoundation		\
	SecurityInterface		\
	ServiceManagement		\
	SharedFileList			\
	ScreenSaver				\
	SyncServices			\
	Tk						\
	TWAIN					\
	USBDriverKit			\
	USBSerialDriverKit		\
	vecLib					\
	VideoDecodeAcceleration	\
	vmnet					\

# unique name: {xcode}/{beta}/{platform}/{framework}-{platform}-{xcode}-{beta}.md

diff:
	./pre csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/iOS
	./pre csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ $(DIFF_DIR)/macOS
	./pre csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/tvOS
	./pre csharp xcode-diff.csharp $(XCODE_OLD)/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/watchOS

all:
	csharp update.csharp $(BRANCH)
	for fx in $(UNSUPPORTED_FRAMEWORKS); do \
		find $(BRANCH) -name $$fx* -delete;	\
	done
