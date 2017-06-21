#IOKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IODataQueueClient.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IODataQueueClient.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IODataQueueClient.h	2017-05-19 18:30:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IODataQueueClient.h	2017-06-10 18:26:03.000000000 -0400
@@ -32,6 +32,7 @@
 #include <mach/port.h>
 #include <IOKit/IOReturn.h>
 #include <IOKit/IODataQueueShared.h>
+#include <stdint.h> /* uint32_t */
 
 /*!
  * @function IODataQueueDataAvailable
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOInterruptAccounting.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOInterruptAccounting.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOInterruptAccounting.h	2017-05-20 22:00:26.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOInterruptAccounting.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,157 +0,0 @@
-/*
- * Copyright (c) 2014 Apple Computer, Inc. All rights reserved.
- *
- * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
- * 
- * This file contains Original Code and/or Modifications of Original Code
- * as defined in and that are subject to the Apple Public Source License
- * Version 2.0 (the 'License'). You may not use this file except in
- * compliance with the License. The rights granted to you under the License
- * may not be used to create, or enable the creation or redistribution of,
- * unlawful or unlicensed copies of an Apple operating system, or to
- * circumvent, violate, or enable the circumvention or violation of, any
- * terms of an Apple operating system software license agreement.
- * 
- * Please obtain a copy of the License at
- * http://www.opensource.apple.com/apsl/ and read it before using this file.
- * 
- * The Original Code and all software distributed under the License are
- * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
- * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
- * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
- * Please see the License for the specific language governing rights and
- * limitations under the License.
- * 
- * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
- */
-
-#ifndef __IOKIT_IOINTERRUPTACCOUNTING_H
-#define __IOKIT_IOINTERRUPTACCOUNTING_H
-
-#include <IOKit/IOReportTypes.h>
-
-/*
- * This header contains definitions that will be needed by userspace clients of the interrupt accounting
- * mechanisms.
- */
-
-#define IA_INDEX_MAX (255)
-#define IA_INDEX_MASK (0xFFULL)
-#define IA_STATISTIC_INDEX_SHIFT (0ULL)
-#define IA_INTERRUPT_INDEX_SHIFT (16ULL)
-
-/*
- * For the moment, the indices aren't preprocessor visible, so any changes to this code will need to be
- * careful to ensure that the defined number of statistics matches (or is greater than) the actual number
- * of statistics, to avoid channel ID collisions... because that would be bad.
- */
-#define IA_NUM_INTERRUPT_ACCOUNTING_STATISTICS (10)
-
-/*
- * Channel ID related definitions.  These serve to denote the namespace of interrupt accounting in the
- * context of IOReporter-based clients.  Interrupt accounting distinguishes between interrupts based on
- * the nub the interrupt was registered relative to, and the nub relative interrupt index (i.e, the
- * namespace for interrupt accounting is {nub ID, interrupt index}).  IOReporting already knows about
- * nubs (in the context of IOService), however it has no built in knowledge of interrupt accounting.
- * As a result of this, it is the responsibility of the IOReporting client to request any desired
- * statistics on a per-index basis (i.e, if you want to get the first level interrupt count for all
- * interrupts, you must express an interest in the first level interrupt count statistic for index 0, 1,
- * 2, and so on, to a reasonable maximum).
- */
-
-/*
- * These delimit the channel ID namespace for interrupt accounting.
- */
-#define IA_BASE_CHANNEL_ID IOREPORT_MAKEID('I', 'n', 't', 'r', 0, 0, 0, 0) /* First valid channel ID */
-#define IA_MAX_CHANNEL_ID IOREPORT_MAKEID('I', 'n', 't', 'r', 0xFF, 0xFF, 0xFF, 0xFF) /* Last valid channel ID */
-
-/*
- * Given a nub-relative interrupt index (an index into the interrupt specifiers), and the index of a
- * interrupt accounting statistic, returns the channel id for that statistic.
- */
-#define IA_GET_CHANNEL_ID(interruptIndex, statisticIndex) \
-    ((IA_BASE_CHANNEL_ID) + \
-    ((interruptIndex % IA_INDEX_MASK) << IA_INTERRUPT_INDEX_SHIFT) + \
-    ((statisticIndex % IA_INDEX_MASK) << IA_STATISTIC_INDEX_SHIFT))
-
-/*
- * Extracts the interrupt index, given a channel ID.
- */
-#define IA_GET_INTERRUPT_INDEX(channelID) \
-    (((channelID - IA_BASE_CHANNEL_ID) >> IA_INTERRUPT_INDEX_SHIFT) % IA_INDEX_MASK)
-
-/*
- * Extracts the statistic index, given a channel ID.
- */
-#define IA_GET_STATISTIC_INDEX(channelID) \
-    (((channelID - IA_BASE_CHANNEL_ID) >> IA_STATISTIC_INDEX_SHIFT) % IA_INDEX_MASK)
-
-/*
- * This enum defines the basic statistics we gather for each interrupt.  Currently, the information
- * we gather falls into roughly three buckets: interrupt related (counts, times), scheduler related
- * (thread wakeups), and power related (package/cpu state changes).
- *
- * First Level Count: This represents the number of times that this interrupt has fired (more
- *   specifically, the number of times we have run the handler we expect to run in interrupt context).
- *
- * Second Level Count: This represents the number of times we have run any second level handler for
- *   this interrupt (more specifically, the handler we expect to be run in the regular kernel context).
- *
- * First Level Time: This represents the aggregate time spent running the first level handler.  For
- *   some interrupts, this value will be 0, as this is not meant to track time spent running generic
- *   IOKit code for the interrupt (i.e, IOInterruptEventSource code), but instead any custom code run
- *   at the interrupt context (i.e, the filter installed for an IOFilterInterruptEventSource).
- *
- * Second Level CPU Time: This represents the aggregate time spent actually running the second level
- *   handler on the CPU.  As the second level handler may block or be preempted, it is meaningful to
- *   distinguish this from the system time spent handling the interrupt.  As was the case for the
- *   first level handler, this does not attempt to track the time spent running generic IOKit code
- *   (i.e, IOInterruptEventSource code or IOWorkLoop code), but instead attempts to track the time
- *   spent running the handler that was installed.
- *
- * Second Level System Time: This represents the aggregate time spent in the second level handler;
- *   this will include time where the handler was blocked or had been preempted.  This should equate
- *   to the wall time spent handling an interrupt (as long as we don't allow the system to go to
- *   sleep while a second level handler is running).
- *
- * No Thread Wakeups: The number of times that the interrupt did not attempt to wake up a thread
- *   (typically the work loop for the interrupt source is woken up).
- *
- * Total Thread Wakeups: The aggregate number of threads (non-unique) woken up by the interrupt.
- *   If no threads were actually woken up for an interrupt (i.e, the work loop thread was already
- *   runnable), this value will not change.
- *
- * Package Wakeups: The number of times that this interrupt woke up the package (as defined by the
- *   scheduler).
- *
- * CPU Wakeups: The number of times that this interrupt woke up a CPU (forcing it to go through the
- *   reset path).
- *
- * Idle Exits: The number of times that this interrupt forced a CPU out of the idle loop (the CPU
- *   had to exit an idle state to handle the interrupt, but it did not need to go through the reset
- *   path).
- */
-enum {
-    kInterruptAccountingFirstLevelCountIndex = 0, /* Number of times we invoked the top level handler */
-    kInterruptAccountingSecondLevelCountIndex, /* Number of times we invoked the workloop action */
-    kInterruptAccountingFirstLevelTimeIndex, /* Time spent in the top level handler, if one was installed */
-    kInterruptAccountingSecondLevelCPUTimeIndex, /* CPU time spent in the workloop action */
-    kInterruptAccountingSecondLevelSystemTimeIndex, /* System time spent in the workloop action */
-    kInterruptAccountingNoThreadWakeupsIndex, /* Number of first level (filter) invocations that did not wake up a thread */
-    kInterruptAccountingTotalThreadWakeupsIndex, /* Number of actual thread wakeups caused by this interrupt */
-    kInterruptAccountingPackageWakeupsIndex, /* Number of times this interrupt woke up the package */
-    kInterruptAccountingCPUWakeupsIndex, /* Number of times this interrupt woke up a CPU */
-    kInterruptAccountingIdleExitsIndex, /* Number of times this interrupt forced a CPU out of the idle loop */
-    kInterruptAccountingInvalidStatisticIndex /* Sentinel value for checking for a nonsensical index */
-};
-
-/*
- * IOReporting group name; exposed publicly for the purpose of getting channels by group
- * name; other strings (subgroup names, statistic names) are not exposed, as we may want
- * to change them in the future.
- */
-#define kInterruptAccountingGroupName "Interrupt Statistics (by index)"
-
-#endif /* __IOKIT_IOINTERRUPTACCOUNTING_PRIVATE_H */
-
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2017-05-20 22:10:27.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2017-06-14 00:14:30.000000000 -0400
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     52
+#define IOGRAPHICSTYPES_REV     54
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
@@ -281,6 +281,10 @@
     kIOFBLimitHDCPAttribute             = 'hdcp',
 
     kIOFBStop                           = 'stop',
+
+    kIOFBRedGammaScaleAttribute         = 'gslr',    // as of IOGRAPHICSTYPES_REV 54
+    kIOFBGreenGammaScaleAttribute       = 'gslg',    // as of IOGRAPHICSTYPES_REV 54
+    kIOFBBlueGammaScaleAttribute        = 'gslb',    // as of IOGRAPHICSTYPES_REV 54
 };
 
 // <rdar://problem/29184178> IOGraphics: Implement display state attribute for deteriming display state post wake
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDBase.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDBase.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDBase.h	2017-05-19 18:30:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDBase.h	2017-06-10 18:26:03.000000000 -0400
@@ -25,6 +25,8 @@
 #define _IOKIT_HID_IOHIDBASE_H_
 
 #include <IOKit/hid/IOHIDKeys.h>
+#include <IOKit/IOTypes.h> /* IOOptionBits */
+#include <stdint.h> /* uint32_t */
 
 __BEGIN_DECLS
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDevice.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDevice.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDevice.h	2017-05-19 18:30:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDevice.h	2017-06-10 18:26:03.000000000 -0400
@@ -164,7 +164,7 @@
     @result     Returns CFTypeRef containing the property.
 */
 CF_EXPORT
-CFTypeRef IOHIDDeviceGetProperty(
+CFTypeRef _Nullable IOHIDDeviceGetProperty(
                                 IOHIDDeviceRef                  device, 
                                 CFStringRef                     key)
 AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDQueue.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDQueue.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDQueue.h	2017-05-19 18:30:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDQueue.h	2017-06-10 18:26:03.000000000 -0400
@@ -249,7 +249,7 @@
     @result     Returns valid IOHIDValueRef if data is available.
 */
 CF_EXPORT
-IOHIDValueRef IOHIDQueueCopyNextValue(
+IOHIDValueRef _Nullable IOHIDQueueCopyNextValue(
                                 IOHIDQueueRef                   queue)
 AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
 
@@ -267,7 +267,7 @@
     @result     Returns valid IOHIDValueRef if data is available.
 */
 CF_EXPORT
-IOHIDValueRef IOHIDQueueCopyNextValueWithTimeout(
+IOHIDValueRef _Nullable IOHIDQueueCopyNextValueWithTimeout(
                                 IOHIDQueueRef                   queue,
                                 CFTimeInterval                  timeout)
 AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
@@ -277,4 +277,4 @@
 
 __END_DECLS
 
-#endif /* _IOKIT_HID_IOHIDQUEUE_USER_H */
\ No newline at end of file
+#endif /* _IOKIT_HID_IOHIDQUEUE_USER_H */
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h	2017-05-20 22:14:05.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h	2017-06-14 00:16:14.000000000 -0400
@@ -283,6 +283,13 @@
 
 #define kIOHIDMessageOpenedByEventSystem  iokit_vendor_specific_msg(1)
 
+/*!
+ @defined kIOHIDMessageRelayServiceInterfaceActive
+ @abstract message from IOHIDDevice to indicate that the IOHIDRelayService's USB interface is active.
+ */
+
+#define kIOHIDMessageRelayServiceInterfaceActive     iokit_vendor_specific_msg(2)
+
 
 __END_DECLS
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/i2c/IOI2CInterface.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/i2c/IOI2CInterface.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/i2c/IOI2CInterface.h	2017-05-20 22:10:27.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/i2c/IOI2CInterface.h	2017-06-14 00:14:30.000000000 -0400
@@ -23,6 +23,9 @@
 #ifndef _IOKIT_IOI2CINTERFACE_H
 #define _IOKIT_IOI2CINTERFACE_H
 
+#include <IOKit/IOTypes.h> /* IOOptionBits */
+#include <stdint.h> /* uint32_t */
+
 /* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
 
 typedef struct IOI2CRequest IOI2CRequest;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h	2017-05-19 18:30:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h	2017-06-10 18:26:03.000000000 -0400
@@ -29,6 +29,7 @@
 #define _IOKIT_IOPOWERSOURCES_H
 
 #include <sys/cdefs.h>
+#include <CoreFoundation/CoreFoundation.h> /* CFTimeInterval, CFArrayRef, CFDictionaryRef, CFRunLoopSourceRef */
 __BEGIN_DECLS
 
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h	2017-05-07 01:58:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h	2017-06-10 18:27:51.000000000 -0400
@@ -4253,7 +4253,7 @@
     /*!
      @function SetDeviceIdlePolicy
      @abstract   Define an idling policy for the interface.
-     @discussion This method is called to enforce an an idle policy for the device. Note, the device does not have to be open to use this function.
+     @discussion This method is called to enforce an an idle policy for the device.  Note, the idle policy is only active while the interface is open and is reset when closed.
      @availability This function is only available with IOUSBInterfaceInterface800 and above.
      @param      self Pointer to the IOUSBInterfaceInterface.
      @param      deviceIdleTimeout The amount of time in ms a device is idle before it can be suspended.  Use 0 to prevent suspending an idle device.
@@ -4264,7 +4264,7 @@
     /*!
      @function SetPipeIdlePolicy
      @abstract   Define an idling policy for the interface.
-     @discussion This method is called to enforce an an idle policy for the pipes. Note, the device does not have to be open to use this function.
+     @discussion This method is called to enforce an an idle policy for the pipes. Note, the idle policy is only active while the interface is open and is reset when closed.
      @availability This function is only available with IOUSBInterfaceInterface800 and above.
      @param      self Pointer to the IOUSBInterfaceInterface.
      @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).

```