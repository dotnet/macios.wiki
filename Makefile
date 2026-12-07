# How to update the binding status with a new version of Xcode:
#
# 1. Update XCODE_OLD and XCODE_NEW (move XCODE_NEW to XCODE_OLD, and set XCODE_NEW to the new Xcode version - and yes, you need both installed locally).
# 2. Update BRANCH
# 3. Update SUFFIX (starts at b1, b2, ..., rc, etc.). You can always look at the git history to see how it's been done in the past.
# 4. Run:
#
#    make diff -j
#    make all -j
#
# 5. Commit and push all the new/updated files.
#
# How to update the binding status after binding a framework:
#
# 1. Read the instructions at the bottom of the binding status wiki page.
# 2. Follow said instructions.
# 3. Regenerate the bindings wiki page by running:
#
#    make all -j
#

XCODE_OLD?=/Applications/Xcode_27.3.0-beta2.app
XCODE_NEW?=/Applications/Xcode_27.3.0-rc.1.app

BRANCH?=xcode27.3
WIKI=.
SUFFIX?=rc1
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
	_ScreenCaptureKit_SwiftUI \
	_SpriteKit_SwiftUI		\
	_StoreKit_SwiftUI		\
	_SwiftUICore			\
	_WatchKit_SwiftUI		\
	AE						\
	AppMigrationKit         \
	AppKitScripting			\
	ATS						\
	AudioVideoBridging		\
	Automator				\
	CarbonCore				\
	CarbonSound				\
	CFOpenDirectory			\
	ClockKit                \
	ColorSync				\
	ComputeGraph			\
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
	MapKitSwiftBridge		\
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
	SwiftUICore				\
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

diff-iOS:
	@echo "Comparing iOS headers..."
	@dotnet run xcode-diff.cs -- $(XCODE_OLD)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/   $(XCODE_NEW)/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/   $(DIFF_DIR)/iOS   $(UNSUPPORTED_FRAMEWORKS)

diff-tvOS:
	@echo "Comparing tvOS headers..."
	@dotnet run xcode-diff.cs -- $(XCODE_OLD)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(XCODE_NEW)/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ $(DIFF_DIR)/tvOS  $(UNSUPPORTED_FRAMEWORKS)

diff-macOS:
	@echo "Comparing macOS headers..."
	@dotnet run xcode-diff.cs -- $(XCODE_OLD)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/       $(XCODE_NEW)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/       $(DIFF_DIR)/macOS $(UNSUPPORTED_FRAMEWORKS)

diff-MacCatalyst:
	@echo "Comparing Mac Catalyst headers..."
	@dotnet run xcode-diff.cs -- $(XCODE_OLD)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks $(XCODE_NEW)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ $(DIFF_DIR)/MacCatalyst $(UNSUPPORTED_FRAMEWORKS)

diff: diff-iOS diff-tvOS diff-macOS diff-MacCatalyst
	@echo "Completed"

# Simplify diffs:
# * Remove *.apinotes.
filterdiff:
	if ! /usr/bin/which -s filterdiff; then echo "You must install 'filterdiff': brew install patchutils"; exit 1; fi
	for md in $(DIFF_DIR)/*/*.md; do \
		echo "Filtering $$md..."; \
		filterdiff -x *.apinotes $$md > $$md.tmp; \
		mv $$md.tmp $$md; \
	done

all: | $(BRANCH)
	@dotnet run update.cs -- $(BRANCH)
	@for fx in $(UNSUPPORTED_FRAMEWORKS); do \
		find $(BRANCH) -name $$fx* -delete;	\
	done

$(BRANCH):
	mkdir -p "$(BRANCH)"
