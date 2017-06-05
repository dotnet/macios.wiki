#IOKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOInterruptAccounting.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOInterruptAccounting.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOInterruptAccounting.h	2016-09-29 21:21:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOInterruptAccounting.h	2017-05-20 22:00:26.000000000 -0400
@@ -29,6 +29,8 @@
 #ifndef __IOKIT_IOINTERRUPTACCOUNTING_H
 #define __IOKIT_IOINTERRUPTACCOUNTING_H
 
+#include <IOKit/IOReportTypes.h>
+
 /*
  * This header contains definitions that will be needed by userspace clients of the interrupt accounting
  * mechanisms.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h	2016-09-29 21:21:57.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h	2017-05-20 22:00:25.000000000 -0400
@@ -104,6 +104,7 @@
 #define kIOMatchedNotification		"IOServiceMatched"
 #define kIOFirstMatchNotification	"IOServiceFirstMatch"
 #define kIOTerminatedNotification	"IOServiceTerminate"
+#define kIOWillTerminateNotification	"IOServiceWillTerminate"
 
 // IOService interest notification types
 #define kIOGeneralInterest		"IOGeneralInterest"
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h	2016-09-27 22:25:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h	2017-05-19 18:30:02.000000000 -0400
@@ -167,6 +167,19 @@
 IONotificationPortGetMachPort(
 	IONotificationPortRef	notify );
 
+/*! @function IONotificationPortSetImportanceReceiver
+    @abstract Configure a notification port to be an importance receiver.
+    @discussion Sets the MACH_PORT_IMPORTANCE_RECEIVER attribute on the underlying mach port.
+                Importance-donating messages sent to a notification port with this
+                attribute enabled will boost the importance of the receiving process for the
+                duration of the notification handler.
+    @param notify The notification object.
+    @result A kern_return_t error code. */
+
+kern_return_t
+IONotificationPortSetImportanceReceiver(
+	IONotificationPortRef	notify );
+
 /*! @function IONotificationPortSetDispatchQueue
     @abstract Sets a dispatch queue to be used to listen for notifications.
     @discussion A notification object may deliver notifications to a dispatch client.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOReturn.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOReturn.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOReturn.h	2016-09-29 21:21:52.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOReturn.h	2017-05-20 22:00:33.000000000 -0400
@@ -52,19 +52,21 @@
 #define sub_iokit_firewire                err_sub(2)
 #define sub_iokit_block_storage           err_sub(4)
 #define sub_iokit_graphics                err_sub(5)
-#define sub_iokit_networking		  err_sub(6)
+#define sub_iokit_networking              err_sub(6)
 #define sub_iokit_bluetooth               err_sub(8)
 #define sub_iokit_pmu                     err_sub(9)
 #define sub_iokit_acpi                    err_sub(10)
 #define sub_iokit_smbus                   err_sub(11)
 #define sub_iokit_ahci                    err_sub(12)
 #define sub_iokit_powermanagement         err_sub(13)
-#define sub_iokit_hidsystem             err_sub(14)
+#define sub_iokit_hidsystem               err_sub(14)
 #define sub_iokit_scsi                    err_sub(16)
 #define sub_iokit_usbaudio                err_sub(17)
 //#define sub_iokit_pccard                err_sub(21)
 #define sub_iokit_thunderbolt             err_sub(29)
-#define sub_iokit_platform				  err_sub(0x2A)
+#define sub_iokit_graphics_acceleration	  err_sub(30)
+#define sub_iokit_keystore                err_sub(31)
+#define sub_iokit_platform                err_sub(0x2A)
 #define sub_iokit_audio_video             err_sub(0x45)
 #define sub_iokit_baseband                err_sub(0x80)
 #define sub_iokit_HDA                     err_sub(254)
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h	2017-05-20 22:00:25.000000000 -0400
@@ -176,7 +176,8 @@
     kIOWriteThruCache		= 2,
     kIOCopybackCache		= 3,
     kIOWriteCombineCache	= 4,
-    kIOCopybackInnerCache	= 5
+    kIOCopybackInnerCache	= 5,
+    kIOPostedWrite		= 6
 };
 
 // IOMemory mapping options
@@ -191,6 +192,7 @@
     kIOMapCopybackCache		= kIOCopybackCache      << kIOMapCacheShift,
     kIOMapWriteCombineCache	= kIOWriteCombineCache  << kIOMapCacheShift,
     kIOMapCopybackInnerCache	= kIOCopybackInnerCache << kIOMapCacheShift,
+    kIOMapPostedWrite		= kIOPostedWrite	<< kIOMapCacheShift,
 
     kIOMapUserOptionsMask	= 0x00000fff,
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioDefines.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioDefines.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioDefines.h	2016-09-29 21:48:50.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioDefines.h	2017-05-20 22:13:49.000000000 -0400
@@ -138,7 +138,9 @@
 
 #define kIOAudioEngineClockDomainKey				"IOAudioEngineClockDomain"
 
-#define kIOAudioEngineIsHiddenKey               "IOAudioEngineIsHidden"
+#define kIOAudioEngineIsHiddenKey                   "IOAudioEngineIsHidden"
+
+#define kIOAudioEngineOutputAutoRouteKey            "NoAutoRoute"
 /*!
  * @defined kIOAudioEngineFullChannelNamesKey
  * @abstract The key in the IORegistry for the IOAudioEngine's dictionary of fully constructed names for each channel keyed by the device channel
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioTypes.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioTypes.h	2016-09-29 21:48:50.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioTypes.h	2017-05-20 22:13:49.000000000 -0400
@@ -460,6 +460,9 @@
 };
 
 enum {
+#ifndef __OPEN_SOURCE__
+    kIOAudioBuiltInSystemClockDomain                = 0x737973,
+#endif
     kIOAudioNewClockDomain							= 0xffffffff
 };
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2017-03-03 20:03:33.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2017-05-20 22:10:27.000000000 -0400
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     46
+#define IOGRAPHICSTYPES_REV     52
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
@@ -275,6 +275,12 @@
 	kIOFBDisplayPortTrainingAttribute   = 'dpta',
 
     kIOFBDisplayState                   = 'dstt',
+
+    kIOFBVariableRefreshRate            = 'vrr?',
+
+    kIOFBLimitHDCPAttribute             = 'hdcp',
+
+    kIOFBStop                           = 'stop',
 };
 
 // <rdar://problem/29184178> IOGraphics: Implement display state attribute for deteriming display state post wake
@@ -379,6 +385,7 @@
  * @field verticalSyncConfig kIOSyncPositivePolarity for positive polarity vertical sync (0 for negative).
  * @field verticalSyncLevel Zero.
  * @field numLinks number of links to be used by a dual link timing, if zero, assume one link.
+ * @field verticalBlankingExtension maximum number of blanking extension lines that is available. (0 for none).
  * @field __reservedB Reserved set to zero.
  */
 
@@ -421,7 +428,9 @@
     UInt32      verticalSyncLevel;              // Future use (init to 0)
     UInt32      numLinks;
 
-    UInt32      __reservedB[7];                 // Init to 0
+    UInt32      verticalBlankingExtension;      // lines (AdaptiveSync: 0 for non-AdaptiveSync support)
+
+    UInt32      __reservedB[6];                 // Init to 0
 };
 typedef struct IODetailedTimingInformationV2 IODetailedTimingInformationV2;
 typedef struct IODetailedTimingInformationV2 IODetailedTimingInformation;
@@ -898,7 +907,8 @@
 enum {
     // connection types for IOServiceOpen
     kIOFBServerConnectType              = 0,
-    kIOFBSharedConnectType              = 1
+    kIOFBSharedConnectType              = 1,
+    kIOFBDiagnoseConnectType            = 2,
 };
 
 enum {
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h	2017-03-03 20:06:21.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h	2017-05-20 22:14:05.000000000 -0400
@@ -164,6 +164,7 @@
 #define kIOHIDElementValueLocationKey               "ValueLocation"
 #define kIOHIDElementDuplicateIndexKey              "DuplicateIndex"
 #define kIOHIDElementParentCollectionKey            "ParentCollection"
+#define kIOHIDElementVariableSizeKey                "VariableSize"
 
 #ifndef __ppc__
     #define kIOHIDElementVendorSpecificKey          "VendorSpecific"
@@ -420,33 +421,6 @@
 #define kIOHIDKeyboardEjectDelay            "EjectDelay"
 
 /*!
- @defined Press count tracking keys
- @abstract Keys used to set the parameters for press count tracking
- @discussion CFBoolean value for kIOHIDKeyboardPressCountTrackingEnabledKey is used to turn on the feature or turn it off
-    CFArray value for kIOHIDKeyboardPressCountUsagePairsKey stores 32bit CFNumbers (UsagePage<<16)|Usage designating the keyboard events to process
-    If kIOHIDKeyboardPressCountUsagePairsKey is not set, all keyboard events will be processed
-    kIOHIDKeyboardPressCountTriplePressTimeoutKey and kIOHIDKeybaordPressCountDoublePressTimeoutKey take CFNumberRef values
-    The numbers represent the timeout values for determining the value kIOHIDEventFieldKeyboardPressCount
-    kIOHIDKeyboardLongPressTimeoutKey value is used to determine the timeout for long presses
- */
-#define kIOHIDKeyboardPressCountTrackingEnabledKey      "PressCountTrackingEnabled"
-#define kIOHIDKeyboardPressCountUsagePairsKey           "PressCountUsagePairs"
-#define kIOHIDKeyboardPressCountTriplePressTimeoutKey   "PressCountTriplePressTimeout"
-#define kIOHIDKeyboardPressCountDoublePressTimeoutKey   "PressCountDoublePressTimeout"
-#define kIOHIDKeyboardLongPressTimeoutKey               "LongPressTimeout"
-
-/*!
- @defined Tap count tracking keys
- @abstract Keys used to set the parameters for tap count tracking
- @discussion CFBoolean value for kIOHIDBiometricTapTrackingEnabledKey is used to turn on the feature or turn it off
- kIOHIDBiometricDoubleTapTimeoutKey and kIOHIDBiometricTripleTapTimeoutKey take CFNumberRef values
- The numbers represent the timeout values for determining the value kIOHIDEventFieldBiometricTapCount
- */
-#define kIOHIDBiometricTapTrackingEnabledKey            "TapTrackingEnabled"
-#define kIOHIDBiometricDoubleTapTimeoutKey              "DoubleTapTimeout"
-#define kIOHIDBiometricTripleTapTimeoutKey              "TripleTapTimeout"
-
-/*!
     @defined kFnFunctionUsageMapKey
     @abstract top row key remapping for consumer usages
     @discussion string of comma separated uint64_t value representing (usagePage<<32) | usage pairs
@@ -468,7 +442,7 @@
 
 /*!
  @defined kIOHIDDeviceOpenedByEventSystemKey
- @abstract Property set when correcponding event service object opened by HID event system
+ @abstract Property set when corresponding event service object opened by HID event system
  @discussion boolean value
  
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDProperties.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDProperties.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDProperties.h	2016-10-05 23:59:49.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDProperties.h	2017-05-20 22:14:05.000000000 -0400
@@ -121,4 +121,11 @@
  */
 #define kIOHIDServiceKeyRepeatDelayKey              "HIDKeyRepeat"
 
+/*!
+ * @define      kIOHIDIdleTimeMicrosecondsKey
+ *
+ * @abstract    CFNumber containing the HID idle time in microseconds.
+ */
+#define kIOHIDIdleTimeMicrosecondsKey               "HIDIdleTimeMicroseconds"
+
 #endif /* IOHIDProperties_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2017-03-03 20:06:21.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2017-05-20 22:14:05.000000000 -0400
@@ -960,7 +960,8 @@
     kHIDUsage_Csmr_ALOnlineActivityBrowswer= 0x1C5, /* Selector */
     kHIDUsage_Csmr_ALResearchOrSearchBrowswer   = 0x1C6, /* Selector */
     kHIDUsage_Csmr_ALAudioPlayer= 0x1C7, /* Selector */
-    /* 0x1C8 - 0x1FF Reserved */
+    kHIDUsage_Csmr_ALNavigation = 0x1C8, /* Selector */
+    /* 0x1C9 - 0x1FF Reserved */
     kHIDUsage_Csmr_GenericGUIApplicationControls    = 0x200,    /* Named Array */
     kHIDUsage_Csmr_ACNew    = 0x201,    /* Selector */
     kHIDUsage_Csmr_ACOpen    = 0x202,    /* Selector */
@@ -1103,7 +1104,8 @@
     kHIDUsage_Csmr_ACDistributeH    = 0x29B,    /* Selector */
     kHIDUsage_Csmr_ACDistributeV    = 0x29C,    /* Selector */
     kHIDUsage_Csmr_ACKeyboardLayoutSelect   = 0x29D,    /* One-Shot Control */
-    /* 0x29E - 0xFFFF Reserved */
+    kHIDUsage_Csmr_ACNavigationGuidance     = 0x29E,    /* Selector */
+    /* 0x29F - 0xFFFF Reserved */
     kHIDUsage_Csmr_Reserved = 0xFFFF
 };
 
@@ -1574,7 +1576,8 @@
     kHIDUsage_PD_ChangedStatus = 0x03,            /* CA- Power Device Changed Status */
     kHIDUsage_PD_UPS = 0x04,                    /* CA- Uninterruptible Power Supply */
     kHIDUsage_PD_PowerSupply = 0x05,            /* CA- Power Supply */
-    /* Reserved 0x06 - 0x0F */
+    kHIDUsage_PD_PeripheralDevice = 0x06,       /* CA- Perpheral Device */
+    /* Reserved 0x07 - 0x0F */
     kHIDUsage_PD_BatterySystem = 0x10,            /* CP- Battery System power module */
     kHIDUsage_PD_BatterySystemID = 0x11,        /* SV IF- Battery System ID */
     kHIDUsage_PD_Battery = 0x12,                /* CP- Battery */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h	2017-03-03 20:06:21.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h	2017-05-20 22:14:05.000000000 -0400
@@ -262,12 +262,18 @@
 #endif /* !KERNEL */
 
 
-/*!
- @defined kIOHIDOpenedByEventSystem
- @abstract option passed to open for IOHIDInterface  if opened by IOHIDEventDriver
- */
+
 enum {
-    kIOHIDOpenedByEventSystem = 0x10000
+    /*!
+     @defined kIOHIDOpenedByEventSystem
+     @abstract option passed to open for IOHIDInterface  if opened by IOHIDEventDriver
+     */
+    kIOHIDOpenedByEventSystem       = 0x10000,
+    /*!
+     @defined kIOHIDOpenedByFastPathClient
+     @abstract option passed to open for IOHIDEventService if opened by fast path client
+     */
+    kIOHIDOpenedByFastPathClient    = 0x20000
 };
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/i2c/IOI2CInterface.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/i2c/IOI2CInterface.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/i2c/IOI2CInterface.h	2016-10-07 22:23:33.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/i2c/IOI2CInterface.h	2017-05-20 22:10:27.000000000 -0400
@@ -247,7 +247,7 @@
     IOReturn newUserClient( task_t              owningTask,
                             void *              security_id,
                             UInt32              type,
-                            IOUserClient **     handler );
+                            IOUserClient **     handler ) APPLE_KEXT_OVERRIDE;
 
     bool registerI2C( UInt64 id );
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPSKeys.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPSKeys.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPSKeys.h	2016-09-27 22:25:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPSKeys.h	2017-05-19 18:30:02.000000000 -0400
@@ -143,15 +143,20 @@
 
 /*!
  * @define      kIOPSLowWarnLevelKey 
+ * @abstract    Specifies the battery capacity percentage at which device is considered to be low on power.
+ *              Typically used to show initial warning to the user.
  *
- * @abstract    Key for the "Warning" UPS low power trigger-level. Default is 50%.
+ *              Holds a CFNumber, with possible values between 0-100.
 */
 #define kIOPSLowWarnLevelKey           "Low Warn Level"
 
 /*!
  * @define      kIOPSDeadWarnLevelKey 
+ * @abstract    Specifies the battery capacity percentage at which device is considered to be very low on power and
+ *              soon will not be functional. Typically used to show final warning to the user.
+ *
+ *              Holds a CFNumber, with possible values between 0-100.
  *
- * @abstract    Key for the "Shutdown System" low power trigger-level. Default is 20%.
  */
 #define kIOPSDeadWarnLevelKey          "Shutdown Level"
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h	2017-05-19 18:30:02.000000000 -0400
@@ -129,7 +129,7 @@
  * @abstract    C-string key for a notification of changes to the active power source.
  * @discussion  Use this notification to discover when the active power source changes from AC power (unlimited/wall power),
  *              to Battery Power or UPS Power (limited power). IOKit will not deliver this notification when a battery's
- *              time remaining changes, only when the active power source changes. This makes it a more effiicent
+ *              time remaining changes, only when the active power source changes. This makes it a more efficient
  *              choice for clients only interested in differentiating AC vs Battery.
  *
  *              See API <code>@link IOPSGetTimeRemainingEstimate @/link</code> to determine whether the active power source is
@@ -162,7 +162,7 @@
  * @define      kIOPSNotifyAnyPowerSource
  * @abstract    C-string key for a notification that of changes to any attribute of any IOPowerSource.
  * @discussion  Use notify(3) API to register for notifications.
- *              IOKit posts this notificatino more frequently than the other notifications, and thus uses more
+ *              IOKit posts this notification more frequently than the other notifications, and thus uses more
  *              energy to run your code. To conserve CPU cycles and battery life, please consider another notification 
  *              that also fits your needs. Please consider these instead:
  *                  <code>@link kIOPSNotifyPowerSource @/link</code>,
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h	2016-09-29 21:21:48.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h	2017-05-20 22:00:21.000000000 -0400
@@ -614,6 +614,26 @@
 #define kIOPMPSAdapterDetailsPMUConfigurationKey    "PMUConfiguration"
 #define kIOPMPSAdapterDetailsVoltage            "AdapterVoltage"
 
+// values for kIOPSPowerAdapterFamilyKey
+enum {
+    kIOPSFamilyCodeDisconnected     = 0,
+    kIOPSFamilyCodeUnsupported      = kIOReturnUnsupported,
+    kIOPSFamilyCodeFirewire     = iokit_family_err(sub_iokit_firewire, 0),
+    kIOPSFamilyCodeUSBHost      = iokit_family_err(sub_iokit_usb, 0),
+    kIOPSFamilyCodeUSBHostSuspended   = iokit_family_err(sub_iokit_usb, 1),
+    kIOPSFamilyCodeUSBDevice      = iokit_family_err(sub_iokit_usb, 2),
+    kIOPSFamilyCodeUSBAdapter     = iokit_family_err(sub_iokit_usb, 3),
+    kIOPSFamilyCodeUSBChargingPortDedicated = iokit_family_err(sub_iokit_usb, 4),
+    kIOPSFamilyCodeUSBChargingPortDownstream  = iokit_family_err(sub_iokit_usb, 5),
+    kIOPSFamilyCodeUSBChargingPort    = iokit_family_err(sub_iokit_usb, 6),
+    kIOPSFamilyCodeUSBUnknown     = iokit_family_err(sub_iokit_usb, 7),
+    kIOPSFamilyCodeAC       = iokit_family_err(sub_iokit_pmu, 0),
+    kIOPSFamilyCodeExternal     = iokit_family_err(sub_iokit_pmu, 1),
+    kIOPSFamilyCodeExternal2     = iokit_family_err(sub_iokit_pmu, 2),
+    kIOPSFamilyCodeExternal3     = iokit_family_err(sub_iokit_pmu, 3),
+    kIOPSFamilyCodeExternal4     = iokit_family_err(sub_iokit_pmu, 4),
+};
+
 // Battery's time remaining estimate is invalid this long (seconds) after a wake
 #define kIOPMPSInvalidWakeSecondsKey           "BatteryInvalidWakeSeconds"
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h	2016-10-07 22:27:01.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h	2017-05-07 01:58:02.000000000 -0400
@@ -646,6 +646,22 @@
     typedef struct IOUSBDeviceCapabilityBillboard		IOUSBDeviceCapabilityBillboard;
     typedef IOUSBDeviceCapabilityBillboard *			IOUSBDeviceCapabilityBillboardPtr;
 
+    /*!
+     @typedef IOUSBDeviceCapabilityBillboardAltMode
+     @discussion Device Capability Billboard Alternate mode
+     */
+    struct IOUSBDeviceCapabilityBillboardAltMode
+    {
+        uint8_t   bLength;
+        uint8_t   bDescriptorType;
+        uint8_t   bDevCapabilityType;
+        uint8_t   bIndex;
+        uint16_t  dwAlternateModeVdo;
+    };
+
+    typedef struct IOUSBDeviceCapabilityBillboardAltMode IOUSBDeviceCapabilityBillboardAltMode;
+    typedef IOUSBDeviceCapabilityBillboardAltMode *      IOUSBDeviceCapabilityBillboardAltModePtr;
+
 
 #pragma options align=reset
 	
@@ -1275,7 +1291,11 @@
     kUSBEndpointCountExceededNotificationType   = 7,
     kUSBUnsupportedNotificationType             = 8,
     kUSBHubCountExceededNotificationType        = 9,
-    kUSBTDMLowBatteryType                       = 10
+    kUSBTDMLowBatteryType                       = 10,
+    kUSBCTBNotEnoughPowerNotificationType       = 11,
+    kUSBCTBUnsupportedNotificationType          = 12,
+    kUSBCUnsupportedTBPortNotificationType      = 13,
+    kUSBCUnsupportedTBCableNotificationType     = 14
 };
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h	2016-10-07 22:27:01.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h	2017-05-07 01:58:02.000000000 -0400
@@ -145,11 +145,12 @@
 	 @discussion Used with decoding the Device Capability descriptor
 	 */
 	enum {
-		kUSBDeviceCapabilityWirelessUSB		= 1,
-		kUSBDeviceCapabilityUSB20Extension	= 2,
-		kUSBDeviceCapabilitySuperSpeedUSB	= 3,
-		kUSBDeviceCapabilityContainerID		= 4,
-        kUSBDeviceCapabilityBillboard       = 13
+		kUSBDeviceCapabilityWirelessUSB		 = 1,
+		kUSBDeviceCapabilityUSB20Extension	 = 2,
+		kUSBDeviceCapabilitySuperSpeedUSB	 = 3,
+		kUSBDeviceCapabilityContainerID		 = 4,
+        kUSBDeviceCapabilityBillboard        = 13,
+        kUSBDeviceCapabilityBillboardAltMode = 15
 };
 
     /*!
@@ -515,6 +516,15 @@
         kUSBBillboardAltModeConfigSuccess =   3
     };
 
+    /*!
+     @enum USB Device Billboard Capability AdditionalFailureInfo constants
+     @ A bit field signifying additional failure information
+     */
+    enum {
+        kUSBBillboardAdditinalInfoNoPower =   1,
+        kUSBBillboardAdditinalInfoNoUSBPD =   2
+    };
+
 	/*!
 	 @defineblock USB Descriptor and IORegistry constants
 	 @discussion 	Various constants used to describe the fields in the various USB Device Descriptors and IORegistry names used for some of those fields 

```