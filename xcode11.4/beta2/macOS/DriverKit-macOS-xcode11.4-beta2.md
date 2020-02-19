#DriverKit.framework

``` diff
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h	2020-01-26 00:14:29.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h	2020-02-09 09:47:16.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from DriverKit.iig */
+/* iig(DriverKit-73.100.4) generated from DriverKit.iig */
 
 /* DriverKit.iig:1- */
 /*
@@ -51,6 +51,7 @@
 #include <DriverKit/IODataQueueDispatchSource.h>  /* .iig include */
 #include <DriverKit/IOInterruptDispatchSource.h>  /* .iig include */
 #include <DriverKit/IOTimerDispatchSource.h>  /* .iig include */
+#include <DriverKit/IOServiceNotificationDispatchSource.h>  /* .iig include */
 #include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */
 #include <DriverKit/IOMemoryMap.h>  /* .iig include */
 #include <DriverKit/IOBufferMemoryDescriptor.h>  /* .iig include */
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig	2019-12-16 22:08:31.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig	2020-01-29 03:00:53.000000000 -0500
@@ -48,6 +48,7 @@
 #include <DriverKit/IODataQueueDispatchSource.iig>
 #include <DriverKit/IOInterruptDispatchSource.iig>
 #include <DriverKit/IOTimerDispatchSource.iig>
+#include <DriverKit/IOServiceNotificationDispatchSource.iig>
 #include <DriverKit/IOMemoryDescriptor.iig>
 #include <DriverKit/IOMemoryMap.iig>
 #include <DriverKit/IOBufferMemoryDescriptor.iig>
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h	2020-01-28 02:18:11.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h	2020-02-10 01:18:20.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOBufferMemoryDescriptor.iig */
+/* iig(DriverKit-73.100.4) generated from IOBufferMemoryDescriptor.iig */
 
 /* IOBufferMemoryDescriptor.iig:1-40 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h	2020-01-28 02:27:40.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h	2020-02-10 01:18:20.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IODataQueueDispatchSource.iig */
+/* iig(DriverKit-73.100.4) generated from IODataQueueDispatchSource.iig */
 
 /* IODataQueueDispatchSource.iig:1-37 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h	2020-01-28 02:27:40.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h	2020-02-10 01:14:17.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IODispatchQueue.iig */
+/* iig(DriverKit-73.100.4) generated from IODispatchQueue.iig */
 
 /* IODispatchQueue.iig:1-41 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h	2020-01-28 02:27:40.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h	2020-02-10 01:18:20.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IODispatchSource.iig */
+/* iig(DriverKit-73.100.4) generated from IODispatchSource.iig */
 
 /* IODispatchSource.iig:1-36 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h	2020-01-28 02:27:40.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h	2020-02-10 01:14:17.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOInterruptDispatchSource.iig */
+/* iig(DriverKit-73.100.4) generated from IOInterruptDispatchSource.iig */
 
 /* IOInterruptDispatchSource.iig:1-39 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitKeys.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitKeys.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitKeys.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitKeys.h	2020-02-10 01:14:17.000000000 -0500
@@ -0,0 +1,229 @@
+/*
+ * Copyright (c) 1998-2000 Apple Computer, Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ *
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+/*
+ * Copyright (c) 1999 Apple Computer, Inc.  All rights reserved.
+ *
+ * Common symbol definitions for IOKit.
+ *
+ * HISTORY
+ *
+ */
+
+
+#ifndef _IOKIT_IOKITKEYS_H
+#define _IOKIT_IOKITKEYS_H
+
+// properties found in the registry root
+#define kIOKitBuildVersionKey           "IOKitBuildVersion"
+#define kIOKitDiagnosticsKey            "IOKitDiagnostics"
+// a dictionary keyed by plane name
+#define kIORegistryPlanesKey            "IORegistryPlanes"
+#define kIOCatalogueKey                 "IOCatalogue"
+
+// registry plane names
+#define kIOServicePlane                 "IOService"
+#define kIOPowerPlane                   "IOPower"
+#define kIODeviceTreePlane              "IODeviceTree"
+#define kIOAudioPlane                   "IOAudio"
+#define kIOFireWirePlane                "IOFireWire"
+#define kIOUSBPlane                     "IOUSB"
+
+// registry ID number
+#define kIORegistryEntryIDKey           "IORegistryEntryID"
+// property name to get array of property names
+#define kIORegistryEntryPropertyKeysKey "IORegistryEntryPropertyKeys"
+
+// IOService class name
+#define kIOServiceClass                 "IOService"
+
+// IOResources class name
+#define kIOResourcesClass               "IOResources"
+
+// IOService driver probing property names
+#define kIOClassKey                     "IOClass"
+#define kIOProbeScoreKey                "IOProbeScore"
+#define kIOKitDebugKey                  "IOKitDebug"
+
+// Properties to be supported as API
+#define kIOSupportedPropertiesKey       "IOSupportedProperties"
+// Properties writable by dexts
+#define kIOUserServicePropertiesKey     "IOUserServiceProperties"
+
+
+// IOService matching property names
+#define kIOProviderClassKey             "IOProviderClass"
+#define kIONameMatchKey                 "IONameMatch"
+#define kIOPropertyMatchKey             "IOPropertyMatch"
+#define kIOPropertyExistsMatchKey       "IOPropertyExistsMatch"
+#define kIOPathMatchKey                 "IOPathMatch"
+#define kIOLocationMatchKey             "IOLocationMatch"
+#define kIOParentMatchKey               "IOParentMatch"
+#define kIOResourceMatchKey             "IOResourceMatch"
+#define kIOResourceMatchedKey           "IOResourceMatched"
+#define kIOMatchedServiceCountKey       "IOMatchedServiceCountMatch"
+
+#define kIONameMatchedKey               "IONameMatched"
+
+#define kIOMatchCategoryKey             "IOMatchCategory"
+#define kIODefaultMatchCategoryKey      "IODefaultMatchCategory"
+
+#define kIOMatchedPersonalityKey        "IOMatchedPersonality"
+#define kIORematchPersonalityKey        "IORematchPersonality"
+#define kIORematchCountKey              "IORematchCount"
+#define kIODEXTMatchCountKey            "IODEXTMatchCount"
+
+// Entitlements to check against dext process
+// Property is an array, one or more of which may match, of:
+//   an array of entitlement strings, all must be present
+// Any array can be a single string.
+#define kIOServiceDEXTEntitlementsKey   "IOServiceDEXTEntitlements"
+
+// Entitlement required to open dext connection
+#define kIODriverKitEntitlementKey      "com.apple.developer.driverkit"
+
+// Entitlements required to open dext IOUserClient
+// Property is an array of strings containing CFBundleIdentifiers of service being opened
+#define kIODriverKitUserClientEntitlementsKey "com.apple.developer.driverkit.userclient-access"
+
+// Other DriverKit entitlements
+#define kIODriverKitUSBTransportEntitlementKey "com.apple.developer.driverkit.transport.usb"
+#define kIODriverKitHIDTransportEntitlementKey "com.apple.developer.driverkit.transport.hid"
+#define kIODriverKitHIDFamilyDeviceEntitlementKey "com.apple.developer.driverkit.family.hid.device"
+#define kIODriverKitHIDFamilyEventServiceEntitlementKey "com.apple.developer.driverkit.family.hid.eventservice"
+#define kIODriverKitTransportBuiltinEntitlementKey "com.apple.developer.driverkit.builtin"
+
+// Entitlement required to read nvram root-only properties as non-root user
+#define kIONVRAMReadAccessKey           "com.apple.private.iokit.nvram-read-access"
+// Entitlement required to write nvram properties as non-root user
+#define kIONVRAMWriteAccessKey           "com.apple.private.iokit.nvram-write-access"
+
+// When possible, defer matching of this driver until kextd has started.
+#define kIOMatchDeferKey                                "IOMatchDefer"
+
+// Published after processor_start() has been called on all CPUs at boot time.
+#define kIOAllCPUInitializedKey                         "IOAllCPUInitialized"
+
+// IOService default user client class, for loadable user clients
+#define kIOUserClientClassKey           "IOUserClientClass"
+
+// key to find IOMappers
+#define kIOMapperIDKey                          "IOMapperID"
+
+#define kIOUserClientCrossEndianKey             "IOUserClientCrossEndian"
+#define kIOUserClientCrossEndianCompatibleKey   "IOUserClientCrossEndianCompatible"
+#define kIOUserClientSharedInstanceKey          "IOUserClientSharedInstance"
+// diagnostic string describing the creating task
+#define kIOUserClientCreatorKey         "IOUserClientCreator"
+// the expected cdhash value of the userspace driver executable
+#define kIOUserServerCDHashKey          "IOUserServerCDHash"
+
+#define kIOUserUserClientKey                    "IOUserUserClient"
+
+
+// IOService notification types
+#define kIOPublishNotification          "IOServicePublish"
+#define kIOFirstPublishNotification     "IOServiceFirstPublish"
+#define kIOMatchedNotification          "IOServiceMatched"
+#define kIOFirstMatchNotification       "IOServiceFirstMatch"
+#define kIOTerminatedNotification       "IOServiceTerminate"
+#define kIOWillTerminateNotification    "IOServiceWillTerminate"
+
+// IOService interest notification types
+#define kIOGeneralInterest              "IOGeneralInterest"
+#define kIOBusyInterest                 "IOBusyInterest"
+#define kIOAppPowerStateInterest        "IOAppPowerStateInterest"
+#define kIOPriorityPowerStateInterest   "IOPriorityPowerStateInterest"
+
+#define kIOPlatformDeviceMessageKey     "IOPlatformDeviceMessage"
+
+// IOService interest notification types
+#define kIOCFPlugInTypesKey             "IOCFPlugInTypes"
+
+#define kIOCompatibilityMatchKey            "IOCompatibilityMatch"
+#define kIOCompatibilityPropertiesKey   "IOCompatibilityProperties"
+#define kIOPathKey                                      "IOPath"
+
+
+// properties found in services that implement command pooling
+#define kIOCommandPoolSizeKey           "IOCommandPoolSize"             // (OSNumber)
+
+// properties found in services that implement priority
+#define kIOMaximumPriorityCountKey      "IOMaximumPriorityCount"        // (OSNumber)
+
+// properties found in services that have transfer constraints
+#define kIOMaximumBlockCountReadKey             "IOMaximumBlockCountRead"             // (OSNumber)
+#define kIOMaximumBlockCountWriteKey            "IOMaximumBlockCountWrite"            // (OSNumber)
+#define kIOMaximumByteCountReadKey              "IOMaximumByteCountRead"              // (OSNumber)
+#define kIOMaximumByteCountWriteKey             "IOMaximumByteCountWrite"             // (OSNumber)
+#define kIOMaximumSegmentCountReadKey           "IOMaximumSegmentCountRead"           // (OSNumber)
+#define kIOMaximumSegmentCountWriteKey          "IOMaximumSegmentCountWrite"          // (OSNumber)
+#define kIOMaximumSegmentByteCountReadKey       "IOMaximumSegmentByteCountRead"       // (OSNumber)
+#define kIOMaximumSegmentByteCountWriteKey      "IOMaximumSegmentByteCountWrite"      // (OSNumber)
+#define kIOMinimumSegmentAlignmentByteCountKey  "IOMinimumSegmentAlignmentByteCount"  // (OSNumber)
+#define kIOMaximumSegmentAddressableBitCountKey "IOMaximumSegmentAddressableBitCount" // (OSNumber)
+#define kIOMinimumSaturationByteCountKey        "IOMinimumSaturationByteCount"        // (OSNumber)
+#define kIOMaximumSwapWriteKey                  "IOMaximumSwapWrite"                  // (OSNumber)
+
+// properties found in services that wish to describe an icon
+//
+// IOIcon =
+// {
+//     CFBundleIdentifier   = "com.example.driver.example";
+//     IOBundleResourceFile = "example.icns";
+// };
+//
+// where IOBundleResourceFile is the filename of the resource
+
+#define kIOIconKey               "IOIcon"               // (OSDictionary)
+#define kIOBundleResourceFileKey "IOBundleResourceFile" // (OSString)
+
+#define kIOBusBadgeKey           "IOBusBadge"           // (OSDictionary)
+#define kIODeviceIconKey         "IODeviceIcon"         // (OSDictionary)
+
+// property of root that describes the machine's serial number as a string
+#define kIOPlatformSerialNumberKey      "IOPlatformSerialNumber"        // (OSString)
+
+// property of root that describes the machine's UUID as a string
+#define kIOPlatformUUIDKey      "IOPlatformUUID"        // (OSString)
+
+// IODTNVRAM property keys
+#define kIONVRAMBootArgsKey             "boot-args"
+#define kIONVRAMDeletePropertyKey       "IONVRAM-DELETE-PROPERTY"
+#define kIONVRAMSyncNowPropertyKey      "IONVRAM-SYNCNOW-PROPERTY"
+#define kIONVRAMActivateCSRConfigPropertyKey    "IONVRAM-ARMCSR-PROPERTY"
+#define kIODTNVRAMPanicInfoKey          "aapl,panic-info"
+
+// keys for complex boot information
+#define kIOBootDeviceKey          "IOBootDevice"                // dict | array of dicts
+#define kIOBootDevicePathKey      "IOBootDevicePath"    // arch-neutral OSString
+#define kIOBootDeviceSizeKey      "IOBootDeviceSize"    // OSNumber of bytes
+
+// keys for OS Version information
+#define kOSBuildVersionKey              "OS Build Version"
+
+#endif /* ! _IOKIT_IOKITKEYS_H */
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h	2020-01-26 00:14:29.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h	2020-02-09 09:47:17.000000000 -0500
@@ -33,6 +33,7 @@
 #include <stdbool.h>
 #include <stdlib.h>
 #include <stddef.h>
+#include <stdarg.h>
 #include <os/overflow.h>
 #include <os/log.h>
 #include <TargetConditionals.h>
@@ -47,11 +48,24 @@
 uint32_t
 crc32(uint32_t crc, const void *buf, size_t size);
 
-#if TARGET_OS_DRIVERKIT
-#define IOLog(fmt, args...)	{ os_log(OS_LOG_DEFAULT, fmt, ## args); }
-#else
-#define IOLog(fmt, args...)	{ printf(fmt, ## args); os_log(OS_LOG_DEFAULT, fmt, ## args); }
-#endif
+
+/*! @function IOLog
+ *   @abstract Log a message to console in text mode, and os_log.
+ *   @discussion This function allows a driver to log diagnostic information to the screen during verbose boots, and to os_log.
+ *   @param format A printf() style format string (see printf(3) documentation).
+ */
+
+int IOLog(const char *format, ...)
+__attribute__((format(printf, 1, 2)));
+
+/*! @function IOLogv
+ *   @abstract Log a message to console in text mode, and os_log.
+ *   @discussion This function allows a driver to log diagnostic information to the screen during verbose boots, and to os_log.
+ *   @param format A printf() style format string (see printf(3) documentation).
+ *   @param ap stdarg(3) style variable arguments. */
+
+int IOLogv(const char *format, va_list ap)
+__attribute__((format(printf, 1, 0)));
 
 /*! @function IOMalloc
  *   @abstract Allocates general purpose memory.
@@ -155,6 +169,25 @@
 uint64_t
 mach_continuous_time(void);
 
+#ifndef NSEC_PER_SEC
+#define NSEC_PER_SEC    1000000000ull   /* nanoseconds per second */
+
+/*! @enum Scale Factors
+ *   @discussion Used when a scale_factor parameter is required to define a unit of time.
+ *   @constant kNanosecondScale Scale factor for nanosecond based times.
+ *   @constant kMicrosecondScale Scale factor for microsecond based times.
+ *   @constant kMillisecondScale Scale factor for millisecond based times.
+ *   @constant kSecondScale Scale factor for second based times. */
+
+enum {
+	kNanosecondScale  = 1,
+	kMicrosecondScale = 1000,
+	kMillisecondScale = 1000 * 1000,
+	kSecondScale      = 1000 * 1000 * 1000,
+};
+
+#endif /* NSEC_PER_SEC */
+
 #endif // TARGET_OS_DRIVERKIT && !DRIVERKIT_PRIVATE
 
 /*!
@@ -286,6 +319,193 @@
  */
 extern uint64_t IOVMPageSize;
 
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+struct IOLock;
+
+/*! @function IOLockAlloc
+ *   @abstract Allocates and initializes a mutex.
+ *   @discussion Allocates a mutex in general purpose memory, and initializes it.
+ *   @result Pointer to the allocated lock, or zero on failure. */
+
+struct IOLock * IOLockAlloc( void );
+
+/*! @function IOLockFree
+ *   @abstract Frees a mutex.
+ *   @discussion Frees a lock allocated with IOLockAlloc. Mutex should be unlocked with no waiters.
+ *   @param lock Pointer to the allocated lock. */
+
+void    IOLockFree(struct IOLock * lock);
+
+/*! @function IOLockFreeZero
+ *   @abstract Frees a mutex and zeroes pointer.
+ *   @discussion Frees a lock allocated with IOLockAlloc. Mutex should be unlocked with no waiters.
+ *   @param lock Pointer to the allocated lock. */
+
+#define IOLockFreeZero(l)	do { if (l) { IOLockFree(l); l = NULL; } } while (0);
+
+
+/*! @function IOLockLock
+ *   @abstract Lock a mutex.
+ *   @discussion Lock the mutex. If the lock is held by any thread, block waiting for its unlock. Locking the mutex recursively from one thread will result in deadlock.
+ *   @param lock Pointer to the allocated lock. */
+
+void    IOLockLock(struct IOLock * lock);
+
+
+/*! @function IOLockUnlock
+ *   @abstract Unlock a mutex.
+ *  @discussion Unlock the mutex and wake any blocked waiters. Results are undefined if the caller has not locked the mutex.
+ *   @param lock Pointer to the allocated lock. */
+
+void    IOLockUnlock(struct IOLock * lock);
+
+
+/*! @function IOLockTryLock
+ *   @abstract Attempt to lock a mutex.
+ *   @discussion Lock the mutex if it is currently unlocked, and return true. If the lock is held by any thread, return false.
+ *   @param lock Pointer to the allocated lock.
+ *   @result True if the mutex was unlocked and is now locked by the caller, otherwise false. */
+
+bool IOLockTryLock(struct IOLock * lock);
+
+typedef enum {
+	kIOLockAssertOwned    = 1,
+	kIOLockAssertNotOwned = 2
+} IOLockAssertState;
+
+/*! @function   IOLockAssert
+ *  @abstract   Assert that lock is either held or not held by current thread.
+ *  @discussion Call with either kIOLockAssertOwned or kIOLockAssertNotOwned.
+ *  Panics the kernel if the lock is not owned if called with kIOLockAssertOwned,
+ *  and vice-versa.
+ */
+void
+IOLockAssert(struct IOLock * lock, IOLockAssertState type);
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+struct IORecursiveLock;
+
+
+/*! @function IORecursiveLockAlloc
+ *   @abstract Allocates and initializes an recursive lock.
+ *   @discussion Allocates a recursive lock in general purpose memory, and initializes it. Recursive locks function identically to mutexes but allow one thread to lock more than once, with balanced unlocks.
+ *   @result Pointer to the allocated lock, or zero on failure. */
+
+struct IORecursiveLock * IORecursiveLockAlloc( void );
+
+/*! @function IORecursiveLockFree
+ *   @abstract Frees a recursive lock.
+ *   @discussion Frees a lock allocated with IORecursiveLockAlloc. Lock should be unlocked with no waiters.
+ *   @param lock Pointer to the allocated lock. */
+
+void IORecursiveLockFree(struct IORecursiveLock * lock);
+
+/*! @function IORecursiveLockFreeZero
+ *   @abstract Frees a recursive lock and zeroes pointer.
+ *   @discussion Frees a lock allocated with IORecursiveLockAlloc. Lock should be unlocked with no waiters.
+ *   @param lock Pointer to the allocated lock. */
+
+#define IORecursiveLockFreeZero(l)	do { if (l) { IORecursiveLockFree(l); l = NULL; } } while (0);
+
+/*! @function IORecursiveLockLock
+ *   @abstract Lock a recursive lock.
+ *   @discussion Lock the recursive lock. If the lock is held by another thread, block waiting for its unlock. The lock may be taken recursively by the same thread, with a balanced number of calls to IORecursiveLockUnlock.
+ *   @param lock Pointer to the allocated lock. */
+
+void            IORecursiveLockLock(struct IORecursiveLock * lock);
+
+/*! @function IORecursiveLockTryLock
+ *   @abstract Attempt to lock a recursive lock.
+ *   @discussion Lock the lock if it is currently unlocked, or held by the calling thread, and return true. If the lock is held by another thread, return false. Successful calls to IORecursiveLockTryLock should be balanced with calls to IORecursiveLockUnlock.
+ *   @param lock Pointer to the allocated lock.
+ *   @result True if the lock is now locked by the caller, otherwise false. */
+
+bool       IORecursiveLockTryLock(struct IORecursiveLock * lock);
+
+/*! @function IORecursiveLockUnlock
+ *   @abstract Unlock a recursive lock.
+ *  @discussion Undo one call to IORecursiveLockLock, if the lock is now unlocked wake any blocked waiters. Results are undefined if the caller does not balance calls to IORecursiveLockLock with IORecursiveLockUnlock.
+ *   @param lock Pointer to the allocated lock. */
+
+void            IORecursiveLockUnlock(struct IORecursiveLock * lock);
+
+/*! @function IORecursiveLockHaveLock
+ *   @abstract Check if a recursive lock is held by the calling thread.
+ *   @discussion If the lock is held by the calling thread, return true, otherwise the lock is unlocked, or held by another thread and false is returned.
+ *   @param lock Pointer to the allocated lock.
+ *   @result True if the calling thread holds the lock otherwise false. */
+
+bool       IORecursiveLockHaveLock(struct IORecursiveLock * lock);
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+struct IORWLock;
+
+/*! @function IORWLockAlloc
+ *   @abstract Allocates and initializes a read/write lock.
+ *   @discussion Allocates and initializes a read/write lock in general purpose memory. Read/write locks provide for multiple readers, one exclusive writer.
+ *   @result Pointer to the allocated lock, or zero on failure. */
+
+struct IORWLock * IORWLockAlloc(void);
+
+/*! @function IORWLockFree
+ *  @abstract Frees a read/write lock.
+ *  @discussion Frees a lock allocated with IORWLockAlloc. Lock should be unlocked with no waiters.
+ *   @param lock Pointer to the allocated lock. */
+
+void    IORWLockFree(struct IORWLock * lock);
+
+/*! @function IORWLockFree
+ *  @abstract Frees a read/write lock and zeroes pointer.
+ *  @discussion Frees a lock allocated with IORWLockAlloc. Lock should be unlocked with no waiters.
+ *   @param lock Pointer to the allocated lock. */
+
+#define IORWLockFreeZero(l)	do { if (l) { IORWLockFree(l); l = NULL; } } while (0);
+
+/*! @function IORWLockRead
+ *   @abstract Lock a read/write lock for read.
+ *  @discussion Lock the lock for read, allowing multiple readers when there are no writers. If the lock is held for write, block waiting for its unlock. Locking the lock recursively from one thread, for read or write, can result in deadlock.
+ *   @param lock Pointer to the allocated lock. */
+void    IORWLockRead(struct IORWLock * lock);
+
+/*! @function IORWLockWrite
+ *   @abstract Lock a read/write lock for write.
+ *   @discussion Lock the lock for write, allowing one writer exlusive access. If the lock is held for read or write, block waiting for its unlock. Locking the lock recursively from one thread, for read or write, can result in deadlock.
+ *   @param lock Pointer to the allocated lock. */
+void    IORWLockWrite(struct IORWLock * lock);
+
+/*! @function IORWLockUnlock
+ *   @abstract Unlock a read/write lock.
+ *   @discussion Undo one call to IORWLockRead or IORWLockWrite. Results are undefined if the caller has not locked the lock.
+ *   @param lock Pointer to the allocated lock. */
+void    IORWLockUnlock(struct IORWLock * lock);
+
+/*! @enum     IORWLockAssertState
+ *  @abstract Used with IORWLockAssert to assert the state of a lock.
+ */
+typedef enum {
+	kIORWLockAssertRead    = 1,
+	kIORWLockAssertWrite   = 2,
+	kIORWLockAssertHeld    = 3,
+	kIORWLockAssertNotHeld = 4
+} IORWLockAssertState;
+
+/*! @function   IORWLockAssert
+ *  @abstract   Assert that a reader-writer lock is either held or not held
+ *  by the current thread.
+ *  @discussion Call with a value defined by the IORWLockAssertState type.
+ *  If the specified lock is not in the state specified by the type argument,
+ *  then the kernel will panic.
+ */
+#if NOT_YET_56378490
+void    IORWLockAssert(struct IORWLock * lock, IORWLockAssertState type);
+#endif
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
 #if TARGET_OS_DRIVERKIT && !DRIVERKIT_PRIVATE
 
 /*!
@@ -332,8 +552,22 @@
 
 #endif // TARGET_OS_DRIVERKIT && !DRIVERKIT_PRIVATE
 
+#if DRIVERKIT_TEST || DRIVERKIT_PRIVATE
+
+extern kern_return_t
+IODriverKitTest(int options);
+
+#endif
+
 #if DRIVERKIT_PRIVATE
 
+extern void
+__assert_rtn(
+	const char *func,
+	const char *file,
+	int line,
+	const char *failedexpr);
+
 #if !TARGET_OS_DRIVERKIT
 extern kern_return_t
 IOUserServerMain(const char * serverName, const char * serverTagStr, uint32_t bundleCount, const char * bundles[]);
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h	2020-01-28 02:27:40.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h	2020-02-10 01:18:20.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOMemoryDescriptor.iig */
+/* iig(DriverKit-73.100.4) generated from IOMemoryDescriptor.iig */
 
 /* IOMemoryDescriptor.iig:1-71 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h	2020-01-28 02:27:40.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h	2020-02-10 01:14:17.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOMemoryMap.iig */
+/* iig(DriverKit-73.100.4) generated from IOMemoryMap.iig */
 
 /* IOMemoryMap.iig:1-46 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h	2020-01-28 02:18:10.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h	2020-02-10 01:14:16.000000000 -0500
@@ -1,6 +1,6 @@
-/* iig(DriverKit-73.100.3) generated from IOService.iig */
+/* iig(DriverKit-73.100.4) generated from IOService.iig */
 
-/* IOService.iig:1-59 */
+/* IOService.iig:1-60 */
 /*
  * Copyright (c) 2019-2019 Apple Inc. All rights reserved.
  *
@@ -40,6 +40,7 @@
 class IOMemoryDescriptor;
 class IOBufferMemoryDescriptor;
 class IOUserClient;
+class OSAction;
 
 typedef char IOServiceName[128];
 typedef char IOPropertyName[128];
@@ -57,7 +58,7 @@
 	kIOServicePowerCapabilityLow = 0x00010000,
 };
 
-/* source class IOService IOService.iig:60-248 */
+/* source class IOService IOService.iig:61-325 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -247,13 +248,89 @@
 	Create(
 		IOService          * provider,
 		const IOPropertyName propertiesKey,
-		IOService         ** result);
+		IOService         ** result) LOCAL;
+
+    /*!
+     * @brief       Start an IOService termination.
+     * @discussion  An IOService object created with Create() may be removed by calling Terminate().
+     *              The termination is asynchronous and will later call Stop() on the service.
+     * @param       options No options are currently defined, pass zero.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	Terminate(
+		uint64_t			 options);
+
+   /*!
+    * @brief       Obtain supportable properties describing the provider chain.
+    * @discussion  Obtain supportable properties describing the provider chain. This will be a subset of registry
+    *              properties the OS considers supportable.
+    *              The array is ordered with a dictionary of properties for each entry in the provider chain from this
+    *              service towards the root.
+    * @param       propertyKeys If only certain property values are need, they may be passed in this array.
+    * @param       properties Returned, retained array of dictionaries of properties or NULL. The caller should release
+    *              this array.
+    * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+    */
+	virtual kern_return_t
+	CopyProviderProperties(
+		OSArray  * propertyKeys,
+		OSArray ** properties);
+
+
+	/*! @function IOCreatePropertyMatchingDictionary
+	 *   @abstract Construct a matching dictionary for property matching.
+	 */
+	static OSDictionary *
+	CreatePropertyMatchingDictionary(const char * key, OSObjectPtr value, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreatePropertyMatchingDictionary
+	 *   @abstract Construct a matching dictionary for property matching.
+	 */
+	static OSDictionary *
+	CreatePropertyMatchingDictionary(const char * key, const char * stringValue, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateKernelClassMatchingDictionary
+	 *   @abstract Construct a matching dictionary for kernel class matching.
+	 */
+	static OSDictionary *
+	CreateKernelClassMatchingDictionary(OSString * className, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateKernelClassMatchingDictionary
+	 *   @abstract Construct a matching dictionary for kernel class matching.
+	 */
+	static OSDictionary *
+	CreateKernelClassMatchingDictionary(const char * className, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateUserClassMatchingDictionary
+	 *   @abstract Construct a matching dictionary for user class matching.
+	 */
+	static OSDictionary *
+	CreateUserClassMatchingDictionary(OSString * className, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateUserClassMatchingDictionary
+	 *   @abstract Construct a matching dictionary for user class matching.
+	 */
+	static OSDictionary *
+	CreateUserClassMatchingDictionary(const char * className, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateNameMatchingDictionary
+	 *   @abstract Construct a matching dictionary for IOService name matching.
+	 */
+	static OSDictionary *
+	CreateNameMatchingDictionary(OSString * serviceName, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateNameMatchingDictionary
+	 *   @abstract Construct a matching dictionary for IOService name matching.
+	 */
+	static OSDictionary *
+	CreateNameMatchingDictionary(const char * serviceName, OSDictionary * matching) LOCALONLY;
 };
 
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOService IOService.iig:60-248 */
+/* generated class IOService IOService.iig:61-325 */
 
 #define IOService_Start_ID            0xab6f76dde6d693f2ULL
 #define IOService_Stop_ID            0x98e715041c459fa5ULL
@@ -267,6 +344,8 @@
 #define IOService_ChangePowerState_ID            0xdb75cfc3395484a0ULL
 #define IOService_NewUserClient_ID            0xf669efffcb89ed9cULL
 #define IOService_Create_ID            0xe1a46dbd68bbe09cULL
+#define IOService_Terminate_ID            0xf7a595d9927810c8ULL
+#define IOService_CopyProviderProperties_ID            0xc2a554959002c8e7ULL
 
 #define IOService_Start_Args \
         IOService * provider
@@ -318,6 +397,13 @@
         const char * propertiesKey, \
         IOService ** result
 
+#define IOService_Terminate_Args \
+        uint64_t options
+
+#define IOService_CopyProviderProperties_Args \
+        OSArray * propertyKeys, \
+        OSArray ** properties
+
 #define IOService_Methods \
 \
 public:\
@@ -393,6 +479,59 @@
         IOService ** result,\
         OSDispatchMethod supermethod = NULL);\
 \
+    kern_return_t\
+    Terminate(\
+        uint64_t options,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyProviderProperties(\
+        OSArray * propertyKeys,\
+        OSArray ** properties,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    static OSDictionary *\
+    CreatePropertyMatchingDictionary(\
+        const char * key,\
+        OSObjectPtr value,\
+        OSDictionary * matching);\
+\
+    static OSDictionary *\
+    CreatePropertyMatchingDictionary(\
+        const char * key,\
+        const char * stringValue,\
+        OSDictionary * matching);\
+\
+    static OSDictionary *\
+    CreateKernelClassMatchingDictionary(\
+        OSString * className,\
+        OSDictionary * matching);\
+\
+    static OSDictionary *\
+    CreateKernelClassMatchingDictionary(\
+        const char * className,\
+        OSDictionary * matching);\
+\
+    static OSDictionary *\
+    CreateUserClassMatchingDictionary(\
+        OSString * className,\
+        OSDictionary * matching);\
+\
+    static OSDictionary *\
+    CreateUserClassMatchingDictionary(\
+        const char * className,\
+        OSDictionary * matching);\
+\
+    static OSDictionary *\
+    CreateNameMatchingDictionary(\
+        OSString * serviceName,\
+        OSDictionary * matching);\
+\
+    static OSDictionary *\
+    CreateNameMatchingDictionary(\
+        const char * serviceName,\
+        OSDictionary * matching);\
+\
 \
 protected:\
     /* _Impl methods */\
@@ -412,6 +551,9 @@
     kern_return_t\
     SetPowerState_Impl(IOService_SetPowerState_Args);\
 \
+    kern_return_t\
+    Create_Impl(IOService_Create_Args);\
+\
 \
 public:\
     /* _Invoke methods */\
@@ -488,6 +630,18 @@
         OSMetaClassBase * target,\
         Create_Handler func);\
 \
+    typedef kern_return_t (*Terminate_Handler)(OSMetaClassBase * target, IOService_Terminate_Args);\
+    static kern_return_t\
+    Terminate_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        Terminate_Handler func);\
+\
+    typedef kern_return_t (*CopyProviderProperties_Handler)(OSMetaClassBase * target, IOService_CopyProviderProperties_Args);\
+    static kern_return_t\
+    CopyProviderProperties_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        CopyProviderProperties_Handler func);\
+\
 
 
 #define IOService_KernelMethods \
@@ -520,7 +674,10 @@
     NewUserClient_Impl(IOService_NewUserClient_Args);\
 \
     kern_return_t\
-    Create_Impl(IOService_Create_Args);\
+    Terminate_Impl(IOService_Terminate_Args);\
+\
+    kern_return_t\
+    CopyProviderProperties_Impl(IOService_CopyProviderProperties_Args);\
 \
 
 
@@ -582,6 +739,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOService.iig:250- */
+/* IOService.iig:327- */
 
 #endif /* ! _IOKIT_UIOSERVICE_H */
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.iig /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.iig
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.iig	2020-01-28 02:17:26.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.iig	2020-02-10 01:10:44.000000000 -0500
@@ -37,6 +37,7 @@
 class IOMemoryDescriptor;
 class IOBufferMemoryDescriptor;
 class IOUserClient;
+class OSAction;
 
 typedef char IOServiceName[128];
 typedef char IOPropertyName[128];
@@ -242,7 +243,83 @@
 	Create(
 		IOService          * provider,
 		const IOPropertyName propertiesKey,
-		IOService         ** result);
+		IOService         ** result) LOCAL;
+
+    /*!
+     * @brief       Start an IOService termination.
+     * @discussion  An IOService object created with Create() may be removed by calling Terminate().
+     *              The termination is asynchronous and will later call Stop() on the service.
+     * @param       options No options are currently defined, pass zero.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	Terminate(
+		uint64_t			 options);
+
+   /*!
+    * @brief       Obtain supportable properties describing the provider chain.
+    * @discussion  Obtain supportable properties describing the provider chain. This will be a subset of registry
+    *              properties the OS considers supportable.
+    *              The array is ordered with a dictionary of properties for each entry in the provider chain from this
+    *              service towards the root.
+    * @param       propertyKeys If only certain property values are need, they may be passed in this array.
+    * @param       properties Returned, retained array of dictionaries of properties or NULL. The caller should release
+    *              this array.
+    * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+    */
+	virtual kern_return_t
+	CopyProviderProperties(
+		OSArray  * propertyKeys,
+		OSArray ** properties);
+
+
+	/*! @function IOCreatePropertyMatchingDictionary
+	 *   @abstract Construct a matching dictionary for property matching.
+	 */
+	static OSDictionary *
+	CreatePropertyMatchingDictionary(const char * key, OSObjectPtr value, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreatePropertyMatchingDictionary
+	 *   @abstract Construct a matching dictionary for property matching.
+	 */
+	static OSDictionary *
+	CreatePropertyMatchingDictionary(const char * key, const char * stringValue, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateKernelClassMatchingDictionary
+	 *   @abstract Construct a matching dictionary for kernel class matching.
+	 */
+	static OSDictionary *
+	CreateKernelClassMatchingDictionary(OSString * className, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateKernelClassMatchingDictionary
+	 *   @abstract Construct a matching dictionary for kernel class matching.
+	 */
+	static OSDictionary *
+	CreateKernelClassMatchingDictionary(const char * className, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateUserClassMatchingDictionary
+	 *   @abstract Construct a matching dictionary for user class matching.
+	 */
+	static OSDictionary *
+	CreateUserClassMatchingDictionary(OSString * className, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateUserClassMatchingDictionary
+	 *   @abstract Construct a matching dictionary for user class matching.
+	 */
+	static OSDictionary *
+	CreateUserClassMatchingDictionary(const char * className, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateNameMatchingDictionary
+	 *   @abstract Construct a matching dictionary for IOService name matching.
+	 */
+	static OSDictionary *
+	CreateNameMatchingDictionary(OSString * serviceName, OSDictionary * matching) LOCALONLY;
+
+	/*! @function IOCreateNameMatchingDictionary
+	 *   @abstract Construct a matching dictionary for IOService name matching.
+	 */
+	static OSDictionary *
+	CreateNameMatchingDictionary(const char * serviceName, OSDictionary * matching) LOCALONLY;
 };
 
 #endif /* ! _IOKIT_UIOSERVICE_H */
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h	2020-02-10 01:18:20.000000000 -0500
@@ -0,0 +1,337 @@
+/* iig(DriverKit-73.100.4) generated from IOServiceNotificationDispatchSource.iig */
+
+/* IOServiceNotificationDispatchSource.iig:1-45 */
+/*
+ * Copyright (c) 2019-2019 Apple Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ *
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+
+#ifndef _IOKIT_UIOSERVICEDISPATCHSOURCE_H
+#define _IOKIT_UIOSERVICEDISPATCHSOURCE_H
+
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */
+#include <DriverKit/OSAction.h>  /* .iig include */
+#include <DriverKit/IOService.h>  /* .iig include */
+
+
+typedef void (^IOServiceNotificationBlock)(uint64_t type, IOService * service, uint64_t options);
+
+enum {
+	kIOServiceNotificationTypeTerminated = 0x00000000,
+	kIOServiceNotificationTypeMatched    = 0x00000001,
+	kIOServiceNotificationTypeLast       = kIOServiceNotificationTypeMatched,
+	kIOServiceNotificationTypeNone       = 0xFFFFFFFF,
+};
+
+/* source class IOServiceNotificationDispatchSource IOServiceNotificationDispatchSource.iig:46-128 */
+
+#if __DOCUMENTATION__
+#define KERNEL IIG_KERNEL
+
+class NATIVE KERNEL IOServiceNotificationDispatchSource : public IODispatchSource
+{
+public:
+
+    /*!
+     * @brief       Create an IOServiceNotificationDispatchSource for IOService matching and termination events.
+     * @param       matching An IOService matching dictionary.
+     * @param       options None defined, pass zero.
+     * @param       queue IODispatchQueue the source is attached to. Note that the ServiceNotificationReady
+     *              handler is invoked on the queue set for the target method
+     *              of the OSAction, not this queue.
+     * @param       source Created source with +1 retain count to be released by the caller.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	static kern_return_t
+	Create(
+		OSDictionary	  *	matching,
+		uint64_t            options,
+	    IODispatchQueue   * queue,
+		IOServiceNotificationDispatchSource ** notification) LOCAL;
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+    /*!
+     * @brief       Control the enable state of the notification.
+     * @param       enable Pass true to enable the source or false to disable.
+     * @param       handler Optional block to be executed after the interrupt has been disabled and any pending
+     *              interrupt handlers completed.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	SetEnableWithCompletion(
+		bool enable,
+		IODispatchSourceCancelHandler handler) override LOCAL;
+
+    /*!
+     * @brief       Cancel all callbacks from the event source.
+     * @discussion  After cancellation, the source can only be freed. It cannot be reactivated.
+     * @param       handler Handler block to be invoked after any callbacks have completed.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	Cancel(IODispatchSourceCancelHandler handler) override LOCAL;
+
+    /*!
+     * @brief       Set the handler block to run when the notification has become ready.
+     * @param       action OSAction instance specifying the callback method. The OSAction object will be retained
+     *              until SetHandler is called again or the event source is cancelled.
+     *              The ServiceNotificationReady handler is invoked on the queue set for the target method of the
+     *              OSAction.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	SetHandler(
+	OSAction * action TYPE(ServiceNotificationReady));
+
+    /*!
+     * @brief       Invoke a block for each notification available in response to ServiceNotificationReady.
+     * @discussion  The IOService object passed to the notification is only retained for the duration of the block.
+     *              It should be retained by the block code if used beyond the invocation.
+     * @param       block to be invoked with each notification
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	kern_return_t
+	DeliverNotifications(IOServiceNotificationBlock block) LOCALONLY;
+
+private:
+	virtual kern_return_t
+	CheckForWork(bool synchronous) override LOCAL;
+
+	virtual void
+	ServiceNotificationReady(
+		OSAction  * action TARGET) LOCAL = 0;
+
+	virtual kern_return_t
+	CopyNextNotification(
+		uint64_t   * type,
+		IOService ** service,
+		uint64_t   * options);
+};
+
+#undef KERNEL
+#else /* __DOCUMENTATION__ */
+
+/* generated class IOServiceNotificationDispatchSource IOServiceNotificationDispatchSource.iig:46-128 */
+
+#define IOServiceNotificationDispatchSource_Create_ID            0xb40d274e974e946aULL
+#define IOServiceNotificationDispatchSource_SetHandler_ID            0xca55c48f95fc6f8eULL
+#define IOServiceNotificationDispatchSource_ServiceNotificationReady_ID            0xfbaa85f2cdb990b4ULL
+#define IOServiceNotificationDispatchSource_CopyNextNotification_ID            0xca420abbda782780ULL
+
+#define IOServiceNotificationDispatchSource_Create_Args \
+        OSDictionary * matching, \
+        uint64_t options, \
+        IODispatchQueue * queue, \
+        IOServiceNotificationDispatchSource ** notification
+
+#define IOServiceNotificationDispatchSource_SetEnableWithCompletion_Args \
+        bool enable, \
+        IODispatchSourceCancelHandler handler
+
+#define IOServiceNotificationDispatchSource_Cancel_Args \
+        IODispatchSourceCancelHandler handler
+
+#define IOServiceNotificationDispatchSource_SetHandler_Args \
+        OSAction * action
+
+#define IOServiceNotificationDispatchSource_CheckForWork_Args \
+        const IORPC rpc, \
+        bool synchronous
+
+#define IOServiceNotificationDispatchSource_ServiceNotificationReady_Args \
+        OSAction * action
+
+#define IOServiceNotificationDispatchSource_CopyNextNotification_Args \
+        uint64_t * type, \
+        IOService ** service, \
+        uint64_t * options
+
+#define IOServiceNotificationDispatchSource_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOServiceNotificationDispatchSource * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        OSDictionary * matching,\
+        uint64_t options,\
+        IODispatchQueue * queue,\
+        IOServiceNotificationDispatchSource ** notification);\
+\
+    kern_return_t\
+    SetHandler(\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    DeliverNotifications(\
+        IOServiceNotificationBlock block);\
+\
+    void\
+    ServiceNotificationReady(\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyNextNotification(\
+        uint64_t * type,\
+        IOService ** service,\
+        uint64_t * options,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Call(IOServiceNotificationDispatchSource_Create_Args);\
+\
+    kern_return_t\
+    SetEnableWithCompletion_Impl(IODispatchSource_SetEnableWithCompletion_Args);\
+\
+    kern_return_t\
+    Cancel_Impl(IODispatchSource_Cancel_Args);\
+\
+    kern_return_t\
+    CheckForWork_Impl(IODispatchSource_CheckForWork_Args);\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+    typedef kern_return_t (*Create_Handler)(IOServiceNotificationDispatchSource_Create_Args);\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        Create_Handler func);\
+\
+    typedef kern_return_t (*SetHandler_Handler)(OSMetaClassBase * target, IOServiceNotificationDispatchSource_SetHandler_Args);\
+    static kern_return_t\
+    SetHandler_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        SetHandler_Handler func);\
+\
+    typedef void (*ServiceNotificationReady_Handler)(OSMetaClassBase * target, IOServiceNotificationDispatchSource_ServiceNotificationReady_Args);\
+    static kern_return_t\
+    ServiceNotificationReady_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        ServiceNotificationReady_Handler func);\
+\
+    typedef kern_return_t (*CopyNextNotification_Handler)(OSMetaClassBase * target, IOServiceNotificationDispatchSource_CopyNextNotification_Args);\
+    static kern_return_t\
+    CopyNextNotification_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        CopyNextNotification_Handler func);\
+\
+
+
+#define IOServiceNotificationDispatchSource_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IOServiceNotificationDispatchSource_Create_Args);\
+\
+    kern_return_t\
+    SetHandler_Impl(IOServiceNotificationDispatchSource_SetHandler_Args);\
+\
+    kern_return_t\
+    CopyNextNotification_Impl(IOServiceNotificationDispatchSource_CopyNextNotification_Args);\
+\
+
+
+#define IOServiceNotificationDispatchSource_VirtualMethods \
+\
+public:\
+\
+    virtual bool\
+    init(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+
+
+
+extern OSMetaClass          * gIOServiceNotificationDispatchSourceMetaClass;
+extern const OSClassLoadInformation IOServiceNotificationDispatchSource_Class;
+
+class IOServiceNotificationDispatchSourceMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+
+class IOServiceNotificationDispatchSourceInterface : public OSInterface
+{
+public:
+};
+
+struct IOServiceNotificationDispatchSource_IVars;
+struct IOServiceNotificationDispatchSource_LocalIVars;
+
+class IOServiceNotificationDispatchSource : public IODispatchSource, public IOServiceNotificationDispatchSourceInterface
+{
+
+    friend class IOServiceNotificationDispatchSourceMetaClass;
+
+public:
+    union
+    {
+        IOServiceNotificationDispatchSource_IVars * ivars;
+        IOServiceNotificationDispatchSource_LocalIVars * lvars;
+    };
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(IOServiceNotificationDispatchSource); };
+
+    using super = IODispatchSource;
+
+    IOServiceNotificationDispatchSource_Methods
+
+    IOServiceNotificationDispatchSource_VirtualMethods
+};
+
+#endif /* !__DOCUMENTATION__ */
+
+/* IOServiceNotificationDispatchSource.iig:130- */
+
+#endif /* ! _IOKIT_UIOSERVICEDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.iig /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.iig
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.iig	2020-02-10 01:10:44.000000000 -0500
@@ -0,0 +1,131 @@
+/*
+ * Copyright (c) 2019-2019 Apple Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ *
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+
+#ifndef _IOKIT_UIOSERVICEDISPATCHSOURCE_H
+#define _IOKIT_UIOSERVICEDISPATCHSOURCE_H
+
+#include <DriverKit/IODispatchQueue.iig>
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+
+
+typedef void (^IOServiceNotificationBlock)(uint64_t type, IOService * service, uint64_t options);
+
+enum {
+	kIOServiceNotificationTypeTerminated = 0x00000000,
+	kIOServiceNotificationTypeMatched    = 0x00000001,
+	kIOServiceNotificationTypeLast       = kIOServiceNotificationTypeMatched,
+	kIOServiceNotificationTypeNone       = 0xFFFFFFFF,
+};
+
+class NATIVE KERNEL IOServiceNotificationDispatchSource : public IODispatchSource
+{
+public:
+
+    /*!
+     * @brief       Create an IOServiceNotificationDispatchSource for IOService matching and termination events.
+     * @param       matching An IOService matching dictionary.
+     * @param       options None defined, pass zero.
+     * @param       queue IODispatchQueue the source is attached to. Note that the ServiceNotificationReady
+     *              handler is invoked on the queue set for the target method
+     *              of the OSAction, not this queue.
+     * @param       source Created source with +1 retain count to be released by the caller.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	static kern_return_t
+	Create(
+		OSDictionary	  *	matching,
+		uint64_t            options,
+	    IODispatchQueue   * queue,
+		IOServiceNotificationDispatchSource ** notification) LOCAL;
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+    /*!
+     * @brief       Control the enable state of the notification.
+     * @param       enable Pass true to enable the source or false to disable.
+     * @param       handler Optional block to be executed after the interrupt has been disabled and any pending
+     *              interrupt handlers completed.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	SetEnableWithCompletion(
+		bool enable,
+		IODispatchSourceCancelHandler handler) override LOCAL;
+
+    /*!
+     * @brief       Cancel all callbacks from the event source.
+     * @discussion  After cancellation, the source can only be freed. It cannot be reactivated.
+     * @param       handler Handler block to be invoked after any callbacks have completed.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	Cancel(IODispatchSourceCancelHandler handler) override LOCAL;
+
+    /*!
+     * @brief       Set the handler block to run when the notification has become ready.
+     * @param       action OSAction instance specifying the callback method. The OSAction object will be retained
+     *              until SetHandler is called again or the event source is cancelled.
+     *              The ServiceNotificationReady handler is invoked on the queue set for the target method of the
+     *              OSAction.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	SetHandler(
+	OSAction * action TYPE(ServiceNotificationReady));
+
+    /*!
+     * @brief       Invoke a block for each notification available in response to ServiceNotificationReady.
+     * @discussion  The IOService object passed to the notification is only retained for the duration of the block.
+     *              It should be retained by the block code if used beyond the invocation.
+     * @param       block to be invoked with each notification
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	kern_return_t
+	DeliverNotifications(IOServiceNotificationBlock block) LOCALONLY;
+
+private:
+	virtual kern_return_t
+	CheckForWork(bool synchronous) override LOCAL;
+
+	virtual void
+	ServiceNotificationReady(
+		OSAction  * action TARGET) LOCAL = 0;
+
+	virtual kern_return_t
+	CopyNextNotification(
+		uint64_t   * type,
+		IOService ** service,
+		uint64_t   * options);
+};
+
+#endif /* ! _IOKIT_UIOSERVICEDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h	2020-01-26 00:14:29.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h	2020-02-09 09:48:29.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOTimerDispatchSource.iig */
+/* iig(DriverKit-73.100.4) generated from IOTimerDispatchSource.iig */
 
 /* IOTimerDispatchSource.iig:1-69 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h	2020-01-28 02:27:40.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h	2020-02-10 01:18:20.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserClient.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserClient.iig */
 
 /* IOUserClient.iig:1-154 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h	2020-01-28 02:18:11.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h	2020-02-10 01:14:17.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserServer.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserServer.iig */
 
 /* IOUserServer.iig:1-36 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h	2020-01-28 02:27:40.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h	2020-02-10 01:14:17.000000000 -0500
@@ -1,6 +1,6 @@
-/* iig(DriverKit-73.100.3) generated from OSAction.iig */
+/* iig(DriverKit-73.100.4) generated from OSAction.iig */
 
-/* OSAction.iig:1-36 */
+/* OSAction.iig:1-37 */
 /*
  * Copyright (c) 2019-2019 Apple Inc. All rights reserved.
  *
@@ -36,8 +36,9 @@
 
 typedef void (^OSActionCancelHandler)(void);
 typedef void (^OSActionAbortedHandler)(void);
+struct OSActionWaitToken;
 
-/* source class OSAction OSAction.iig:37-109 */
+/* source class OSAction OSAction.iig:38-150 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -113,6 +114,46 @@
 	kern_return_t
 	SetAbortedHandler(OSActionAbortedHandler handler) LOCALONLY;
 
+    /*!
+     * @brief       Mark this OSAction to be waited for later with Wait().
+     * @discussion  This call should be made before any possible invocation of the action.
+     *              An OSAction instance only supports one waiter and WillWait() will return an error if already called.
+     * @param       token Opaque value to be passed to a later call to Wait() and EndWait().
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	kern_return_t
+	WillWait(OSActionWaitToken ** token) LOCALONLY;
+
+    /*!
+     * @brief       Discard the OSActionWaitToken for the action.
+     * @discussion  Free any resources needed to wait for the action allocated by WillWait().
+     *              There should be no outstanding invocations of the action when EndWait is called,
+     *              if necessary the action should be canceled before calling EndWait().
+     * @param       token Opaque value to be passed from an earlier call to WillWait().
+     * @return      kIOReturnSuccess on success. kIOReturnAborted if aborted or canceled.
+					kIOReturnTimeout if the deadline was passed. See IOReturn.h for error codes.
+     */
+	kern_return_t
+	EndWait(
+		OSActionWaitToken * token) LOCALONLY;
+
+    /*!
+     * @brief       Wait for the action to be invoked.
+     * @discussion  The current thread is blocked until the action invocation has completed, the action canceled
+					or aborted, or the deadline passed.
+     * @param       token Opaque value to be passed from an earlier call to WillWait().
+     * @param       options Pass one of the kIOTimerClock* options to specify the timebase for the
+     *              deadline.
+     * @param       deadline Pass the time the wait should timeout, or zero for no timeout.
+     * @return      kIOReturnSuccess on success. kIOReturnAborted if aborted or canceled.
+					kIOReturnTimeout if the deadline was passed. See IOReturn.h for error codes.
+     */
+	kern_return_t
+	Wait(
+		OSActionWaitToken * token,
+		uint64_t options,
+		uint64_t deadline) LOCALONLY;
+
 	virtual void
 	Aborted(void) LOCAL;
 };
@@ -120,7 +161,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class OSAction OSAction.iig:37-109 */
+/* generated class OSAction OSAction.iig:38-150 */
 
 #define OSAction_Create_ID            0xaa1fc3ce85ce5497ULL
 #define OSAction_Aborted_ID            0xbfb95094c657d68fULL
@@ -165,6 +206,20 @@
     SetAbortedHandler(\
         OSActionAbortedHandler handler);\
 \
+    kern_return_t\
+    WillWait(\
+        OSActionWaitToken ** token);\
+\
+    kern_return_t\
+    EndWait(\
+        OSActionWaitToken * token);\
+\
+    kern_return_t\
+    Wait(\
+        OSActionWaitToken * token,\
+        uint64_t options,\
+        uint64_t deadline);\
+\
     void\
     Aborted(\
         OSDispatchMethod supermethod = NULL);\
@@ -261,6 +316,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* OSAction.iig:111- */
+/* OSAction.iig:152- */
 
 #endif /* ! _IOKIT_OSACTION_H */
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig	2020-01-28 02:14:03.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig	2020-02-10 01:10:45.000000000 -0500
@@ -33,6 +33,7 @@
 
 typedef void (^OSActionCancelHandler)(void);
 typedef void (^OSActionAbortedHandler)(void);
+struct OSActionWaitToken;
 
 /*!
  * @class OSAction
@@ -105,6 +106,46 @@
 	kern_return_t
 	SetAbortedHandler(OSActionAbortedHandler handler) LOCALONLY;
 
+    /*!
+     * @brief       Mark this OSAction to be waited for later with Wait().
+     * @discussion  This call should be made before any possible invocation of the action.
+     *              An OSAction instance only supports one waiter and WillWait() will return an error if already called.
+     * @param       token Opaque value to be passed to a later call to Wait() and EndWait().
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	kern_return_t
+	WillWait(OSActionWaitToken ** token) LOCALONLY;
+
+    /*!
+     * @brief       Discard the OSActionWaitToken for the action.
+     * @discussion  Free any resources needed to wait for the action allocated by WillWait().
+     *              There should be no outstanding invocations of the action when EndWait is called,
+     *              if necessary the action should be canceled before calling EndWait().
+     * @param       token Opaque value to be passed from an earlier call to WillWait().
+     * @return      kIOReturnSuccess on success. kIOReturnAborted if aborted or canceled.
+					kIOReturnTimeout if the deadline was passed. See IOReturn.h for error codes.
+     */
+	kern_return_t
+	EndWait(
+		OSActionWaitToken * token) LOCALONLY;
+
+    /*!
+     * @brief       Wait for the action to be invoked.
+     * @discussion  The current thread is blocked until the action invocation has completed, the action canceled
+					or aborted, or the deadline passed.
+     * @param       token Opaque value to be passed from an earlier call to WillWait().
+     * @param       options Pass one of the kIOTimerClock* options to specify the timebase for the
+     *              deadline.
+     * @param       deadline Pass the time the wait should timeout, or zero for no timeout.
+     * @return      kIOReturnSuccess on success. kIOReturnAborted if aborted or canceled.
+					kIOReturnTimeout if the deadline was passed. See IOReturn.h for error codes.
+     */
+	kern_return_t
+	Wait(
+		OSActionWaitToken * token,
+		uint64_t options,
+		uint64_t deadline) LOCALONLY;
+
 	virtual void
 	Aborted(void) LOCAL;
 };
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h	2020-01-26 00:15:42.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h	2020-02-09 09:48:29.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSArray.iig */
+/* iig(DriverKit-73.100.4) generated from OSArray.iig */
 
 /* OSArray.iig:1-36 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h	2020-01-26 00:15:41.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h	2020-02-09 09:47:16.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSBoolean.iig */
+/* iig(DriverKit-73.100.4) generated from OSBoolean.iig */
 
 /* OSBoolean.iig:1-64 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h	2020-01-26 00:14:28.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h	2020-02-09 09:48:28.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSCollection.iig */
+/* iig(DriverKit-73.100.4) generated from OSCollection.iig */
 
 /* OSCollection.iig:1-42 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h	2020-01-26 00:14:28.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h	2020-02-09 09:47:16.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSContainer.iig */
+/* iig(DriverKit-73.100.4) generated from OSContainer.iig */
 
 /* OSContainer.iig:1-37 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h	2020-01-26 00:14:28.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h	2020-02-09 09:48:29.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSData.iig */
+/* iig(DriverKit-73.100.4) generated from OSData.iig */
 
 /* OSData.iig:1-37 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h	2020-01-26 00:15:42.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h	2020-02-09 09:48:29.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSDictionary.iig */
+/* iig(DriverKit-73.100.4) generated from OSDictionary.iig */
 
 /* OSDictionary.iig:1-42 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h	2020-01-26 00:15:42.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h	2020-02-09 09:47:16.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSNumber.iig */
+/* iig(DriverKit-73.100.4) generated from OSNumber.iig */
 
 /* OSNumber.iig:1-36 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h	2020-01-28 02:27:40.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h	2020-02-10 01:18:20.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSObject.iig */
+/* iig(DriverKit-73.100.4) generated from OSObject.iig */
 
 /* OSObject.iig:1-145 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h	2020-01-26 00:14:29.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h	2020-02-09 09:47:16.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSSerialization.iig */
+/* iig(DriverKit-73.100.4) generated from OSSerialization.iig */
 
 /* OSSerialization.iig:1-38 */
 /*
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h	2020-01-26 00:14:28.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h	2020-02-09 09:48:28.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from OSString.iig */
+/* iig(DriverKit-73.100.4) generated from OSString.iig */
 
 /* OSString.iig:1-40 */
 /*

```