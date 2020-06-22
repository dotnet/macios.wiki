#IOKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h	2020-03-05 01:39:47.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h	2020-06-13 21:16:56.000000000 -0400
@@ -110,6 +110,9 @@
 // Property is an array of strings containing CFBundleIdentifiers of service being opened
 #define kIODriverKitUserClientEntitlementsKey "com.apple.developer.driverkit.userclient-access"
 
+// Entitlement of a dext that allows any task to open one of its IOUserClients
+#define kIODriverKitUserClientEntitlementAllowAnyKey "com.apple.developer.driverkit.allow-any-userclient-access"
+
 // Other DriverKit entitlements
 #define kIODriverKitUSBTransportEntitlementKey "com.apple.developer.driverkit.transport.usb"
 #define kIODriverKitHIDTransportEntitlementKey "com.apple.developer.driverkit.transport.hid"
@@ -117,19 +120,32 @@
 #define kIODriverKitHIDFamilyEventServiceEntitlementKey "com.apple.developer.driverkit.family.hid.eventservice"
 #define kIODriverKitTransportBuiltinEntitlementKey "com.apple.developer.driverkit.builtin"
 
+// Entitlement required to read nvram root-only properties as non-root user
+#define kIONVRAMReadAccessKey           "com.apple.private.iokit.nvram-read-access"
+// Entitlement required to write nvram properties as non-root user
+#define kIONVRAMWriteAccessKey           "com.apple.private.iokit.nvram-write-access"
+// Entitlement required to set properties on the IOResources object as non-root user
+#define kIOResourcesSetPropertyKey       "com.apple.private.iokit.ioresources.setproperty"
+// Entitlement required to read/write to the system nvram region
+#define kIONVRAMSystemAllowKey           "com.apple.private.iokit.system-nvram-allow"
 
 // When possible, defer matching of this driver until kextd has started.
 #define kIOMatchDeferKey                                "IOMatchDefer"
 
+// Published after processor_start() has been called on all CPUs at boot time.
+#define kIOAllCPUInitializedKey                         "IOAllCPUInitialized"
+
 // IOService default user client class, for loadable user clients
 #define kIOUserClientClassKey           "IOUserClientClass"
 
 // key to find IOMappers
 #define kIOMapperIDKey                          "IOMapperID"
 
+
 #define kIOUserClientCrossEndianKey             "IOUserClientCrossEndian"
 #define kIOUserClientCrossEndianCompatibleKey   "IOUserClientCrossEndianCompatible"
 #define kIOUserClientSharedInstanceKey          "IOUserClientSharedInstance"
+#define kIOUserClientDefaultLockingKey                  "IOUserClientDefaultLocking"
 // diagnostic string describing the creating task
 #define kIOUserClientCreatorKey         "IOUserClientCreator"
 // the expected cdhash value of the userspace driver executable
@@ -157,6 +173,11 @@
 // IOService interest notification types
 #define kIOCFPlugInTypesKey             "IOCFPlugInTypes"
 
+#define kIOCompatibilityMatchKey            "IOCompatibilityMatch"
+#define kIOCompatibilityPropertiesKey   "IOCompatibilityProperties"
+#define kIOPathKey                                      "IOPath"
+
+
 // properties found in services that implement command pooling
 #define kIOCommandPoolSizeKey           "IOCommandPoolSize"             // (OSNumber)
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h	2020-06-13 21:16:55.000000000 -0400
@@ -44,11 +44,7 @@
 
 #ifndef NULL
 #if defined (__cplusplus)
-#if __cplusplus >= 201103L
-#define NULL nullptr
-#else
 #define NULL    0
-#endif
 #else
 #define NULL ((void *)0)
 #endif
@@ -83,8 +79,10 @@
 
 #if !defined(__arm__) && !defined(__i386__) && !(defined(__x86_64__) && !defined(KERNEL)) && !(defined(__arm64__) && !defined(__LP64__))
 typedef IOByteCount64           IOByteCount;
+#define PRIIOByteCount                  PRIu64
 #else
 typedef IOByteCount32           IOByteCount;
+#define PRIIOByteCount                  PRIu32
 #endif
 
 typedef IOVirtualAddress    IOLogicalAddress;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOUserServer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOUserServer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOUserServer.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOUserServer.h	2020-06-13 21:16:56.000000000 -0400
@@ -73,7 +73,7 @@
 	kern_return_t __result;
 	uint32_t      __pad;
 	uint64_t      flags;
-	char          classname[64];
+	char          classname[128];
 	uint64_t      methods[0];
 };
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioDefines.h	2020-03-05 01:21:13.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/audio/IOAudioDefines.h	2020-06-13 20:46:25.000000000 -0400
@@ -141,6 +141,22 @@
 #define kIOAudioEngineIsHiddenKey                   "IOAudioEngineIsHidden"
 
 #define kIOAudioEngineOutputAutoRouteKey            "NoAutoRoute"
+
+/*!
+* @defined kIOAudioEngineUseHiResSampleInterval
+* @abstract The key in the IORegistry to tell the HAL to use "Hi Resolution" sampleInterval values in performClientIO
+* @discussion The HAL has always passed two 32 bit values to the performClientIO trap. sampleIntervalHi is the upper
+*  32 bits and sampleIntervalLo the lower 32 bits of an AbsoluteTime representing the time between two consecutive audio
+ * samples on this Engine's running clock. This time is always very small, meaning that the upper 32 bits are always 0
+ * but the value is also rounded, meaning that there could be error in the amount of time, especially at higher sample rates
+ * where the value is pretty small (e.g. at a nominal rate of 768kHz, sampleInterval is 1302.0833 nanoseconds which will come
+ * into performClientIO as (0, 1302) thus losing some precision
+ * when kIOAudioEngineUseHiResSampleInterval is set, the HAL will send the sampleInterval as a 32.32 Fixed Point number.
+ * sampleIntervalHi will contain the integer part of the sampleInterval (1302) abd sampleIntervalLo will contain the fractional
+ * part encoded as a standard binary fixed point decimal
+*/
+#define kIOAudioEngineUseHiResSampleIntervalKey       "IOAudioEngineUseHiResSampleInterval"
+
 /*!
  * @defined kIOAudioEngineFullChannelNamesKey
  * @abstract The key in the IORegistry for the IOAudioEngine's dictionary of fully constructed names for each channel keyed by the device channel
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/firewire/IOFireWireFamilyCommon.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/firewire/IOFireWireFamilyCommon.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/firewire/IOFireWireFamilyCommon.h	2020-03-05 01:21:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/firewire/IOFireWireFamilyCommon.h	2020-06-06 06:02:09.000000000 -0400
@@ -348,6 +348,7 @@
 	kFWSpeedReserved		= 3,	// In all cases, 1394B Devices report this speed, 
 									// each port of the PHY could be different
 	
+	kFWSpeedReserved1		= 7,	// dummy value to silence a warning
 	kFWSpeedUnknownMask		= 0x80,	// If speed was reserved and we haven't probed it further
 	
 	kFWSpeedMaximum			= 0x7FFFFFFF,	
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/firewire/IOFireWireLib.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/firewire/IOFireWireLib.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/firewire/IOFireWireLib.h	2020-02-29 02:15:28.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/firewire/IOFireWireLib.h	2020-06-06 06:02:09.000000000 -0400
@@ -1537,7 +1537,7 @@
 								... ) ;
 
 	/*!
-		@function FireLog
+		@function FireLog	// DEPRECATED
 		@abstract Logs string to in-kernel debug buffer
         @param self The device interface to use.
 	*/
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h	2020-03-05 01:28:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h	2020-06-13 21:04:51.000000000 -0400
@@ -2,7 +2,7 @@
  *
  * @APPLE_LICENSE_HEADER_START@
  * 
- * Copyright (c) 1999-2003 Apple Computer, Inc.  All Rights Reserved.
+ * Copyright (c) 1999-2020 Apple Computer, Inc.  All Rights Reserved.
  * 
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
@@ -240,8 +240,8 @@
     to enqueue all events, relative or absolute, regardless of change.
 */
 enum {
-    kIOHIDQueueOptionsTypeNone     = 0x00,
-    kIOHIDQueueOptionsTypeEnqueueAll = 0x01
+    kIOHIDQueueOptionsTypeNone              = 0x00,
+    kIOHIDQueueOptionsTypeEnqueueAll        = 0x01
 };
 typedef uint32_t IOHIDQueueOptionsType;
 
@@ -251,11 +251,13 @@
   @constant kIOHIDStandardTypeANSI ANSI.
   @constant kIOHIDStandardTypeISO ISO.
   @constant kIOHIDStandardTypeJIS JIS.
+  @constant kIOHIDStandardTypeUnspecified.
 */
 enum {
-    kIOHIDStandardTypeANSI                = 0,
-    kIOHIDStandardTypeISO                 = 1,
-    kIOHIDStandardTypeJIS                 = 2
+    kIOHIDStandardTypeANSI                = 0x0,
+    kIOHIDStandardTypeISO                 = 0x1,
+    kIOHIDStandardTypeJIS                 = 0x2,
+    kIOHIDStandardTypeUnspecified         = 0xFFFFFFFF,
 };
 typedef uint32_t IOHIDStandardType;
 
@@ -368,6 +370,25 @@
 
 #define kIOHIDDigitizerSurfaceSwitchKey "DigitizerSurfaceSwitch"
 
+
+/*!
+     @defined    kIOHIDPointerAccelerationSupportKey
+     @abstract   Property to turn enable/disable acceleration of relative pointer events
+     @discussion A boolean value to enable devices that report movement precisely but using relative positions,
+                    if false the events from the device will not have acceleration applied to the event value calculation.
+                    If the key is not set then the device will have acceleration applied to it's events by default.
+ */
+#define kIOHIDPointerAccelerationSupportKey    "HIDSupportsPointerAcceleration"
+
+/*!
+     @defined    kIOHIDScrollAccelerationSupportKey
+     @abstract   Property to turn enable/disable acceleration of scroll events
+     @discussion A boolean value to enable devices that report scroll precisely but using relative positions,
+                    if false the events from the device will not have acceleration applied to the event value calculation.
+                    If the key is not set then the device will have acceleration applied to it's events by default.
+ */
+#define kIOHIDScrollAccelerationSupportKey     "HIDSupportsScrollAcceleration"
+
 __END_DECLS
 
 #endif /* !_IOKIT_HID_IOHIDKEYS_H_ */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2020-03-05 01:28:05.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2020-06-13 21:04:51.000000000 -0400
@@ -139,14 +139,20 @@
     kHIDUsage_GD_SystemMenuUp    = 0x8C,    /* Re-Trigger Control */
     kHIDUsage_GD_SystemMenuDown    = 0x8D,    /* Re-Trigger Control */
     /* 0x8E - 0x8F Reserved */
-    kHIDUsage_GD_DPadUp    = 0x90,    /* On/Off Control */
-    kHIDUsage_GD_DPadDown    = 0x91,    /* On/Off Control */
-    kHIDUsage_GD_DPadRight    = 0x92,    /* On/Off Control */
-    kHIDUsage_GD_DPadLeft    = 0x93,    /* On/Off Control */
-    kHIDUsage_GD_IndexTrigger    = 0x94,    /* On/Off Control */
-    kHIDUsage_GD_PalmTrigger    = 0x95,    /* On/Off Control */
-    kHIDUsage_GD_Thumbstick    = 0x96,    /* On/Off Control */
-    /* 0x94 - 0xFFFF Reserved */
+    kHIDUsage_GD_DPadUp    = 0x90,              /* On/Off Control */
+    kHIDUsage_GD_DPadDown    = 0x91,            /* On/Off Control */
+    kHIDUsage_GD_DPadRight    = 0x92,           /* On/Off Control */
+    kHIDUsage_GD_DPadLeft    = 0x93,            /* On/Off Control */
+    kHIDUsage_GD_IndexTrigger    = 0x94,        /* Momentary Control / Dynamic Value */
+    kHIDUsage_GD_PalmTrigger    = 0x95,         /* Momentary Control / Dynamic Value */
+    kHIDUsage_GD_Thumbstick    = 0x96,          /* Physical Collection */
+    kHIDUsage_GD_SFShift = 0x97,                /* Momentary Control */
+    kHIDUsage_GD_SFShiftLock = 0x98,            /* On/Off Control */
+    kHIDUsage_GD_SFShiftLockIndicator = 0x99,   /* Dynamic Value */
+    kHIDUsage_GD_SystemDismissNotification = 0x9A, /* One-Shot Control */
+    kHIDUsage_GD_DoNotDisturb  = 0x9B,          /* On/Off Control */
+    kHIDUsage_GD_DoNotDisburb  = kHIDUsage_GD_DoNotDisturb, /* DO NOT USE, TEMPORARY VALUE */
+    /* 0x9C - 0xFFFF Reserved */
     kHIDUsage_GD_Reserved = 0xFFFF
 };
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h	2020-02-29 02:06:54.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h	2020-06-14 23:56:14.000000000 -0400
@@ -47,7 +47,7 @@
 
 extern kern_return_t
 IOHIDSetCursorEnable( io_connect_t connect,
-	boolean_t enable );
+	boolean_t enable ) __attribute__((availability(macos,deprecated=10.16)));
 
 enum {
     // Options for IOHIDPostEvent()
@@ -57,6 +57,7 @@
     kIOHIDPostHIDManagerEvent       = 0x00000008
 };
 
+#define HIDPostEventDeprecatedMsg "Use CGSEventTap for posting HID events, IOHIDUserDevice for simulating HID device, IOPMAssertionDeclareUserActivity for reporting user activity"
 extern kern_return_t
 IOHIDPostEvent( io_connect_t        connect,
                 UInt32              eventType,
@@ -64,46 +65,45 @@
                 const NXEventData * eventData,
                 UInt32              eventDataVersion,
                 IOOptionBits        eventFlags,
-                IOOptionBits        options );
+                IOOptionBits        options ) __attribute__((availability(macos,deprecated=10.16,message=HIDPostEventDeprecatedMsg)));
 
 extern kern_return_t
-IOHIDSetMouseLocation( io_connect_t connect, int x, int y);
+IOHIDSetMouseLocation( io_connect_t connect, int x, int y)  __attribute__((availability(macos,deprecated=10.16)));
 
 extern kern_return_t
 IOHIDGetButtonEventNum( io_connect_t connect,
 	NXMouseButton button, int * eventNum ) __deprecated;
 
 extern kern_return_t
-IOHIDGetScrollAcceleration( io_connect_t handle, double * acceleration ) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA);
+IOHIDGetScrollAcceleration( io_connect_t handle, double * acceleration ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 
 extern kern_return_t
-IOHIDSetScrollAcceleration( io_connect_t handle, double acceleration ) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA);
+IOHIDSetScrollAcceleration( io_connect_t handle, double acceleration ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 
 extern kern_return_t
-IOHIDGetMouseAcceleration( io_connect_t handle, double * acceleration ) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA);
+IOHIDGetMouseAcceleration( io_connect_t handle, double * acceleration) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 
 extern kern_return_t
-IOHIDSetMouseAcceleration( io_connect_t handle, double acceleration ) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA);
+IOHIDSetMouseAcceleration( io_connect_t handle, double acceleration ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 
 extern kern_return_t
-IOHIDGetMouseButtonMode( io_connect_t handle, int * mode );
+IOHIDGetMouseButtonMode( io_connect_t handle, int * mode ) __attribute__((availability(macos,deprecated=10.16)));
 
 extern kern_return_t
-IOHIDSetMouseButtonMode( io_connect_t handle, int mode ) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA);
+IOHIDSetMouseButtonMode( io_connect_t handle, int mode ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 
 extern kern_return_t
-IOHIDGetAccelerationWithKey( io_connect_t handle, CFStringRef key, double * acceleration ) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA);
+IOHIDGetAccelerationWithKey( io_connect_t handle, CFStringRef key, double * acceleration ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 
 extern kern_return_t
-IOHIDSetAccelerationWithKey( io_connect_t handle, CFStringRef key, double acceleration ) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA);
-
+IOHIDSetAccelerationWithKey( io_connect_t handle, CFStringRef key, double acceleration ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 extern kern_return_t
 IOHIDGetParameter( io_connect_t handle, CFStringRef key, IOByteCount maxSize, 
-		void * bytes, IOByteCount * actualSize ) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_12, __IPHONE_2_0, __IPHONE_10_0);
+		void * bytes, IOByteCount * actualSize ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 
 extern kern_return_t
 IOHIDSetParameter( io_connect_t handle, CFStringRef key, 
-		const void * bytes, IOByteCount size ) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA);
+		const void * bytes, IOByteCount size ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 
 extern kern_return_t
 IOHIDCopyCFTypeParameter( io_connect_t handle, CFStringRef key,
@@ -114,30 +114,31 @@
                 CFTypeRef parameter );
 
 // selectors are found in IOHIDParameter.h
+
 extern kern_return_t
-IOHIDGetModifierLockState( io_connect_t handle, int selector, bool *state );
+IOHIDGetStateForSelector( io_connect_t handle, int selector, UInt32 *state );
 
 extern kern_return_t
-IOHIDSetModifierLockState( io_connect_t handle, int selector, bool state );
+IOHIDSetStateForSelector( io_connect_t handle, int selector, UInt32 state );
 
 extern kern_return_t
-IOHIDGetStateForSelector( io_connect_t handle, int selector, UInt32 *state );
+IOHIDGetModifierLockState( io_connect_t handle, int selector, bool *state );
 
 extern kern_return_t
-IOHIDSetStateForSelector( io_connect_t handle, int selector, UInt32 state );
+IOHIDSetModifierLockState( io_connect_t handle, int selector, bool state );
 
 // Used by Window Server only
 extern kern_return_t
-IOHIDRegisterVirtualDisplay( io_connect_t handle, UInt32 *display_token );
+IOHIDRegisterVirtualDisplay( io_connect_t handle, UInt32 *display_token ) __attribute__((availability(macos,introduced=10.0,deprecated=10.16)));
 
 extern kern_return_t
-IOHIDUnregisterVirtualDisplay( io_connect_t handle, UInt32 display_token );
+IOHIDUnregisterVirtualDisplay( io_connect_t handle, UInt32 display_token ) __attribute__((availability(macos,introduced=10.0,deprecated=10.16)));
 
 extern kern_return_t
-IOHIDSetVirtualDisplayBounds( io_connect_t handle, UInt32 display_token, const IOGBounds * bounds );
+IOHIDSetVirtualDisplayBounds( io_connect_t handle, UInt32 display_token, const IOGBounds * bounds ) __attribute__((availability(macos,introduced=10.0,deprecated=10.16)));
 
 extern kern_return_t
-IOHIDGetActivityState( io_connect_t handle, bool *hidActivityIdle );
+IOHIDGetActivityState( io_connect_t handle, bool *hidActivityIdle ) __attribute__((availability(macos,deprecated=10.16)));
 
 /*
  * @typedef IOHIDRequestType
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDParameter.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDParameter.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDParameter.h	2020-03-05 01:28:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDParameter.h	2020-06-13 21:04:50.000000000 -0400
@@ -343,6 +343,7 @@
     kIOHIDCapsLockState             = 0x00000001,
     kIOHIDNumLockState              = 0x00000002,
     kIOHIDActivityUserIdle          = 0x00000003,
+    // We no longer report display state through HIDSystem. This will not return the current state.
     kIOHIDActivityDisplayOn         = 0x00000004,
 };
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/kext/KextManager.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/kext/KextManager.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/kext/KextManager.h	2020-02-29 02:06:54.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/kext/KextManager.h	2020-06-14 23:56:14.000000000 -0400
@@ -2,7 +2,7 @@
  * Copyright (c) 2000-2008, 2012 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
@@ -11,10 +11,10 @@
  * unlawful or unlicensed copies of an Apple operating system, or to
  * circumvent, violate, or enable the circumvention or violation of, any
  * terms of an Apple operating system software license agreement.
- * 
+ *
  * Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -22,7 +22,7 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
  */
 #ifndef __KEXTMANAGER_H__
@@ -43,7 +43,7 @@
  * to load kernel extensions (kexts) via RPC to kextd, and to look up the
  * URLs for kexts by bundle identifier.
  */
- 
+
 /*!
  * @function KextManagerCreateURLForBundleIdentifier
  * @abstract Create a URL locating a kext with a given bundle identifier.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h	2020-06-13 21:16:55.000000000 -0400
@@ -667,6 +667,7 @@
 	kIOPSFamilyCodeExternal3     = iokit_family_err(sub_iokit_pmu, 3),
 	kIOPSFamilyCodeExternal4     = iokit_family_err(sub_iokit_pmu, 4),
 	kIOPSFamilyCodeExternal5     = iokit_family_err(sub_iokit_pmu, 5),
+	kIOPSFamilyCodeExternal6     = iokit_family_err(sub_iokit_pmu, 6),
 };
 
 // values for kIOPMPSAdapterDetailsErrorFlagsKey
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMLibDefs.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMLibDefs.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMLibDefs.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMLibDefs.h	2020-06-13 21:16:56.000000000 -0400
@@ -43,5 +43,6 @@
 #define kPMSleepWakeWatchdogEnable      13
 #define kPMSleepWakeDebugTrig           14
 #define kPMSetDisplayPowerOn            15
+#define kPMSetDisplayState              16
 
-#define kNumPMMethods                   16
+#define kNumPMMethods                   17
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/sbp2/IOFireWireSBP2Lib.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/sbp2/IOFireWireSBP2Lib.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/sbp2/IOFireWireSBP2Lib.h	2020-02-29 02:16:51.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/sbp2/IOFireWireSBP2Lib.h	2020-06-06 06:06:15.000000000 -0400
@@ -70,7 +70,7 @@
     kIODirectionNone  = 0,
     kIODirectionIn    = 1,	// User land 'read'
     kIODirectionOut   = 2,	// User land 'write'
-    kIODirectionOutIn = 3
+    kIODirectionInOut = 3
 };
 
 /*! Virtual address range for SBP2. */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_REQUEST_SENSE_Defs.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_REQUEST_SENSE_Defs.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_REQUEST_SENSE_Defs.h	2020-03-05 01:24:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_REQUEST_SENSE_Defs.h	2020-06-06 04:54:00.000000000 -0400
@@ -24,9 +24,10 @@
 #ifndef _IOKIT_SCSI_CMDS_REQUEST_SENSE_H_
 #define _IOKIT_SCSI_CMDS_REQUEST_SENSE_H_
 
-
-#if KERNEL
+#if defined(KERNEL) && !TARGET_OS_DRIVERKIT
 #include <IOKit/IOTypes.h>
+#elif TARGET_OS_DRIVERKIT
+typedef uint8_t UInt8;
 #else
 #include <CoreFoundation/CoreFoundation.h>
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSITask.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSITask.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSITask.h	2020-03-05 01:24:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSITask.h	2020-06-13 20:52:52.000000000 -0400
@@ -25,9 +25,11 @@
 #ifndef _IOKIT_SCSI_TASK_H_
 #define _IOKIT_SCSI_TASK_H_
 
-
-#if KERNEL
+#if defined(KERNEL) && !TARGET_OS_DRIVERKIT
 #include <IOKit/IOTypes.h>
+#elif TARGET_OS_DRIVERKIT
+typedef uint8_t     UInt8;
+typedef uint64_t    UInt64;
 #else
 #include <CoreFoundation/CoreFoundation.h>
 #endif
@@ -421,11 +423,18 @@
 };
 
 
-#if defined(KERNEL) && defined(__cplusplus)
+#if ((defined(KERNEL) && defined(__cplusplus)) || TARGET_OS_DRIVERKIT)
+
+#if (defined(KERNEL) && defined(__cplusplus) && !TARGET_OS_DRIVERKIT)
 
 /* Libkern includes */
 #include <libkern/c++/OSObject.h>
 
+#elif defined (TARGET_OS_DRIVERKIT)
+
+#include <DriverKit/OSObject.h>
+
+#endif  /* (defined(KERNEL) && defined(__cplusplus) && !TARGET_OS_DRIVERKIT) */
 
 /*!
 	@enum SCSITaskMode
@@ -460,6 +469,6 @@
 typedef void ( *SCSITaskCompletion )( SCSITaskIdentifier completedTask );
 
 
-#endif	/* defined(KERNEL) && defined(__cplusplus) */
+#endif	/* ((defined(KERNEL) && defined(__cplusplus)) || TARGET_OS_DRIVERKIT) */
 
 #endif /* _IOKIT_SCSI_TASK_H_ */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOBlockStorageDriver.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOBlockStorageDriver.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOBlockStorageDriver.h	2020-03-05 01:25:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOBlockStorageDriver.h	2020-06-13 20:58:40.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 1998-2014 Apple Inc. All rights reserved.
+ * Copyright (c) 1998-2019 Apple Inc. All rights reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
  * 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h	2020-03-05 01:25:26.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h	2020-06-06 05:06:11.000000000 -0400
@@ -24,7 +24,11 @@
 #ifndef _IOKIT_IO_STORAGE_DEVICE_CHARACTERISTICS_H_
 #define _IOKIT_IO_STORAGE_DEVICE_CHARACTERISTICS_H_
 
+#if TARGET_OS_DRIVERKIT
+#include <DriverKit/storage/IOStorageProtocolCharacteristics.h>
+#else
 #include <IOKit/storage/IOStorageProtocolCharacteristics.h>
+#endif
 
 /*
  *	Device Characteristics - Characteristics defined for devices.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageProtocolCharacteristics.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageProtocolCharacteristics.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageProtocolCharacteristics.h	2020-03-05 01:25:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageProtocolCharacteristics.h	2020-06-06 05:06:11.000000000 -0400
@@ -24,7 +24,11 @@
 #ifndef _IOKIT_IO_STORAGE_PROTOCOL_CHARACTERISTICS_H_
 #define _IOKIT_IO_STORAGE_PROTOCOL_CHARACTERISTICS_H_
 
+#if TARGET_OS_DRIVERKIT
+#include <DriverKit/storage/IOStorageControllerCharacteristics.h>
+#else
 #include <IOKit/storage/IOStorageControllerCharacteristics.h>
+#endif
 
 /*
  *	Protocol Characteristics - Characteristics defined for protocols.
@@ -641,5 +645,27 @@
 */
 #define kIOPropertyPhysicalInterconnectTypePCI		"PCI"
 
+/*!
+ @defined kIOPropertyPhysicalInterconnectTypePCIExpress
+ @discussion This key defines the value of PCI-Express for the key
+ kIOPropertyPhysicalInterconnectTypePCIExpress. If the device is connected
+ via PCI-Express, this key should be set.
+ 
+ Example:
+ <pre>
+ @textblock
+ <dict>
+ <key>Protocol Characteristics</key>
+ <dict>
+ <key>Physical Interconnect</key>
+ <string>PCI-Express</string>
+ <key>Physical Interconnect Location</key>
+ <string>Internal</string>
+ </dict>
+ </dict>
+ @/textblock
+ </pre>
+ */
+#define kIOPropertyPhysicalInterconnectTypePCIExpress		"PCI-Express"
 
 #endif	/* _IOKIT_IO_STORAGE_PROTOCOL_CHARACTERISTICS_H_ */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/nvme/NVMeSMARTLibExternal.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/nvme/NVMeSMARTLibExternal.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/nvme/NVMeSMARTLibExternal.h	2020-02-29 02:16:51.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/nvme/NVMeSMARTLibExternal.h	2020-06-06 06:01:25.000000000 -0400
@@ -303,7 +303,11 @@
     UInt64  reserved17;
     UInt64  reserved18;
     UInt64  reserved19;
-
+    UInt64  reserved20;
+    UInt64  reserved21;
+    UInt64  reserved22;
+    UInt64  reserved23;
+    
 } IONVMeSMARTInterface;
     
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/AppleUSBDefinitions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/AppleUSBDefinitions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/AppleUSBDefinitions.h	2020-03-05 01:26:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/AppleUSBDefinitions.h	2020-06-13 20:57:05.000000000 -0400
@@ -470,7 +470,7 @@
 
 /*!
  * @typedef    IOUSBDeviceCapabilityDescriptorHeader
- * @discussion USB BOS descriptor.  See the USB Specification at
+ * @discussion Device Capability descriptor.  See the USB Specification at
  *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
  *             USB 3.0 9.6.2: Binary Device Object Store (BOS)
  */
@@ -479,7 +479,6 @@
     uint8_t bLength;
     uint8_t bDescriptorType;
     uint8_t bDevCapabilityType;
-    uint8_t bNumDeviceCaps;
 } __attribute__((packed));
 
 typedef struct IOUSBDeviceCapabilityDescriptorHeader IOUSBDeviceCapabilityDescriptorHeader;
@@ -567,7 +566,7 @@
     uint32_t bmAttributes;
     uint16_t wFunctionalitySupport;
     uint16_t wReserved;
-    uint32_t bmSublinkSpeedAttr[1];
+    uint32_t bmSublinkSpeedAttr[];
 } __attribute__((packed));
 
 typedef struct IOUSBDeviceCapabilitySuperSpeedPlusUSB IOUSBDeviceCapabilitySuperSpeedPlusUSB;
@@ -1154,7 +1153,7 @@
     kIOUSB30LinkStatePollingDeadline = (kIOUSB30LinkStatePollingLFPSTimeout + 1 + kIOUSB30LinkStatePollingActiveTimeout + kIOUSB30LinkStatePollingConfigurationTimeout + kIOUSB30LinkStatePollingIdleTimeout),
 
     // USB 3.0 7.5.9 and 7.5.10
-    kIOUSB30LinkStateSSResumeDeadline = (kIOUSB30LinkStateU3NoLFPSResponseTimeout + kIOUSB30LinkStateRecoveryActiveTimeout + kIOUSB30LinkStateRecoveryConfigurationTimeout + kIOUSB30LinkStateRecoveryIdleTimeout),
+    kIOUSB30LinkStateSSResumeDeadline = (kIOUSB30LinkStateU3WakeupRetryDelay /* accomodation for retimer */ + kIOUSB30LinkStateU3NoLFPSResponseTimeout + kIOUSB30LinkStateRecoveryActiveTimeout + kIOUSB30LinkStateRecoveryConfigurationTimeout + kIOUSB30LinkStateRecoveryIdleTimeout),
 };
 
 // USB 3.1 Table 8-18
@@ -1183,6 +1182,12 @@
     kIOUSB30HubPortStatusCodeCount    = 3
 };
 
+// USB 3.2 E.1.2
+enum
+{
+    kIOUSB30RetimerDepthLimit = 4
+};
+
 /*!
  * @typedef    IOUSB30HubPortStatusExt
  * @discussion See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h	2020-03-05 01:26:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h	2020-06-13 20:57:05.000000000 -0400
@@ -64,6 +64,7 @@
  */
 #define kUSBHostMessageConfigurationSet             iokit_usbhost_msg(0x00) // 0xe0005000  IOUSBHostDevice -> clients upon a setConfiguration call.
 #define kUSBHostMessageRenegotiateCurrent           iokit_usbhost_msg(0x01) // 0xe0005001  Request clients to renegotiate bus current allocations
+#define kUSBHostMessageControllerException          iokit_usbhost_msg(0x02) // 0xe0005002  A fatal problem has occurred with an AppleUSBUserHCI controller
 
 #define kUSBHostReturnPipeStalled                   iokit_usbhost_err(0x0)  // 0xe0005000  Pipe has issued a STALL handshake.  Use clearStall to clear this condition.
 #define kUSBHostReturnNoPower                       iokit_usbhost_err(0x1)  // 0xe0005001  A setConfiguration call was not able to succeed because all configurations require more power than is available.
@@ -156,6 +157,11 @@
     kIOUSBHostPortStatusTestMode                   = IOUSBHostFamilyBit(15)
 };
 
+#pragma mark Entitlements
+#define kIOUSBTransportDextEntitlement                          "com.apple.developer.driverkit.transport.usb"
+#define kIOUSBHostVMEntitlement                                 "com.apple.vm.device-access"
+#define kIOUSBHostControllerInterfaceEntitlement                "com.apple.usb.hostcontrollerinterface"
+
 #pragma mark Registry property names
 
 #define kUSBHostMatchingPropertySpeed                           "USBSpeed"
@@ -188,7 +194,8 @@
 #define kUSBHostPropertyUserClientEnableReset                   "kUSBLegacyForceReEnumerate"    // TODO: Rename this
 #define kUSBHostPropertyUserClientOwningTaskName                "UsbUserClientOwningTaskName"
 #define kUSBHostPropertyForcePower                              "UsbForcePower"
-#define kUSBHostPropertyForcceLinkSpeed                         "UsbLinkSpeed"
+#define kUSBHostPropertyForceLinkSpeed                          "UsbLinkSpeed"
+#define kUSBHostPropertyForceHardwareException                  "UsbHardwareException"
 
 #define kUSBHostDevicePropertyVendorString                      "kUSBVendorString"
 #define kUSBHostDevicePropertySerialNumberString                "kUSBSerialNumberString"
@@ -244,6 +251,7 @@
 #define kUSBHostPortPropertyUsbCPortNumber                      "UsbCPortNumber"
 #define kUSBHostPortPropertyCompanionPortNumber                 "UsbCompanionPortNumber"                // OSData  key to set/get the port number of the companion port
 #define kUSBHostPortPropertyPowerSource                         "UsbPowerSource"
+#define kUSBHostPortPropertyUSB3Mode                            "Usb3Mode"
 
 #define kUSBHostHubPropertyPowerSupply                          "kUSBHubPowerSupply"                    // OSNumber mA available for downstream ports, 0 for bus-powered
 #define kUSBHostHubPropertyIdlePolicy                           "kUSBHubIdlePolicy"                     // OSNumber ms to be used as device idle policy
@@ -273,8 +281,6 @@
 #define kUSBHostPortPropertyCardReader                          "kUSBHostPortPropertyCardReader"
 #define kUSBHostPortPropertyCardReaderValidateDescriptors       "kUSBHostPortPropertyCardReaderValidateDescriptors"
 
-#define kUSBHostPortPropertyOffset                              "kUSBHostPortPropertyOffset"
-
 #define kIOUSBHostDeviceClassName                               "IOUSBHostDevice"
 #define kIOUSBHostInterfaceClassName                            "IOUSBHostInterface"
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h	2020-03-07 11:19:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h	2020-06-13 20:57:06.000000000 -0400
@@ -4651,10 +4651,7 @@
 // The undecorated interface ID is the oldest version
 #define kIOUSBInterfaceInterfaceID kIOUSBInterfaceInterfaceID100
 
-#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
-#define kIOUSBDeviceClassName           kIOUSBHostDeviceClassName
-#define kIOUSBInterfaceClassName        kIOUSBHostInterfaceClassName
-#else
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
 #if MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14
 #define kIOUSBDeviceClassName           "IOUSBDevice"
 #define kIOUSBInterfaceClassName        "IOUSBInterface"
@@ -4662,6 +4659,9 @@
 #define kIOUSBDeviceClassName           kIOUSBHostDeviceClassName
 #define kIOUSBInterfaceClassName        kIOUSBHostInterfaceClassName
 #endif /* MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14 */
+#else
+#define kIOUSBDeviceClassName           kIOUSBHostDeviceClassName
+#define kIOUSBInterfaceClassName        kIOUSBHostInterfaceClassName
 #endif
 __END_DECLS
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h	2020-03-07 11:19:31.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h	2020-06-13 20:57:06.000000000 -0400
@@ -30,12 +30,9 @@
 #include <IOKit/usb/IOUSBHostFamilyDefinitions.h>
 #include <IOKit/usb/AppleUSBDefinitions.h>
 
-
-#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
-//these headers were previously exported for iOS clients
-#include <IOKit/usb/IOUSBHostFamily.h>
-#include <IOKit/usb/StandardUSB.h>
-
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
+/* Nothing to define */
+#else
 // These are for Apple internal use only
 #define kIOUSBMessageUpdateIdlePolicy    kUSBHostMessageUpdateIdlePolicy
 #define kIOUSBMessageRemoteWake          kUSBHostMessageRemoteWake
@@ -406,12 +403,12 @@
 #define kIOUSBInvalidSSEndpoint                             iokit_usb_err(0x43)     // 0xe0004043  An endpoint found in a SuperSpeed device is invalid (usually because there is no Endpoint Companion Descriptor)
 #define kIOUSBTooManyTransactionsPending                    iokit_usb_err(0x42)     // 0xe0004042  The transaction cannot be submitted because it would exceed the allowed number of pending transactions
 
-#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
-#define kIOUSBTransactionReturned                           kIOReturnAborted
-#define kIOUSBTransactionTimeout                            kIOReturnTimeout
-#else
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
 #define kIOUSBTransactionReturned                           iokit_usb_err(0x50)     // 0xe0004050  The transaction has been returned to the caller
 #define kIOUSBTransactionTimeout                            iokit_usb_err(0x51)     // 0xe0004051  Transaction timed out
+#else
+#define kIOUSBTransactionReturned                           kIOReturnAborted
+#define kIOUSBTransactionTimeout                            kIOReturnTimeout
 #endif
 
 /*!
@@ -481,10 +478,10 @@
 
 #define kIOUSBMessageRenegotiateCurrent                 kUSBHostMessageRenegotiateCurrent
 
-#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
-#define kIOUSBMessageConfigurationSet               kUSBHostMessageConfigurationSet
-#else
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
 #define kIOUSBMessageConfigurationSet               iokit_usb_msg(0x22)     // 0xe0004022  Message sent upon a SetConfiguration call
+#else
+#define kIOUSBMessageConfigurationSet               kUSBHostMessageConfigurationSet
 #endif
 
 // Obsolete
@@ -1067,13 +1064,7 @@
 #define kUSBUserClientEntitlementRequired          "UsbUserClientEntitlementRequired"
 #define kUSBDevicePropertySpeed                    "Device Speed"
 
-#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
-#define kUSBDevicePropertyAddress                   kUSBHostDevicePropertyAddress
-#define kUSBPreferredConfiguration                  kUSBHostDevicePropertyPreferredConfiguration
-#define kUSBControllerNeedsContiguousMemoryForIsoch kUSBHostControllerPropertyIsochronousRequiresContiguous
-#define kUSBHubDontAllowLowPower                    kUSBHostHubPropertyIdlePolicy
-#define kConfigurationDescriptorOverride            kUSBHostDevicePropertyConfigurationDescriptorOverride
-#else
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
 #if MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14
 #define kUSBDevicePropertyAddress                   "USB Address"
 #define kUSBPreferredConfiguration                  "Preferred Configuration"
@@ -1087,6 +1078,12 @@
 #define kUSBHubDontAllowLowPower                    kUSBHostHubPropertyIdlePolicy
 #define kConfigurationDescriptorOverride            kUSBHostDevicePropertyConfigurationDescriptorOverride
 #endif /* MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14 */
+#else
+#define kUSBDevicePropertyAddress                   kUSBHostDevicePropertyAddress
+#define kUSBPreferredConfiguration                  kUSBHostDevicePropertyPreferredConfiguration
+#define kUSBControllerNeedsContiguousMemoryForIsoch kUSBHostControllerPropertyIsochronousRequiresContiguous
+#define kUSBHubDontAllowLowPower                    kUSBHostHubPropertyIdlePolicy
+#define kConfigurationDescriptorOverride            kUSBHostDevicePropertyConfigurationDescriptorOverride
 #endif
 
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h	2020-03-07 11:19:31.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h	2020-06-13 20:57:07.000000000 -0400
@@ -33,23 +33,29 @@
 #include <IOKit/usb/AppleUSBDefinitions.h>
 #include <IOKit/usb/IOUSBHostFamilyDefinitions.h>
 
-#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
-// these headers were previously exported for iOS clients
+#if defined(__has_include)
+
+#if __has_include(<IOKit/usb/IOUSBHostFamily.h>)
 #include <IOKit/usb/IOUSBHostFamily.h>
-#include <IOKit/usb/StandardUSB.h>
 #endif
 
+#if __has_include(<IOKit/usb/StandardUSB.h>)
+#include <IOKit/usb/StandardUSB.h>
 
 #ifdef __cplusplus
-
-#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
 using namespace StandardUSB;
 #endif
+#endif
 
+#endif
+
+#ifdef __cplusplus
 extern "C" {
 #endif
 
-#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
+/* Nothing to define */
+#else
 /* @enum Feature constants
    @discussion Used with SET_FEATURE requests
  */
@@ -76,7 +82,6 @@
 
     kUSBPipeStatusHalt = IOUSBEndpointStatusHalt
 };
-
 #endif
 
 /*!
@@ -653,11 +658,7 @@
 #define kUSBDeviceContainerID       kUSBContainerID
 #define kUSBContainerID             kUSBHostDevicePropertyContainerID
 
-#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
-#define kUSBProductString           kUSBHostDevicePropertyProductString
-#define kUSBVendorString            kUSBHostDevicePropertyVendorString
-#define kUSBSerialNumberString      kUSBHostDevicePropertySerialNumberString
-#else
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
 #if MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14
 #define kUSBProductString           "USB Product Name"
 #define kUSBVendorString            "USB Vendor Name"
@@ -667,6 +668,10 @@
 #define kUSBVendorString            kUSBHostDevicePropertyVendorString
 #define kUSBSerialNumberString      kUSBHostDevicePropertySerialNumberString
 #endif /* MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14 */
+#else
+#define kUSBProductString           kUSBHostDevicePropertyProductString
+#define kUSBVendorString            kUSBHostDevicePropertyVendorString
+#define kUSBSerialNumberString      kUSBHostDevicePropertySerialNumberString
 #endif
 
 /*!

```