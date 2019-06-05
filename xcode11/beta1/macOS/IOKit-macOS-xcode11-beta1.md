#IOKit.framework

``` diff
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/IOKitKeys.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h
--- /tmp/59329-18111/IOKit.framework/Headers/IOKitKeys.h	2019-06-05 16:02:05.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitKeys.h	2019-05-24 17:54:47.000000000 -0700
@@ -86,6 +86,17 @@
 #define kIOMatchCategoryKey             "IOMatchCategory"
 #define kIODefaultMatchCategoryKey      "IODefaultMatchCategory"
 
+#define kIOServiceRematchPropertiesKey  "IOServiceRematchProperties"
+
+// Entitlements to check against dext process
+// Property is an array, one or more of which may match, of:
+//   an array of entitlement strings, all must be present
+// Any array can be a single string.
+#define kIOServiceDEXTEntitlementsKey   "IOServiceDEXTEntitlements"
+
+// When possible, defer matching of this driver until kextd has started.
+#define kIOMatchDeferKey                                "IOMatchDefer"
+
 // IOService default user client class, for loadable user clients
 #define kIOUserClientClassKey           "IOUserClientClass"
 
@@ -97,6 +108,8 @@
 #define kIOUserClientSharedInstanceKey          "IOUserClientSharedInstance"
 // diagnostic string describing the creating task
 #define kIOUserClientCreatorKey         "IOUserClientCreator"
+// the expected cdhash value of the userspace driver executable
+#define kIOUserServerCDHashKey          "IOUserServerCDHash"
 
 // IOService notification types
 #define kIOPublishNotification          "IOServicePublish"
@@ -160,6 +173,7 @@
 #define kIOPlatformUUIDKey      "IOPlatformUUID"        // (OSString)
 
 // IODTNVRAM property keys
+#define kIONVRAMBootArgsKey             "boot-args"
 #define kIONVRAMDeletePropertyKey       "IONVRAM-DELETE-PROPERTY"
 #define kIONVRAMSyncNowPropertyKey      "IONVRAM-SYNCNOW-PROPERTY"
 #define kIONVRAMActivateCSRConfigPropertyKey    "IONVRAM-ARMCSR-PROPERTY"
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/IOKitServer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitServer.h
--- /tmp/59329-18111/IOKit.framework/Headers/IOKitServer.h	2019-06-05 16:02:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitServer.h	2019-05-24 17:54:47.000000000 -0700
@@ -71,8 +71,8 @@
 	kIOCatalogAddDriversNoMatch,
 	kIOCatalogRemoveDrivers,
 	kIOCatalogRemoveDriversNoMatch,
-	kIOCatalogStartMatching,
-	kIOCatalogRemoveKernelLinker,
+	kIOCatalogStartMatching__Removed,
+	kIOCatalogRemoveKernelLinker__Removed,
 	kIOCatalogKextdActive,
 	kIOCatalogKextdFinishedLaunching,
 	kIOCatalogResetDrivers,
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/IORPC.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IORPC.h
--- /tmp/59329-18111/IOKit.framework/Headers/IORPC.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IORPC.h	2019-05-24 17:54:47.000000000 -0700
@@ -0,0 +1,141 @@
+/*
+ * Copyright (c) 2018 Apple Inc. All rights reserved.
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
+
+#ifndef _IORPC_H
+#define _IORPC_H
+
+#include <stdint.h>
+
+
+#include <mach/message.h>
+
+
+
+typedef uint64_t OSObjectRef;
+typedef uint64_t OSPointer;
+
+enum{
+	kIORPCMessageRemote     = 0x00000001,
+	kIORPCMessageLocalHost  = 0x00000002,
+	kIORPCMessageKernel     = 0x00000004,
+	kIORPCMessageOneway     = 0x00000008,
+	kIORPCMessageObjectRefs = 0x00000010,
+	kIORPCMessageOnqueue    = 0x00000020,
+	kIORPCMessageError      = 0x00000040,
+};
+
+enum{
+	kIORPCMessageIDKernel   = (1ULL << 63),
+};
+
+struct IORPCMessageMach {
+	mach_msg_header_t          msgh;
+	mach_msg_body_t            msgh_body;
+	mach_msg_port_descriptor_t objects[0];
+};
+typedef struct IORPCMessageMach IORPCMessageMach;
+
+struct IORPCMessage {
+	uint64_t         msgid;
+	uint64_t         flags;
+	uint64_t         objectRefs;
+	OSObjectRef      object;
+	uint8_t          data[0];
+};
+typedef struct IORPCMessage IORPCMessage;
+
+#define IORPCMessageCount(m, count)    (IORPCMessage *) \
+	(((uintptr_t) (m))                              \
+	    + sizeof(IORPCMessageMach)                  \
+	    + (count) * sizeof(mach_msg_port_descriptor_t))
+
+#define IORPCMessage(m)         (IORPCMessage *)        \
+	IORPCMessageCount((m), (m)->msgh_body.msgh_descriptor_count)
+
+
+struct IORPCMessageErrorReturnContent {
+	IORPCMessage  hdr;
+	kern_return_t _result;
+	uint32_t      pad;
+};
+
+#pragma pack(4)
+struct IORPCMessageErrorReturn {
+	IORPCMessageMach mach;
+	IORPCMessageErrorReturnContent content;
+};
+#pragma pack()
+
+
+class OSMetaClassBase;
+struct IORPC;
+typedef kern_return_t (*OSDispatchMethod)(OSMetaClassBase * self, const IORPC rpc);
+
+struct IORPC {
+	IORPCMessageMach * message;
+	IORPCMessageMach * reply;
+	uint32_t           sendSize;
+	uint32_t           replySize;
+};
+typedef struct IORPC IORPC;
+
+enum {
+	kOSClassCanRemote   = 0x00000001,
+};
+
+struct OSClassDescription {
+	uint32_t    descriptionSize;
+
+	char        name[96];
+	char        superName[96];
+
+	uint32_t    methodOptionsSize;
+	uint32_t    methodOptionsOffset;
+	uint32_t    metaMethodOptionsSize;
+	uint32_t    metaMethodOptionsOffset;
+	uint32_t    queueNamesSize;
+	uint32_t    queueNamesOffset;
+	uint32_t    methodNamesSize;
+	uint32_t    methodNamesOffset;
+	uint32_t    metaMethodNamesSize;
+	uint32_t    metaMethodNamesOffset;
+
+	uint64_t    flags;
+
+	uint64_t    resv1[8];
+
+	uint64_t    methodOptions[0];
+	uint64_t    metaMethodOptions[0];
+
+	char        dispatchNames[0];
+	char        methodNames[0];
+	char        metaMethodNames[0];
+};
+
+#endif /* _IORPC_H */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/IOReturn.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOReturn.h
--- /tmp/59329-18111/IOKit.framework/Headers/IOReturn.h	2019-06-05 16:02:05.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOReturn.h	2019-05-24 17:54:49.000000000 -0700
@@ -40,8 +40,10 @@
 extern "C" {
 #endif
 
+
 #include <mach/error.h>
 
+
 typedef kern_return_t           IOReturn;
 
 #ifndef sys_iokit
@@ -67,6 +69,7 @@
 #define sub_iokit_thunderbolt             err_sub(29)
 #define sub_iokit_graphics_acceleration   err_sub(30)
 #define sub_iokit_keystore                err_sub(31)
+#define sub_iokit_apfs                    err_sub(33)
 #define sub_iokit_platform                err_sub(0x2A)
 #define sub_iokit_audio_video             err_sub(0x45)
 #define sub_iokit_cec                     err_sub(0x46)
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/IOTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h
--- /tmp/59329-18111/IOKit.framework/Headers/IOTypes.h	2019-06-05 16:02:05.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h	2019-05-24 17:54:47.000000000 -0700
@@ -28,6 +28,7 @@
 #ifndef __IOKIT_IOTYPES_H
 #define __IOKIT_IOTYPES_H
 
+
 #ifndef IOKIT
 #define IOKIT 1
 #endif /* !IOKIT */
@@ -43,7 +44,11 @@
 
 #ifndef NULL
 #if defined (__cplusplus)
+#if __cplusplus >= 201103L
+#define NULL nullptr
+#else
 #define NULL    0
+#endif
 #else
 #define NULL ((void *)0)
 #endif
@@ -157,6 +162,7 @@
 typedef io_object_t     io_iterator_t;
 typedef io_object_t     io_registry_entry_t;
 typedef io_object_t     io_service_t;
+typedef io_object_t     uext_object_t;
 
 #define IO_OBJECT_NULL  ((io_object_t) 0)
 
@@ -174,32 +180,38 @@
 	kIOCopybackCache            = 3,
 	kIOWriteCombineCache        = 4,
 	kIOCopybackInnerCache       = 5,
-	kIOPostedWrite              = 6
+	kIOPostedWrite              = 6,
+	kIORealTimeCache            = 7,
+	kIOPostedReordered          = 8,
+	kIOPostedCombinedReordered  = 9,
 };
 
 // IOMemory mapping options
 enum {
-	kIOMapAnywhere              = 0x00000001,
+	kIOMapAnywhere                = 0x00000001,
 
-	kIOMapCacheMask             = 0x00000700,
-	kIOMapCacheShift            = 8,
-	kIOMapDefaultCache          = kIODefaultCache       << kIOMapCacheShift,
-	kIOMapInhibitCache          = kIOInhibitCache       << kIOMapCacheShift,
-	kIOMapWriteThruCache        = kIOWriteThruCache     << kIOMapCacheShift,
-	kIOMapCopybackCache         = kIOCopybackCache      << kIOMapCacheShift,
-	kIOMapWriteCombineCache     = kIOWriteCombineCache  << kIOMapCacheShift,
-	kIOMapCopybackInnerCache    = kIOCopybackInnerCache << kIOMapCacheShift,
-	kIOMapPostedWrite           = kIOPostedWrite        << kIOMapCacheShift,
-
-	kIOMapUserOptionsMask       = 0x00000fff,
-
-	kIOMapReadOnly              = 0x00001000,
-
-	kIOMapStatic                = 0x01000000,
-	kIOMapReference             = 0x02000000,
-	kIOMapUnique                = 0x04000000,
-	kIOMapPrefault              = 0x10000000,
-	kIOMapOverwrite     = 0x20000000
+	kIOMapCacheMask               = 0x00000f00,
+	kIOMapCacheShift              = 8,
+	kIOMapDefaultCache            = kIODefaultCache            << kIOMapCacheShift,
+	kIOMapInhibitCache            = kIOInhibitCache            << kIOMapCacheShift,
+	kIOMapWriteThruCache          = kIOWriteThruCache          << kIOMapCacheShift,
+	kIOMapCopybackCache           = kIOCopybackCache           << kIOMapCacheShift,
+	kIOMapWriteCombineCache       = kIOWriteCombineCache       << kIOMapCacheShift,
+	kIOMapCopybackInnerCache      = kIOCopybackInnerCache      << kIOMapCacheShift,
+	kIOMapPostedWrite             = kIOPostedWrite             << kIOMapCacheShift,
+	kIOMapRealTimeCache           = kIORealTimeCache           << kIOMapCacheShift,
+	kIOMapPostedReordered         = kIOPostedReordered         << kIOMapCacheShift,
+	kIOMapPostedCombinedReordered = kIOPostedCombinedReordered << kIOMapCacheShift,
+
+	kIOMapUserOptionsMask         = 0x00000fff,
+
+	kIOMapReadOnly                = 0x00001000,
+
+	kIOMapStatic                  = 0x01000000,
+	kIOMapReference               = 0x02000000,
+	kIOMapUnique                  = 0x04000000,
+	kIOMapPrefault                = 0x10000000,
+	kIOMapOverwrite               = 0x20000000
 };
 
 /*! @enum Scale Factors
@@ -232,4 +244,5 @@
 }
 #endif
 
+
 #endif /* ! __IOKIT_IOTYPES_H */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/IOUserServer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOUserServer.h
--- /tmp/59329-18111/IOKit.framework/Headers/IOUserServer.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOUserServer.h	2019-05-24 17:54:47.000000000 -0700
@@ -0,0 +1,93 @@
+/*
+ * Copyright (c) 2019 Apple Inc. All rights reserved.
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
+
+#ifndef _IOUSERSERVER_H
+#define _IOUSERSERVER_H
+
+#include <IOKit/IORPC.h>
+
+#define kIOUserClassKey        "IOUserClass"
+#define kIOUserServerClassKey  "IOUserServer"
+#define kIOUserServerNameKey   "IOUserServerName"
+#define kIOUserServerTagKey    "IOUserServerTag"
+// the expected cdhash value of the userspace driver executable
+#define kIOUserServerCDHashKey "IOUserServerCDHash"
+
+enum{
+	kIOKitUserServerClientType  = 0x99000003,
+};
+
+enum{
+	kIOUserServerMethodRegisterClass = 0x0001000,
+	kIOUserServerMethodStart         = 0x0001001,
+	kIOUserServerMethodRegister      = 0x0001002,
+};
+
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+class OSObject;
+
+#define OSObject_Instantiate_ID       0x0000000100000001ULL
+
+enum {
+	kOSObjectRPCRemote = 0x00000001,
+	kOSObjectRPCKernel = 0x00000002,
+};
+
+struct OSObject_Instantiate_Msg_Content {
+	IORPCMessage hdr;
+};
+
+struct OSObject_Instantiate_Rpl_Content {
+	IORPCMessage  hdr;
+	kern_return_t _result;
+	uint32_t      pad;
+	uint64_t      flags;
+	char          classname[64];
+	uint64_t      methods[0];
+};
+
+#pragma pack(4)
+struct OSObject_Instantiate_Msg {
+	IORPCMessageMach mach;
+	mach_msg_port_descriptor_t objects[1];
+	OSObject_Instantiate_Msg_Content content;
+};
+struct OSObject_Instantiate_Rpl {
+	IORPCMessageMach mach;
+	mach_msg_port_descriptor_t objects[0];
+	OSObject_Instantiate_Rpl_Content content;
+};
+#pragma pack()
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+#endif /* _IOUSERSERVER_H */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/graphics/IOGraphicsTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h
--- /tmp/59329-18111/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2019-06-05 16:02:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2019-05-24 18:05:01.000000000 -0700
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     67
+#define IOGRAPHICSTYPES_REV     71
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
@@ -288,6 +288,8 @@
     kIOFBBlueGammaScaleAttribute        = 'gslb',    // as of IOGRAPHICSTYPES_REV 54
 
     kIOFBHDRMetaDataAttribute           = 'hdrm',    // as of IOGRAPHICSTYPES_REV 64
+
+    kIOBuiltinPanelPowerAttribute       = 'pnlp',    // as of IOGRAPHICSTYPES_REV 71
 };
 
 enum {
@@ -460,6 +462,9 @@
  * @field bitsPerColorComponent 2017 Timing Features - ERS 2-58 (6.3.1)
  * @field colorimetry 2017 Timing Features - ERS 2-58 (6.3.1)
  * @field dynamicRange 2017 Timing Features - ERS 2-58 (6.3.1)
+ * @field dscCompressedBitsPerPixel 2018 Timing Features - ERS 2-63 (6.3.1)
+ * @field dscSliceHeight 2018 Timing Features - ERS 2-63 (6.3.1)
+ * @field dscSliceWidth 2018 Timing Features - ERS 2-63 (6.3.1)
  * @field __reservedB Reserved set to zero.
  */
 
@@ -508,8 +513,11 @@
     UInt16      bitsPerColorComponent;
     UInt16      colorimetry;
     UInt16      dynamicRange;
-
-    UInt32      __reservedB[4];                 // Init to 0
+    
+    UInt16      dscCompressedBitsPerPixel;
+    UInt16      dscSliceHeight;
+    UInt16      dscSliceWidth;
+    UInt16      __reservedB[5];                 // Init to 0
 };
 typedef struct IODetailedTimingInformationV2 IODetailedTimingInformationV2;
 typedef struct IODetailedTimingInformationV2 IODetailedTimingInformation;
@@ -595,7 +603,7 @@
 #pragma pack(pop)
 
 /*!
- * @struct IODisplayTimingRange
+ * @struct IODisplayTimingRangeV1
  * @abstract A structure defining the limits and attributes of a display or framebuffer.
  * @discussion This structure is used to define the limits for modes programmed as detailed timings by the OS. The VESA EDID is useful background information for many of these fields. A data property with this structure under the key kIOFBTimingRangeKey in a framebuffer will allow the OS to program detailed timings that fall within its range.
  * @field __reservedA Set to zero.
@@ -679,7 +687,7 @@
  * @field __reservedF Set to zero.
  */
 
-struct IODisplayTimingRange
+struct IODisplayTimingRangeV1
 {
     UInt32      __reservedA[2];                 // Init to 0
     UInt32      version;                        // Init to 0
@@ -763,7 +771,136 @@
 
     UInt32      __reservedF[1];                    // Init to 0
 };
-typedef struct IODisplayTimingRange  IODisplayTimingRange;
+    
+typedef struct IODisplayTimingRangeV1 IODisplayTimingRangeV1;
+/*!
+ * @struct IODisplayTimingRangeV2
+ * @abstract A structure defining the limits and attributes of DSC capabilities in a  framebuffer.
+ * @discussion This structure is used to define the limits for DSC enabled modes programmed as detailed timings by the OS. The VESA DSC spec is useful background information for many of these fields.
+ * @field maxBandwidth Maximum permitted bandwidth of the given topology in bits per second.
+ * @field dscMinSliceHeight Minimum slice Height, in units of line.
+ * @field dscMaxSliceHeight Maximum slice Height, in units of line.
+ * @field dscMinSliceWidth  Minimum slice width, in units of line.
+ * @field dscMaxSliceWidth  Maximum slice width, in units of line.
+ * @field dscMinSlicePerLine Minimum slice per Line.
+ * @field dscMaxSlicePerLine Maximum slice per Line.
+ * @field dscMinBPC  Minimum Bits per component, in units of bits.
+ * @field dscMaxBPC  Maximum Bits per component, in units of bits.
+ * @field dscMinBPP  Minimum target bits/pixel, in bpp.
+ * @field dscMaxBPP  Maximum target bits/pixel, in bpp.
+ * @field dscVBR     VBR mode, 0:disabled 1:enabled.
+ * @field dscBlockPredEnable  DSC BP is user or not, 0: not used, 1: used.
+ * @field __reservedF  Set to zero.
+ */
+struct IODisplayTimingRangeV2
+{
+    UInt32      __reservedA[2];                 // Init to 0
+    UInt32      version;                        // Init to 0
+    UInt32      __reservedB[5];                 // Init to 0
+    
+    UInt64      minPixelClock;                  // Min dot clock in Hz
+    UInt64      maxPixelClock;                  // Max dot clock in Hz
+    
+    UInt32      maxPixelError;                  // Max dot clock error
+    UInt32      supportedSyncFlags;
+    UInt32      supportedSignalLevels;
+    UInt32      supportedSignalConfigs;
+    
+    UInt32      minFrameRate;                   // Hz
+    UInt32      maxFrameRate;                   // Hz
+    UInt32      minLineRate;                    // Hz
+    UInt32      maxLineRate;                    // Hz
+    
+    UInt32      maxHorizontalTotal;             // Clocks - Maximum total (active + blanking)
+    UInt32      maxVerticalTotal;               // Clocks - Maximum total (active + blanking)
+    UInt32      __reservedD[2];                 // Init to 0
+    
+    UInt8       charSizeHorizontalActive;
+    UInt8       charSizeHorizontalBlanking;
+    UInt8       charSizeHorizontalSyncOffset;
+    UInt8       charSizeHorizontalSyncPulse;
+    
+    UInt8       charSizeVerticalActive;
+    UInt8       charSizeVerticalBlanking;
+    UInt8       charSizeVerticalSyncOffset;
+    UInt8       charSizeVerticalSyncPulse;
+    
+    UInt8       charSizeHorizontalBorderLeft;
+    UInt8       charSizeHorizontalBorderRight;
+    UInt8       charSizeVerticalBorderTop;
+    UInt8       charSizeVerticalBorderBottom;
+    
+    UInt8       charSizeHorizontalTotal;                // Character size for active + blanking
+    UInt8       charSizeVerticalTotal;                  // Character size for active + blanking
+    UInt16      __reservedE;                            // Reserved (Init to 0)
+    
+    UInt32      minHorizontalActiveClocks;
+    UInt32      maxHorizontalActiveClocks;
+    UInt32      minHorizontalBlankingClocks;
+    UInt32      maxHorizontalBlankingClocks;
+    
+    UInt32      minHorizontalSyncOffsetClocks;
+    UInt32      maxHorizontalSyncOffsetClocks;
+    UInt32      minHorizontalPulseWidthClocks;
+    UInt32      maxHorizontalPulseWidthClocks;
+    
+    UInt32      minVerticalActiveClocks;
+    UInt32      maxVerticalActiveClocks;
+    UInt32      minVerticalBlankingClocks;
+    UInt32      maxVerticalBlankingClocks;
+    
+    UInt32      minVerticalSyncOffsetClocks;
+    UInt32      maxVerticalSyncOffsetClocks;
+    UInt32      minVerticalPulseWidthClocks;
+    UInt32      maxVerticalPulseWidthClocks;
+    
+    UInt32      minHorizontalBorderLeft;
+    UInt32      maxHorizontalBorderLeft;
+    UInt32      minHorizontalBorderRight;
+    UInt32      maxHorizontalBorderRight;
+    
+    UInt32      minVerticalBorderTop;
+    UInt32      maxVerticalBorderTop;
+    UInt32      minVerticalBorderBottom;
+    UInt32      maxVerticalBorderBottom;
+    UInt32      maxNumLinks;                       // number of links, if zero, assume link 1
+    UInt32      minLink0PixelClock;                // min pixel clock for link 0 (kHz)
+    UInt32      maxLink0PixelClock;                // max pixel clock for link 0 (kHz)
+    UInt32      minLink1PixelClock;                // min pixel clock for link 1 (kHz)
+    UInt32      maxLink1PixelClock;                // max pixel clock for link 1 (kHz)
+    
+    UInt16      supportedPixelEncoding;
+    UInt16      supportedBitsPerColorComponent;
+    UInt16      supportedColorimetryModes;
+    UInt16      supportedDynamicRangeModes;
+    
+    UInt32      __reservedF[1];                    // Init to 0
+    UInt64      maxBandwidth;
+    UInt32      dscMinSliceHeight;
+    UInt32      dscMaxSliceHeight;
+    UInt32      dscMinSliceWidth;
+    UInt32      dscMaxSliceWidth;
+    UInt32      dscMinSlicePerLine;
+    UInt32      dscMaxSlicePerLine;
+    UInt16      dscMinBPC;
+    UInt16      dscMaxBPC;
+    UInt16      dscMinBPP;
+    UInt16      dscMaxBPP;
+    UInt8       dscVBR;
+    UInt8       dscBlockPredEnable;
+    UInt32      __reservedC[6];
+};
+    
+typedef struct IODisplayTimingRangeV2 IODisplayTimingRangeV2;
+
+
+typedef struct IODisplayTimingRangeV2 IODisplayTimingRange;
+
+enum {
+    // IOTimingRange version
+    kIOTimingRangeV2      = 0x00000002,
+    kIOTimingRangeV1      = 0x00000000
+};
 
 enum {
     // supportedPixelEncoding
@@ -835,7 +972,8 @@
     kIOAnalogSetupExpected    = 0x00000002,
     kIOInterlacedCEATiming    = 0x00000004,
     kIONTSCTiming             = 0x00000008,
-    kIOPALTiming              = 0x00000010
+    kIOPALTiming              = 0x00000010,
+    kIODSCBlockPredEnable     = 0x00000020,
 };
 
 enum {
@@ -911,6 +1049,7 @@
     kConnectionEnable                   = 'enab',
     kConnectionCheckEnable              = 'cena',
     kConnectionProbe                    = 'prob',
+    kConnectionIgnore                   = '\0igr',
     kConnectionChanged                  = 'chng',
     kConnectionPower                    = 'powr',
     kConnectionPostWake                 = 'pwak',
@@ -1081,7 +1220,8 @@
     // connection types for IOServiceOpen
     kIOFBServerConnectType              = 0,
     kIOFBSharedConnectType              = 1,
-    kIOGDiagnoseConnectType             = 38744,  // On Display Wrangler
+    kIOGDiagnoseGTraceType              = 11452,  // On Display Wrangler
+    kIOGDiagnoseConnectType             = 38744,
 };
 
 enum {
@@ -1230,7 +1370,7 @@
     // MCCS
     kIOFBMCCSInterruptType                  = 'mccs',
     // early vram notification
-    kIOFBWakeInterruptType                  = 'vwak'
+    kIOFBWakeInterruptType                  = 'vwak',
 };
 
 // IOAppleTimingID's
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDevice.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDDevice.h	2019-06-05 16:02:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDevice.h	2019-05-21 23:46:31.000000000 -0700
@@ -36,16 +36,6 @@
     IOHIDDevice is also a CFType object and as such conforms to all the 
     conventions expected such object.
     <p>
-    This documentation assumes that you have a basic understanding of the 
-    material contained in <a href="http://developer.apple.com/documentation/DeviceDrivers/Conceptual/AccessingHardware/index.html"><i>Accessing Hardware From Applications</i></a>
-    For definitions of I/O Kit terms used in this documentation, such as 
-    matching dictionary, family, and driver, see the overview of I/O Kit terms 
-    and concepts n the "Device Access and the I/O Kit" chapter of 
-    <i>Accessing Hardware From Applications</i>.
-
-    This documentation also assumes you have read <a href="http://developer.apple.com/documentation/DeviceDrivers/HumanInterfaceDeviceForceFeedback-date.html"><i>Human Interface Device & Force Feedback</i></a>.
-    Please review documentation before using this reference.
-    <p>
     All of the information described in this document is contained in the header 
     file <font face="Courier New,Courier,Monaco">IOHIDDevice.h</font> found at 
     <font face="Courier New,Courier,Monaco">/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDevice.h</font>.
@@ -240,9 +230,142 @@
                                 CFStringRef                     runLoopMode)
 AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
 
+/*!
+ * @function IOHIDDeviceSetDispatchQueue
+ *
+ * @abstract
+ * Sets the dispatch queue to be associated with the IOHIDDevice.
+ * This is necessary in order to receive asynchronous events from the kernel.
+ *
+ * @discussion
+ * An IOHIDDevice should not be associated with both a runloop and
+ * dispatch queue. A call to IOHIDDeviceSetDispatchQueue should only be made once.
+ *
+ * If a dispatch queue is set but never used, a call to IOHIDDeviceCancel followed
+ * by IOHIDDeviceActivate should be performed in that order.
+ *
+ * After a dispatch queue is set, the IOHIDDevice must make a call to activate
+ * via IOHIDDeviceActivate and cancel via IOHIDDeviceCancel. All calls to "Register"
+ * functions should be done before activation and not after cancellation.
+ *
+ * @param device
+ * Reference to an IOHIDDevice
+ *
+ * @param queue
+ * The dispatch queue to which the event handler block will be submitted.
+ */
+CF_EXPORT
+void IOHIDDeviceSetDispatchQueue(
+                                IOHIDDeviceRef                  device,
+                                dispatch_queue_t                queue)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDDeviceSetCancelHandler
+ *
+ * @abstract
+ * Sets a cancellation handler for the dispatch queue associated with
+ * IOHIDDeviceSetDispatchQueue.
+ *
+ * @discussion
+ * The cancellation handler (if specified) will be will be submitted to the
+ * device's dispatch queue in response to a call to IOHIDDeviceCancel after
+ * all the events have been handled.
+ *
+ * IOHIDDeviceSetCancelHandler should not be used when scheduling with
+ * a run loop.
+ *
+ * The IOHIDDeviceRef should only be released after the device has been
+ * cancelled, and the cancel handler has been called. This is to ensure all
+ * asynchronous objects are released. For example:
+ *
+ *     dispatch_block_t cancelHandler = dispatch_block_create(0, ^{
+ *         CFRelease(device);
+ *     });
+ *     IOHIDDeviceSetCancelHandler(device, cancelHandler);
+ *     IOHIDDeviceActivate(device);
+ *     IOHIDDeviceCancel(device);
+ *
+ * @param device
+ * Reference to an IOHIDDevice.
+ *
+ * @param handler
+ * The cancellation handler block to be associated with the dispatch queue.
+ */
+CF_EXPORT
+void IOHIDDeviceSetCancelHandler(
+                                 IOHIDDeviceRef                 device,
+                                 dispatch_block_t               handler)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDDeviceActivate
+ *
+ * @abstract
+ * Activates the IOHIDDevice object.
+ *
+ * @discussion
+ * An IOHIDDevice object associated with a dispatch queue is created
+ * in an inactive state. The object must be activated in order to
+ * receive asynchronous events from the kernel.
+ *
+ * A dispatch queue must be set via IOHIDDeviceSetDispatchQueue before
+ * activation.
+ *
+ * An activated device must be cancelled via IOHIDDeviceCancel. All calls
+ * to "Register" functions should be done before activation
+ * and not after cancellation.
+ *
+ * Calling IOHIDDeviceActivate on an active IOHIDDevice has no effect.
+ *
+ * @param device
+ * Reference to an IOHIDDevice
+ */
+CF_EXPORT
+void IOHIDDeviceActivate(
+                                 IOHIDDeviceRef                 device)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDDeviceCancel
+ *
+ * @abstract
+ * Cancels the IOHIDDevice preventing any further invocation
+ * of its event handler block.
+ *
+ * @discussion
+ * Cancelling prevents any further invocation of the event handler block for
+ * the specified dispatch queue, but does not interrupt an event handler
+ * block that is already in progress.
+ *
+ * Explicit cancellation of the IOHIDDevice is required, no implicit
+ * cancellation takes place.
+ *
+ * Calling IOHIDDeviceCancel on an already cancelled queue has no effect.
+ *
+ * The IOHIDDeviceRef should only be released after the device has been
+ * cancelled, and the cancel handler has been called. This is to ensure all
+ * asynchronous objects are released. For example:
+ *
+ *     dispatch_block_t cancelHandler = dispatch_block_create(0, ^{
+ *         CFRelease(device);
+ *     });
+ *     IOHIDDeviceSetCancelHandler(device, cancelHandler);
+ *     IOHIDDeviceActivate(device);
+ *     IOHIDDeviceCancel(device);
+ *
+ * @param device
+ * Reference to an IOHIDDevice
+ */
+CF_EXPORT
+void IOHIDDeviceCancel(
+                                 IOHIDDeviceRef                 device)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
 /*! @function   IOHIDDeviceRegisterRemovalCallback
     @abstract   Registers a callback to be used when a IOHIDDevice is removed.
     @discussion In most cases this occurs when a device is unplugged.
+                If a dispatch queue is set, this call must occur before activation.
     @param      device Reference to an IOHIDDevice.
     @param      callback Pointer to a callback method of type IOHIDCallback.
     @param      context Pointer to data to be passed to the callback.
@@ -262,6 +385,7 @@
                 reports.  If more specific element values are desired, you can 
                 specify matching criteria via IOHIDDeviceSetInputValueMatching
                 and IOHIDDeviceSetInputValueMatchingMultiple.
+                If a dispatch queue is set, this call must occur before activation.
     @param      device Reference to an IOHIDDevice.
     @param      callback Pointer to a callback method of type IOHIDValueCallback.
     @param      context Pointer to data to be passed to the callback.
@@ -278,6 +402,7 @@
                 by the device.
     @discussion An input report is an interrupt driver report issued by the 
                 device.
+                If a dispatch queue is set, this call must occur before activation.
     @param      device Reference to an IOHIDDevice.
     @param      report Pointer to preallocated buffer in which to copy inbound
                 report data.
@@ -300,6 +425,7 @@
                 by the device.
     @discussion An input report is an interrupt driver report issued by the 
                 device.
+                If a dispatch queue is set, this call must occur before activation.
     @param      device Reference to an IOHIDDevice.
     @param      report Pointer to preallocated buffer in which to copy inbound
                 report data.
@@ -327,6 +453,7 @@
                 restart the matching process using the revised criteria.  If 
                 interested in multiple, specific device elements, please defer to
                 using IOHIDDeviceSetInputValueMatchingMultiple.
+                If a dispatch queue is set, this call must occur before activation.
     @param      device Reference to an IOHIDDevice.
     @param      matching CFDictionaryRef containg device matching criteria.
 */
@@ -341,7 +468,8 @@
                 IOHIDDeviceRegisterInputValueCallback.
     @discussion Matching keys are prefixed by kIOHIDElement and declared in 
                 <IOKit/hid/IOHIDKeys.h>.  This method is useful if interested 
-                in multiple, specific elements .
+                in multiple, specific elements.
+                If a dispatch queue is set, this call must occur before activation.
     @param      device Reference to an IOHIDDevice.
     @param      multiple CFArrayRef containing multiple CFDictionaryRef objects
                 containg input element matching criteria.
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDDeviceKeys.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDeviceKeys.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDDeviceKeys.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDeviceKeys.h	2019-05-22 14:08:42.000000000 -0700
@@ -0,0 +1,228 @@
+/*
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * Copyright (c) 2019 Apple Computer, Inc.  All Rights Reserved.
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef IOHIDDeviceKeys_h
+#define IOHIDDeviceKeys_h
+
+/*!
+ * @define kIOHIDTransportKey
+ *
+ * @abstract
+ * Number property that describes the transport of the device.
+ */
+#define kIOHIDTransportKey "Transport"
+
+/*!
+ * @define kIOHIDVendorIDKey
+ *
+ * @abstract
+ * Number property that describes the vendor ID of the device.
+ */
+#define kIOHIDVendorIDKey "VendorID"
+
+/*!
+ * @define kIOHIDProductIDKey
+ *
+ * @abstract
+ * Number property that describes the product ID of the device.
+ */
+#define kIOHIDProductIDKey "ProductID"
+
+/*!
+ * @define kIOHIDVersionNumberKey
+ *
+ * @abstract
+ * Number property that describes the version number of the device.
+ */
+#define kIOHIDVersionNumberKey "VersionNumber"
+
+/*!
+ * @define kIOHIDManufacturerKey
+ *
+ * @abstract
+ * String property that describes the manufacturer of the device.
+ */
+#define kIOHIDManufacturerKey "Manufacturer"
+
+/*!
+ * @define kIOHIDProductKey
+ *
+ * @abstract
+ * String property that describes the product of the device.
+ */
+#define kIOHIDProductKey "Product"
+
+/*!
+ * @define kIOHIDSerialNumberKey
+ *
+ * @abstract
+ * String property that describes the serial number of the device.
+ */
+#define kIOHIDSerialNumberKey "SerialNumber"
+
+/*!
+ * @define kIOHIDCountryCodeKey
+ *
+ * @abstract
+ * Number property that describes the country code of the device.
+ */
+#define kIOHIDCountryCodeKey "CountryCode"
+
+/*!
+ * @define kIOHIDLocationIDKey
+ *
+ * @abstract
+ * Number property that describes the location ID of the device.
+ */
+#define kIOHIDLocationIDKey "LocationID"
+
+/*!
+ * @define kIOHIDDeviceUsagePairsKey
+ *
+ * @abstract
+ * Array property that describes the top level usages of the device. The array
+ * will have dictionaries of usage pages/usages of each top level collection
+ * that exists on the device.
+ */
+#define kIOHIDDeviceUsagePairsKey "DeviceUsagePairs"
+
+/*!
+ * @define kIOHIDDeviceUsageKey
+ *
+ * @abstract
+ * Number property used in the device usage pairs array above. Describes a
+ * usage of the device.
+ */
+#define kIOHIDDeviceUsageKey "DeviceUsage"
+
+/*!
+ * @define kIOHIDDeviceUsagePageKey
+ *
+ * @abstract
+ * Number property used in the device usage pairs array above. Describes a
+ * usage page of the device.
+ */
+#define kIOHIDDeviceUsagePageKey "DeviceUsagePage"
+
+/*!
+ * @define kIOHIDPrimaryUsageKey
+ *
+ * @abstract
+ * Number property that describes the primary usage page of the device.
+ */
+#define kIOHIDPrimaryUsageKey "PrimaryUsage"
+
+/*!
+ * @define kIOHIDPrimaryUsagePageKey
+ *
+ * @abstract
+ * Number property that describes the primary usage of the device.
+ */
+#define kIOHIDPrimaryUsagePageKey "PrimaryUsagePage"
+
+/*!
+ * @define kIOHIDMaxInputReportSizeKey
+ *
+ * @abstract
+ * Number property that describes the max input report size of the device. This
+ * is derived from the report descriptor data provided in the
+ * kIOHIDReportDescriptorKey key.
+ */
+#define kIOHIDMaxInputReportSizeKey "MaxInputReportSize"
+
+/*!
+ * @define kIOHIDMaxOutputReportSizeKey
+ *
+ * @abstract
+ * Number property that describes the max output report size of the device. This
+ * is derived from the report descriptor data provided in the
+ * kIOHIDReportDescriptorKey key.
+ */
+#define kIOHIDMaxOutputReportSizeKey "MaxOutputReportSize"
+
+/*!
+ * @define kIOHIDMaxFeatureReportSizeKey
+ *
+ * @abstract
+ * Number property that describes the max feature report size of the device.
+ * This is derived from the report descriptor data provided in the
+ * kIOHIDReportDescriptorKey key.
+ */
+#define kIOHIDMaxFeatureReportSizeKey "MaxFeatureReportSize"
+
+/*!
+ * @define kIOHIDReportIntervalKey
+ *
+ * @abstract
+ * Number property set on the device from a client that describes the interval
+ * at which the client wishes to receive reports. It is up to the device to
+ * determine how to handle this key, if it chooses to do so.
+ */
+#define kIOHIDReportIntervalKey "ReportInterval"
+
+/*!
+ * @define kIOHIDBatchIntervalKey
+ *
+ * @abstract
+ * Number property set on the device from a client that describes the interval
+ * at which the client wishes to receive batched reports. It is up to the device
+ * to determine how to handle this key, if it chooses to do so.
+ */
+#define kIOHIDBatchIntervalKey "BatchInterval"
+
+/*!
+ * @define kIOHIDRequestTimeoutKey
+ *
+ * @abstract
+ * Number property that describes the request timeout for get/setReport calls.
+ * It is up to the device to determine how to handle this key, if it chooses to
+ * do so.
+ */
+#define kIOHIDRequestTimeoutKey "RequestTimeout"
+
+/*!
+ * @define kIOHIDReportDescriptorKey
+ *
+ * @abstract
+ * Data property that describes the report descriptor of the device.
+ */
+#define kIOHIDReportDescriptorKey "ReportDescriptor"
+
+/*!
+ * @define kIOHIDBuiltInKey
+ *
+ * @abstract
+ * Number property that describes if the device is built in.
+ */
+#define kIOHIDBuiltInKey "Built-In"
+
+/*!
+ * @define kIOHIDPhysicalDeviceUniqueIDKey
+ *
+ * @abstract
+ * String property that describes a unique identifier of the device.
+ */
+#define kIOHIDPhysicalDeviceUniqueIDKey "PhysicalDeviceUniqueID"
+
+#endif /* IOHIDDeviceKeys_h */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDDeviceTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDeviceTypes.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDDeviceTypes.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDeviceTypes.h	2019-05-24 18:06:06.000000000 -0700
@@ -0,0 +1,294 @@
+/*
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * Copyright (c) 2019 Apple Computer, Inc.  All Rights Reserved.
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef IOHIDDeviceTypes_h
+#define IOHIDDeviceTypes_h
+
+#include <TargetConditionals.h>
+
+#if TARGET_OS_DRIVERKIT
+#include <DriverKit/IOTypes.h>
+#include <DriverKit/IOReturn.h>
+#else
+#include <IOKit/IOReturn.h>
+#include <IOKit/IOTypes.h>
+#endif // TARGET_OS_DRIVERKIT
+
+/*!
+ * @typedef IOHIDReportType
+ *
+ * @abstract
+ * Describes different type of HID reports.
+ */
+enum IOHIDReportType {
+    kIOHIDReportTypeInput = 0,
+    kIOHIDReportTypeOutput,
+    kIOHIDReportTypeFeature,
+    kIOHIDReportTypeCount
+};
+typedef enum IOHIDReportType IOHIDReportType;
+
+/*!
+ * @typedef IOHIDElementCommitDirection
+ *
+ * @abstract
+ * Commit direction passed in to the commit() function of an IOHIDElement.
+ *
+ * @field kIOHIDElementCommitDirectionIn
+ * Passing in kIOHIDElementCommitDirectionIn will issue a getReport call to the
+ * device, and the element  will be updated with the value retrieved by the
+ * device. The value can be accessed via the getValue() or getDataValue()
+ * functions.
+ *
+ * @field kIOHIDElementCommitDirectionOut
+ * Passing in kIOHIDElementCommitDirectionOut will issue a setReport call to the
+ * device. Before issuing this call, the desired value should be set on the
+ * element with the setValue() or setDataValue() functions.
+ */
+typedef enum {
+    kIOHIDElementCommitDirectionIn,
+    kIOHIDElementCommitDirectionOut
+} IOHIDElementCommitDirection;
+
+/*!
+ * @typedef IOHIDElementCookie
+ *
+ * @abstract
+ * Abstract data type used as a unique identifier for an element.
+ */
+#ifdef __LP64__
+typedef uint32_t IOHIDElementCookie;
+#else
+typedef void * IOHIDElementCookie;
+#endif
+
+/*!
+ * @typedef IOHIDElementType
+ *
+ * @abstract
+ * Describes different types of HID elements.
+ *
+ * @discussion
+ * Used by the IOHIDFamily to identify the type of element processed.
+ * Represented by the key kIOHIDElementTypeKey in the dictionary describing the
+ * element.
+ *
+ * @field kIOHIDElementTypeInput_Misc
+ * Misc input data field or varying size.
+ *
+ * @field kIOHIDElementTypeInput_Button
+ * One bit input data field.
+ *
+ * @field kIOHIDElementTypeInput_Axis
+ * Input data field used to represent an axis.
+ *
+ * @field kIOHIDElementTypeInput_ScanCodes
+ * Input data field used to represent a scan code or usage selector.
+ *
+ * @field kIOHIDElementTypeInput_NULL
+ * Input data field used to represent the end of an input report when receiving
+ * input elements.
+ *
+ * @field kIOHIDElementTypeOutput
+ * Used to represent an output data field in a report.
+ *
+ * @field kIOHIDElementTypeFeature
+ * Describes input and output elements not intended for consumption by the end
+ * user.
+ *
+ * @field kIOHIDElementTypeCollection
+ * Element used to identify a relationship between two or more elements.
+ */
+enum IOHIDElementType {
+    kIOHIDElementTypeInput_Misc        = 1,
+    kIOHIDElementTypeInput_Button      = 2,
+    kIOHIDElementTypeInput_Axis        = 3,
+    kIOHIDElementTypeInput_ScanCodes   = 4,
+    kIOHIDElementTypeInput_NULL        = 5,
+    kIOHIDElementTypeOutput            = 129,
+    kIOHIDElementTypeFeature           = 257,
+    kIOHIDElementTypeCollection        = 513
+};
+typedef enum IOHIDElementType IOHIDElementType;
+
+enum {
+    kIOHIDElementFlagsConstantMask        = 0x0001,
+    kIOHIDElementFlagsVariableMask        = 0x0002,
+    kIOHIDElementFlagsRelativeMask        = 0x0004,
+    kIOHIDElementFlagsWrapMask            = 0x0008,
+    kIOHIDElementFlagsNonLinearMask       = 0x0010,
+    kIOHIDElementFlagsNoPreferredMask     = 0x0020,
+    kIOHIDElementFlagsNullStateMask       = 0x0040,
+    kIOHIDElementFlagsVolativeMask        = 0x0080,
+    kIOHIDElementFlagsBufferedByteMask    = 0x0100
+};
+typedef uint32_t IOHIDElementFlags;
+
+/*!
+ * @typedef IOHIDElementCollectionType
+ *
+ * @abstract
+ * Describes different types of HID collections.
+ *
+ * @discussion
+ * Collections identify a relationship between two or more elements.
+ *
+ * @field kIOHIDElementCollectionTypePhysical
+ * Used for a set of data items that represent data points collected at one
+ * geometric point.
+ *
+ * @field kIOHIDElementCollectionTypeApplication
+ * Identifies item groups serving different purposes in a single device.
+ *
+ * @field kIOHIDElementCollectionTypeLogical
+ * Used when a set of data items form a composite data structure.
+ *
+ * @field kIOHIDElementCollectionTypeReport
+ * Wraps all the fields in a report.
+ *
+ * @field kIOHIDElementCollectionTypeNamedArray
+ * Contains an array of selector usages.
+ *
+ * @field kIOHIDElementCollectionTypeUsageSwitch
+ * Modifies the meaning of the usage it contains.
+ *
+ * @field kIOHIDElementCollectionTypeUsageModifier
+ * Modifies the meaning of the usage attached to the encompassing collection.
+ */
+enum IOHIDElementCollectionType{
+    kIOHIDElementCollectionTypePhysical    = 0x00,
+    kIOHIDElementCollectionTypeApplication,
+    kIOHIDElementCollectionTypeLogical,
+    kIOHIDElementCollectionTypeReport,
+    kIOHIDElementCollectionTypeNamedArray,
+    kIOHIDElementCollectionTypeUsageSwitch,
+    kIOHIDElementCollectionTypeUsageModifier
+};
+typedef enum IOHIDElementCollectionType IOHIDElementCollectionType;
+
+/*!
+ * @typedef IOHIDValueScaleType
+ *
+ * @abstract
+ * Describes different types of scaling that can be performed on element values.
+ *
+ * @field kIOHIDValueScaleTypeCalibrated
+ * Type for value that is scaled with respect to the calibration properties.
+ *
+ * @field kIOHIDValueScaleTypePhysical
+ * Type for value that is scaled with respect to the physical min and physical
+ * max of the element.
+ *
+ * @field kIOHIDValueScaleTypeExponent
+ * Type for value that is scaled with respect to the element's unit exponent.
+ */
+enum {
+    kIOHIDValueScaleTypeCalibrated,
+    kIOHIDValueScaleTypePhysical,
+    kIOHIDValueScaleTypeExponent
+};
+typedef uint32_t IOHIDValueScaleType;
+
+/*!
+ * @typedef IOHIDValueOptions
+ *
+ * @abstract
+ * Describes options for gathering element values.
+ *
+ * @field kIOHIDValueOptionsFlagRelativeSimple
+ * Compares against previous value
+ */
+enum {
+    kIOHIDValueOptionsFlagRelativeSimple    = (1<<0),
+    kIOHIDValueOptionsFlagPrevious          = (1<<1),
+    kIOHIDValueOptionsUpdateElementValues   = (1<<2)
+};
+typedef uint32_t IOHIDValueOptions;
+
+/*!
+ * @typedef IOHIDCompletionAction
+ *
+ * @abstract Function called when set/get report completes
+ *
+ * @param target
+ * The target specified in the IOHIDCompletion struct.
+ *
+ * @param parameter
+ * The parameter specified in the IOHIDCompletion struct.
+ *
+ * @param status
+ * Completion status
+ */
+typedef void (*IOHIDCompletionAction)(void *target,
+                                      void *parameter,
+                                      IOReturn status,
+                                      uint32_t bufferSizeRemaining);
+
+/*!
+ * @typedef IOHIDCompletion
+ *
+ * @abstract
+ * Struct spefifying action to perform when set/get report completes.
+ *
+ * @var target
+ * The target to pass to the action function.
+ *
+ * @var action
+ * The function to call.
+ *
+ * @var parameter
+ * The parameter to pass to the action function.
+ */
+typedef struct IOHIDCompletion {
+    void *target;
+    IOHIDCompletionAction action;
+    void *parameter;
+} IOHIDCompletion;
+
+/*!
+ * @abstract
+ * Option bits for IOHIDDevice::handleReport, IOHIDDevice::getReport, and
+ * IOHIDDevice::setReport
+ *
+ * @field kIOHIDReportOptionNotInterrupt
+ * Tells method that the report passed was not interrupt driven.
+ */
+enum
+{
+    kIOHIDReportOptionNotInterrupt      = 0x100,
+    kIOHIDReportOptionVariableSize      = 0x200
+};
+
+/*!
+ * @typedef HIDReportCommandType
+ *
+ * @abstract
+ * Type of the report command for DriverKit driver
+ */
+typedef enum {
+    kIOHIDReportCommandSetReport,
+    kIOHIDReportCommandGetReport
+} HIDReportCommandType;
+
+#endif /* IOHIDDeviceTypes_h */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDEventServiceKeys.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDEventServiceKeys.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDEventServiceKeys.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDEventServiceKeys.h	2019-05-24 18:06:05.000000000 -0700
@@ -0,0 +1,83 @@
+/*
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * Copyright (c) 2019 Apple Computer, Inc.  All Rights Reserved.
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef IOHIDEventServiceKeys_h
+#define IOHIDEventServiceKeys_h
+
+/*!
+ * @define kIOHIDPointerAccelerationKey
+ *
+ * @abstract
+ * Number property that contains the pointer acceleration value.
+ */
+#define kIOHIDPointerAccelerationKey "HIDPointerAcceleration"
+
+/*!
+ * @define kIOHIDPointerAccelerationTypeKey
+ *
+ * @abstract
+ * String property containing the type of acceleration for pointer.
+ * Supported types are:
+ *      <code>kIOHIDPointerAccelerationKey</code>
+ *      <code>kIOHIDMouseScrollAccelerationKey</code>
+ *      <code>kIOHIDTrackpadAccelerationType</code>
+ */
+#define kIOHIDPointerAccelerationTypeKey "HIDPointerAccelerationType"
+
+/*!
+ * @define kIOHIDMouseScrollAccelerationKey
+ *
+ * @abstract
+ * Number property that contains the mouse scroll acceleration value.
+ */
+#define kIOHIDMouseScrollAccelerationKey "HIDMouseScrollAcceleration"
+
+/*!
+ * @define kIOHIDMouseAccelerationTypeKey
+ *
+ * @abstract
+ * Number property that contains the mouse acceleration value.
+ */
+#define kIOHIDMouseAccelerationTypeKey "HIDMouseAcceleration"
+
+/*!
+ * @define kIOHIDScrollAccelerationKey
+ *
+ * @abstract
+ * Number property that contains the scroll acceleration value.
+ */
+#define kIOHIDScrollAccelerationKey "HIDScrollAcceleration"
+
+/*!
+ * @define kIOHIDScrollAccelerationTypeKey
+ *
+ * @abstract
+ * Number property containing the type of acceleration for scroll.
+ * Supported types are:
+ *      <code>kIOHIDMouseScrollAccelerationKey</code>
+ *      <code>kIOHIDTrackpadScrollAccelerationKey</code>
+ */
+#define kIOHIDScrollAccelerationTypeKey "HIDScrollAccelerationType"
+
+#endif /* IOHIDDeviceTypes_h */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDEventServiceTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDEventServiceTypes.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDEventServiceTypes.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDEventServiceTypes.h	2019-05-24 18:06:06.000000000 -0700
@@ -0,0 +1,74 @@
+/*
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * Copyright (c) 2019 Apple Computer, Inc.  All Rights Reserved.
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef IOHIDEventServiceTypes_h
+#define IOHIDEventServiceTypes_h
+
+/*!
+ * @typedef IOHIDKeyboardEventOptions
+ *
+ * @abstract
+ * Keyboard event options passed in to dispatchKeyboardEvent function in
+ * IOHIDEventService.
+ *
+ * @field kIOHIDKeyboardEventOptionsNoKeyRepeat
+ * Default behavior for keyboard events is to repeat keys if the key has been
+ * held down for a certain amount of time defined in system preferences. Pass
+ * in this option to not apply key repeat logic to this event.
+ */
+typedef enum {
+    kIOHIDKeyboardEventOptionsNoKeyRepeat   = (1 << 8),
+} IOHIDKeyboardEventOptions;
+
+/*!
+ * @typedef IOHIDPointerEventOptions
+ *
+ * @abstract
+ * Pointer event options passed in to dispatch(Relative/Absolute)PointerEvent
+ * function in IOHIDEventService.
+ *
+ * @field kIOHIDPointerEventOptionsNoAcceleration
+ * Pointer events are subject to an acceleration algorithm. Pass in this option
+ * if you do not wish to have acceleration logic applied to the pointer event.
+ */
+typedef enum {
+    kIOHIDPointerEventOptionsNoAcceleration = (1 << 8),
+} IOHIDPointerEventOptions;
+
+/*!
+ * @typedef IOHIDScrollEventOptions
+ *
+ * @abstract
+ * Scroll event options passed in to dispatchScrollEvent function in
+ * IOHIDEventService.
+ *
+ * @field kIOHIDScrollEventOptionsNoAcceleration
+ * Scroll events are subject to an acceleration algorithm. Pass in this option
+ * if you do not wish to have acceleration logic applied to the scroll event.
+ */
+typedef enum {
+    kIOHIDScrollEventOptionsNoAcceleration  = (1 << 8),
+} IOHIDScrollEventOptions;
+
+#endif /* IOHIDEventServiceTypes_h */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDKeys.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDKeys.h	2019-06-05 16:02:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h	2019-05-24 18:06:05.000000000 -0700
@@ -30,6 +30,8 @@
 #include <IOKit/IOReturn.h>
 #include <IOKit/IOMessage.h>
 #include <IOKit/hid/IOHIDProperties.h>
+#include <IOKit/hid/IOHIDDeviceTypes.h>
+#include <IOKit/hid/IOHIDDeviceKeys.h>
 
 __BEGIN_DECLS
 
@@ -71,34 +73,12 @@
         instead add an array or dictionaries referenced by kIOHIDDeviceUsagePairsKey to his 
         matching dictionary.
 */
-#define kIOHIDTransportKey                  "Transport"
-#define kIOHIDVendorIDKey                   "VendorID"
 #define kIOHIDVendorIDSourceKey             "VendorIDSource"
-#define kIOHIDProductIDKey                  "ProductID"
-#define kIOHIDVersionNumberKey              "VersionNumber"
-#define kIOHIDManufacturerKey               "Manufacturer"
-#define kIOHIDProductKey                    "Product"
-#define kIOHIDSerialNumberKey               "SerialNumber"
-#define kIOHIDCountryCodeKey                "CountryCode"
 #define kIOHIDStandardTypeKey               "StandardType"
-#define kIOHIDLocationIDKey                 "LocationID"
-#define kIOHIDDeviceUsageKey                "DeviceUsage"
-#define kIOHIDDeviceUsagePageKey            "DeviceUsagePage"
-#define kIOHIDDeviceUsagePairsKey           "DeviceUsagePairs"
-#define kIOHIDPrimaryUsageKey               "PrimaryUsage"
-#define kIOHIDPrimaryUsagePageKey           "PrimaryUsagePage"
-#define kIOHIDMaxInputReportSizeKey         "MaxInputReportSize"
-#define kIOHIDMaxOutputReportSizeKey        "MaxOutputReportSize"
-#define kIOHIDMaxFeatureReportSizeKey       "MaxFeatureReportSize"
-#define kIOHIDReportIntervalKey             "ReportInterval"
 #define kIOHIDSampleIntervalKey             "SampleInterval"
-#define kIOHIDBatchIntervalKey              "BatchInterval"
-#define kIOHIDRequestTimeoutKey             "RequestTimeout"
-#define kIOHIDReportDescriptorKey           "ReportDescriptor"
 #define kIOHIDResetKey                      "Reset"
 #define kIOHIDKeyboardLanguageKey           "KeyboardLanguage"
 #define kIOHIDAltHandlerIdKey               "alt_handler_id"
-#define kIOHIDBuiltInKey                    "Built-In"
 #define kIOHIDDisplayIntegratedKey          "DisplayIntegrated"
 #define kIOHIDProductIDMaskKey              "ProductIDMask"
 #define kIOHIDProductIDArrayKey             "ProductIDArray"
@@ -106,14 +86,13 @@
 #define kIOHIDCategoryKey                   "Category"
 #define kIOHIDMaxResponseLatencyKey         "MaxResponseLatency"
 #define kIOHIDUniqueIDKey                   "UniqueID"
-#define kIOHIDPhysicalDeviceUniqueIDKey     "PhysicalDeviceUniqueID"
 #define kIOHIDModelNumberKey                "ModelNumber"
 
 
 #define kIOHIDTransportUSBValue                 "USB"
 #define kIOHIDTransportBluetoothValue           "Bluetooth"
 #define kIOHIDTransportBluetoothLowEnergyValue  "BluetoothLowEnergy"
-#define kIOHIDTransportAIDBValue                "AIDB"
+#define kIOHIDTransportAIDBValue                "AID"
 #define kIOHIDTransportI2CValue                 "I2C"
 #define kIOHIDTransportSPIValue                 "SPI"
 #define kIOHIDTransportSerialValue              "Serial"
@@ -232,97 +211,11 @@
 #define kIOHIDElementCalibrationGranularityKey      "CalibrationGranularity"
 
 /*!
-    @typedef IOHIDElementCookie
-    @abstract Abstract data type used as a unique identifier for an element.
-*/
-#ifdef __LP64__
-    typedef uint32_t IOHIDElementCookie;
-#else
-    typedef void * IOHIDElementCookie;
-#endif
-
-/*!
-  @typedef IOHIDElementType
-  @abstract Describes different types of HID elements.
-  @discussion Used by the IOHIDFamily to identify the type of
-  element processed.  Represented by the key kIOHIDElementTypeKey in the 
-    dictionary describing the element.
-  @constant kIOHIDElementTypeInput_Misc
-    Misc input data field or varying size.
-  @constant kIOHIDElementTypeInput_Button 
-    One bit input data field.
-  @constant kIOHIDElementTypeInput_Axis 
-    Input data field used to represent an axis.
-  @constant kIOHIDElementTypeInput_ScanCodes
-    Input data field used to represent a scan code or usage selector.
-  @constant kIOHIDElementTypeOutput
-    Used to represent an output data field in a report.
-  @constant kIOHIDElementTypeFeature
-    Describes input and output elements not intended for 
-    consumption by the end user.
-  @constant kIOHIDElementTypeCollection
-    Element used to identify a relationship between two or more elements.
-*/
-enum IOHIDElementType {
-    kIOHIDElementTypeInput_Misc        = 1,
-    kIOHIDElementTypeInput_Button      = 2,
-    kIOHIDElementTypeInput_Axis        = 3,
-    kIOHIDElementTypeInput_ScanCodes   = 4,
-    kIOHIDElementTypeOutput            = 129,
-    kIOHIDElementTypeFeature           = 257,
-    kIOHIDElementTypeCollection        = 513
-};
-typedef enum IOHIDElementType IOHIDElementType;
-
-/*!
-  @typedef IOHIDElementCollectionType
-  @abstract Describes different types of HID collections.
-  @discussion Collections identify a relationship between two or more
-    elements.
-  @constant kIOHIDElementCollectionTypePhysical   
-    Used for a set of data items that represent data points 
-    collected at one geometric point.
-  @constant kIOHIDElementCollectionTypeApplication 
-    Identifies item groups serving different purposes in a single device.
-  @constant kIOHIDElementCollectionTypeLogical
-    Used when a set of data items form a composite data structure.
-  @constant kIOHIDElementCollectionTypeReport 
-    Wraps all the fields in a report.
-  @constant kIOHIDElementCollectionTypeNamedArray 
-    Contains an array of selector usages.
-  @constant kIOHIDElementCollectionTypeUsageSwitch 
-    Modifies the meaning of the usage it contains.
-  @constant kIOHIDElementCollectionTypeUsageModifier 
-    Modifies the meaning of the usage attached to the encompassing collection.
-*/
-enum IOHIDElementCollectionType{
-    kIOHIDElementCollectionTypePhysical    = 0x00,
-    kIOHIDElementCollectionTypeApplication,
-    kIOHIDElementCollectionTypeLogical,
-    kIOHIDElementCollectionTypeReport,
-    kIOHIDElementCollectionTypeNamedArray,
-    kIOHIDElementCollectionTypeUsageSwitch,
-    kIOHIDElementCollectionTypeUsageModifier
-};
-typedef enum IOHIDElementCollectionType IOHIDElementCollectionType;
-
-
-/*!
-  @typedef IOHIDReportType
-  @abstract Describes different type of HID reports.
-  @discussion Used by the IOHIDFamily to identify the type of
-    report being processed.
-  @constant kIOHIDReportTypeInput Input report.
-  @constant kIOHIDReportTypeOutput Output report.
-  @constant kIOHIDReportTypeFeature Feature report.
-*/
-enum IOHIDReportType{
-    kIOHIDReportTypeInput = 0,
-    kIOHIDReportTypeOutput,
-    kIOHIDReportTypeFeature,
-    kIOHIDReportTypeCount
-};
-typedef enum IOHIDReportType IOHIDReportType;
+    @defined kIOHIDKeyboardSupportsEscKey
+    @abstract Describe if keyboard device supports esc key.
+    @discussion Keyboard devices having full HID keyboard descriptor can specify if esc key is actually supported or not. For new macs with TouchBar this is ideal scenario where keyboard descriptor by defaultspecifies presence of esc key but through given property client can check if key is present or not
+ */
+#define kIOHIDKeyboardSupportsEscKey                 "HIDKeyboardSupportsEscKey"
 
 /*!
   @typedef IOHIDOptionsType
@@ -352,20 +245,6 @@
 };
 typedef uint32_t IOHIDQueueOptionsType;
 
-
-enum {
-    kIOHIDElementFlagsConstantMask        = 0x0001,
-    kIOHIDElementFlagsVariableMask        = 0x0002,
-    kIOHIDElementFlagsRelativeMask        = 0x0004,
-    kIOHIDElementFlagsWrapMask            = 0x0008,
-    kIOHIDElementFlagsNonLinearMask       = 0x0010,
-    kIOHIDElementFlagsNoPreferredMask     = 0x0020,
-    kIOHIDElementFlagsNullStateMask       = 0x0040,
-    kIOHIDElementFlagsVolativeMask        = 0x0080,
-    kIOHIDElementFlagsBufferedByteMask    = 0x0100
-};
-typedef uint32_t IOHIDElementFlags;
-
 /*!
   @typedef IOHIDStandardType
   @abstract Type to define what industrial standard the device is referencing.
@@ -380,32 +259,6 @@
 };
 typedef uint32_t IOHIDStandardType;
 
-/*!
- @typedef IOHIDValueScaleType
- @abstract Describes different types of scaling that can be performed on element values.
- @constant kIOHIDValueScaleTypeCalibrated Type for value that is scaled with respect to the calibration properties.
- @constant kIOHIDValueScaleTypePhysical Type for value that is scaled with respect to the physical min and physical max of the element.
- @constant kIOHIDValueScaleTypeExponent Type for value that is scaled with respect to the element's unit exponent.
- */
-enum {
-    kIOHIDValueScaleTypeCalibrated,
-    kIOHIDValueScaleTypePhysical,
-    kIOHIDValueScaleTypeExponent
-};
-typedef uint32_t IOHIDValueScaleType;
-
-/*!
- @typedef IOHIDValueOptions
- @abstract Describes options for gathering element values.
- @constant kIOHIDValueOptionsFlagRelativeSimple Compares against previous value
- */
-enum {
-    kIOHIDValueOptionsFlagRelativeSimple    = (1<<0),
-    kIOHIDValueOptionsFlagPrevious          = (1<<1),
-    kIOHIDValueOptionsUpdateElementValues   = (1<<2)
-};
-typedef uint32_t IOHIDValueOptions;
-
 #define kIOHIDDigitizerGestureCharacterStateKey "DigitizerCharacterGestureState"
 
 /* 
@@ -448,6 +301,63 @@
  
  */
 #define  kIOHIDDeviceOpenedByEventSystemKey "DeviceOpenedByEventSystem"
+
+/*!
+ * @define kIOHIDDeviceSuspendKey
+ *
+ * @abstract
+ * Boolean property set on a user space IOHIDDeviceRef to suspend report delivery
+ * to registered callbacks.
+ *
+ * @discussion
+ * When set to true, the callbacks registered via the following API will not be invoked:
+ *     IOHIDDeviceRegisterInputReportCallback
+ *     IOHIDDeviceRegisterInputReportWithTimeStampCallback
+ *     IOHIDDeviceRegisterInputValueCallback
+ * To resume report delivery, this property should be set to false.
+ */
+#define kIOHIDDeviceSuspendKey              "IOHIDDeviceSuspend"
+
+
+
+/*!
+    @defined    kIOHIDSensorPropertyReportIntervalKey
+    @abstract   Property to get or set the Report Interval in us of supported sensor devices
+    @discussion Corresponds to kHIDUsage_Snsr_Property_ReportInterval in a sensor device's
+                descriptor.
+ */
+#define kIOHIDSensorPropertyReportIntervalKey   kIOHIDReportIntervalKey
+
+/*!
+    @defined    kIOHIDSensorPropertySampleIntervalKey
+    @abstract   Property to get or set the Sample Interval in us of supported sensor devices
+    @discussion Corresponds to kHIDUsage_Snsr_Property_SamplingRate in a sensor device's
+                descriptor.
+ */
+#define kIOHIDSensorPropertySampleIntervalKey   kIOHIDSampleIntervalKey
+
+/*!
+    @defined    kIOHIDSensorPropertyBatchIntervalKey
+    @abstract   Property to get or set the Batch Interval / Report Latency in us of supported sensor devices
+    @discussion Corresponds to kHIDUsage_Snsr_Property_ReportLatency in a sensor device's
+                descriptor.
+ */
+#define kIOHIDSensorPropertyBatchIntervalKey    kIOHIDBatchIntervalKey
+
+/*!
+    @defined    kIOHIDSensorPropertyReportLatencyKey
+    @abstract   Alias of kIOHIDSensorPropertyBatchIntervalKey
+ */
+#define kIOHIDSensorPropertyReportLatencyKey    kIOHIDSensorPropertyBatchIntervalKey
+
+/*!
+    @defined    kIOHIDSensorPropertyMaxFIFOEventsKey
+    @abstract   Property to get or set the maximum FIFO event queue size of supported sensor devices
+    @discussion Corresponds to kHIDUsage_Snsr_Property_MaxFIFOEvents in a sensor device's
+                descriptor.
+ */
+#define kIOHIDSensorPropertyMaxFIFOEventsKey    "MaxFIFOEvents"
+
 __END_DECLS
 
 #endif /* !_IOKIT_HID_IOHIDKEYS_H_ */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDManager.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDManager.h	2019-06-05 16:02:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDManager.h	2019-05-21 23:46:31.000000000 -0700
@@ -57,21 +57,42 @@
 CF_IMPLICIT_BRIDGING_ENABLED
 
 /*!
- @enum IOHIDManagerOptions
- @abstract Various options that can be supplied to IOHIDManager functions.
- @const kIOHIDManagerOptionNone For those times when supplying 0 just isn't explicit enough.
- @const kIOHIDManagerOptionUsePersistentProperties This constant can be supplied to @link IOHIDManagerCreate @/link
- to create and/or use a persistent properties store.
- @const kIOHIDManagerOptionDoNotLoadProperties This constant can be supplied to @link IOHIDManagerCreate when you wish to overwrite 
- the persistent properties store without loading it first.
- @const kIOHIDManagerOptionDoNotSaveProperties This constant can be supplied to @link IOHIDManagerCreate @/link when you want to 
- use the persistent property store but do not want to add to it.
+ @enum      IOHIDManagerOptions
+ @abstract  Various options that can be supplied to IOHIDManager functions.
+ @const     kIOHIDManagerOptionNone For those times when supplying 0 just isn't
+            explicit enough.
+ @const     kIOHIDManagerOptionUsePersistentProperties This constant can be
+            supplied to @link IOHIDManagerCreate @/link to create and/or use a
+            persistent properties store.
+ @const     kIOHIDManagerOptionDoNotLoadProperties This constant can be supplied
+            to @link IOHIDManagerCreate when you wish to overwrite the
+            persistent properties store without loading it first.
+ @const     kIOHIDManagerOptionDoNotSaveProperties This constant can be supplied
+            to @link IOHIDManagerCreate @/link when you want to use the
+            persistent property store but do not want to add to it.
+ @const     kIOHIDManagerOptionIndependentDevices Devices maintained by the
+            manager will act independently from calls to the manager.
+            This allows for devices to be scheduled on separate queues, and
+            their lifetime can persist after the manager is gone.
+ 
+            The following calls will not be propagated to the devices:
+            IOHIDManagerOpen, IOHIDManagerClose, IOHIDManagerScheduleWithRunLoop,
+            IOHIDManagerUnscheduleFromRunLoop, IOHIDManagerSetDispatchQueue,
+            IOHIDManagerSetCancelHandler, IOHIDManagerActivate, IOHIDManagerCancel,
+            IOHIDManagerRegisterInputReportCallback,
+            IOHIDManagerRegisterInputReportWithTimeStampCallback,
+            IOHIDManagerRegisterInputValueCallback, IOHIDManagerSetInputValueMatching,
+            IOHIDManagerSetInputValueMatchingMultiple,
+ 
+            This also means that the manager will not be able to receive input
+            reports or input values, since the devices may or may not be scheduled.
  */
 typedef CF_OPTIONS(uint32_t, IOHIDManagerOptions) {
     kIOHIDManagerOptionNone = 0x0,
     kIOHIDManagerOptionUsePersistentProperties = 0x1,
     kIOHIDManagerOptionDoNotLoadProperties = 0x2,
     kIOHIDManagerOptionDoNotSaveProperties = 0x4,
+    kIOHIDManagerOptionIndependentDevices = 0x8,
 };
 
 /*! @typedef IOHIDManagerRef
@@ -205,6 +226,136 @@
                                 CFRunLoopRef                    runLoop, 
                                 CFStringRef                     runLoopMode)
 AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
+
+/*!
+ * @function IOHIDManagerSetDispatchQueue
+ *
+ * @abstract
+ * Sets the dispatch queue to be associated with the IOHIDManager.
+ * This is necessary in order to receive asynchronous events from the kernel.
+ *
+ * @discussion
+ * An IOHIDManager should not be associated with both a runloop and
+ * dispatch queue. A call to IOHIDManagerSetDispatchQueue should only be made once.
+ *
+ * If a dispatch queue is set but never used, a call to IOHIDManagerCancel followed
+ * by IOHIDManagerActivate should be performed in that order.
+ *
+ * After a dispatch queue is set, the IOHIDManager must make a call to activate
+ * via IOHIDManagerActivate and cancel via IOHIDManagerCancel. All calls to "Register"
+ * functions should be done before activation and not after cancellation.
+ *
+ * @param manager
+ * Reference to an IOHIDManager
+ *
+ * @param queue
+ * The dispatch queue to which the event handler block will be submitted.
+ */
+CF_EXPORT
+void IOHIDManagerSetDispatchQueue(
+                                IOHIDManagerRef                 manager,
+                                dispatch_queue_t                queue)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDManagerSetCancelHandler
+ *
+ * @abstract
+ * Sets a cancellation handler for the dispatch queue associated with
+ * IOHIDManagerSetDispatchQueue.
+ *
+ * @discussion
+ * The cancellation handler (if specified) will be will be submitted to the
+ * manager's dispatch queue in response to a call to IOHIDManagerCancel after
+ * all the events have been handled.
+ *
+ * IOHIDManagerSetCancelHandler should not be used when scheduling with
+ * a run loop.
+ *
+ * The IOHIDManagerRef should only be released after the manager has been
+ * cancelled, and the cancel handler has been called. This is to ensure all
+ * asynchronous objects are released. For example:
+ *
+ *     dispatch_block_t cancelHandler = dispatch_block_create(0, ^{
+ *         CFRelease(manager);
+ *     });
+ *     IOHIDManagerSetCancelHandler(manager, cancelHandler);
+ *     IOHIDManagerActivate(manager);
+ *     IOHIDManageCancel(manager);
+ *
+ * @param manager
+ * Reference to an IOHIDManager.
+ *
+ * @param handler
+ * The cancellation handler block to be associated with the dispatch queue.
+ */
+CF_EXPORT
+void IOHIDManagerSetCancelHandler(
+                                IOHIDManagerRef                 manager,
+                                dispatch_block_t                handler)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDManagerActivate
+ *
+ * @abstract
+ * Activates the IOHIDManager object.
+ *
+ * @discussion
+ * An IOHIDManager object associated with a dispatch queue is created
+ * in an inactive state. The object must be activated in order to
+ * receive asynchronous events from the kernel.
+ *
+ * A dispatch queue must be set via IOHIDManagerSetDispatchQueue before
+ * activation.
+ *
+ * An activated manager must be cancelled via IOHIDManagerCancel. All calls
+ * to "Register" functions should be done before activation
+ * and not after cancellation.
+ *
+ * Calling IOHIDManagerActivate on an active IOHIDManager has no effect.
+ *
+ * @param manager
+ * Reference to an IOHIDManager
+ */
+CF_EXPORT
+void IOHIDManagerActivate(      IOHIDManagerRef                 manager)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDManagerCancel
+ *
+ * @abstract
+ * Cancels the IOHIDManager preventing any further invocation
+ * of its event handler block.
+ *
+ * @discussion
+ * Cancelling prevents any further invocation of the event handler block for
+ * the specified dispatch queue, but does not interrupt an event handler
+ * block that is already in progress.
+ *
+ * Explicit cancellation of the IOHIDManager is required, no implicit
+ * cancellation takes place.
+ *
+ * Calling IOHIDManagerCancel on an already cancelled queue has no effect.
+ *
+ * The IOHIDManagerRef should only be released after the manager has been
+ * cancelled, and the cancel handler has been called. This is to ensure all
+ * asynchronous objects are released. For example:
+ *
+ *     dispatch_block_t cancelHandler = dispatch_block_create(0, ^{
+ *         CFRelease(manager);
+ *     });
+ *     IOHIDManagerSetCancelHandler(manager, cancelHandler);
+ *     IOHIDManagerActivate(manager);
+ *     IOHIDManageCancel(manager);
+ *
+ * @param manager
+ * Reference to an IOHIDManager
+ */
+CF_EXPORT
+void IOHIDManagerCancel(        IOHIDManagerRef                 manager)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
                                 
 /*! @function   IOHIDManagerSetDeviceMatching
     @abstract   Sets matching criteria for device enumeration.
@@ -215,6 +366,7 @@
                 restart the enuerate process using the revised criteria.  If 
                 interested in multiple, specific device classes, please defer to
                 using IOHIDManagerSetDeviceMatchingMultiple.
+                If a dispatch queue is set, this call must occur before activation.
     @param      manager Reference to an IOHIDManager.
     @param      matching CFDictionaryRef containg device matching criteria.
 */
@@ -229,6 +381,7 @@
     @discussion Matching keys are prefixed by kIOHIDDevice and declared in 
                 <IOKit/hid/IOHIDKeys.h>.  This method is useful if interested 
                 in multiple, specific device classes.
+                If a dispatch queue is set, this call must occur before activation.
     @param      manager Reference to an IOHIDManager.
     @param      multiple CFArrayRef containing multiple CFDictionaryRef objects
                 containg device matching criteria.
@@ -252,6 +405,10 @@
 /*! @function   IOHIDManagerRegisterDeviceMatchingCallback
     @abstract   Registers a callback to be used a device is enumerated.
     @discussion Only device matching the set criteria will be enumerated.
+                If a dispatch queue is set, this call must occur before activation.
+                Devices provided in the callback will be scheduled with the same
+                runloop/dispatch queue as the IOHIDManagerRef, and should not be
+                rescheduled.
     @param      manager Reference to an IOHIDManagerRef.
     @param      callback Pointer to a callback method of type 
                 IOHIDDeviceCallback.
@@ -268,6 +425,7 @@
     @abstract   Registers a callback to be used when any enumerated device is 
                 removed.
     @discussion In most cases this occurs when a device is unplugged.
+                If a dispatch queue is set, this call must occur before activation.
     @param      manager Reference to an IOHIDManagerRef.
     @param      callback Pointer to a callback method of type 
                 IOHIDDeviceCallback.
@@ -284,6 +442,7 @@
     @abstract   Registers a callback to be used when an input report is issued by 
                 any enumerated device.
     @discussion An input report is an interrupt driver report issued by a device.
+                If a dispatch queue is set, this call must occur before activation.
     @param      manager Reference to an IOHIDManagerRef.
     @param      callback Pointer to a callback method of type IOHIDReportCallback.
     @param      context Pointer to data to be passed to the callback.
@@ -294,6 +453,22 @@
                                 IOHIDReportCallback _Nullable   callback,
                                 void * _Nullable                context)
 AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
+
+/*! @function   IOHIDManagerRegisterInputReportWithTimeStampCallback
+    @abstract   Registers a callback to be used when an input report is issued by
+                any enumerated device.
+    @discussion An input report is an interrupt driver report issued by a device.
+                If a dispatch queue is set, this call must occur before activation.
+    @param      manager Reference to an IOHIDManagerRef.
+    @param      callback Pointer to a callback method of type
+                IOHIDReportWithTimeStampCallback.
+    @param      context Pointer to data to be passed to the callback.
+ */
+void IOHIDManagerRegisterInputReportWithTimeStampCallback(
+                                IOHIDManagerRef                    manager,
+                                IOHIDReportWithTimeStampCallback   callback,
+                                void * _Nullable                   context)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
                                                                     
 /*! @function   IOHIDManagerRegisterInputValueCallback
     @abstract   Registers a callback to be used when an input value is issued by 
@@ -301,6 +476,7 @@
     @discussion An input element refers to any element of type 
                 kIOHIDElementTypeInput and is usually issued by interrupt driven
                 reports.
+                If a dispatch queue is set, this call must occur before activation.
     @param      manager Reference to an IOHIDManagerRef.
     @param      callback Pointer to a callback method of type IOHIDValueCallback.
     @param      context Pointer to data to be passed to the callback.
@@ -322,6 +498,7 @@
                 restart the matching process using the revised criteria.  If 
                 interested in multiple, specific device elements, please defer to
                 using IOHIDManagerSetInputValueMatchingMultiple.
+                If a dispatch queue is set, this call must occur before activation.
     @param      manager Reference to an IOHIDManager.
     @param      matching CFDictionaryRef containg device matching criteria.
 */
@@ -336,7 +513,8 @@
                 IOHIDManagerRegisterInputValueCallback.
     @discussion Matching keys are prefixed by kIOHIDElement and declared in 
                 <IOKit/hid/IOHIDKeys.h>.  This method is useful if interested 
-                in multiple, specific elements .
+                in multiple, specific elements.
+                If a dispatch queue is set, this call must occur before activation.
     @param      manager Reference to an IOHIDManager.
     @param      multiple CFArrayRef containing multiple CFDictionaryRef objects
                 containing input element matching criteria.
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDProperties.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDProperties.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDProperties.h	2019-06-05 16:02:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDProperties.h	2019-05-24 18:06:05.000000000 -0700
@@ -24,30 +24,7 @@
 #ifndef IOHIDProperties_h
 #define IOHIDProperties_h
 
-/*!
- * @define      kIOHIDPointerAccelerationKey
- *
- * @abstract    CFNumber that contains the pointer acceleration value.
- */
-#define kIOHIDPointerAccelerationKey                "HIDPointerAcceleration"
-
-/*!
- * @define      kIOHIDPointerAccelerationTypeKey
- *
- * @abstract    CFString containing the type of acceleration for pointer.
- *              Supported types are:
- *                  <code>kIOHIDPointerAccelerationKey</code>
- *                  <code>kIOHIDMouseScrollAccelerationKey</code>
- *                  <code>kIOHIDTrackpadAccelerationType</code>
- */
-#define kIOHIDPointerAccelerationTypeKey            "HIDPointerAccelerationType"
-
-/*!
- * @define      kIOHIDMouseScrollAccelerationKey
- *
- * @abstract    CFNumber that contains the mouse scroll acceleration value.
- */
-#define kIOHIDMouseScrollAccelerationKey            "HIDMouseScrollAcceleration"
+#include <IOKit/hid/IOHIDEventServiceKeys.h>
 
 /*!
  * @define      kIOHIDMouseAccelerationType
@@ -55,24 +32,6 @@
  * @abstract    CFNumber that contains the mouse acceleration value.
  */
 #define kIOHIDMouseAccelerationType                 "HIDMouseAcceleration"
-#define kIOHIDMouseAccelerationTypeKey              kIOHIDMouseAccelerationType
-
-/*!
- * @define      kIOHIDScrollAccelerationKey
- *
- * @abstract    CFNumber that contains the scroll acceleration value.
- */
-#define kIOHIDScrollAccelerationKey                 "HIDScrollAcceleration"
-
-/*!
- * @define      kIOHIDScrollAccelerationTypeKey
- *
- * @abstract    CFString containing the type of acceleration for scroll.
- *              Supported types are:
- *                  <code>kIOHIDMouseScrollAccelerationKey</code>
- *                  <code>kIOHIDTrackpadScrollAccelerationKey</code>
- */
-#define kIOHIDScrollAccelerationTypeKey             "HIDScrollAccelerationType"
 
 /*!
  * @define      kIOHIDPointerButtonMode
@@ -128,4 +87,12 @@
  */
 #define kIOHIDIdleTimeMicrosecondsKey               "HIDIdleTimeMicroseconds"
 
+/*!
+ * @define      kIOHIDServiceCapsLockStateKey
+ *
+ * @abstract    CFBoolean for setting/getting the caps lock state of the
+ *              service. The caps lock LED will be updated to reflect the state.
+ */
+#define kIOHIDServiceCapsLockStateKey                "HIDCapsLockState"
+
 #endif /* IOHIDProperties_h */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDQueue.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDQueue.h	2019-06-05 16:02:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDQueue.h	2019-05-21 23:46:31.000000000 -0700
@@ -170,6 +170,10 @@
 /*! 
     @function   IOHIDQueueStart
     @abstract   Starts element value delivery to the queue.
+    @discussion When a dispatch queue is assocaited with the IOHIDQueue
+                via IOHIDQueueSetDispatchQueue, the queue does not need
+                to be explicity started, this will be done during activation
+                when IOHIDQueueActivate is called.
     @param      queue IOHIDQueue object to be started.
 */
 CF_EXPORT
@@ -179,6 +183,10 @@
 /*! 
     @function   IOHIDQueueStop
     @abstract   Stops element value delivery to the queue.
+    @discussion When a dispatch queue is assocaited with the IOHIDQueue
+                via IOHIDQueueSetDispatchQueue, the queue does not need
+                to be explicity stopped, this will be done during cancellation
+                when IOHIDQueueCancel is called.
     @param      queue IOHIDQueue object to be stopped.
 */
 CF_EXPORT
@@ -220,12 +228,143 @@
                                 CFRunLoopRef                    runLoop, 
                                 CFStringRef                     runLoopMode)
 AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
+
+/*!
+ * @function IOHIDQueueSetDispatchQueue
+ *
+ * @abstract
+ * Sets the dispatch queue to be associated with the IOHIDQueue.
+ * This is necessary in order to receive asynchronous events from the kernel.
+ *
+ * @discussion
+ * An IOHIDQueue should not be associated with both a runloop and
+ * dispatch queue. A call to IOHIDQueueSetDispatchQueue should only be made once.
+ *
+ * If a dispatch queue is set but never used, a call to IOHIDQueueCancel followed
+ * by IOHIDQueueActivate should be performed in that order.
+ *
+ * After a dispatch queue is set, the IOHIDQueue must make a call to activate
+ * via IOHIDQueueActivate and cancel via IOHIDQueueCancel. All calls to "Register"
+ * functions should be done before activation and not after cancellation.
+ *
+ * @param queue
+ * Reference to an IOHIDQueue
+ *
+ * @param dispatchQueue
+ * The dispatch queue to which the event handler block will be submitted.
+ */
+CF_EXPORT
+void IOHIDQueueSetDispatchQueue(
+                                IOHIDQueueRef                   queue,
+                                dispatch_queue_t                dispatchQueue)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDQueueSetCancelHandler
+ *
+ * @abstract
+ * Sets a cancellation handler for the dispatch queue associated with
+ * IOHIDQueueSetDispatchQueue.
+ *
+ * @discussion
+ * The cancellation handler (if specified) will be will be submitted to the
+ * queue's dispatch queue in response to a call to IOHIDQueueCancel after all
+ * the events have been handled.
+ *
+ * IOHIDQueueSetCancelHandler should not be used when scheduling with
+ * a run loop.
+ *
+ * The IOHIDQueueRef should only be released after the queue has been
+ * cancelled, and the cancel handler has been called. This is to ensure all
+ * asynchronous objects are released. For example:
+ *
+ *     dispatch_block_t cancelHandler = dispatch_block_create(0, ^{
+ *         CFRelease(queue);
+ *     });
+ *     IOHIDQueueSetCancelHandler(queue, cancelHandler);
+ *     IOHIDQueueActivate(queue);
+ *     IOHIDQueueCancel(queue);
+ *
+ * @param queue
+ * Reference to an IOHIDQueue.
+ *
+ * @param handler
+ * The cancellation handler block to be associated with the dispatch queue.
+ */
+CF_EXPORT
+void IOHIDQueueSetCancelHandler(
+                                IOHIDQueueRef                   queue,
+                                dispatch_block_t                handler)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDQueueActivate
+ *
+ * @abstract
+ * Activates the IOHIDQueue object.
+ *
+ * @discussion
+ * An IOHIDQueue object associated with a dispatch queue is created
+ * in an inactive state. The object must be activated in order to
+ * receive asynchronous events from the kernel.
+ *
+ * A dispatch queue must be set via IOHIDQueueSetDispatchQueue before
+ * activation.
+ *
+ * An activated queue must be cancelled via IOHIDQueueCancel. All calls
+ * to "Register" functions should be done before activation
+ * and not after cancellation.
+ *
+ * Calling IOHIDQueueActivate on an active IOHIDQueue has no effect.
+ *
+ * @param queue
+ * Reference to an IOHIDQueue
+ */
+CF_EXPORT
+void IOHIDQueueActivate(        IOHIDQueueRef                   queue)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDQueueCancel
+ *
+ * @abstract
+ * Cancels the IOHIDQueue preventing any further invocation
+ * of its event handler block.
+ *
+ * @discussion
+ * Cancelling prevents any further invocation of the event handler block for
+ * the specified dispatch queue, but does not interrupt an event handler
+ * block that is already in progress.
+ *
+ * Explicit cancellation of the IOHIDQueue is required, no implicit
+ * cancellation takes place.
+ *
+ * Calling IOHIDQueueCancel on an already cancelled queue has no effect.
+ *
+ * The IOHIDQueueRef should only be released after the queue has been
+ * cancelled, and the cancel handler has been called. This is to ensure all
+ * asynchronous objects are released. For example:
+ *
+ *     dispatch_block_t cancelHandler = dispatch_block_create(0, ^{
+ *         CFRelease(queue);
+ *     });
+ *     IOHIDQueueSetCancelHandler(queue, cancelHandler);
+ *     IOHIDQueueActivate(queue);
+ *     IOHIDQueueCancel(queue);
+ *
+ * @param queue
+ * Reference to an IOHIDQueue
+ */
+CF_EXPORT
+void IOHIDQueueCancel(          IOHIDQueueRef                   queue)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
                                 
 /*!
 	@function   IOHIDQueueRegisterValueAvailableCallback
 	@abstract   Sets callback to be used when the queue transitions to non-empty.
     @discussion In order to make use of asynchronous behavior, the queue needs
-                to be scheduled with the run loop.
+                to be scheduled with the run loop or dispatch queue.
+                If a dispatch queue is set, this call must occur before activation.
     @param      queue IOHIDQueue object to be modified.
     @param      callback Callback of type IOHIDCallback to be used when data is 
                 placed on the queue.
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDUsageTables.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h
--- /tmp/59329-18111/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2019-06-05 16:02:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2019-05-22 14:08:42.000000000 -0700
@@ -96,6 +96,8 @@
     kHIDUsage_GD_MultiAxisController    = 0x08,    /* Application Collection */
     kHIDUsage_GD_TabletPCSystemControls    = 0x09,    /* Application Collection */
     kHIDUsage_GD_AssistiveControl    = 0x0A,    /* Application Collection */
+    kHIDUsage_GD_SpatialController    = 0x0F,    /* Application Collection */
+    kHIDUsage_GD_AssistiveControlCompatible    = 0x10,    /* Application Collection */
     /* 0x0B - 0x2F Reserved */
     kHIDUsage_GD_X    = 0x30,    /* Dynamic Value */
     kHIDUsage_GD_Y    = 0x31,    /* Dynamic Value */
@@ -141,6 +143,9 @@
     kHIDUsage_GD_DPadDown    = 0x91,    /* On/Off Control */
     kHIDUsage_GD_DPadRight    = 0x92,    /* On/Off Control */
     kHIDUsage_GD_DPadLeft    = 0x93,    /* On/Off Control */
+    kHIDUsage_GD_IndexTrigger    = 0x94,    /* On/Off Control */
+    kHIDUsage_GD_PalmTrigger    = 0x95,    /* On/Off Control */
+    kHIDUsage_GD_Thumbstick    = 0x96,    /* On/Off Control */
     /* 0x94 - 0xFFFF Reserved */
     kHIDUsage_GD_Reserved = 0xFFFF
 };
@@ -606,7 +611,258 @@
     kHIDUsage_Button_1    = 0x01,    /* (primary/trigger) */
     kHIDUsage_Button_2    = 0x02,    /* (secondary) */
     kHIDUsage_Button_3    = 0x03,    /* (tertiary) */
-    kHIDUsage_Button_4    = 0x04, /* 4th button */
+    kHIDUsage_Button_4    = 0x04,    /* 4th button */
+    kHIDUsage_Button_5    = 0x05,    /* (5th button) */
+    kHIDUsage_Button_6    = 0x06,    /* (6th button) */
+    kHIDUsage_Button_7    = 0x07,    /* (7th button) */
+    kHIDUsage_Button_8    = 0x08,    /* (8th button) */
+    kHIDUsage_Button_9    = 0x09,    /* (9th button) */
+    kHIDUsage_Button_10    = 0x0a,    /* (10th button) */
+    kHIDUsage_Button_11    = 0x0b,    /* (11th button) */
+    kHIDUsage_Button_12    = 0x0c,    /* (12th button) */
+    kHIDUsage_Button_13    = 0x0d,    /* (13th button) */
+    kHIDUsage_Button_14    = 0x0e,    /* (14th button) */
+    kHIDUsage_Button_15    = 0x0f,    /* (15th button) */
+    kHIDUsage_Button_16    = 0x10,    /* (16th button) */
+    kHIDUsage_Button_17    = 0x11,    /* (17th button) */
+    kHIDUsage_Button_18    = 0x12,    /* (18th button) */
+    kHIDUsage_Button_19    = 0x13,    /* (19th button) */
+    kHIDUsage_Button_20    = 0x14,    /* (20th button) */
+    kHIDUsage_Button_21    = 0x15,    /* (21st button) */
+    kHIDUsage_Button_22    = 0x16,    /* (22nd button) */
+    kHIDUsage_Button_23    = 0x17,    /* (23rd button) */
+    kHIDUsage_Button_24    = 0x18,    /* (24th button) */
+    kHIDUsage_Button_25    = 0x19,    /* (25th button) */
+    kHIDUsage_Button_26    = 0x1a,    /* (26th button) */
+    kHIDUsage_Button_27    = 0x1b,    /* (27th button) */
+    kHIDUsage_Button_28    = 0x1c,    /* (28th button) */
+    kHIDUsage_Button_29    = 0x1d,    /* (29th button) */
+    kHIDUsage_Button_30    = 0x1e,    /* (30th button) */
+    kHIDUsage_Button_31    = 0x1f,    /* (31st button) */
+    kHIDUsage_Button_32    = 0x20,    /* (32nd button) */
+    kHIDUsage_Button_33    = 0x21,    /* (33rd button) */
+    kHIDUsage_Button_34    = 0x22,    /* (34th button) */
+    kHIDUsage_Button_35    = 0x23,    /* (35th button) */
+    kHIDUsage_Button_36    = 0x24,    /* (36th button) */
+    kHIDUsage_Button_37    = 0x25,    /* (37th button) */
+    kHIDUsage_Button_38    = 0x26,    /* (38th button) */
+    kHIDUsage_Button_39    = 0x27,    /* (39th button) */
+    kHIDUsage_Button_40    = 0x28,    /* (40th button) */
+    kHIDUsage_Button_41    = 0x29,    /* (41st button) */
+    kHIDUsage_Button_42    = 0x2a,    /* (42nd button) */
+    kHIDUsage_Button_43    = 0x2b,    /* (43rd button) */
+    kHIDUsage_Button_44    = 0x2c,    /* (44th button) */
+    kHIDUsage_Button_45    = 0x2d,    /* (45th button) */
+    kHIDUsage_Button_46    = 0x2e,    /* (46th button) */
+    kHIDUsage_Button_47    = 0x2f,    /* (47th button) */
+    kHIDUsage_Button_48    = 0x30,    /* (48th button) */
+    kHIDUsage_Button_49    = 0x31,    /* (49th button) */
+    kHIDUsage_Button_50    = 0x32,    /* (50th button) */
+    kHIDUsage_Button_51    = 0x33,    /* (51st button) */
+    kHIDUsage_Button_52    = 0x34,    /* (52nd button) */
+    kHIDUsage_Button_53    = 0x35,    /* (53rd button) */
+    kHIDUsage_Button_54    = 0x36,    /* (54th button) */
+    kHIDUsage_Button_55    = 0x37,    /* (55th button) */
+    kHIDUsage_Button_56    = 0x38,    /* (56th button) */
+    kHIDUsage_Button_57    = 0x39,    /* (57th button) */
+    kHIDUsage_Button_58    = 0x3a,    /* (58th button) */
+    kHIDUsage_Button_59    = 0x3b,    /* (59th button) */
+    kHIDUsage_Button_60    = 0x3c,    /* (60th button) */
+    kHIDUsage_Button_61    = 0x3d,    /* (61st button) */
+    kHIDUsage_Button_62    = 0x3e,    /* (62nd button) */
+    kHIDUsage_Button_63    = 0x3f,    /* (63rd button) */
+    kHIDUsage_Button_64    = 0x40,    /* (64th button) */
+    kHIDUsage_Button_65    = 0x41,    /* (65th button) */
+    kHIDUsage_Button_66    = 0x42,    /* (66th button) */
+    kHIDUsage_Button_67    = 0x43,    /* (67th button) */
+    kHIDUsage_Button_68    = 0x44,    /* (68th button) */
+    kHIDUsage_Button_69    = 0x45,    /* (69th button) */
+    kHIDUsage_Button_70    = 0x46,    /* (70th button) */
+    kHIDUsage_Button_71    = 0x47,    /* (71st button) */
+    kHIDUsage_Button_72    = 0x48,    /* (72nd button) */
+    kHIDUsage_Button_73    = 0x49,    /* (73rd button) */
+    kHIDUsage_Button_74    = 0x4a,    /* (74th button) */
+    kHIDUsage_Button_75    = 0x4b,    /* (75th button) */
+    kHIDUsage_Button_76    = 0x4c,    /* (76th button) */
+    kHIDUsage_Button_77    = 0x4d,    /* (77th button) */
+    kHIDUsage_Button_78    = 0x4e,    /* (78th button) */
+    kHIDUsage_Button_79    = 0x4f,    /* (79th button) */
+    kHIDUsage_Button_80    = 0x50,    /* (80th button) */
+    kHIDUsage_Button_81    = 0x51,    /* (81st button) */
+    kHIDUsage_Button_82    = 0x52,    /* (82nd button) */
+    kHIDUsage_Button_83    = 0x53,    /* (83rd button) */
+    kHIDUsage_Button_84    = 0x54,    /* (84th button) */
+    kHIDUsage_Button_85    = 0x55,    /* (85th button) */
+    kHIDUsage_Button_86    = 0x56,    /* (86th button) */
+    kHIDUsage_Button_87    = 0x57,    /* (87th button) */
+    kHIDUsage_Button_88    = 0x58,    /* (88th button) */
+    kHIDUsage_Button_89    = 0x59,    /* (89th button) */
+    kHIDUsage_Button_90    = 0x5a,    /* (90th button) */
+    kHIDUsage_Button_91    = 0x5b,    /* (91st button) */
+    kHIDUsage_Button_92    = 0x5c,    /* (92nd button) */
+    kHIDUsage_Button_93    = 0x5d,    /* (93rd button) */
+    kHIDUsage_Button_94    = 0x5e,    /* (94th button) */
+    kHIDUsage_Button_95    = 0x5f,    /* (95th button) */
+    kHIDUsage_Button_96    = 0x60,    /* (96th button) */
+    kHIDUsage_Button_97    = 0x61,    /* (97th button) */
+    kHIDUsage_Button_98    = 0x62,    /* (98th button) */
+    kHIDUsage_Button_99    = 0x63,    /* (99th button) */
+    kHIDUsage_Button_100    = 0x64,    /* (100th button) */
+    kHIDUsage_Button_101    = 0x65,    /* (101st button) */
+    kHIDUsage_Button_102    = 0x66,    /* (102nd button) */
+    kHIDUsage_Button_103    = 0x67,    /* (103rd button) */
+    kHIDUsage_Button_104    = 0x68,    /* (104th button) */
+    kHIDUsage_Button_105    = 0x69,    /* (105th button) */
+    kHIDUsage_Button_106    = 0x6a,    /* (106th button) */
+    kHIDUsage_Button_107    = 0x6b,    /* (107th button) */
+    kHIDUsage_Button_108    = 0x6c,    /* (108th button) */
+    kHIDUsage_Button_109    = 0x6d,    /* (109th button) */
+    kHIDUsage_Button_110    = 0x6e,    /* (110th button) */
+    kHIDUsage_Button_111    = 0x6f,    /* (111th button) */
+    kHIDUsage_Button_112    = 0x70,    /* (112th button) */
+    kHIDUsage_Button_113    = 0x71,    /* (113th button) */
+    kHIDUsage_Button_114    = 0x72,    /* (114th button) */
+    kHIDUsage_Button_115    = 0x73,    /* (115th button) */
+    kHIDUsage_Button_116    = 0x74,    /* (116th button) */
+    kHIDUsage_Button_117    = 0x75,    /* (117th button) */
+    kHIDUsage_Button_118    = 0x76,    /* (118th button) */
+    kHIDUsage_Button_119    = 0x77,    /* (119th button) */
+    kHIDUsage_Button_120    = 0x78,    /* (120th button) */
+    kHIDUsage_Button_121    = 0x79,    /* (121st button) */
+    kHIDUsage_Button_122    = 0x7a,    /* (122nd button) */
+    kHIDUsage_Button_123    = 0x7b,    /* (123rd button) */
+    kHIDUsage_Button_124    = 0x7c,    /* (124th button) */
+    kHIDUsage_Button_125    = 0x7d,    /* (125th button) */
+    kHIDUsage_Button_126    = 0x7e,    /* (126th button) */
+    kHIDUsage_Button_127    = 0x7f,    /* (127th button) */
+    kHIDUsage_Button_128    = 0x80,    /* (128th button) */
+    kHIDUsage_Button_129    = 0x81,    /* (129th button) */
+    kHIDUsage_Button_130    = 0x82,    /* (130th button) */
+    kHIDUsage_Button_131    = 0x83,    /* (131st button) */
+    kHIDUsage_Button_132    = 0x84,    /* (132nd button) */
+    kHIDUsage_Button_133    = 0x85,    /* (133rd button) */
+    kHIDUsage_Button_134    = 0x86,    /* (134th button) */
+    kHIDUsage_Button_135    = 0x87,    /* (135th button) */
+    kHIDUsage_Button_136    = 0x88,    /* (136th button) */
+    kHIDUsage_Button_137    = 0x89,    /* (137th button) */
+    kHIDUsage_Button_138    = 0x8a,    /* (138th button) */
+    kHIDUsage_Button_139    = 0x8b,    /* (139th button) */
+    kHIDUsage_Button_140    = 0x8c,    /* (140th button) */
+    kHIDUsage_Button_141    = 0x8d,    /* (141st button) */
+    kHIDUsage_Button_142    = 0x8e,    /* (142nd button) */
+    kHIDUsage_Button_143    = 0x8f,    /* (143rd button) */
+    kHIDUsage_Button_144    = 0x90,    /* (144th button) */
+    kHIDUsage_Button_145    = 0x91,    /* (145th button) */
+    kHIDUsage_Button_146    = 0x92,    /* (146th button) */
+    kHIDUsage_Button_147    = 0x93,    /* (147th button) */
+    kHIDUsage_Button_148    = 0x94,    /* (148th button) */
+    kHIDUsage_Button_149    = 0x95,    /* (149th button) */
+    kHIDUsage_Button_150    = 0x96,    /* (150th button) */
+    kHIDUsage_Button_151    = 0x97,    /* (151st button) */
+    kHIDUsage_Button_152    = 0x98,    /* (152nd button) */
+    kHIDUsage_Button_153    = 0x99,    /* (153rd button) */
+    kHIDUsage_Button_154    = 0x9a,    /* (154th button) */
+    kHIDUsage_Button_155    = 0x9b,    /* (155th button) */
+    kHIDUsage_Button_156    = 0x9c,    /* (156th button) */
+    kHIDUsage_Button_157    = 0x9d,    /* (157th button) */
+    kHIDUsage_Button_158    = 0x9e,    /* (158th button) */
+    kHIDUsage_Button_159    = 0x9f,    /* (159th button) */
+    kHIDUsage_Button_160    = 0xa0,    /* (160th button) */
+    kHIDUsage_Button_161    = 0xa1,    /* (161st button) */
+    kHIDUsage_Button_162    = 0xa2,    /* (162nd button) */
+    kHIDUsage_Button_163    = 0xa3,    /* (163rd button) */
+    kHIDUsage_Button_164    = 0xa4,    /* (164th button) */
+    kHIDUsage_Button_165    = 0xa5,    /* (165th button) */
+    kHIDUsage_Button_166    = 0xa6,    /* (166th button) */
+    kHIDUsage_Button_167    = 0xa7,    /* (167th button) */
+    kHIDUsage_Button_168    = 0xa8,    /* (168th button) */
+    kHIDUsage_Button_169    = 0xa9,    /* (169th button) */
+    kHIDUsage_Button_170    = 0xaa,    /* (170th button) */
+    kHIDUsage_Button_171    = 0xab,    /* (171st button) */
+    kHIDUsage_Button_172    = 0xac,    /* (172nd button) */
+    kHIDUsage_Button_173    = 0xad,    /* (173rd button) */
+    kHIDUsage_Button_174    = 0xae,    /* (174th button) */
+    kHIDUsage_Button_175    = 0xaf,    /* (175th button) */
+    kHIDUsage_Button_176    = 0xb0,    /* (176th button) */
+    kHIDUsage_Button_177    = 0xb1,    /* (177th button) */
+    kHIDUsage_Button_178    = 0xb2,    /* (178th button) */
+    kHIDUsage_Button_179    = 0xb3,    /* (179th button) */
+    kHIDUsage_Button_180    = 0xb4,    /* (180th button) */
+    kHIDUsage_Button_181    = 0xb5,    /* (181st button) */
+    kHIDUsage_Button_182    = 0xb6,    /* (182nd button) */
+    kHIDUsage_Button_183    = 0xb7,    /* (183rd button) */
+    kHIDUsage_Button_184    = 0xb8,    /* (184th button) */
+    kHIDUsage_Button_185    = 0xb9,    /* (185th button) */
+    kHIDUsage_Button_186    = 0xba,    /* (186th button) */
+    kHIDUsage_Button_187    = 0xbb,    /* (187th button) */
+    kHIDUsage_Button_188    = 0xbc,    /* (188th button) */
+    kHIDUsage_Button_189    = 0xbd,    /* (189th button) */
+    kHIDUsage_Button_190    = 0xbe,    /* (190th button) */
+    kHIDUsage_Button_191    = 0xbf,    /* (191st button) */
+    kHIDUsage_Button_192    = 0xc0,    /* (192nd button) */
+    kHIDUsage_Button_193    = 0xc1,    /* (193rd button) */
+    kHIDUsage_Button_194    = 0xc2,    /* (194th button) */
+    kHIDUsage_Button_195    = 0xc3,    /* (195th button) */
+    kHIDUsage_Button_196    = 0xc4,    /* (196th button) */
+    kHIDUsage_Button_197    = 0xc5,    /* (197th button) */
+    kHIDUsage_Button_198    = 0xc6,    /* (198th button) */
+    kHIDUsage_Button_199    = 0xc7,    /* (199th button) */
+    kHIDUsage_Button_200    = 0xc8,    /* (200th button) */
+    kHIDUsage_Button_201    = 0xc9,    /* (201st button) */
+    kHIDUsage_Button_202    = 0xca,    /* (202nd button) */
+    kHIDUsage_Button_203    = 0xcb,    /* (203rd button) */
+    kHIDUsage_Button_204    = 0xcc,    /* (204th button) */
+    kHIDUsage_Button_205    = 0xcd,    /* (205th button) */
+    kHIDUsage_Button_206    = 0xce,    /* (206th button) */
+    kHIDUsage_Button_207    = 0xcf,    /* (207th button) */
+    kHIDUsage_Button_208    = 0xd0,    /* (208th button) */
+    kHIDUsage_Button_209    = 0xd1,    /* (209th button) */
+    kHIDUsage_Button_210    = 0xd2,    /* (210th button) */
+    kHIDUsage_Button_211    = 0xd3,    /* (211th button) */
+    kHIDUsage_Button_212    = 0xd4,    /* (212th button) */
+    kHIDUsage_Button_213    = 0xd5,    /* (213th button) */
+    kHIDUsage_Button_214    = 0xd6,    /* (214th button) */
+    kHIDUsage_Button_215    = 0xd7,    /* (215th button) */
+    kHIDUsage_Button_216    = 0xd8,    /* (216th button) */
+    kHIDUsage_Button_217    = 0xd9,    /* (217th button) */
+    kHIDUsage_Button_218    = 0xda,    /* (218th button) */
+    kHIDUsage_Button_219    = 0xdb,    /* (219th button) */
+    kHIDUsage_Button_220    = 0xdc,    /* (220th button) */
+    kHIDUsage_Button_221    = 0xdd,    /* (221st button) */
+    kHIDUsage_Button_222    = 0xde,    /* (222nd button) */
+    kHIDUsage_Button_223    = 0xdf,    /* (223rd button) */
+    kHIDUsage_Button_224    = 0xe0,    /* (224th button) */
+    kHIDUsage_Button_225    = 0xe1,    /* (225th button) */
+    kHIDUsage_Button_226    = 0xe2,    /* (226th button) */
+    kHIDUsage_Button_227    = 0xe3,    /* (227th button) */
+    kHIDUsage_Button_228    = 0xe4,    /* (228th button) */
+    kHIDUsage_Button_229    = 0xe5,    /* (229th button) */
+    kHIDUsage_Button_230    = 0xe6,    /* (230th button) */
+    kHIDUsage_Button_231    = 0xe7,    /* (231st button) */
+    kHIDUsage_Button_232    = 0xe8,    /* (232nd button) */
+    kHIDUsage_Button_233    = 0xe9,    /* (233rd button) */
+    kHIDUsage_Button_234    = 0xea,    /* (234th button) */
+    kHIDUsage_Button_235    = 0xeb,    /* (235th button) */
+    kHIDUsage_Button_236    = 0xec,    /* (236th button) */
+    kHIDUsage_Button_237    = 0xed,    /* (237th button) */
+    kHIDUsage_Button_238    = 0xee,    /* (238th button) */
+    kHIDUsage_Button_239    = 0xef,    /* (239th button) */
+    kHIDUsage_Button_240    = 0xf0,    /* (240th button) */
+    kHIDUsage_Button_241    = 0xf1,    /* (241st button) */
+    kHIDUsage_Button_242    = 0xf2,    /* (242nd button) */
+    kHIDUsage_Button_243    = 0xf3,    /* (243rd button) */
+    kHIDUsage_Button_244    = 0xf4,    /* (244th button) */
+    kHIDUsage_Button_245    = 0xf5,    /* (245th button) */
+    kHIDUsage_Button_246    = 0xf6,    /* (246th button) */
+    kHIDUsage_Button_247    = 0xf7,    /* (247th button) */
+    kHIDUsage_Button_248    = 0xf8,    /* (248th button) */
+    kHIDUsage_Button_249    = 0xf9,    /* (249th button) */
+    kHIDUsage_Button_250    = 0xfa,    /* (250th button) */
+    kHIDUsage_Button_251    = 0xfb,    /* (251st button) */
+    kHIDUsage_Button_252    = 0xfc,    /* (252nd button) */
+    kHIDUsage_Button_253    = 0xfd,    /* (253rd button) */
+    kHIDUsage_Button_254    = 0xfe,    /* (254th button) */
+    kHIDUsage_Button_255    = 0xff,    /* (255th button) */
     /* ... */
     kHIDUsage_Button_65535    = 0xFFFF
 };
@@ -1106,7 +1362,9 @@
     kHIDUsage_Csmr_ACDistributeV    = 0x29C,    /* Selector */
     kHIDUsage_Csmr_ACKeyboardLayoutSelect   = 0x29D,    /* One-Shot Control */
     kHIDUsage_Csmr_ACNavigationGuidance     = 0x29E,    /* Selector */
-    /* 0x29F - 0xFFFF Reserved */
+    kHIDUsage_Csmr_ACDesktopShowAllWindows  = 0x29F,    /* Selector */
+    kHIDUsage_Csmr_ACDesktopShowAllApplications = 0x2A0,    /* Selector */
+    /* 0x2A1 - 0xFFFF Reserved */
     kHIDUsage_Csmr_Reserved = 0xFFFF
 };
 
@@ -1532,6 +1790,7 @@
     kHIDUsage_Snsr_Property_SamplingRate                        = 0x0317,
     kHIDUsage_Snsr_Property_ResponseCurve                       = 0x0318,
     kHIDUsage_Snsr_Property_PowerState                          = 0x0319,
+    kHIDUsage_Snsr_Property_MaxFIFOEvents                       = 0x031A,
     kHIDUsage_Snsr_Property_ReportLatency                       = 0x031B,
 
     /* 0x031C - 0x03FF Reserved */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hidsystem/IOHIDLib.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h
--- /tmp/59329-18111/IOKit.framework/Headers/hidsystem/IOHIDLib.h	2019-06-05 16:02:05.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h	2019-05-21 23:46:31.000000000 -0700
@@ -67,8 +67,7 @@
                 IOOptionBits        options );
 
 extern kern_return_t
-IOHIDSetMouseLocation( io_connect_t connect,
-	int x, int y);
+IOHIDSetMouseLocation( io_connect_t connect, int x, int y);
 
 extern kern_return_t
 IOHIDGetButtonEventNum( io_connect_t connect,
@@ -140,6 +139,79 @@
 extern kern_return_t
 IOHIDGetActivityState( io_connect_t handle, bool *hidActivityIdle );
 
+/*
+ * @typedef IOHIDRequestType
+ *
+ * @abstract
+ * Request type passed in to IOHIDCheckAccess/IOHIDRequestAccess.
+ *
+ * @field kIOHIDRequestTypePostEvent
+ * Request to post event through IOHIDPostEvent API. Access must be granted
+ * by the user to use this API. If you do not request access through the
+ * IOHIDRequestAccess call, the request will be made on the process's behalf
+ * in the IOHIDPostEvent call.
+ *
+ * @field kIOHIDRequestTypeListenEvent
+ * Request to listen to event through IOHIDManager/IOHIDDevice API. Access must
+ * be granted by the user to use this API. If you do not request access through
+ * the IOHIDRequestAccess call, the request will be made on the process's behalf
+ * in IOHIDManagerOpen/IOHIDDeviceOpen calls.
+ *
+ */
+typedef enum {
+    kIOHIDRequestTypePostEvent,
+    kIOHIDRequestTypeListenEvent
+} IOHIDRequestType;
+
+/*
+ * @typedef IOHIDAccessType
+ *
+ * @abstract
+ * Enumerator of access types returned from IOHIDCheckAccess.
+ */
+typedef enum {
+    kIOHIDAccessTypeGranted,
+    kIOHIDAccessTypeDenied,
+    kIOHIDAccessTypeUnknown
+} IOHIDAccessType;
+
+/*!
+ * @function IOHIDCheckAccess
+ *
+ * @abstract
+ * Checks if the process has access to a specific IOHIDRequestType. A process
+ * may request access by calling the IOHIDRequestAccess function.
+ *
+ * @param requestType
+ * The request type defined in the IOHIDRequestType enumerator.
+ *
+ * @result
+ * Returns an access type defined in the IOHIDAccessType enumerator.
+ */
+IOHIDAccessType IOHIDCheckAccess(IOHIDRequestType requestType)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
+/*!
+ * @function IOHIDRequestAccess
+ *
+ * @abstract
+ * Requests access from the user for a specific IOHIDRequestType.
+ *
+ * @discussion
+ * Processes that wish to post events through the IOHIDPostEvent API, or receive
+ * reports through the IOHIDManager/IOHIDDevice API must be granted access first
+ * by the user. If you do not call this API, it will be called on your behalf
+ * when the API are used.
+ *
+ * @param requestType
+ * The request type defined in the IOHIDRequestType enumerator.
+ *
+ * @result
+ * Returns true if access was granted.
+ */
+bool IOHIDRequestAccess(IOHIDRequestType requestType)
+__OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
+
 /* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
 
 __END_DECLS
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/hidsystem/IOHIDParameter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDParameter.h
--- /tmp/59329-18111/IOKit.framework/Headers/hidsystem/IOHIDParameter.h	2019-06-05 16:02:05.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDParameter.h	2019-05-24 18:06:06.000000000 -0700
@@ -73,6 +73,7 @@
 #define kIOHIDKeyboardSupportedModifiersKey     "HIDKeyboardSupportedModifiers"
 #define kIOHIDKeyboardGlobalModifiersKey        "HIDKeyboardGlobalModifiers"
 
+
 //read only property that specify usage of clobal modifiers
 // Bit[0] -  Report modifiers to the service by setting kIOHIDKeyboardGlobalModifiersKey  with global modifiers
 // Bit[1] -  Update/translate events from service taking global modifiers state in consideration
@@ -190,6 +191,11 @@
 #define kIOHIDScrollCountBootDefaultKey                 "HIDScrollCountBootDefault"
 #define kIOHIDScrollCountResetKey                       "HIDScrollCountReset"
 
+// HIDSystem Property Key
+
+// Mark user activity state on HID System
+#define kIOHIDActivityUserIdleKey                       "IOHIDActivityUserIdle"
+
 // the following values are used in kIOHIDPointerButtonMode
 typedef enum {
 	kIOHIDButtonMode_BothLeftClicks = 0,
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/iokitmig.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/iokitmig.h
--- /tmp/59329-18111/IOKit.framework/Headers/iokitmig.h	2019-06-05 16:02:05.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/iokitmig.h	1969-12-31 16:00:00.000000000 -0800
@@ -1,3847 +0,0 @@
-#if !defined(__LP64__)
-
-#ifndef	_iokit_user_
-#define	_iokit_user_
-
-/* Module iokit */
-
-#include <string.h>
-#include <mach/ndr.h>
-#include <mach/boolean.h>
-#include <mach/kern_return.h>
-#include <mach/notify.h>
-#include <mach/mach_types.h>
-#include <mach/message.h>
-#include <mach/mig_errors.h>
-#include <mach/port.h>
-	
-/* BEGIN MIG_STRNCPY_ZEROFILL CODE */
-
-#if defined(__has_include)
-#if __has_include(<mach/mig_strncpy_zerofill_support.h>)
-#ifndef USING_MIG_STRNCPY_ZEROFILL
-#define USING_MIG_STRNCPY_ZEROFILL
-#endif
-#ifndef __MIG_STRNCPY_ZEROFILL_FORWARD_TYPE_DECLS__
-#define __MIG_STRNCPY_ZEROFILL_FORWARD_TYPE_DECLS__
-#ifdef __cplusplus
-extern "C" {
-#endif
-	extern int mig_strncpy_zerofill(char *dest, const char *src, int len) __attribute__((weak_import));
-#ifdef __cplusplus
-}
-#endif
-#endif /* __MIG_STRNCPY_ZEROFILL_FORWARD_TYPE_DECLS__ */
-#endif /* __has_include(<mach/mig_strncpy_zerofill_support.h>) */
-#endif /* __has_include */
-	
-/* END MIG_STRNCPY_ZEROFILL CODE */
-
-
-#ifdef AUTOTEST
-#ifndef FUNCTION_PTR_T
-#define FUNCTION_PTR_T
-typedef void (*function_ptr_t)(mach_port_t, char *, mach_msg_type_number_t);
-typedef struct {
-        char            *name;
-        function_ptr_t  function;
-} function_table_entry;
-typedef function_table_entry   *function_table_t;
-#endif /* FUNCTION_PTR_T */
-#endif /* AUTOTEST */
-
-#ifndef	iokit_MSG_COUNT
-#define	iokit_MSG_COUNT	88
-#endif	/* iokit_MSG_COUNT */
-
-#include <mach/std_types.h>
-#include <mach/mig.h>
-#include <mach/mig.h>
-#include <mach/mach_types.h>
-#include <mach/mach_types.h>
-#include <device/device_types.h>
-
-#ifdef __BeforeMigUserHeader
-__BeforeMigUserHeader
-#endif /* __BeforeMigUserHeader */
-
-#include <sys/cdefs.h>
-__BEGIN_DECLS
-
-
-/* Routine io_object_get_class */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_object_get_class
-(
-	mach_port_t object,
-	io_name_t className
-);
-
-/* Routine io_object_conforms_to */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_object_conforms_to
-(
-	mach_port_t object,
-	io_name_t className,
-	boolean_t *conforms
-);
-
-/* Routine io_iterator_next */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_iterator_next
-(
-	mach_port_t iterator,
-	mach_port_t *object
-);
-
-/* Routine io_iterator_reset */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_iterator_reset
-(
-	mach_port_t iterator
-);
-
-/* Routine io_service_get_matching_services */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_get_matching_services
-(
-	mach_port_t master_port,
-	io_string_t matching,
-	mach_port_t *existing
-);
-
-/* Routine io_registry_entry_get_property */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_property
-(
-	mach_port_t registry_entry,
-	io_name_t property_name,
-	io_buf_ptr_t *properties,
-	mach_msg_type_number_t *propertiesCnt
-);
-
-/* Routine io_registry_create_iterator */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_create_iterator
-(
-	mach_port_t master_port,
-	io_name_t plane,
-	uint32_t options,
-	mach_port_t *iterator
-);
-
-/* Routine io_registry_iterator_enter_entry */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_iterator_enter_entry
-(
-	mach_port_t iterator
-);
-
-/* Routine io_registry_iterator_exit_entry */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_iterator_exit_entry
-(
-	mach_port_t iterator
-);
-
-/* Routine io_registry_entry_from_path */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_from_path
-(
-	mach_port_t master_port,
-	io_string_t path,
-	mach_port_t *registry_entry
-);
-
-/* Routine io_registry_entry_get_name */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_name
-(
-	mach_port_t registry_entry,
-	io_name_t name
-);
-
-/* Routine io_registry_entry_get_properties */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_properties
-(
-	mach_port_t registry_entry,
-	io_buf_ptr_t *properties,
-	mach_msg_type_number_t *propertiesCnt
-);
-
-/* Routine io_registry_entry_get_property_bytes */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_property_bytes
-(
-	mach_port_t registry_entry,
-	io_name_t property_name,
-	io_struct_inband_t data,
-	mach_msg_type_number_t *dataCnt
-);
-
-/* Routine io_registry_entry_get_child_iterator */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_child_iterator
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	mach_port_t *iterator
-);
-
-/* Routine io_registry_entry_get_parent_iterator */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_parent_iterator
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	mach_port_t *iterator
-);
-
-/* Routine io_service_close */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_close
-(
-	mach_port_t connection
-);
-
-/* Routine io_connect_get_service */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_get_service
-(
-	mach_port_t connection,
-	mach_port_t *service
-);
-
-/* Routine io_connect_set_notification_port */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_set_notification_port
-(
-	mach_port_t connection,
-	uint32_t notification_type,
-	mach_port_t port,
-	uint32_t reference
-);
-
-/* Routine io_connect_map_memory */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_map_memory
-(
-	mach_port_t connection,
-	uint32_t memory_type,
-	task_t into_task,
-	vm_address_t *address,
-	vm_size_t *size,
-	uint32_t flags
-);
-
-/* Routine io_connect_add_client */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_add_client
-(
-	mach_port_t connection,
-	mach_port_t connect_to
-);
-
-/* Routine io_connect_set_properties */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_set_properties
-(
-	mach_port_t connection,
-	io_buf_ptr_t properties,
-	mach_msg_type_number_t propertiesCnt,
-	kern_return_t *result
-);
-
-/* Routine io_connect_method_scalarI_scalarO */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_method_scalarI_scalarO
-(
-	mach_port_t connection,
-	uint32_t selector,
-	io_scalar_inband_t input,
-	mach_msg_type_number_t inputCnt,
-	io_scalar_inband_t output,
-	mach_msg_type_number_t *outputCnt
-);
-
-/* Routine io_connect_method_scalarI_structureO */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_method_scalarI_structureO
-(
-	mach_port_t connection,
-	uint32_t selector,
-	io_scalar_inband_t input,
-	mach_msg_type_number_t inputCnt,
-	io_struct_inband_t output,
-	mach_msg_type_number_t *outputCnt
-);
-
-/* Routine io_connect_method_scalarI_structureI */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_method_scalarI_structureI
-(
-	mach_port_t connection,
-	uint32_t selector,
-	io_scalar_inband_t input,
-	mach_msg_type_number_t inputCnt,
-	io_struct_inband_t inputStruct,
-	mach_msg_type_number_t inputStructCnt
-);
-
-/* Routine io_connect_method_structureI_structureO */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_method_structureI_structureO
-(
-	mach_port_t connection,
-	uint32_t selector,
-	io_struct_inband_t input,
-	mach_msg_type_number_t inputCnt,
-	io_struct_inband_t output,
-	mach_msg_type_number_t *outputCnt
-);
-
-/* Routine io_registry_entry_get_path */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_path
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	io_string_t path
-);
-
-/* Routine io_registry_get_root_entry */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_get_root_entry
-(
-	mach_port_t master_port,
-	mach_port_t *root
-);
-
-/* Routine io_registry_entry_set_properties */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_set_properties
-(
-	mach_port_t registry_entry,
-	io_buf_ptr_t properties,
-	mach_msg_type_number_t propertiesCnt,
-	kern_return_t *result
-);
-
-/* Routine io_registry_entry_in_plane */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_in_plane
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	boolean_t *inPlane
-);
-
-/* Routine io_object_get_retain_count */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_object_get_retain_count
-(
-	mach_port_t object,
-	uint32_t *retainCount
-);
-
-/* Routine io_service_get_busy_state */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_get_busy_state
-(
-	mach_port_t service,
-	uint32_t *busyState
-);
-
-/* Routine io_service_wait_quiet */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_wait_quiet
-(
-	mach_port_t service,
-	mach_timespec_t wait_time
-);
-
-/* Routine io_registry_entry_create_iterator */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_create_iterator
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	uint32_t options,
-	mach_port_t *iterator
-);
-
-/* Routine io_iterator_is_valid */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_iterator_is_valid
-(
-	mach_port_t iterator,
-	boolean_t *is_valid
-);
-
-/* Routine io_catalog_send_data */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_catalog_send_data
-(
-	mach_port_t master_port,
-	uint32_t flag,
-	io_buf_ptr_t inData,
-	mach_msg_type_number_t inDataCnt,
-	kern_return_t *result
-);
-
-/* Routine io_catalog_terminate */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_catalog_terminate
-(
-	mach_port_t master_port,
-	uint32_t flag,
-	io_name_t name
-);
-
-/* Routine io_catalog_get_data */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_catalog_get_data
-(
-	mach_port_t master_port,
-	uint32_t flag,
-	io_buf_ptr_t *outData,
-	mach_msg_type_number_t *outDataCnt
-);
-
-/* Routine io_catalog_get_gen_count */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_catalog_get_gen_count
-(
-	mach_port_t master_port,
-	uint32_t *genCount
-);
-
-/* Routine io_catalog_module_loaded */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_catalog_module_loaded
-(
-	mach_port_t master_port,
-	io_name_t name
-);
-
-/* Routine io_catalog_reset */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_catalog_reset
-(
-	mach_port_t master_port,
-	uint32_t flag
-);
-
-/* Routine io_service_request_probe */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_request_probe
-(
-	mach_port_t service,
-	uint32_t options
-);
-
-/* Routine io_registry_entry_get_name_in_plane */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_name_in_plane
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	io_name_t name
-);
-
-/* Routine io_service_match_property_table */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_match_property_table
-(
-	mach_port_t service,
-	io_string_t matching,
-	boolean_t *matches
-);
-
-/* Routine io_async_method_scalarI_scalarO */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_async_method_scalarI_scalarO
-(
-	mach_port_t connection,
-	mach_port_t wake_port,
-	io_async_ref_t reference,
-	mach_msg_type_number_t referenceCnt,
-	uint32_t selector,
-	io_scalar_inband_t input,
-	mach_msg_type_number_t inputCnt,
-	io_scalar_inband_t output,
-	mach_msg_type_number_t *outputCnt
-);
-
-/* Routine io_async_method_scalarI_structureO */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_async_method_scalarI_structureO
-(
-	mach_port_t connection,
-	mach_port_t wake_port,
-	io_async_ref_t reference,
-	mach_msg_type_number_t referenceCnt,
-	uint32_t selector,
-	io_scalar_inband_t input,
-	mach_msg_type_number_t inputCnt,
-	io_struct_inband_t output,
-	mach_msg_type_number_t *outputCnt
-);
-
-/* Routine io_async_method_scalarI_structureI */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_async_method_scalarI_structureI
-(
-	mach_port_t connection,
-	mach_port_t wake_port,
-	io_async_ref_t reference,
-	mach_msg_type_number_t referenceCnt,
-	uint32_t selector,
-	io_scalar_inband_t input,
-	mach_msg_type_number_t inputCnt,
-	io_struct_inband_t inputStruct,
-	mach_msg_type_number_t inputStructCnt
-);
-
-/* Routine io_async_method_structureI_structureO */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_async_method_structureI_structureO
-(
-	mach_port_t connection,
-	mach_port_t wake_port,
-	io_async_ref_t reference,
-	mach_msg_type_number_t referenceCnt,
-	uint32_t selector,
-	io_struct_inband_t input,
-	mach_msg_type_number_t inputCnt,
-	io_struct_inband_t output,
-	mach_msg_type_number_t *outputCnt
-);
-
-/* Routine io_service_add_notification */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_add_notification
-(
-	mach_port_t master_port,
-	io_name_t notification_type,
-	io_string_t matching,
-	mach_port_t wake_port,
-	io_async_ref_t reference,
-	mach_msg_type_number_t referenceCnt,
-	mach_port_t *notification
-);
-
-/* Routine io_service_add_interest_notification */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_add_interest_notification
-(
-	mach_port_t service,
-	io_name_t type_of_interest,
-	mach_port_t wake_port,
-	io_async_ref_t reference,
-	mach_msg_type_number_t referenceCnt,
-	mach_port_t *notification
-);
-
-/* Routine io_service_acknowledge_notification */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_acknowledge_notification
-(
-	mach_port_t service,
-	natural_t notify_ref,
-	natural_t response
-);
-
-/* Routine io_connect_get_notification_semaphore */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_get_notification_semaphore
-(
-	mach_port_t connection,
-	natural_t notification_type,
-	semaphore_t *semaphore
-);
-
-/* Routine io_connect_unmap_memory */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_unmap_memory
-(
-	mach_port_t connection,
-	uint32_t memory_type,
-	task_t into_task,
-	vm_address_t address
-);
-
-/* Routine io_registry_entry_get_location_in_plane */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_location_in_plane
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	io_name_t location
-);
-
-/* Routine io_registry_entry_get_property_recursively */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_property_recursively
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	io_name_t property_name,
-	uint32_t options,
-	io_buf_ptr_t *properties,
-	mach_msg_type_number_t *propertiesCnt
-);
-
-/* Routine io_service_get_state */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_get_state
-(
-	mach_port_t service,
-	uint64_t *state,
-	uint32_t *busy_state,
-	uint64_t *accumulated_busy_time
-);
-
-/* Routine io_service_get_matching_services_ool */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_get_matching_services_ool
-(
-	mach_port_t master_port,
-	io_buf_ptr_t matching,
-	mach_msg_type_number_t matchingCnt,
-	kern_return_t *result,
-	mach_port_t *existing
-);
-
-/* Routine io_service_match_property_table_ool */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_match_property_table_ool
-(
-	mach_port_t service,
-	io_buf_ptr_t matching,
-	mach_msg_type_number_t matchingCnt,
-	kern_return_t *result,
-	boolean_t *matches
-);
-
-/* Routine io_service_add_notification_ool */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_add_notification_ool
-(
-	mach_port_t master_port,
-	io_name_t notification_type,
-	io_buf_ptr_t matching,
-	mach_msg_type_number_t matchingCnt,
-	mach_port_t wake_port,
-	io_async_ref_t reference,
-	mach_msg_type_number_t referenceCnt,
-	kern_return_t *result,
-	mach_port_t *notification
-);
-
-/* Routine io_object_get_superclass */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_object_get_superclass
-(
-	mach_port_t master_port,
-	io_name_t obj_name,
-	io_name_t class_name
-);
-
-/* Routine io_object_get_bundle_identifier */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_object_get_bundle_identifier
-(
-	mach_port_t master_port,
-	io_name_t obj_name,
-	io_name_t class_name
-);
-
-/* Routine io_service_open_extended */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_open_extended
-(
-	mach_port_t service,
-	task_t owningTask,
-	uint32_t connect_type,
-	NDR_record_t ndr,
-	io_buf_ptr_t properties,
-	mach_msg_type_number_t propertiesCnt,
-	kern_return_t *result,
-	mach_port_t *connection
-);
-
-/* Routine io_connect_map_memory_into_task */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_map_memory_into_task
-(
-	mach_port_t connection,
-	uint32_t memory_type,
-	task_t into_task,
-	mach_vm_address_t *address,
-	mach_vm_size_t *size,
-	uint32_t flags
-);
-
-/* Routine io_connect_unmap_memory_from_task */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_unmap_memory_from_task
-(
-	mach_port_t connection,
-	uint32_t memory_type,
-	task_t from_task,
-	mach_vm_address_t address
-);
-
-/* Routine io_connect_method */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_method
-(
-	mach_port_t connection,
-	uint32_t selector,
-	io_scalar_inband64_t scalar_input,
-	mach_msg_type_number_t scalar_inputCnt,
-	io_struct_inband_t inband_input,
-	mach_msg_type_number_t inband_inputCnt,
-	mach_vm_address_t ool_input,
-	mach_vm_size_t ool_input_size,
-	io_struct_inband_t inband_output,
-	mach_msg_type_number_t *inband_outputCnt,
-	io_scalar_inband64_t scalar_output,
-	mach_msg_type_number_t *scalar_outputCnt,
-	mach_vm_address_t ool_output,
-	mach_vm_size_t *ool_output_size
-);
-
-/* Routine io_connect_async_method */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_async_method
-(
-	mach_port_t connection,
-	mach_port_t wake_port,
-	io_async_ref64_t reference,
-	mach_msg_type_number_t referenceCnt,
-	uint32_t selector,
-	io_scalar_inband64_t scalar_input,
-	mach_msg_type_number_t scalar_inputCnt,
-	io_struct_inband_t inband_input,
-	mach_msg_type_number_t inband_inputCnt,
-	mach_vm_address_t ool_input,
-	mach_vm_size_t ool_input_size,
-	io_struct_inband_t inband_output,
-	mach_msg_type_number_t *inband_outputCnt,
-	io_scalar_inband64_t scalar_output,
-	mach_msg_type_number_t *scalar_outputCnt,
-	mach_vm_address_t ool_output,
-	mach_vm_size_t *ool_output_size
-);
-
-/* Routine io_registry_entry_get_registry_entry_id */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_registry_entry_id
-(
-	mach_port_t registry_entry,
-	uint64_t *entry_id
-);
-
-/* Routine io_connect_method_var_output */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_connect_method_var_output
-(
-	mach_port_t connection,
-	uint32_t selector,
-	io_scalar_inband64_t scalar_input,
-	mach_msg_type_number_t scalar_inputCnt,
-	io_struct_inband_t inband_input,
-	mach_msg_type_number_t inband_inputCnt,
-	mach_vm_address_t ool_input,
-	mach_vm_size_t ool_input_size,
-	io_struct_inband_t inband_output,
-	mach_msg_type_number_t *inband_outputCnt,
-	io_scalar_inband64_t scalar_output,
-	mach_msg_type_number_t *scalar_outputCnt,
-	io_buf_ptr_t *var_output,
-	mach_msg_type_number_t *var_outputCnt
-);
-
-/* Routine io_service_get_matching_service */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_get_matching_service
-(
-	mach_port_t master_port,
-	io_string_t matching,
-	mach_port_t *service
-);
-
-/* Routine io_service_get_matching_service_ool */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_get_matching_service_ool
-(
-	mach_port_t master_port,
-	io_buf_ptr_t matching,
-	mach_msg_type_number_t matchingCnt,
-	kern_return_t *result,
-	mach_port_t *service
-);
-
-/* Routine io_service_get_authorization_id */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_get_authorization_id
-(
-	mach_port_t service,
-	uint64_t *authorization_id
-);
-
-/* Routine io_service_set_authorization_id */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_set_authorization_id
-(
-	mach_port_t service,
-	uint64_t authorization_id
-);
-
-/* Routine io_server_version */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_server_version
-(
-	mach_port_t master_port,
-	uint64_t *version
-);
-
-/* Routine io_registry_entry_get_properties_bin */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_properties_bin
-(
-	mach_port_t registry_entry,
-	io_buf_ptr_t *properties,
-	mach_msg_type_number_t *propertiesCnt
-);
-
-/* Routine io_registry_entry_get_property_bin */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_property_bin
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	io_name_t property_name,
-	uint32_t options,
-	io_buf_ptr_t *properties,
-	mach_msg_type_number_t *propertiesCnt
-);
-
-/* Routine io_service_get_matching_service_bin */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_get_matching_service_bin
-(
-	mach_port_t master_port,
-	io_struct_inband_t matching,
-	mach_msg_type_number_t matchingCnt,
-	mach_port_t *service
-);
-
-/* Routine io_service_get_matching_services_bin */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_get_matching_services_bin
-(
-	mach_port_t master_port,
-	io_struct_inband_t matching,
-	mach_msg_type_number_t matchingCnt,
-	mach_port_t *existing
-);
-
-/* Routine io_service_match_property_table_bin */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_match_property_table_bin
-(
-	mach_port_t service,
-	io_struct_inband_t matching,
-	mach_msg_type_number_t matchingCnt,
-	boolean_t *matches
-);
-
-/* Routine io_service_add_notification_bin */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_service_add_notification_bin
-(
-	mach_port_t master_port,
-	io_name_t notification_type,
-	io_struct_inband_t matching,
-	mach_msg_type_number_t matchingCnt,
-	mach_port_t wake_port,
-	io_async_ref_t reference,
-	mach_msg_type_number_t referenceCnt,
-	mach_port_t *notification
-);
-
-/* Routine io_registry_entry_get_path_ool */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_get_path_ool
-(
-	mach_port_t registry_entry,
-	io_name_t plane,
-	io_string_inband_t path,
-	io_buf_ptr_t *path_ool,
-	mach_msg_type_number_t *path_oolCnt
-);
-
-/* Routine io_registry_entry_from_path_ool */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_registry_entry_from_path_ool
-(
-	mach_port_t master_port,
-	io_string_inband_t path,
-	io_buf_ptr_t path_ool,
-	mach_msg_type_number_t path_oolCnt,
-	kern_return_t *result,
-	mach_port_t *registry_entry
-);
-
-/* Routine io_device_tree_entry_exists_with_name */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t io_device_tree_entry_exists_with_name
-(
-	mach_port_t master_port,
-	io_name_t name,
-	boolean_t *exists
-);
-
-__END_DECLS
-
-/********************** Caution **************************/
-/* The following data types should be used to calculate  */
-/* maximum message sizes only. The actual message may be */
-/* smaller, and the position of the arguments within the */
-/* message layout may vary from what is presented here.  */
-/* For example, if any of the arguments are variable-    */
-/* sized, and less than the maximum is sent, the data    */
-/* will be packed tight in the actual message to reduce  */
-/* the presence of holes.                                */
-/********************** Caution **************************/
-
-/* typedefs for all requests */
-
-#ifndef __Request__iokit_subsystem__defined
-#define __Request__iokit_subsystem__defined
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_object_get_class_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t classNameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t classNameCnt;
-		char className[128];
-	} __Request__io_object_conforms_to_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_iterator_next_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_iterator_reset_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t matchingOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t matchingCnt;
-		char matching[512];
-	} __Request__io_service_get_matching_services_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t property_nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t property_nameCnt;
-		char property_name[128];
-	} __Request__io_registry_entry_get_property_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-		uint32_t options;
-	} __Request__io_registry_create_iterator_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_registry_iterator_enter_entry_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_registry_iterator_exit_entry_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t pathOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t pathCnt;
-		char path[512];
-	} __Request__io_registry_entry_from_path_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_registry_entry_get_name_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_registry_entry_get_properties_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t property_nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t property_nameCnt;
-		char property_name[128];
-		mach_msg_type_number_t dataCnt;
-	} __Request__io_registry_entry_get_property_bytes_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-	} __Request__io_registry_entry_get_child_iterator_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-	} __Request__io_registry_entry_get_parent_iterator_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_service_close_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_connect_get_service_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		uint32_t notification_type;
-		uint32_t reference;
-	} __Request__io_connect_set_notification_port_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t into_task;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		uint32_t memory_type;
-		vm_address_t address;
-		vm_size_t size;
-		uint32_t flags;
-	} __Request__io_connect_map_memory_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t connect_to;
-		/* end of the kernel processed data */
-	} __Request__io_connect_add_client_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t properties;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t propertiesCnt;
-	} __Request__io_connect_set_properties_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t selector;
-		mach_msg_type_number_t inputCnt;
-		io_user_scalar_t input[16];
-		mach_msg_type_number_t outputCnt;
-	} __Request__io_connect_method_scalarI_scalarO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t selector;
-		mach_msg_type_number_t inputCnt;
-		io_user_scalar_t input[16];
-		mach_msg_type_number_t outputCnt;
-	} __Request__io_connect_method_scalarI_structureO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t selector;
-		mach_msg_type_number_t inputCnt;
-		io_user_scalar_t input[16];
-		mach_msg_type_number_t inputStructCnt;
-		char inputStruct[4096];
-	} __Request__io_connect_method_scalarI_structureI_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t selector;
-		mach_msg_type_number_t inputCnt;
-		char input[4096];
-		mach_msg_type_number_t outputCnt;
-	} __Request__io_connect_method_structureI_structureO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-	} __Request__io_registry_entry_get_path_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_registry_get_root_entry_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t properties;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t propertiesCnt;
-	} __Request__io_registry_entry_set_properties_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-	} __Request__io_registry_entry_in_plane_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_object_get_retain_count_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_service_get_busy_state_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_timespec_t wait_time;
-	} __Request__io_service_wait_quiet_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-		uint32_t options;
-	} __Request__io_registry_entry_create_iterator_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_iterator_is_valid_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t inData;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		uint32_t flag;
-		mach_msg_type_number_t inDataCnt;
-	} __Request__io_catalog_send_data_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t flag;
-		mach_msg_type_number_t nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t nameCnt;
-		char name[128];
-	} __Request__io_catalog_terminate_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t flag;
-	} __Request__io_catalog_get_data_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_catalog_get_gen_count_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t nameCnt;
-		char name[128];
-	} __Request__io_catalog_module_loaded_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t flag;
-	} __Request__io_catalog_reset_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t options;
-	} __Request__io_service_request_probe_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-	} __Request__io_registry_entry_get_name_in_plane_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t matchingOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t matchingCnt;
-		char matching[512];
-	} __Request__io_service_match_property_table_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t wake_port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t referenceCnt;
-		io_user_reference_t reference[8];
-		uint32_t selector;
-		mach_msg_type_number_t inputCnt;
-		io_user_scalar_t input[16];
-		mach_msg_type_number_t outputCnt;
-	} __Request__io_async_method_scalarI_scalarO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t wake_port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t referenceCnt;
-		io_user_reference_t reference[8];
-		uint32_t selector;
-		mach_msg_type_number_t inputCnt;
-		io_user_scalar_t input[16];
-		mach_msg_type_number_t outputCnt;
-	} __Request__io_async_method_scalarI_structureO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t wake_port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t referenceCnt;
-		io_user_reference_t reference[8];
-		uint32_t selector;
-		mach_msg_type_number_t inputCnt;
-		io_user_scalar_t input[16];
-		mach_msg_type_number_t inputStructCnt;
-		char inputStruct[4096];
-	} __Request__io_async_method_scalarI_structureI_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t wake_port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t referenceCnt;
-		io_user_reference_t reference[8];
-		uint32_t selector;
-		mach_msg_type_number_t inputCnt;
-		char input[4096];
-		mach_msg_type_number_t outputCnt;
-	} __Request__io_async_method_structureI_structureO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t wake_port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t notification_typeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t notification_typeCnt;
-		char notification_type[128];
-		mach_msg_type_number_t matchingOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t matchingCnt;
-		char matching[512];
-		mach_msg_type_number_t referenceCnt;
-		io_user_reference_t reference[8];
-	} __Request__io_service_add_notification_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t wake_port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t type_of_interestOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t type_of_interestCnt;
-		char type_of_interest[128];
-		mach_msg_type_number_t referenceCnt;
-		io_user_reference_t reference[8];
-	} __Request__io_service_add_interest_notification_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		natural_t notify_ref;
-		natural_t response;
-	} __Request__io_service_acknowledge_notification_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		natural_t notification_type;
-	} __Request__io_connect_get_notification_semaphore_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t into_task;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		uint32_t memory_type;
-		vm_address_t address;
-	} __Request__io_connect_unmap_memory_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-	} __Request__io_registry_entry_get_location_in_plane_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-		mach_msg_type_number_t property_nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t property_nameCnt;
-		char property_name[128];
-		uint32_t options;
-	} __Request__io_registry_entry_get_property_recursively_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_service_get_state_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t matching;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t matchingCnt;
-	} __Request__io_service_get_matching_services_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t matching;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t matchingCnt;
-	} __Request__io_service_match_property_table_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t matching;
-		mach_msg_port_descriptor_t wake_port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t notification_typeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t notification_typeCnt;
-		char notification_type[128];
-		mach_msg_type_number_t matchingCnt;
-		mach_msg_type_number_t referenceCnt;
-		io_user_reference_t reference[8];
-	} __Request__io_service_add_notification_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t obj_nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t obj_nameCnt;
-		char obj_name[128];
-	} __Request__io_object_get_superclass_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t obj_nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t obj_nameCnt;
-		char obj_name[128];
-	} __Request__io_object_get_bundle_identifier_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t owningTask;
-		mach_msg_ool_descriptor_t properties;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		uint32_t connect_type;
-		NDR_record_t ndr;
-		mach_msg_type_number_t propertiesCnt;
-	} __Request__io_service_open_extended_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t into_task;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		uint32_t memory_type;
-		mach_vm_address_t address;
-		mach_vm_size_t size;
-		uint32_t flags;
-	} __Request__io_connect_map_memory_into_task_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t from_task;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		uint32_t memory_type;
-		mach_vm_address_t address;
-	} __Request__io_connect_unmap_memory_from_task_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t selector;
-		mach_msg_type_number_t scalar_inputCnt;
-		uint64_t scalar_input[16];
-		mach_msg_type_number_t inband_inputCnt;
-		char inband_input[4096];
-		mach_vm_address_t ool_input;
-		mach_vm_size_t ool_input_size;
-		mach_msg_type_number_t inband_outputCnt;
-		mach_msg_type_number_t scalar_outputCnt;
-		mach_vm_address_t ool_output;
-		mach_vm_size_t ool_output_size;
-	} __Request__io_connect_method_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t wake_port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t referenceCnt;
-		uint64_t reference[8];
-		uint32_t selector;
-		mach_msg_type_number_t scalar_inputCnt;
-		uint64_t scalar_input[16];
-		mach_msg_type_number_t inband_inputCnt;
-		char inband_input[4096];
-		mach_vm_address_t ool_input;
-		mach_vm_size_t ool_input_size;
-		mach_msg_type_number_t inband_outputCnt;
-		mach_msg_type_number_t scalar_outputCnt;
-		mach_vm_address_t ool_output;
-		mach_vm_size_t ool_output_size;
-	} __Request__io_connect_async_method_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_registry_entry_get_registry_entry_id_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint32_t selector;
-		mach_msg_type_number_t scalar_inputCnt;
-		uint64_t scalar_input[16];
-		mach_msg_type_number_t inband_inputCnt;
-		char inband_input[4096];
-		mach_vm_address_t ool_input;
-		mach_vm_size_t ool_input_size;
-		mach_msg_type_number_t inband_outputCnt;
-		mach_msg_type_number_t scalar_outputCnt;
-	} __Request__io_connect_method_var_output_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t matchingOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t matchingCnt;
-		char matching[512];
-	} __Request__io_service_get_matching_service_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t matching;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t matchingCnt;
-	} __Request__io_service_get_matching_service_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_service_get_authorization_id_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		uint64_t authorization_id;
-	} __Request__io_service_set_authorization_id_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_server_version_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-	} __Request__io_registry_entry_get_properties_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-		mach_msg_type_number_t property_nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t property_nameCnt;
-		char property_name[128];
-		uint32_t options;
-	} __Request__io_registry_entry_get_property_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t matchingCnt;
-		char matching[4096];
-	} __Request__io_service_get_matching_service_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t matchingCnt;
-		char matching[4096];
-	} __Request__io_service_get_matching_services_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t matchingCnt;
-		char matching[4096];
-	} __Request__io_service_match_property_table_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t wake_port;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t notification_typeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t notification_typeCnt;
-		char notification_type[128];
-		mach_msg_type_number_t matchingCnt;
-		char matching[4096];
-		mach_msg_type_number_t referenceCnt;
-		io_user_reference_t reference[8];
-	} __Request__io_service_add_notification_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t planeOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t planeCnt;
-		char plane[128];
-	} __Request__io_registry_entry_get_path_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t path_ool;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t pathOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t pathCnt;
-		char path[4096];
-		mach_msg_type_number_t path_oolCnt;
-	} __Request__io_registry_entry_from_path_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		mach_msg_type_number_t nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t nameCnt;
-		char name[128];
-	} __Request__io_device_tree_entry_exists_with_name_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-#endif /* !__Request__iokit_subsystem__defined */
-
-/* union of all requests */
-
-#ifndef __RequestUnion__iokit_subsystem__defined
-#define __RequestUnion__iokit_subsystem__defined
-union __RequestUnion__iokit_subsystem {
-	__Request__io_object_get_class_t Request_io_object_get_class;
-	__Request__io_object_conforms_to_t Request_io_object_conforms_to;
-	__Request__io_iterator_next_t Request_io_iterator_next;
-	__Request__io_iterator_reset_t Request_io_iterator_reset;
-	__Request__io_service_get_matching_services_t Request_io_service_get_matching_services;
-	__Request__io_registry_entry_get_property_t Request_io_registry_entry_get_property;
-	__Request__io_registry_create_iterator_t Request_io_registry_create_iterator;
-	__Request__io_registry_iterator_enter_entry_t Request_io_registry_iterator_enter_entry;
-	__Request__io_registry_iterator_exit_entry_t Request_io_registry_iterator_exit_entry;
-	__Request__io_registry_entry_from_path_t Request_io_registry_entry_from_path;
-	__Request__io_registry_entry_get_name_t Request_io_registry_entry_get_name;
-	__Request__io_registry_entry_get_properties_t Request_io_registry_entry_get_properties;
-	__Request__io_registry_entry_get_property_bytes_t Request_io_registry_entry_get_property_bytes;
-	__Request__io_registry_entry_get_child_iterator_t Request_io_registry_entry_get_child_iterator;
-	__Request__io_registry_entry_get_parent_iterator_t Request_io_registry_entry_get_parent_iterator;
-	__Request__io_service_close_t Request_io_service_close;
-	__Request__io_connect_get_service_t Request_io_connect_get_service;
-	__Request__io_connect_set_notification_port_t Request_io_connect_set_notification_port;
-	__Request__io_connect_map_memory_t Request_io_connect_map_memory;
-	__Request__io_connect_add_client_t Request_io_connect_add_client;
-	__Request__io_connect_set_properties_t Request_io_connect_set_properties;
-	__Request__io_connect_method_scalarI_scalarO_t Request_io_connect_method_scalarI_scalarO;
-	__Request__io_connect_method_scalarI_structureO_t Request_io_connect_method_scalarI_structureO;
-	__Request__io_connect_method_scalarI_structureI_t Request_io_connect_method_scalarI_structureI;
-	__Request__io_connect_method_structureI_structureO_t Request_io_connect_method_structureI_structureO;
-	__Request__io_registry_entry_get_path_t Request_io_registry_entry_get_path;
-	__Request__io_registry_get_root_entry_t Request_io_registry_get_root_entry;
-	__Request__io_registry_entry_set_properties_t Request_io_registry_entry_set_properties;
-	__Request__io_registry_entry_in_plane_t Request_io_registry_entry_in_plane;
-	__Request__io_object_get_retain_count_t Request_io_object_get_retain_count;
-	__Request__io_service_get_busy_state_t Request_io_service_get_busy_state;
-	__Request__io_service_wait_quiet_t Request_io_service_wait_quiet;
-	__Request__io_registry_entry_create_iterator_t Request_io_registry_entry_create_iterator;
-	__Request__io_iterator_is_valid_t Request_io_iterator_is_valid;
-	__Request__io_catalog_send_data_t Request_io_catalog_send_data;
-	__Request__io_catalog_terminate_t Request_io_catalog_terminate;
-	__Request__io_catalog_get_data_t Request_io_catalog_get_data;
-	__Request__io_catalog_get_gen_count_t Request_io_catalog_get_gen_count;
-	__Request__io_catalog_module_loaded_t Request_io_catalog_module_loaded;
-	__Request__io_catalog_reset_t Request_io_catalog_reset;
-	__Request__io_service_request_probe_t Request_io_service_request_probe;
-	__Request__io_registry_entry_get_name_in_plane_t Request_io_registry_entry_get_name_in_plane;
-	__Request__io_service_match_property_table_t Request_io_service_match_property_table;
-	__Request__io_async_method_scalarI_scalarO_t Request_io_async_method_scalarI_scalarO;
-	__Request__io_async_method_scalarI_structureO_t Request_io_async_method_scalarI_structureO;
-	__Request__io_async_method_scalarI_structureI_t Request_io_async_method_scalarI_structureI;
-	__Request__io_async_method_structureI_structureO_t Request_io_async_method_structureI_structureO;
-	__Request__io_service_add_notification_t Request_io_service_add_notification;
-	__Request__io_service_add_interest_notification_t Request_io_service_add_interest_notification;
-	__Request__io_service_acknowledge_notification_t Request_io_service_acknowledge_notification;
-	__Request__io_connect_get_notification_semaphore_t Request_io_connect_get_notification_semaphore;
-	__Request__io_connect_unmap_memory_t Request_io_connect_unmap_memory;
-	__Request__io_registry_entry_get_location_in_plane_t Request_io_registry_entry_get_location_in_plane;
-	__Request__io_registry_entry_get_property_recursively_t Request_io_registry_entry_get_property_recursively;
-	__Request__io_service_get_state_t Request_io_service_get_state;
-	__Request__io_service_get_matching_services_ool_t Request_io_service_get_matching_services_ool;
-	__Request__io_service_match_property_table_ool_t Request_io_service_match_property_table_ool;
-	__Request__io_service_add_notification_ool_t Request_io_service_add_notification_ool;
-	__Request__io_object_get_superclass_t Request_io_object_get_superclass;
-	__Request__io_object_get_bundle_identifier_t Request_io_object_get_bundle_identifier;
-	__Request__io_service_open_extended_t Request_io_service_open_extended;
-	__Request__io_connect_map_memory_into_task_t Request_io_connect_map_memory_into_task;
-	__Request__io_connect_unmap_memory_from_task_t Request_io_connect_unmap_memory_from_task;
-	__Request__io_connect_method_t Request_io_connect_method;
-	__Request__io_connect_async_method_t Request_io_connect_async_method;
-	__Request__io_registry_entry_get_registry_entry_id_t Request_io_registry_entry_get_registry_entry_id;
-	__Request__io_connect_method_var_output_t Request_io_connect_method_var_output;
-	__Request__io_service_get_matching_service_t Request_io_service_get_matching_service;
-	__Request__io_service_get_matching_service_ool_t Request_io_service_get_matching_service_ool;
-	__Request__io_service_get_authorization_id_t Request_io_service_get_authorization_id;
-	__Request__io_service_set_authorization_id_t Request_io_service_set_authorization_id;
-	__Request__io_server_version_t Request_io_server_version;
-	__Request__io_registry_entry_get_properties_bin_t Request_io_registry_entry_get_properties_bin;
-	__Request__io_registry_entry_get_property_bin_t Request_io_registry_entry_get_property_bin;
-	__Request__io_service_get_matching_service_bin_t Request_io_service_get_matching_service_bin;
-	__Request__io_service_get_matching_services_bin_t Request_io_service_get_matching_services_bin;
-	__Request__io_service_match_property_table_bin_t Request_io_service_match_property_table_bin;
-	__Request__io_service_add_notification_bin_t Request_io_service_add_notification_bin;
-	__Request__io_registry_entry_get_path_ool_t Request_io_registry_entry_get_path_ool;
-	__Request__io_registry_entry_from_path_ool_t Request_io_registry_entry_from_path_ool;
-	__Request__io_device_tree_entry_exists_with_name_t Request_io_device_tree_entry_exists_with_name;
-};
-#endif /* !__RequestUnion__iokit_subsystem__defined */
-/* typedefs for all replies */
-
-#ifndef __Reply__iokit_subsystem__defined
-#define __Reply__iokit_subsystem__defined
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t classNameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t classNameCnt;
-		char className[128];
-	} __Reply__io_object_get_class_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		boolean_t conforms;
-	} __Reply__io_object_conforms_to_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t object;
-		/* end of the kernel processed data */
-	} __Reply__io_iterator_next_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_iterator_reset_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t existing;
-		/* end of the kernel processed data */
-	} __Reply__io_service_get_matching_services_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t properties;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t propertiesCnt;
-	} __Reply__io_registry_entry_get_property_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t iterator;
-		/* end of the kernel processed data */
-	} __Reply__io_registry_create_iterator_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_registry_iterator_enter_entry_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_registry_iterator_exit_entry_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t registry_entry;
-		/* end of the kernel processed data */
-	} __Reply__io_registry_entry_from_path_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t nameCnt;
-		char name[128];
-	} __Reply__io_registry_entry_get_name_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t properties;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t propertiesCnt;
-	} __Reply__io_registry_entry_get_properties_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t dataCnt;
-		char data[4096];
-	} __Reply__io_registry_entry_get_property_bytes_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t iterator;
-		/* end of the kernel processed data */
-	} __Reply__io_registry_entry_get_child_iterator_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t iterator;
-		/* end of the kernel processed data */
-	} __Reply__io_registry_entry_get_parent_iterator_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_service_close_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t service;
-		/* end of the kernel processed data */
-	} __Reply__io_connect_get_service_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_connect_set_notification_port_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		vm_address_t address;
-		vm_size_t size;
-	} __Reply__io_connect_map_memory_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_connect_add_client_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		kern_return_t result;
-	} __Reply__io_connect_set_properties_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t outputCnt;
-		io_user_scalar_t output[16];
-	} __Reply__io_connect_method_scalarI_scalarO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t outputCnt;
-		char output[4096];
-	} __Reply__io_connect_method_scalarI_structureO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_connect_method_scalarI_structureI_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t outputCnt;
-		char output[4096];
-	} __Reply__io_connect_method_structureI_structureO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t pathOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t pathCnt;
-		char path[512];
-	} __Reply__io_registry_entry_get_path_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t root;
-		/* end of the kernel processed data */
-	} __Reply__io_registry_get_root_entry_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		kern_return_t result;
-	} __Reply__io_registry_entry_set_properties_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		boolean_t inPlane;
-	} __Reply__io_registry_entry_in_plane_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		uint32_t retainCount;
-	} __Reply__io_object_get_retain_count_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		uint32_t busyState;
-	} __Reply__io_service_get_busy_state_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_service_wait_quiet_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t iterator;
-		/* end of the kernel processed data */
-	} __Reply__io_registry_entry_create_iterator_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		boolean_t is_valid;
-	} __Reply__io_iterator_is_valid_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		kern_return_t result;
-	} __Reply__io_catalog_send_data_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_catalog_terminate_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t outData;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t outDataCnt;
-	} __Reply__io_catalog_get_data_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		uint32_t genCount;
-	} __Reply__io_catalog_get_gen_count_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_catalog_module_loaded_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_catalog_reset_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_service_request_probe_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t nameCnt;
-		char name[128];
-	} __Reply__io_registry_entry_get_name_in_plane_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		boolean_t matches;
-	} __Reply__io_service_match_property_table_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t outputCnt;
-		io_user_scalar_t output[16];
-	} __Reply__io_async_method_scalarI_scalarO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t outputCnt;
-		char output[4096];
-	} __Reply__io_async_method_scalarI_structureO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_async_method_scalarI_structureI_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t outputCnt;
-		char output[4096];
-	} __Reply__io_async_method_structureI_structureO_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t notification;
-		/* end of the kernel processed data */
-	} __Reply__io_service_add_notification_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t notification;
-		/* end of the kernel processed data */
-	} __Reply__io_service_add_interest_notification_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_service_acknowledge_notification_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t semaphore;
-		/* end of the kernel processed data */
-	} __Reply__io_connect_get_notification_semaphore_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_connect_unmap_memory_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t locationOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t locationCnt;
-		char location[128];
-	} __Reply__io_registry_entry_get_location_in_plane_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t properties;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t propertiesCnt;
-	} __Reply__io_registry_entry_get_property_recursively_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		uint64_t state;
-		uint32_t busy_state;
-		uint64_t accumulated_busy_time;
-	} __Reply__io_service_get_state_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t existing;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		kern_return_t result;
-	} __Reply__io_service_get_matching_services_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		kern_return_t result;
-		boolean_t matches;
-	} __Reply__io_service_match_property_table_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t notification;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		kern_return_t result;
-	} __Reply__io_service_add_notification_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t class_nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t class_nameCnt;
-		char class_name[128];
-	} __Reply__io_object_get_superclass_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t class_nameOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t class_nameCnt;
-		char class_name[128];
-	} __Reply__io_object_get_bundle_identifier_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t connection;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		kern_return_t result;
-	} __Reply__io_service_open_extended_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_vm_address_t address;
-		mach_vm_size_t size;
-	} __Reply__io_connect_map_memory_into_task_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_connect_unmap_memory_from_task_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t inband_outputCnt;
-		char inband_output[4096];
-		mach_msg_type_number_t scalar_outputCnt;
-		uint64_t scalar_output[16];
-		mach_vm_size_t ool_output_size;
-	} __Reply__io_connect_method_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		mach_msg_type_number_t inband_outputCnt;
-		char inband_output[4096];
-		mach_msg_type_number_t scalar_outputCnt;
-		uint64_t scalar_output[16];
-		mach_vm_size_t ool_output_size;
-	} __Reply__io_connect_async_method_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		uint64_t entry_id;
-	} __Reply__io_registry_entry_get_registry_entry_id_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t var_output;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t inband_outputCnt;
-		char inband_output[4096];
-		mach_msg_type_number_t scalar_outputCnt;
-		uint64_t scalar_output[16];
-		mach_msg_type_number_t var_outputCnt;
-	} __Reply__io_connect_method_var_output_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t service;
-		/* end of the kernel processed data */
-	} __Reply__io_service_get_matching_service_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t service;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		kern_return_t result;
-	} __Reply__io_service_get_matching_service_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		uint64_t authorization_id;
-	} __Reply__io_service_get_authorization_id_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-	} __Reply__io_service_set_authorization_id_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		uint64_t version;
-	} __Reply__io_server_version_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t properties;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t propertiesCnt;
-	} __Reply__io_registry_entry_get_properties_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t properties;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t propertiesCnt;
-	} __Reply__io_registry_entry_get_property_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t service;
-		/* end of the kernel processed data */
-	} __Reply__io_service_get_matching_service_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t existing;
-		/* end of the kernel processed data */
-	} __Reply__io_service_get_matching_services_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		boolean_t matches;
-	} __Reply__io_service_match_property_table_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t notification;
-		/* end of the kernel processed data */
-	} __Reply__io_service_add_notification_bin_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t path_ool;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t pathOffset; /* MiG doesn't use it */
-		mach_msg_type_number_t pathCnt;
-		char path[4096];
-		mach_msg_type_number_t path_oolCnt;
-	} __Reply__io_registry_entry_get_path_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
-		mach_msg_port_descriptor_t registry_entry;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		kern_return_t result;
-	} __Reply__io_registry_entry_from_path_ool_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		NDR_record_t NDR;
-		kern_return_t RetCode;
-		boolean_t exists;
-	} __Reply__io_device_tree_entry_exists_with_name_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-#endif /* !__Reply__iokit_subsystem__defined */
-
-/* union of all replies */
-
-#ifndef __ReplyUnion__iokit_subsystem__defined
-#define __ReplyUnion__iokit_subsystem__defined
-union __ReplyUnion__iokit_subsystem {
-	__Reply__io_object_get_class_t Reply_io_object_get_class;
-	__Reply__io_object_conforms_to_t Reply_io_object_conforms_to;
-	__Reply__io_iterator_next_t Reply_io_iterator_next;
-	__Reply__io_iterator_reset_t Reply_io_iterator_reset;
-	__Reply__io_service_get_matching_services_t Reply_io_service_get_matching_services;
-	__Reply__io_registry_entry_get_property_t Reply_io_registry_entry_get_property;
-	__Reply__io_registry_create_iterator_t Reply_io_registry_create_iterator;
-	__Reply__io_registry_iterator_enter_entry_t Reply_io_registry_iterator_enter_entry;
-	__Reply__io_registry_iterator_exit_entry_t Reply_io_registry_iterator_exit_entry;
-	__Reply__io_registry_entry_from_path_t Reply_io_registry_entry_from_path;
-	__Reply__io_registry_entry_get_name_t Reply_io_registry_entry_get_name;
-	__Reply__io_registry_entry_get_properties_t Reply_io_registry_entry_get_properties;
-	__Reply__io_registry_entry_get_property_bytes_t Reply_io_registry_entry_get_property_bytes;
-	__Reply__io_registry_entry_get_child_iterator_t Reply_io_registry_entry_get_child_iterator;
-	__Reply__io_registry_entry_get_parent_iterator_t Reply_io_registry_entry_get_parent_iterator;
-	__Reply__io_service_close_t Reply_io_service_close;
-	__Reply__io_connect_get_service_t Reply_io_connect_get_service;
-	__Reply__io_connect_set_notification_port_t Reply_io_connect_set_notification_port;
-	__Reply__io_connect_map_memory_t Reply_io_connect_map_memory;
-	__Reply__io_connect_add_client_t Reply_io_connect_add_client;
-	__Reply__io_connect_set_properties_t Reply_io_connect_set_properties;
-	__Reply__io_connect_method_scalarI_scalarO_t Reply_io_connect_method_scalarI_scalarO;
-	__Reply__io_connect_method_scalarI_structureO_t Reply_io_connect_method_scalarI_structureO;
-	__Reply__io_connect_method_scalarI_structureI_t Reply_io_connect_method_scalarI_structureI;
-	__Reply__io_connect_method_structureI_structureO_t Reply_io_connect_method_structureI_structureO;
-	__Reply__io_registry_entry_get_path_t Reply_io_registry_entry_get_path;
-	__Reply__io_registry_get_root_entry_t Reply_io_registry_get_root_entry;
-	__Reply__io_registry_entry_set_properties_t Reply_io_registry_entry_set_properties;
-	__Reply__io_registry_entry_in_plane_t Reply_io_registry_entry_in_plane;
-	__Reply__io_object_get_retain_count_t Reply_io_object_get_retain_count;
-	__Reply__io_service_get_busy_state_t Reply_io_service_get_busy_state;
-	__Reply__io_service_wait_quiet_t Reply_io_service_wait_quiet;
-	__Reply__io_registry_entry_create_iterator_t Reply_io_registry_entry_create_iterator;
-	__Reply__io_iterator_is_valid_t Reply_io_iterator_is_valid;
-	__Reply__io_catalog_send_data_t Reply_io_catalog_send_data;
-	__Reply__io_catalog_terminate_t Reply_io_catalog_terminate;
-	__Reply__io_catalog_get_data_t Reply_io_catalog_get_data;
-	__Reply__io_catalog_get_gen_count_t Reply_io_catalog_get_gen_count;
-	__Reply__io_catalog_module_loaded_t Reply_io_catalog_module_loaded;
-	__Reply__io_catalog_reset_t Reply_io_catalog_reset;
-	__Reply__io_service_request_probe_t Reply_io_service_request_probe;
-	__Reply__io_registry_entry_get_name_in_plane_t Reply_io_registry_entry_get_name_in_plane;
-	__Reply__io_service_match_property_table_t Reply_io_service_match_property_table;
-	__Reply__io_async_method_scalarI_scalarO_t Reply_io_async_method_scalarI_scalarO;
-	__Reply__io_async_method_scalarI_structureO_t Reply_io_async_method_scalarI_structureO;
-	__Reply__io_async_method_scalarI_structureI_t Reply_io_async_method_scalarI_structureI;
-	__Reply__io_async_method_structureI_structureO_t Reply_io_async_method_structureI_structureO;
-	__Reply__io_service_add_notification_t Reply_io_service_add_notification;
-	__Reply__io_service_add_interest_notification_t Reply_io_service_add_interest_notification;
-	__Reply__io_service_acknowledge_notification_t Reply_io_service_acknowledge_notification;
-	__Reply__io_connect_get_notification_semaphore_t Reply_io_connect_get_notification_semaphore;
-	__Reply__io_connect_unmap_memory_t Reply_io_connect_unmap_memory;
-	__Reply__io_registry_entry_get_location_in_plane_t Reply_io_registry_entry_get_location_in_plane;
-	__Reply__io_registry_entry_get_property_recursively_t Reply_io_registry_entry_get_property_recursively;
-	__Reply__io_service_get_state_t Reply_io_service_get_state;
-	__Reply__io_service_get_matching_services_ool_t Reply_io_service_get_matching_services_ool;
-	__Reply__io_service_match_property_table_ool_t Reply_io_service_match_property_table_ool;
-	__Reply__io_service_add_notification_ool_t Reply_io_service_add_notification_ool;
-	__Reply__io_object_get_superclass_t Reply_io_object_get_superclass;
-	__Reply__io_object_get_bundle_identifier_t Reply_io_object_get_bundle_identifier;
-	__Reply__io_service_open_extended_t Reply_io_service_open_extended;
-	__Reply__io_connect_map_memory_into_task_t Reply_io_connect_map_memory_into_task;
-	__Reply__io_connect_unmap_memory_from_task_t Reply_io_connect_unmap_memory_from_task;
-	__Reply__io_connect_method_t Reply_io_connect_method;
-	__Reply__io_connect_async_method_t Reply_io_connect_async_method;
-	__Reply__io_registry_entry_get_registry_entry_id_t Reply_io_registry_entry_get_registry_entry_id;
-	__Reply__io_connect_method_var_output_t Reply_io_connect_method_var_output;
-	__Reply__io_service_get_matching_service_t Reply_io_service_get_matching_service;
-	__Reply__io_service_get_matching_service_ool_t Reply_io_service_get_matching_service_ool;
-	__Reply__io_service_get_authorization_id_t Reply_io_service_get_authorization_id;
-	__Reply__io_service_set_authorization_id_t Reply_io_service_set_authorization_id;
-	__Reply__io_server_version_t Reply_io_server_version;
-	__Reply__io_registry_entry_get_properties_bin_t Reply_io_registry_entry_get_properties_bin;
-	__Reply__io_registry_entry_get_property_bin_t Reply_io_registry_entry_get_property_bin;
-	__Reply__io_service_get_matching_service_bin_t Reply_io_service_get_matching_service_bin;
-	__Reply__io_service_get_matching_services_bin_t Reply_io_service_get_matching_services_bin;
-	__Reply__io_service_match_property_table_bin_t Reply_io_service_match_property_table_bin;
-	__Reply__io_service_add_notification_bin_t Reply_io_service_add_notification_bin;
-	__Reply__io_registry_entry_get_path_ool_t Reply_io_registry_entry_get_path_ool;
-	__Reply__io_registry_entry_from_path_ool_t Reply_io_registry_entry_from_path_ool;
-	__Reply__io_device_tree_entry_exists_with_name_t Reply_io_device_tree_entry_exists_with_name;
-};
-#endif /* !__RequestUnion__iokit_subsystem__defined */
-
-#ifndef subsystem_to_name_map_iokit
-#define subsystem_to_name_map_iokit \
-    { "io_object_get_class", 2800 },\
-    { "io_object_conforms_to", 2801 },\
-    { "io_iterator_next", 2802 },\
-    { "io_iterator_reset", 2803 },\
-    { "io_service_get_matching_services", 2804 },\
-    { "io_registry_entry_get_property", 2805 },\
-    { "io_registry_create_iterator", 2806 },\
-    { "io_registry_iterator_enter_entry", 2807 },\
-    { "io_registry_iterator_exit_entry", 2808 },\
-    { "io_registry_entry_from_path", 2809 },\
-    { "io_registry_entry_get_name", 2810 },\
-    { "io_registry_entry_get_properties", 2811 },\
-    { "io_registry_entry_get_property_bytes", 2812 },\
-    { "io_registry_entry_get_child_iterator", 2813 },\
-    { "io_registry_entry_get_parent_iterator", 2814 },\
-    { "io_service_close", 2816 },\
-    { "io_connect_get_service", 2817 },\
-    { "io_connect_set_notification_port", 2818 },\
-    { "io_connect_map_memory", 2819 },\
-    { "io_connect_add_client", 2820 },\
-    { "io_connect_set_properties", 2821 },\
-    { "io_connect_method_scalarI_scalarO", 2822 },\
-    { "io_connect_method_scalarI_structureO", 2823 },\
-    { "io_connect_method_scalarI_structureI", 2824 },\
-    { "io_connect_method_structureI_structureO", 2825 },\
-    { "io_registry_entry_get_path", 2826 },\
-    { "io_registry_get_root_entry", 2827 },\
-    { "io_registry_entry_set_properties", 2828 },\
-    { "io_registry_entry_in_plane", 2829 },\
-    { "io_object_get_retain_count", 2830 },\
-    { "io_service_get_busy_state", 2831 },\
-    { "io_service_wait_quiet", 2832 },\
-    { "io_registry_entry_create_iterator", 2833 },\
-    { "io_iterator_is_valid", 2834 },\
-    { "io_catalog_send_data", 2836 },\
-    { "io_catalog_terminate", 2837 },\
-    { "io_catalog_get_data", 2838 },\
-    { "io_catalog_get_gen_count", 2839 },\
-    { "io_catalog_module_loaded", 2840 },\
-    { "io_catalog_reset", 2841 },\
-    { "io_service_request_probe", 2842 },\
-    { "io_registry_entry_get_name_in_plane", 2843 },\
-    { "io_service_match_property_table", 2844 },\
-    { "io_async_method_scalarI_scalarO", 2845 },\
-    { "io_async_method_scalarI_structureO", 2846 },\
-    { "io_async_method_scalarI_structureI", 2847 },\
-    { "io_async_method_structureI_structureO", 2848 },\
-    { "io_service_add_notification", 2849 },\
-    { "io_service_add_interest_notification", 2850 },\
-    { "io_service_acknowledge_notification", 2851 },\
-    { "io_connect_get_notification_semaphore", 2852 },\
-    { "io_connect_unmap_memory", 2853 },\
-    { "io_registry_entry_get_location_in_plane", 2854 },\
-    { "io_registry_entry_get_property_recursively", 2855 },\
-    { "io_service_get_state", 2856 },\
-    { "io_service_get_matching_services_ool", 2857 },\
-    { "io_service_match_property_table_ool", 2858 },\
-    { "io_service_add_notification_ool", 2859 },\
-    { "io_object_get_superclass", 2860 },\
-    { "io_object_get_bundle_identifier", 2861 },\
-    { "io_service_open_extended", 2862 },\
-    { "io_connect_map_memory_into_task", 2863 },\
-    { "io_connect_unmap_memory_from_task", 2864 },\
-    { "io_connect_method", 2865 },\
-    { "io_connect_async_method", 2866 },\
-    { "io_registry_entry_get_registry_entry_id", 2871 },\
-    { "io_connect_method_var_output", 2872 },\
-    { "io_service_get_matching_service", 2873 },\
-    { "io_service_get_matching_service_ool", 2874 },\
-    { "io_service_get_authorization_id", 2875 },\
-    { "io_service_set_authorization_id", 2876 },\
-    { "io_server_version", 2877 },\
-    { "io_registry_entry_get_properties_bin", 2878 },\
-    { "io_registry_entry_get_property_bin", 2879 },\
-    { "io_service_get_matching_service_bin", 2880 },\
-    { "io_service_get_matching_services_bin", 2881 },\
-    { "io_service_match_property_table_bin", 2882 },\
-    { "io_service_add_notification_bin", 2883 },\
-    { "io_registry_entry_get_path_ool", 2885 },\
-    { "io_registry_entry_from_path_ool", 2886 },\
-    { "io_device_tree_entry_exists_with_name", 2887 }
-#endif
-
-#ifdef __AfterMigUserHeader
-__AfterMigUserHeader
-#endif /* __AfterMigUserHeader */
-
-#endif	 /* _iokit_user_ */
-
-#endif /* !__LP64__ */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/ps/IOPowerSources.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h
--- /tmp/59329-18111/IOKit.framework/Headers/ps/IOPowerSources.h	2019-06-05 16:02:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/ps/IOPowerSources.h	2019-05-21 23:46:31.000000000 -0700
@@ -76,10 +76,12 @@
 
 /*! @constant   kIOPSLowBatteryWarningEarly
  *
- *  @abstract   The system is in an early low battery situation.
+ *  @abstract   The battery can provide no more than 20 minutes of runtime.
  *
- *  @discussion Per Apple's definition, the battery has dropped below 22% remaining power.
- *              OS X alerts the user by changing the color of BatteryMonitor to red. 
+ *  @discussion OS X makes no guarantees that the system shall remain in Early Warning for 20 minutes.
+ *              Batteries are frequently calibrated differently and may provide runtime
+ *              for more, or less, than the estimated 20 minutes.
+ *              OS X alerts the user by changing the color of BatteryMonitor to red.
  *              Warning the user is optional for full screen apps.
  */
     kIOPSLowBatteryWarningEarly = 2,
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/pwr_mgt/IOPM.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h
--- /tmp/59329-18111/IOKit.framework/Headers/pwr_mgt/IOPM.h	2019-06-05 16:02:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPM.h	2019-05-24 17:54:47.000000000 -0700
@@ -473,7 +473,7 @@
  * Argument accompanying the kIOPMMessageSleepWakeUUIDChange notification when
  * the current UUID has been removed.
  */
-#define kIOPMMessageSleepWakeUUIDCleared                ((void *)0)
+#define kIOPMMessageSleepWakeUUIDCleared                ((void *)NULL)
 
 /*! kIOPMMessageDriverAssertionsChanged
  *  Sent when kernel PM driver assertions have changed.
@@ -510,7 +510,8 @@
 	kIOPMProcessorSpeedChange     = (1 << 8),// change the processor speed
 	kIOPMOverTemp                 = (1 << 9),// system dangerously hot
 	kIOPMClamshellOpened          = (1 << 10),// clamshell was opened
-	kIOPMDWOverTemp               = (1 << 11)// DarkWake thermal limits exceeded.
+	kIOPMDWOverTemp               = (1 << 11),// DarkWake thermal limits exceeded.
+	kIOPMPowerButtonUp            = (1 << 12) // Power button up
 };
 
 
@@ -589,7 +590,7 @@
 #define kIOPMPSLegacyBatteryInfoKey                 "LegacyBatteryInfo"
 #define kIOPMPSBatteryHealthKey                     "BatteryHealth"
 #define kIOPMPSHealthConfidenceKey                  "HealthConfidence"
-#define kIOPMPSCapacityEstimatedKey                     "CapacityEstimated"
+#define kIOPMPSCapacityEstimatedKey                 "CapacityEstimated"
 #define kIOPMPSBatteryChargeStatusKey               "ChargeStatus"
 #define kIOPMPSBatteryTemperatureKey                "Temperature"
 #define kIOPMPSAdapterDetailsKey                    "AdapterDetails"
@@ -627,13 +628,13 @@
 #define kIOPMPSAdapterDetailsRevisionKey            "AdapterRevision"
 #define kIOPMPSAdapterDetailsSerialNumberKey        "SerialNumber"
 #define kIOPMPSAdapterDetailsFamilyKey              "FamilyCode"
-#define kIOPMPSAdapterDetailsAmperageKey            "Amperage"
+#define kIOPMPSAdapterDetailsAmperageKey            "Current"
 #define kIOPMPSAdapterDetailsDescriptionKey         "Description"
 #define kIOPMPSAdapterDetailsPMUConfigurationKey    "PMUConfiguration"
-#define kIOPMPSAdapterDetailsVoltage            "AdapterVoltage"
-#define kIOPMPSAdapterDetailsSourceIDKey                    "SourceID"
-#define kIOPMPSAdapterDetailsErrorFlagsKey                  "ErrorFlags"
-#define kIOPMPSAdapterDetailsSharedSourceKey            "SharedSource"
+#define kIOPMPSAdapterDetailsVoltage                "Voltage"
+#define kIOPMPSAdapterDetailsSourceIDKey            "Source"
+#define kIOPMPSAdapterDetailsErrorFlagsKey          "ErrorFlags"
+#define kIOPMPSAdapterDetailsSharedSourceKey        "SharedSource"
 #define kIOPMPSAdapterDetailsCloakedKey             "CloakedSource"
 
 // values for kIOPSPowerAdapterFamilyKey
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/pwr_mgt/IOPMLib.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMLib.h
--- /tmp/59329-18111/IOKit.framework/Headers/pwr_mgt/IOPMLib.h	2019-06-05 16:02:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMLib.h	2019-05-21 23:46:31.000000000 -0700
@@ -529,7 +529,7 @@
  *
  *          <li> OPTIONAL: <code>kIOPMAssertionFrameworkIDKey</code> if the caller is a framework acting on behalf of a process.
  *
- *          <li> OPTIONAL: The caller may specify a timeout.
+ *          <li> OPTIONAL: <code>kIOPMAssertionTimeoutKey</code> The caller may specify a timeout.
  *      </ul>
  */
 IOReturn IOPMAssertionCreateWithProperties(
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h
--- /tmp/59329-18111/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h	2019-06-05 16:02:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h	2019-05-24 18:20:07.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 1998-2009 Apple Inc. All rights reserved.
+ * Copyright (c) 1998-2018 Apple Inc. All rights reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
  * 
@@ -1176,6 +1176,7 @@
 	UInt64							fWorkArounds;
     UInt16                          fEncryptionType;
     UInt8                           fReserved3[2];
+    UInt64                          fInstalledRAMSize;
 
 } SCSICmd_INQUIRY_PageC0_Data;
 
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h
--- /tmp/59329-18111/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h	2019-06-05 16:02:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h	2019-05-24 17:58:58.000000000 -0700
@@ -545,6 +545,34 @@
 
 
 /*!
+@defined kIOPropertyInvalidStartupDiskKey
+@discussion This key is used to denote devices when cannot be used as a startup disk.
+
+Requirement: Optional.
+
+Example:
+<pre>
+@textblock
+<dict>
+	<key>Device Characteristics</key>
+	<dict>
+		<key>Vendor Name</key>
+		<string>APPLE</string>
+		<key>Product Name</key>
+		<string>Target Disk Mode</string>
+		<key>Product Revision Level</key>
+		<string>0000</string>
+		<key>Invalid Startup Disk</key>
+		<true/>
+	</dict>
+</dict>
+@/textblock
+</pre>
+*/
+#define kIOPropertyInvalidStartupDiskKey        "Invalid Startup Disk"
+
+
+/*!
 @defined kIOPropertyMediumTypeKey
 @discussion This key is used to indicate the medium type of the device.
 
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/usb/AppleUSBDefinitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/AppleUSBDefinitions.h
--- /tmp/59329-18111/IOKit.framework/Headers/usb/AppleUSBDefinitions.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/AppleUSBDefinitions.h	2019-05-24 18:15:01.000000000 -0700
@@ -0,0 +1,1194 @@
+/*
+ * Copyright (c) 1998-2019 Apple Inc. All rights reserved.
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
+#ifndef AppleUSBCommon_AppleUSBDefinitions_h
+#define AppleUSBCommon_AppleUSBDefinitions_h
+
+#include <TargetConditionals.h>
+#if TARGET_OS_DRIVERKIT
+#include <stdint.h>
+#include <stddef.h>
+#include <sys/_types/_uuid_t.h>
+#include <DriverKit/IOTypes.h>
+#include <DriverKit/IOLib.h>
+#else
+#include <IOKit/IOTypes.h>
+#include <libkern/OSByteOrder.h>
+#endif
+
+#ifndef IOUSBBit
+#define IOUSBBit(bit)                     ((uint32_t)(1) << bit)
+#endif
+
+#ifndef IOUSBBitRange
+#define IOUSBBitRange(start, end)         (~(((uint32_t)(1) << start) - 1) & (((uint32_t)(1) << end) | (((uint32_t)(1) << end) - 1)))
+#endif
+
+#ifndef IOUSBBitRange64
+#define IOUSBBitRange64(start, end)       (~(((uint64_t)(1) << start) - 1) & (((uint64_t)(1) << end) | (((uint64_t)(1) << end) - 1)))
+#endif
+
+#ifndef IOUSBBitRangePhase
+#define IOUSBBitRangePhase(start, end)    (start)
+#endif
+
+#ifndef USBToHost16
+#define USBToHost16 OSSwapLittleToHostInt16
+#endif
+
+#ifndef HostToUSB16
+#define HostToUSB16 OSSwapHostToLittleInt16
+#endif
+
+#ifndef USBToHost32
+#define USBToHost32 OSSwapLittleToHostInt32
+#endif
+
+#ifndef HostToUSB32
+#define HostToUSB32 OSSwapHostToLittleInt32
+#endif
+
+#ifndef USBToHost64
+#define USBToHost64 OSSwapLittleToHostInt64
+#endif
+
+#ifndef HostToUSB64
+#define HostToUSB64 OSSwapHostToLittleInt64
+#endif
+
+#define kIOUSB30Bitrate5Gbps  ( 5 * 1000 * 1000 * 1000ULL)
+#define kIOUSB30Bitrate10Gbps (10 * 1000 * 1000 * 1000ULL)
+
+/*!
+ * @enum       kIOUSBAppleVendorID
+ * @discussion Apple's vendor ID, assigned by the USB-IF
+ */
+enum
+{
+    kIOUSBAppleVendorID = 0x05AC
+};
+
+#pragma mark Descriptor definitions
+
+/*!
+ * @enum  tIOUSBDescriptorType
+ * @brief Descriptor types defined by USB 2.0 Table 9-5 and USB 3.0 Table 9-6
+ */
+enum tIOUSBDescriptorType
+{
+    kIOUSBDescriptorTypeDevice                                     = 1,
+    kIOUSBDescriptorTypeConfiguration                              = 2,
+    kIOUSBDescriptorTypeString                                     = 3,
+    kIOUSBDescriptorTypeInterface                                  = 4,
+    kIOUSBDescriptorTypeEndpoint                                   = 5,
+    kIOUSBDescriptorTypeDeviceQualifier                            = 6,
+    kIOUSBDescriptorTypeOtherSpeedConfiguration                    = 7,
+    kIOUSBDescriptorTypeInterfacePower                             = 8,
+    kIOUSBDescriptorTypeOTG                                        = 9,
+    kIOUSBDescriptorTypeDebug                                      = 10,
+    kIOUSBDescriptorTypeInterfaceAssociation                       = 11,
+    kIOUSBDescriptorTypeBOS                                        = 15,
+    kIOUSBDescriptorTypeDeviceCapability                           = 16,
+    kIOUSBDecriptorTypeHID                                         = 33,
+    kIOUSBDecriptorTypeReport                                      = 34,
+    kIOUSBDescriptorTypePhysical                                   = 35,
+    kIOUSBDescriptorTypeHub                                        = 41,
+    kIOUSBDescriptorTypeSuperSpeedHub                              = 42,
+    kIOUSBDescriptorTypeSuperSpeedUSBEndpointCompanion             = 48,
+    kIOUSBDescriptorTypeSuperSpeedPlusIsochronousEndpointCompanion = 49
+};
+
+typedef enum tIOUSBDescriptorType tIOUSBDescriptorType;
+
+/*!
+ * @enum        tIOUSBDescriptorSize
+ * @brief       Size in bytes for descriptor structures
+ */
+enum tIOUSBDescriptorSize
+{
+    kIOUSBDescriptorHeaderSize                                     = 2,
+    kIOUSBDescriptorSizeDevice                                     = 18,
+    kIOUSBDescriptorSizeConfiguration                              = 9,
+    kIOUSBDescriptorSizeInterface                                  = 9,
+    kIOUSBDescriptorSizeEndpoint                                   = 7,
+    kIOUSBDescriptorSizeStringMinimum                              = kIOUSBDescriptorHeaderSize,
+    kIOUSBDescriptorSizeStringMaximum                              = 255,
+    kIOUSBDescriptorSizeDeviceQualifier                            = 10,
+    kIOUSBDescriptorSizeInterfaceAssociation                       = 8,
+    kIOUSBDescriptorSizeBOS                                        = 5,
+    kIOUSBDescriptorSizeDeviceCapability                           = 3,
+    kIOUSBDescriptorSizeUSB20ExtensionCapability                   = 7,
+    kIOUSBDescriptorSizeSuperSpeedUSBDeviceCapability              = 10,
+    kIOUSBDescriptorSizeContainerIDCapability                      = 20,
+    kIOUSBDescriptorSizeHubMinimum                                 = 9,
+    kIOUSBDescriptorSizeHubMaximum                                 = 21,
+    kIOUSBDescriptorSizeSuperSpeedHub                              = 12,
+    kIOUSBDescriptorSizeSuperSpeedUSBEndpointCompanion             = 6,
+    kIOUSBDescriptorSizeSuperSpeedPlusIsochronousEndpointCompanion = 8,
+    kIOUSBDescriptorSizeBillboardDeviceMinimum                     = 44,
+    kIOUSBDescriptorSizeBillboardDeviceMaximum                     = 256,
+    kIOUSBDescriptorSizePlatformECIDCapability                     = 28,
+    kIOUSBDescriptorSizePlatformCapability                         = 20
+};
+
+typedef enum tIOUSBDescriptorSize tIOUSBDescriptorSize;
+
+/*!
+ * @struct      IOUSBDescriptorHeader
+ * @brief       Base descriptor defined by USB 2.0 9.5
+ * @discussion  IOUSBDescriptorDefinitions declares structs to represent a variety of USB standard
+ *              descriptors.
+ */
+struct IOUSBDescriptorHeader
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+} __attribute__((packed));
+
+typedef struct IOUSBDescriptorHeader IOUSBDescriptorHeader;
+
+/*!
+ * @brief       Base descriptor defined by USB 2.0 9.5
+ * @discussion  Used to represent generic descriptor definitions
+ */
+typedef IOUSBDescriptorHeader IOUSBDescriptor;
+
+/*!
+ * @typedef    IOUSBDeviceDescriptor
+ * @discussion Descriptor for a USB Device.
+ *             See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ */
+struct IOUSBDeviceDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t bcdUSB;
+    uint8_t  bDeviceClass;
+    uint8_t  bDeviceSubClass;
+    uint8_t  bDeviceProtocol;
+    uint8_t  bMaxPacketSize0;
+    uint16_t idVendor;
+    uint16_t idProduct;
+    uint16_t bcdDevice;
+    uint8_t  iManufacturer;
+    uint8_t  iProduct;
+    uint8_t  iSerialNumber;
+    uint8_t  bNumConfigurations;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceDescriptor IOUSBDeviceDescriptor;
+
+/*!
+ * @typedef    IOUSBDeviceQualifierDescriptor
+ * @discussion USB Device Qualifier Descriptor.
+ *             See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.2: Device Qualifier
+ */
+struct IOUSBDeviceQualifierDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t bcdUSB;
+    uint8_t  bDeviceClass;
+    uint8_t  bDeviceSubClass;
+    uint8_t  bDeviceProtocol;
+    uint8_t  bMaxPacketSize0;
+    uint8_t  bNumConfigurations;
+    uint8_t  bReserved;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceQualifierDescriptor IOUSBDeviceQualifierDescriptor;
+
+/*!
+ * @typedef    IOUSBConfigurationDescHeader
+ * @discussion Header of a IOUSBConfigurationDescriptor.  Used to get the total length of the descriptor.
+ *             USB 2.0 9.6.3: Configuration
+ */
+struct IOUSBConfigurationDescHeader
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t wTotalLength;
+} __attribute__((packed));
+
+typedef struct IOUSBConfigurationDescHeader IOUSBConfigurationDescHeader;
+
+/*!
+ * @typedef    IOUSBConfigurationDescriptor
+ * @discussion Standard USB Configuration Descriptor.  It is variable length, so this only specifies
+ *             the known fields.  We use the wTotalLength field to read the whole descriptor.
+ *             See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.3: Configuration
+ */
+struct IOUSBConfigurationDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t wTotalLength;
+    uint8_t  bNumInterfaces;
+    uint8_t  bConfigurationValue;
+    uint8_t  iConfiguration;
+    uint8_t  bmAttributes;
+    uint8_t  MaxPower;
+} __attribute__((packed));
+
+typedef struct IOUSBConfigurationDescriptor IOUSBConfigurationDescriptor;
+
+
+enum
+{
+    kIOUSBConfigurationDescriptorAttributeRemoteWakeCapable = IOUSBBit(5),
+    kIOUSBConfigurationDescriptorAttributeSelfPowered       = IOUSBBit(6)
+};
+
+
+/*!
+ * @typedef    IOUSBInterfaceDescriptor
+ * @discussion Descriptor for a USB Interface.  See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.5: Interface
+ */
+struct IOUSBInterfaceDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bInterfaceNumber;
+    uint8_t bAlternateSetting;
+    uint8_t bNumEndpoints;
+    uint8_t bInterfaceClass;
+    uint8_t bInterfaceSubClass;
+    uint8_t bInterfaceProtocol;
+    uint8_t iInterface;
+} __attribute__((packed));
+
+typedef struct IOUSBInterfaceDescriptor IOUSBInterfaceDescriptor;
+
+
+/*!
+ * @typedef    IOUSBEndpointDescriptor
+ * @discussion Descriptor for a USB Endpoint.  See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.6: Endpoint
+ */
+struct IOUSBEndpointDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bEndpointAddress;
+    uint8_t  bmAttributes;
+    uint16_t wMaxPacketSize;
+    uint8_t  bInterval;
+} __attribute__((packed));
+
+typedef struct IOUSBEndpointDescriptor IOUSBEndpointDescriptor;
+
+enum
+{
+    kIOUSBEndpointDescriptorNumber                  = IOUSBBitRange(0, 3),
+    kIOUSBEndpointDescriptorEndpointAddressReserved = IOUSBBitRange(4, 6),
+    kIOUSBEndpointDescriptorDirection               = IOUSBBit(7),
+    kIOUSBEndpointDescriptorDirectionPhase          = IOUSBBitRangePhase(7, 7),
+    kIOUSBEndpointDescriptorDirectionOut            = 0,
+    kIOUSBEndpointDescriptorDirectionIn             = IOUSBBit(7),
+
+    kIOUSBEndpointDescriptorTransferType                    = IOUSBBitRange(0, 1),
+    kIOUSBEndpointDescriptorTransferTypePhase               = IOUSBBitRangePhase(0, 1),
+    kIOUSBEndpointDescriptorTransferTypeControl             = (0 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBEndpointDescriptorTransferTypeIsochronous         = (1 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBEndpointDescriptorTransferTypeBulk                = (2 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBEndpointDescriptorTransferTypeInterrupt           = (3 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBEndpointDescriptorSynchronizationType             = IOUSBBitRange(2, 3),
+    kIOUSBEndpointDescriptorSynchronizationTypePhase        = IOUSBBitRangePhase(2, 3),
+    kIOUSBEndpointDescriptorSynchronizationTypeNone         = (0 << IOUSBBitRangePhase(2, 3)),
+    kIOUSBEndpointDescriptorSynchronizationTypeAsynchronous = (1 << IOUSBBitRangePhase(2, 3)),
+    kIOUSBEndpointDescriptorSynchronizationTypeAdaptive     = (2 << IOUSBBitRangePhase(2, 3)),
+    kIOUSBEndpointDescriptorSynchronizationTypeSynchronous  = (3 << IOUSBBitRangePhase(2, 3)),
+    kIOUSBEndpointDescriptorUsageType                       = IOUSBBitRange(4, 5),
+    kIOUSBEndpointDescriptorUsageTypePhase                  = IOUSBBitRangePhase(4, 5),
+    kIOUSBEndpointDescriptorUsageTypeInterruptPeriodic      = (0 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeInterruptNotification  = (1 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeInterruptReserved1     = (2 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeInterruptReserved2     = (3 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeIsocData               = (0 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeIsocFeedback           = (1 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeIsocImplicit           = (2 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeIsocReserved           = (3 << IOUSBBitRangePhase(4, 5)),
+
+    kIOUSBEndpointDescriptorPacketSize          = IOUSBBitRange(0, 10),
+    kIOUSBEndpointDescriptorPacketSizePhase     = IOUSBBitRangePhase(0, 10),
+    kIOUSBEndpointDescriptorPacketSizeMult      = IOUSBBitRange(11, 12),
+    kIOUSBEndpointDescriptorPacketSizeMultPhase = IOUSBBitRangePhase(11, 12),
+    kIOUSBEndpointDescriptorReserved            = IOUSBBitRange(13, 15),
+    kIOUSBEndpointDescriptorReservedPhase       = IOUSBBitRangePhase(13, 15)
+};
+
+/*!
+ * @enum        tIOUSBEndpointDirection
+ * @brief       IO Direction of an endpoint
+ * @constant    kIOUSBEndpointDirectionOut endpoint direction is host-to-device
+ * @constant    kIOUSBEndpointDirectionIn  endpoint direction is device-to-host
+ * @constant    kIOUSBEndpointDirectionUnknown the direction is unknown
+ */
+enum tIOUSBEndpointDirection
+{
+    kIOUSBEndpointDirectionOut     = (kIOUSBEndpointDescriptorDirectionOut >> kIOUSBEndpointDescriptorDirectionPhase),
+    kIOUSBEndpointDirectionIn      = (kIOUSBEndpointDescriptorDirectionIn >> kIOUSBEndpointDescriptorDirectionPhase),
+    kIOUSBEndpointDirectionUnknown = 2
+};
+
+typedef enum tIOUSBEndpointDirection tIOUSBEndpointDirection;
+
+/*!
+ * @enum        tIOUSBEndpointType
+ * @brief       Describes the type of endpoint
+ * @constant    kIOUSBEndpointTypeControl endpoint is a control endpoint
+ * @constant    kIOUSBEndpointTypeIsochronous endpoint is an isochronous endpoint
+ * @constant    kIOUSBEndpointTypeBulk is a bulk endpoint
+ * @constant    kIOUSBEndpointTypeInterrupt is an interrupt endpoint
+ */
+enum tIOUSBEndpointType
+{
+    kIOUSBEndpointTypeControl     = (kIOUSBEndpointDescriptorTransferTypeControl >> kIOUSBEndpointDescriptorTransferTypePhase),
+    kIOUSBEndpointTypeIsochronous = (kIOUSBEndpointDescriptorTransferTypeIsochronous >> kIOUSBEndpointDescriptorTransferTypePhase),
+    kIOUSBEndpointTypeBulk        = (kIOUSBEndpointDescriptorTransferTypeBulk >> kIOUSBEndpointDescriptorTransferTypePhase),
+    kIOUSBEndpointTypeInterrupt   = (kIOUSBEndpointDescriptorTransferTypeInterrupt >> kIOUSBEndpointDescriptorTransferTypePhase)
+};
+
+typedef enum tIOUSBEndpointType tIOUSBEndpointType;
+
+
+/*!
+ * @enum  tIOUSBLanguageID
+ * @brief USB Language Identifiers 1.0
+ */
+enum tIOUSBLanguageID
+{
+    kIOUSBLanguageIDEnglishUS = 0x0409
+};
+
+typedef enum tIOUSBLanguageID tIOUSBLanguageID;
+
+/*!
+ * @typedef    IOUSBStringDescriptor
+ * @discussion Descriptor for a USB Strings.  See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.7: String
+ */
+struct IOUSBStringDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bString[1];
+} __attribute__((packed));
+
+typedef struct IOUSBStringDescriptor IOUSBStringDescriptor;
+
+enum tIOUSBDeviceCapabilityType
+{
+    // USB 3.0 Table 9-13
+    kIOUSBDeviceCapabilityTypeWireless       = 1,
+    kIOUSBDeviceCapabilityTypeUSB20Extension = 2,
+    kIOUSBDeviceCapabilityTypeSuperSpeed     = 3,
+    kIOUSBDeviceCapabilityTypeContainerID    = 4,
+
+    // USB 3.1 Table 9-14
+    kIOUSBDeviceCapabilityTypePlatform             = 5,
+    kIOUSBDeviceCapabilityTypePowerDelivery        = 6,
+    kIOUSBDeviceCapabilityTypeBatteryInfo          = 7,
+    kIOUSBDeviceCapabilityTypePdConsumerPort       = 8,
+    kIOUSBDeviceCapabilityTypePdProviderPort       = 9,
+    kIOUSBDeviceCapabilityTypeSuperSpeedPlus       = 10,
+    kIOUSBDeviceCapabilityTypePrecisionMeasurement = 11,
+    kIOUSBDeviceCapabilityTypeWirelessExt          = 12,
+    kIOUSBDeviceCapabilityTypeBillboard            = 13,
+    kIOUSBDeviceCapabilityTypeBillboardAltMode     = 15
+};
+
+typedef enum tIOUSBDeviceCapabilityType tIOUSBDeviceCapabilityType;
+
+/*!
+ * @typedef    IOUSBBOSDescriptor
+ * @discussion USB BOS descriptor. See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 3.0 9.6.2: Binary Device Object Store (BOS)
+ */
+struct IOUSBBOSDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t wTotalLength;
+    uint8_t  bNumDeviceCaps;
+} __attribute__((packed));
+
+typedef struct IOUSBBOSDescriptor IOUSBBOSDescriptor;
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityDescriptorHeader
+ * @discussion USB BOS descriptor.  See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 3.0 9.6.2: Binary Device Object Store (BOS)
+ */
+struct IOUSBDeviceCapabilityDescriptorHeader
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bDevCapabilityType;
+    uint8_t bNumDeviceCaps;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityDescriptorHeader IOUSBDeviceCapabilityDescriptorHeader;
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityUSB2Extension
+ * @discussion Device Capability USB 2.0 Extension.
+ *             USB 3.0 9.6.2.1: USB 2.0 Extension
+ */
+struct IOUSBDeviceCapabilityUSB2Extension
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bDevCapabilityType;
+    uint32_t bmAttributes;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityUSB2Extension IOUSBDeviceCapabilityUSB2Extension;
+
+
+enum
+{
+    kIOUSBUSB20ExtensionCapabilityLPM = IOUSBBit(1),
+
+    // From USB 2.0 ECN Errata for Link Power Management.
+    kIOUSBUSB20ExtensionCapabilityBESLSupport = IOUSBBit(2),
+    kIOUSBUSB20ExtensionCapabilityBESLValid   = IOUSBBit(3),
+    kIOUSBUSB20ExtensionCapabilityBESLDValid  = IOUSBBit(4),
+    kIOUSBUSB20ExtensionCapabilityBESL        = IOUSBBitRange(8, 11),
+    kIOUSBUSB20ExtensionCapabilityBESLPhase   = IOUSBBitRangePhase(8, 11),
+    kIOUSBUSB20ExtensionCapabilityBESLD       = IOUSBBitRange(12, 15),
+    kIOUSBUSB20ExtensionCapabilityBESLDPhase  = IOUSBBitRangePhase(12, 15)
+};
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilitySuperSpeedUSB
+ * @discussion Device Capability SuperSpeed USB. USB 3.0 9.6.2.2: SuperSpeed USB Device Capability
+ */
+struct IOUSBDeviceCapabilitySuperSpeedUSB
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bDevCapabilityType;
+    uint8_t  bmAttributes;
+    uint16_t wSpeedsSupported;
+    uint8_t  bFunctionalitySupport;
+    uint8_t  bU1DevExitLat;
+    uint16_t wU2DevExitLat;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilitySuperSpeedUSB IOUSBDeviceCapabilitySuperSpeedUSB;
+
+
+enum
+{
+    kIOUSBSuperSpeedDeviceCapabilityLTM = IOUSBBit(1),
+
+    kIOUSBSuperSpeedDeviceCapabilityLowSpeed  = IOUSBBit(0),
+    kIOUSBSuperSpeedDeviceCapabilityFullSpeed = IOUSBBit(1),
+    kIOUSBSuperSpeedDeviceCapabilityHighSpeed = IOUSBBit(2),
+    kIOUSBSuperSpeedDeviceCapability5Gb       = IOUSBBit(3),
+
+    kIOUSBSuperSpeedDeviceCapabilitySupportLowSpeed  = 0,
+    kIOUSBSuperSpeedDeviceCapabilitySupportFullSpeed = 1,
+    kIOUSBSuperSpeedDeviceCapabilitySupportHighSpeed = 2,
+    kIOUSBSuperSpeedDeviceCapabilitySupport5Gb       = 3,
+
+    kIOUSBSuperSpeedDeviceCapabilityU1DevExitLatMax = 0xa,
+    kIOUSBSuperSpeedDeviceCapabilityU2DevExitLatMax = 0x7ff
+};
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilitySuperSpeedPlusUSB
+ * @discussion Device Capability SuperSpeedPlus USB.
+ *             USB 3.1 9.6.2.5: SuperSpeedPlus USB Device Capability
+ */
+struct IOUSBDeviceCapabilitySuperSpeedPlusUSB
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bDevCapabilityType;
+    uint8_t  bReserved;
+    uint32_t bmAttributes;
+    uint16_t wFunctionalitySupport;
+    uint16_t wReserved;
+    uint32_t bmSublinkSpeedAttr[1];
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilitySuperSpeedPlusUSB IOUSBDeviceCapabilitySuperSpeedPlusUSB;
+
+enum
+{
+    //bmAttributes
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedAttrCount      = IOUSBBitRange(0, 4),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedAttrCountPhase = IOUSBBitRangePhase(0, 4),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedIdCount      = IOUSBBitRange(5, 8),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedIdCountPhase = IOUSBBitRangePhase(5, 8),
+
+    //wFunctionalitySupport
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkMinSpeedId      = IOUSBBitRange(0, 3),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkMinSpeedIdPhase = IOUSBBitRangePhase(0, 3),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilityReserved      = IOUSBBitRange(4, 7),
+    kIOUSBSuperSpeedPlusDeviceCapabilityReservedPhase = IOUSBBitRangePhase(4, 7),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilityMinRxLaneCount      = IOUSBBitRange(8, 11),
+    kIOUSBSuperSpeedPlusDeviceCapabilityMinRxLaneCountPhase = IOUSBBitRangePhase(8, 11),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilityMinTxLaneCount      = IOUSBBitRange(12, 15),
+    kIOUSBSuperSpeedPlusDeviceCapabilityMinTxLaneCountPhase = IOUSBBitRangePhase(12, 15),
+
+    //bmSublinkSpeedAttr
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedId      = IOUSBBitRange(0, 3),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedIdPhase = IOUSBBitRangePhase(0, 3),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSE      = IOUSBBitRange(4, 5),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase = IOUSBBitRangePhase(4, 5),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEBits  = (0 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEKbits = (1 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEMbits = (2 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEGbits = (3 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkType      = IOUSBBitRange(6, 7),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkTypePhase = IOUSBBitRangePhase(6, 7),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetry      = IOUSBBit(6),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetryPhase = IOUSBBitRangePhase(6, 6),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetric     = (0 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetryPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkAsymmetric    = (1 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetryPhase),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirection      = IOUSBBit(7),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionPhase = IOUSBBitRangePhase(7, 7),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionRx    = (0 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionTx    = (1 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionPhase),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkReserved      = IOUSBBitRange(8, 13),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkReservedPhase = IOUSBBitRangePhase(8, 13),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkProtocol      = IOUSBBitRange(14, 15),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkProtocolPhase = IOUSBBitRangePhase(14, 15),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedMantissa      = IOUSBBitRange(16, 31),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedMantissaPhase = IOUSBBitRangePhase(16, 31),
+};
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityContainerID
+ * @discussion Device Capability Container ID.
+ *             USB 3.0 9.6.2.3: Container ID
+ */
+struct IOUSBDeviceCapabilityContainerID
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bDevCapabilityType;
+    uint8_t bReservedID;
+    uint8_t containerID[16];
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityContainerID IOUSBDeviceCapabilityContainerID;
+
+
+/*!
+ * @typedef    IOUSBPlatformCapabilityDescriptor
+ * @discussion Device Capability Platform Descriptor.
+ *             USB 3.1 9.6.2.4: Platform Descriptor
+ */
+struct IOUSBPlatformCapabilityDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bDevCapabilityType;
+    uint8_t bReserved;
+    uuid_t  PlatformCapabilityUUID;
+} __attribute__((packed));
+
+typedef struct IOUSBPlatformCapabilityDescriptor IOUSBPlatformCapabilityDescriptor;
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityBillboardAltConfig
+ * @discussion Device Capability Billboard Alternate Setting Info.
+ *             USB Billboard 3.1.6.2: Billboard Capability Descriptor V1.2
+ */
+struct IOUSBDeviceCapabilityBillboardAltConfigCompatibility
+{
+    uint16_t wSVID;
+    uint32_t dwAlternateMode;
+    uint8_t  iAlternateModeString;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityBillboardAltConfigCompatibility IOUSBDeviceCapabilityBillboardAltConfigCompatibility;
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityBillboardAltConfig
+ * @discussion Device Capability Billboard Alternate Setting Info.
+ *             USB Billboard 3.1.6.2: Billboard Capability Descriptor V1.1 and 1.21+
+ */
+struct IOUSBDeviceCapabilityBillboardAltConfig
+{
+    uint16_t wSVID;
+    uint8_t  bAltenateMode;
+    uint8_t  iAlternateModeString;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityBillboardAltConfig IOUSBDeviceCapabilityBillboardAltConfig;
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityBillboard
+ * @discussion Device Capability Billboard.
+ *             USB Billboard 3.1.6.2: Billboard Capability Descriptor
+ */
+struct IOUSBDeviceCapabilityBillboard
+{
+    uint8_t                                 bLength;
+    uint8_t                                 bDescriptorType;
+    uint8_t                                 bDevCapabilityType;
+    uint8_t                                 iAdditionalInfoURL;
+    uint8_t                                 bNumberOfAlternateModes;
+    uint8_t                                 bPreferredAlternateMode;
+    uint16_t                                vCONNPower;
+    uint8_t                                 bmConfigured[32];
+    uint16_t                                bcdVersion;
+    uint8_t                                 bAdditionalFailureInfo;
+    uint8_t                                 bReserved;
+    IOUSBDeviceCapabilityBillboardAltConfig pAltConfigurations[];
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityBillboard IOUSBDeviceCapabilityBillboard;
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityBillboardAltMode
+ * @discussion Device Capability Billboard Alternate mode.
+ *             USB Billboard 3.1.6.3: Billboard Capability Descriptor V1.21
+ */
+struct IOUSBDeviceCapabilityBillboardAltMode
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bDevCapabilityType;
+    uint8_t  bIndex;
+    uint16_t dwAlternateModeVdo;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityBillboardAltMode IOUSBDeviceCapabilityBillboardAltMode;
+
+/*!
+ * @typedef    IOUSBInterfaceAssociationDescriptor
+ * @discussion USB Inerface Association Descriptor.  ECN to the USB 2.0 Spec.
+ *             See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 3.0 9.6.4: Interface Association
+ */
+struct IOUSBInterfaceAssociationDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bFirstInterface;
+    uint8_t bInterfaceCount;
+    uint8_t bFunctionClass;
+    uint8_t bFunctionSubClass;
+    uint8_t bFunctionProtocol;
+    uint8_t iFunction;
+} __attribute__((packed));
+
+typedef struct IOUSBInterfaceAssociationDescriptor IOUSBInterfaceAssociationDescriptor;
+
+
+/*!
+ * @typedef    IOUSBSuperSpeedEndpointCompanionDescriptor
+ * @discussion Descriptor for a SuperSpeed USB Endpoint Companion.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.1 9.6.7: SuperSpeed Endpoint Companion
+ */
+struct IOUSBSuperSpeedEndpointCompanionDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bMaxBurst;
+    uint8_t  bmAttributes;
+    uint16_t wBytesPerInterval;
+} __attribute__((packed));
+
+typedef struct IOUSBSuperSpeedEndpointCompanionDescriptor IOUSBSuperSpeedEndpointCompanionDescriptor;
+
+
+enum
+{
+    kIOUSBSuperSpeedEndpointCompanionDescriptorMaxBurst      = IOUSBBitRange(0, 4),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorMaxBurstPhase = IOUSBBitRangePhase(0, 4),
+
+    kIOUSBSuperSpeedEndpointCompanionDescriptorBulkMaxStreams      = IOUSBBitRange(0, 4),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorBulkMaxStreamsPhase = IOUSBBitRangePhase(0, 4),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorBulkReserved        = IOUSBBitRange(5, 7),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorBulkReservedPhase   = IOUSBBitRangePhase(5, 7),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorIsocMult            = IOUSBBitRange(0, 1),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorIsocMultPhase       = IOUSBBitRangePhase(0, 1),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorIsocReserved        = IOUSBBitRange(2, 6),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorIsocReservedPhase   = IOUSBBitRangePhase(2, 6),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorSSPIsocCompanion    = IOUSBBit(7)
+};
+
+/*!
+ * @typedef    IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor
+ * @discussion Descriptor for a SuperSpeedPlus Isochronout USB Endpoint Companion.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.1 9.6.8: SuperSpeedPlus Isochronous Endpoint Companion
+ */
+struct IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t wReserved;
+    uint32_t dwBytesPerInterval;
+} __attribute__((packed));
+
+typedef struct IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor;
+
+
+
+/*!
+ * @typedef    IOUSB20HubDescriptor
+ * @discussion Descriptor for a USB hub.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 2.0 11.23.2.1: Hub Descriptor
+ */
+struct IOUSB20HubDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bNumberPorts;
+    uint16_t wHubCharacteristics;
+    uint8_t  bPowerOnToPowerGood;
+    uint8_t  bHubControllerCurrent;
+    uint8_t  deviceRemovable[2];    // Technically variable size
+    uint8_t  reserved[2];           // Unused
+} __attribute__((packed));
+
+typedef struct IOUSB20HubDescriptor IOUSB20HubDescriptor;
+
+
+/*!
+ * @typedef    IOUSBSuperSpeedHubDescriptor
+ * @discussion Descriptor for a Super Speed USB hub.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.0 10.13.2.1: SuperSpeed Hub Descriptor
+ */
+struct IOUSBSuperSpeedHubDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bNumberPorts;
+    uint16_t wHubCharacteristics;
+    uint8_t  bPowerOnToPowerGood;
+    uint8_t  bHubControllerCurrent;
+    uint8_t  bHubDecodeLatency;
+    uint16_t wHubDelay;
+    uint16_t deviceRemovable;
+} __attribute__((packed));
+
+typedef struct IOUSBSuperSpeedHubDescriptor IOUSBSuperSpeedHubDescriptor;
+
+
+enum
+{
+    kIOUSBSuperSpeedHubCharacteristicsPowerSwitchingMask       = IOUSBBitRange(0, 1),
+    kIOUSBSuperSpeedHubCharacteristicsPowerSwitchingGanged     = (0 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBSuperSpeedHubCharacteristicsPowerSwitchingIndividual = (1 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBSuperSpeedHubCharacteristicsCompoundDevice           = IOUSBBit(2),
+    kIOUSBSuperSpeedHubCharacteristicsOverCurrentMask          = IOUSBBitRange(3, 4),
+    kIOUSBSuperSpeedHubCharacteristicsOverCurrentGlobal        = (0 << IOUSBBitRangePhase(3, 4)),
+    kIOUSBSuperSpeedHubCharacteristicsOverCurrentIndividual    = (1 << IOUSBBitRangePhase(3, 4)),
+    kIOUSBSuperSpeedHubCharacteristicsReserved                 = IOUSBBitRange(5, 15),
+
+    kIOUSBSuperSpeedHubDecodeLatencyMax = 10,
+    kIOUSBSuperSpeedHubDelayMax         = 400
+};
+
+/*!
+ * @typedef     UASPipeDescriptor
+ * @discussion  Structure used to specify the Mass Storage Specific UAS pipe usage descriptor
+ */
+struct UASPipeDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bPipeID;
+    uint8_t bReserved;
+} __attribute__((packed));
+
+typedef struct  UASPipeDescriptor UASPipeDescriptor;
+
+/*!
+ * @typedef    IOUSBHIDDescriptor
+ * @discussion USB HID Descriptor.  See the USB HID Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ */
+struct IOUSBHIDDescriptor
+{
+    uint8_t  descLen;
+    uint8_t  descType;
+    uint16_t descVersNum;
+    uint8_t  hidCountryCode;
+    uint8_t  hidNumDescriptors;
+    uint8_t  hidDescriptorType;
+    uint8_t  hidDescriptorLengthLo;
+    uint8_t  hidDescriptorLengthHi;
+} __attribute__((packed));
+
+typedef struct IOUSBHIDDescriptor IOUSBHIDDescriptor;
+
+/*!
+ * @typedef    IOUSBHIDReportDesc
+ * @discussion USB HID Report Descriptor header.  See the USB HID Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ */
+struct IOUSBHIDReportDesc
+{
+    uint8_t hidDescriptorType;
+    uint8_t hidDescriptorLengthLo;
+    uint8_t hidDescriptorLengthHi;
+} __attribute__((packed));
+
+typedef struct IOUSBHIDReportDesc IOUSBHIDReportDesc;
+
+/*!
+ * @typedef    IOUSBDFUDescriptor
+ * @discussion USB Device Firmware Update Descriptor. See the USB Device Firmware Update
+ *             Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ */
+struct IOUSBDFUDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bmAttributes;
+    uint16_t wDetachTimeout;
+    uint16_t wTransferSize;
+} __attribute__((packed));
+
+typedef struct  IOUSBDFUDescriptor IOUSBDFUDescriptor;
+#pragma mark Device requests
+/*!
+ * @typedef    IOUSBDeviceRequest
+ * @discussion Standard device request.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.3: USB Device Requests
+ */
+struct IOUSBDeviceRequest
+{
+    uint8_t  bmRequestType;
+    uint8_t  bRequest;
+    uint16_t wValue;
+    uint16_t wIndex;
+    uint16_t wLength;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceRequest IOUSBDeviceRequest;
+
+/*!
+ * @typedef    IOUSBDeviceRequestSetSELData
+ * @discussion See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.0 9.4.12: Set SEL Standard Device Request
+ */
+struct IOUSBDeviceRequestSetSELData
+{
+    uint8_t  u1Sel;                 // Time in μs for U1 System Exit Latency
+    uint8_t  u1Pel;                 // Time in μs for U1 Device to Host Exit Latency
+    uint16_t u2Sel;                 // Time in μs for U2 System Exit Latency
+    uint16_t u2Pel;                 // Time in μs for U2 Device to Host Exit Latency
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceRequestSetSELData IOUSBDeviceRequestSetSELData;
+
+/*!
+ * @enum        tIOUSBDeviceRequestDirectionValue
+ * @brief       Values of 'direction' field of a device request
+ * @constant    kIOUSBDeviceRequestDirectionValueOut the device request data phase direction is host-to-device
+ * @constant    kIOUSBDeviceRequestDirectionValueIn the device request data phase direction is device-to-host
+ */
+enum tIOUSBDeviceRequestDirectionValue
+{
+    kIOUSBDeviceRequestDirectionValueOut = 0,
+    kIOUSBDeviceRequestDirectionValueIn  = 1
+};
+
+typedef enum tIOUSBDeviceRequestDirectionValue tIOUSBDeviceRequestDirectionValue;
+
+/*!
+ * @enum        tIOUSBDeviceRequestType
+ * @brief       Values of 'type' field of a device request
+ * @constant    kIOUSBDeviceRequestTypeValueStandard the device request is a standard device request
+ * @constant    kIOUSBDeviceRequestTypeValueClass the device request is a class specified device request
+ * @constant    kIOUSBDeviceRequestTypeValueVendor the device request is a vendor specified device request
+ */
+enum tIOUSBDeviceRequestTypeValue
+{
+    kIOUSBDeviceRequestTypeValueStandard = 0,
+    kIOUSBDeviceRequestTypeValueClass    = 1,
+    kIOUSBDeviceRequestTypeValueVendor   = 2
+};
+
+typedef enum tIOUSBDeviceRequestTypeValue tIOUSBDeviceRequestTypeValue;
+
+/*!
+ * @enum        tIOUSBDeviceRequestRecipientValue
+ * @brief       Values of 'recipient' field of a device request
+ * @constant    kIOUSBDeviceRequestRecipientValueDevice the device request's recipient is a device
+ * @constant    kIOUSBDeviceRequestRecipientValueInterface the device request's recipient is an interface
+ * @constant    kIOUSBDeviceRequestRecipientValueEndpoint the device request's recipient is an endpoint
+ * @constant    kIOUSBDeviceRequestRecipientValueOther the device request's recipient is an other type
+ */
+enum tIOUSBDeviceRequestRecipientValue
+{
+    kIOUSBDeviceRequestRecipientValueDevice    = 0,
+    kIOUSBDeviceRequestRecipientValueInterface = 1,
+    kIOUSBDeviceRequestRecipientValueEndpoint  = 2,
+    kIOUSBDeviceRequestRecipientValueOther     = 3
+};
+
+typedef enum tIOUSBDeviceRequestRecipientValue tIOUSBDeviceRequestRecipientValue;
+
+enum tIOUSBDeviceRequest
+{
+    kIOUSBDeviceRequestSize               = 8,
+    kIOUSBDeviceRequestDirectionMask      = IOUSBBit(7),
+    kIOUSBDeviceRequestDirectionPhase     = IOUSBBitRangePhase(7, 7),
+    kIOUSBDeviceRequestDirectionOut       = (kIOUSBDeviceRequestDirectionValueOut << kIOUSBDeviceRequestDirectionPhase),
+    kIOUSBDeviceRequestDirectionIn        = (kIOUSBDeviceRequestDirectionValueIn << kIOUSBDeviceRequestDirectionPhase),
+    kIOUSBDeviceRequestTypeMask           = IOUSBBitRange(5, 6),
+    kIOUSBDeviceRequestTypePhase          = IOUSBBitRangePhase(5, 6),
+    kIOUSBDeviceRequestTypeStandard       = (kIOUSBDeviceRequestTypeValueStandard << kIOUSBDeviceRequestTypePhase),
+    kIOUSBDeviceRequestTypeClass          = (kIOUSBDeviceRequestTypeValueClass << kIOUSBDeviceRequestTypePhase),
+    kIOUSBDeviceRequestTypeVendor         = (kIOUSBDeviceRequestTypeValueVendor << kIOUSBDeviceRequestTypePhase),
+    kIOUSBDeviceRequestRecipientMask      = IOUSBBitRange(0, 4),
+    kIOUSBDeviceRequestRecipientPhase     = IOUSBBitRangePhase(0, 4),
+    kIOUSBDeviceRequestRecipientDevice    = (kIOUSBDeviceRequestRecipientValueDevice << kIOUSBDeviceRequestRecipientPhase),
+    kIOUSBDeviceRequestRecipientInterface = (kIOUSBDeviceRequestRecipientValueInterface << kIOUSBDeviceRequestRecipientPhase),
+    kIOUSBDeviceRequestRecipientEndpoint  = (kIOUSBDeviceRequestRecipientValueEndpoint << kIOUSBDeviceRequestRecipientPhase),
+    kIOUSBDeviceRequestRecipientOther     = (kIOUSBDeviceRequestRecipientValueOther << kIOUSBDeviceRequestRecipientPhase),
+};
+
+// USB 2.0 9.4: Standard Device Requests
+// USB 3.0 9.4: Standard Device Requests
+enum
+{
+    kIOUSBDeviceRequestGetStatus           = 0,
+    kIOUSBDeviceRequestClearFeature        = 1,
+    kIOUSBDeviceRequestGetState            = 2,
+    kIOUSBDeviceRequestSetFeature          = 3,
+    kIOUSBDeviceRequestSetAddress          = 5,
+    kIOUSBDeviceRequestGetDescriptor       = 6,
+    kIOUSBDeviceRequestSetDescriptor       = 7,
+    kIOUSBDeviceRequestGetConfiguration    = 8,
+    kIOUSBDeviceRequestSetConfiguration    = 9,
+    kIOUSBDeviceRequestGetInterface        = 10,
+    kIOUSBDeviceRequestSetInterface        = 11,
+    kIOUSBDeviceRequestSynchFrame          = 12,
+    kIOUSBDeviceRequestSetSel              = 48,
+    kIOUSBDeviceRequestSetIsochronousDelay = 49
+};
+
+// USB 2.0 9.4.5: Get Status
+// USB 3.0 9.4.5: Get Status
+enum
+{
+    kIOUSBDeviceStatusSelfPowered      = IOUSBBit(0),
+    kIOUSBDeviceStatusRemoteWakeEnable = IOUSBBit(1),
+    kIOUSBDeviceStatusU1Enable         = IOUSBBit(2),
+    kIOUSBDeviceStatusU2Enable         = IOUSBBit(3),
+    kIOUSBDeviceStatusLTMEnable        = IOUSBBit(4),
+
+    kIOUSBInterfaceStatusRemoteWakeCapable = IOUSBBit(0),
+    kIOUSBInterfaceStatusRemoteWakeEnable  = IOUSBBit(1),
+
+    IOUSBEndpointStatusHalt = IOUSBBit(0)
+};
+
+// USB 2.0 Table 9-6: Standard Feature Selectors
+// USB 3.0 Table 9-7: Standard Feature Selectors
+enum
+{
+    kIOUSBDeviceFeatureSelectorRemoteWakeup = 1,
+    kIOUSBDeviceFeatureSelectorTestMode     = 2,
+    kIOUSBDeviceFeatureSelectorU1Enable     = 48,
+    kIOUSBDeviceFeatureSelectorU2Enable     = 49,
+    kIOUSBDeviceFeatureSelectorLTMEnable    = 50,
+
+    kIOUSBInterfaceFeatureSelectorSuspend = 0,
+
+    IOUSBEndpointFeatureSelectorStall = 0,
+};
+
+// USB 3.0 Table 9-8: Suspend Options
+enum
+{
+    kIOUSBInterfaceSuspendLowPower         = IOUSBBit(0),
+    kIOUSBInterfaceSuspendRemoteWakeEnable = IOUSBBit(1)
+};
+
+// USB 3.0 Table 10-16: Hub Parameters
+enum
+{
+    kIOUSBHubPort2PortExitLatencyNs = 1000,
+    kIOUSBHubDelayNs                = 400
+};
+
+// USB 3.0 Table 8-33: Timing Parameters
+enum
+{
+    kIOUSBPingResponseTimeNs = 400
+};
+
+#pragma mark Power Constants
+enum tIOUSBBusVoltage
+{
+    kIOUSBBusVoltageDefault = 5
+};
+
+enum tIOUSB20BusCurrent
+{
+    kIOUSB20BusCurrentMinimum       = 100,
+    kIOUSB20BusCurrentDefault       = 500,
+    kIOUSB20BusCurrentMaxPowerUnits = 2
+};
+
+enum tIOUSB30BusCurrent
+{
+    kIOUSB30BusCurrentMinimum       = 150,
+    kIOUSB30BusCurrentDefault       = 900,
+    kIOUSB30BusCurrentMaxPowerUnits = 8
+};
+
+#pragma mark USB 3.0 constants
+// USB 3.0 Table 6-21
+enum tIOUSB30ResetTimeout
+{
+    kIOUSB30ResetMinimumTimeout           = 80,
+    kIOUSB30ResetTypicalTimeout           = 100,
+    kIOUSB30ResetMaximumTimeout           = 120,
+    kIOUSB30ResetMaximumWithMarginTimeout = 150
+};
+
+// USB 3.0 Table 7-12
+enum tIOUSB30LinkStateTimeout
+{
+    kIOUSB30LinkStateSSInactiveQuietTimeout       = 12,
+    kIOUSB30LinkStateRxDetectQuietTimeout         = 12,
+    kIOUSB30LinkStatePollingLFPSTimeout           = 360,
+    kIOUSB30LinkStatePollingActiveTimeout         = 12,
+    kIOUSB30LinkStatePollingConfigurationTimeout  = 12,
+    kIOUSB30LinkStatePollingIdleTimeout           = 2,
+    kIOUSB30LinkStateU0RecoveryTimeout            = 1,
+    kIOUSB30LinkStateU0LTimeout                   = 0,         // 10 microseconds
+    kIOUSB30LinkStateU1NoLFPSResponseTimeout      = 2,
+    kIOUSB30LinkStateU1PingTimeout                = 300,
+    kIOUSB30LinkStateU2NoLFPSResponseTimeout      = 2,
+    kIOUSB30LinKStateU2RxDetectDelay              = 100,
+    kIOUSB30LinkStateU3NoLFPSResponseTimeout      = 10,
+    kIOUSB30LinkStateU3WakeupRetryDelay           = 100,
+    kIOUSB30LinkStateU3RxDetectDelay              = 100,
+    kIOUSB30LinkStateRecoveryActiveTimeout        = 12,
+    kIOUSB30LinkStateRecoveryConfigurationTimeout = 6,
+    kIOUSB30LinkStateRecoveryIdleTimeout          = 2,
+    kIOUSB30LinkStateLoopbackExitTimeout          = 2,
+    kIOUSB30LinkStateHotResetActiveTimeout        = 12,
+    kIOUSB30LinkStateHotResetExistTimeout         = 2,
+
+    // USB 3.0 7.5.4
+    kIOUSB30LinkStatePollingDeadline = (kIOUSB30LinkStatePollingLFPSTimeout + 1 + kIOUSB30LinkStatePollingActiveTimeout + kIOUSB30LinkStatePollingConfigurationTimeout + kIOUSB30LinkStatePollingIdleTimeout),
+
+    // USB 3.0 7.5.9 and 7.5.10
+    kIOUSB30LinkStateSSResumeDeadline = (kIOUSB30LinkStateU3NoLFPSResponseTimeout + kIOUSB30LinkStateRecoveryActiveTimeout + kIOUSB30LinkStateRecoveryConfigurationTimeout + kIOUSB30LinkStateRecoveryIdleTimeout),
+};
+
+// USB 3.1 Table 8-18
+enum tIOUSB30DeviceNotificationType
+{
+    kIOUSB30DeviceNotificationTypeFunctionWake          = 1,
+    kIOUSB30DeviceNotificationTypeLatencyTolerance      = 2,
+    kIOUSB30DeviceNotificationTypeBusIntervalAdjustment = 3,
+    kIOUSB30DeviceNotificationTypeHostRoleRequest       = 4,
+    kIOUSB30DeviceNotificationTypeSublinkSpeed          = 5
+};
+
+// USB 3.1 Table 8-36
+enum tIOUSB30TimingParameters
+{
+    kIOUSB30TimingParameterBELTDefaultNs = 1 * 1000 * 1000,
+    kIOUSB30TimingParameterBELTMinNs     =      125 * 1000
+};
+
+// USB 3.1 Table 10-12 Port Status Type Codes
+enum tIOUSB30HubPortStatusCode
+{
+    kIOUSB30HubPortStatusCodeStandard = 0,
+    kIOUSB30HubPortStatusCodePD       = 1,
+    kIOUSB30HubPortStatusCodeExt      = 2,
+    kIOUSB30HubPortStatusCodeCount    = 3
+};
+
+/*!
+ * @typedef    IOUSB30HubPortStatusExt
+ * @discussion See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.1 10.16.2.6 Get Port Status
+ */
+struct IOUSB30HubPortStatusExt
+{
+    uint16_t wPortStatus;
+    uint16_t wPortChange;
+    uint32_t dwExtPortStatus;
+} __attribute__((packed));
+
+// USB 3.1 Table 10-11.  Note, offsets are specific to dwExtPortStatus
+enum tIOUSB30HubExtStatus
+{
+    kIOUSB30HubExtStatusRxSublinkSpeedID      = IOUSBBitRange(0, 3),
+    kIOUSB30HubExtStatusRxSublinkSpeedIDPhase = IOUSBBitRangePhase(0, 3),
+
+    kIOUSB30HubExtStatusTxSublinkSpeedID      = IOUSBBitRange(4, 7),
+    kIOUSB30HubExtStatusTxSublinkSpeedIDPhase = IOUSBBitRangePhase(4, 7),
+
+    kIOUSB30HubExtStatusRxLaneCount      = IOUSBBitRange(8, 11),
+    kIOUSB30HubExtStatusRxLaneCountPhase = IOUSBBitRangePhase(8, 11),
+
+    kIOUSB30HubExtStatusTxLaneCount      = IOUSBBitRange(12, 15),
+    kIOUSB30HubExtStatusTxLaneCountPhase = IOUSBBitRangePhase(12, 15)
+};
+
+#endif /* AppleUSBCommon_AppleUSBDefinitions_h */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h
--- /tmp/59329-18111/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h	2019-05-24 18:15:01.000000000 -0700
@@ -0,0 +1,222 @@
+/*
+ * Copyright (c) 1998-2016 Apple Inc. All rights reserved.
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
+/*!
+   @header     IOUSBHostFamilyDefinitions.h
+   @brief      Definitions used for the IOUSBHostFamily
+   !*/
+
+#ifndef IOUSBHostFamily_IOUSBHostFamilyDefinitions_h
+#define IOUSBHostFamily_IOUSBHostFamilyDefinitions_h
+
+#define IOUSBHostFamilyBit(bit)                     ((uint32_t)(1) << bit)
+#define IOUSBHostFamilyBitRange(start, end)         (~(((uint32_t)(1) << start) - 1) & (((uint32_t)(1) << end) | (((uint32_t)(1) << end) - 1)))
+#define IOUSBHostFamilyBitRange64(start, end)       (~(((uint64_t)(1) << start) - 1) & (((uint64_t)(1) << end) | (((uint64_t)(1) << end) - 1)))
+#define IOUSBHostFamilyBitRangePhase(start, end)    (start)
+
+#define iokit_usb_codemask                          IOUSBHostFamilyBitRange(0, 11)
+#define iokit_usbhost_group                         (1 << IOUSBHostFamilyBitRangePhase(12, 13))
+#define iokit_usblegacy_group                       (0 << IOUSBHostFamilyBitRangePhase(12, 13))
+#define iokit_usbhost_err(message)                  ((IOReturn)(iokit_family_err(sub_iokit_usb, iokit_usbhost_group | (message & iokit_usb_codemask))))
+#define iokit_usbhost_msg(message)                  ((uint32_t)(iokit_family_msg(sub_iokit_usb, iokit_usbhost_group | (message & iokit_usb_codemask))))
+#define iokit_usblegacy_err_msg(message)            ((uint32_t)(sys_iokit | sub_iokit_usb | message))
+
+/*!
+   @definedblock  IOUSBHostFamily message codes
+   @discussion    Messages passed between USB services using the <code>IOService::message</code> API.
+ */
+#define kUSBHostMessageConfigurationSet             iokit_usbhost_msg(0x00) // 0xe0005000  IOUSBHostDevice -> clients upon a setConfiguration call.
+#define kUSBHostMessageRenegotiateCurrent           iokit_usbhost_msg(0x01) // 0xe0005001  Request clients to renegotiate bus current allocations
+
+#define kUSBHostReturnPipeStalled                   iokit_usbhost_err(0x0)  // 0xe0005000  Pipe has issued a STALL handshake.  Use clearStall to clear this condition.
+#define kUSBHostReturnNoPower                       iokit_usbhost_err(0x1)  // 0xe0005001  A setConfiguration call was not able to succeed because all configurations require more power than is available.
+
+/*!
+ * @enum       tIOUSBHostConnectionSpeed
+ * @brief      Connection speeds reported in kUSBHostMatchingPropertySpeed
+ * @discussion This enumeration matches the default speed ID mappings defined in XHCI 1.0 Table 147.
+ * @constant   kIOUSBHostConnectionSpeedNone No device is connected
+ * @constant   kIOUSBHostConnectionSpeedFull A full-speed (12 Mb/s) device is connected
+ * @constant   kIOUSBHostConnectionSpeedLow A low-speed (1.5 Mb/s) device is connected
+ * @constant   kIOUSBHostConnectionSpeedHigh A high-speed (480 Mb/s) device is connected)
+ * @constant   kIOUSBHostConnectionSpeedSuper A superspeed (5 Gb/s) device is connected)
+ * @constant   kIOUSBHostConnectionSpeedSuperPlus A superspeed (10 Gb/s) device is connected)
+ */
+enum tIOUSBHostConnectionSpeed
+{
+    kIOUSBHostConnectionSpeedNone      = 0,
+    kIOUSBHostConnectionSpeedFull      = 1,
+    kIOUSBHostConnectionSpeedLow       = 2,
+    kIOUSBHostConnectionSpeedHigh      = 3,
+    kIOUSBHostConnectionSpeedSuper     = 4,
+    kIOUSBHostConnectionSpeedSuperPlus = 5,
+    kIOUSBHostConnectionSpeedCount     = 6
+};
+
+#pragma mark Registry property names
+
+#define kUSBHostMatchingPropertySpeed                           "USBSpeed"
+#define kUSBHostMatchingPropertyPortType                        "USBPortType"
+
+#define kUSBHostMatchingPropertyVendorID                        "idVendor"
+#define kUSBHostMatchingPropertyProductID                       "idProduct"
+#define kUSBHostMatchingPropertyProductIDMask                   "idProductMask"
+#define kUSBHostMatchingPropertyProductIDArray                  "idProductArray"
+#define kUSBHostMatchingPropertyDeviceClass                     "bDeviceClass"
+#define kUSBHostMatchingPropertyDeviceSubClass                  "bDeviceSubClass"
+#define kUSBHostMatchingPropertyDeviceProtocol                  "bDeviceProtocol"
+#define kUSBHostMatchingPropertyDeviceReleaseNumber             "bcdDevice"
+#define kUSBHostMatchingPropertyConfigurationValue              "bConfigurationValue"
+#define kUSBHostMatchingPropertyInterfaceClass                  "bInterfaceClass"
+#define kUSBHostMatchingPropertyInterfaceSubClass               "bInterfaceSubClass"
+#define kUSBHostMatchingPropertyInterfaceProtocol               "bInterfaceProtocol"
+#define kUSBHostMatchingPropertyInterfaceNumber                 "bInterfaceNumber"
+
+#define kUSBHostPropertyLocationID                              "locationID"
+#define kUSBHostPropertyDebugOptions                            "kUSBDebugOptions"
+#define kUSBHostPropertyWakePowerSupply                         "kUSBWakePowerSupply"
+#define kUSBHostPropertySleepPowerSupply                        "kUSBSleepPowerSupply"
+#define kUSBHostPropertyWakePortCurrentLimit                    "kUSBWakePortCurrentLimit"
+#define kUSBHostPropertySleepPortCurrentLimit                   "kUSBSleepPortCurrentLimit"
+#define kUSBHostPropertyFailedRemoteWake                        "kUSBFailedRemoteWake"
+#define kUSBHostPropertyBusCurrentPoolID                        "UsbBusCurrentPoolID"
+#define kUSBHostPropertySmcBusCurrentPoolID                     "UsbSmcBusCurrentPoolID"
+#define kUSBHostPropertyUserClientEntitlementRequired           "UsbUserClientEntitlementRequired"
+#define kUSBHostPropertyUserClientEnableReset                   "kUSBLegacyForceReEnumerate"    // TODO: Rename this
+#define kUSBHostPropertyUserClientOwningTaskName                "UsbUserClientOwningTaskName"
+#define kUSBHostPropertyForcePower                              "UsbForcePower"
+
+#define kUSBHostDevicePropertyVendorString                      "kUSBVendorString"
+#define kUSBHostDevicePropertySerialNumberString                "kUSBSerialNumberString"
+#define kUSBHostDevicePropertyContainerID                       "kUSBContainerID"
+#define kUSBHostDevicePropertyFailedRequestedPower              "kUSBFailedRequestedPower"
+#define kUSBHostDevicePropertyResumeRecoveryTime                "kUSBResumeRecoveryTime"
+#define kUSBHostDevicePropertyPreferredConfiguration            "kUSBPreferredConfiguration"
+#define kUSBHostDevicePropertyPreferredRecoveryConfiguration    "kUSBPreferredRecoveryConfiguration"
+#define kUSBHostDevicePropertyCurrentConfiguration              "kUSBCurrentConfiguration"
+#define kUSBHostDevicePropertyRemoteWakeOverride                "kUSBRemoteWakeOverride"
+#define kUSBHostDevicePropertyConfigurationDescriptorOverride   "kUSBConfigurationDescriptorOverride"
+#define kUSBHostDevicePropertyDeviceDescriptorOverride          "kUSBDeviceDescriptorOverride"
+#define kUSBHostDevicePropertyConfigurationCurrentOverride      "kUSBConfigurationCurrentOverride"
+#define kUSBHostDevicePropertyResetDurationOverride             "kUSBResetDurationOverride"
+#define kUSBHostDevicePropertyDesiredChargingCurrent            "kUSBDesiredChargingCurrent"
+#define kUSBHostDevicePropertyDescriptorOverride                "kUSBDescriptorOverride"
+#define kUSBHostDescriptorOverrideVendorStringIndex             "UsbDescriptorOverrideVendorStringIndex"
+#define kUSBHostDescriptorOverrideProductStringIndex            "UsbDescriptorOverrideProductStringIndex"
+#define kUSBHostDescriptorOverrideSerialNumberStringIndex       "UsbDescriptorOverrideSerialNumberStringIndex"
+#define kUSBHostDevicePropertyDeviceECID                        "kUSBDeviceECID"
+#define kUSBHostDevicePropertyEnableLPM                         "kUSBHostDeviceEnableLPM"
+#define kUSBHostDevicePropertyDisablePortLPM                    "kUSBHostDeviceDisablePortLPM"         // Disable port initiated LPM for this device
+
+#define kUSBHostBillboardDevicePropertyNumberOfAlternateModes   "bNumberOfAlternateModes"
+#define kUSBHostBillboardDevicePropertyPreferredAlternateMode   "bPreferredAlternateMode"
+#define kUSBHostBillboardDevicePropertyVCONNPower               "VCONNPower"
+#define kUSBHostBillboardDevicePropertyConfigured               "bmConfigured"
+#define kUSBHostBillboardDevicePropertyAdditionalFailureInfo    "bAdditonalFailureInfo"
+#define kUSBHostBillboardDevicePropertyBcdVersion               "BcdVersion"
+#define kUSBHostBillboardDevicePropertySVID                     "wSVID"
+#define kUSBHostBillboardDevicePropertyAlternateMode            "bAlternateMode"
+#define kUSBHostBillboardDevicePropertyAlternateModeStringIndex "iAlternateModeString"
+#define kUSBHostBillboardDevicePropertyAlternateModeString      "AlternateModeString"
+#define kUSBHostBillboardDevicePropertyAddtionalInfoURLIndex    "iAddtionalInfoURL"
+#define kUSBHostBillboardDevicePropertyAddtionalInfoURL         "AddtionalInfoURL"
+#define kUSBHostBillboardDevicePropertydwAlternateModeVdo       "dwAlternateModeVdo"
+
+#define kUSBHostInterfacePropertyAlternateSetting               "bAlternateSetting"
+
+#define kUSBHostPortPropertyOvercurrent                         "UsbHostPortOvercurrent"
+#define kUSBHostPortPropertyPortNumber                          "port"
+#define kUSBHostPortPropertyRemovable                           "removable"
+#define kUSBHostPortPropertyTestMode                            "kUSBTestMode"
+#define kUSBHostPortPropertySimulateInterrupt                   "kUSBSimulateInterrupt"
+#define kUSBHostPortPropertyBusCurrentAllocation                "kUSBBusCurrentAllocation"
+#define kUSBHostPortPropertyBusCurrentSleepAllocation           "kUSBBusCurrentSleepAllocation"
+#define kUSBHostPortPropertyConnectable                         "UsbConnectable"
+#define kUSBHostPortPropertyConnectorType                       "UsbConnector"
+#define kUSBHostPortPropertyMux                                 "UsbMux"
+#define kUSBHostPortPropertyCompanionIndex                      "kUSBCompanionIndex"
+#define kUSBHostPortPropertyDisconnectInterval                  "kUSBDisconnectInterval"
+#define kUSBHostPortPropertyUsbCPortNumber                      "UsbCPortNumber"
+#define kUSBHostPortPropertyCompanionPortNumber                 "UsbCompanionPortNumber"                // OSData  key to set/get the port number of the companion port
+#define kUSBHostPortPropertyPowerSource                         "UsbPowerSource"
+
+#define kUSBHostHubPropertyPowerSupply                          "kUSBHubPowerSupply"                    // OSNumber mA available for downstream ports, 0 for bus-powered
+#define kUSBHostHubPropertyIdlePolicy                           "kUSBHubIdlePolicy"                     // OSNumber ms to be used as device idle policy
+#define kUSBHostHubPropertyStartupDelay                         "kUSBHubStartupDelay"                   // OSNumber ms delay before creating downstream ports
+#define kUSBHostHubPropertyPortSequenceDelay                    "kUSBHubPortSequenceDelay"              // OSNumber ms delay between port creation
+#define kUSBHostHubPropertyHubPowerSupplyType                   "kUSBHubPowerSupplyType"                // OSNumber for tPowerSupply hub is, 2 for bus-powered, 1 for self
+
+#define kUSBHostControllerPropertyIsochronousRequiresContiguous "kUSBIsochronousRequiresContiguous"
+#define kUSBHostControllerPropertySleepSupported                "kUSBSleepSupported"
+#define kUSBHostControllerPropertyRTD3Supported                 "UsbRTD3Supported"
+#define kUSBHostControllerPropertyMuxEnabled                    "kUSBMuxEnabled"
+#define kUSBHostControllerPropertyCompanion                     "kUSBCompanion"                         // OSBoolean false to disable all companion controllers
+#define kUSBHostControllerPropertyLowSpeedCompanion             "kUSBLowSpeedCompanion"                 // OSBoolean false to disable low-speed companion controller
+#define kUSBHostControllerPropertyFullSpeedCompanion            "kUSBFullSpeedCompanion"                // OSBoolean false to disable full-speed companion controller
+#define kUSBHostControllerPropertyHighSpeedCompanion            "kUSBHighSpeedCompanion"                // OSBoolean false to disable high-speed companion controller
+#define kUSBHostControllerPropertySuperSpeedCompanion           "kUSBSuperSpeedCompanion"               // OSBoolean false to disable superspeed companion controller
+#define kUSBHostControllerPropertyRevision                      "Revision"                              // OSData    Major/minor revision number of controller
+#define kUSBHostControllerPropertyCompanionControllerName       "UsbCompanionControllerName"            // OSString  key to set/get the name of the service, i.e. companion controller dictionary.
+#define kUSBHostControllerPropertyDisableUSB3LPM                "kUSBHostControllerDisableUSB3LPM"      // OSBoolean true to disable USB3 LPM on a given controller
+#define kUSBHostControllerPropertyDisableUSB2LPM                "kUSBHostControllerDisableUSB2LPM"      // OSBoolean true to disable USB2 LPM on a given controller
+#define kUSBHostControllerPropertyDisableWakeSources            "UsbHostControllerDisableWakeSources"   // OSBoolean true to disable connect/disconnect/overcurrent wake sources
+#define kUSBHostControllerPropertyPersistFullSpeedIsochronous   "UsbHostControllerPersistFullSpeedIsochronous"  // OSBoolean true to reduce commands related to full-speed isochronous endpoints
+
+#define kUSBHostPortPropertyExternalDeviceResetController       "kUSBHostPortExternalDeviceResetController"
+#define kUSBHostPortPropertyExternalDevicePowerController       "kUSBHostPortExternalDevicePowerController"
+
+#define kUSBHostPortPropertyCardReader                          "kUSBHostPortPropertyCardReader"
+#define kUSBHostPortPropertyCardReaderValidateDescriptors       "kUSBHostPortPropertyCardReaderValidateDescriptors"
+
+#define kUSBHostPortPropertyOffset                              "kUSBHostPortPropertyOffset"
+
+#define kIOUSBHostDeviceClassName                               "IOUSBHostDevice"
+#define kIOUSBHostInterfaceClassName                            "IOUSBHostInterface"
+
+// for IOUSBLib compatibility
+#define kUSBHostDevicePropertyAddress                           "kUSBAddress"
+#define kUSBHostDevicePropertyManufacturerStringIndex           "iManufacturer"
+#define kUSBHostDevicePropertySerialNumberStringIndex           "iSerialNumber"
+#define kUSBHostDevicePropertyProductStringIndex                "iProduct"
+#define kUSBHostDevicePropertyProductString                     "kUSBProductString"
+#define kUSBHostDevicePropertyNumConfigs                        "bNumConfigurations"
+#define kUSBHostDevicePropertyMaxPacketSize                     "bMaxPacketSize0"
+#define kUSBHostDevicePropertyStandardVersion                   "bcdUSB"
+
+#define kUSBHostInterfacePropertyStringIndex                    "iInterface"
+#define kUSBHostInterfacePropertyString                         "kUSBString"
+#define kUSBHostInterfacePropertyNumEndpoints                   "bNumEndpoints"
+
+// Legacy power properties
+#define kAppleMaxPortCurrent                                    "AAPL,current-available"
+#define kAppleCurrentExtra                                      "AAPL,current-extra"
+#define kAppleMaxPortCurrentInSleep                             "AAPL,max-port-current-in-sleep"
+#define kAppleCurrentExtraInSleep                               "AAPL,current-extra-in-sleep"
+#define kAppleExternalConnectorBitmap                           "AAPL,ExternalConnectorBitmap"
+
+#endif /* IOUSBHostFamily_IOUSBHostFamilyDefinitions_h */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/usb/IOUSBLib.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h
--- /tmp/59329-18111/IOKit.framework/Headers/usb/IOUSBLib.h	2019-06-05 16:02:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h	2019-06-01 13:49:35.000000000 -0700
@@ -1,15 +1,15 @@
 /*
- * Copyright � 2006-2014 Apple Inc. All rights reserved. 
+ * Copyright � 2006-2018 Apple, Inc. All rights reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,7 +17,7 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
@@ -42,344 +42,331 @@
     This documentation describes the details of the programming interface for accessing USB devices and USB
     interfaces from code running in user space.  This documentation assumes that you have a basic understanding
     of the material contained in <a href="http://developer.apple.com/documentation/DeviceDrivers/Conceptual/AccessingHardware/index.html"><i>Accessing Hardware From Applications</i></a>
-    For definitions of I/O Kit terms used in this documentation, such as matching dictionary, family, and driver, see the overview of I/O Kit terms and concepts 
+    For definitions of I/O Kit terms used in this documentation, such as matching dictionary, family, and driver, see the overview of I/O Kit terms and concepts
     in the "Device Access and the I/O Kit" chapter of <i>Accessing Hardware From Applications</i>.
-    
+
     This documentation also assumes you have read <a href="http://developer.apple.com/documentation/DeviceDrivers/Conceptual/USBBook/index.html"><i>Working With USB Device Interfaces</i></a>.
     Please review that document before using this reference.
-    
-    All of the information described in this document is contained in the header file <font face="Courier New,Courier,Monaco">IOUSBLib.h</font> found at 
+
+    All of the information described in this document is contained in the header file <font face="Courier New,Courier,Monaco">IOUSBLib.h</font> found at
     <font face="Courier New,Courier,Monaco">/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBLib.h</font>.
-*/
+ */
 
 // 9dc7b780-9ec0-11d4-a54f-000a27052861
 /*!
     @defined kIOUSBDeviceUserClientTypeID
-    @discussion This UUID constant is used to obtain a device interface corresponding to 
-  an io_service_t corresponding to an IOUSBDevice in the kernel. Once you have 
-  obtained the device interface for the service, you must use the QueryInterface 
-  function to obtain the device interface for the user client itself.
-  
-  Example:
-  <pre>
-  @textblock
-  io_service_t            usbDeviceRef;   // obtained earlier
-        
-  IOCFPlugInInterface     **iodev;        // fetching this now
-        
-  SInt32                  score;          // not used
-  IOReturn                err;
-        
-  err = IOCreatePlugInInterfaceForService(usbDeviceRef,
+    @discussion This UUID constant is used to obtain a device interface corresponding to
+   an io_service_t corresponding to an IOUSBDevice in the kernel. Once you have
+   obtained the device interface for the service, you must use the QueryInterface
+   function to obtain the device interface for the user client itself.
+
+   Example:
+   <pre>
+   @textblock
+   io_service_t            usbDeviceRef;   // obtained earlier
+
+   IOCFPlugInInterface     **iodev;        // fetching this now
+
+   SInt32                  score;          // not used
+   IOReturn                err;
+
+   err = IOCreatePlugInInterfaceForService(usbDeviceRef,
                                     kIOUSBDeviceUserClientTypeID,
                                     kIOCFPlugInInterfaceID,
                                     &iodev,
                                     &score);
     @/textblock
     </pre>
-*/
-
-#define kIOUSBDeviceUserClientTypeID CFUUIDGetConstantUUIDWithBytes(NULL,	\
-    0x9d, 0xc7, 0xb7, 0x80, 0x9e, 0xc0, 0x11, 0xD4,			\
-    0xa5, 0x4f, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
-
+ */
 
+#define kIOUSBDeviceUserClientTypeID CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                    0x9d, 0xc7, 0xb7, 0x80, 0x9e, 0xc0, 0x11, 0xD4, \
+                                                                    0xa5, 0x4f, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
 
 // 2d9786c6-9ef3-11d4-ad51-000a27052861
 /*!
     @defined kIOUSBInterfaceUserClientTypeID
-    @discussion This UUID constant is used to obtain a device interface corresponding to 
-  an io_service_t corresponding to an IOUSBInterface in the kernel. Once you have 
-  obtained the device interface for the service, you must use the QueryInterface 
-  function to obtain the device interface for the user client itself.
-  
-  Example:
-  <pre>
-  @textblock
-  io_service_t        usbInterfaceRef;	// obtained earlier
-    
-  IOCFPlugInInterface	**iodev;                // fetching this now
-    
-  SInt32              score;                  // not used
-  IOReturn            err;
-    
-  err = IOCreatePlugInInterfaceForService(usbInterfaceRef,
+    @discussion This UUID constant is used to obtain a device interface corresponding to
+   an io_service_t corresponding to an IOUSBInterface in the kernel. Once you have
+   obtained the device interface for the service, you must use the QueryInterface
+   function to obtain the device interface for the user client itself.
+
+   Example:
+   <pre>
+   @textblock
+   io_service_t        usbInterfaceRef;	// obtained earlier
+
+   IOCFPlugInInterface	**iodev;                // fetching this now
+
+   SInt32              score;                  // not used
+   IOReturn            err;
+
+   err = IOCreatePlugInInterfaceForService(usbInterfaceRef,
                                     kIOUSBInterfaceUserClientTypeID,
                                     kIOCFPlugInInterfaceID,
                                     &iodev,
                                     &score);
     @/textblock
     </pre>
-*/
-#define kIOUSBInterfaceUserClientTypeID CFUUIDGetConstantUUIDWithBytes(NULL,	\
-    0x2d, 0x97, 0x86, 0xc6, 0x9e, 0xf3, 0x11, 0xD4,			\
-    0xad, 0x51, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
-
-
-
+ */
 
+#define kIOUSBInterfaceUserClientTypeID CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                       0x2d, 0x97, 0x86, 0xc6, 0x9e, 0xf3, 0x11, 0xD4, \
+                                                                       0xad, 0x51, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
 
 // 4547a8aa-9ef3-11d4-a9bd-000a27052861
 /*!
     @defined kIOUSBFactoryID
-    @discussion This UUID constant is used internally by the system, and 
+    @discussion This UUID constant is used internally by the system, and
     should not have to be used by any driver code to access the device interfaces.
-*/
-#define kIOUSBFactoryID CFUUIDGetConstantUUIDWithBytes(NULL,		\
-    0x45, 0x47, 0xa8, 0xaa, 0x9e, 0xf3, 0x11, 0xD4,			\
-    0xa9, 0xbd, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
-
-
+ */
 
+#define kIOUSBFactoryID CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                       0x45, 0x47, 0xa8, 0xaa, 0x9e, 0xf3, 0x11, 0xD4, \
+                                                       0xa9, 0xbd, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
 
 // 5c8187d0-9ef3-11d4-8b45-000a27052861
 /*!
     @defined kIOUSBDeviceInterfaceID100
-    @discussion This UUID constant is used to obtain a device interface corresponding 
-    to an IOUSBDevice user client in the kernel. The type of this device interface is 
-    IOUSBDeviceInterface. This device interface is obtained after the device interface for 
+    @discussion This UUID constant is used to obtain a device interface corresponding
+    to an IOUSBDevice user client in the kernel. The type of this device interface is
+    IOUSBDeviceInterface. This device interface is obtained after the device interface for
     the service itself has been obtained.
-    
-    <b>Note:</b> The IOUSBDeviceInterface is returned by all versions of the IOUSBFamily 
-    currently shipping. However, there are some functions that are available only in 
-    IOUSBFamily version 1.8.2 and above. Access to these functions, in addition to the functions 
+
+    <b>Note:</b> The IOUSBDeviceInterface is returned by all versions of the IOUSBFamily
+    currently shipping. However, there are some functions that are available only in
+    IOUSBFamily version 1.8.2 and above. Access to these functions, in addition to the functions
     contained in IOUSBDeviceInterface, can be obtained by using one of the other UUIDs listed in this header.
-    
+
     Example:
     <pre>
     @textblock
-    IOCFPluginInterface		**iodev; 	// obtained earlier
-    
+    IOCFPluginInterface		**iodev;        // obtained earlier
+
     IOUSBDeviceInterface	**dev;		// fetching this now
     IOReturn                    err;
-    
+
     err = (*iodev)->QueryInterface(iodev,
                                     CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID100),
                                     (LPVoid)&dev);
     @/textblock
     </pre>
-*/
-#define kIOUSBDeviceInterfaceID100 CFUUIDGetConstantUUIDWithBytes(NULL,	\
-    0x5c, 0x81, 0x87, 0xd0, 0x9e, 0xf3, 0x11, 0xD4,			\
-    0x8b, 0x45, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
-
+ */
 
+#define kIOUSBDeviceInterfaceID100 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                  0x5c, 0x81, 0x87, 0xd0, 0x9e, 0xf3, 0x11, 0xD4, \
+                                                                  0x8b, 0x45, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
 
 // 152FC496-4891-11D5-9D52-000A27801E86
 /*!
     @defined kIOUSBDeviceInterfaceID182
-    @discussion This UUID constant is used to obtain a device interface corresponding to 
-    an IOUSBDevice user client in the kernel. The type of this device interface is 
-    IOUSBDeviceInterface182. This device interface is obtained after the device interface 
+    @discussion This UUID constant is used to obtain a device interface corresponding to
+    an IOUSBDevice user client in the kernel. The type of this device interface is
+    IOUSBDeviceInterface182. This device interface is obtained after the device interface
     for the service itself has been obtained.
-    
-    <b>Note:</b> The IOUSBDeviceInterface182 is returned only by version 1.8.2 
+
+    <b>Note:</b> The IOUSBDeviceInterface182 is returned only by version 1.8.2
     or above of the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X
     version 10.0.4. If your software is running on an earlier version of Mac OS X,
     you will need to use the UUID kIOUSBDeviceInterfaceID and you will not have access to some functions.
-    
+
     Example:
     <pre>
     @textblock
-    IOCFPluginInterface		**iodev; 	// obtained earlier
-    
+    IOCFPluginInterface		**iodev;        // obtained earlier
+
     IOUSBDeviceInterface182	**dev;		// fetching this now
     IOReturn                    err;
-    
+
     err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID182),
                                 (LPVoid)&dev);
     @/textblock
     </pre>
-*/
-#define kIOUSBDeviceInterfaceID182 CFUUIDGetConstantUUIDWithBytes(NULL,	\
-    0x15, 0x2f, 0xc4, 0x96, 0x48, 0x91, 0x11, 0xD5,			\
-    0x9d, 0x52, 0x00, 0x0a, 0x27, 0x80, 0x1e, 0x86)
-
-
-
+ */
 
+#define kIOUSBDeviceInterfaceID182 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                  0x15, 0x2f, 0xc4, 0x96, 0x48, 0x91, 0x11, 0xD5, \
+                                                                  0x9d, 0x52, 0x00, 0x0a, 0x27, 0x80, 0x1e, 0x86)
 
 // 3C9EE1EB-2402-11B2-8E7E-000A27801E86
 /*!
     @defined kIOUSBDeviceInterfaceID187
-    @discussion This UUID constant is used to obtain a device interface corresponding 
-    to an IOUSBDevice user client in the kernel. The type of this device interface is 
-    IOUSBDeviceInterface187. This device interface is obtained after the device interface 
+    @discussion This UUID constant is used to obtain a device interface corresponding
+    to an IOUSBDevice user client in the kernel. The type of this device interface is
+    IOUSBDeviceInterface187. This device interface is obtained after the device interface
     for the service itself has been obtained (see @link kIOUSBDeviceUserClientTypeID kIOUSBDeviceUserClientTypeID @/link).
-    
-    <b>Note:</b> The IOUSBDeviceInterface187 is returned only by version 1.8.7 or above of 
-    the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.1.2. If your 
+
+    <b>Note:</b> The IOUSBDeviceInterface187 is returned only by version 1.8.7 or above of
+    the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.1.2. If your
     software is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID
     or kIOUSBDeviceInterfaceID182 and you will not have access to some functions.
-    
+
     Example:
     <pre>
     @textblock
-    IOCFPluginInterface		**iodev; 	// obtained earlier
-    
+    IOCFPluginInterface		**iodev;        // obtained earlier
+
     IOUSBDeviceInterface187	**dev;		// fetching this now
     IOReturn                    err;
-    
+
     err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID187),
                                 (LPVoid)&dev);
     @/textblock
     </pre>
-*/
-#define kIOUSBDeviceInterfaceID187 CFUUIDGetConstantUUIDWithBytes(NULL, \
-    0x3C, 0x9E, 0xE1, 0xEB, 0x24, 0x02, 0x11, 0xB2, 			\
-    0x8E, 0x7E, 0x00, 0x0A, 0x27, 0x80, 0x1E, 0x86)
-
-
-
+ */
 
+#define kIOUSBDeviceInterfaceID187 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                  0x3C, 0x9E, 0xE1, 0xEB, 0x24, 0x02, 0x11, 0xB2, \
+                                                                  0x8E, 0x7E, 0x00, 0x0A, 0x27, 0x80, 0x1E, 0x86)
 
 // C809B8D8-0884-11D7-BB96-0003933E3E3E
 /*!
     @defined kIOUSBDeviceInterfaceID197
-    @discussion This UUID constant is used to obtain a device interface corresponding to 
-    an IOUSBDevice user client in the kernel. The type of this device interface is 
-    IOUSBDeviceInterface197. This device interface is obtained after the device interface for 
+    @discussion This UUID constant is used to obtain a device interface corresponding to
+    an IOUSBDevice user client in the kernel. The type of this device interface is
+    IOUSBDeviceInterface197. This device interface is obtained after the device interface for
     the service itself has been obtained.
-    
-    <b>Note:</b> The IOUSBDeviceInterface197 is returned only by version 1.9.7 or above of the 
-    IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.2.3. If your software 
-    is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID, 
+
+    <b>Note:</b> The IOUSBDeviceInterface197 is returned only by version 1.9.7 or above of the
+    IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.2.3. If your software
+    is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID,
     kIOUSBDeviceInterfaceID182, or kIOUSBDeviceInterfaceID187 and you will not have access to some functions.
-    
+
     Example:
     <pre>
     @textblock
-    IOCFPluginInterface		**iodev; 	// obtained earlier
-    
+    IOCFPluginInterface		**iodev;        // obtained earlier
+
     IOUSBDeviceInterface197	**dev;		// fetching this now
     IOReturn                    err;
-    
+
     err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID197),
                                 (LPVoid)&dev);
     @/textblock
     </pre>
-*/
-#define kIOUSBDeviceInterfaceID197 CFUUIDGetConstantUUIDWithBytes(NULL, \
-    0xC8, 0x09, 0xB8, 0xD8, 0x08, 0x84, 0x11, 0xD7, 			\
-    0xBB, 0x96, 0x00, 0x03, 0x93, 0x3E, 0x3E, 0x3E)
-
-
-
+ */
 
+#define kIOUSBDeviceInterfaceID197 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                  0xC8, 0x09, 0xB8, 0xD8, 0x08, 0x84, 0x11, 0xD7, \
+                                                                  0xBB, 0x96, 0x00, 0x03, 0x93, 0x3E, 0x3E, 0x3E)
 
 // FE2FD52F-3B5A-473B-978B-AD99001EB3ED
 /*!
-@defined kIOUSBDeviceInterfaceID245
- @discussion This UUID constant is used to obtain a device interface corresponding to 
- an IOUSBDevice user client in the kernel. The type of this device interface is 
- IOUSBDeviceInterface245. This device interface is obtained after the device interface for 
- the service itself has been obtained.
- 
- <b>Note:</b> The IOUSBDeviceInterface245 is returned only by version 2.4.5 or above of the 
- IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.4.5 (for Intel). This version
- does not add any more functions to the interface.  It is used to allow us to fix an overrelease in our termination without affecting
- any current drivers:  In previous versions, we would end up releasing our IOService, even though we had not retained it.  For 
- IOUSBDeviceInterfaceID245 clients we will retain the IOService.
- 
- Example:
- <pre>
- @textblock
- IOCFPluginInterface		**iodev; 	// obtained earlier
- 
- IOUSBDeviceInterface245	**dev;		// fetching this now
- IOReturn                    err;
- 
- err = (*iodev)->QueryInterface(iodev,
+   @defined kIOUSBDeviceInterfaceID245
+   @discussion This UUID constant is used to obtain a device interface corresponding to
+   an IOUSBDevice user client in the kernel. The type of this device interface is
+   IOUSBDeviceInterface245. This device interface is obtained after the device interface for
+   the service itself has been obtained.
+
+   <b>Note:</b> The IOUSBDeviceInterface245 is returned only by version 2.4.5 or above of the
+   IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.4.5 (for Intel). This version
+   does not add any more functions to the interface.  It is used to allow us to fix an overrelease in our termination without affecting
+   any current drivers:  In previous versions, we would end up releasing our IOService, even though we had not retained it.  For
+   IOUSBDeviceInterfaceID245 clients we will retain the IOService.
+
+   Example:
+   <pre>
+   @textblock
+   IOCFPluginInterface		**iodev;        // obtained earlier
+
+   IOUSBDeviceInterface245	**dev;		// fetching this now
+   IOReturn                    err;
+
+   err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID245),
                                 (LPVoid)&dev);
- @/textblock
- </pre>
+   @/textblock
+   </pre>
  */
-#define kIOUSBDeviceInterfaceID245 CFUUIDGetConstantUUIDWithBytes(NULL, \
-   0xFE, 0x2F, 0xD5, 0x2F, 0x3B, 0x5A, 0x47, 0x3B, 			\
-   0x97, 0x7B, 0xAD, 0x99, 0x00, 0x1E, 0xB3, 0xED)
-
-
-
 
+#define kIOUSBDeviceInterfaceID245 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                  0xFE, 0x2F, 0xD5, 0x2F, 0x3B, 0x5A, 0x47, 0x3B, \
+                                                                  0x97, 0x7B, 0xAD, 0x99, 0x00, 0x1E, 0xB3, 0xED)
 
 
 // 396104F7-943D-4893-90F1-69BD6CF5C2EB
 /*!
- @defined kIOUSBDeviceInterfaceID300
- @discussion This UUID constant is used to obtain a device interface corresponding to 
- an IOUSBDevice user client in the kernel. The type of this device interface is 
- IOUSBDeviceInterface300. This device interface is obtained after the device interface for 
- the service itself has been obtained.
- 
- <b>Note:</b> The IOUSBDeviceInterface300 is returned only by version 3.0.0 or above of the 
- IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.5. If your software 
- is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID, 
- kIOUSBDeviceInterfaceID182, kIOUSBDeviceInterfaceID187, kIOUSBDeviceInterfaceID197, or kIOUSBDeviceInterfaceID245 
- and you will not have access to some functions.
- 
- Example:
- <pre>
- @textblock
- IOCFPluginInterface		**iodev; 	// obtained earlier
- 
- IOUSBDeviceInterface300	**dev;		// fetching this now
- IOReturn                    err;
- 
- err = (*iodev)->QueryInterface(iodev,
- CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID300),
- (LPVoid)&dev);
- @/textblock
- </pre>
+   @defined kIOUSBDeviceInterfaceID300
+   @discussion This UUID constant is used to obtain a device interface corresponding to
+   an IOUSBDevice user client in the kernel. The type of this device interface is
+   IOUSBDeviceInterface300. This device interface is obtained after the device interface for
+   the service itself has been obtained.
+
+   <b>Note:</b> The IOUSBDeviceInterface300 is returned only by version 3.0.0 or above of the
+   IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.5. If your software
+   is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID,
+   kIOUSBDeviceInterfaceID182, kIOUSBDeviceInterfaceID187, kIOUSBDeviceInterfaceID197, or kIOUSBDeviceInterfaceID245
+   and you will not have access to some functions.
+
+   Example:
+   <pre>
+   @textblock
+   IOCFPluginInterface		**iodev;        // obtained earlier
+
+   IOUSBDeviceInterface300	**dev;		// fetching this now
+   IOReturn                    err;
+
+   err = (*iodev)->QueryInterface(iodev,
+   CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID300),
+   (LPVoid)&dev);
+   @/textblock
+   </pre>
  */
-#define kIOUSBDeviceInterfaceID300 CFUUIDGetConstantUUIDWithBytes(NULL, \
-0x39, 0x61, 0x04, 0xF7, 0x94, 0x3D, 0x48, 0x93, 			\
-0x90, 0xF1, 0x69, 0xBD, 0x6C, 0xF5, 0xC2, 0xEB)
-
-
-
 
+#define kIOUSBDeviceInterfaceID300 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                  0x39, 0x61, 0x04, 0xF7, 0x94, 0x3D, 0x48, 0x93, \
+                                                                  0x90, 0xF1, 0x69, 0xBD, 0x6C, 0xF5, 0xC2, 0xEB)
 
 
 // 01A2D0E9-42F6-4A87-8B8B-77057C8CE0CE
 /*!
- @defined kIOUSBDeviceInterfaceID320
- @discussion This UUID constant is used to obtain a device interface corresponding to 
- an IOUSBDevice user client in the kernel. The type of this device interface is 
- IOUSBDeviceInterface320. This device interface is obtained after the device interface for 
- the service itself has been obtained.
- 
- <b>Note:</b> The IOUSBDeviceInterface320 is returned only by version 3.2.0 or above of the 
- IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.5.4 If your software 
- is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID, 
- kIOUSBDeviceInterfaceID182, kIOUSBDeviceInterfaceID187, kIOUSBDeviceInterfaceID197, kIOUSBDeviceInterfaceID245, 
- or kIOUSBDeviceInterfaceID300  and you will not have access to some functions.
- 
- Example:
- <pre>
- @textblock
- IOCFPluginInterface		**iodev; 	// obtained earlier
- 
- IOUSBDeviceInterface320	**dev;		// fetching this now
- IOReturn                    err;
- 
- err = (*iodev)->QueryInterface(iodev,
- CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID320),
- (LPVoid)&dev);
- @/textblock
- </pre>
+   @defined kIOUSBDeviceInterfaceID320
+   @discussion This UUID constant is used to obtain a device interface corresponding to
+   an IOUSBDevice user client in the kernel. The type of this device interface is
+   IOUSBDeviceInterface320. This device interface is obtained after the device interface for
+   the service itself has been obtained.
+
+   <b>Note:</b> The IOUSBDeviceInterface320 is returned only by version 3.2.0 or above of the
+   IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.5.4 If your software
+   is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID,
+   kIOUSBDeviceInterfaceID182, kIOUSBDeviceInterfaceID187, kIOUSBDeviceInterfaceID197, kIOUSBDeviceInterfaceID245,
+   or kIOUSBDeviceInterfaceID300  and you will not have access to some functions.
+
+   Example:
+   <pre>
+   @textblock
+   IOCFPluginInterface		**iodev;        // obtained earlier
+
+   IOUSBDeviceInterface320	**dev;		// fetching this now
+   IOReturn                    err;
+
+   err = (*iodev)->QueryInterface(iodev,
+   CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID320),
+   (LPVoid)&dev);
+   @/textblock
+   </pre>
  */
-#define kIOUSBDeviceInterfaceID320 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault,	\
-0x01, 0xA2, 0xD0, 0xE9, 0x42, 0xF6, 0x4A, 0x87,													\
-0x8B, 0x8B, 0x77, 0x05, 0x7C, 0x8C, 0xE0, 0xCE)
-
-
 
+#define kIOUSBDeviceInterfaceID320 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault,                      \
+                                                                  0x01, 0xA2, 0xD0, 0xE9, 0x42, 0xF6, 0x4A, 0x87, \
+                                                                  0x8B, 0x8B, 0x77, 0x05, 0x7C, 0x8C, 0xE0, 0xCE)
 
+// 812493DC-9189-4C11-B136-C610086FAE41
+/*!
+ @defined kIOUSBDeviceInterfaceID400
+ @discussion This UUID constant is used to obtain a device interface corresponding to
+ an IOUSBDevice user client in the kernel. The type of this device interface is
+ IOUSBDeviceInterface400. This device interface is obtained after the device interface for
+ the service itself has been obtained.
 
+ First available macOS 10.14
+ */
+#define kIOUSBDeviceInterfaceID400 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault,                      \
+                                                                  0x81, 0x24, 0x93, 0xDC, 0x91, 0x89, 0x4C, 0x11, \
+                                                                  0xB1, 0x36, 0xC6, 0x10, 0x08, 0x6F, 0xAE, 0x41)
 
 // A33CF047-4B5B-48E2-B57D-0207FCEAE13B
 /*!
@@ -388,34 +375,12 @@
  an IOUSBDevice user client in the kernel. The type of this device interface is
  IOUSBDeviceInterface500. This device interface is obtained after the device interface for
  the service itself has been obtained.
- 
- <b>Note:</b> The IOUSBDeviceInterface500 is returned only by version 5.0.0 or above of the
- IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.7.3 If your software
- is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID,
- kIOUSBDeviceInterfaceID182, kIOUSBDeviceInterfaceID187, kIOUSBDeviceInterfaceID197, kIOUSBDeviceInterfaceID245, kIOUSBDeviceInterfaceID300,
- or kIOUSBDeviceInterfaceID320  and you will not have access to some functions.
- 
- Example:
- <pre>
- @textblock
- IOCFPluginInterface		**iodev; 	// obtained earlier
- 
- IOUSBDeviceInterface500	**dev;		// fetching this now
- IOReturn                    err;
- 
- err = (*iodev)->QueryInterface(iodev,
- CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID500),
- (LPVoid)&dev);
- @/textblock
- </pre>
- */
-#define kIOUSBDeviceInterfaceID500 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault, 	\
-0xA3, 0x3C, 0xF0, 0x47, 0x4B, 0x5B, 0x48, 0xE2, 												\
-0xB5, 0x7D, 0x02, 0x07, 0xFC, 0xEA, 0xE1, 0x3B)
-
-
-
 
+ First available Mac OS X 10.7.3
+ */
+#define kIOUSBDeviceInterfaceID500 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault,                        \
+                                                                  0xA3, 0x3C, 0xF0, 0x47, 0x4B, 0x5B, 0x48, 0xE2,   \
+                                                                  0xB5, 0x7D, 0x02, 0x07, 0xFC, 0xEA, 0xE1, 0x3B)
 
 // 4AAC1B2E-24C2-476A-964D-91333534F2CC
 /*!
@@ -424,34 +389,12 @@
  an IOUSBDevice user client in the kernel. The type of this device interface is
  IOUSBDeviceInterface650. This device interface is obtained after the device interface for
  the service itself has been obtained.
- 
- <b>Note:</b> The IOUSBDeviceInterface650 is returned only by version 650.4.0 or above of the
- IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.9 If your software
- is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID,
- kIOUSBDeviceInterfaceID182, kIOUSBDeviceInterfaceID187, kIOUSBDeviceInterfaceID197, kIOUSBDeviceInterfaceID245, kIOUSBDeviceInterfaceID300, 
- kIOUSBDeviceInterfaceID320 or kIOUSBDeviceInterfaceID500 and you will not have access to some functions.
- 
- Example:
- <pre>
- @textblock
- IOCFPluginInterface		**iodev; 	// obtained earlier
- 
- IOUSBDeviceInterface650	**dev;		// fetching this now
- IOReturn                    err;
- 
- err = (*iodev)->QueryInterface(iodev,
- CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID650),
- (LPVoid)&dev);
- @/textblock
- </pre>
- */
-#define kIOUSBDeviceInterfaceID650 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault, 	\
-0x4A, 0xAC, 0x1B, 0x2E, 0x24, 0xC2, 0x47, 0x6A, 												\
-0x96, 0x4D, 0x91, 0x33, 0x35, 0x34, 0xF2, 0xCC)
-
-
-
 
+ First available Mac OS X 10.9
+ */
+#define kIOUSBDeviceInterfaceID650 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault,                        \
+                                                                  0x4A, 0xAC, 0x1B, 0x2E, 0x24, 0xC2, 0x47, 0x6A,   \
+                                                                  0x96, 0x4D, 0x91, 0x33, 0x35, 0x34, 0xF2, 0xCC)
 
 // 56AD089D-878D-4BEA-A1F5-2C8DC43E8A98
 /*!
@@ -461,46 +404,16 @@
  IOUSBDeviceInterface942. This device interface is obtained after the device interface for
  the service itself has been obtained.
 
- <b>Note:</b> The IOUSBDeviceInterface650 is returned only by version 900.4.2 or above of the
- IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.14 If your software
- is running on an earlier version of Mac OS X you will need to use UUID kIOUSBDeviceInterfaceID,
- kIOUSBDeviceInterfaceID182, kIOUSBDeviceInterfaceID187, kIOUSBDeviceInterfaceID197, kIOUSBDeviceInterfaceID245, kIOUSBDeviceInterfaceID300,
- kIOUSBDeviceInterfaceID320 or kIOUSBDeviceInterfaceID500, kIOUSBDeviceInterfaceID650 and you will not have access to some functions.
-
- Example:
- <pre>
- @textblock
- IOCFPluginInterface        **iodev;     // obtained earlier
-
- IOUSBDeviceInterface942    **dev;        // fetching this now
- IOReturn                    err;
-
- err = (*iodev)->QueryInterface(iodev,
- CFUUIDGetUUIDBytes(kIOUSBDeviceInterfaceID942),
- (LPVoid)&dev);
- @/textblock
- </pre>
+ First available macOS 10.14
  */
-#define kIOUSBDeviceInterfaceID942 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault,     \
-0x56, 0xAD, 0x08, 0x9D, 0x87, 0x8D, 0x4B, 0xEA,                                                  \
-0xA1, 0xF5, 0x2C, 0x8D, 0xC4, 0x3E, 0x8A, 0x98)
-
-
-
-
-
-
-// The undecorated interface ID is the oldest version
-#define kIOUSBDeviceInterfaceID kIOUSBDeviceInterfaceID100
-
-
-
-
+#define kIOUSBDeviceInterfaceID942 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault,                        \
+                                                                  0x56, 0xAD, 0x08, 0x9D, 0x87, 0x8D, 0x4B, 0xEA,   \
+                                                                  0xA1, 0xF5, 0x2C, 0x8D, 0xC4, 0x3E, 0x8A, 0x98)
 
 // 73c97ae8-9ef3-11d4-b1d0-000a27052861
 /*!
  @defined kIOUSBInterfaceInterfaceID100
- @discussion This UUID constant is used to obtain a device interface corresponding
+ @discussion This UUID constant is used to obtain an interface interface corresponding
  to an IOUSBInterface user client in the kernel. The type of this device interface
  is IOUSBInterfaceInterface. This device interface is obtained after the device interface
  for the service itself has been obtained.
@@ -513,335 +426,335 @@
  Example:
  <pre>
  @textblock
- IOCFPluginInterface        **iodev;     // obtained earlier
+ IOCFPluginInterface        **iodev;        // obtained earlier
 
  IOUSBInterfaceInterface    **intf;        // fetching this now
  IOReturn                    err;
 
  err = (*iodev)->QueryInterface(iodev,
- CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID100),
- (LPVoid)&intf);
+                                CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID100),
+                                (LPVoid)&intf);
  @/textblock
  </pre>
  */
-#define kIOUSBInterfaceInterfaceID100 CFUUIDGetConstantUUIDWithBytes(NULL,    \
-0x73, 0xc9, 0x7a, 0xe8, 0x9e, 0xf3, 0x11, 0xD4,            \
-0xb1, 0xd0, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
-
-
-
 
+#define kIOUSBInterfaceInterfaceID100 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0x73, 0xc9, 0x7a, 0xe8, 0x9e, 0xf3, 0x11, 0xD4, \
+                                                                     0xb1, 0xd0, 0x00, 0x0a, 0x27, 0x05, 0x28, 0x61)
 
 // 4923AC4C-4896-11D5-9208-000A27801E86
 /*!
     @defined kIOUSBInterfaceInterfaceID182
-    @discussion This UUID constant is used to obtain a interface interface corresponding to
-    an IOUSBInterface user client in the kernel. The type of this device interface is 
-    IOUSBInterfaceInterface182. This device interface is obtained after the device interface 
+    @discussion This UUID constant is used to obtain an interface interface corresponding to
+    an IOUSBInterface user client in the kernel. The type of this device interface is
+    IOUSBInterfaceInterface182. This device interface is obtained after the device interface
     for the service itself has been obtained.
-    
-    <b>Note:</b> The IOUSBInterfaceInterface182 is returned only by version 1.8.2 
+
+    <b>Note:</b> The IOUSBInterfaceInterface182 is returned only by version 1.8.2
     or above of the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X
     version 10.0.4. If your software is running on an earlier version of Mac OS X,
-    you will need to use the UUID kIOUSBInterfaceInterfaceID and you will not have 
+    you will need to use the UUID kIOUSBInterfaceInterfaceID and you will not have
     access to some functions.
-    
+
     Example:
     <pre>
     @textblock
-    IOCFPluginInterface         **iodev; 	// obtained earlier
-    
+    IOCFPluginInterface         **iodev;        // obtained earlier
+
     IOUSBInterfaceInterface182	**intf;		// fetching this now
     IOReturn                    err;
-    
+
     err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID182),
                                 (LPVoid)&intf);
     @/textblock
     </pre>
-*/
-#define kIOUSBInterfaceInterfaceID182 CFUUIDGetConstantUUIDWithBytes(NULL,	\
-    0x49, 0x23, 0xac, 0x4c, 0x48, 0x96, 0x11, 0xD5,				\
-    0x92, 0x08, 0x00, 0x0a, 0x27, 0x80, 0x1e, 0x86)
-
-
-
+ */
 
+#define kIOUSBInterfaceInterfaceID182 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0x49, 0x23, 0xac, 0x4c, 0x48, 0x96, 0x11, 0xD5, \
+                                                                     0x92, 0x08, 0x00, 0x0a, 0x27, 0x80, 0x1e, 0x86)
 
 // 1C438356-74C4-11D5-92E6-000A27801E86
 /*!
     @defined kIOUSBInterfaceInterfaceID183
-    @discussion This UUID constant is used to obtain a device interface corresponding to 
-    an IOUSBInterface user client in the kernel. The type of this device interface 
-    is IOUSBInterfaceInterface183. This device interface is obtained after the device 
+    @discussion This UUID constant is used to obtain an interface interface corresponding to
+    an IOUSBInterface user client in the kernel. The type of this device interface
+    is IOUSBInterfaceInterface183. This device interface is obtained after the device
     interface for the service itself has been obtained.
-    
-    <b>Note:</b> The IOUSBInterfaceInterface183 is returned only by version 1.8.3 
+
+    <b>Note:</b> The IOUSBInterfaceInterface183 is returned only by version 1.8.3
     or above of the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X
     version 10.1. If your software is running on a version of Mac OS X prior to 10.1
     you will need to use the UUID kIOUSBInterfaceInterfaceID
     or kIOUSBInterfaceInterfaceID182 and you will not have access to some functions.
-    
+
     Example:
     <pre>
     @textblock
-    IOCFPluginInterface             **iodev; 	// obtained earlier
-    
+    IOCFPluginInterface             **iodev;    // obtained earlier
+
     IOUSBInterfaceInterface183      **intf;     // fetching this now
     IOReturn                        err;
-    
+
     err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID183),
                                 (LPVoid)&intf);
     @/textblock
     </pre>
-*/
-#define kIOUSBInterfaceInterfaceID183 CFUUIDGetConstantUUIDWithBytes(NULL,	\
-    0x1c, 0x43, 0x83, 0x56, 0x74, 0xc4, 0x11, 0xD5,				\
-    0x92, 0xe6, 0x00, 0x0a, 0x27, 0x80, 0x1e, 0x86)
-
-
-
+ */
 
+#define kIOUSBInterfaceInterfaceID183 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0x1c, 0x43, 0x83, 0x56, 0x74, 0xc4, 0x11, 0xD5, \
+                                                                     0x92, 0xe6, 0x00, 0x0a, 0x27, 0x80, 0x1e, 0x86)
 
 // 8FDB8455-74A6-11D6-97B1-003065D3608E
 /*!
     @defined kIOUSBInterfaceInterfaceID190
-    @discussion This UUID constant is used to obtain a device interface corresponding 
-    to an IOUSBInterface user client in the kernel. The type of this device interface 
-    is IOUSBInterfaceInterface190. This device interface is obtained after the device 
+    @discussion This UUID constant is used to obtain an interface interface corresponding
+    to an IOUSBInterface user client in the kernel. The type of this device interface
+    is IOUSBInterfaceInterface190. This device interface is obtained after the device
     interface for the service itself has been obtained.
-    
-    <b>Note:</b> The IOUSBInterfaceInterface190 is returned only by version 1.9 or above 
-    of the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.2. 
-    If your software is running on a version of Mac OS X prior to 10.2 you will need to 
+
+    <b>Note:</b> The IOUSBInterfaceInterface190 is returned only by version 1.9 or above
+    of the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.2.
+    If your software is running on a version of Mac OS X prior to 10.2 you will need to
     use the UUID kIOUSBInterfaceInterfaceID, kIOUSBInterfaceInterfaceID182, or
     kIOUSBInterfaceInterfaceID183 and you will not have access to some functions.
-    
+
     Example:
     <pre>
     @textblock
-    IOCFPluginInterface             **iodev; 	// obtained earlier
-    
+    IOCFPluginInterface             **iodev;    // obtained earlier
+
     IOUSBInterfaceInterface190      **intf;     // fetching this now
     IOReturn                        err;
-    
+
     err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID190),
                                 (LPVoid)&intf);
     @/textblock
     </pre>
-*/
-#define kIOUSBInterfaceInterfaceID190 CFUUIDGetConstantUUIDWithBytes(NULL,	\
-    0x8f, 0xdb, 0x84, 0x55, 0x74, 0xa6, 0x11, 0xD6,				\
-    0x97, 0xb1, 0x00, 0x30, 0x65, 0xd3, 0x60, 0x8e)
-
-
-
+ */
 
+#define kIOUSBInterfaceInterfaceID190 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0x8f, 0xdb, 0x84, 0x55, 0x74, 0xa6, 0x11, 0xD6, \
+                                                                     0x97, 0xb1, 0x00, 0x30, 0x65, 0xd3, 0x60, 0x8e)
 
 // 6C798A6E-D6E9-11D6-ADD6-0003933E3E3E
 /*!
     @defined kIOUSBInterfaceInterfaceID192
-    @discussion This UUID constant is used to obtain a device interface corresponding to 
-    an IOUSBInterface user client in the kernel. The type of this device interface is 
-    IOUSBInterfaceInterface192. This device interface is obtained after the device interface 
+    @discussion This UUID constant is used to obtain an interface interface corresponding to
+    an IOUSBInterface user client in the kernel. The type of this device interface is
+    IOUSBInterfaceInterface192. This device interface is obtained after the device interface
     for the service itself has been obtained.
-    
-    <b>Note:</b> The IOUSBInterfaceInterface192 is returned only by version 1.9.2 or above of 
-    the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.2.3. If your 
-    software is running on a version of Mac OS X prior to 10.2.3 you will need to use the 
-    UUID kIOUSBInterfaceInterfaceID, kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, 
+
+    <b>Note:</b> The IOUSBInterfaceInterface192 is returned only by version 1.9.2 or above of
+    the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.2.3. If your
+    software is running on a version of Mac OS X prior to 10.2.3 you will need to use the
+    UUID kIOUSBInterfaceInterfaceID, kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183,
     or kIOUSBInterfaceInterfaceID190 and you will not have access to some functions.
-    
+
     Example:
     <pre>
     @textblock
-    IOCFPluginInterface             **iodev; 	// obtained earlier
-    
+    IOCFPluginInterface             **iodev;    // obtained earlier
+
     IOUSBInterfaceInterface192      **intf;     // fetching this now
     IOReturn                        err;
-    
+
     err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID192),
                                 (LPVoid)&intf);
     @/textblock
     </pre>
-*/
-#define kIOUSBInterfaceInterfaceID192 CFUUIDGetConstantUUIDWithBytes(NULL, 	\
-    0x6C, 0x79, 0x8A, 0x6E, 0xD6, 0xE9, 0x11, 0xD6, 				\
-    0xAD, 0xD6, 0x00, 0x03, 0x93, 0x3E, 0x3E, 0x3E)
-
-
-
+ */
 
+#define kIOUSBInterfaceInterfaceID192 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0x6C, 0x79, 0x8A, 0x6E, 0xD6, 0xE9, 0x11, 0xD6, \
+                                                                     0xAD, 0xD6, 0x00, 0x03, 0x93, 0x3E, 0x3E, 0x3E)
 
 // C63D3C92-0884-11D7-9692-0003933E3E3E
 /*!
     @defined kIOUSBInterfaceInterfaceID197
-    @discussion This UUID constant is used to obtain a device interface corresponding to 
-    an IOUSBInterface user client in the kernel. The type of this device interface is 
-    IOUSBInterfaceInterface197. This device interface is obtained after the device interface 
+    @discussion This UUID constant is used to obtain an interface interface corresponding to
+    an IOUSBInterface user client in the kernel. The type of this device interface is
+    IOUSBInterfaceInterface197. This device interface is obtained after the device interface
     for the service itself has been obtained.
-    
-    <b>Note:</b> The IOUSBInterfaceInterface197 is returned only by version 1.9.7 or above of 
-    the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.2.5. If your software 
+
+    <b>Note:</b> The IOUSBInterfaceInterface197 is returned only by version 1.9.7 or above of
+    the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.2.5. If your software
     is running on a version of Mac OS X prior to 10.2.5 you will need to use the UUID kIOUSBInterfaceInterfaceID,
     kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, kIOUSBInterfaceInterfaceID190, or
     kIOUSBInterfaceInterfaceID192 and you will not have access to some functions.
-    
+
     Example:
     <pre>
     @textblock
-    IOCFPluginInterface             **iodev; 	// obtained earlier
-    
+    IOCFPluginInterface             **iodev;    // obtained earlier
+
     IOUSBInterfaceInterface197      **intf;     // fetching this now
     IOReturn                        err;
-    
+
     err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID197),
                                 (LPVoid)&intf);
     @/textblock
     </pre>
-*/
-#define kIOUSBInterfaceInterfaceID197 CFUUIDGetConstantUUIDWithBytes(NULL, 	\
-    0xC6, 0x3D, 0x3C, 0x92, 0x08, 0x84, 0x11, 0xD7,				\
-    0x96, 0x92, 0x00, 0x03, 0x93, 0x3E, 0x3E, 0x3E)
-
-
-
+ */
 
+#define kIOUSBInterfaceInterfaceID197 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0xC6, 0x3D, 0x3C, 0x92, 0x08, 0x84, 0x11, 0xD7, \
+                                                                     0x96, 0x92, 0x00, 0x03, 0x93, 0x3E, 0x3E, 0x3E)
 
 // 770DE60C-2FE8-11D8-A582-000393DCB1D0
 /*!
-@defined kIOUSBInterfaceInterfaceID220
- @discussion This UUID constant is used to obtain a device interface corresponding to
- an IOUSBInterface user client in the kernel. The type of this device interface is
- IOUSBInterfaceInterface197. This device interface is obtained after the device interface
- for the service itself has been obtained.
-
- <b>Note:</b> The IOUSBInterfaceInterface220 is returned only by version 2.2.0 or above of
- the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.4. If your software
- is running on a version of Mac OS X prior to 10.4 you will need to use the UUID kIOUSBInterfaceInterfaceID,
- kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, kIOUSBInterfaceInterfaceID190, kIOUSBInterfaceInterfaceID192,
- or kIOUSBInterfaceInterfaceID197 and you will not have access to some functions.
-
- Example:
- <pre>
- @textblock
- IOCFPluginInterface             **iodev; 	// obtained earlier
+   @defined kIOUSBInterfaceInterfaceID220
+   @discussion This UUID constant is used to obtain an interface interface corresponding to
+   an IOUSBInterface user client in the kernel. The type of this device interface is
+   IOUSBInterfaceInterface197. This device interface is obtained after the device interface
+   for the service itself has been obtained.
+
+   <b>Note:</b> The IOUSBInterfaceInterface220 is returned only by version 2.2.0 or above of
+   the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.4. If your software
+   is running on a version of Mac OS X prior to 10.4 you will need to use the UUID kIOUSBInterfaceInterfaceID,
+   kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, kIOUSBInterfaceInterfaceID190, kIOUSBInterfaceInterfaceID192,
+   or kIOUSBInterfaceInterfaceID197 and you will not have access to some functions.
+
+   Example:
+   <pre>
+   @textblock
+   IOCFPluginInterface             **iodev;     // obtained earlier
 
- IOUSBInterfaceInterface220      **intf;     // fetching this now
- IOReturn                        err;
+   IOUSBInterfaceInterface220      **intf;     // fetching this now
+   IOReturn                        err;
 
- err = (*iodev)->QueryInterface(iodev,
+   err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID220),
                                 (LPVoid)&intf);
- @/textblock
- </pre>
+   @/textblock
+   </pre>
  */
-#define kIOUSBInterfaceInterfaceID220 CFUUIDGetConstantUUIDWithBytes(NULL, 	\
-    0x77, 0x0D, 0xE6, 0x0C, 0x2F, 0xE8, 0x11, 0xD8, 				\
-    0xA5, 0x82, 0x00, 0x03, 0x93, 0xDC, 0xB1, 0xD0)
-
-
-
 
+#define kIOUSBInterfaceInterfaceID220 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0x77, 0x0D, 0xE6, 0x0C, 0x2F, 0xE8, 0x11, 0xD8, \
+                                                                     0xA5, 0x82, 0x00, 0x03, 0x93, 0xDC, 0xB1, 0xD0)
 
 // 64BABDD2-0F6B-4B4F-8E3E-DC36046987AD
 /*!
-@defined kIOUSBInterfaceInterfaceID245
- @discussion This UUID constant is used to obtain a device interface corresponding to
- an IOUSBInterface user client in the kernel. The type of this device interface is
- IOUSBInterfaceInterface245. This device interface is obtained after the device interface
- for the service itself has been obtained.
- 
- <b>Note:</b> The IOUSBInterfaceInterface245 is returned only by version 2.4.5 or above of
- the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.4.5.  This version
- does not add any new functions.  It is used to allow us to fix a leak in our termination without affecting
- any current drivers:  In previous versions, we would not release a reference to the IOUSBDevice.  For 
- IOUSBInterfaceInterfaceID245 clients we will now release that reference.
- 
- Example:
- <pre>
- @textblock
- IOCFPluginInterface             **iodev; 	// obtained earlier
- 
- IOUSBInterfaceInterface245      **intf;     // fetching this now
- IOReturn                        err;
- 
- err = (*iodev)->QueryInterface(iodev,
+   @defined kIOUSBInterfaceInterfaceID245
+   @discussion This UUID constant is used to obtain an interface interface corresponding to
+   an IOUSBInterface user client in the kernel. The type of this device interface is
+   IOUSBInterfaceInterface245. This device interface is obtained after the device interface
+   for the service itself has been obtained.
+
+   <b>Note:</b> The IOUSBInterfaceInterface245 is returned only by version 2.4.5 or above of
+   the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.4.5.  This version
+   does not add any new functions.  It is used to allow us to fix a leak in our termination without affecting
+   any current drivers:  In previous versions, we would not release a reference to the IOUSBDevice.  For
+   IOUSBInterfaceInterfaceID245 clients we will now release that reference.
+
+   Example:
+   <pre>
+   @textblock
+   IOCFPluginInterface             **iodev;     // obtained earlier
+
+   IOUSBInterfaceInterface245      **intf;     // fetching this now
+   IOReturn                        err;
+
+   err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID245),
                                 (LPVoid)&intf);
- @/textblock
- </pre>
+   @/textblock
+   </pre>
  */
-#define kIOUSBInterfaceInterfaceID245 CFUUIDGetConstantUUIDWithBytes(NULL, 	\
-	0x64, 0xBA, 0xBD, 0xD2, 0x0F, 0x6B, 0x4B, 0x4F,							\
-	0x8E, 0x3E, 0xDC, 0x36, 0x04, 0x69, 0x87, 0xAD)
-
-
 
+#define kIOUSBInterfaceInterfaceID245 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0x64, 0xBA, 0xBD, 0xD2, 0x0F, 0x6B, 0x4B, 0x4F, \
+                                                                     0x8E, 0x3E, 0xDC, 0x36, 0x04, 0x69, 0x87, 0xAD)
 
 
 // BCEAADDC-884D-4F27-8340-36D69FAB90F6
 /*!
-@defined kIOUSBInterfaceInterfaceID300
- @discussion This UUID constant is used to obtain a device interface corresponding to
- an IOUSBInterface user client in the kernel. The type of this device interface is
- IOUSBInterfaceInterface300. This device interface is obtained after the device interface
- for the service itself has been obtained.
- 
- <b>Note:</b> The IOUSBInterfaceInterface300 is returned only by version 3.0.0 or above of
- the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.5.  If your software
- is running on a version of Mac OS X prior to 10.5 you will need to use the UUID kIOUSBInterfaceInterfaceID,
- kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, kIOUSBInterfaceInterfaceID190, kIOUSBInterfaceInterfaceID192,
- kIOUSBInterfaceInterfaceID197, kIOUSBInterfaceInterfaceID220, or kIOUSBInterfaceInterfaceID245 and you will not have access to some functions.
- 
- Example:
- <pre>
- @textblock
- IOCFPluginInterface             **iodev; 	// obtained earlier
- 
- IOUSBInterfaceInterface300      **intf;     // fetching this now
- IOReturn                        err;
- 
- err = (*iodev)->QueryInterface(iodev,
+   @defined kIOUSBInterfaceInterfaceID300
+   @discussion This UUID constant is used to obtain an interface interface corresponding to
+   an IOUSBInterface user client in the kernel. The type of this device interface is
+   IOUSBInterfaceInterface300. This device interface is obtained after the device interface
+   for the service itself has been obtained.
+
+   <b>Note:</b> The IOUSBInterfaceInterface300 is returned only by version 3.0.0 or above of
+   the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.5.  If your software
+   is running on a version of Mac OS X prior to 10.5 you will need to use the UUID kIOUSBInterfaceInterfaceID,
+   kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, kIOUSBInterfaceInterfaceID190, kIOUSBInterfaceInterfaceID192,
+   kIOUSBInterfaceInterfaceID197, kIOUSBInterfaceInterfaceID220, or kIOUSBInterfaceInterfaceID245 and you will not have access to some functions.
+
+   Example:
+   <pre>
+   @textblock
+   IOCFPluginInterface             **iodev;     // obtained earlier
+
+   IOUSBInterfaceInterface300      **intf;     // fetching this now
+   IOReturn                        err;
+
+   err = (*iodev)->QueryInterface(iodev,
                                 CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID300),
                                 (LPVoid)&intf);
- @/textblock
- </pre>
+   @/textblock
+   </pre>
  */
-#define kIOUSBInterfaceInterfaceID300 CFUUIDGetConstantUUIDWithBytes(NULL, 	\
-	0xBC, 0xEA, 0xAD, 0xDC, 0x88, 0x4D, 0x4F, 0x27,							\
-	0x83, 0x40, 0x36, 0xD6, 0x9F, 0xAB, 0x90, 0xF6)
-
 
+#define kIOUSBInterfaceInterfaceID300 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0xBC, 0xEA, 0xAD, 0xDC, 0x88, 0x4D, 0x4F, 0x27, \
+                                                                     0x83, 0x40, 0x36, 0xD6, 0x9F, 0xAB, 0x90, 0xF6)
+
+// 56301DF2-72DE-404B-91ED-ED30BF705121
+/*!
+   @defined kIOUSBInterfaceInterfaceID398
+   @discussion This UUID constant is used to obtain an interface interface corresponding to
+   an IOUSBInterface user client in the kernel. The type of this device interface is
+   IOUSBInterfaceInterface398. This device interface is obtained after the device interface
+   for the service itself has been obtained.
+ */
 
+#define kIOUSBInterfaceInterfaceID398 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                     0x56, 0x30, 0x1D, 0xF2, 0x72, 0xDE, 0x40, 0x4B, \
+                                                                     0x91, 0xED, 0xED, 0x30, 0xBF, 0x70, 0x51, 0x21)
+
+// 2A415A15-1A7B-4B5B-869C-694FEE0C6C6B
+/*!
+   @defined kIOUSBInterfaceInterfaceID400
+   @discussion This UUID constant is used to obtain an interface interface corresponding to
+   an IOUSBInterface user client in the kernel. The type of this device interface is
+   IOUSBInterfaceInterface400. This device interface is obtained after the device interface
+   for the service itself has been obtained.
+ */
 
+#define kIOUSBInterfaceInterfaceID400 CFUUIDGetConstantUUIDWithBytes(NULL,                                           \
+                                                                    0x2A, 0x41, 0x5A, 0x15, 0x1A, 0x7B, 0x4B, 0x5B,  \
+                                                                    0x86, 0x9C, 0x69, 0x4F, 0xEE, 0x0C, 0x6C, 0x6B)
 
 // 6C0D38C3-B093-4EA7-809B-09FB5DDDAC16
 /*!
  @defined kIOUSBInterfaceInterfaceID500
- @discussion This UUID constant is used to obtain a device interface corresponding to
+ @discussion This UUID constant is used to obtain an interface interface corresponding to
  an IOUSBInterface user client in the kernel. The type of this device interface is
  IOUSBInterfaceInterface500. This device interface is obtained after the device interface
  for the service itself has been obtained.
- 
+
  <b>Note:</b> The IOUSBInterfaceInterface500 is returned only by version 5.0.0 or above of
  the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.7.3.  If your software
  is running on a version of Mac OS X prior to 10.7.3 you will need to use the UUID kIOUSBInterfaceInterfaceID,
  kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, kIOUSBInterfaceInterfaceID190, kIOUSBInterfaceInterfaceID192,
  kIOUSBInterfaceInterfaceID197, kIOUSBInterfaceInterfaceID220, kIOUSBInterfaceInterfaceID245, or kIOUSBInterfaceInterfaceID300 and you will not have access to some functions.
- 
+
  Example:
  <pre>
  @textblock
- IOCFPluginInterface             **iodev; 	// obtained earlier
- 
+ IOCFPluginInterface             **iodev;     // obtained earlier
+
  IOUSBInterfaceInterface500      **intf;     // fetching this now
  IOReturn                        err;
- 
+
  err = (*iodev)->QueryInterface(iodev,
  CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID500),
  (LPVoid)&intf);
@@ -849,8 +762,8 @@
  </pre>
  */
 #define kIOUSBInterfaceInterfaceID500 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault, \
-	0x6C, 0x0D, 0x38, 0xC3, 0xB0, 0x93, 0x4E, 0xA7, 											\
-	0x80, 0x9B, 0x09, 0xFB, 0x5D, 0xDD, 0xAC, 0x16)
+0x6C, 0x0D, 0x38, 0xC3, 0xB0, 0x93, 0x4E, 0xA7,                                             \
+0x80, 0x9B, 0x09, 0xFB, 0x5D, 0xDD, 0xAC, 0x16)
 
 
 
@@ -859,25 +772,25 @@
 // 6AE44D3F-EB45-487F-8E8E-B93B99F8EA9E
 /*!
  @defined kIOUSBInterfaceInterfaceID550
- @discussion This UUID constant is used to obtain a device interface corresponding to
+ @discussion This UUID constant is used to obtain an interface interface corresponding to
  an IOUSBInterface user client in the kernel. The type of this device interface is
  kIOUSBInterfaceInterfaceID550. This device interface is obtained after the device interface
  for the service itself has been obtained.
- 
+
  <b>Note:</b> The kIOUSBInterfaceInterfaceID550 is returned only by version 5.5.0 or above of
  the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.7.3.  If your software
  is running on a version of Mac OS X prior to 10.8.x you will need to use the UUID kIOUSBInterfaceInterfaceID,
  kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, kIOUSBInterfaceInterfaceID190, kIOUSBInterfaceInterfaceID192,
  kIOUSBInterfaceInterfaceID197, kIOUSBInterfaceInterfaceID220, kIOUSBInterfaceInterfaceID245, kIOUSBInterfaceInterfaceID300, or kIOUSBInterfaceInterfaceID500 and you will not have access to some functions.
- 
+
  Example:
  <pre>
  @textblock
- IOCFPluginInterface             **iodev; 	// obtained earlier
- 
+ IOCFPluginInterface             **iodev;     // obtained earlier
+
  IOUSBInterfaceInterface550      **intf;     // fetching this now
  IOReturn                        err;
- 
+
  err = (*iodev)->QueryInterface(iodev,
  CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID550),
  (LPVoid)&intf);
@@ -885,8 +798,8 @@
  </pre>
  */
 #define kIOUSBInterfaceInterfaceID550 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault, \
-    0x6A, 0xE4, 0x4D, 0x3F, 0xEB, 0x45, 0x48, 0x7F, 											\
-    0x8E, 0x8E, 0xB9, 0x3B, 0x99, 0xF8, 0xEA, 0x9E)
+0x6A, 0xE4, 0x4D, 0x3F, 0xEB, 0x45, 0x48, 0x7F,                                             \
+0x8E, 0x8E, 0xB9, 0x3B, 0x99, 0xF8, 0xEA, 0x9E)
 
 
 
@@ -895,26 +808,26 @@
 // 08151A89-8081-4087-8F9E-0AFEDFDB5D9F
 /*!
  @defined kIOUSBInterfaceInterfaceID650
- @discussion This UUID constant is used to obtain a device interface corresponding to
+ @discussion This UUID constant is used to obtain an interface interface corresponding to
  an IOUSBInterface user client in the kernel. The type of this device interface is
  kIOUSBInterfaceInterfaceID650. This device interface is obtained after the device interface
  for the service itself has been obtained.
- 
+
  <b>Note:</b> The kIOUSBInterfaceInterfaceID650 is returned only by version 650.4.0 or above of
  the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.9.  If your software
  is running on a version of Mac OS X prior to 10.9 you will need to use the UUID kIOUSBInterfaceInterfaceID,
  kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, kIOUSBInterfaceInterfaceID190, kIOUSBInterfaceInterfaceID192,
- kIOUSBInterfaceInterfaceID197, kIOUSBInterfaceInterfaceID220, kIOUSBInterfaceInterfaceID245, kIOUSBInterfaceInterfaceID300, 
+ kIOUSBInterfaceInterfaceID197, kIOUSBInterfaceInterfaceID220, kIOUSBInterfaceInterfaceID245, kIOUSBInterfaceInterfaceID300,
  kIOUSBInterfaceInterfaceID500 or kIOUSBInterfaceInterfaceID550 and you will not have access to some functions.
- 
+
  Example:
  <pre>
  @textblock
- IOCFPluginInterface             **iodev; 	// obtained earlier
- 
+ IOCFPluginInterface             **iodev;     // obtained earlier
+
  IOUSBInterfaceInterface650      **intf;     // fetching this now
  IOReturn                        err;
- 
+
  err = (*iodev)->QueryInterface(iodev,
  CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID650),
  (LPVoid)&intf);
@@ -922,8 +835,8 @@
  </pre>
  */
 #define kIOUSBInterfaceInterfaceID650 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault, \
-    0x08, 0x15, 0x1A, 0x89, 0x80, 0x81, 0x40, 0x87, 											\
-    0x8F, 0x9E, 0x0A, 0xFE, 0xDF, 0xDB, 0x5D, 0x9F)
+0x08, 0x15, 0x1A, 0x89, 0x80, 0x81, 0x40, 0x87,                                             \
+0x8F, 0x9E, 0x0A, 0xFE, 0xDF, 0xDB, 0x5D, 0x9F)
 
 
 
@@ -936,22 +849,22 @@
  an IOUSBInterface user client in the kernel. The type of this device interface is
  kIOUSBInterfaceInterfaceID700. This device interface is obtained after the device interface
  for the service itself has been obtained.
- 
+
  <b>Note:</b> The kIOUSBInterfaceInterfaceID700 is returned only by version 700.4.0 or above of
  the IOUSBFamily. This version of IOUSBFamily shipped with Mac OS X version 10.10.  If your software
  is running on a version of Mac OS X prior to 10.10 you will need to use the UUID kIOUSBInterfaceInterfaceID,
  kIOUSBInterfaceInterfaceID182, kIOUSBInterfaceInterfaceID183, kIOUSBInterfaceInterfaceID190, kIOUSBInterfaceInterfaceID192,
  kIOUSBInterfaceInterfaceID197, kIOUSBInterfaceInterfaceID220, kIOUSBInterfaceInterfaceID245, kIOUSBInterfaceInterfaceID300,
  kIOUSBInterfaceInterfaceID500, kIOUSBInterfaceInterfaceID550 or kIOUSBInterfaceInterfaceID650, and you will not have access to some functions.
- 
+
  Example:
  <pre>
  @textblock
- IOCFPluginInterface             **iodev; 	// obtained earlier
- 
+ IOCFPluginInterface             **iodev;     // obtained earlier
+
  IOUSBInterfaceInterface700      **intf;     // fetching this now
  IOReturn                        err;
- 
+
  err = (*iodev)->QueryInterface(iodev,
  CFUUIDGetUUIDBytes(kIOUSBInterfaceInterfaceID700),
  (LPVoid)&intf);
@@ -981,7 +894,7 @@
  Example:
  <pre>
  @textblock
- IOCFPluginInterface             **iodev; 	// obtained earlier
+ IOCFPluginInterface             **iodev;     // obtained earlier
 
  IOUSBInterfaceInterface800      **intf;     // fetching this now
  IOReturn                        err;
@@ -1027,502 +940,917 @@
  </pre>
  */
 
-#define kIOUSBInterfaceInterfaceID942 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault, \
-0x87, 0x52, 0x66, 0x3B, 0xC0, 0x7B, 0x4B, 0xAE,                                                 \
-0x95, 0x84, 0x22, 0x03, 0x2F, 0xAB, 0x9C, 0x5A)
-
-
-
-// The undecorated interface ID is the oldest version
-#define kIOUSBInterfaceInterfaceID kIOUSBInterfaceInterfaceID100
-
-
-
-
+#define kIOUSBInterfaceInterfaceID942 CFUUIDGetConstantUUIDWithBytes(kCFAllocatorSystemDefault,                         \
+                                                                     0x87, 0x52, 0x66, 0x3B, 0xC0, 0x7B, 0x4B, 0xAE,    \
+                                                                     0x95, 0x84, 0x22, 0x03, 0x2F, 0xAB, 0x9C, 0x5A)
 
 /*!
- @interface IOUSBDeviceInterface
- @abstract   The object you use to access USB devices from user space, returned by all versions of the IOUSBFamily
- currently shipping.
- @discussion The functions listed here will work with any version of the IOUSBDeviceInterface, including
- the one shipped with Mac OS X version 10.0. 
+   @interface IOUSBDeviceInterface
+   @abstract   The object you use to access USB devices from user space, returned by all versions of the IOUSBFamily
+        currently shipping.
+   @discussion The functions listed here will work with any version of the IOUSBDeviceInterface, including
+        the one shipped with Mac OS X version 10.0.
  */
 
-typedef struct IOUSBDeviceStruct {
+typedef struct IOUSBDeviceStruct100
+{
     IUNKNOWN_C_GUTS;
-    
+
     /*!
-    @function CreateDeviceAsyncEventSource
-    @abstract   Creates a run loop source for delivery of all asynchronous notifications on this device.
-    @discussion The Mac OS X kernel does not spawn a thread to callback to the client. Instead it delivers 
-                completion notifications (see @link //apple_ref/C/instm/IOUSBInterfaceInterface/CreateInterfaceAsyncPort/ CreateInterfaceAsyncPort @/link). This routine 
-                wraps that port with the appropriate routing code so that the completion notifications can be 
+       @function CreateDeviceAsyncEventSource
+       @abstract   Creates a run loop source for delivery of all asynchronous notifications on this device.
+       @discussion The Mac OS X kernel does not spawn a thread to callback to the client. Instead it delivers
+                completion notifications (see @link //apple_ref/C/instm/IOUSBInterfaceInterface/CreateInterfaceAsyncPort/ CreateInterfaceAsyncPort @/link). This routine
+                wraps that port with the appropriate routing code so that the completion notifications can be
                 automatically routed through the client's CFRunLoop.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      source Pointer to a CFRunLoopSourceRef to return the newly created run loop event source.
-    @result     Returns kIOReturnSuccess if successful or a kern_return_t if unsuccessful.
-	*/
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      source Pointer to a CFRunLoopSourceRef to return the newly created run loop event source.
+       @result     Returns kIOReturnSuccess if successful or a kern_return_t if unsuccessful.
+     */
+
+    IOReturn (* CreateDeviceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
 
-    IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    
     /*!
-    @function GetDeviceAsyncEventSource
-    @abstract   Returns the CFRunLoopSourceRef for this IOService instance.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @result     Returns the run loop source if one has been created, 0 otherwise.
-	*/
+       @function GetDeviceAsyncEventSource
+       @abstract   Returns the CFRunLoopSourceRef for this IOService instance.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @result     Returns the run loop source if one has been created, 0 otherwise.
+     */
+
+    CFRunLoopSourceRef (* GetDeviceAsyncEventSource)(void* self);
 
-    CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
-    
     /*!
-    @function CreateDeviceAsyncPort
-    @abstract   Creates and registers a mach_port_t for asynchronous communications.
-    @discussion The Mac OS X kernel does not spawn a thread to callback to the client. Instead it delivers 
-                completion notifications on this mach port. After receiving a message on this port the 
-                client is obliged to call the IOKitLib.h IODispatchCalloutFromMessage() function for 
+       @function CreateDeviceAsyncPort
+       @abstract   Creates and registers a mach_port_t for asynchronous communications.
+       @discussion The Mac OS X kernel does not spawn a thread to callback to the client. Instead it delivers
+                completion notifications on this mach port. After receiving a message on this port the
+                client is obliged to call the IOKitLib.h IODispatchCalloutFromMessage() function for
                 decoding the notification message.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      port Pointer to a mach_port_t to return the newly created port.
-    @result     Returns kIOReturnSuccess if successful or a kern_return_t if unsuccessful.
-	*/
-
-    IOReturn (*CreateDeviceAsyncPort)(void *self, mach_port_t *port); 
-    
-    /*!
-    @function GetDeviceAsyncPort
-    @abstract   Returns the mach_port_t port for this IOService instance.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @result     Returns the port if one exists, 0 otherwise.
-	*/
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      port Pointer to a mach_port_t to return the newly created port.
+       @result     Returns kIOReturnSuccess if successful or a kern_return_t if unsuccessful.
+     */
+
+    IOReturn (* CreateDeviceAsyncPort)(void* self, mach_port_t* port);
+
+    /*!
+       @function GetDeviceAsyncPort
+       @abstract   Returns the mach_port_t port for this IOService instance.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @result     Returns the port if one exists, 0 otherwise.
+     */
+
+    mach_port_t (* GetDeviceAsyncPort)(void* self);
 
-    mach_port_t (*GetDeviceAsyncPort)(void *self);
-    
     /*!
-    @function USBDeviceOpen
-    @abstract   Opens the IOUSBDevice for exclusive access.
-    @discussion Before the client can issue commands that change the state of the device, it 
-                must have succeeded in opening the device. This establishes an exclusive link 
+       @function USBDeviceOpen
+       @abstract   Opens the IOUSBDevice for exclusive access.
+       @discussion Before the client can issue commands that change the state of the device, it
+                must have succeeded in opening the device. This establishes an exclusive link
                 between the client's task and the actual device.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @result     Returns kIOReturnExclusiveAccess if some other task has the device opened already,
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @result     Returns kIOReturnExclusiveAccess if some other task has the device opened already,
                 kIOReturnError if the connection with the kernel cannot be established or kIOReturnSuccess if successful.
-	*/
+     */
+
+    IOReturn (* USBDeviceOpen)(void* self);
 
-    IOReturn (*USBDeviceOpen)(void *self);
-    
     /*!
-    @function USBDeviceClose
-    @abstract   Closes the task's connection to the IOUSBDevice.
-    @discussion Releases the client's exclusive access to the IOUSBDevice.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @result     Returns kIOReturnSuccess if successful, some other mach error if the connection is no longer valid.
-	*/
+       @function USBDeviceClose
+       @abstract   Closes the task's connection to the IOUSBDevice.
+       @discussion Releases the client's exclusive access to the IOUSBDevice.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @result     Returns kIOReturnSuccess if successful, some other mach error if the connection is no longer valid.
+     */
+
+    IOReturn (* USBDeviceClose)(void* self);
 
-    IOReturn (*USBDeviceClose)(void *self);
-    
     /*!
-    @function GetDeviceClass
-    @abstract   Returns the USB Class (bDeviceClass) of the device.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      devClass Pointer to UInt8 to hold the device Class.
-    @result      Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetDeviceClass
+       @abstract   Returns the USB Class (bDeviceClass) of the device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      devClass Pointer to UInt8 to hold the device Class.
+       @result      Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDeviceClass)(void* self, UInt8* devClass);
 
-    IOReturn (*GetDeviceClass)(void *self, UInt8 *devClass);
-    
     /*!
-    @function GetDeviceSubClass
-    @abstract   Returns the USB Subclass (bDeviceSubClass) of the device.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      devSubClass Pointer to UInt8 to hold the device Subclass.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetDeviceSubClass
+       @abstract   Returns the USB Subclass (bDeviceSubClass) of the device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      devSubClass Pointer to UInt8 to hold the device Subclass.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDeviceSubClass)(void* self, UInt8* devSubClass);
 
-    IOReturn (*GetDeviceSubClass)(void *self, UInt8 *devSubClass);
-    
     /*!
-    @function GetDeviceProtocol
-    @abstract   Returns the USB Protocol (bDeviceProtocol) of the interface.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      devProtocol Pointer to UInt8 to hold the device Protocol.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetDeviceProtocol
+       @abstract   Returns the USB Protocol (bDeviceProtocol) of the interface.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      devProtocol Pointer to UInt8 to hold the device Protocol.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDeviceProtocol)(void* self, UInt8* devProtocol);
 
-    IOReturn (*GetDeviceProtocol)(void *self, UInt8 *devProtocol);
-    
     /*!
-    @function GetDeviceVendor
-    @abstract   Returns the USB Vendor ID (idVendor) of the device.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      devVendor   Pointer to UInt16 to hold the vendorID.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetDeviceVendor
+       @abstract   Returns the USB Vendor ID (idVendor) of the device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      devVendor   Pointer to UInt16 to hold the vendorID.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
 
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    
     /*!
-    @function GetDeviceProduct
-    @abstract    Returns the USB Product ID (idProduct) of the device.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      devProduct  Pointer to UInt16 to hold the ProductID.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetDeviceProduct
+       @abstract    Returns the USB Product ID (idProduct) of the device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      devProduct  Pointer to UInt16 to hold the ProductID.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
 
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    
     /*!
-    @function GetDeviceReleaseNumber
-    @abstract   Returns the Device Release Number (bcdDevice) of the device.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      devRelNum   Pointer to UInt16 to hold the Device Release Number.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetDeviceReleaseNumber
+       @abstract   Returns the Device Release Number (bcdDevice) of the device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      devRelNum   Pointer to UInt16 to hold the Device Release Number.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
 
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    
     /*!
-    @function GetDeviceAddress
-    @abstract   Returns the address of the device on its bus.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      addr    Pointer to USBDeviceAddress to hold the result.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetDeviceAddress
+       @abstract   Returns the address of the device on its bus.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      addr    Pointer to USBDeviceAddress to hold the result.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDeviceAddress)(void* self, USBDeviceAddress* addr);
 
-    IOReturn (*GetDeviceAddress)(void *self, USBDeviceAddress *addr);
-    
     /*!
-    @function GetDeviceBusPowerAvailable
-    @abstract   Returns the power available to the device.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      powerAvailable Pointer to UInt32 to hold the power available (in 2 mA increments).
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetDeviceBusPowerAvailable
+       @abstract   Returns the power available to the device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      powerAvailable Pointer to UInt32 to hold the power available (in 2 mA increments).
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDeviceBusPowerAvailable)(void* self, UInt32* powerAvailable);
 
-    IOReturn (*GetDeviceBusPowerAvailable)(void *self, UInt32 *powerAvailable);
-    
     /*!
-	 @function GetDeviceSpeed
-	 @abstract   Returns the speed of the device.
-	 @discussion The device does not have to be open to use this function.
-	 @param      self Pointer to the IOUSBDeviceInterface.
-	 @param      devSpeed Pointer to UInt8 to hold the speed (kUSBDeviceSpeedLow, kUSBDeviceSpeedFull, kUSBDeviceSpeedHigh, or kUSBDeviceSpeedSuper).
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-    IOReturn (*GetDeviceSpeed)(void *self, UInt8 *devSpeed);
-    
+       @function GetDeviceSpeed
+       @abstract   Returns the speed of the device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      devSpeed Pointer to UInt8 to hold the speed (kUSBDeviceSpeedLow, kUSBDeviceSpeedFull, kUSBDeviceSpeedHigh, or kUSBDeviceSpeedSuper).
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDeviceSpeed)(void* self, UInt8* devSpeed);
+
     /*!
-    @function GetNumberOfConfigurations
-    @abstract   Returns the number of supported configurations in this device.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      numConfig Pointer to UInt8 to hold the number of configurations.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetNumberOfConfigurations
+       @abstract   Returns the number of supported configurations in this device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      numConfig Pointer to UInt8 to hold the number of configurations.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetNumberOfConfigurations)(void* self, UInt8* numConfig);
 
-    IOReturn (*GetNumberOfConfigurations)(void *self, UInt8 *numConfig);
-    
     /*!
-    @function GetLocationID
-    @abstract   Returns the location ID.
-    @discussion The location ID is a 32 bit number which is unique among all USB devices in the system, and 
-                which will not change on a system reboot unless the topology of the bus itself changes. The 
+       @function GetLocationID
+       @abstract   Returns the location ID.
+       @discussion The location ID is a 32 bit number which is unique among all USB devices in the system, and
+                which will not change on a system reboot unless the topology of the bus itself changes. The
                 device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      locationID Pointer to UInt32 to hold the location ID.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      locationID Pointer to UInt32 to hold the location ID.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
 
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    
     /*!
-    @function GetConfigurationDescriptorPtr
-    @abstract   Returns a pointer to a configuration descriptor for a given index.
-    @discussion Note that this will point to the data as received from the USB bus and hence will be in USB bus 
+       @function GetConfigurationDescriptorPtr
+       @abstract   Returns a pointer to a configuration descriptor for a given index.
+       @discussion Note that this will point to the data as received from the USB bus and hence will be in USB bus
                 order (i.e. little endian).  The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      configIndex The index (zero based) of the desired config descriptor.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      configIndex The index (zero based) of the desired config descriptor.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetConfigurationDescriptorPtr)(void* self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr* desc);
 
-    IOReturn (*GetConfigurationDescriptorPtr)(void *self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr *desc);
-    
     /*!
-    @function GetConfiguration
-    @abstract   Returns the currently selected configuration in the device.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      configNum Pointer to UInt8 to hold the configuration value.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetConfiguration
+       @abstract   Returns the currently selected configuration in the device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      configNum Pointer to UInt8 to hold the configuration value.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetConfiguration)(void* self, UInt8* configNum);
 
-    IOReturn (*GetConfiguration)(void *self, UInt8 *configNum);
-    
     /*!
-    @function SetConfiguration
-    @abstract   Sets the configuration in the device.
-    @discussion Note that setting the configuration causes any existing IOUSBInterface objects attached to the 
-                IOUSBDevice to be destroyed, and all of the interfaces in the new configuration to be instantiated 
+       @function SetConfiguration
+       @abstract   Sets the configuration in the device.
+       @discussion Note that setting the configuration causes any existing IOUSBInterface objects attached to the
+                IOUSBDevice to be destroyed, and all of the interfaces in the new configuration to be instantiated
                 as new IOUSBInterface objects.  The device must be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      configNum The value of the desired configuration (from IOUSBConfigurationDescriptor.bConfigurationValue).
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, 
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      configNum The value of the desired configuration (from IOUSBConfigurationDescriptor.bConfigurationValue).
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the device is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* SetConfiguration)(void* self, UInt8 configNum);
 
-    IOReturn (*SetConfiguration)(void *self, UInt8 configNum);
-    
     /*!
-    @function GetBusFrameNumber
-    @abstract   Gets the current frame number of the bus to which the device is attached.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      frame Pointer to UInt64 to hold the frame number.
-    @param      atTime Pointer to a returned AbsoluteTime, which is the system time ("wall time") when the frame number register was read. This
-				system time could be the time at the beginning, middle, or end of the given frame.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetBusFrameNumber
+       @abstract   Gets the current frame number of the bus to which the device is attached.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      frame Pointer to UInt64 to hold the frame number.
+       @param      atTime Pointer to a returned AbsoluteTime, which is the system time ("wall time") when the frame number register was read. This
+                                system time could be the time at the beginning, middle, or end of the given frame.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
 
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    
     /*!
-    @function ResetDevice
-    @abstract   Tells the IOUSBFamily to issue a reset to the device.
-    @discussion It will not reenumerate the device, which means that the cached device descriptor values will not 
+       @function ResetDevice
+       @abstract   Tells the IOUSBFamily to issue a reset to the device.
+       @discussion It will not reenumerate the device, which means that the cached device descriptor values will not
                 be updated after the reset. (If you want the IOUSBFamily to reload the cached values, use the call
-                USBDeviceReEnumerate). Prior to version 1.8.5 of the IOUSBFamily, this call also sent a message to 
-                all clients of the IOUSBDevice (IOUSBInterfaces and their drivers).  The device must be open to use 
-                this function.  
-                
+                USBDeviceReEnumerate). Prior to version 1.8.5 of the IOUSBFamily, this call also sent a message to
+                all clients of the IOUSBDevice (IOUSBInterfaces and their drivers).  The device must be open to use
+                this function.
+
                 This behavior was eliminated in version 1.8.5 of the IOUSBFamily.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the device is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* ResetDevice)(void* self);
 
-    IOReturn (*ResetDevice)(void *self);
-    
     /*!
-    @function DeviceRequest
-    @abstract   Sends a USB request on the default control pipe.
-    @discussion The device must be open to issue this call. Care should be taken when issuing a device request which
-                changes the state of the device. Use the API, for example, to change the configuration of the device 
-                or to select an alternate setting on an interface.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      req Pointer to an IOUSBDevRequest containing the request.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-				kIOReturnAborted if the thread is interrupted before the call completes, 
+       @function DeviceRequest
+       @abstract   Sends a USB request on the default control pipe.
+       @discussion The device does not have to be open to use this function, but standard requests that change the state of the device
+                   may require that the device is opened first.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      req Pointer to an IOUSBDevRequest containing the request.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                                kIOReturnAborted if the thread is interrupted before the call completes,
                 or kIOReturnNotOpen if the device is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* DeviceRequest)(void* self, IOUSBDevRequest* req);
 
-    IOReturn (*DeviceRequest)(void *self, IOUSBDevRequest *req);
-    
     /*!
-    @function DeviceRequestAsync
-    @abstract   Sends an asynchronous USB request on the default control pipe.
-    @discussion The device must be open to issue this command. Care should be taken when issuing a device request which 
-                changes the state of the device. Use the API, for example, to change the configuration of the device or 
-                to select an alternate setting on an interface.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      req Pointer to an IOUSBDevRequest containing the request.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually transferred.  
-	 			A message addressed to this callback is posted to the Async port upon completion.
-    @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-                kIOReturnNotOpen if the device is not open for exclusive access, or kIOUSBNoAsyncPortErr if no Async 
+       @function DeviceRequestAsync
+       @abstract   Sends an asynchronous USB request on the default control pipe.
+       @discussion The device does not have to be open to use this function, but standard requests that change the state of the device
+                   may require that the device is opened first.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      req Pointer to an IOUSBDevRequest containing the request.
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually transferred.  A message addressed to this callback is posted to the Async port upon completion.
+       @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                kIOReturnNotOpen if the device is not open for exclusive access, or kIOUSBNoAsyncPortErr if no Async
                 port has been created for this interface.
-	*/
+     */
+
+    IOReturn (* DeviceRequestAsync)(void* self, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
 
-    IOReturn (*DeviceRequestAsync)(void *self, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    
     /*!
-    @function CreateInterfaceIterator
-    @abstract   Creates an iterator to iterate over some or all of the interfaces of a device.
-    @discussion The device does not have to be open to use this function.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      req Pointer an IOUSBFindInterfaceRequest structure describing the desired interfaces.
-    @param      iter Pointer to a an io_iterator_t to contain the new iterator.
-    @result     Returns kIOReturnSuccess if successful or kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function CreateInterfaceIterator
+       @abstract   Creates an iterator to iterate over some or all of the interfaces of a device.
+       @discussion The device does not have to be open to use this function.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      req Pointer an IOUSBFindInterfaceRequest structure describing the desired interfaces.
+       @param      iter Pointer to a an io_iterator_t to contain the new iterator.
+       @result     Returns kIOReturnSuccess if successful or kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
-    IOReturn (*CreateInterfaceIterator)(void *self, IOUSBFindInterfaceRequest *req, io_iterator_t *iter);
-    
-} IOUSBDeviceInterface;
+    IOReturn (* CreateInterfaceIterator)(void* self, IOUSBFindInterfaceRequest* req, io_iterator_t* iter);
+
+} IOUSBDeviceInterface100;
 
-	/*!
-    @interface IOUSBDeviceInterface182
-    @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version
-                1.8.2 and above.
-    @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface and
-                some new functions that are available on Mac OS X version 10.0.4 and later.
-    @super IOUSBDeviceInterface
-	*/
+/*!
+   @interface IOUSBDeviceInterface182
+   @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version
+        1.8.2 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface and
+        some new functions that are available on Mac OS X version 10.0.4 and later.
+   @super IOUSBDeviceInterface
+ */
 
-typedef struct IOUSBDeviceStruct182 {
+typedef struct IOUSBDeviceStruct182
+{
     IUNKNOWN_C_GUTS;
-    IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
-    IOReturn (*CreateDeviceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetDeviceAsyncPort)(void *self);
-    IOReturn (*USBDeviceOpen)(void *self);
-    IOReturn (*USBDeviceClose)(void *self);
-    IOReturn (*GetDeviceClass)(void *self, UInt8 *devClass);
-    IOReturn (*GetDeviceSubClass)(void *self, UInt8 *devSubClass);
-    IOReturn (*GetDeviceProtocol)(void *self, UInt8 *devProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetDeviceAddress)(void *self, USBDeviceAddress *addr);
-    IOReturn (*GetDeviceBusPowerAvailable)(void *self, UInt32 *powerAvailable);
-    IOReturn (*GetDeviceSpeed)(void *self, UInt8 *devSpeed);
-    IOReturn (*GetNumberOfConfigurations)(void *self, UInt8 *numConfig);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetConfigurationDescriptorPtr)(void *self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr *desc);
-    IOReturn (*GetConfiguration)(void *self, UInt8 *configNum);
-    IOReturn (*SetConfiguration)(void *self, UInt8 configNum);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ResetDevice)(void *self);
-    IOReturn (*DeviceRequest)(void *self, IOUSBDevRequest *req);
-    IOReturn (*DeviceRequestAsync)(void *self, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*CreateInterfaceIterator)(void *self, IOUSBFindInterfaceRequest *req, io_iterator_t *iter);
-    
-    /*!
-    @function USBDeviceOpenSeize
-    @abstract  Opens the IOUSBDevice for exclusive access.
-    @discussion This function opens the IOUSBDevice for exclusive access. If another client 
-                has the device opened, an attempt is made to get that client to close it before 
-                returning.  Before the client can issue commands that change the state of the device, 
-                it must have succeeded in opening the device. This establishes an exclusive 
+    IOReturn (* CreateDeviceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetDeviceAsyncEventSource)(void* self);
+    IOReturn (* CreateDeviceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetDeviceAsyncPort)(void* self);
+    IOReturn (* USBDeviceOpen)(void* self);
+    IOReturn (* USBDeviceClose)(void* self);
+    IOReturn (* GetDeviceClass)(void* self, UInt8* devClass);
+    IOReturn (* GetDeviceSubClass)(void* self, UInt8* devSubClass);
+    IOReturn (* GetDeviceProtocol)(void* self, UInt8* devProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetDeviceAddress)(void* self, USBDeviceAddress* addr);
+    IOReturn (* GetDeviceBusPowerAvailable)(void* self, UInt32* powerAvailable);
+    IOReturn (* GetDeviceSpeed)(void* self, UInt8* devSpeed);
+    IOReturn (* GetNumberOfConfigurations)(void* self, UInt8* numConfig);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetConfigurationDescriptorPtr)(void* self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr* desc);
+    IOReturn (* GetConfiguration)(void* self, UInt8* configNum);
+    IOReturn (* SetConfiguration)(void* self, UInt8 configNum);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ResetDevice)(void* self);
+    IOReturn (* DeviceRequest)(void* self, IOUSBDevRequest* req);
+    IOReturn (* DeviceRequestAsync)(void* self, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* CreateInterfaceIterator)(void* self, IOUSBFindInterfaceRequest* req, io_iterator_t* iter);
+
+    /*!
+       @function USBDeviceOpenSeize
+       @abstract  Opens the IOUSBDevice for exclusive access.
+       @discussion This function opens the IOUSBDevice for exclusive access. If another client
+                has the device opened, an attempt is made to get that client to close it before
+                returning.  Before the client can issue commands that change the state of the device,
+                it must have succeeded in opening the device. This establishes an exclusive
                 link between the client's task and the actual device.
-    @availability This function is only available with IOUSBDeviceInterface182 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @result     Returns kIOReturnExclusiveAccess if some other task has the device opened already and refuses
+       @availability This function is only available with IOUSBDeviceInterface182 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @result     Returns kIOReturnExclusiveAccess if some other task has the device opened already and refuses
                 to close it, kIOReturnError if the connection with the kernel can not be established or kIOReturnSuccess if successful.
-	*/
+     */
+
+    IOReturn (* USBDeviceOpenSeize)(void* self);
 
-    IOReturn (*USBDeviceOpenSeize)(void *self);
-    
     /*!
-    @function DeviceRequestTO
-    @abstract   Sends a USB request on the default control pipe.
-    @discussion This function sends a USB request on the default control pipe. The IOUSBDevRequestTO structure 
-                allows the client to specify timeout values for this request.  The device must be open to issue this command. 
-                Care should be taken when issuing a device request which changes the state of the device. Use the 
-                API, for example, to change the configuration of the device or to select an alternate setting on 
-                an interface.
-    @availability This function is only available with IOUSBDeviceInterface182 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      req Pointer to an IOUSBDevRequestTO containing the request.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-				kIOReturnAborted if the thread is interrupted before the call completes, 
+       @function DeviceRequestTO
+       @abstract   Sends a USB request on the default control pipe.
+       @discussion The device does not have to be open to use this function, but standard requests that change the state of the device may require that the device is opened first. This function sends a USB request on the default control pipe. The IOUSBDevRequestTO structure allows the client to specify timeout values for this request.
+
+       @availability This function is only available with IOUSBDeviceInterface182 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      req Pointer to an IOUSBDevRequestTO containing the request.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                                kIOReturnAborted if the thread is interrupted before the call completes,
                or kIOReturnNotOpen if the device is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* DeviceRequestTO)(void* self, IOUSBDevRequestTO* req);
 
-    IOReturn (*DeviceRequestTO)(void *self, IOUSBDevRequestTO *req);
-    
     /*!
-    @function DeviceRequestAsyncTO
-    @abstract   Sends an asynchronous USB request on the default control pipe.
-    @discussion This function sends an asynchronous USB request on the default control pipe.  The IOUSBDevRequestTO 
-                structure allows the client to specify timeout values for this request.  The device must be open to 
-                issue this command. Care should be taken when issuing a device request which changes the state of 
-                the device. Use the API, for example, to change the configuration of the device or to select an 
-                alternate setting on an interface.
-    @availability This function is only available with IOUSBDeviceInterface182 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      req Pointer to an IOUSBDevRequestTO containing the request.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually transferred
-	 			in the DeviceRequest.  A message addressed to this callback is posted to the 
+       @function DeviceRequestAsyncTO
+       @abstract   Sends an asynchronous USB request on the default control pipe.
+       @discussion The device does not have to be open to use this function, but standard requests that change the state of the device may require that the device is opened first. This function sends an asynchronous USB request on the default control pipe.  The IOUSBDevRequestTO structure allows the client to specify timeout values for this request.
+       @availability This function is only available with IOUSBDeviceInterface182 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      req Pointer to an IOUSBDevRequestTO containing the request.
+     @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually transferred
+     in the DeviceRequest. A message addressed to this callback is posted to the
                 Async port upon completion.
-    @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-                kIOReturnNotOpen if the device is not open for exclusive access, orkIOUSBNoAsyncPortErr if no Async 
+       @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                kIOReturnNotOpen if the device is not open for exclusive access, orkIOUSBNoAsyncPortErr if no Async
                 port has been created for this interface.
-	*/
+     */
+
+    IOReturn (* DeviceRequestAsyncTO)(void* self, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
 
-    IOReturn (*DeviceRequestAsyncTO)(void *self, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    
     /*!
-    @function USBDeviceSuspend
-    @abstract   Tells the USB Family to either suspend or resume the port to which a device is attached.
-    @discussion The device must be open to use this function.
-    @availability This function is only available with IOUSBDeviceInterface182 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      suspend TRUE to cause the port to be suspended, FALSE to cause it to be resumed.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @function USBDeviceSuspend
+       @abstract   Tells the USB Family to either suspend or resume the port to which a device is attached.
+       @discussion The device must be open to use this function.
+       @availability This function is only available with IOUSBDeviceInterface182 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      suspend TRUE to cause the port to be suspended, FALSE to cause it to be resumed.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the device is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* USBDeviceSuspend)(void* self, Boolean suspend);
 
-    IOReturn (*USBDeviceSuspend)(void *self, Boolean suspend);
-    
     /*!
-    @function USBDeviceAbortPipeZero
-    @abstract   Aborts a transaction on the default control pipe.
-    @discussion The device must be open to use this function.
-    @availability This function is only available with IOUSBDeviceInterface182 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @function USBDeviceAbortPipeZero
+       @abstract   Aborts a transaction on the default control pipe.
+       @discussion The device does not have to be open to use this function.
+       @availability This function is only available with IOUSBDeviceInterface182 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the device is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* USBDeviceAbortPipeZero)(void* self);
 
-    IOReturn (*USBDeviceAbortPipeZero)(void *self);
-    
     /*!
-    @function USBGetManufacturerStringIndex
-    @abstract   Returns the manufacturer string index in the device descriptor.
-    @discussion The device does not have to be open to use this function.
-    @availability This function is only available with IOUSBDeviceInterface182 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      msi Pointer to UInt8 to hold the string index.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function USBGetManufacturerStringIndex
+       @abstract   Returns the manufacturer string index in the device descriptor.
+       @discussion The device does not have to be open to use this function.
+       @availability This function is only available with IOUSBDeviceInterface182 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      msi Pointer to UInt8 to hold the string index.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* USBGetManufacturerStringIndex)(void* self, UInt8* msi);
 
-    IOReturn (*USBGetManufacturerStringIndex)(void *self, UInt8 *msi);
-    
     /*!
-    @function USBGetProductStringIndex
-    @abstract   Returns the product string index in the device descriptor.
-    @discussion The device does not have to be open to use this function.
-    @availability This function is only available with IOUSBDeviceInterface182 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      psi Pointer to UInt8 to hold the string index.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function USBGetProductStringIndex
+       @abstract   Returns the product string index in the device descriptor.
+       @discussion The device does not have to be open to use this function.
+       @availability This function is only available with IOUSBDeviceInterface182 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      psi Pointer to UInt8 to hold the string index.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* USBGetProductStringIndex)(void* self, UInt8* psi);
 
-    IOReturn (*USBGetProductStringIndex)(void *self, UInt8 *psi);
-    
     /*!
-    @function USBGetSerialNumberStringIndex
-    @abstract   Returns the serial number string index in the device descriptor.
-    @discussion The device does not have to be open to use this function.
-    @availability This function is only available with IOUSBDeviceInterface182 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      snsi Pointer to UInt8 to hold the string index.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function USBGetSerialNumberStringIndex
+       @abstract   Returns the serial number string index in the device descriptor.
+       @discussion The device does not have to be open to use this function.
+       @availability This function is only available with IOUSBDeviceInterface182 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      snsi Pointer to UInt8 to hold the string index.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* USBGetSerialNumberStringIndex)(void* self, UInt8* snsi);
 
-    IOReturn (*USBGetSerialNumberStringIndex)(void *self, UInt8 *snsi);
-    
 } IOUSBDeviceInterface182;
 
-	/*!
-    @interface IOUSBDeviceInterface187
-    @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version
-                10.8.7 and above.
-    @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
-                IOUSBDeviceInterface182, and some new functions that are available on Mac OS X version 10.1.2 and later.
-    @super IOUSBDeviceInterface182
-	*/
+/*!
+   @interface IOUSBDeviceInterface187
+   @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version
+        10.8.7 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
+        IOUSBDeviceInterface182, and some new functions that are available on Mac OS X version 10.1.2 and later.
+   @super IOUSBDeviceInterface182
+ */
+
+
+typedef struct IOUSBDeviceStruct187
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateDeviceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetDeviceAsyncEventSource)(void* self);
+    IOReturn (* CreateDeviceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetDeviceAsyncPort)(void* self);
+    IOReturn (* USBDeviceOpen)(void* self);
+    IOReturn (* USBDeviceClose)(void* self);
+    IOReturn (* GetDeviceClass)(void* self, UInt8* devClass);
+    IOReturn (* GetDeviceSubClass)(void* self, UInt8* devSubClass);
+    IOReturn (* GetDeviceProtocol)(void* self, UInt8* devProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetDeviceAddress)(void* self, USBDeviceAddress* addr);
+    IOReturn (* GetDeviceBusPowerAvailable)(void* self, UInt32* powerAvailable);
+    IOReturn (* GetDeviceSpeed)(void* self, UInt8* devSpeed);
+    IOReturn (* GetNumberOfConfigurations)(void* self, UInt8* numConfig);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetConfigurationDescriptorPtr)(void* self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr* desc);
+    IOReturn (* GetConfiguration)(void* self, UInt8* configNum);
+    IOReturn (* SetConfiguration)(void* self, UInt8 configNum);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ResetDevice)(void* self);
+    IOReturn (* DeviceRequest)(void* self, IOUSBDevRequest* req);
+    IOReturn (* DeviceRequestAsync)(void* self, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* CreateInterfaceIterator)(void* self, IOUSBFindInterfaceRequest* req, io_iterator_t* iter);
+    IOReturn (* USBDeviceOpenSeize)(void* self);
+    IOReturn (* DeviceRequestTO)(void* self, IOUSBDevRequestTO* req);
+    IOReturn (* DeviceRequestAsyncTO)(void* self, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* USBDeviceSuspend)(void* self, Boolean suspend);
+    IOReturn (* USBDeviceAbortPipeZero)(void* self);
+    IOReturn (* USBGetManufacturerStringIndex)(void* self, UInt8* msi);
+    IOReturn (* USBGetProductStringIndex)(void* self, UInt8* psi);
+    IOReturn (* USBGetSerialNumberStringIndex)(void* self, UInt8* snsi);
+
+    /*!
+     @function USBDeviceReEnumerate
+     @abstract   Tells the IOUSBFamily to reenumerate the device.
+     @discussion This function will send a terminate message to all clients of the IOUSBDevice (such as
+     IOUSBInterfaces and their drivers, as well as the current User Client), emulating an unplug
+     of the device. The IOUSBFamily will then enumerate the device as if it had just
+     been plugged in. This call should be used by clients wishing to take advantage
+     of the Device Firmware Update Class specification.  The device must be open to use this function, except when you are passing the kUSBReEnumerateCaptureDeviceBit or
+     kUSBReEnumerateReleaseDeviceBit options.  In those cases you either need to (1) have the "com.apple.vm.device-access" entitlement set and the IOUSBDevice needs to have successfully been authorized by
+     the IOKit's IOServiceAuthorize() APIs or (2) run with root privileges.
+     @availability This function is only available with IOUSBDeviceInterface187 and above.
+     @param      self Pointer to the IOUSBDeviceInterface.
+     @param      options A UInt32 with a bit mask of options.  See USB.h and the USBReEnumerateOptions enum.  If the kUSBReEnumerateCaptureDeviceBit is used
+     the client needs to either (1) have the "com.apple.vm.device-access" entitlement set and the IOUSBDevice needs to have successfully been authorized by
+     the IOKit's IOServiceAuthorize() APIs or (2) run with root privileges.  Using that bit will terminate any kernel drivers for all non-mass storage interfaces
+     attached to the device, as well as for any kernel driver that is attached to the device.  Specifying the kUSBReEnumerateReleaseDeviceBit will cause the IOUSBDevice to
+     be returned to the OS and the driver for that device to be reloaded.
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+     or kIOReturnNotOpen if the device is not open for exclusive access.
+     */
+
+    IOReturn (* USBDeviceReEnumerate)(void* self, UInt32 options);
+} IOUSBDeviceInterface187;
+
+/*!
+   @interface IOUSBDeviceInterface197
+   @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version
+        1.9.7 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
+        IOUSBDeviceInterface182, IOUSBDeviceInterface187, and some new functions that are available
+        on Mac OS X version 10.2.3 and later.
+   @super IOUSBDeviceInterface187
+ */
+
+
+typedef struct IOUSBDeviceStruct197
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateDeviceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetDeviceAsyncEventSource)(void* self);
+    IOReturn (* CreateDeviceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetDeviceAsyncPort)(void* self);
+    IOReturn (* USBDeviceOpen)(void* self);
+    IOReturn (* USBDeviceClose)(void* self);
+    IOReturn (* GetDeviceClass)(void* self, UInt8* devClass);
+    IOReturn (* GetDeviceSubClass)(void* self, UInt8* devSubClass);
+    IOReturn (* GetDeviceProtocol)(void* self, UInt8* devProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetDeviceAddress)(void* self, USBDeviceAddress* addr);
+    IOReturn (* GetDeviceBusPowerAvailable)(void* self, UInt32* powerAvailable);
+    IOReturn (* GetDeviceSpeed)(void* self, UInt8* devSpeed);
+    IOReturn (* GetNumberOfConfigurations)(void* self, UInt8* numConfig);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetConfigurationDescriptorPtr)(void* self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr* desc);
+    IOReturn (* GetConfiguration)(void* self, UInt8* configNum);
+    IOReturn (* SetConfiguration)(void* self, UInt8 configNum);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ResetDevice)(void* self);
+    IOReturn (* DeviceRequest)(void* self, IOUSBDevRequest* req);
+    IOReturn (* DeviceRequestAsync)(void* self, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* CreateInterfaceIterator)(void* self, IOUSBFindInterfaceRequest* req, io_iterator_t* iter);
+    IOReturn (* USBDeviceOpenSeize)(void* self);
+    IOReturn (* DeviceRequestTO)(void* self, IOUSBDevRequestTO* req);
+    IOReturn (* DeviceRequestAsyncTO)(void* self, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* USBDeviceSuspend)(void* self, Boolean suspend);
+    IOReturn (* USBDeviceAbortPipeZero)(void* self);
+    IOReturn (* USBGetManufacturerStringIndex)(void* self, UInt8* msi);
+    IOReturn (* USBGetProductStringIndex)(void* self, UInt8* psi);
+    IOReturn (* USBGetSerialNumberStringIndex)(void* self, UInt8* snsi);
+    IOReturn (* USBDeviceReEnumerate)(void* self, UInt32 options);
+
+    /*!
+       @function GetBusMicroFrameNumber
+       @abstract   Gets the current micro frame number of the bus to which the device is attached.
+       @discussion The device does not have to be open to use this function.
+       @availability This function is only available with IOUSBDeviceInterface197 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      microFrame Pointer to UInt64 to hold the microframe number.
+       @param      atTime Pointer to an AbsoluteTime, which should be within 1ms of the time when the bus
+                frame number was acquired.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+
+    /*!
+       @function GetIOUSBLibVersion
+       @abstract   Returns the version of the IOUSBLib and the version of the IOUSBFamily.
+       @discussion The device does not have to be open to use this function.
+       @availability This function is only available with IOUSBDeviceInterface197 and above.
+       @param      self Pointer to the IOUSBDeviceInterface.
+       @param      ioUSBLibVersion Pointer to a NumVersion structure that on return will contain the version of
+                the IOUSBLib.
+       @param      usbFamilyVersion Pointer to a NumVersion structure that on return will contain the version of
+                the IOUSBFamily.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+} IOUSBDeviceInterface197;
+
+
+/*!
+   @interface IOUSBDeviceInterface245
+   @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version
+   2.4.5 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
+   IOUSBDeviceInterface182, IOUSBDeviceInterface187, IOUSBDeviceInterface197, and some new functions that are available
+   on Mac OS X version 10.2.3 and later.
+   @super IOUSBDeviceInterface197
+ */
+
+
+typedef struct IOUSBDeviceStruct245
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateDeviceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetDeviceAsyncEventSource)(void* self);
+    IOReturn (* CreateDeviceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetDeviceAsyncPort)(void* self);
+    IOReturn (* USBDeviceOpen)(void* self);
+    IOReturn (* USBDeviceClose)(void* self);
+    IOReturn (* GetDeviceClass)(void* self, UInt8* devClass);
+    IOReturn (* GetDeviceSubClass)(void* self, UInt8* devSubClass);
+    IOReturn (* GetDeviceProtocol)(void* self, UInt8* devProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetDeviceAddress)(void* self, USBDeviceAddress* addr);
+    IOReturn (* GetDeviceBusPowerAvailable)(void* self, UInt32* powerAvailable);
+    IOReturn (* GetDeviceSpeed)(void* self, UInt8* devSpeed);
+    IOReturn (* GetNumberOfConfigurations)(void* self, UInt8* numConfig);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetConfigurationDescriptorPtr)(void* self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr* desc);
+    IOReturn (* GetConfiguration)(void* self, UInt8* configNum);
+    IOReturn (* SetConfiguration)(void* self, UInt8 configNum);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ResetDevice)(void* self);
+    IOReturn (* DeviceRequest)(void* self, IOUSBDevRequest* req);
+    IOReturn (* DeviceRequestAsync)(void* self, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* CreateInterfaceIterator)(void* self, IOUSBFindInterfaceRequest* req, io_iterator_t* iter);
+    IOReturn (* USBDeviceOpenSeize)(void* self);
+    IOReturn (* DeviceRequestTO)(void* self, IOUSBDevRequestTO* req);
+    IOReturn (* DeviceRequestAsyncTO)(void* self, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* USBDeviceSuspend)(void* self, Boolean suspend);
+    IOReturn (* USBDeviceAbortPipeZero)(void* self);
+    IOReturn (* USBGetManufacturerStringIndex)(void* self, UInt8* msi);
+    IOReturn (* USBGetProductStringIndex)(void* self, UInt8* psi);
+    IOReturn (* USBGetSerialNumberStringIndex)(void* self, UInt8* snsi);
+    IOReturn (* USBDeviceReEnumerate)(void* self, UInt32 options);
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+} IOUSBDeviceInterface245;
+
+
+
+/*!
+   @interface IOUSBDeviceInterface300
+   @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 3.0.0 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
+   IOUSBDeviceInterface182, IOUSBDeviceInterface187, IOUSBDeviceInterface197, IOUSBDeviceInterface245,
+   and some new functions that are available on Mac OS X version 10.5 and later.
+   @super IOUSBDeviceInterface245
+ */
+
+
+typedef struct IOUSBDeviceStruct300
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateDeviceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetDeviceAsyncEventSource)(void* self);
+    IOReturn (* CreateDeviceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetDeviceAsyncPort)(void* self);
+    IOReturn (* USBDeviceOpen)(void* self);
+    IOReturn (* USBDeviceClose)(void* self);
+    IOReturn (* GetDeviceClass)(void* self, UInt8* devClass);
+    IOReturn (* GetDeviceSubClass)(void* self, UInt8* devSubClass);
+    IOReturn (* GetDeviceProtocol)(void* self, UInt8* devProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetDeviceAddress)(void* self, USBDeviceAddress* addr);
+    IOReturn (* GetDeviceBusPowerAvailable)(void* self, UInt32* powerAvailable);
+    IOReturn (* GetDeviceSpeed)(void* self, UInt8* devSpeed);
+    IOReturn (* GetNumberOfConfigurations)(void* self, UInt8* numConfig);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetConfigurationDescriptorPtr)(void* self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr* desc);
+    IOReturn (* GetConfiguration)(void* self, UInt8* configNum);
+    IOReturn (* SetConfiguration)(void* self, UInt8 configNum);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ResetDevice)(void* self);
+    IOReturn (* DeviceRequest)(void* self, IOUSBDevRequest* req);
+    IOReturn (* DeviceRequestAsync)(void* self, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* CreateInterfaceIterator)(void* self, IOUSBFindInterfaceRequest* req, io_iterator_t* iter);
+    IOReturn (* USBDeviceOpenSeize)(void* self);
+    IOReturn (* DeviceRequestTO)(void* self, IOUSBDevRequestTO* req);
+    IOReturn (* DeviceRequestAsyncTO)(void* self, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* USBDeviceSuspend)(void* self, Boolean suspend);
+    IOReturn (* USBDeviceAbortPipeZero)(void* self);
+    IOReturn (* USBGetManufacturerStringIndex)(void* self, UInt8* msi);
+    IOReturn (* USBGetProductStringIndex)(void* self, UInt8* psi);
+    IOReturn (* USBGetSerialNumberStringIndex)(void* self, UInt8* snsi);
+    IOReturn (* USBDeviceReEnumerate)(void* self, UInt32 options);
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+
+    /*!
+         @function GetBusFrameNumberWithTime
+         @abstract   Gets a recent frame number of the bus to which the device is attached, along with a system time corresponding to the start of that frame
+         @discussion The device does not have to be open to use this function.
+         @availability This function is only available with IOUSBDeviceInterface300 and above.
+         @param      self Pointer to the IOUSBDeviceInterface.
+         @param      frame Pointer to UInt64 to hold the frame number.
+         @param      atTime Pointer to a returned AbsoluteTime, which is the system time ("wall time") as close as possible to the beginning of that USB frame. The jitter on this value may be as much as 200 microseconds.
+         @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnUnsupported is the bus doesn't support this function.
+     */
+
+    IOReturn (* GetBusFrameNumberWithTime)(void* self, UInt64* frame, AbsoluteTime* atTime);
+} IOUSBDeviceInterface300;
+
+/*!
+   @interface IOUSBDeviceInterface320
+   @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 3.2.0 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
+   IOUSBDeviceInterface182, IOUSBDeviceInterface187, IOUSBDeviceInterface197, IOUSBDeviceInterface245, or IOUSBDeviceInterface300
+   and some new functions that are available on Mac OS X version 10.5.4 and later.
+   @super IOUSBDeviceInterface300
+ */
+
+
+typedef struct IOUSBDeviceStruct320
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateDeviceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetDeviceAsyncEventSource)(void* self);
+    IOReturn (* CreateDeviceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetDeviceAsyncPort)(void* self);
+    IOReturn (* USBDeviceOpen)(void* self);
+    IOReturn (* USBDeviceClose)(void* self);
+    IOReturn (* GetDeviceClass)(void* self, UInt8* devClass);
+    IOReturn (* GetDeviceSubClass)(void* self, UInt8* devSubClass);
+    IOReturn (* GetDeviceProtocol)(void* self, UInt8* devProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetDeviceAddress)(void* self, USBDeviceAddress* addr);
+    IOReturn (* GetDeviceBusPowerAvailable)(void* self, UInt32* powerAvailable);
+    IOReturn (* GetDeviceSpeed)(void* self, UInt8* devSpeed);
+    IOReturn (* GetNumberOfConfigurations)(void* self, UInt8* numConfig);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetConfigurationDescriptorPtr)(void* self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr* desc);
+    IOReturn (* GetConfiguration)(void* self, UInt8* configNum);
+    IOReturn (* SetConfiguration)(void* self, UInt8 configNum);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ResetDevice)(void* self);
+    IOReturn (* DeviceRequest)(void* self, IOUSBDevRequest* req);
+    IOReturn (* DeviceRequestAsync)(void* self, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* CreateInterfaceIterator)(void* self, IOUSBFindInterfaceRequest* req, io_iterator_t* iter);
+    IOReturn (* USBDeviceOpenSeize)(void* self);
+    IOReturn (* DeviceRequestTO)(void* self, IOUSBDevRequestTO* req);
+    IOReturn (* DeviceRequestAsyncTO)(void* self, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* USBDeviceSuspend)(void* self, Boolean suspend);
+    IOReturn (* USBDeviceAbortPipeZero)(void* self);
+    IOReturn (* USBGetManufacturerStringIndex)(void* self, UInt8* msi);
+    IOReturn (* USBGetProductStringIndex)(void* self, UInt8* psi);
+    IOReturn (* USBGetSerialNumberStringIndex)(void* self, UInt8* snsi);
+    IOReturn (* USBDeviceReEnumerate)(void* self, UInt32 options);
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+    IOReturn (* GetBusFrameNumberWithTime)(void* self, UInt64* frame, AbsoluteTime* atTime);
+
+    /*!
+         @function GetUSBDeviceInformation
+         @abstract      Returns status information about the USB device, such as whether the device is captive or whether it is in the suspended state.
+         @discussion The device does not have to be open to use this function.
+         @availability This function is only available with IOUSBDeviceInterface320 and above.
+         @param      self Pointer to the IOUSBDeviceInterface.
+         @param      info Pointer to a buffer that returns a bit field of information on the device (see the USBDeviceInformationBits in USB.h).
+         @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnUnsupported is the bus doesn't support this function.
+     */
+    IOReturn (* GetUSBDeviceInformation)(void* self, UInt32* info);
+
+    /*!
+       @function RequestExtraPower
+       @abstract				Clients can use this API to reserve extra power for use by this device while the machine is asleep or while it is awake.  Units are milliAmps (mA).
+       @discussion			The device has to be open to use this function.
+       @availability			This function is only available with IOUSBDeviceInterface320 and above.
+       @param self			Pointer to the IOUSBDeviceInterface.
+       @param type			Indicates whether the power is to be used during wake or sleep (One of kUSBPowerDuringSleep or kUSBPowerDuringWake)
+       @param requestedPower    Amount of power desired, in mA
+       @param powerAvailable    Amount of power that was reserved, in mA
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnUnsupported is the bus doesn't support this function.
+     */
+    IOReturn (* RequestExtraPower)(void* self, UInt32 type, UInt32 requestedPower, UInt32* powerAvailable);
+
+    /*!
+       @function ReturnExtraPower
+       @abstract				Clients can use this API to tell the system that they will not use power that was previously reserved by using the RequestExtraPower API.
+       @discussion			The device has to be open to use this function.
+       @availability			This function is only available with IOUSBDeviceInterface320 and above.
+       @param      self		Pointer to the IOUSBDeviceInterface.
+       @param type			Indicates whether the power is to be used during wake or sleep (One of kUSBPowerDuringSleep or kUSBPowerDuringWake)
+       @param powerReturned     Amount of power to be returned, in mA.
+       @result				If the returnedPower was not previously allocated, an error will be returned.  This will include the case for power that was requested for sleep but was returned for wake. Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+    IOReturn (* ReturnExtraPower)(void* self, UInt32 type, UInt32 powerReturned);
+
+    /*!
+       @function GetExtraPowerAllocated
+       @abstract				Clients can use this API to ask how much extra power has already been reserved by this device.  Units are milliAmps (mA).
+       @discussion			The device has to be open to use this function.
+       @availability			This function is only available with IOUSBDeviceInterface320 and above.
+       @param      self		Pointer to the IOUSBDeviceInterface.
+       @param type			Indicates whether the allocated power was to be used during wake or sleep (One of kUSBPowerDuringSleep or kUSBPowerDuringWake)
+       @param powerAllocated    Amount of power to be returned, in mA.
+       @result				Value returned can be 0 if no power has been allocated. Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+    IOReturn (* GetExtraPowerAllocated)(void* self, UInt32 type, UInt32* powerAllocated);
+
+} IOUSBDeviceInterface320;
+
+/*!
+ @interface IOUSBDeviceInterface400
+ @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 4.0.0 and above.
+ @discussion This object is functionally identical to IOUSBDeviceInterface320 on macOS, and includes some new functions that are only available on iOS.
+ @super IOUSBDeviceInterface320
+ */
+typedef struct IOUSBDeviceStruct400
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateDeviceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetDeviceAsyncEventSource)(void* self);
+    IOReturn (* CreateDeviceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetDeviceAsyncPort)(void* self);
+    IOReturn (* USBDeviceOpen)(void* self);
+    IOReturn (* USBDeviceClose)(void* self);
+    IOReturn (* GetDeviceClass)(void* self, UInt8* devClass);
+    IOReturn (* GetDeviceSubClass)(void* self, UInt8* devSubClass);
+    IOReturn (* GetDeviceProtocol)(void* self, UInt8* devProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetDeviceAddress)(void* self, USBDeviceAddress* addr);
+    IOReturn (* GetDeviceBusPowerAvailable)(void* self, UInt32* powerAvailable);
+    IOReturn (* GetDeviceSpeed)(void* self, UInt8* devSpeed);
+    IOReturn (* GetNumberOfConfigurations)(void* self, UInt8* numConfig);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetConfigurationDescriptorPtr)(void* self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr* desc);
+    IOReturn (* GetConfiguration)(void* self, UInt8* configNum);
+    IOReturn (* SetConfiguration)(void* self, UInt8 configNum);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ResetDevice)(void* self);
+    IOReturn (* DeviceRequest)(void* self, IOUSBDevRequest* req);
+    IOReturn (* DeviceRequestAsync)(void* self, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* CreateInterfaceIterator)(void* self, IOUSBFindInterfaceRequest* req, io_iterator_t* iter);
+    IOReturn (* USBDeviceOpenSeize)(void* self);
+    IOReturn (* DeviceRequestTO)(void* self, IOUSBDevRequestTO* req);
+    IOReturn (* DeviceRequestAsyncTO)(void* self, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* USBDeviceSuspend)(void* self, Boolean suspend);
+    IOReturn (* USBDeviceAbortPipeZero)(void* self);
+    IOReturn (* USBGetManufacturerStringIndex)(void* self, UInt8* msi);
+    IOReturn (* USBGetProductStringIndex)(void* self, UInt8* psi);
+    IOReturn (* USBGetSerialNumberStringIndex)(void* self, UInt8* snsi);
+    IOReturn (* USBDeviceReEnumerate)(void* self, UInt32 options);
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+    IOReturn (* GetBusFrameNumberWithTime)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* GetUSBDeviceInformation)(void* self, UInt32* info);
+    IOReturn (* RequestExtraPower)(void* self, UInt32 type, UInt32 requestedPower, UInt32* powerAvailable);
+    IOReturn (* ReturnExtraPower)(void* self, UInt32 type, UInt32 powerReturned);
+    IOReturn (* GetExtraPowerAllocated)(void* self, UInt32 type, UInt32* powerAllocated);
+
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    /*!
+     @function   GetDeviceAsyncNotificationPort
+     @abstract   Returns the IONotificationPort for this IOService instance.
+     @param      self Pointer to the IOUSBDeviceInterface.
+     @result     Returns the IONotificationPortRef if one exists, MACH_PORT_NULL otherwise.
+     */
+    IONotificationPortRef (* GetDeviceAsyncNotificationPort)(void* self);
+#endif
+#endif
 
+} IOUSBDeviceInterface400;
 
-typedef struct IOUSBDeviceStruct187 {
+/*!
+ @interface IOUSBDeviceInterface500
+ @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 5.0.0 and above.
+ @discussion The functions listed here include all of the functions defined for IOUSBDeviceInterface400, and some new functions that are available on Mac OS X version 10.7.3 and later.
+ @super IOUSBDeviceInterface400
+ */
+typedef struct IOUSBDeviceStruct500 {
     IUNKNOWN_C_GUTS;
     IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
     CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
@@ -1557,43 +1885,43 @@
     IOReturn (*USBGetManufacturerStringIndex)(void *self, UInt8 *msi);
     IOReturn (*USBGetProductStringIndex)(void *self, UInt8 *psi);
     IOReturn (*USBGetSerialNumberStringIndex)(void *self, UInt8 *snsi);
-    
-    /*!
-    @function USBDeviceReEnumerate
-    @abstract   Tells the IOUSBFamily to reenumerate the device.
-    @discussion This function will send a terminate message to all clients of the IOUSBDevice (such as 
-                IOUSBInterfaces and their drivers, as well as the current User Client), emulating an unplug 
-                of the device. The IOUSBFamily will then enumerate the device as if it had just 
-                been plugged in. This call should be used by clients wishing to take advantage 
-                of the Device Firmware Update Class specification.  The device must be open to use this function, except when you are passing the kUSBReEnumerateCaptureDeviceBit or 
-                kUSBReEnumerateReleaseDeviceBit options.  In those cases you either need to (1) have the "com.apple.vm.device-access" entitlement set and the IOUSBDevice needs to have successfully been authorized by
-                the IOKit's IOServiceAuthorize() APIs or (2) run with root privileges. 
-    @availability This function is only available with IOUSBDeviceInterface187 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      options A UInt32 with a bit mask of options.  See USB.h and the USBReEnumerateOptions enum.  If the kUSBReEnumerateCaptureDeviceBit is used
-                the client needs to either (1) have the "com.apple.vm.device-access" entitlement set and the IOUSBDevice needs to have successfully been authorized by
-                the IOKit's IOServiceAuthorize() APIs or (2) run with root privileges.  Using that bit will terminate any kernel drivers for all non-mass storage interfaces
-                attached to the device, as well as for any kernel driver that is attached to the device.  Specifying the kUSBReEnumerateReleaseDeviceBit will cause the IOUSBDevice to
-                be returned to the OS and the driver for that device to be reloaded.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-                or kIOReturnNotOpen if the device is not open for exclusive access.
-	*/
-
     IOReturn (*USBDeviceReEnumerate)(void *self, UInt32 options);
-} IOUSBDeviceInterface187;
+    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
+    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
+    IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
+    IOReturn (*GetUSBDeviceInformation)(void *self, UInt32 *info);
+    IOReturn (*RequestExtraPower)(void *self, UInt32 type, UInt32 requestedPower, UInt32 *powerAvailable);
+    IOReturn (*ReturnExtraPower)(void *self, UInt32 type, UInt32 powerReturned);
+    IOReturn (*GetExtraPowerAllocated)(void *self, UInt32 type, UInt32 *powerAllocated);
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IONotificationPortRef (* GetDeviceAsyncNotificationPort)(void* self);
+#endif
+#endif
+    /*!
+     @function GetBandwidthAvailableForDevice
+     @abstract   Returns the amount of bandwidth available on the bus for allocation to
+     periodic pipes.  If the device is a high or super speed device, it will be the number of bytes per microframe (125 �secs). If it is a full
+     speed device, it will be the number of bytes per frame (1ms)
+     @discussion This function is useful for determining the correct AltInterface setting as well as for using
+     SetPipePolicy. The interface does not have to be open to use this function.
+     @availability This function is only available with IOUSBDeviceInterface500 and above.
+     @param      self Pointer to the IOUSBDeviceInterface.
+     @param      bandwidth Pointer to UInt32 to hold the amount of bandwidth available (in bytes per frame or microframe).
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
-	/*!
-    @interface IOUSBDeviceInterface197
-    @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version
-                1.9.7 and above.
-    @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
-                IOUSBDeviceInterface182, IOUSBDeviceInterface187, and some new functions that are available 
-                on Mac OS X version 10.2.3 and later.
-    @super IOUSBDeviceInterface187
-	*/
+    IOReturn (*GetBandwidthAvailableForDevice)(void *self, UInt32 *bandwidth);
 
+} IOUSBDeviceInterface500;
 
-typedef struct IOUSBDeviceStruct197 {
+/*!
+ @interface IOUSBDeviceInterface650
+ @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 650.4.0 and above.
+ @discussion The functions listed here include all of the functions defined for IOUSBDeviceInterface500, and some new functions that are available on Mac OS X version 10.9 and later.
+ @super IOUSBDeviceInterface500
+ */
+typedef struct IOUSBDeviceStruct650 {
     IUNKNOWN_C_GUTS;
     IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
     CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
@@ -1629,50 +1957,94 @@
     IOReturn (*USBGetProductStringIndex)(void *self, UInt8 *psi);
     IOReturn (*USBGetSerialNumberStringIndex)(void *self, UInt8 *snsi);
     IOReturn (*USBDeviceReEnumerate)(void *self, UInt32 options);
-    
-    /*!
-    @function GetBusMicroFrameNumber
-    @abstract   Gets the current micro frame number of the bus to which the device is attached.
-    @discussion The device does not have to be open to use this function.
-    @availability This function is only available with IOUSBDeviceInterface197 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      microFrame Pointer to UInt64 to hold the microframe number.
-    @param      atTime Pointer to an AbsoluteTime, which should be within 1ms of the time when the bus 
-                frame number was acquired.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
-
     IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    
-    /*!
-    @function GetIOUSBLibVersion
-    @abstract   Returns the version of the IOUSBLib and the version of the IOUSBFamily.
-    @discussion The device does not have to be open to use this function.
-    @availability This function is only available with IOUSBDeviceInterface197 and above.
-    @param      self Pointer to the IOUSBDeviceInterface.
-    @param      ioUSBLibVersion Pointer to a NumVersion structure that on return will contain the version of 
-                the IOUSBLib.
-    @param      usbFamilyVersion Pointer to a NumVersion structure that on return will contain the version of 
-                the IOUSBFamily.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
-
     IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-} IOUSBDeviceInterface197;
+    IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
+    IOReturn (*GetUSBDeviceInformation)(void *self, UInt32 *info);
+    IOReturn (*RequestExtraPower)(void *self, UInt32 type, UInt32 requestedPower, UInt32 *powerAvailable);
+    IOReturn (*ReturnExtraPower)(void *self, UInt32 type, UInt32 powerReturned);
+    IOReturn (*GetExtraPowerAllocated)(void *self, UInt32 type, UInt32 *powerAllocated);
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IONotificationPortRef (* GetDeviceAsyncNotificationPort)(void* self);
+#endif
+#endif
+    IOReturn (*GetBandwidthAvailableForDevice)(void *self, UInt32 *bandwidth);
+
+    /*!
+     @function SetConfigurationV2
+     @abstract   Sets the configuration in the device.
+     @discussion Note that setting the configuration causes any existing IOUSBInterface objects attached to the
+     IOUSBDevice to be destroyed, and all of the interfaces in the new configuration to be instantiated
+     as new IOUSBInterface objects.  The device must be open to use this function.
+     @param      self Pointer to the IOUSBDeviceInterface.
+     @param      configNum The value of the desired configuration (from IOUSBConfigurationDescriptor.bConfigurationValue)
+     @param      startInterfaceMatching true if IOUSBFamily should call IOKit to match the IOUSBInterface nubs.  If false is set, the client
+     needs to either (1) have the "com.apple.vm.device-access" entitlement and have the IOUSBDevice authorized
+     via the IOKit's IOServiceAuthorize() API or (1) have root privileges.
+     @param      issueRemoteWakeup true if IOUSBFamily should send the command to enable remote wakeup in the device
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+     or kIOReturnNotOpen if the device is not open for exclusive access.
+     */
+
+    IOReturn (*SetConfigurationV2)(void *self, UInt8 configNum, bool startInterfaceMatching, bool issueRemoteWakeup);
+
+
+    /*!
+     @function RegisterForNotification
+     @abstract   Registers a callback routine to be invoked when certain events occur in the kernel.
+     @discussion The callback function will be called, for example when the underlying IOUSBDevice is
+     going to be suspended due to some kind of kernel activity. It will also be called when
+     the underlying IOUSBDevice is resumed.
+     @availability This function is only available with IOUSBDeviceInterface650 and above.
+     @param      self Pointer to the IOUSBDeviceInterface.
+     @param      notificationMask Specifies the desired type of notification
+     @param      callback An IOAsyncCallback2 method. Upon completion, the arg0 argument of the AsyncCallback2 will contain the
+     notification type, and arg1 will contain a notificationToken which should be used when calling AcknowledgeNotification
+     @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
+     @param      pRegistrationToken A pointer to a UInt64 which will contain a registration token if the function is
+     successful. This registration token can then later be used to call UnregisterNotification.
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+    IOReturn (*RegisterForNotification)(void * self, UInt64 notificationMask, IOAsyncCallback2 callback, void *refCon, UInt64 *pRegistrationToken);
+
+
+
+    /*!
+     @function UnregisterNotification
+     @abstract   Unregisters a previously registered callback routine
+     @discussion The callback routine will no longer be invoked when events occur
+     @availability This function is only available with IOUSBDeviceInterface650 and above.
+     @param      self Pointer to the IOUSBDeviceInterface.
+     @param      registrationToken The registration token which was obtained in the call to RegisterForNotification
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+    IOReturn (*UnregisterNotification)(void *self, UInt64 registrationToken);
 
 
-	/*!
-	@interface IOUSBDeviceInterface245
-	@abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version
-	2.4.5 and above.
-	@discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
-	IOUSBDeviceInterface182, IOUSBDeviceInterface187, IOUSBDeviceInterface197, and some new functions that are available 
-	on Mac OS X version 10.2.3 and later.
-	@super IOUSBDeviceInterface197
-	*/
+    /*!
+     @function AcknowledgeNotification
+     @abstract   Acknowledges a notification event
+     @discussion Some events in the kernel will wait for an acknowledgement from all interested parties before proceeding.
+     For example, if an IOUSBDevice is about to be suspended, any User Code which has registered to receive
+     that event will be notified and should acknowledge the notification when it is ready for the IOUSBDevice
+     to be suspended.
+     @availability This function is only available with IOUSBDeviceInterface650 and above.
+     @param      self Pointer to the IOUSBDeviceInterface.
+     @param      notificationToken The notification token which was passed in to the callback routine
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+    IOReturn (*AcknowledgeNotification)(void *self, UInt64 notificationToken);
 
+} IOUSBDeviceInterface650;
 
-typedef struct IOUSBDeviceStruct245 {
+/*!
+ @interface IOUSBDeviceInterface942
+ @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 900.4.2 and above.
+ @discussion The functions listed here include all of the functions defined for IOUSBDeviceInterface650, and some new functions that are available on macOS 10.14 and later.
+ @super IOUSBDeviceInterface650
+ */
+typedef struct IOUSBDeviceStruct942 {
     IUNKNOWN_C_GUTS;
     IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
     CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
@@ -1710,1921 +2082,1474 @@
     IOReturn (*USBDeviceReEnumerate)(void *self, UInt32 options);
     IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
     IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-} IOUSBDeviceInterface245;
+    IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
+    IOReturn (*GetUSBDeviceInformation)(void *self, UInt32 *info);
+    IOReturn (*RequestExtraPower)(void *self, UInt32 type, UInt32 requestedPower, UInt32 *powerAvailable);
+    IOReturn (*ReturnExtraPower)(void *self, UInt32 type, UInt32 powerReturned);
+    IOReturn (*GetExtraPowerAllocated)(void *self, UInt32 type, UInt32 *powerAllocated);
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IONotificationPortRef (* GetDeviceAsyncNotificationPort)(void* self);
+#endif
+#endif
+    IOReturn (*GetBandwidthAvailableForDevice)(void *self, UInt32 *bandwidth);
+    IOReturn (*SetConfigurationV2)(void *self, UInt8 configNum, bool startInterfaceMatching, bool issueRemoteWakeup);
+    IOReturn (*RegisterForNotification)(void * self, UInt64 notificationMask, IOAsyncCallback2 callback, void *refCon, UInt64 *pRegistrationToken);
+    IOReturn (*UnregisterNotification)(void *self, UInt64 registrationToken);
+    IOReturn (*AcknowledgeNotification)(void *self, UInt64 notificationToken);
+
+#ifndef __OPEN_SOURCE__
+#if !TARGET_OS_IPHONE || TARGET_OS_UIKITFORMAC
+    /*!
+     @function   GetDeviceAsyncNotificationPort
+     @abstract   Returns the IONotificationPort for this IOService instance.
+     @availability This function is only available with IOUSBDeviceInterface942 and above.
+     @param      self Pointer to the IOUSBDeviceInterface.
+     @result     Returns the IONotificationPortRef if one exists, MACH_PORT_NULL otherwise.
+     */
+    IONotificationPortRef (* GetDeviceAsyncNotificationPort)(void* self);
+#endif
+#endif
+} IOUSBDeviceInterface942;
 
+typedef IOUSBDeviceInterface942 IOUSBDeviceInterface;
 
+// The undecorated interface ID is the oldest version
+#define kIOUSBDeviceInterfaceID kIOUSBDeviceInterfaceID100
 
 /*!
- @interface IOUSBDeviceInterface300
- @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 3.0.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
- IOUSBDeviceInterface182, IOUSBDeviceInterface187, IOUSBDeviceInterface197, IOUSBDeviceInterface245, 
- and some new functions that are available on Mac OS X version 10.5 and later.
- @super IOUSBDeviceInterface245
+   @interface IOUSBInterfaceInterface
+   @abstract   The object you use to access a USB device interface from user space, returned by all versions
+        of the IOUSBFamily currently shipping.
+   @discussion The functions listed here will work with any version of the IOUSBInterfaceInterface, including
+        the one shipped with Mac OS X version 10.0.
  */
+typedef struct IOUSBInterfaceStruct100
+{
+    IUNKNOWN_C_GUTS;
 
+    /*!
+       @function CreateInterfaceAsyncEventSource
+       @abstract   Creates a run loop source for delivery of all asynchronous notifications on this device.
+       @discussion The Mac OS X kernel does not spawn a thread to callback to the client. Instead
+                it delivers completion notifications on a Mach port (see {@link CreateInterfaceAsyncPort}). This
+                routine wraps that port with the appropriate routing code so that
+                the completion notifications can be automatically routed through the client's
+                CFRunLoop.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      source Pointer to a CFRunLoopSourceRef to return the newly created run loop event source.
+       @result     Returns kIOReturnSuccess if successful or a kern_return_t if failed.
+     */
+
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
 
-typedef struct IOUSBDeviceStruct300 {
-    IUNKNOWN_C_GUTS;
-    IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
-    IOReturn (*CreateDeviceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetDeviceAsyncPort)(void *self);
-    IOReturn (*USBDeviceOpen)(void *self);
-    IOReturn (*USBDeviceClose)(void *self);
-    IOReturn (*GetDeviceClass)(void *self, UInt8 *devClass);
-    IOReturn (*GetDeviceSubClass)(void *self, UInt8 *devSubClass);
-    IOReturn (*GetDeviceProtocol)(void *self, UInt8 *devProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetDeviceAddress)(void *self, USBDeviceAddress *addr);
-    IOReturn (*GetDeviceBusPowerAvailable)(void *self, UInt32 *powerAvailable);
-    IOReturn (*GetDeviceSpeed)(void *self, UInt8 *devSpeed);
-    IOReturn (*GetNumberOfConfigurations)(void *self, UInt8 *numConfig);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetConfigurationDescriptorPtr)(void *self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr *desc);
-    IOReturn (*GetConfiguration)(void *self, UInt8 *configNum);
-    IOReturn (*SetConfiguration)(void *self, UInt8 configNum);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ResetDevice)(void *self);
-    IOReturn (*DeviceRequest)(void *self, IOUSBDevRequest *req);
-    IOReturn (*DeviceRequestAsync)(void *self, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*CreateInterfaceIterator)(void *self, IOUSBFindInterfaceRequest *req, io_iterator_t *iter);
-    IOReturn (*USBDeviceOpenSeize)(void *self);
-    IOReturn (*DeviceRequestTO)(void *self, IOUSBDevRequestTO *req);
-    IOReturn (*DeviceRequestAsyncTO)(void *self, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*USBDeviceSuspend)(void *self, Boolean suspend);
-    IOReturn (*USBDeviceAbortPipeZero)(void *self);
-    IOReturn (*USBGetManufacturerStringIndex)(void *self, UInt8 *msi);
-    IOReturn (*USBGetProductStringIndex)(void *self, UInt8 *psi);
-    IOReturn (*USBGetSerialNumberStringIndex)(void *self, UInt8 *snsi);
-    IOReturn (*USBDeviceReEnumerate)(void *self, UInt32 options);
-    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-	
     /*!
-	 @function GetBusFrameNumberWithTime
-	 @abstract   Gets a recent frame number of the bus to which the device is attached, along with a system time corresponding to the start of that frame
-	 @discussion The device does not have to be open to use this function.
-	 @availability This function is only available with IOUSBDeviceInterface300 and above.
-	 @param      self Pointer to the IOUSBDeviceInterface.
-	 @param      frame Pointer to UInt64 to hold the frame number.
-	 @param      atTime Pointer to a returned AbsoluteTime, which is the system time ("wall time") as close as possible to the beginning of that USB frame. The jitter on this value may be as much as 200 microseconds.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnUnsupported is the bus doesn't support this function.
-	 */
-	
-    IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-} IOUSBDeviceInterface300;
+       @function GetInterfaceAsyncEventSource
+       @abstract   Returns the CFRunLoopSourceRef for this IOService instance.
+       @discussion (description)
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @result     Returns the run loop source if one has been created, 0 otherwise.
+     */
 
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
 
+    /*!
+       @function CreateInterfaceAsyncPort
+       @abstract   Creates and registers a mach_port_t for asynchronous communications.
+       @discussion The Mac OS X kernel does not spawn a thread to callback to the client. Instead
+                it delivers completion notifications on this Mach port. After receiving a message
+                on this port the client is obliged to call the IOKitLib.h: IODispatchCalloutFromMessage()
+                function for decoding the notification message.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @result     Returns kIOReturnSuccess if successful or a kern_return_t if failed.
+     */
 
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
 
+    /*!
+       @function GetInterfaceAsyncPort
+       @abstract   Returns the mach_port_t port for this IOService instance.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @result     Returns the port if one exists, 0 otherwise.
+     */
 
-/*!
- @interface IOUSBDeviceInterface320
- @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 3.2.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
- IOUSBDeviceInterface182, IOUSBDeviceInterface187, IOUSBDeviceInterface197, IOUSBDeviceInterface245, or IOUSBDeviceInterface300
- and some new functions that are available on Mac OS X version 10.5.4 and later.
- @super IOUSBDeviceInterface300
- */
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
 
-typedef struct IOUSBDeviceStruct320 {
-    IUNKNOWN_C_GUTS;
-    IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
-    IOReturn (*CreateDeviceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetDeviceAsyncPort)(void *self);
-    IOReturn (*USBDeviceOpen)(void *self);
-    IOReturn (*USBDeviceClose)(void *self);
-    IOReturn (*GetDeviceClass)(void *self, UInt8 *devClass);
-    IOReturn (*GetDeviceSubClass)(void *self, UInt8 *devSubClass);
-    IOReturn (*GetDeviceProtocol)(void *self, UInt8 *devProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetDeviceAddress)(void *self, USBDeviceAddress *addr);
-    IOReturn (*GetDeviceBusPowerAvailable)(void *self, UInt32 *powerAvailable);
-    IOReturn (*GetDeviceSpeed)(void *self, UInt8 *devSpeed);
-    IOReturn (*GetNumberOfConfigurations)(void *self, UInt8 *numConfig);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetConfigurationDescriptorPtr)(void *self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr *desc);
-    IOReturn (*GetConfiguration)(void *self, UInt8 *configNum);
-    IOReturn (*SetConfiguration)(void *self, UInt8 configNum);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ResetDevice)(void *self);
-    IOReturn (*DeviceRequest)(void *self, IOUSBDevRequest *req);
-    IOReturn (*DeviceRequestAsync)(void *self, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*CreateInterfaceIterator)(void *self, IOUSBFindInterfaceRequest *req, io_iterator_t *iter);
-    IOReturn (*USBDeviceOpenSeize)(void *self);
-    IOReturn (*DeviceRequestTO)(void *self, IOUSBDevRequestTO *req);
-    IOReturn (*DeviceRequestAsyncTO)(void *self, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*USBDeviceSuspend)(void *self, Boolean suspend);
-    IOReturn (*USBDeviceAbortPipeZero)(void *self);
-    IOReturn (*USBGetManufacturerStringIndex)(void *self, UInt8 *msi);
-    IOReturn (*USBGetProductStringIndex)(void *self, UInt8 *psi);
-    IOReturn (*USBGetSerialNumberStringIndex)(void *self, UInt8 *snsi);
-    IOReturn (*USBDeviceReEnumerate)(void *self, UInt32 options);
-    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-    IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-	
     /*!
-	 @function GetUSBDeviceInformation
-	 @abstract 	Returns status information about the USB device, such as whether the device is captive or whether it is in the suspended state.
-	 @discussion The device does not have to be open to use this function.
-	 @availability This function is only available with IOUSBDeviceInterface320 and above.
-	 @param      self Pointer to the IOUSBDeviceInterface.
-	 @param      info Pointer to a buffer that returns a bit field of information on the device (see the USBDeviceInformationBits in USB.h).
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnUnsupported is the bus doesn't support this function.
-	 */
-    IOReturn (*GetUSBDeviceInformation)(void *self, UInt32 *info);
+       @function USBInterfaceOpen
+       @abstract   Opensthe IOUSBInterface for exclusive access.
+       @discussion Before the client can transfer data to and from the interface, it must have
+                succeeded in opening the interface. This establishes an exclusive link between
+                the client's task and the actual interface device. Opening the interface causes
+                pipes to be created on each endpoint contained in the interface. If the interface
+                contains isochronous endpoints, an attempt is made to allocate bandwidth on
+                the bus for each of those pipes. If there is not enough bandwidth available,
+                an isochronous pipe may be created with a bandwidth of zero. The software must
+                then call SetPipePolicy to change the size of that pipe before it can be used
+                for I/O.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @result     Returns kIOReturnExclusiveAccess if some other task has the device opened already,
+                kIOReturnError if the connection with the kernel cannot be established or
+                kIOReturnSuccess if successful.
+     */
 
-	/*!
-	 @function RequestExtraPower
-	 @abstract				Clients can use this API to reserve extra power for use by this device while the machine is asleep or while it is awake.  Units are milliAmps (mA).
-	 @discussion			The device has to be open to use this function.
-	 @availability			This function is only available with IOUSBDeviceInterface320 and above.
-	 @param self			Pointer to the IOUSBDeviceInterface.
-	 @param type			Indicates whether the power is to be used during wake or sleep (One of kUSBPowerDuringSleep or kUSBPowerDuringWake)
-	 @param requestedPower 	Amount of power desired, in mA
-	 @param powerAvailable 	Amount of power that was reserved, in mA
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnUnsupported is the bus doesn't support this function.
-	 */
-	IOReturn (*RequestExtraPower)(void *self, UInt32 type, UInt32 requestedPower, UInt32 *powerAvailable);
-
-	/*!
-	 @function ReturnExtraPower
-	 @abstract				Clients can use this API to tell the system that they will not use power that was previously reserved by using the RequestExtraPower API.
-	 @discussion			The device has to be open to use this function.
-	 @availability			This function is only available with IOUSBDeviceInterface320 and above.
-	 @param      self		Pointer to the IOUSBDeviceInterface.
-	 @param type			Indicates whether the power is to be used during wake or sleep (One of kUSBPowerDuringSleep or kUSBPowerDuringWake)
-	 @param powerReturned 	Amount of power to be returned, in mA.
-	 @result				If the returnedPower was not previously allocated, an error will be returned.  This will include the case for power that was requested for sleep but was returned for wake. Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-	IOReturn (*ReturnExtraPower)(void *self, UInt32 type, UInt32 powerReturned);
-	
-	/*!
-	 @function GetExtraPowerAllocated
-	 @abstract				Clients can use this API to ask how much extra power has already been reserved by this device.  Units are milliAmps (mA).
-	 @discussion			The device has to be open to use this function.
-	 @availability			This function is only available with IOUSBDeviceInterface320 and above.
-	 @param      self		Pointer to the IOUSBDeviceInterface.
-	 @param type			Indicates whether the allocated power was to be used during wake or sleep (One of kUSBPowerDuringSleep or kUSBPowerDuringWake)
-	 @param powerAllocated 	Amount of power to be returned, in mA.
-	 @result				Value returned can be 0 if no power has been allocated. Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-	IOReturn (*GetExtraPowerAllocated)(void *self, UInt32 type, UInt32 *powerAllocated);
-	
-} IOUSBDeviceInterface320;
+    IOReturn (* USBInterfaceOpen)(void* self);
 
+    /*!
+       @function USBInterfaceClose
+       @abstract   Closes the task's connection to the IOUSBInterface.
+       @discussion Releases the client's exclusive access to the IOUSBInterface.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
+    IOReturn (* USBInterfaceClose)(void* self);
 
+    /*!
+       @function GetInterfaceClass
+       @abstract   Returns the USB Class of the interface  (bInterfaceClass).
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      intfClass Pointer to UInt8 to hold the interface Class.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
 
-/*!
- @interface IOUSBDeviceInterface500
- @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 5.0.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
- IOUSBDeviceInterface182, IOUSBDeviceInterface187, IOUSBDeviceInterface197, IOUSBDeviceInterface245, IOUSBDeviceInterface300, or IOUSBDeviceInterface320
- and some new functions that are available on Mac OS X version 10.7.3 and later.
- @super IOUSBDeviceInterface320
- */
+    /*!
+       @function GetInterfaceSubClass
+       @abstract   Returns the USB Subclass of the interface (bInterfaceSubClass).
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      intfSubClass Pointer to UInt8 to hold the interface Subclass.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
-typedef struct IOUSBDeviceStruct500 {
-    IUNKNOWN_C_GUTS;
-    IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
-    IOReturn (*CreateDeviceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetDeviceAsyncPort)(void *self);
-    IOReturn (*USBDeviceOpen)(void *self);
-    IOReturn (*USBDeviceClose)(void *self);
-    IOReturn (*GetDeviceClass)(void *self, UInt8 *devClass);
-    IOReturn (*GetDeviceSubClass)(void *self, UInt8 *devSubClass);
-    IOReturn (*GetDeviceProtocol)(void *self, UInt8 *devProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetDeviceAddress)(void *self, USBDeviceAddress *addr);
-    IOReturn (*GetDeviceBusPowerAvailable)(void *self, UInt32 *powerAvailable);
-    IOReturn (*GetDeviceSpeed)(void *self, UInt8 *devSpeed);
-    IOReturn (*GetNumberOfConfigurations)(void *self, UInt8 *numConfig);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetConfigurationDescriptorPtr)(void *self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr *desc);
-    IOReturn (*GetConfiguration)(void *self, UInt8 *configNum);
-    IOReturn (*SetConfiguration)(void *self, UInt8 configNum);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ResetDevice)(void *self);
-    IOReturn (*DeviceRequest)(void *self, IOUSBDevRequest *req);
-    IOReturn (*DeviceRequestAsync)(void *self, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*CreateInterfaceIterator)(void *self, IOUSBFindInterfaceRequest *req, io_iterator_t *iter);
-    IOReturn (*USBDeviceOpenSeize)(void *self);
-    IOReturn (*DeviceRequestTO)(void *self, IOUSBDevRequestTO *req);
-    IOReturn (*DeviceRequestAsyncTO)(void *self, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*USBDeviceSuspend)(void *self, Boolean suspend);
-    IOReturn (*USBDeviceAbortPipeZero)(void *self);
-    IOReturn (*USBGetManufacturerStringIndex)(void *self, UInt8 *msi);
-    IOReturn (*USBGetProductStringIndex)(void *self, UInt8 *psi);
-    IOReturn (*USBGetSerialNumberStringIndex)(void *self, UInt8 *snsi);
-    IOReturn (*USBDeviceReEnumerate)(void *self, UInt32 options);
-    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-    IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*GetUSBDeviceInformation)(void *self, UInt32 *info);
-	IOReturn (*RequestExtraPower)(void *self, UInt32 type, UInt32 requestedPower, UInt32 *powerAvailable);
-	IOReturn (*ReturnExtraPower)(void *self, UInt32 type, UInt32 powerReturned);
-	IOReturn (*GetExtraPowerAllocated)(void *self, UInt32 type, UInt32 *powerAllocated);
-    /*!
-	 @function GetBandwidthAvailableForDevice
-	 @abstract   Returns the amount of bandwidth available on the bus for allocation to
-	 periodic pipes.  If the device is a high or super speed device, it will be the number of bytes per microframe (125 �secs). If it is a full
-	 speed device, it will be the number of bytes per frame (1ms)
-	 @discussion This function is useful for determining the correct AltInterface setting as well as for using
-	 SetPipePolicy. The interface does not have to be open to use this function.
-	 @availability This function is only available with IOUSBDeviceInterface500 and above.
-	 @param      self Pointer to the IOUSBDeviceInterface.
-	 @param      bandwidth Pointer to UInt32 to hold the amount of bandwidth available (in bytes per frame or microframe).
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-	
-    IOReturn (*GetBandwidthAvailableForDevice)(void *self, UInt32 *bandwidth);
-	
-} IOUSBDeviceInterface500;
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
 
+    /*!
+       @function GetInterfaceProtocol
+       @abstract   Returns the USB Protocol of the interface (bInterfaceProtocol).
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      intfProtocol Pointer to UInt8 to hold the interface Protocol.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
 
+    /*!
+       @function GetDeviceVendor
+       @abstract   Returns the USB Vendor ID (idVendor) of the device of which this interface is a part.
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      devVendor Pointer to UInt16 to hold the vendorID.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
 
+    /*!
+       @function GetDeviceProduct
+       @abstract   Returns the USB Product ID (idProduct) of the device of which this interface is a part.
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      devProduct Pointer to UInt16 to hold the ProductID.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
-/*!
- @interface IOUSBDeviceInterface650
- @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 650.4.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
- IOUSBDeviceInterface182, IOUSBDeviceInterface187, IOUSBDeviceInterface197, IOUSBDeviceInterface245, IOUSBDeviceInterface300, 
- IOUSBDeviceInterface320 or IOUSBDeviceInterface500
- and some new functions that are available on Mac OS X version 10.9 and later.
- @super IOUSBDeviceInterface500
- */
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
 
-typedef struct IOUSBDeviceStruct650 {
-    IUNKNOWN_C_GUTS;
-    IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
-    IOReturn (*CreateDeviceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetDeviceAsyncPort)(void *self);
-    IOReturn (*USBDeviceOpen)(void *self);
-    IOReturn (*USBDeviceClose)(void *self);
-    IOReturn (*GetDeviceClass)(void *self, UInt8 *devClass);
-    IOReturn (*GetDeviceSubClass)(void *self, UInt8 *devSubClass);
-    IOReturn (*GetDeviceProtocol)(void *self, UInt8 *devProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetDeviceAddress)(void *self, USBDeviceAddress *addr);
-    IOReturn (*GetDeviceBusPowerAvailable)(void *self, UInt32 *powerAvailable);
-    IOReturn (*GetDeviceSpeed)(void *self, UInt8 *devSpeed);
-    IOReturn (*GetNumberOfConfigurations)(void *self, UInt8 *numConfig);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetConfigurationDescriptorPtr)(void *self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr *desc);
-    IOReturn (*GetConfiguration)(void *self, UInt8 *configNum);
-    IOReturn (*SetConfiguration)(void *self, UInt8 configNum);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ResetDevice)(void *self);
-    IOReturn (*DeviceRequest)(void *self, IOUSBDevRequest *req);
-    IOReturn (*DeviceRequestAsync)(void *self, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*CreateInterfaceIterator)(void *self, IOUSBFindInterfaceRequest *req, io_iterator_t *iter);
-    IOReturn (*USBDeviceOpenSeize)(void *self);
-    IOReturn (*DeviceRequestTO)(void *self, IOUSBDevRequestTO *req);
-    IOReturn (*DeviceRequestAsyncTO)(void *self, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*USBDeviceSuspend)(void *self, Boolean suspend);
-    IOReturn (*USBDeviceAbortPipeZero)(void *self);
-    IOReturn (*USBGetManufacturerStringIndex)(void *self, UInt8 *msi);
-    IOReturn (*USBGetProductStringIndex)(void *self, UInt8 *psi);
-    IOReturn (*USBGetSerialNumberStringIndex)(void *self, UInt8 *snsi);
-    IOReturn (*USBDeviceReEnumerate)(void *self, UInt32 options);
-    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-    IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*GetUSBDeviceInformation)(void *self, UInt32 *info);
-	IOReturn (*RequestExtraPower)(void *self, UInt32 type, UInt32 requestedPower, UInt32 *powerAvailable);
-	IOReturn (*ReturnExtraPower)(void *self, UInt32 type, UInt32 powerReturned);
-	IOReturn (*GetExtraPowerAllocated)(void *self, UInt32 type, UInt32 *powerAllocated);
-    IOReturn (*GetBandwidthAvailableForDevice)(void *self, UInt32 *bandwidth);
-    
     /*!
-     @function SetConfigurationV2
-     @abstract   Sets the configuration in the device.
-     @discussion Note that setting the configuration causes any existing IOUSBInterface objects attached to the
-     IOUSBDevice to be destroyed, and all of the interfaces in the new configuration to be instantiated
-     as new IOUSBInterface objects.  The device must be open to use this function.
-     @param      self Pointer to the IOUSBDeviceInterface.
-     @param      configNum The value of the desired configuration (from IOUSBConfigurationDescriptor.bConfigurationValue)
-     @param      startInterfaceMatching true if IOUSBFamily should call IOKit to match the IOUSBInterface nubs.  If false is set, the client
-                 needs to either (1) have the "com.apple.vm.device-access" entitlement and have the IOUSBDevice authorized
-                 via the IOKit's IOServiceAuthorize() API or (1) have root privileges.
-     @param      issueRemoteWakeup true if IOUSBFamily should send the command to enable remote wakeup in the device
-     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-     or kIOReturnNotOpen if the device is not open for exclusive access.
+       @function GetDeviceReleaseNumber
+       @abstract   Returns the Device Release Number (bcdDevice) of the device of which this interface is a part.
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      devRelNum Pointer to UInt16 to hold the Release Number.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
      */
-    
-    IOReturn (*SetConfigurationV2)(void *self, UInt8 configNum, bool startInterfaceMatching, bool issueRemoteWakeup);
-
-    
-    /*!
-	 @function RegisterForNotification
-	 @abstract   Registers a callback routine to be invoked when certain events occur in the kernel.
-	 @discussion The callback function will be called, for example when the underlying IOUSBDevice is 
-                 going to be suspended due to some kind of kernel activity. It will also be called when
-                 the underlying IOUSBDevice is resumed.
-	 @availability This function is only available with IOUSBDeviceInterface650 and above.
-	 @param      self Pointer to the IOUSBDeviceInterface.
-	 @param      notificationMask Specifies the desired type of notification
-     @param      callback An IOAsyncCallback2 method. Upon completion, the arg0 argument of the AsyncCallback2 will contain the
-                 notification type, and arg1 will contain a notificationToken which should be used when calling AcknowledgeNotification
-     @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
-     @param      pRegistrationToken A pointer to a UInt64 which will contain a registration token if the function is
-                 successful. This registration token can then later be used to call UnregisterNotification.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-    IOReturn (*RegisterForNotification)(void * self, UInt64 notificationMask, IOAsyncCallback2 callback, void *refCon, UInt64 *pRegistrationToken);
-
-    
-    
-    /*!
-	 @function UnregisterNotification
-	 @abstract   Unregisters a previously registered callback routine
-	 @discussion The callback routine will no longer be invoked when events occur
-	 @availability This function is only available with IOUSBDeviceInterface650 and above.
-	 @param      self Pointer to the IOUSBDeviceInterface.
-     @param      registrationToken The registration token which was obtained in the call to RegisterForNotification
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-    IOReturn (*UnregisterNotification)(void *self, UInt64 registrationToken);
-
-    
-    /*!
-	 @function AcknowledgeNotification
-	 @abstract   Acknowledges a notification event
-	 @discussion Some events in the kernel will wait for an acknowledgement from all interested parties before proceeding.
-                 For example, if an IOUSBDevice is about to be suspended, any User Code which has registered to receive
-                 that event will be notified and should acknowledge the notification when it is ready for the IOUSBDevice
-                 to be suspended.
-	 @availability This function is only available with IOUSBDeviceInterface650 and above.
-	 @param      self Pointer to the IOUSBDeviceInterface.
-     @param      notificationToken The notification token which was passed in to the callback routine
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-    IOReturn (*AcknowledgeNotification)(void *self, UInt64 notificationToken);
-
-} IOUSBDeviceInterface650;
-
-/*!
- @interface IOUSBDeviceInterface942
- @abstract   The object you use to access USB devices from user space, returned by the IOUSBFamily version 900.4.2 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBDeviceInterface,
- IOUSBDeviceInterface182, IOUSBDeviceInterface187, IOUSBDeviceInterface197, IOUSBDeviceInterface245, IOUSBDeviceInterface300,
- IOUSBDeviceInterface320, IOUSBDeviceInterface500, IOUSBDeviceInterface942, or IOUSBDeviceInterface942
- and some new functions that are available on Mac OS X version 10.14 and later.
- @super IOUSBDeviceInterface650
- */
 
-typedef struct IOUSBDeviceStruct942 {
-    IUNKNOWN_C_GUTS;
-    IOReturn (*CreateDeviceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetDeviceAsyncEventSource)(void *self);
-    IOReturn (*CreateDeviceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetDeviceAsyncPort)(void *self);
-    IOReturn (*USBDeviceOpen)(void *self);
-    IOReturn (*USBDeviceClose)(void *self);
-    IOReturn (*GetDeviceClass)(void *self, UInt8 *devClass);
-    IOReturn (*GetDeviceSubClass)(void *self, UInt8 *devSubClass);
-    IOReturn (*GetDeviceProtocol)(void *self, UInt8 *devProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetDeviceAddress)(void *self, USBDeviceAddress *addr);
-    IOReturn (*GetDeviceBusPowerAvailable)(void *self, UInt32 *powerAvailable);
-    IOReturn (*GetDeviceSpeed)(void *self, UInt8 *devSpeed);
-    IOReturn (*GetNumberOfConfigurations)(void *self, UInt8 *numConfig);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetConfigurationDescriptorPtr)(void *self, UInt8 configIndex, IOUSBConfigurationDescriptorPtr *desc);
-    IOReturn (*GetConfiguration)(void *self, UInt8 *configNum);
-    IOReturn (*SetConfiguration)(void *self, UInt8 configNum);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ResetDevice)(void *self);
-    IOReturn (*DeviceRequest)(void *self, IOUSBDevRequest *req);
-    IOReturn (*DeviceRequestAsync)(void *self, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*CreateInterfaceIterator)(void *self, IOUSBFindInterfaceRequest *req, io_iterator_t *iter);
-    IOReturn (*USBDeviceOpenSeize)(void *self);
-    IOReturn (*DeviceRequestTO)(void *self, IOUSBDevRequestTO *req);
-    IOReturn (*DeviceRequestAsyncTO)(void *self, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*USBDeviceSuspend)(void *self, Boolean suspend);
-    IOReturn (*USBDeviceAbortPipeZero)(void *self);
-    IOReturn (*USBGetManufacturerStringIndex)(void *self, UInt8 *msi);
-    IOReturn (*USBGetProductStringIndex)(void *self, UInt8 *psi);
-    IOReturn (*USBGetSerialNumberStringIndex)(void *self, UInt8 *snsi);
-    IOReturn (*USBDeviceReEnumerate)(void *self, UInt32 options);
-    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-    IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*GetUSBDeviceInformation)(void *self, UInt32 *info);
-    IOReturn (*RequestExtraPower)(void *self, UInt32 type, UInt32 requestedPower, UInt32 *powerAvailable);
-    IOReturn (*ReturnExtraPower)(void *self, UInt32 type, UInt32 powerReturned);
-    IOReturn (*GetExtraPowerAllocated)(void *self, UInt32 type, UInt32 *powerAllocated);
-    IOReturn (*GetBandwidthAvailableForDevice)(void *self, UInt32 *bandwidth);
-    IOReturn (*SetConfigurationV2)(void *self, UInt8 configNum, bool startInterfaceMatching, bool issueRemoteWakeup);
-    IOReturn (*RegisterForNotification)(void * self, UInt64 notificationMask, IOAsyncCallback2 callback, void *refCon, UInt64 *pRegistrationToken);
-    IOReturn (*UnregisterNotification)(void *self, UInt64 registrationToken);
-    IOReturn (*AcknowledgeNotification)(void *self, UInt64 notificationToken);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
 
     /*!
-     @function   GetDeviceAsyncNotificationPort
-     @abstract   Returns the IONotificationPort for this IOService instance.
-     @availability This function is only available with IOUSBDeviceInterface942 and above.
-     @param      self Pointer to the IOUSBDeviceInterface.
-     @result     Returns the IONotificationPortRef if one exists, MACH_PORT_NULL otherwise.
+       @function GetConfigurationValue
+       @abstract   Returns the current configuration value set in the device (the interface will be part of that configuration.)
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      configVal Pointer to UInt8 to hold the configuration value.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
      */
-    IONotificationPortRef (* GetDeviceAsyncNotificationPort)(void* self);
-} IOUSBDeviceInterface942;
-
-
-
-
-	/*!
-    @interface IOUSBInterfaceInterface
-    @abstract   The object you use to access a USB device interface from user space, returned by all versions
-                of the IOUSBFamily currently shipping.
-    @discussion The functions listed here will work with any version of the IOUSBInterfaceInterface, including
-                the one shipped with Mac OS X version 10.0.
-	*/
-typedef struct IOUSBInterfaceStruct {
-    IUNKNOWN_C_GUTS;
-    
-    /*!
-    @function CreateInterfaceAsyncEventSource
-    @abstract   Creates a run loop source for delivery of all asynchronous notifications on this device.
-    @discussion The Mac OS X kernel does not spawn a thread to callback to the client. Instead 
-                it delivers completion notifications on a Mach port (see {@link CreateInterfaceAsyncPort}). This 
-                routine wraps that port with the appropriate routing code so that 
-                the completion notifications can be automatically routed through the client's 
-                CFRunLoop.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      source Pointer to a CFRunLoopSourceRef to return the newly created run loop event source.
-    @result     Returns kIOReturnSuccess if successful or a kern_return_t if failed.
-	*/
 
-    IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    
-    /*!
-    @function GetInterfaceAsyncEventSource
-    @abstract   Returns the CFRunLoopSourceRef for this IOService instance.
-    @discussion (description)
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @result     Returns the run loop source if one has been created, 0 otherwise.
-	*/
-
-    CFRunLoopSourceRef (*GetInterfaceAsyncEventSource)(void *self);
-    
-    /*!
-    @function CreateInterfaceAsyncPort
-    @abstract   Creates and registers a mach_port_t for asynchronous communications.
-    @discussion The Mac OS X kernel does not spawn a thread to callback to the client. Instead 
-                it delivers completion notifications on this Mach port. After receiving a message 
-                on this port the client is obliged to call the IOKitLib.h: IODispatchCalloutFromMessage() 
-                function for decoding the notification message.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @result     Returns kIOReturnSuccess if successful or a kern_return_t if failed.
-	*/
-
-    IOReturn (*CreateInterfaceAsyncPort)(void *self, mach_port_t *port);
-    
-    /*!
-    @function GetInterfaceAsyncPort
-    @abstract   Returns the mach_port_t port for this IOService instance.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @result     Returns the port if one exists, 0 otherwise.
-	*/
-
-    mach_port_t (*GetInterfaceAsyncPort)(void *self);
-    
-    /*!
-    @function USBInterfaceOpen
-    @abstract   Opensthe IOUSBInterface for exclusive access.
-    @discussion Before the client can transfer data to and from the interface, it must have 
-                succeeded in opening the interface. This establishes an exclusive link between 
-                the client's task and the actual interface device. Opening the interface causes 
-                pipes to be created on each endpoint contained in the interface. If the interface 
-                contains isochronous endpoints, an attempt is made to allocate bandwidth on 
-                the bus for each of those pipes. If there is not enough bandwidth available, 
-                an isochronous pipe may be created with a bandwidth of zero. The software must 
-                then call SetPipePolicy to change the size of that pipe before it can be used 
-                for I/O.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @result     Returns kIOReturnExclusiveAccess if some other task has the device opened already,
-                kIOReturnError if the connection with the kernel cannot be established or
-                kIOReturnSuccess if successful.
-	*/
-
-    IOReturn (*USBInterfaceOpen)(void *self);
-    
-    /*!
-    @function USBInterfaceClose
-    @abstract   Closes the task's connection to the IOUSBInterface.
-    @discussion Releases the client's exclusive access to the IOUSBInterface.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
-
-    IOReturn (*USBInterfaceClose)(void *self);
-    
-    /*!
-    @function GetInterfaceClass
-    @abstract   Returns the USB Class of the interface  (bInterfaceClass).
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      intfClass Pointer to UInt8 to hold the interface Class.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
-
-    IOReturn (*GetInterfaceClass)(void *self, UInt8 *intfClass);
-    
-    /*!
-    @function GetInterfaceSubClass
-    @abstract   Returns the USB Subclass of the interface (bInterfaceSubClass).
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      intfSubClass Pointer to UInt8 to hold the interface Subclass.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
 
-    IOReturn (*GetInterfaceSubClass)(void *self, UInt8 *intfSubClass);
-    
-    /*!
-    @function GetInterfaceProtocol
-    @abstract   Returns the USB Protocol of the interface (bInterfaceProtocol).
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      intfProtocol Pointer to UInt8 to hold the interface Protocol.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
-
-    IOReturn (*GetInterfaceProtocol)(void *self, UInt8 *intfProtocol);
-    
     /*!
-    @function GetDeviceVendor
-    @abstract   Returns the USB Vendor ID (idVendor) of the device of which this interface is a part.
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      devVendor Pointer to UInt16 to hold the vendorID.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
-
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    
-    /*!
-    @function GetDeviceProduct
-    @abstract   Returns the USB Product ID (idProduct) of the device of which this interface is a part.
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      devProduct Pointer to UInt16 to hold the ProductID.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetInterfaceNumber
+       @abstract   Returns the interface number (zero-based index) of this interface within the current configuration of the device.
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      intfNumber Pointer to UInt8 to hold the interface number.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    
-    /*!
-    @function GetDeviceReleaseNumber
-    @abstract   Returns the Device Release Number (bcdDevice) of the device of which this interface is a part.
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      devRelNum Pointer to UInt16 to hold the Release Number.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
 
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    
     /*!
-    @function GetConfigurationValue
-    @abstract   Returns the current configuration value set in the device (the interface will be part of that configuration.)
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      configVal Pointer to UInt8 to hold the configuration value.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetAlternateSetting
+       @abstract   Returns the alternate setting currently selected in this interface.
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      intfAltSetting Pointer to UInt8 to hold the alternate setting value.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
-    IOReturn (*GetConfigurationValue)(void *self, UInt8 *configVal);
-    
-    /*!
-    @function GetInterfaceNumber
-    @abstract   Returns the interface number (zero-based index) of this interface within the current configuration of the device.
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      intfNumber Pointer to UInt8 to hold the interface number.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
 
-    IOReturn (*GetInterfaceNumber)(void *self, UInt8 *intfNumber);
-    
     /*!
-    @function GetAlternateSetting
-    @abstract   Returns the alternate setting currently selected in this interface.
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      intfAltSetting Pointer to UInt8 to hold the alternate setting value.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function GetNumEndpoints
+       @abstract   Returns the number of endpoints in this interface.
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      intfNumEndpoints Pointer to UInt8 to hold the number of endpoints.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
-    IOReturn (*GetAlternateSetting)(void *self, UInt8 *intfAltSetting);
-    
-    /*!
-    @function GetNumEndpoints
-    @abstract   Returns the number of endpoints in this interface.
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      intfNumEndpoints Pointer to UInt8 to hold the number of endpoints.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
 
-    IOReturn (*GetNumEndpoints)(void *self, UInt8 *intfNumEndpoints);
-    
     /*!
-    @function GetLocationID
-    @abstract   Returns the location ID.
-    @discussion The location ID is a 32 bit number which is unique among all USB devices in the system, and which 
-                will not change on a system reboot unless the topology of the bus itself changes.  The interface 
+       @function GetLocationID
+       @abstract   Returns the location ID.
+       @discussion The location ID is a 32 bit number which is unique among all USB devices in the system, and which
+                will not change on a system reboot unless the topology of the bus itself changes.  The interface
                 does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      locationID Pointer to UInt32 to hold the location ID.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      locationID Pointer to UInt32 to hold the location ID.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
 
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    
     /*!
-    @function GetDevice
-    @abstract   Returns the device of which this interface is part.
-    @discussion The interface does not have to be open to use this function. The returned device can be used to 
+       @function GetDevice
+       @abstract   Returns the device of which this interface is part.
+       @discussion The interface does not have to be open to use this function. The returned device can be used to
                 create a CFPlugin to talk to the device.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      device Pointer to io_service_t to hold the result.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      device Pointer to io_service_t to hold the result.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
 
-    IOReturn (*GetDevice)(void *self, io_service_t *device);
-    
     /*!
-    @function SetAlternateInterface
-    @abstract   Changes the AltInterface setting.
-    @discussion The interface must be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      alternateSetting The new alternate setting for the interface.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @function SetAlternateInterface
+       @abstract   Changes the AltInterface setting.
+       @discussion The interface must be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      alternateSetting The new alternate setting for the interface.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
 
-    IOReturn (*SetAlternateInterface)(void *self, UInt8 alternateSetting);
-    
     /*!
-    @function GetBusFrameNumber
-    @abstract   Gets the current frame number of the bus to which the interface and its device are attached.
-    @discussion The interface does not have to be open to use this function.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      frame Pointer to UInt64 to hold the frame number.
-    @param      atTime Pointer to an AbsoluteTime, which should be within 1ms of the time when the bus frame 
+       @function GetBusFrameNumber
+       @abstract   Gets the current frame number of the bus to which the interface and its device are attached.
+       @discussion The interface does not have to be open to use this function.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      frame Pointer to UInt64 to hold the frame number.
+       @param      atTime Pointer to an AbsoluteTime, which should be within 1ms of the time when the bus frame
                 number was attained.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
 
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    
     /*!
-    @function ControlRequest
-    @abstract   Sends a USB request on a control pipe.
-    @discussion If the request is a standard request which will change the state of the device, the device must 
+       @function ControlRequest
+       @abstract   Sends a USB request on a control pipe.
+       @discussion If the request is a standard request which will change the state of the device, the device must
                 be open, which means you should be using the IOUSBDeviceInterface for this command.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index of the control pipe to use. Use zero for the default control pipe on the device.
-    @param      req Pointer to an IOUSBDevRequest containing the request.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-				kIOReturnAborted if the thread is interrupted before the call completes, 
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index of the control pipe to use. Use zero for the default control pipe on the device.
+       @param      req Pointer to an IOUSBDevRequest containing the request.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                                kIOReturnAborted if the thread is interrupted before the call completes,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
 
-    IOReturn (*ControlRequest)(void *self, UInt8 pipeRef, IOUSBDevRequest *req);
-    
     /*!
-    @function ControlRequestAsync
-    @abstract   Sends an asynchronous USB request on a control pipe. 
-    @discussion Use pipeRef=0 for the default device control pipe.  If the request is a standard request which will 
-                change the state of the device, the device must be open, which means you should be using the 
+       @function ControlRequestAsync
+       @abstract   Sends an asynchronous USB request on a control pipe.
+       @discussion Use pipeRef=0 for the default device control pipe.  If the request is a standard request which will
+                change the state of the device, the device must be open, which means you should be using the
                 IOUSBDeviceInterface for this command.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index of the control pipe to use. Use zero for the default control pipe on the device.
-    @param      req Pointer to an IOUSBDevRequest containing the request.
-	 @param     callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually transferred.
-	 			A message addressed to this callback is posted to the Async 
-                port upon completion.
-    @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-                kIOReturnNotOpen if the interface is not open for exclusive access, or kIOUSBNoAsyncPortErr if no 
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index of the control pipe to use. Use zero for the default control pipe on the device.
+       @param      req Pointer to an IOUSBDevRequest containing the request.
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually transferred. A message addressed to this callback is posted to the Async port upon completion.
+       @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                kIOReturnNotOpen if the interface is not open for exclusive access, or kIOUSBNoAsyncPortErr if no
                 Async port has been created for this interface.
-	*/
+     */
+
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
 
-    IOReturn (*ControlRequestAsync)(void *self, UInt8 pipeRef, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    
     /*!
-    @function GetPipeProperties
-    @abstract   Gets the properties for a pipe.
-    @discussion Once an interface is opened, all of the pipes in that interface get created by the kernel. The number
-                of pipes can be retrieved by GetNumEndpoints. The client can then get the properties of any pipe 
+       @function GetPipeProperties
+       @abstract   Gets the properties for a pipe.
+       @discussion Once an interface is opened, all of the pipes in that interface get created by the kernel. The number
+                of pipes can be retrieved by GetNumEndpoints. The client can then get the properties of any pipe
                 using an index of 1 to GetNumEndpoints. Pipe 0 is the default control pipe in the device.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      direction Pointer to an UInt8 to get the direction of the pipe.
-    @param      number Pointer to an UInt8 to get the pipe number.
-    @param      transferType Pointer to an UInt8 to get the transfer type of the pipe.
-	@param      maxPacketSize Pointer to an UInt16 to get the maxPacketSize of the pipe. This maxPacketSize is the FULL maxPacketSize, which takes into account the multipler for HS Isoc pipes
-				and the burst and the multiplier for SS Isoc pipes. It could also have been adjusted by SetPipePolicy.
-    @param      interval Pointer to an UInt8 to get the interval for polling the pipe for data (in milliseconds).
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      direction Pointer to an UInt8 to get the direction of the pipe.
+       @param      number Pointer to an UInt8 to get the pipe number.
+       @param      transferType Pointer to an UInt8 to get the transfer type of the pipe.
+       @param      maxPacketSize Pointer to an UInt16 to get the maxPacketSize of the pipe. This maxPacketSize is the FULL maxPacketSize, which takes into account the multipler for HS Isoc pipes
+     and the burst and the multiplier for SS Isoc pipes. It could also have been adjusted by SetPipePolicy.
+       @param      interval Pointer to an UInt8 to get the interval for polling the pipe for data (in milliseconds).
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
 
-    IOReturn (*GetPipeProperties)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    
     /*!
-    @function GetPipeStatus
-    @abstract   Gets the current status of a pipe.
-    @discussion The interface must be open for the pipe to exist.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @result     Returns kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnNotOpen
-                if the interface is not open for exclusive access. Otherwise, the status of the pipe is returned. 
-                Returns kIOUSBPipeStalled if the pipe is stalled. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link 
+       @function GetPipeStatus
+       @abstract   Gets the current status of a pipe.
+       @discussion The interface must be open for the pipe to exist.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @result     Returns kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnNotOpen
+                if the interface is not open for exclusive access. Otherwise, the status of the pipe is returned.
+                Returns kIOUSBPipeStalled if the pipe is stalled. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
                 or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link for
                 more information.
-	*/
+     */
+
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
 
-    IOReturn (*GetPipeStatus)(void *self, UInt8 pipeRef);
-    
     /*!
-    @function AbortPipe
-    @abstract   Aborts any outstanding transactions on the pipe with status kIOReturnAborted.
-    @discussion If there are outstanding asynchronous transactions on the pipe, the callbacks will happen. 
+       @function AbortPipe
+       @abstract   Aborts any outstanding transactions on the pipe with status kIOReturnAborted.
+       @discussion If there are outstanding asynchronous transactions on the pipe, the callbacks will happen.
                 Note that this command will also clear the halted bit on the endpoint
-                in the controller, but will NOT clear the data toggle bit.  If you want to clear the data toggle bit as well, see @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link or 
+                in the controller, but will NOT clear the data toggle bit.  If you want to clear the data toggle bit as well, see @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link or
                 @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link for more information.  The interface must be open for the pipe to exist.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
 
-	*/
+     */
+
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
 
-    IOReturn (*AbortPipe)(void *self, UInt8 pipeRef);
-    
     /*!
-    @function ResetPipe
-    @abstract   Equivalent to ClearPipeStall.
-    @discussion The interface must be open for the pipe to exist.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @function ResetPipe
+       @abstract   Equivalent to ClearPipeStall.
+       @discussion The interface must be open for the pipe to exist.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
 
-    IOReturn (*ResetPipe)(void *self, UInt8 pipeRef);
-    
     /*!
-    @function ClearPipeStall
-    @abstract   Clears the halted bit and the data toggle bit on the pipe's endpoint in the controller.
-    @discussion This function also returns any outstanding transactions on the pipe with status kIOUSBTransactionReturned.
-                If there are outstanding asynchronous transactions on the pipe, the callbacks will happen. The data 
-                toggle may need to be resynchronized. The driver may handle this by sending a ClearFeature(ENDPOINT_HALT) 
-                to the default control pipe, specifying the device's endpoint for this pipe. See also 
+       @function ClearPipeStall
+       @abstract   Clears the halted bit and the data toggle bit on the pipe's endpoint in the controller.
+       @discussion This function also returns any outstanding transactions on the pipe with status kIOUSBTransactionReturned.
+                If there are outstanding asynchronous transactions on the pipe, the callbacks will happen. The data
+                toggle may need to be resynchronized. The driver may handle this by sending a ClearFeature(ENDPOINT_HALT)
+                to the default control pipe, specifying the device's endpoint for this pipe. See also
                 @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
 
-    IOReturn (*ClearPipeStall)(void *self, UInt8 pipeRef);
-    
     /*!
-    @function ReadPipe
-    @abstract   Reads data on a <b>BULK IN</b> or an <b>INTERRUPT</b> pipe.
-    @discussion The interface must be open for the pipe to exist.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints). 
-    @param      buf Buffer to hold the data.
-    @param      size On entry: a pointer to the size of the buffer pointed to by buf.
+       @function ReadPipe
+       @abstract   Reads data on a <b>BULK IN</b> or an <b>INTERRUPT</b> pipe.
+       @discussion The interface must be open for the pipe to exist.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      size On entry: a pointer to the size of the buffer pointed to by buf.
                 On exit: a pointer to the number of bytes actually read from the device.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
 
-    IOReturn (*ReadPipe)(void *self, UInt8 pipeRef, void *buf, UInt32 *size);
-    
     /*!
-    @function WritePipe
-    @abstract   Writes data on a <b>BULK OUT</b> or <b>INTERRUPT OUT</b> pipe.
-    @discussion The interface must be open for the pipe to exist.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data.
-    @param      size The size of the data buffer.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-				kIOReturnAborted if the thread is interrupted before the call completes, 
+       @function WritePipe
+       @abstract   Writes data on a <b>BULK OUT</b> or <b>INTERRUPT OUT</b> pipe.
+       @discussion The interface must be open for the pipe to exist.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      size The size of the data buffer.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                                kIOReturnAborted if the thread is interrupted before the call completes,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
 
-    IOReturn (*WritePipe)(void *self, UInt8 pipeRef, void *buf, UInt32 size);
-    
     /*!
-    @function ReadPipeAsync
-    @abstract   Performs an asynchronous read on a <b>BULK IN</b> or an <b>INTERRUPT</b> pipe.
-    @discussion The interface must be open for the pipe to exist.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data.
-    @param      size The size of the buffer pointed to by buf.
-	@param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually read.
-	 			A message addressed to this callback is posted to the Async 
+       @function ReadPipeAsync
+       @abstract   Performs an asynchronous read on a <b>BULK IN</b> or an <b>INTERRUPT</b> pipe.
+       @discussion The interface must be open for the pipe to exist.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      size The size of the buffer pointed to by buf.
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually read. A message addressed to this callback is posted to the Async
                 port upon completion.
-    @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-				kIOReturnAborted if the thread is interrupted before the call completes, 
+       @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                                kIOReturnAborted if the thread is interrupted before the call completes,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
 
-    IOReturn (*ReadPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    
     /*!
-    @function WritePipeAsync
-    @abstract   Performs an asynchronous write on a <b>BULK OUT</b> or <b>INTERRUPT OUT</b> pipe.
-    @discussion The interface must be open for the pipe to exist.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data.
-    @param      size The size of the buffer pointed to by buf.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually written.
-	 			A message addressed to this callback is posted to the Async 
+       @function WritePipeAsync
+       @abstract   Performs an asynchronous write on a <b>BULK OUT</b> or <b>INTERRUPT OUT</b> pipe.
+       @discussion The interface must be open for the pipe to exist.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      size The size of the buffer pointed to by buf.
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually written. A message addressed to this callback is posted to the Async
                 port upon completion.
-    @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
 
-    IOReturn (*WritePipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    
     /*!
-    @function ReadIsochPipeAsync
-    @abstract   Performs a read on an <b>ISOCHRONOUS</b> pipe.
-    @discussion The interface must be open for the pipe to exist.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data.
-    @param      frameStart The bus frame number on which to start the read (obtained from GetBusFrameNumber).
-    @param      numFrames The number of frames for which to transfer data.
-    @param      frameList A pointer to an array of IOUSBIsocFrame structures describing the frames.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the framelist pointer, which can be used to associate the completion with a particular request.
-	 			A message addressed to this callback is posted to the Async port upon completion.
-    @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @function ReadIsochPipeAsync
+       @abstract   Performs a read on an <b>ISOCHRONOUS</b> pipe.
+       @discussion The interface must be open for the pipe to exist.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      frameStart The bus frame number on which to start the read (obtained from GetBusFrameNumber).
+       @param      numFrames The number of frames for which to transfer data.
+       @param      frameList A pointer to an array of IOUSBIsocFrame structures describing the frames.
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the framelist pointer, which can be used to associate the completion with a particular request. A message addressed to this callback is posted to the Async
+                port upon completion.
+       @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
 
-    IOReturn (*ReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-                                  
     /*!
-    @function WriteIsochPipeAsync
-    @abstract   Performs an asynchronous write on an <b>ISOCHRONOUS</b> pipe.
-    @discussion The interface must be open for the pipe to exist.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data.
-    @param      frameStart The bus frame number on which to start the write (obtained from GetBusFrameNumber).
-    @param      numFrames The number of frames for which to transfer data.
-    @param      frameList A pointer to an array of IOUSBIsocFrame structures describing the frames.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the framelist pointer, which can be used to associate the completion with a particular request.
-	 			A message addressed to this callback is posted to the Async 
+       @function WriteIsochPipeAsync
+       @abstract   Performs an asynchronous write on an <b>ISOCHRONOUS</b> pipe.
+       @discussion The interface must be open for the pipe to exist.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      frameStart The bus frame number on which to start the write (obtained from GetBusFrameNumber).
+       @param      numFrames The number of frames for which to transfer data.
+       @param      frameList A pointer to an array of IOUSBIsocFrame structures describing the frames.
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the framelist pointer, which can be used to associate the completion with a particular request. A message addressed to this callback is posted to the Async
                 port upon completion.
-    @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+       @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
                 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
 
-    IOReturn (*WriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-} IOUSBInterfaceInterface;
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+} IOUSBInterfaceInterface100;
 
+/*!
+   @interface IOUSBInterfaceInterface182
+   @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
+        version 1.8.2 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface and
+        some new functions that are available on Mac OS X version 10.0.4 and later.
+   @super  IOUSBInterfaceInterface
+ */
 
+typedef struct IOUSBInterfaceStruct182
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+
+    /*!
+       @function ControlRequestTO
+       @abstract   Sends a USB request on a control pipe.
+       @discussion The IOUSBDevRequestTO structure allows the client to specify timeout values for this request.  If
+                the request is a standard request which will change the state of the device, the device must be open,
+                which means you should be using the IOUSBDeviceInterface for this command.
+       @availability This function is only available with IOUSBInterfaceInterface182 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index of the control pipe to use. Use zero for the default control pipe on the device.
+       @param      req Pointer to an IOUSBDevRequestTO containing the request.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+                                kIOReturnAborted if the thread is interrupted before the call completes,
+                kIOReturnNotOpen if the interface is not open for exclusive access.
+     */
 
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
 
+    /*!
+       @function ControlRequestAsyncTO
+       @abstract   Sends an asynchronous USB request on a control pipe.
+       @discussion The IOUSBDevRequestTO structure allows the client to specify timeout values for this request. Use
+                pipeRef=0 for the default device control pipe.  If the request is a standard request which will
+                change the state of the device, the device must be open, which means you should be using the
+                IOUSBDeviceInterface for this command.
+       @availability This function is only available with IOUSBInterfaceInterface182 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index of the control pipe to use. Use zero for the default control pipe on the device.
+       @param      req Pointer to an IOUSBDevRequestTO containing the request.
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually transferred. A message addressed to this callback is posted to the Async
+                port upon completion.
+       @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+                kIOReturnNotOpen if the interface is not open for exclusive access.
+     */
 
-	/*!
-    @interface IOUSBInterfaceInterface182
-    @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
-                version 1.8.2 and above.
-    @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface and
-                some new functions that are available on Mac OS X version 10.0.4 and later.
-    @super  IOUSBInterfaceInterface
-	*/
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
 
-typedef struct IOUSBInterfaceStruct182 {
-    IUNKNOWN_C_GUTS;
-    IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetInterfaceAsyncEventSource)(void *self);
-    IOReturn (*CreateInterfaceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetInterfaceAsyncPort)(void *self);
-    IOReturn (*USBInterfaceOpen)(void *self);
-    IOReturn (*USBInterfaceClose)(void *self);
-    IOReturn (*GetInterfaceClass)(void *self, UInt8 *intfClass);
-    IOReturn (*GetInterfaceSubClass)(void *self, UInt8 *intfSubClass);
-    IOReturn (*GetInterfaceProtocol)(void *self, UInt8 *intfProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetConfigurationValue)(void *self, UInt8 *configVal);
-    IOReturn (*GetInterfaceNumber)(void *self, UInt8 *intfNumber);
-    IOReturn (*GetAlternateSetting)(void *self, UInt8 *intfAltSetting);
-    IOReturn (*GetNumEndpoints)(void *self, UInt8 *intfNumEndpoints);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetDevice)(void *self, io_service_t *device);
-    IOReturn (*SetAlternateInterface)(void *self, UInt8 alternateSetting);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ControlRequest)(void *self, UInt8 pipeRef, IOUSBDevRequest *req);
-    IOReturn (*ControlRequestAsync)(void *self, UInt8 pipeRef, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*GetPipeProperties)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*GetPipeStatus)(void *self, UInt8 pipeRef);
-    IOReturn (*AbortPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ResetPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ClearPipeStall)(void *self, UInt8 pipeRef);
-    IOReturn (*ReadPipe)(void *self, UInt8 pipeRef, void *buf, UInt32 *size);
-    IOReturn (*WritePipe)(void *self, UInt8 pipeRef, void *buf, UInt32 size);
-    IOReturn (*ReadPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-                                  
     /*!
-    @function ControlRequestTO
-    @abstract   Sends a USB request on a control pipe.
-    @discussion The IOUSBDevRequestTO structure allows the client to specify timeout values for this request.  If 
-                the request is a standard request which will change the state of the device, the device must be open,
-                which means you should be using the IOUSBDeviceInterface for this command.
-    @availability This function is only available with IOUSBInterfaceInterface182 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index of the control pipe to use. Use zero for the default control pipe on the device.
-    @param      req Pointer to an IOUSBDevRequestTO containing the request.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-				kIOReturnAborted if the thread is interrupted before the call completes, 
-                kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
-                              
-    IOReturn (*ControlRequestTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req);
-    
-    /*!
-    @function ControlRequestAsyncTO
-    @abstract   Sends an asynchronous USB request on a control pipe.
-    @discussion The IOUSBDevRequestTO structure allows the client to specify timeout values for this request. Use 
-                pipeRef=0 for the default device control pipe.  If the request is a standard request which will 
-                change the state of the device, the device must be open, which means you should be using the 
-                IOUSBDeviceInterface for this command.
-    @availability This function is only available with IOUSBInterfaceInterface182 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index of the control pipe to use. Use zero for the default control pipe on the device.
-    @param      req Pointer to an IOUSBDevRequestTO containing the request.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually transferred.
-	 			A message addressed to this callback is posted to the Async 
-                port upon completion.
-    @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-                kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+       @function ReadPipeTO
+       @abstract   Performs a read on a <b>BULK IN</b> pipe, specifying timeout values.
+       @discussion The interface must be open for the pipe to exist.
 
-    IOReturn (*ControlRequestAsyncTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    
-    /*!
-    @function ReadPipeTO
-    @abstract   Performs a read on a <b>BULK IN</b> pipe, specifying timeout values.
-    @discussion The interface must be open for the pipe to exist.
-    
-                If a timeout is specified and the request times out, the driver may need to resynchronize the data 
-                toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link 
+                If a timeout is specified and the request times out, the driver may need to resynchronize the data
+                toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
                 or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
-                
-                
-		Timeouts do not apply to interrupt pipes, so you should use the ReadPipe API to perform a read from 
+
+
+                Timeouts do not apply to interrupt pipes, so you should use the ReadPipe API to perform a read from
                 an interrupt pipe.
-    @availability This function is only available with IOUSBInterfaceInterface182 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data.
-    @param      size Pointer to the size of the buffer pointed to by buf.
-    @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no 
+       @availability This function is only available with IOUSBInterfaceInterface182 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      size Pointer to the size of the buffer pointed to by buf.
+       @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
                 data is transferred in this amount of time, the request will be aborted and returned.
-    @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if 
+       @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
                 the entire request is not completed in this amount of time, the request will be aborted and returned.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-				kIOReturnAborted if the thread is interrupted before the call completes, or
-                kIOReturnNotOpen if the interface is not open for exclusive access.  Returns kIOReturnBadArgument if timeout 
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                                kIOReturnAborted if the thread is interrupted before the call completes, or
+                kIOReturnNotOpen if the interface is not open for exclusive access.  Returns kIOReturnBadArgument if timeout
                 values are specified for an interrupt pipe.  If an error is returned, the size parameter is not updated and the buffer will
-				NOT contain any valid data.
-	*/
+                                NOT contain any valid data.
+     */
+
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
 
-    IOReturn (*ReadPipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 *size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    
     /*!
-    @function WritePipeTO
-    @abstract   Performs a write on a <b>BULK OUT</b> pipe, with specified timeout values.
-    @discussion The interface must be open for the pipe to exist.
-    
-                If a timeout is specified and the request times out, the driver may need to resynchronize the data 
-                toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link 
+       @function WritePipeTO
+       @abstract   Performs a write on a <b>BULK OUT</b> pipe, with specified timeout values.
+       @discussion The interface must be open for the pipe to exist.
+
+                If a timeout is specified and the request times out, the driver may need to resynchronize the data
+                toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
                 or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
-    @availability This function is only available with IOUSBInterfaceInterface182 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data.
-    @param      size The size of the buffer pointed to by buf.
-    @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no 
+       @availability This function is only available with IOUSBInterfaceInterface182 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      size The size of the buffer pointed to by buf.
+       @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
                 data is transferred in this amount of time, the request will be aborted and returned.
-    @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if 
+       @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
                 the entire request is not completed in this amount of time, the request will be aborted and returned.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-				kIOReturnAborted if the thread is interrupted before the call completes, or
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+                                kIOReturnAborted if the thread is interrupted before the call completes, or
                 kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
 
-    IOReturn (*WritePipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    
     /*!
-    @function ReadPipeAsyncTO
-    @abstract   Performs an asynchronous read on a <b>BULK IN </b>pipe, with specified timeout values.
-    @discussion The interface must be open for the pipe to exist.
-    
-                If a timeout is specified and the request times out, the driver may need to resynchronize the data 
-                toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link 
+       @function ReadPipeAsyncTO
+       @abstract   Performs an asynchronous read on a <b>BULK IN </b>pipe, with specified timeout values.
+       @discussion The interface must be open for the pipe to exist.
+
+                If a timeout is specified and the request times out, the driver may need to resynchronize the data
+                toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
                 or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
-                
-                Timeouts do not apply to interrupt pipes, so you should use the ReadPipeAsync API to perform an 
+
+                Timeouts do not apply to interrupt pipes, so you should use the ReadPipeAsync API to perform an
                 asynchronous read from an interrupt pipe.
-    @availability This function is only available with IOUSBInterfaceInterface182 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data.
-    @param      size The size of the buffer pointed to by buf.
-    @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no 
+       @availability This function is only available with IOUSBInterfaceInterface182 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      size The size of the buffer pointed to by buf.
+       @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
                 data is transferred in this amount of time, the request will be aborted and returned.
-    @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if 
+       @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
                 the entire request is not completed in this amount of time, the request will be aborted and returned.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually read.
-	 			A message addressed to this callback is posted to the Async port 
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually read. A message addressed to this callback is posted to the Async port
                 upon completion.
-    @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-                kIOReturnNotOpen if the interface is not open for exclusive access.  Returns kIOReturnBadArgument if timeout 
-	 values are specified for an interrupt pipe.  If an error is returned, the size parameter is not updated and the buffer will
-	 NOT contain any valid data.
-	*/
+       @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+                kIOReturnNotOpen if the interface is not open for exclusive access.  Returns kIOReturnBadArgument if timeout
+         values are specified for an interrupt pipe.  If an error is returned, the size parameter is not updated and the buffer will
+         NOT contain any valid data.
+     */
+
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
 
-    IOReturn (*ReadPipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    
     /*!
-    @function WritePipeAsyncTO
-    @abstract   Performs an asynchronous write on a <b>BULK OUT</b> pipe, with specified timeout values.
-    @discussion The interface must be open for the pipe to exist.
-    
-                If a timeout is specified and the request times out, the driver may need to resynchronize the data 
-                toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link 
+       @function WritePipeAsyncTO
+       @abstract   Performs an asynchronous write on a <b>BULK OUT</b> pipe, with specified timeout values.
+       @discussion The interface must be open for the pipe to exist.
+
+                If a timeout is specified and the request times out, the driver may need to resynchronize the data
+                toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
                 or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
-    @availability This function is only available with IOUSBInterfaceInterface182 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data.
-    @param      size The size of the buffer pointed to by buf.
-    @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no 
+       @availability This function is only available with IOUSBInterfaceInterface182 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data.
+       @param      size The size of the buffer pointed to by buf.
+       @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
                 data is transferred in this amount of time, the request will be aborted and returned.
-    @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if 
+       @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
                 the entire request is not completed in this amount of time, the request will be aborted and returned.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually written.
-	   			A message addressed to this callback is posted to the Async port 
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually written. A message addressed to this callback is posted to the Async port
                 upon completion.
-    @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+       @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
                 kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
 
-    IOReturn (*WritePipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    
     /*!
-    @function USBInterfaceGetStringIndex
-    @abstract   Returns the string index in the interface descriptor.
-    @discussion The interface does not have to be open to use this function.
-    @availability This function is only available with IOUSBInterfaceInterface182 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      si Pointer to UInt8 to hold the string index.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @function USBInterfaceGetStringIndex
+       @abstract   Returns the string index in the interface descriptor.
+       @discussion The interface does not have to be open to use this function.
+       @availability This function is only available with IOUSBInterfaceInterface182 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      si Pointer to UInt8 to hold the string index.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
-    IOReturn (*USBInterfaceGetStringIndex)(void *self, UInt8 *si);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
 } IOUSBInterfaceInterface182;
 
+/*!
+   @interface IOUSBInterfaceInterface183
+   @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
+        version 1.8.3 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
+        IOUSBInterfaceInterface182, and some new functions that are available on Mac OS X version 10.1
+        and later.
+   @super IOUSBInterfaceInterface182
+ */
 
-
-
-
-
-	/*!
-    @interface IOUSBInterfaceInterface183
-    @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
-                version 1.8.3 and above.
-    @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface, 
-                IOUSBInterfaceInterface182, and some new functions that are available on Mac OS X version 10.1 
-                and later.
-    @super IOUSBInterfaceInterface182
-	*/
-
-typedef struct IOUSBInterfaceStruct183 {
+typedef struct IOUSBInterfaceStruct183
+{
     IUNKNOWN_C_GUTS;
-    IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetInterfaceAsyncEventSource)(void *self);
-    IOReturn (*CreateInterfaceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetInterfaceAsyncPort)(void *self);
-    IOReturn (*USBInterfaceOpen)(void *self);
-    IOReturn (*USBInterfaceClose)(void *self);
-    IOReturn (*GetInterfaceClass)(void *self, UInt8 *intfClass);
-    IOReturn (*GetInterfaceSubClass)(void *self, UInt8 *intfSubClass);
-    IOReturn (*GetInterfaceProtocol)(void *self, UInt8 *intfProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetConfigurationValue)(void *self, UInt8 *configVal);
-    IOReturn (*GetInterfaceNumber)(void *self, UInt8 *intfNumber);
-    IOReturn (*GetAlternateSetting)(void *self, UInt8 *intfAltSetting);
-    IOReturn (*GetNumEndpoints)(void *self, UInt8 *intfNumEndpoints);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetDevice)(void *self, io_service_t *device);
-    IOReturn (*SetAlternateInterface)(void *self, UInt8 alternateSetting);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ControlRequest)(void *self, UInt8 pipeRef, IOUSBDevRequest *req);
-    IOReturn (*ControlRequestAsync)(void *self, UInt8 pipeRef, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*GetPipeProperties)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*GetPipeStatus)(void *self, UInt8 pipeRef);
-    IOReturn (*AbortPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ResetPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ClearPipeStall)(void *self, UInt8 pipeRef);
-    IOReturn (*ReadPipe)(void *self, UInt8 pipeRef, void *buf, UInt32 *size);
-    IOReturn (*WritePipe)(void *self, UInt8 pipeRef, void *buf, UInt32 size);
-    IOReturn (*ReadPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ControlRequestTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req);
-    IOReturn (*ControlRequestAsyncTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*ReadPipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 *size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*WritePipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*ReadPipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*USBInterfaceGetStringIndex)(void *self, UInt8 *si);
-    
-    /*!
-    @function USBInterfaceOpenSeize
-    @abstract   Opens the IOUSBInterface for exclusive access.
-    @discussion If another client has the device open, an attempt is made to get that client to close it before 
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
+
+    /*!
+       @function USBInterfaceOpenSeize
+       @abstract   Opens the IOUSBInterface for exclusive access.
+       @discussion If another client has the device open, an attempt is made to get that client to close it before
                 returning.
-                
-                Before the client can issue commands that change the state of the device, it must have succeeded 
-                in opening the device. This establishes an exclusive link between the clients task and the actual 
+
+                Before the client can issue commands that change the state of the device, it must have succeeded
+                in opening the device. This establishes an exclusive link between the clients task and the actual
                 device.
-    @availability This function is only available with IOUSBInterfaceInterface183 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @result     Returns kIOReturnExclusiveAccess if some other task has the interface open already and refuses to 
+       @availability This function is only available with IOUSBInterfaceInterface183 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @result     Returns kIOReturnExclusiveAccess if some other task has the interface open already and refuses to
                 close it, kIOReturnError if the connection with the kernel cannot be established or kIOReturnSuccess
                 if successful.
-	*/
+     */
 
-    IOReturn (*USBInterfaceOpenSeize)(void *self);
+    IOReturn (* USBInterfaceOpenSeize)(void* self);
 } IOUSBInterfaceInterface183;
 
+/*!
+   @interface IOUSBInterfaceInterface190
+   @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
+        version 1.9 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
+        IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, and some new functions that are available
+        on Mac OS X version 10.2 and later.
+   @super IOUSBInterfaceInterface183
+ */
 
-
-
-
-
-	/*!
-    @interface IOUSBInterfaceInterface190
-    @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
-                version 1.9 and above.
-    @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface, 
-                IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, and some new functions that are available 
-                on Mac OS X version 10.2 and later.
-    @super IOUSBInterfaceInterface183
-	*/
-
-typedef struct IOUSBInterfaceStruct190 {
+typedef struct IOUSBInterfaceStruct190
+{
     IUNKNOWN_C_GUTS;
-    IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetInterfaceAsyncEventSource)(void *self);
-    IOReturn (*CreateInterfaceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetInterfaceAsyncPort)(void *self);
-    IOReturn (*USBInterfaceOpen)(void *self);
-    IOReturn (*USBInterfaceClose)(void *self);
-    IOReturn (*GetInterfaceClass)(void *self, UInt8 *intfClass);
-    IOReturn (*GetInterfaceSubClass)(void *self, UInt8 *intfSubClass);
-    IOReturn (*GetInterfaceProtocol)(void *self, UInt8 *intfProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetConfigurationValue)(void *self, UInt8 *configVal);
-    IOReturn (*GetInterfaceNumber)(void *self, UInt8 *intfNumber);
-    IOReturn (*GetAlternateSetting)(void *self, UInt8 *intfAltSetting);
-    IOReturn (*GetNumEndpoints)(void *self, UInt8 *intfNumEndpoints);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetDevice)(void *self, io_service_t *device);
-    IOReturn (*SetAlternateInterface)(void *self, UInt8 alternateSetting);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ControlRequest)(void *self, UInt8 pipeRef, IOUSBDevRequest *req);
-    IOReturn (*ControlRequestAsync)(void *self, UInt8 pipeRef, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*GetPipeProperties)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*GetPipeStatus)(void *self, UInt8 pipeRef);
-    IOReturn (*AbortPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ResetPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ClearPipeStall)(void *self, UInt8 pipeRef);
-    IOReturn (*ReadPipe)(void *self, UInt8 pipeRef, void *buf, UInt32 *size);
-    IOReturn (*WritePipe)(void *self, UInt8 pipeRef, void *buf, UInt32 size);
-    IOReturn (*ReadPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ControlRequestTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req);
-    IOReturn (*ControlRequestAsyncTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*ReadPipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 *size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*WritePipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*ReadPipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*USBInterfaceGetStringIndex)(void *self, UInt8 *si);
-    IOReturn (*USBInterfaceOpenSeize)(void *self);
-    
-    /*!
-    @function ClearPipeStallBothEnds
-    @abstract   Equivalent to ClearPipeStall.
-    @discussion This function is equivalent to ClearPipeStall except that it also attempts to clear the halt and
-                toggle bits on the device's endpoint for the pipe by sending a ClearFeature(ENDPOINT_HALT) to the 
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
+    IOReturn (* USBInterfaceOpenSeize)(void* self);
+
+    /*!
+       @function ClearPipeStallBothEnds
+       @abstract   Equivalent to ClearPipeStall.
+       @discussion This function is equivalent to ClearPipeStall except that it also attempts to clear the halt and
+                toggle bits on the device's endpoint for the pipe by sending a ClearFeature(ENDPOINT_HALT) to the
                 default control pipe in the device, specifying the endpoint for the pipe represented by pipeRef. For
-                most devices, this resynchronizes the data toggle between the two endpoints to ensure that there is 
+                most devices, this resynchronizes the data toggle between the two endpoints to ensure that there is
                 no loss of data.
-    @availability This function is only available with IOUSBInterfaceInterface190 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+       @availability This function is only available with IOUSBInterfaceInterface190 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
                 kIOReturnNotOpen if the interface is not open for exclusive access.
-	*/
+     */
+
+    IOReturn (* ClearPipeStallBothEnds)(void* self, UInt8 pipeRef);
 
-    IOReturn (*ClearPipeStallBothEnds)(void *self, UInt8 pipeRef);
-    
     /*!
-    @function SetPipePolicy
-    @abstract   Changes the amount of bandwidth of an isochronous pipe or interrupt pipe, or the polling interval of an interrupt pipe.
-    @discussion A pipe may be made smaller or larger (up to the maxPacketSize specified in the endpoint descriptor).
+       @function SetPipePolicy
+       @abstract   Changes the amount of bandwidth of an isochronous pipe or interrupt pipe, or the polling interval of an interrupt pipe.
+       @discussion A pipe may be made smaller or larger (up to the maxPacketSize specified in the endpoint descriptor).
                 When an interface is first opened, all pipes are created with their descriptor-supplied maxPacketSize.
                 For isochronous or interrupt pipes, if there is not enough bandwidth on the bus to allocate to the pipe, the pipe
-                is created with a reserved bandwidth of zero. Any attempts to transfer data on a pipe with zero 
-                bandwidth will result in a kIOReturnNoBandwidth error. The pipe must first be given some bandwidth 
+                is created with a reserved bandwidth of zero. Any attempts to transfer data on a pipe with zero
+                bandwidth will result in a kIOReturnNoBandwidth error. The pipe must first be given some bandwidth
                 using this call.  This can also be used to return bandwidth for an isochronous or an interrupt pipe.  If the driver
-				knows that the device will not be sending the maxPacketSize data, it can use this call to return that unused bandwidth to the
-				system.  If an interrupt pipe wants to change the polling interval, it can do so with this call.
-                
+                                knows that the device will not be sending the maxPacketSize data, it can use this call to return that unused bandwidth to the
+                                system.  If an interrupt pipe wants to change the polling interval, it can do so with this call.
+
                 The interface must be open for the pipe to exist.
-     
-    @availability This function is only available with IOUSBInterfaceInterface190 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      maxPacketSize The desired size for the isochronous or interrupt pipe. For Full Speed endpoints and High Speed endpoints which 
+       @availability This function is only available with IOUSBInterfaceInterface190 and above.
+       @param   self Pointer to the IOUSBInterfaceInterface.
+       @param   pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param   maxPacketSize The desired size for the isochronous or interrupt pipe. For Full Speed endpoints and High Speed endpoints which
                 are not High Bandwidth (i.e. only a single packet is transferred in a microframe), valid values are 0 through the maxPacketSize
                 defined in the endpoint descriptor. For High Speed High Bandwidth (i.e. 2 or 3 packets transferred in a microframe) and Super Speed endpoints,
                 valid values are 0 and the maxPacketSize of the endpoint. The maxPacketSize of the endpoint is calculated as the base maxPacketSize
                 multiplies by the burst size and the multiplier. See the USB 2.0 and the USB 3.0 specifications for more detail. Using a value of 0 for maxPacketSize
                 maintains the handle for the pipe but unreserves any bandwidth on the bus.
-	@param      maxInterval  applies only to interrupt endpoints. maxInterval has the same value as the bInterval field of the endpoint.
+       @param   maxInterval  applies only to interrupt endpoints. maxInterval has the same value as the bInterval field of the endpoint.
                 For Low Speed and Full Speed interrupt endpoints, it is the desired polling interval in milliseconds, up to a maximum of 128 ms.
                 The system can only poll devices powers of 2 (1, 2, 4, 8, 16, 32, 64, or 128 ms).
                 For High Speed and Super Speed endpoints, maxInterval is used as an exponent for a (2 ^ (maxInterval-1)) value representing the number
-                of 125uS microframes between service intervals. See the USB 2.0 and the USB 3.0 specifications for more info. The lower layers may 
+                of 125uS microframes between service intervals. See the USB 2.0 and the USB 3.0 specifications for more info. The lower layers may
                 schedule the endpoint for service at an interval value equal to or less than the value specified. A value of 0 is illegal.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-                kIOReturnNotOpen if the interface is not open for exclusive access.  May also return kIOReturnNoBandwidth 
-                if there is not enough bandwidth available on the bus, or kIOReturnBadArgument if the desired 
+       @result  Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+                kIOReturnNotOpen if the interface is not open for exclusive access.  May also return kIOReturnNoBandwidth
+                if there is not enough bandwidth available on the bus, or kIOReturnBadArgument if the desired
                 maxPacketSize is outside of the allowed range.
-	*/
+     */
+
+    IOReturn (* SetPipePolicy)(void* self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
 
-    IOReturn (*SetPipePolicy)(void *self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
-    
     /*!
-    @function GetBandwidthAvailable
-    @abstract   Returns the amount of bandwidth available on the bus for allocation to 
+       @function GetBandwidthAvailable
+       @abstract   Returns the amount of bandwidth available on the bus for allocation to
                 isochronous pipes.  If the device is a high speed device, it will be the number of bytes per microframe (125 �secs). If it is a full
-				speed device, it will be the number of bytes per frame (1ms)
-    @discussion This function is useful for determining the correct AltInterface setting as well as for using 
+                                speed device, it will be the number of bytes per frame (1ms)
+       @discussion This function is useful for determining the correct AltInterface setting as well as for using
                 SetPipePolicy.
-                
+
                 The interface does not have to be open to use this function.
-    @availability This function is only available with IOUSBInterfaceInterface190 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      bandwidth Pointer to UInt32 to hold the amount of bandwidth available (in bytes per 1ms frame).
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @availability This function is only available with IOUSBInterfaceInterface190 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      bandwidth Pointer to UInt32 to hold the amount of bandwidth available (in bytes per 1ms frame).
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetBandwidthAvailable)(void* self, UInt32* bandwidth);
 
-    IOReturn (*GetBandwidthAvailable)(void *self, UInt32 *bandwidth);
-    
     /*!
-    @function GetEndpointProperties
-    @abstract   Returns the transfer type, max packet size, and interval of a specified endpoint, whether or not 
+       @function GetEndpointProperties
+       @abstract   Returns the transfer type, max packet size, and interval of a specified endpoint, whether or not
                 the endpoint has a pipe currently established.
-    @discussion This function may be useful for determining which alternate interface to select when trying to 
+       @discussion This function may be useful for determining which alternate interface to select when trying to
                 balance bandwidth allocations among isochronous pipes.
-                
+
                 The interface does not have to be open to use this function.
-    @availability This function is only available with IOUSBInterfaceInterface190 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      alternateSetting Specifies the alternate setting within the current interface.
-    @param      endpointNumber Specifies the desired endpoint number.
-    @param      direction Specifies the desired direction.
-    @param      transferType Pointer to UInt8 to hold the endpoint's transfer type (kUSBControl, kUSBIsoc, etc).
-    @param      maxPacketSize Pointer to UInt16 to hold the maxPacketSize of the endpoint.
-    @param      interval Pointer to UInt8 to hold the polling interval for interrupt endpoints.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+       @availability This function is only available with IOUSBInterfaceInterface190 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      alternateSetting Specifies the alternate setting within the current interface.
+       @param      endpointNumber Specifies the desired endpoint number.
+       @param      direction Specifies the desired direction.
+       @param      transferType Pointer to UInt8 to hold the endpoint's transfer type (kUSBControl, kUSBIsoc, etc).
+       @param      maxPacketSize Pointer to UInt16 to hold the maxPacketSize of the endpoint.
+       @param      interval Pointer to UInt8 to hold the polling interval for interrupt endpoints.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
 
-    IOReturn (*GetEndpointProperties)(void *self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
+    IOReturn (* GetEndpointProperties)(void* self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
 } IOUSBInterfaceInterface190;
 
+/*!
+   @interface IOUSBInterfaceInterface192
+   @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
+        version 1.9.2 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
+        IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, and some new
+        functions that are available on Mac OS X version 10.2.3 and later.
+   @super IOUSBInterfaceInterface190
+ */
 
-
-
-
-	/*!
-    @interface IOUSBInterfaceInterface192
-    @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
-                version 1.9.2 and above.
-    @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface, 
-                IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, and some new 
-                functions that are available on Mac OS X version 10.2.3 and later.
-    @super IOUSBInterfaceInterface190
-	*/
-
-typedef struct IOUSBInterfaceStruct192 {
+typedef struct IOUSBInterfaceStruct192
+{
     IUNKNOWN_C_GUTS;
-    IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetInterfaceAsyncEventSource)(void *self);
-    IOReturn (*CreateInterfaceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetInterfaceAsyncPort)(void *self);
-    IOReturn (*USBInterfaceOpen)(void *self);
-    IOReturn (*USBInterfaceClose)(void *self);
-    IOReturn (*GetInterfaceClass)(void *self, UInt8 *intfClass);
-    IOReturn (*GetInterfaceSubClass)(void *self, UInt8 *intfSubClass);
-    IOReturn (*GetInterfaceProtocol)(void *self, UInt8 *intfProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetConfigurationValue)(void *self, UInt8 *configVal);
-    IOReturn (*GetInterfaceNumber)(void *self, UInt8 *intfNumber);
-    IOReturn (*GetAlternateSetting)(void *self, UInt8 *intfAltSetting);
-    IOReturn (*GetNumEndpoints)(void *self, UInt8 *intfNumEndpoints);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetDevice)(void *self, io_service_t *device);
-    IOReturn (*SetAlternateInterface)(void *self, UInt8 alternateSetting);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ControlRequest)(void *self, UInt8 pipeRef, IOUSBDevRequest *req);
-    IOReturn (*ControlRequestAsync)(void *self, UInt8 pipeRef, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*GetPipeProperties)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*GetPipeStatus)(void *self, UInt8 pipeRef);
-    IOReturn (*AbortPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ResetPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ClearPipeStall)(void *self, UInt8 pipeRef);
-    IOReturn (*ReadPipe)(void *self, UInt8 pipeRef, void *buf, UInt32 *size);
-    IOReturn (*WritePipe)(void *self, UInt8 pipeRef, void *buf, UInt32 size);
-    IOReturn (*ReadPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ControlRequestTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req);
-    IOReturn (*ControlRequestAsyncTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*ReadPipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 *size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*WritePipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*ReadPipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*USBInterfaceGetStringIndex)(void *self, UInt8 *si);
-    IOReturn (*USBInterfaceOpenSeize)(void *self);
-    IOReturn (*ClearPipeStallBothEnds)(void *self, UInt8 pipeRef);
- 	IOReturn (*SetPipePolicy)(void *self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
- 	IOReturn (*GetBandwidthAvailable)(void *self, UInt32 *bandwidth);
- 	IOReturn (*GetEndpointProperties)(void *self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-
-    /*!
-    @function LowLatencyReadIsochPipeAsync
-    @abstract   Performs an asynchronous read on a isochronous pipe and updates the frame list at primary interrupt time.
-    @discussion The LowLatencyReadIsochPipeAsync() and LowLatencyWriteIsochPipeAsync() 
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
+    IOReturn (* USBInterfaceOpenSeize)(void* self);
+    IOReturn (* ClearPipeStallBothEnds)(void* self, UInt8 pipeRef);
+    IOReturn (* SetPipePolicy)(void* self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
+    IOReturn (* GetBandwidthAvailable)(void* self, UInt32* bandwidth);
+    IOReturn (* GetEndpointProperties)(void* self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+
+    /*!
+       @function LowLatencyReadIsochPipeAsync
+       @abstract   Performs an asynchronous read on a isochronous pipe and updates the frame list at primary interrupt time.
+       @discussion The LowLatencyReadIsochPipeAsync() and LowLatencyWriteIsochPipeAsync()
                 calls are analogous to ReadIsochPipeAsync() and WriteIsochPipeAsync(). They differ in that the frame
                 list data is updated at <em>primary interrupt time</em>. This means that the client can inspect the
-                frStatus and frActCount fields as soon as the transaction completes, without having to wait for the 
-                callback to happen (depending on the value of updateFrequency). The callback will still happen when 
+                frStatus and frActCount fields as soon as the transaction completes, without having to wait for the
+                callback to happen (depending on the value of updateFrequency). The callback will still happen when
                 all the frames have been received.
-                
-                The client can specify how often the USB stack should update the frame list data by specifying the 
-                updateFrequency: this value can range from 0 - 8. If the value is between 1 and 8, the 
-                frame list will be updated every updateFrequency milliseconds. If the value is 0, the 
+
+                The client can specify how often the USB stack should update the frame list data by specifying the
+                updateFrequency: this value can range from 0 - 8. If the value is between 1 and 8, the
+                frame list will be updated every updateFrequency milliseconds. If the value is 0, the
                 frame list will only be updated once all the frames in the transfer have been received. For example,
-                consider a transfer with numFrames equal to 64. If the update frequency is 4, the frame 
-                list data will be updated every 4 milliseconds. If the update frequency is 0, the frame list will 
-                only be updated at the end of the transfer, after the 64 frames have been sent or received. The 
-                difference between using an update frequency of 0 and using the non-low latency isoch calls is that 
-                in the former case, the frame list will be updated at primary interrupt time, while in the latter, 
-                it will be updated at secondary interrupt time. Regardless of the value of updateFrequency, 
+                consider a transfer with numFrames equal to 64. If the update frequency is 4, the frame
+                list data will be updated every 4 milliseconds. If the update frequency is 0, the frame list will
+                only be updated at the end of the transfer, after the 64 frames have been sent or received. The
+                difference between using an update frequency of 0 and using the non-low latency isoch calls is that
+                in the former case, the frame list will be updated at primary interrupt time, while in the latter,
+                it will be updated at secondary interrupt time. Regardless of the value of updateFrequency,
                 the frame list will <em>always</em> be updated on the last frame of a transfer.
-                
-                The rationale for adding this call is that because completion routines run on the USB Workloop, they 
-                can be scheduled to run a number of milliseconds after the USB transfer has finished. This latency 
-                is variable and depends on what other higher priority threads are running on the system. This latency 
-                presents a problem for applications, such as audio processing, that depend on receiving data, 
-                processing it, and sending it back out, and need to do this as fast as possible. Since applications 
-                that use isochronous data know when the data should be available, they can look at the frame list at 
+
+                The rationale for adding this call is that because completion routines run on the USB Workloop, they
+                can be scheduled to run a number of milliseconds after the USB transfer has finished. This latency
+                is variable and depends on what other higher priority threads are running on the system. This latency
+                presents a problem for applications, such as audio processing, that depend on receiving data,
+                processing it, and sending it back out, and need to do this as fast as possible. Since applications
+                that use isochronous data know when the data should be available, they can look at the frame list at
                 the expected time and note the frActCount and frStatus (and frTimeStamp
-                if needed) and determine how many valid bytes are in their data buffer and whether there was an 
+                if needed) and determine how many valid bytes are in their data buffer and whether there was an
                 error. They can then access their data buffer and process the actual data.
-                
-                In order to update the frame list at primary interrupt time and to allow the client to see that 
-                update, the frame list buffer needs to be shared between the kernel and user space. The same thing 
-                applies to the data buffer. This is a difference between the low latency isoch calls and the regular 
-                isoch calls. The LowLatencyCreateBuffer() call is used to pre-allocate the buffers. The 
-                client <em>must</em> use that call to allocate the data and the frame list buffers. The client can 
-                pass a portion of the buffer that was previously allocated. The USB stack will range-check the data 
-                and frame list buffers to make sure they are within the ranges of the buffers previously allocated. 
-                This allows the client, if it so desires, to allocate a large data buffer and pass portions of it to 
-                the read or write calls. The same applies to the frame list buffers. Of course, the client can also 
-                pre-allocate several data buffers and several frame list buffers and use those for each transfer. 
-                Once the transfer completes, the buffers can be reused in subsequent calls. When all transfers are 
-                finished, the client needs to call LowLatencyDestroyBuffer() for each buffer that was 
+
+                In order to update the frame list at primary interrupt time and to allow the client to see that
+                update, the frame list buffer needs to be shared between the kernel and user space. The same thing
+                applies to the data buffer. This is a difference between the low latency isoch calls and the regular
+                isoch calls. The LowLatencyCreateBuffer() call is used to pre-allocate the buffers. The
+                client <em>must</em> use that call to allocate the data and the frame list buffers. The client can
+                pass a portion of the buffer that was previously allocated. The USB stack will range-check the data
+                and frame list buffers to make sure they are within the ranges of the buffers previously allocated.
+                This allows the client, if it so desires, to allocate a large data buffer and pass portions of it to
+                the read or write calls. The same applies to the frame list buffers. Of course, the client can also
+                pre-allocate several data buffers and several frame list buffers and use those for each transfer.
+                Once the transfer completes, the buffers can be reused in subsequent calls. When all transfers are
+                finished, the client needs to call LowLatencyDestroyBuffer() for each buffer that was
                 created with LowLatencyCreateBuffer().
-                
-                The interface must be open for the pipe to exist. The buf pointer and the frameList 
-                pointer need to be pre-allocated using LowLatencyCreateBuffer(). 
+
+                The interface must be open for the pipe to exist. The buf pointer and the frameList
+                pointer need to be pre-allocated using LowLatencyCreateBuffer().
                 After using them, they should be freed using LowLatencyDestroyBuffer().
-    @availability This function is only available with IOUSBInterfaceInterface192 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data, previously allocated with LowLatencyCreateBuffer() 
+       @availability This function is only available with IOUSBInterfaceInterface192 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data, previously allocated with LowLatencyCreateBuffer()
                 using a kUSBLowLatencyReadBuffer type.
-    @param      frameStart The bus frame number on which to start the read (obtained from GetBusFrameNumber).
-    @param      numFrames The number of frames for which to transfer data.
-    @param      updateFrequency Specifies how often, in milliseconds, the frame list data should be updated. Valid 
+       @param      frameStart The bus frame number on which to start the read (obtained from GetBusFrameNumber).
+       @param      numFrames The number of frames for which to transfer data.
+       @param      updateFrequency Specifies how often, in milliseconds, the frame list data should be updated. Valid
                 range is 0 - 8. If 0, it means that the framelist should be updated at the end of the transfer.
-    @param      frameList A pointer to an array of IOUSBLowLatencyIsocFrame structures describing the frames.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the framelist pointer, which can be used to associate the completion with a particular request.
-	 			A message addressed to this callback is posted to 
+       @param      frameList A pointer to an array of IOUSBLowLatencyIsocFrame structures describing the frames.
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the framelist pointer, which can be used to associate the completion with a particular request. A message addressed to this callback is posted to
                 the Async port upon completion.
-    @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-                kIOReturnNotOpen if the interface is not open for exclusive access.  Will return kIOUSBLowLatencyBufferNotPreviouslyAllocated 
-                or kIOUSBLowLatencyFrameListNotPreviouslyAllocated if the buffer or the frameList were 
+       @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+                kIOReturnNotOpen if the interface is not open for exclusive access.  Will return kIOUSBLowLatencyBufferNotPreviouslyAllocated
+                or kIOUSBLowLatencyFrameListNotPreviouslyAllocated if the buffer or the frameList were
                 not previously allocated using LowLatencyCreateBuffer().
-	*/
-
-    IOReturn (*LowLatencyReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                         IOAsyncCallback1 callback, void *refcon);
-                                         
-	/*!
-    @function LowLatencyWriteIsochPipeAsync
-    @abstract   Performs an asynchronous write on an isochronous pipe and updates the frame list at primary interrupt time.
-    @discussion The LowLatencyReadIsochPipeAsync() and LowLatencyWriteIsochPipeAsync() 
-                calls are analogous to ReadIsochPipeAsync() and WriteIsochPipeAsync(). 
-                They differ in that the frame list data is updated at <em>primary interrupt time</em>. This means that 
-                the client can inspect the frStatus and frActCount fields as soon as the 
-                transaction completes, without having to wait for the callback to happen (depending on the value of 
-                updateFrequency). The callback will still happen when the all the frames have been received.
-                
-                The client can specify how often the USB stack should update the frame list data by specifying the 
-                updateFrequency: this value can range from 0 - 8. If the value is between 1 and 8, the 
-                frame list will be updated every updateFrequency milliseconds. If the value is 0, the 
-                frame list will only be updated once all the frames in the transfer have been received. For example, 
-                consider a transfer with numFrames equal to 64. If the update frequency is 4, the frame 
-                list data will be updated every 4 milliseconds. If the update frequency is 0, the frame list will 
-                only be updated at the end of the transfer, after the 64 frames have been sent or received. The 
-                difference between using an update frequency of 0 and using the non-low latency isoch calls is that 
-                in the former case, the frame list will be updated at primary interrupt time, while in the latter, 
-                it will be updated at secondary interrupt time. Regardless of the value of updateFrequency, 
-                the frame list will <em>always</em> be updated on the last frame of a transfer.
-                
-                The rationale for adding this call is that because completion routines run on the USB Workloop, 
-                they can be scheduled to run a number of milliseconds after the USB transfer has finished. This 
-                latency is variable and depends on what other higher priority threads are running on the system. 
-                This latency presents a problem for applications, such as audio processing, that depend on receiving 
-                data, processing it, and sending it back out, and need to do this as fast as possible. Since applications 
-                that use isochronous data know when the data should be available, they can look at the frame list at 
-                the expected time and note the frActCount and frStatus (and frTimeStamp 
-                if needed) and determine how many valid bytes are in their data buffer and whether there was an error. 
-                They can then access their data buffer and process the actual data.
-                
-                In order to update the frame list at primary interrupt time and to allow the client to see that 
-                update, the frame list buffer needs to be shared between the kernel and user space. The same thing 
-                applies to the data buffer. This is a difference between the low latency isoch calls and the regular 
-                isoch calls. The LowLatencyCreateBuffer() call is used to pre-allocate the buffers. The 
-                <em>client</em> must use that call to allocate the data and the frame list buffers. The client can 
-                pass a portion of the buffer that was previously allocated. The USB stack will range-check the data 
-                and frame list buffers to make sure they are within the ranges of the buffers previously allocated. 
-                This allows the client, if it so desires, to allocate a large data buffer and pass portions of it to 
-                the read or write calls. The same applies to the frame list buffers. Of course, the client can also 
-                pre-allocate several data buffers and several frame list buffers and use those for each transfer. 
-                Once the transfer completes, the buffers can be reused in subsequent calls. When all transfers are 
-                finished, the client needs to call LowLatencyDestroyBuffer() for each buffer that was 
-                created with LowLatencyCreateBuffer().
-                
-                 The interface must be open for the pipe to exist. The buf pointer and the frameList 
-                pointer need to be pre-allocated using LowLatencyCreateBuffer(). After using them, they 
-                should be freed using LowLatencyDestroyBuffer().
-    @availability This function is only available with IOUSBInterfaceInterface192 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-    @param      buf Buffer to hold the data, previously allocated with LowLatencyCreateBuffer() 
-                using a kUSBLowLatencyWriteBuffer type.
-    @param      frameStart The bus frame number on which to start the write (obtained from GetBusFrameNumber).
-    @param      numFrames The number of frames for which to transfer data.
-    @param      updateFrequency Specifies how often, in milliseconds, should the frame list data be updated. Valid 
-                range is 0 - 8. If 0, it means that the framelist should be updated at the end of the transfer.
-    @param      frameList A pointer to an array of IOUSBLowLatencyIsocFrame structures describing the frames.
-    @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the framelist pointer, which can be used to associate the completion with a particular request.
-	 			A message addressed to this callback is posted to 
-                the Async port upon completion.
-    @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-                kIOReturnNotOpen if the interface is not open for exclusive access.  Will return kIOUSBLowLatencyBufferNotPreviouslyAllocated 
-                or kIOUSBLowLatencyFrameListNotPreviouslyAllocated if the buffer or the frameList were 
-                not previously allocated using LowLatencyCreateBuffer().
-	*/
-
-    IOReturn (*LowLatencyWriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                          IOAsyncCallback1 callback, void *refcon);
-                                          
-	/*!
-    @function LowLatencyCreateBuffer
-    @abstract   Allocates a buffer of type bufferType.
-    @discussion This function allocates a buffer of type bufferType. The buffer can then be used with 
-                the LowLatencyIsochReadPipeAsync() or LowLatencyIsochWritePipeAsync() calls.
-                
-                The LowLatencyIsochReadPipeAsync() or LowLatencyIsochWritePipeAsync() calls 
-                require the clients to pre-allocate the data buffer and the frame list buffer parameters. This call 
-                is used to allocate those buffers. After the client is done using the buffers, they need to be 
-                released through the LowLatencyDestroyBuffer() call.
-                
-                If the buffer is to be used for reading data, the type passed in should be kUSBLowLatencyReadBuffer.
-                If the buffer is to be used for writing data, the type should be kUSBLowLatencyWriteBuffer. For
-                frame list data, the type should be kUSBLowLatencyFrameListBuffer.
-                
-                The client can create multiple data and frame list buffers, or it can allocate a large buffer and 
-                then use only a portion of the buffer in calls to LowLatencyReadIsochPipeAsync() 
-                or LowLatencyWriteIsochPipeAsync().
-                
-                The interface must be open for the pipe to exist.
-    @availability This function is only available with IOUSBInterfaceInterface192 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      buffer Pointer to a pointer that will receive the pointer to the buffer created by this call.
-    @param      size The size of the buffer to be created in bytes.
-    @param      bufferType Type of buffer: one of kUSBLowLatencyWriteBuffer, kUSBLowLatencyReadBuffer, 
-                or kUSBLowLatencyFrameListBuffer. See the documentation for USB.h.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-                kIOReturnNotOpen if the interface is not open for exclusive access.  If the buffer can't be allocated, 
-                it will return kIOReturnNoMemory.
-	*/
-
-    IOReturn (*LowLatencyCreateBuffer)(void * self, void **buffer, IOByteCount size, UInt32 bufferType);
-    
-    /*!
-    @function LowLatencyDestroyBuffer
-    @abstract   Releases a buffer that was previously allocated using LowLatencyCreateBuffer().
-    @discussion The interface must be open for the pipe to exist.
-    @availability This function is only available with IOUSBInterfaceInterface192 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      buffer Pointer to the buffer previously allocated using LowLatencyCreateBuffer().
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-                kIOReturnNotOpen if the interface is not open for exclusive access.  If the buffer was not previously 
-                allocated using LowLatencyCreateBuffer() it will return kIOReturnBadArgument. 
-	*/
-
-    IOReturn (*LowLatencyDestroyBuffer) (void * self, void * buffer );
-} IOUSBInterfaceInterface192;
-
-
-
-
-
-
-	/*!
-    @interface IOUSBInterfaceInterface197
-    @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
-                version 1.9.7 and above.
-    @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface, 
-                IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192, 
-                and some new functions that are available on Mac OS X version 10.2.5 and later.
-    @super IOUSBInterfaceInterface192
-	*/
-
-typedef struct IOUSBInterfaceStruct197 {
-    IUNKNOWN_C_GUTS;
-    IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetInterfaceAsyncEventSource)(void *self);
-    IOReturn (*CreateInterfaceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetInterfaceAsyncPort)(void *self);
-    IOReturn (*USBInterfaceOpen)(void *self);
-    IOReturn (*USBInterfaceClose)(void *self);
-    IOReturn (*GetInterfaceClass)(void *self, UInt8 *intfClass);
-    IOReturn (*GetInterfaceSubClass)(void *self, UInt8 *intfSubClass);
-    IOReturn (*GetInterfaceProtocol)(void *self, UInt8 *intfProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetConfigurationValue)(void *self, UInt8 *configVal);
-    IOReturn (*GetInterfaceNumber)(void *self, UInt8 *intfNumber);
-    IOReturn (*GetAlternateSetting)(void *self, UInt8 *intfAltSetting);
-    IOReturn (*GetNumEndpoints)(void *self, UInt8 *intfNumEndpoints);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetDevice)(void *self, io_service_t *device);
-    IOReturn (*SetAlternateInterface)(void *self, UInt8 alternateSetting);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ControlRequest)(void *self, UInt8 pipeRef, IOUSBDevRequest *req);
-    IOReturn (*ControlRequestAsync)(void *self, UInt8 pipeRef, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*GetPipeProperties)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*GetPipeStatus)(void *self, UInt8 pipeRef);
-    IOReturn (*AbortPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ResetPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ClearPipeStall)(void *self, UInt8 pipeRef);
-    IOReturn (*ReadPipe)(void *self, UInt8 pipeRef, void *buf, UInt32 *size);
-    IOReturn (*WritePipe)(void *self, UInt8 pipeRef, void *buf, UInt32 size);
-    IOReturn (*ReadPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                  IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ControlRequestTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req);
-    IOReturn (*ControlRequestAsyncTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*ReadPipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 *size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*WritePipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*ReadPipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*USBInterfaceGetStringIndex)(void *self, UInt8 *si);
-    IOReturn (*USBInterfaceOpenSeize)(void *self);
-    IOReturn (*ClearPipeStallBothEnds)(void *self, UInt8 pipeRef);
- 	IOReturn (*SetPipePolicy)(void *self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
- 	IOReturn (*GetBandwidthAvailable)(void *self, UInt32 *bandwidth);
- 	IOReturn (*GetEndpointProperties)(void *self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*LowLatencyReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                         IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*LowLatencyWriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                          IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*LowLatencyCreateBuffer)(void * self, void **buffer, IOByteCount size, UInt32 bufferType);
-    IOReturn (*LowLatencyDestroyBuffer) (void * self, void * buffer );
-
-    /*!
-    @function GetBusMicroFrameNumber
-    @abstract   Gets the current micro frame number of the bus to which the interface and its device are attached.
-    @discussion The interface does not have to be open to use this function.
-    @availability This function is only available with IOUSBInterfaceInterface197 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      microFrame Pointer to UInt64 to hold the microrame number.
-    @param      atTime Pointer to an AbsoluteTime, which should be within 1ms of the time when the bus frame number 
-                was attained.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+     */
 
-    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    
-    /*!
-    @function GetFrameListTime
-    @abstract   Returns the number of microseconds in each USB Frame.
-    @discussion This function can be used to determine whether the device is functioning in full speed or a high 
-                speed. In the case of a full speed device, the returned value will be kUSBFullSpeedMicrosecondsInFrame.  
-                In the case of a high speed device, the return value will be kUSBHighSpeedMicrosecondsInFrame.  
-                (This API should really be called GetUSBFrameTime).
-                
-                The interface does not have to be open to use this function.
-    @availability This function is only available with IOUSBInterfaceInterface197 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      microsecondsInFrame Pointer to UInt32 to hold the number of microseconds in each USB frame.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
+    IOReturn (* LowLatencyReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                              IOAsyncCallback1 callback, void* refcon);
 
-    IOReturn (*GetFrameListTime)(void *self, UInt32 *microsecondsInFrame);
-    
     /*!
-    @function GetIOUSBLibVersion
-    @abstract   Returns the version of the IOUSBLib and the version of the IOUSBFamily.
-    @discussion The interface does not have to be open to use this function.
-    @availability This function is only available with IOUSBInterfaceInterface197 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      ioUSBLibVersion Pointer to a NumVersion structure that on return will contain 
-                the version of the IOUSBLib.
-    @param      usbFamilyVersion Pointer to a NumVersion structure that on return will contain 
-                the version of the IOUSBFamily.
-    @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	*/
-
-    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-} IOUSBInterfaceInterface197;
-
-
-
-
-
-/*!
- @interface IOUSBInterfaceInterface220
- @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
- version 2.2.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
- IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192
- and IOUSBInterfaceInterface197, as well as some new functions that are available on Mac OS X version 10.4 and later.
- @super IOUSBInterfaceInterface197
- */
+       @function LowLatencyWriteIsochPipeAsync
+       @abstract   Performs an asynchronous write on an isochronous pipe and updates the frame list at primary interrupt time.
+       @discussion The LowLatencyReadIsochPipeAsync() and LowLatencyWriteIsochPipeAsync()
+            calls are analogous to ReadIsochPipeAsync() and WriteIsochPipeAsync().
+            They differ in that the frame list data is updated at <em>primary interrupt time</em>. This means that
+            the client can inspect the frStatus and frActCount fields as soon as the
+            transaction completes, without having to wait for the callback to happen (depending on the value of
+            updateFrequency). The callback will still happen when the all the frames have been received.
+
+            The client can specify how often the USB stack should update the frame list data by specifying the
+            updateFrequency: this value can range from 0 - 8. If the value is between 1 and 8, the
+            frame list will be updated every updateFrequency milliseconds. If the value is 0, the
+            frame list will only be updated once all the frames in the transfer have been received. For example,
+            consider a transfer with numFrames equal to 64. If the update frequency is 4, the frame
+            list data will be updated every 4 milliseconds. If the update frequency is 0, the frame list will
+            only be updated at the end of the transfer, after the 64 frames have been sent or received. The
+            difference between using an update frequency of 0 and using the non-low latency isoch calls is that
+            in the former case, the frame list will be updated at primary interrupt time, while in the latter,
+            it will be updated at secondary interrupt time. Regardless of the value of updateFrequency,
+            the frame list will <em>always</em> be updated on the last frame of a transfer.
+
+            The rationale for adding this call is that because completion routines run on the USB Workloop,
+            they can be scheduled to run a number of milliseconds after the USB transfer has finished. This
+            latency is variable and depends on what other higher priority threads are running on the system.
+            This latency presents a problem for applications, such as audio processing, that depend on receiving
+            data, processing it, and sending it back out, and need to do this as fast as possible. Since applications
+            that use isochronous data know when the data should be available, they can look at the frame list at
+            the expected time and note the frActCount and frStatus (and frTimeStamp
+            if needed) and determine how many valid bytes are in their data buffer and whether there was an error.
+            They can then access their data buffer and process the actual data.
+
+            In order to update the frame list at primary interrupt time and to allow the client to see that
+            update, the frame list buffer needs to be shared between the kernel and user space. The same thing
+            applies to the data buffer. This is a difference between the low latency isoch calls and the regular
+            isoch calls. The LowLatencyCreateBuffer() call is used to pre-allocate the buffers. The
+            <em>client</em> must use that call to allocate the data and the frame list buffers. The client can
+            pass a portion of the buffer that was previously allocated. The USB stack will range-check the data
+            and frame list buffers to make sure they are within the ranges of the buffers previously allocated.
+            This allows the client, if it so desires, to allocate a large data buffer and pass portions of it to
+            the read or write calls. The same applies to the frame list buffers. Of course, the client can also
+            pre-allocate several data buffers and several frame list buffers and use those for each transfer.
+            Once the transfer completes, the buffers can be reused in subsequent calls. When all transfers are
+            finished, the client needs to call LowLatencyDestroyBuffer() for each buffer that was
+            created with LowLatencyCreateBuffer().
+
+             The interface must be open for the pipe to exist. The buf pointer and the frameList
+            pointer need to be pre-allocated using LowLatencyCreateBuffer(). After using them, they
+            should be freed using LowLatencyDestroyBuffer().
+       @availability This function is only available with IOUSBInterfaceInterface192 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+       @param      buf Buffer to hold the data, previously allocated with LowLatencyCreateBuffer()
+            using a kUSBLowLatencyWriteBuffer type.
+       @param      frameStart The bus frame number on which to start the write (obtained from GetBusFrameNumber).
+       @param      numFrames The number of frames for which to transfer data.
+       @param      updateFrequency Specifies how often, in milliseconds, should the frame list data be updated. Valid
+            range is 0 - 8. If 0, it means that the framelist should be updated at the end of the transfer.
+       @param      frameList A pointer to an array of IOUSBLowLatencyIsocFrame structures describing the frames.
+       @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the framelist pointer, which can be used to associate the completion with a particular request. A message addressed to this callback is posted to
+            the Async port upon completion.
+       @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+            kIOReturnNotOpen if the interface is not open for exclusive access.  Will return kIOUSBLowLatencyBufferNotPreviouslyAllocated
+            or kIOUSBLowLatencyFrameListNotPreviouslyAllocated if the buffer or the frameList were
+            not previously allocated using LowLatencyCreateBuffer().
+     */
 
-typedef struct IOUSBInterfaceStruct220 {
-    IUNKNOWN_C_GUTS;
-    IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetInterfaceAsyncEventSource)(void *self);
-    IOReturn (*CreateInterfaceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetInterfaceAsyncPort)(void *self);
-    IOReturn (*USBInterfaceOpen)(void *self);
-    IOReturn (*USBInterfaceClose)(void *self);
-    IOReturn (*GetInterfaceClass)(void *self, UInt8 *intfClass);
-    IOReturn (*GetInterfaceSubClass)(void *self, UInt8 *intfSubClass);
-    IOReturn (*GetInterfaceProtocol)(void *self, UInt8 *intfProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetConfigurationValue)(void *self, UInt8 *configVal);
-    IOReturn (*GetInterfaceNumber)(void *self, UInt8 *intfNumber);
-    IOReturn (*GetAlternateSetting)(void *self, UInt8 *intfAltSetting);
-    IOReturn (*GetNumEndpoints)(void *self, UInt8 *intfNumEndpoints);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetDevice)(void *self, io_service_t *device);
-    IOReturn (*SetAlternateInterface)(void *self, UInt8 alternateSetting);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ControlRequest)(void *self, UInt8 pipeRef, IOUSBDevRequest *req);
-    IOReturn (*ControlRequestAsync)(void *self, UInt8 pipeRef, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*GetPipeProperties)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*GetPipeStatus)(void *self, UInt8 pipeRef);
-    IOReturn (*AbortPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ResetPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ClearPipeStall)(void *self, UInt8 pipeRef);
-    IOReturn (*ReadPipe)(void *self, UInt8 pipeRef, void *buf, UInt32 *size);
-    IOReturn (*WritePipe)(void *self, UInt8 pipeRef, void *buf, UInt32 size);
-    IOReturn (*ReadPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                   IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                    IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ControlRequestTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req);
-    IOReturn (*ControlRequestAsyncTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*ReadPipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 *size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*WritePipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*ReadPipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*USBInterfaceGetStringIndex)(void *self, UInt8 *si);
-    IOReturn (*USBInterfaceOpenSeize)(void *self);
-    IOReturn (*ClearPipeStallBothEnds)(void *self, UInt8 pipeRef);
-    IOReturn (*SetPipePolicy)(void *self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
-    IOReturn (*GetBandwidthAvailable)(void *self, UInt32 *bandwidth);
-    IOReturn (*GetEndpointProperties)(void *self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*LowLatencyReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                             IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*LowLatencyWriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                              IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*LowLatencyCreateBuffer)(void * self, void **buffer, IOByteCount size, UInt32 bufferType);
-    IOReturn (*LowLatencyDestroyBuffer) (void * self, void * buffer );
-    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    IOReturn (*GetFrameListTime)(void *self, UInt32 *microsecondsInFrame);
-    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
+    IOReturn (* LowLatencyWriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                               IOAsyncCallback1 callback, void* refcon);
 
     /*!
-        @function FindNextAssociatedDescriptor
-     @abstract   Find the next descriptor of the requested type associated with the interface.
-     @discussion The interface does not have to be open to use this function.
-     @availability This function is only available with IOUSBInterfaceInterface220 and above.
-     @param self Pointer to the IOUSBInterfaceInterface.
-     @param currentDescriptor Descriptor to start searching from, NULL to start from beginning of list.
-     @param descriptorType Descriptor type to search for, or kUSBAnyDesc to return any descriptor type.
-     @result Pointer to the descriptor, or NULL if no matching descriptors found.
-
+       @function LowLatencyCreateBuffer
+       @abstract   Allocates a buffer of type bufferType.
+       @discussion This function allocates a buffer of type bufferType. The buffer can then be used with
+            the LowLatencyIsochReadPipeAsync() or LowLatencyIsochWritePipeAsync() calls.
+
+            The LowLatencyIsochReadPipeAsync() or LowLatencyIsochWritePipeAsync() calls
+            require the clients to pre-allocate the data buffer and the frame list buffer parameters. This call
+            is used to allocate those buffers. After the client is done using the buffers, they need to be
+            released through the LowLatencyDestroyBuffer() call.
+
+            If the buffer is to be used for reading data, the type passed in should be kUSBLowLatencyReadBuffer.
+            If the buffer is to be used for writing data, the type should be kUSBLowLatencyWriteBuffer. For
+            frame list data, the type should be kUSBLowLatencyFrameListBuffer.
+
+            The client can create multiple data and frame list buffers, or it can allocate a large buffer and
+            then use only a portion of the buffer in calls to LowLatencyReadIsochPipeAsync()
+            or LowLatencyWriteIsochPipeAsync().
+
+            The interface must be open for the pipe to exist.
+       @availability This function is only available with IOUSBInterfaceInterface192 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      buffer Pointer to a pointer that will receive the pointer to the buffer created by this call.
+       @param      size The size of the buffer to be created in bytes.
+       @param      bufferType Type of buffer: one of kUSBLowLatencyWriteBuffer, kUSBLowLatencyReadBuffer,
+            or kUSBLowLatencyFrameListBuffer. See the documentation for USB.h.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+            kIOReturnNotOpen if the interface is not open for exclusive access.  If the buffer can't be allocated,
+            it will return kIOReturnNoMemory.
      */
 
-    IOUSBDescriptorHeader * (*FindNextAssociatedDescriptor)(void *self, const void *currentDescriptor, UInt8 descriptorType);
+    IOReturn (* LowLatencyCreateBuffer)(void* self, void** buffer, IOByteCount size, UInt32 bufferType);
 
     /*!
-        @function FindNextAltInterface
-     @discussion return alternate interface descriptor satisfying the requirements specified in request, or NULL if there aren't any.
-     discussion request is updated with the properties of the returned interface.
-     @param self Pointer to the IOUSBInterfaceInterface.
-     @param current interface descriptor to start searching from, NULL to start at alternate interface 0.
-     @param request specifies what properties an interface must have to match.
-     @result Pointer to a matching interface descriptor, or NULL if none match.
-     */
-    
-    IOUSBDescriptorHeader * (*FindNextAltInterface)(void *self, const void *current,
-                                                                 IOUSBFindInterfaceRequest *request);
-} IOUSBInterfaceInterface220;
-
-
-
-
-
-/*!
- @interface IOUSBInterfaceInterface245
- @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
- version 2.4.5 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
- IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
- IOUSBInterfaceInterface197 and IOUSBInterfaceInterface220, as well as some new functions that are available on 
- Mac OS X version 10.4.6 and later.
- @super IOUSBInterfaceInterface220
- */
-
-typedef struct IOUSBInterfaceStruct245 {
-    IUNKNOWN_C_GUTS;
-    IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetInterfaceAsyncEventSource)(void *self);
-    IOReturn (*CreateInterfaceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetInterfaceAsyncPort)(void *self);
-    IOReturn (*USBInterfaceOpen)(void *self);
-    IOReturn (*USBInterfaceClose)(void *self);
-    IOReturn (*GetInterfaceClass)(void *self, UInt8 *intfClass);
-    IOReturn (*GetInterfaceSubClass)(void *self, UInt8 *intfSubClass);
-    IOReturn (*GetInterfaceProtocol)(void *self, UInt8 *intfProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetConfigurationValue)(void *self, UInt8 *configVal);
-    IOReturn (*GetInterfaceNumber)(void *self, UInt8 *intfNumber);
-    IOReturn (*GetAlternateSetting)(void *self, UInt8 *intfAltSetting);
-    IOReturn (*GetNumEndpoints)(void *self, UInt8 *intfNumEndpoints);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetDevice)(void *self, io_service_t *device);
-    IOReturn (*SetAlternateInterface)(void *self, UInt8 alternateSetting);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ControlRequest)(void *self, UInt8 pipeRef, IOUSBDevRequest *req);
-    IOReturn (*ControlRequestAsync)(void *self, UInt8 pipeRef, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*GetPipeProperties)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*GetPipeStatus)(void *self, UInt8 pipeRef);
-    IOReturn (*AbortPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ResetPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ClearPipeStall)(void *self, UInt8 pipeRef);
-    IOReturn (*ReadPipe)(void *self, UInt8 pipeRef, void *buf, UInt32 *size);
-    IOReturn (*WritePipe)(void *self, UInt8 pipeRef, void *buf, UInt32 size);
-    IOReturn (*ReadPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                   IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                    IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ControlRequestTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req);
-    IOReturn (*ControlRequestAsyncTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*ReadPipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 *size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*WritePipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*ReadPipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*USBInterfaceGetStringIndex)(void *self, UInt8 *si);
-    IOReturn (*USBInterfaceOpenSeize)(void *self);
-    IOReturn (*ClearPipeStallBothEnds)(void *self, UInt8 pipeRef);
-    IOReturn (*SetPipePolicy)(void *self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
-    IOReturn (*GetBandwidthAvailable)(void *self, UInt32 *bandwidth);
-    IOReturn (*GetEndpointProperties)(void *self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*LowLatencyReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                             IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*LowLatencyWriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                              IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*LowLatencyCreateBuffer)(void * self, void **buffer, IOByteCount size, UInt32 bufferType);
-    IOReturn (*LowLatencyDestroyBuffer) (void * self, void * buffer );
-    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    IOReturn (*GetFrameListTime)(void *self, UInt32 *microsecondsInFrame);
-    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-    IOUSBDescriptorHeader * (*FindNextAssociatedDescriptor)(void *self, const void *currentDescriptor, UInt8 descriptorType);
-    IOUSBDescriptorHeader * (*FindNextAltInterface)(void *self, const void *current, IOUSBFindInterfaceRequest *request);
-} IOUSBInterfaceInterface245;
+       @function LowLatencyDestroyBuffer
+       @abstract   Releases a buffer that was previously allocated using LowLatencyCreateBuffer().
+       @discussion The interface must be open for the pipe to exist.
+       @availability This function is only available with IOUSBInterfaceInterface192 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      buffer Pointer to the buffer previously allocated using LowLatencyCreateBuffer().
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+                kIOReturnNotOpen if the interface is not open for exclusive access.  If the buffer was not previously
+                allocated using LowLatencyCreateBuffer() it will return kIOReturnBadArgument.
+     */
 
+    IOReturn (* LowLatencyDestroyBuffer)(void* self, void* buffer);
+} IOUSBInterfaceInterface192;
+
+/*!
+   @interface IOUSBInterfaceInterface197
+   @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
+        version 1.9.7 and above.
+   @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
+        IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
+        and some new functions that are available on Mac OS X version 10.2.5 and later.
+   @super IOUSBInterfaceInterface192
+ */
+
+typedef struct IOUSBInterfaceStruct197
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
+    IOReturn (* USBInterfaceOpenSeize)(void* self);
+    IOReturn (* ClearPipeStallBothEnds)(void* self, UInt8 pipeRef);
+    IOReturn (* SetPipePolicy)(void* self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
+    IOReturn (* GetBandwidthAvailable)(void* self, UInt32* bandwidth);
+    IOReturn (* GetEndpointProperties)(void* self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* LowLatencyReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                              IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyWriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                               IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyCreateBuffer)(void* self, void** buffer, IOByteCount size, UInt32 bufferType);
+    IOReturn (* LowLatencyDestroyBuffer)(void* self, void* buffer);
+
+    /*!
+       @function GetBusMicroFrameNumber
+       @abstract   Gets the current micro frame number of the bus to which the interface and its device are attached.
+       @discussion The interface does not have to be open to use this function.
+       @availability This function is only available with IOUSBInterfaceInterface197 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      microFrame Pointer to UInt64 to hold the microrame number.
+       @param      atTime Pointer to an AbsoluteTime, which should be within 1ms of the time when the bus frame number
+                was attained.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+
+    /*!
+       @function GetFrameListTime
+       @abstract   Returns the number of microseconds in each USB Frame.
+       @discussion This function can be used to determine whether the device is functioning in full speed or a high
+                speed. In the case of a full speed device, the returned value will be kUSBFullSpeedMicrosecondsInFrame.
+                In the case of a high speed device, the return value will be kUSBHighSpeedMicrosecondsInFrame.
+                (This API should really be called GetUSBFrameTime).
+
+                The interface does not have to be open to use this function.
+       @availability This function is only available with IOUSBInterfaceInterface197 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      microsecondsInFrame Pointer to UInt32 to hold the number of microseconds in each USB frame.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetFrameListTime)(void* self, UInt32* microsecondsInFrame);
+
+    /*!
+       @function GetIOUSBLibVersion
+       @abstract   Returns the version of the IOUSBLib and the version of the IOUSBFamily.
+       @discussion The interface does not have to be open to use this function.
+       @availability This function is only available with IOUSBInterfaceInterface197 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      ioUSBLibVersion Pointer to a NumVersion structure that on return will contain
+                the version of the IOUSBLib.
+       @param      usbFamilyVersion Pointer to a NumVersion structure that on return will contain
+                the version of the IOUSBFamily.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+} IOUSBInterfaceInterface197;
+
+/*!
+ @interface IOUSBInterfaceInterface220
+ @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
+ version 2.2.0 and above.
+ @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
+ IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192
+ and IOUSBInterfaceInterface197, as well as some new functions that are available on Mac OS X version 10.4 and later.
+ @super IOUSBInterfaceInterface197
+ */
+typedef struct IOUSBInterfaceStruct220
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
+    IOReturn (* USBInterfaceOpenSeize)(void* self);
+    IOReturn (* ClearPipeStallBothEnds)(void* self, UInt8 pipeRef);
+    IOReturn (* SetPipePolicy)(void* self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
+    IOReturn (* GetBandwidthAvailable)(void* self, UInt32* bandwidth);
+    IOReturn (* GetEndpointProperties)(void* self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* LowLatencyReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                              IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyWriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                               IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyCreateBuffer)(void* self, void** buffer, IOByteCount size, UInt32 bufferType);
+    IOReturn (* LowLatencyDestroyBuffer)(void* self, void* buffer);
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+    IOReturn (* GetFrameListTime)(void* self, UInt32* microsecondsInFrame);
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+
+    /*!
+        @function FindNextAssociatedDescriptor
+       @abstract   Find the next descriptor of the requested type associated with the interface.
+       @discussion The interface does not have to be open to use this function.
+       @availability This function is only available with IOUSBInterfaceInterface220 and above.
+       @param self Pointer to the IOUSBInterfaceInterface.
+       @param currentDescriptor Descriptor to start searching from, NULL to start from beginning of list.
+       @param descriptorType Descriptor type to search for, or kUSBAnyDesc to return any descriptor type.
+       @result Pointer to the descriptor, or NULL if no matching descriptors found.
+
+     */
+
+    IOUSBDescriptorHeader* (*FindNextAssociatedDescriptor)(void* self, const void* currentDescriptor, UInt8 descriptorType);
 
+    /*!
+        @function FindNextAltInterface
+       @discussion return alternate interface descriptor satisfying the requirements specified in request, or NULL if there aren't any.
+       discussion request is updated with the properties of the returned interface.
+       @param self Pointer to the IOUSBInterfaceInterface.
+       @param current interface descriptor to start searching from, NULL to start at alternate interface 0.
+       @param request specifies what properties an interface must have to match.
+       @result Pointer to a matching interface descriptor, or NULL if none match.
+     */
 
+    IOUSBDescriptorHeader* (*FindNextAltInterface)(void* self, const void* current,
+                                                   IOUSBFindInterfaceRequest * request);
+} IOUSBInterfaceInterface220;
 
+/*!
+ @interface IOUSBInterfaceInterface245
+ @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
+ version 2.4.5 and above.
+ @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
+ IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
+ IOUSBInterfaceInterface197 and IOUSBInterfaceInterface220, as well as some new functions that are available on
+ Mac OS X version 10.4.6 and later.
+ @super IOUSBInterfaceInterface220
+ */
+typedef struct IOUSBInterfaceStruct245
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
+    IOReturn (* USBInterfaceOpenSeize)(void* self);
+    IOReturn (* ClearPipeStallBothEnds)(void* self, UInt8 pipeRef);
+    IOReturn (* SetPipePolicy)(void* self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
+    IOReturn (* GetBandwidthAvailable)(void* self, UInt32* bandwidth);
+    IOReturn (* GetEndpointProperties)(void* self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* LowLatencyReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                              IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyWriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                               IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyCreateBuffer)(void* self, void** buffer, IOByteCount size, UInt32 bufferType);
+    IOReturn (* LowLatencyDestroyBuffer)(void* self, void* buffer);
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+    IOReturn (* GetFrameListTime)(void* self, UInt32* microsecondsInFrame);
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+    IOUSBDescriptorHeader* (*FindNextAssociatedDescriptor)(void* self, const void* currentDescriptor, UInt8 descriptorType);
+    IOUSBDescriptorHeader* (*FindNextAltInterface)(void* self, const void* current, IOUSBFindInterfaceRequest * request);
+} IOUSBInterfaceInterface245;
 
 /*!
  @interface IOUSBInterfaceInterface300
@@ -3632,101 +3557,266 @@
  version 3.0.0 and above.
  @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
  IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
- IOUSBInterfaceInterface197, IOUSBInterfaceInterface220 and IOUSBInterfaceInterface245, as well as some new functions 
+ IOUSBInterfaceInterface197, IOUSBInterfaceInterface220 and IOUSBInterfaceInterface245, as well as some new functions
  that are available on Mac OS X version 10.5 and later.
  @super IOUSBInterfaceInterface245
  */
-
-typedef struct IOUSBInterfaceStruct300 {
+typedef struct IOUSBInterfaceStruct300
+{
     IUNKNOWN_C_GUTS;
-    IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
-    CFRunLoopSourceRef (*GetInterfaceAsyncEventSource)(void *self);
-    IOReturn (*CreateInterfaceAsyncPort)(void *self, mach_port_t *port);
-    mach_port_t (*GetInterfaceAsyncPort)(void *self);
-    IOReturn (*USBInterfaceOpen)(void *self);
-    IOReturn (*USBInterfaceClose)(void *self);
-    IOReturn (*GetInterfaceClass)(void *self, UInt8 *intfClass);
-    IOReturn (*GetInterfaceSubClass)(void *self, UInt8 *intfSubClass);
-    IOReturn (*GetInterfaceProtocol)(void *self, UInt8 *intfProtocol);
-    IOReturn (*GetDeviceVendor)(void *self, UInt16 *devVendor);
-    IOReturn (*GetDeviceProduct)(void *self, UInt16 *devProduct);
-    IOReturn (*GetDeviceReleaseNumber)(void *self, UInt16 *devRelNum);
-    IOReturn (*GetConfigurationValue)(void *self, UInt8 *configVal);
-    IOReturn (*GetInterfaceNumber)(void *self, UInt8 *intfNumber);
-    IOReturn (*GetAlternateSetting)(void *self, UInt8 *intfAltSetting);
-    IOReturn (*GetNumEndpoints)(void *self, UInt8 *intfNumEndpoints);
-    IOReturn (*GetLocationID)(void *self, UInt32 *locationID);
-    IOReturn (*GetDevice)(void *self, io_service_t *device);
-    IOReturn (*SetAlternateInterface)(void *self, UInt8 alternateSetting);
-    IOReturn (*GetBusFrameNumber)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-    IOReturn (*ControlRequest)(void *self, UInt8 pipeRef, IOUSBDevRequest *req);
-    IOReturn (*ControlRequestAsync)(void *self, UInt8 pipeRef, IOUSBDevRequest *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*GetPipeProperties)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*GetPipeStatus)(void *self, UInt8 pipeRef);
-    IOReturn (*AbortPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ResetPipe)(void *self, UInt8 pipeRef);
-    IOReturn (*ClearPipeStall)(void *self, UInt8 pipeRef);
-    IOReturn (*ReadPipe)(void *self, UInt8 pipeRef, void *buf, UInt32 *size);
-    IOReturn (*WritePipe)(void *self, UInt8 pipeRef, void *buf, UInt32 size);
-    IOReturn (*ReadPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt32 size, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                   IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame *frameList,
-                                    IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*ControlRequestTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req);
-    IOReturn (*ControlRequestAsyncTO)(void *self, UInt8 pipeRef, IOUSBDevRequestTO *req, IOAsyncCallback1 callback, void *refCon);
-    IOReturn (*ReadPipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 *size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*WritePipeTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    IOReturn (*ReadPipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*WritePipeAsyncTO)(void *self, UInt8 pipeRef, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*USBInterfaceGetStringIndex)(void *self, UInt8 *si);
-    IOReturn (*USBInterfaceOpenSeize)(void *self);
-    IOReturn (*ClearPipeStallBothEnds)(void *self, UInt8 pipeRef);
-    IOReturn (*SetPipePolicy)(void *self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
-    IOReturn (*GetBandwidthAvailable)(void *self, UInt32 *bandwidth);
-    IOReturn (*GetEndpointProperties)(void *self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval);
-    IOReturn (*LowLatencyReadIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                             IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*LowLatencyWriteIsochPipeAsync)(void *self, UInt8 pipeRef, void *buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame *frameList,
-                                              IOAsyncCallback1 callback, void *refcon);
-    IOReturn (*LowLatencyCreateBuffer)(void * self, void **buffer, IOByteCount size, UInt32 bufferType);
-    IOReturn (*LowLatencyDestroyBuffer) (void * self, void * buffer );
-    IOReturn (*GetBusMicroFrameNumber)(void *self, UInt64 *microFrame, AbsoluteTime *atTime);
-    IOReturn (*GetFrameListTime)(void *self, UInt32 *microsecondsInFrame);
-    IOReturn (*GetIOUSBLibVersion)(void *self, NumVersion *ioUSBLibVersion, NumVersion *usbFamilyVersion);
-    IOUSBDescriptorHeader * (*FindNextAssociatedDescriptor)(void *self, const void *currentDescriptor, UInt8 descriptorType);
-    IOUSBDescriptorHeader * (*FindNextAltInterface)(void *self, const void *current, IOUSBFindInterfaceRequest *request);
-
-    /*!
-    @function GetBusFrameNumberWithTime
-    @abstract   Gets a recent frame number of the bus to which the device is attached, along with a system time corresponding to the start of that frame
-    @discussion The device does not have to be open to use this function.
-    @availability This function is only available with IOUSBInterfaceInterface300 and above.
-    @param      self Pointer to the IOUSBInterfaceInterface.
-    @param      frame Pointer to UInt64 to hold the frame number.
-    @param      atTime Pointer to a returned AbsoluteTime, which is the system time ("wall time") as close as possible to the beginning of that USB frame. The jitter on this value may be as much as 200 microseconds.
-	@result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnUnsupported is the bus doesn't support this function.
-	*/
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
+    IOReturn (* USBInterfaceOpenSeize)(void* self);
+    IOReturn (* ClearPipeStallBothEnds)(void* self, UInt8 pipeRef);
+    IOReturn (* SetPipePolicy)(void* self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
+    IOReturn (* GetBandwidthAvailable)(void* self, UInt32* bandwidth);
+    IOReturn (* GetEndpointProperties)(void* self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* LowLatencyReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                              IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyWriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                               IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyCreateBuffer)(void* self, void** buffer, IOByteCount size, UInt32 bufferType);
+    IOReturn (* LowLatencyDestroyBuffer)(void* self, void* buffer);
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+    IOReturn (* GetFrameListTime)(void* self, UInt32* microsecondsInFrame);
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+    IOUSBDescriptorHeader* (*FindNextAssociatedDescriptor)(void* self, const void* currentDescriptor, UInt8 descriptorType);
+    IOUSBDescriptorHeader* (*FindNextAltInterface)(void* self, const void* current, IOUSBFindInterfaceRequest * request);
+
+    /*!
+       @function GetBusFrameNumberWithTime
+       @abstract   Gets a recent frame number of the bus to which the device is attached, along with a system time corresponding to the start of that frame
+       @discussion The device does not have to be open to use this function.
+       @availability This function is only available with IOUSBInterfaceInterface300 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      frame Pointer to UInt64 to hold the frame number.
+       @param      atTime Pointer to a returned AbsoluteTime, which is the system time ("wall time") as close as possible to the beginning of that USB frame. The jitter on this value may be as much as 200 microseconds.
+        @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnUnsupported is the bus doesn't support this function.
+     */
 
-    IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
+    IOReturn (* GetBusFrameNumberWithTime)(void* self, UInt64* frame, AbsoluteTime* atTime);
 } IOUSBInterfaceInterface300;
 
+/*!
+ @interface IOUSBInterfaceInterface398
+ @abstract   The object you use to access a USB interface from user space, returned by the IOUSBFamily version 3.9.8 and above.
+ @discussion This object is functionally identical to IOUSBInterfaceInterface300 on macOS, and includes some new functions that are only available on iOS.
+ @super IOUSBInterfaceInterface300
+ */
+typedef struct IOUSBInterfaceStruct398
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
+    IOReturn (* USBInterfaceOpenSeize)(void* self);
+    IOReturn (* ClearPipeStallBothEnds)(void* self, UInt8 pipeRef);
+    IOReturn (* SetPipePolicy)(void* self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
+    IOReturn (* GetBandwidthAvailable)(void* self, UInt32* bandwidth);
+    IOReturn (* GetEndpointProperties)(void* self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* LowLatencyReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                              IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyWriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                               IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyCreateBuffer)(void* self, void** buffer, IOByteCount size, UInt32 bufferType);
+    IOReturn (* LowLatencyDestroyBuffer)(void* self, void* buffer);
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+    IOReturn (* GetFrameListTime)(void* self, UInt32* microsecondsInFrame);
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+    IOUSBDescriptorHeader* (*FindNextAssociatedDescriptor)(void* self, const void* currentDescriptor, UInt8 descriptorType);
+    IOUSBDescriptorHeader* (*FindNextAltInterface)(void* self, const void* current, IOUSBFindInterfaceRequest * request);
+    IOReturn (* GetBusFrameNumberWithTime)(void* self, UInt64* frame, AbsoluteTime* atTime);
+
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    /*!
+       @function SetIdlePolicy
+       @abstract   Define an idling policy for the interface
+       @discussion The device does not have to be open to use this function.
+       @availability This function is only available with IOUSBInterfaceInterface398 and above.
+       @param      self Pointer to the IOUSBInterfaceInterface.
+       @param      deviceIdleTimeout The amount of time in ms a device is idle (no IO, or all pending IOs have had the ioIdleTimeout period elapse) before it can be suspended.  Use 0 to prevent suspending an idle device.
+       @param      ioIdleTimeout The amount of time in ms an IO is pending before it allows the device to be considered idle.  Use 0 to prevent idling the device while the IO is in progress, regardless of how long it takes.
+       @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or kIOReturnUnsupported is the bus doesn't support this function.
+     */
+    IOReturn (* SetIdlePolicy)(void* self, UInt32 deviceIdleTimeout, UInt32 ioIdleTimeout);
+
+    IOReturn (* OverrideIdlePolicy)(void* self, UInt8 pipeRef, bool override, UInt32 ioIdleTimeout);
+#endif
+#endif
 
+} IOUSBInterfaceInterface398;
 
+/*!
+ @interface IOUSBInterfaceInterface400
+ @abstract   The object you use to access a USB interface from user space, returned by the IOUSBFamily version 4.0.0 and above.
+ @discussion This object is functionally identical to IOUSBInterfaceInterface300 on macOS, and includes some new functions that are only available on iOS.
+ @super IOUSBInterfaceInterface398
+ */
+typedef struct IOUSBInterfaceStruct400
+{
+    IUNKNOWN_C_GUTS;
+    IOReturn (* CreateInterfaceAsyncEventSource)(void* self, CFRunLoopSourceRef* source);
+    CFRunLoopSourceRef (* GetInterfaceAsyncEventSource)(void* self);
+    IOReturn (* CreateInterfaceAsyncPort)(void* self, mach_port_t* port);
+    mach_port_t (* GetInterfaceAsyncPort)(void* self);
+    IOReturn (* USBInterfaceOpen)(void* self);
+    IOReturn (* USBInterfaceClose)(void* self);
+    IOReturn (* GetInterfaceClass)(void* self, UInt8* intfClass);
+    IOReturn (* GetInterfaceSubClass)(void* self, UInt8* intfSubClass);
+    IOReturn (* GetInterfaceProtocol)(void* self, UInt8* intfProtocol);
+    IOReturn (* GetDeviceVendor)(void* self, UInt16* devVendor);
+    IOReturn (* GetDeviceProduct)(void* self, UInt16* devProduct);
+    IOReturn (* GetDeviceReleaseNumber)(void* self, UInt16* devRelNum);
+    IOReturn (* GetConfigurationValue)(void* self, UInt8* configVal);
+    IOReturn (* GetInterfaceNumber)(void* self, UInt8* intfNumber);
+    IOReturn (* GetAlternateSetting)(void* self, UInt8* intfAltSetting);
+    IOReturn (* GetNumEndpoints)(void* self, UInt8* intfNumEndpoints);
+    IOReturn (* GetLocationID)(void* self, UInt32* locationID);
+    IOReturn (* GetDevice)(void* self, io_service_t* device);
+    IOReturn (* SetAlternateInterface)(void* self, UInt8 alternateSetting);
+    IOReturn (* GetBusFrameNumber)(void* self, UInt64* frame, AbsoluteTime* atTime);
+    IOReturn (* ControlRequest)(void* self, UInt8 pipeRef, IOUSBDevRequest* req);
+    IOReturn (* ControlRequestAsync)(void* self, UInt8 pipeRef, IOUSBDevRequest* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* GetPipeProperties)(void* self, UInt8 pipeRef, UInt8* direction, UInt8* number, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* GetPipeStatus)(void* self, UInt8 pipeRef);
+    IOReturn (* AbortPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ResetPipe)(void* self, UInt8 pipeRef);
+    IOReturn (* ClearPipeStall)(void* self, UInt8 pipeRef);
+    IOReturn (* ReadPipe)(void* self, UInt8 pipeRef, void* buf, UInt32* size);
+    IOReturn (* WritePipe)(void* self, UInt8 pipeRef, void* buf, UInt32 size);
+    IOReturn (* ReadPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt32 size, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                    IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, IOUSBIsocFrame* frameList,
+                                     IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* ControlRequestTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req);
+    IOReturn (* ControlRequestAsyncTO)(void* self, UInt8 pipeRef, IOUSBDevRequestTO* req, IOAsyncCallback1 callback, void* refCon);
+    IOReturn (* ReadPipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32* size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* WritePipeTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
+    IOReturn (* ReadPipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* WritePipeAsyncTO)(void* self, UInt8 pipeRef, void* buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* USBInterfaceGetStringIndex)(void* self, UInt8* si);
+    IOReturn (* USBInterfaceOpenSeize)(void* self);
+    IOReturn (* ClearPipeStallBothEnds)(void* self, UInt8 pipeRef);
+    IOReturn (* SetPipePolicy)(void* self, UInt8 pipeRef, UInt16 maxPacketSize, UInt8 maxInterval);
+    IOReturn (* GetBandwidthAvailable)(void* self, UInt32* bandwidth);
+    IOReturn (* GetEndpointProperties)(void* self, UInt8 alternateSetting, UInt8 endpointNumber, UInt8 direction, UInt8* transferType, UInt16* maxPacketSize, UInt8* interval);
+    IOReturn (* LowLatencyReadIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                              IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyWriteIsochPipeAsync)(void* self, UInt8 pipeRef, void* buf, UInt64 frameStart, UInt32 numFrames, UInt32 updateFrequency, IOUSBLowLatencyIsocFrame* frameList,
+                                               IOAsyncCallback1 callback, void* refcon);
+    IOReturn (* LowLatencyCreateBuffer)(void* self, void** buffer, IOByteCount size, UInt32 bufferType);
+    IOReturn (* LowLatencyDestroyBuffer)(void* self, void* buffer);
+    IOReturn (* GetBusMicroFrameNumber)(void* self, UInt64* microFrame, AbsoluteTime* atTime);
+    IOReturn (* GetFrameListTime)(void* self, UInt32* microsecondsInFrame);
+    IOReturn (* GetIOUSBLibVersion)(void* self, NumVersion* ioUSBLibVersion, NumVersion* usbFamilyVersion);
+    IOUSBDescriptorHeader* (*FindNextAssociatedDescriptor)(void* self, const void* currentDescriptor, UInt8 descriptorType);
+    IOUSBDescriptorHeader* (*FindNextAltInterface)(void* self, const void* current, IOUSBFindInterfaceRequest * request);
+    IOReturn (* GetBusFrameNumberWithTime)(void* self, UInt64* frame, AbsoluteTime* atTime);
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IOReturn (* SetIdlePolicy)(void* self, UInt32 deviceIdleTimeout, UInt32 ioIdleTimeout);
+    IOReturn (* OverrideIdlePolicy)(void* self, UInt8 pipeRef, bool override, UInt32 ioIdleTimeout);
 
+    /*!
+     @function   GetInterfaceAsyncNotificationPort
+     @abstract   Returns the IONotificationPort for this IOService instance.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @result     Returns the IONotificationPortRef if one exists, MACH_PORT_NULL otherwise.
+     */
+    IONotificationPortRef (* GetInterfaceAsyncNotificationPort)(void* self);
+#endif
+#endif
+} IOUSBInterfaceInterface400;
 
 /*!
  @interface IOUSBInterfaceInterface500
  @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
  version 5.0.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
- IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
- IOUSBInterfaceInterface197, IOUSBInterfaceInterface220, IOUSBInterfaceInterface245 and IOUSBInterfaceInterface300
- as well as some new functions that are available on Mac OS X version 10.7.3 and later.
- @super IOUSBInterfaceInterface300
+ @discussion The functions listed here include all of the functions defined for IOUSBInterfaceInterface400, as well as some new functions that are available on Mac OS X version 10.7.3 and later.
+ @super IOUSBInterfaceInterface400
  */
-
 typedef struct IOUSBInterfaceStruct500 {
     IUNKNOWN_C_GUTS;
     IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
@@ -3788,11 +3878,18 @@
     IOUSBDescriptorHeader * (*FindNextAssociatedDescriptor)(void *self, const void *currentDescriptor, UInt8 descriptorType);
     IOUSBDescriptorHeader * (*FindNextAltInterface)(void *self, const void *current, IOUSBFindInterfaceRequest *request);
     IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
-	
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IOReturn (* SetIdlePolicy)(void* self, UInt32 deviceIdleTimeout, UInt32 ioIdleTimeout);
+    IOReturn (* OverrideIdlePolicy)(void* self, UInt8 pipeRef, bool override, UInt32 ioIdleTimeout);
+    IONotificationPortRef (* GetInterfaceAsyncNotificationPort)(void* self);
+#endif
+#endif
+
     /*!
-	 @function GetPipePropertiesV2
-	 @abstract   This function is deprecated. See GetPipePropertiesV3
-	 */
+     @function GetPipePropertiesV2
+     @abstract   This function is deprecated. See GetPipePropertiesV3
+     */
     IOReturn (*GetPipePropertiesV2)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval, UInt8 *maxBurst, UInt8 *mult, UInt16 *bytesPerInterval);
 } IOUSBInterfaceInterface500;
 
@@ -3804,10 +3901,7 @@
  @interface IOUSBInterfaceInterface550
  @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
  version 5.5.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
- IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
- IOUSBInterfaceInterface197, IOUSBInterfaceInterface220, IOUSBInterfaceInterface245, IOUSBInterfaceInterface300
- and IOUSBInterfaceInterface500, as well as some new functions that are available on Mac OS X version 10.8.2 and later.
+ @discussion The functions listed here include all of the functions defined for IOUSBInterfaceInterface500, as well as some new functions that are available on Mac OS X version 10.8.2 and later.
  @super IOUSBInterfaceInterface500
  */
 
@@ -3872,205 +3966,212 @@
     IOUSBDescriptorHeader * (*FindNextAssociatedDescriptor)(void *self, const void *currentDescriptor, UInt8 descriptorType);
     IOUSBDescriptorHeader * (*FindNextAltInterface)(void *self, const void *current, IOUSBFindInterfaceRequest *request);
     IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IOReturn (* SetIdlePolicy)(void* self, UInt32 deviceIdleTimeout, UInt32 ioIdleTimeout);
+    IOReturn (* OverrideIdlePolicy)(void* self, UInt8 pipeRef, bool override, UInt32 ioIdleTimeout);
+    IONotificationPortRef (* GetInterfaceAsyncNotificationPort)(void* self);
+#endif
+#endif
     IOReturn (*GetPipePropertiesV2)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval, UInt8 *maxBurst, UInt8 *mult, UInt16 *bytesPerInterval);
-	
-	/*!
-	 @function GetPipePropertiesV3
-	 @abstract   Gets the different properties for a pipe.  This API uses a pointer to IOUSBEndpointProperties to return all the different properties.
-	 @discussion Once an interface is opened, all of the pipes in that interface get created by the kernel. The number
-	 of pipes can be retrieved by GetNumEndpoints. The client can then get the properties of any pipe
-	 using an index of 1 to GetNumEndpoints. Pipe 0 is the default control pipe in the device.
-	 @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-	 @param properties  pointer to a IOUSBEndpointProperties that will contain all the endpoint parameters.  Initialize the bVersion field with the appropriate version.  (See USBGetEndpointVersion in USB.h).  The bMaxStreams
-	 field, if valid, is the actual number of streams that are supported for this pipe (e.g. it takes into account what the USB controller supports, as well as what the endpoint supports). The wMaxPacketSize is the
-	 current FULL maxPacketSize for this pipe, which includes both the mult and the burst. It may have been changed by SetPipePolicy, or it could be 0 as a result of a lack of bandwidth.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-	 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	 */
+
+    /*!
+     @function GetPipePropertiesV3
+     @abstract   Gets the different properties for a pipe.  This API uses a pointer to IOUSBEndpointProperties to return all the different properties.
+     @discussion Once an interface is opened, all of the pipes in that interface get created by the kernel. The number
+     of pipes can be retrieved by GetNumEndpoints. The client can then get the properties of any pipe
+     using an index of 1 to GetNumEndpoints. Pipe 0 is the default control pipe in the device.
+     @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+     @param properties  pointer to a IOUSBEndpointProperties that will contain all the endpoint parameters.  Initialize the bVersion field with the appropriate version.  (See USBGetEndpointVersion in USB.h).  The bMaxStreams
+     field, if valid, is the actual number of streams that are supported for this pipe (e.g. it takes into account what the USB controller supports, as well as what the endpoint supports). The wMaxPacketSize is the
+     current FULL maxPacketSize for this pipe, which includes both the mult and the burst. It may have been changed by SetPipePolicy, or it could be 0 as a result of a lack of bandwidth.
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+     or kIOReturnNotOpen if the interface is not open for exclusive access.
+     */
     IOReturn (*GetPipePropertiesV3)(void *self, UInt8 pipeRef, IOUSBEndpointProperties *properties);
-	
+
     /*!
-	 @function GetEndpointPropertiesV3
-	 @abstract Returns the properties of an endpoint, possibly in an alternate interface, including any information from the SuperSpeed Companion Descriptor
-	 @param properties  pointer to a IOUSBEndpointProperties that will contain all the endpoint parameters.  Initialize the bVersion field with the appropriate version.  (See USBGetEndpointVersion in USB.h).  Initialize
+     @function GetEndpointPropertiesV3
+     @abstract Returns the properties of an endpoint, possibly in an alternate interface, including any information from the SuperSpeed Companion Descriptor
+     @param properties  pointer to a IOUSBEndpointProperties that will contain all the endpoint parameters.  Initialize the bVersion field with the appropriate version.  (See USBGetEndpointVersion in USB.h).  Initialize
      the bAlternateSetting, bEndpointNumber, and bDirection fields of the structure with the desired values for the endpoint.
-	 @param properties  pointer to a IOUSBEndpointProperties that will contain all the endpoint parameters.  Initialize the bVersion field with the appropriate version.  (See USBGetEndpointVersion in USB.h).  You also NEED
+     @param properties  pointer to a IOUSBEndpointProperties that will contain all the endpoint parameters.  Initialize the bVersion field with the appropriate version.  (See USBGetEndpointVersion in USB.h).  You also NEED
      to initialize the bAlternateSetting, the bDirection (kUSBIn or kUSBOut), and the bEndPointNumber with the desired values for the endpoint. The bMaxStreams field, if valid, is the number of streams found in the Super Speed
      Companion Descriptor. The wMaxPacketSize is the BASE maxPacketSize as found in the endpoint descriptor, and has not been multiplied to take into account burst and mult.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-	 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	 */
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+     or kIOReturnNotOpen if the interface is not open for exclusive access.
+     */
     IOReturn (*GetEndpointPropertiesV3)(void *self, IOUSBEndpointProperties *properties);
-	
+
     /*!
-	 @function SupportsStreams
-	 @abstract   Returns non zero if the pipe supports streams, nonZero for the maximum supported streams
-	 @discussion The interface does not have to be open to use this function.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-	 @param		 supportsStreams 0 if streams not supported, non-zero value indicates maximum stream number
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-	
+     @function SupportsStreams
+     @abstract   Returns non zero if the pipe supports streams, nonZero for the maximum supported streams
+     @discussion The interface does not have to be open to use this function.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+     @param         supportsStreams 0 if streams not supported, non-zero value indicates maximum stream number
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
     IOReturn (*SupportsStreams)(void *self, UInt8 pipeRef, UInt32 *supportsStreams);
-	
+
     /*!
-	 @function CreateStreams
-	 @abstract   Creates the streams for the pipe
-	 @discussion The interface does not have to be open to use this function.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-	 @param		 streamID pass 0 if you want to destroy all streams, non-zero value indicates streamID of the highest stream to create
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-	
+     @function CreateStreams
+     @abstract   Creates the streams for the pipe
+     @discussion The interface does not have to be open to use this function.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+     @param         streamID pass 0 if you want to destroy all streams, non-zero value indicates streamID of the highest stream to create
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
     IOReturn (*CreateStreams)(void *self, UInt8 pipeRef, UInt32 streamID);
-	
+
     /*!
-	 @function GetConfiguredStreams
-	 @abstract   Get the number of streams which have been configured for the endpoint with CreateStreams
-	 @discussion The interface does not have to be open to use this function.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-	 @param		 configuredStreams  Number of streams that have been configured with CreateStreams
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
-	
+     @function GetConfiguredStreams
+     @abstract   Get the number of streams which have been configured for the endpoint with CreateStreams
+     @discussion The interface does not have to be open to use this function.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+     @param         configuredStreams  Number of streams that have been configured with CreateStreams
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
+
     IOReturn (*GetConfiguredStreams)(void *self, UInt8 pipeRef, UInt32 *configuredStreams);
-    
+
     /*!
-	 @function ReadStreamsPipeTO
-	 @abstract   Performs a read on a stream in a <b>BULK IN</b> pipe, specifying timeout values.
-	 @discussion The interface must be open for the pipe to exist.
-	 
-	 If a timeout is specified and the request times out, the driver may need to resynchronize the data
-	 toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
-	 or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
-	 
-	 
-	 Timeouts do not apply to interrupt pipes, so you should use the ReadPipe API to perform a read from
-	 an interrupt pipe.
-	 @availability This function is only available with IOUSBInterfaceInterface182 and above.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-     @param 	 streamID ID of the stream to read from
-	 @param      buf Buffer to hold the data.
-	 @param      size Pointer to the size of the buffer pointed to by buf.
-	 @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
-	 data is transferred in this amount of time, the request will be aborted and returned.
-	 @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
-	 the entire request is not completed in this amount of time, the request will be aborted and returned.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-	 kIOReturnAborted if the thread is interrupted before the call completes, or
-	 kIOReturnNotOpen if the interface is not open for exclusive access.  Returns kIOReturnBadArgument if timeout
-	 values are specified for an interrupt pipe.  If an error is returned, the size parameter is not updated and the buffer will
-	 NOT contain any valid data.
-	 */
+     @function ReadStreamsPipeTO
+     @abstract   Performs a read on a stream in a <b>BULK IN</b> pipe, specifying timeout values.
+     @discussion The interface must be open for the pipe to exist.
+
+     If a timeout is specified and the request times out, the driver may need to resynchronize the data
+     toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
+     or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
+
+
+     Timeouts do not apply to interrupt pipes, so you should use the ReadPipe API to perform a read from
+     an interrupt pipe.
+     @availability This function is only available with IOUSBInterfaceInterface182 and above.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+     @param      streamID ID of the stream to read from
+     @param      buf Buffer to hold the data.
+     @param      size Pointer to the size of the buffer pointed to by buf.
+     @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
+     data is transferred in this amount of time, the request will be aborted and returned.
+     @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
+     the entire request is not completed in this amount of time, the request will be aborted and returned.
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+     kIOReturnAborted if the thread is interrupted before the call completes, or
+     kIOReturnNotOpen if the interface is not open for exclusive access.  Returns kIOReturnBadArgument if timeout
+     values are specified for an interrupt pipe.  If an error is returned, the size parameter is not updated and the buffer will
+     NOT contain any valid data.
+     */
     IOReturn (*ReadStreamsPipeTO)(void *self, UInt8 pipeRef, UInt32 streamID, void *buf, UInt32 *size, UInt32 noDataTimeout, UInt32 completionTimeout);
-	
+
     /*!
-	 @function WriteStreamsPipeTO
-	 @abstract   Performs an write on a stream on a<b>BULK OUT</b> pipe, with specified timeout values.
-	 @discussion The interface must be open for the pipe to exist.
-	 
-	 If a timeout is specified and the request times out, the driver may need to resynchronize the data
-	 toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
-	 or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
-	 @availability This function is only available with IOUSBInterfaceInterface182 and above.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-     @param 	 streamID ID of the stream to write to
-	 @param      buf Buffer to hold the data.
-	 @param      size The size of the buffer pointed to by buf.
-	 @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
-	 data is transferred in this amount of time, the request will be aborted and returned.
-	 @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
-	 the entire request is not completed in this amount of time, the request will be aborted and returned.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-	 kIOReturnAborted if the thread is interrupted before the call completes, or
-	 kIOReturnNotOpen if the interface is not open for exclusive access.
-	 */
-	
+     @function WriteStreamsPipeTO
+     @abstract   Performs an write on a stream on a<b>BULK OUT</b> pipe, with specified timeout values.
+     @discussion The interface must be open for the pipe to exist.
+
+     If a timeout is specified and the request times out, the driver may need to resynchronize the data
+     toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
+     or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
+     @availability This function is only available with IOUSBInterfaceInterface182 and above.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+     @param      streamID ID of the stream to write to
+     @param      buf Buffer to hold the data.
+     @param      size The size of the buffer pointed to by buf.
+     @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
+     data is transferred in this amount of time, the request will be aborted and returned.
+     @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
+     the entire request is not completed in this amount of time, the request will be aborted and returned.
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+     kIOReturnAborted if the thread is interrupted before the call completes, or
+     kIOReturnNotOpen if the interface is not open for exclusive access.
+     */
+
     IOReturn (*WriteStreamsPipeTO)(void *self, UInt8 pipeRef, UInt32 streamID, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout);
-    
+
     /*!
-	 @function ReadStreamsPipeAsyncTO
-	 @abstract   Performs an asynchronous read on a stream on a <b>BULK IN </b>pipe, with specified timeout values.
-	 @discussion The interface must be open for the pipe to exist.
-	 
-	 If a timeout is specified and the request times out, the driver may need to resynchronize the data
-	 toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
-	 or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
-	 
-	 Timeouts do not apply to interrupt pipes, so you should use the ReadPipeAsync API to perform an
-	 asynchronous read from an interrupt pipe.
-	 @availability This function is only available with IOUSBInterfaceInterface182 and above.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-     @param 	 streamID ID of the stream to read from
-	 @param      buf Buffer to hold the data.
-	 @param      size The size of the buffer pointed to by buf.
-	 @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
-	 data is transferred in this amount of time, the request will be aborted and returned.
-	 @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
-	 the entire request is not completed in this amount of time, the request will be aborted and returned.
-	 @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually read.
-	 A message addressed to this callback is posted to the Async port
-	 upon completion.
-	 @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-	 kIOReturnNotOpen if the interface is not open for exclusive access.  Returns kIOReturnBadArgument if timeout
-	 values are specified for an interrupt pipe.  If an error is returned, the size parameter is not updated and the buffer will
-	 NOT contain any valid data.
-	 */
-	
+     @function ReadStreamsPipeAsyncTO
+     @abstract   Performs an asynchronous read on a stream on a <b>BULK IN </b>pipe, with specified timeout values.
+     @discussion The interface must be open for the pipe to exist.
+
+     If a timeout is specified and the request times out, the driver may need to resynchronize the data
+     toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
+     or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
+
+     Timeouts do not apply to interrupt pipes, so you should use the ReadPipeAsync API to perform an
+     asynchronous read from an interrupt pipe.
+     @availability This function is only available with IOUSBInterfaceInterface182 and above.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+     @param      streamID ID of the stream to read from
+     @param      buf Buffer to hold the data.
+     @param      size The size of the buffer pointed to by buf.
+     @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
+     data is transferred in this amount of time, the request will be aborted and returned.
+     @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
+     the entire request is not completed in this amount of time, the request will be aborted and returned.
+     @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually read.
+     A message addressed to this callback is posted to the Async port
+     upon completion.
+     @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+     kIOReturnNotOpen if the interface is not open for exclusive access.  Returns kIOReturnBadArgument if timeout
+     values are specified for an interrupt pipe.  If an error is returned, the size parameter is not updated and the buffer will
+     NOT contain any valid data.
+     */
+
     IOReturn (*ReadStreamsPipeAsyncTO)(void *self, UInt8 pipeRef, UInt32 streamID, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    
+
     /*!
-	 @function WriteStreamsPipeAsyncTO
-	 @abstract   Performs an asynchronous write on a stream on a <b>BULK OUT</b> pipe, with specified timeout values.
-	 @discussion The interface must be open for the pipe to exist.
-	 
-	 If a timeout is specified and the request times out, the driver may need to resynchronize the data
-	 toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
-	 or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
-	 @availability This function is only available with IOUSBInterfaceInterface182 and above.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
-     @param 	 streamID ID of the stream to write to
-	 @param      buf Buffer to hold the data.
-	 @param      size The size of the buffer pointed to by buf.
-	 @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
-	 data is transferred in this amount of time, the request will be aborted and returned.
-	 @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
-	 the entire request is not completed in this amount of time, the request will be aborted and returned.
-	 @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually written.
-	 A message addressed to this callback is posted to the Async port
-	 upon completion.
-	 @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
-	 kIOReturnNotOpen if the interface is not open for exclusive access.
-	 */
-	
+     @function WriteStreamsPipeAsyncTO
+     @abstract   Performs an asynchronous write on a stream on a <b>BULK OUT</b> pipe, with specified timeout values.
+     @discussion The interface must be open for the pipe to exist.
+
+     If a timeout is specified and the request times out, the driver may need to resynchronize the data
+     toggle. See @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link
+     or @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link.
+     @availability This function is only available with IOUSBInterfaceInterface182 and above.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+     @param      streamID ID of the stream to write to
+     @param      buf Buffer to hold the data.
+     @param      size The size of the buffer pointed to by buf.
+     @param      noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no
+     data is transferred in this amount of time, the request will be aborted and returned.
+     @param      completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if
+     the entire request is not completed in this amount of time, the request will be aborted and returned.
+     @param      callback An IOAsyncCallback1 method. Upon completion, the arg0 argument of the AsyncCallback1 will contain the number of bytes that were actually written.
+     A message addressed to this callback is posted to the Async port
+     upon completion.
+     @param      refcon Arbitrary pointer which is passed as a parameter to the callback routine.
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, or
+     kIOReturnNotOpen if the interface is not open for exclusive access.
+     */
+
     IOReturn (*WriteStreamsPipeAsyncTO)(void *self, UInt8 pipeRef, UInt32 streamID, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
-    
+
     /*!
-	 @function AbortStreamsPipe
-	 @abstract   This method causes all outstanding I/O on a stream of a pipe to complete with return code kIOReturnAborted.
-	 @discussion If there are outstanding asynchronous transactions on the pipe, the callbacks will happen.
-	 Note that this command will also clear the halted bit on the endpoint
-	 in the controller, but will NOT clear the data toggle bit.  If you want to clear the data toggle bit as well, see @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link or
-	 @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link for more information.  The interface must be open for the pipe to exist.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
+     @function AbortStreamsPipe
+     @abstract   This method causes all outstanding I/O on a stream of a pipe to complete with return code kIOReturnAborted.
+     @discussion If there are outstanding asynchronous transactions on the pipe, the callbacks will happen.
+     Note that this command will also clear the halted bit on the endpoint
+     in the controller, but will NOT clear the data toggle bit.  If you want to clear the data toggle bit as well, see @link //apple_ref/C/instm/IOUSBInterfaceInterface/ClearPipeStall/ ClearPipeStall @/link or
+     @link //apple_ref/C/instm/IOUSBInterfaceInterface190/ClearPipeStallBothEnds/ ClearPipeStallBothEnds @/link for more information.  The interface must be open for the pipe to exist.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @param      pipeRef Index for the desired pipe (1 - GetNumEndpoints).
      @param streamID ID of the stream to abort
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
-	 or kIOReturnNotOpen if the interface is not open for exclusive access.
-	 
-	 */
-	
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService,
+     or kIOReturnNotOpen if the interface is not open for exclusive access.
+
+     */
+
     IOReturn (*AbortStreamsPipe)(void *self, UInt8 pipeRef, UInt32 streamID);
-	
+
 } IOUSBInterfaceInterface550;
 
 
@@ -4081,14 +4182,10 @@
  @interface IOUSBInterfaceInterface650
  @abstract   The object you use to access a USB device interface from user space, returned by the IOUSBFamily
  version 6.5.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
- IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
- IOUSBInterfaceInterface197, IOUSBInterfaceInterface220, IOUSBInterfaceInterface245, IOUSBInterfaceInterface300,
- IOUSBInterfaceInterface500 and IOUSBInterfaceInterface550, as well as some new functions that are available on 
+ @discussion The functions listed here include all of the functions defined for IOUSBInterfaceInterface550, as well as some new functions that are available on
  Mac OS X version 10.9 and later.
  @super IOUSBInterfaceInterface550
  */
-
 typedef struct IOUSBInterfaceStruct650 {
     IUNKNOWN_C_GUTS;
     IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
@@ -4150,6 +4247,13 @@
     IOUSBDescriptorHeader * (*FindNextAssociatedDescriptor)(void *self, const void *currentDescriptor, UInt8 descriptorType);
     IOUSBDescriptorHeader * (*FindNextAltInterface)(void *self, const void *current, IOUSBFindInterfaceRequest *request);
     IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IOReturn (* SetIdlePolicy)(void* self, UInt32 deviceIdleTimeout, UInt32 ioIdleTimeout);
+    IOReturn (* OverrideIdlePolicy)(void* self, UInt8 pipeRef, bool override, UInt32 ioIdleTimeout);
+    IONotificationPortRef (* GetInterfaceAsyncNotificationPort)(void* self);
+#endif
+#endif
     IOReturn (*GetPipePropertiesV2)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval, UInt8 *maxBurst, UInt8 *mult, UInt16 *bytesPerInterval);
     IOReturn (*GetPipePropertiesV3)(void *self, UInt8 pipeRef, IOUSBEndpointProperties *properties);
     IOReturn (*GetEndpointPropertiesV3)(void *self, IOUSBEndpointProperties *properties);
@@ -4161,67 +4265,63 @@
     IOReturn (*ReadStreamsPipeAsyncTO)(void *self, UInt8 pipeRef, UInt32 streamID, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
     IOReturn (*WriteStreamsPipeAsyncTO)(void *self, UInt8 pipeRef, UInt32 streamID, void *buf, UInt32 size, UInt32 noDataTimeout, UInt32 completionTimeout, IOAsyncCallback1 callback, void *refcon);
     IOReturn (*AbortStreamsPipe)(void *self, UInt8 pipeRef, UInt32 streamID);
-    
+
     /*!
-	 @function RegisterForNotification
-	 @abstract   Registers a callback routine to be invoked when certain events occur in the kernel.
-	 @discussion The callback function will be called, for example when the underlying IOUSBInterface is
+     @function RegisterForNotification
+     @abstract   Registers a callback routine to be invoked when certain events occur in the kernel.
+     @discussion The callback function will be called, for example when the underlying IOUSBInterface is
      going to be suspended due to some kind of kernel activity. It will also be called when
      the underlying IOUSBInterface is resumed.
-	 @availability This function is only available with IOUSBInterfaceInterface650 and above.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @param      notificationMask Specifies the desired type of notification (e.g. suspend/resume)
+     @availability This function is only available with IOUSBInterfaceInterface650 and above.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @param      notificationMask Specifies the desired type of notification (e.g. suspend/resume)
      @param      callback An IOAsyncCallback2 method. Upon completion, the arg0 argument of the AsyncCallback2 will contain the
      notification type, and arg1 will contain a notificationToken which should be used when calling AcknowledgeNotification
      @param      refCon Arbitrary pointer which is passed as a parameter to the callback routine.
      @param      pRegistrationToken A pointer to a UInt64 which will contain a registration token if the function is
      successful. This registration token can then later be used to call UnregisterNotification.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
     IOReturn (*RegisterForNotification)(void * self, UInt64 notificationMask, IOAsyncCallback2 callback, void *refCon, UInt64 *pRegistrationToken);
-    
-    
-    
-    /*!
-	 @function UnregisterNotification
-	 @abstract   Unregisters a previously registered callback routine
-	 @discussion The callback routine will no longer be invoked when events occur
-	 @availability This function is only available with IOUSBInterfaceInterface650 and above.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
+
+
+
+    /*!
+     @function UnregisterNotification
+     @abstract   Unregisters a previously registered callback routine
+     @discussion The callback routine will no longer be invoked when events occur
+     @availability This function is only available with IOUSBInterfaceInterface650 and above.
+     @param      self Pointer to the IOUSBInterfaceInterface.
      @param      registrationToken The registration token which was obtained in the call to RegisterForNotification
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
     IOReturn (*UnregisterNotification)(void *self, UInt64 registrationToken);
-    
-    
+
+
     /*!
-	 @function AcknowledgeNotification
-	 @abstract   Acknowledges a notification event
-	 @discussion Some events in the kernel will wait for an acknowledgement from all interested parties before proceeding.
+     @function AcknowledgeNotification
+     @abstract   Acknowledges a notification event
+     @discussion Some events in the kernel will wait for an acknowledgement from all interested parties before proceeding.
      For example, if an IOUSBInterface is about to be suspended, any User Code which has registered to receive
      that event will be notified and should acknowledge the notification when it is ready for the IOUSBInterface
      to be suspended.
-	 @availability This function is only available with IOUSBInterfaceInterface650 and above.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
+     @availability This function is only available with IOUSBInterfaceInterface650 and above.
+     @param      self Pointer to the IOUSBInterfaceInterface.
      @param      notificationToken The notification token which was passed in to the callback routine
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
-	 */
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService.
+     */
     IOReturn (*AcknowledgeNotification)(void *self, UInt64 notificationToken);
-	
+
 } IOUSBInterfaceInterface650;
 
 /*!
  @interface IOUSBInterfaceInterface700
  @abstract   The object you use to access a USB interface interface from user space, returned by the IOUSBFamily
  version 7.0.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
- IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
- IOUSBInterfaceInterface197, IOUSBInterfaceInterface220, IOUSBInterfaceInterface245, IOUSBInterfaceInterface300,
- IOUSBInterfaceInterface500, IOUSBInterfaceInterface550 and IOUSBInterfaceInterface650, as well as some new functions that are available on
+ @discussion The functions listed here include all of the functions defined for IOUSBInterfaceInterface650, as well as some new functions that are available on
  Mac OS X version 10.9 and later.
  @super IOUSBInterfaceInterface650
  */
-
 typedef struct IOUSBInterfaceStruct700 {
     IUNKNOWN_C_GUTS;
     IOReturn (*CreateInterfaceAsyncEventSource)(void *self, CFRunLoopSourceRef *source);
@@ -4283,6 +4383,13 @@
     IOUSBDescriptorHeader * (*FindNextAssociatedDescriptor)(void *self, const void *currentDescriptor, UInt8 descriptorType);
     IOUSBDescriptorHeader * (*FindNextAltInterface)(void *self, const void *current, IOUSBFindInterfaceRequest *request);
     IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IOReturn (* SetIdlePolicy)(void* self, UInt32 deviceIdleTimeout, UInt32 ioIdleTimeout);
+    IOReturn (* OverrideIdlePolicy)(void* self, UInt8 pipeRef, bool override, UInt32 ioIdleTimeout);
+    IONotificationPortRef (* GetInterfaceAsyncNotificationPort)(void* self);
+#endif
+#endif
     IOReturn (*GetPipePropertiesV2)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval, UInt8 *maxBurst, UInt8 *mult, UInt16 *bytesPerInterval);
     IOReturn (*GetPipePropertiesV3)(void *self, UInt8 pipeRef, IOUSBEndpointProperties *properties);
     IOReturn (*GetEndpointPropertiesV3)(void *self, IOUSBEndpointProperties *properties);
@@ -4297,30 +4404,25 @@
     IOReturn (*RegisterForNotification)(void * self, UInt64 notificationMask, IOAsyncCallback2 callback, void *refCon, UInt64 *pRegistrationToken);
     IOReturn (*UnregisterNotification)(void *self, UInt64 registrationToken);
     IOReturn (*AcknowledgeNotification)(void *self, UInt64 notificationToken);
-    
-    
-    
-    /*!
-	 @function RegisterDriver
-	 @abstract   Triggers IOKit driver matching for this interface
-	 @discussion    This function will call IOKit's registerService on the IOUSBInterface, which will load any kernel drivers for the interface. The SetConfigurationV2 API can be told to not load
+
+    /*!
+     @function RegisterDriver
+     @abstract   Triggers IOKit driver matching for this interface
+     @discussion    This function will call IOKit's registerService on the IOUSBInterface, which will load any kernel drivers for the interface. The SetConfigurationV2 API can be told to not load
      drivers for ALL IOUSBInterfaces.  This call will then allow a client to load a driver for just one of the interfaces.  The client must have the "com.apple.vm.device-access" entitlement or run with root privileges to call this API.
-	 @availability This function is only available with IOUSBInterfaceInterface700 and above.
-	 @param      self Pointer to the IOUSBInterfaceInterface.
-	 @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, kIOReturnNotPermitted if the client does not have the "com.apple.vm.device-access" entitlement or does not have root privileges.
-	 */
+     @availability This function is only available with IOUSBInterfaceInterface700 and above.
+     @param      self Pointer to the IOUSBInterfaceInterface.
+     @result     Returns kIOReturnSuccess if successful, kIOReturnNoDevice if there is no connection to an IOService, kIOReturnNotPermitted if the client does not have the "com.apple.vm.device-access" entitlement or does not have root privileges.
+     */
     IOReturn (*RegisterDriver)(void *self);
-	
+
 } IOUSBInterfaceInterface700;
 
 /*!
  @interface IOUSBInterfaceInterface800
  @abstract   The object you use to access a USB interface interface from user space, returned by the IOUSBFamily
  version 8.0.0 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
- IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
- IOUSBInterfaceInterface197, IOUSBInterfaceInterface220, IOUSBInterfaceInterface245, IOUSBInterfaceInterface300,
- IOUSBInterfaceInterface500, IOUSBInterfaceInterface550 and IOUSBInterfaceInterface650, IOUSBInterfaceInterface700 as well as some new functions that are available on
+ @discussion The functions listed here include all of the functions defined for IOUSBInterfaceInterface700, as well as some new functions that are available on
  Mac OS X version 10.11 and later.
  @super IOUSBInterfaceInterface700
  */
@@ -4386,6 +4488,13 @@
     IOUSBDescriptorHeader * (*FindNextAssociatedDescriptor)(void *self, const void *currentDescriptor, UInt8 descriptorType);
     IOUSBDescriptorHeader * (*FindNextAltInterface)(void *self, const void *current, IOUSBFindInterfaceRequest *request);
     IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IOReturn (* SetIdlePolicy)(void* self, UInt32 deviceIdleTimeout, UInt32 ioIdleTimeout);
+    IOReturn (* OverrideIdlePolicy)(void* self, UInt8 pipeRef, bool override, UInt32 ioIdleTimeout);
+    IONotificationPortRef (* GetInterfaceAsyncNotificationPort)(void* self);
+#endif
+#endif
     IOReturn (*GetPipePropertiesV2)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval, UInt8 *maxBurst, UInt8 *mult, UInt16 *bytesPerInterval);
     IOReturn (*GetPipePropertiesV3)(void *self, UInt8 pipeRef, IOUSBEndpointProperties *properties);
     IOReturn (*GetEndpointPropertiesV3)(void *self, IOUSBEndpointProperties *properties);
@@ -4431,12 +4540,9 @@
  @interface IOUSBInterfaceInterface942
  @abstract   The object you use to access a USB interface interface from user space, returned by the IOUSBFamily
  version 900.4.2 and above.
- @discussion The functions listed here include all of the functions defined for the IOUSBInterfaceInterface,
- IOUSBInterfaceInterface182, IOUSBInterfaceInterface183, IOUSBInterfaceInterface190, IOUSBInterfaceInterface192,
- IOUSBInterfaceInterface197, IOUSBInterfaceInterface220, IOUSBInterfaceInterface245, IOUSBInterfaceInterface300,
- IOUSBInterfaceInterface500, IOUSBInterfaceInterface550 and IOUSBInterfaceInterface650, IOUSBInterfaceInterface700, IOUSBInterfaceInterface800 as well as some new functions that are available on
- Mac OS X version 10.14 and later.
- @super IOUSBInterfaceInterface942
+ @discussion The functions listed here include all of the functions defined for IOUSBInterfaceInterface800, as well as some new functions that are available on
+ macOS 10.14 and later.
+ @super IOUSBInterfaceInterface800
  */
 
 typedef struct IOUSBInterfaceStruct942 {
@@ -4500,6 +4606,13 @@
     IOUSBDescriptorHeader * (*FindNextAssociatedDescriptor)(void *self, const void *currentDescriptor, UInt8 descriptorType);
     IOUSBDescriptorHeader * (*FindNextAltInterface)(void *self, const void *current, IOUSBFindInterfaceRequest *request);
     IOReturn (*GetBusFrameNumberWithTime)(void *self, UInt64 *frame, AbsoluteTime *atTime);
+#ifndef __OPEN_SOURCE__
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+    IOReturn (* SetIdlePolicy)(void* self, UInt32 deviceIdleTimeout, UInt32 ioIdleTimeout);
+    IOReturn (* OverrideIdlePolicy)(void* self, UInt8 pipeRef, bool override, UInt32 ioIdleTimeout);
+    IONotificationPortRef (* GetInterfaceAsyncNotificationPort)(void* self);
+#endif
+#endif
     IOReturn (*GetPipePropertiesV2)(void *self, UInt8 pipeRef, UInt8 *direction, UInt8 *number, UInt8 *transferType, UInt16 *maxPacketSize, UInt8 *interval, UInt8 *maxBurst, UInt8 *mult, UInt16 *bytesPerInterval);
     IOReturn (*GetPipePropertiesV3)(void *self, UInt8 pipeRef, IOUSBEndpointProperties *properties);
     IOReturn (*GetEndpointPropertiesV3)(void *self, IOUSBEndpointProperties *properties);
@@ -4518,6 +4631,8 @@
     IOReturn (*SetDeviceIdlePolicy)(void* self, UInt32 deviceIdleTimeout);
     IOReturn (*SetPipeIdlePolicy)(void* self, UInt8 pipeRef, UInt32 ioIdleTimeout);
 
+#ifndef __OPEN_SOURCE__
+#if !TARGET_OS_IPHONE || TARGET_OS_UIKITFORMAC
     /*!
      @function     GetInterfaceAsyncNotificationPort
      @abstract     Returns the IONotificationPort for this IOService instance.
@@ -4526,12 +4641,28 @@
      @result       Returns the IONotificationPortRef if one exists, MACH_PORT_NULL otherwise.
      */
     IONotificationPortRef (* GetInterfaceAsyncNotificationPort)(void* self);
+#endif
+#endif
 
 } IOUSBInterfaceInterface942;
 
-#define kIOUSBDeviceClassName		"IOUSBDevice"
-#define kIOUSBInterfaceClassName	"IOUSBInterface"
+typedef IOUSBInterfaceInterface942 IOUSBInterfaceInterface;
 
-__END_DECLS
+// The undecorated interface ID is the oldest version
+#define kIOUSBInterfaceInterfaceID kIOUSBInterfaceInterfaceID100
 
+#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#define kIOUSBDeviceClassName           kIOUSBHostDeviceClassName
+#define kIOUSBInterfaceClassName        kIOUSBHostInterfaceClassName
+#else
+#if MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14
+#define kIOUSBDeviceClassName           "IOUSBDevice"
+#define kIOUSBInterfaceClassName        "IOUSBInterface"
+#else
+#define kIOUSBDeviceClassName           kIOUSBHostDeviceClassName
+#define kIOUSBInterfaceClassName        kIOUSBHostInterfaceClassName
+#endif /* MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14 */
 #endif
+__END_DECLS
+
+#endif /* ! _IOUSBLIB_H */
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/usb/IOUSBUserClient.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBUserClient.h
--- /tmp/59329-18111/IOKit.framework/Headers/usb/IOUSBUserClient.h	2019-06-05 16:02:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBUserClient.h	1969-12-31 16:00:00.000000000 -0800
@@ -1,283 +0,0 @@
-/*
- * Copyright � 1998-2014 Apple Inc. All rights reserved.
- *
- * @APPLE_LICENSE_HEADER_START@
- *
- * This file contains Original Code and/or Modifications of Original Code
- * as defined in and that are subject to the Apple Public Source License
- * Version 2.0 (the 'License'). You may not use this file except in
- * compliance with the License. Please obtain a copy of the License at
- * http://www.opensource.apple.com/apsl/ and read it before using this
- * file.
- *
- * The Original Code and all software distributed under the License are
- * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
- * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
- * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
- * Please see the License for the specific language governing rights and
- * limitations under the License.
- *
- * @APPLE_LICENSE_HEADER_END@
- */
-
-#ifndef _IOKIT_IOUSBUSERCLIENT_H
-#define _IOKIT_IOUSBUSERCLIENT_H
-
-enum {
-    kUSBDeviceUserClientOpen,
-    kUSBDeviceUserClientClose,
-    kUSBDeviceUserClientSetConfig,
-    kUSBDeviceUserClientGetConfig,
-    kUSBDeviceUserClientGetConfigDescriptor,
-    kUSBDeviceUserClientGetFrameNumber,
-    kUSBDeviceUserClientDeviceRequestOut,
-    kUSBDeviceUserClientDeviceRequestIn,
-    kUSBDeviceUserClientCreateInterfaceIterator,
-    kUSBDeviceUserClientResetDevice,
-    kUSBDeviceUserClientSuspend,
-    kUSBDeviceUserClientAbortPipeZero,
-    kUSBDeviceUserClientReEnumerateDevice,
-    kUSBDeviceUserClientGetMicroFrameNumber,
-    kUSBDeviceUserClientGetFrameNumberWithTime,
-    kUSBDeviceUserClientSetAsyncPort,
-    kUSBDeviceUserClientGetDeviceInformation,
-    kUSBDeviceUserClientRequestExtraPower,
-    kUSBDeviceUserClientReturnExtraPower,
-    kUSBDeviceUserClientGetExtraPowerAllocated,
-    kUSBDeviceUserClientGetBandwidthAvailableForDevice,
-    kUSBDeviceUserClientSetConfigurationV2,
-    kUSBDeviceUserClientRegisterForNotification,
-    kUSBDeviceUserClientUnregisterNotification,
-    kUSBDeviceUserClientAcknowledgeNotification,
-    kIOUSBLibDeviceUserClientNumCommands
-};
-
-enum {
-    kUSBInterfaceUserClientOpen,
-    kUSBInterfaceUserClientClose,
-    kUSBInterfaceUserClientGetDevice,
-    kUSBInterfaceUserClientSetAlternateInterface,
-    kUSBInterfaceUserClientGetFrameNumber,
-    kUSBInterfaceUserClientGetPipeProperties,
-    kUSBInterfaceUserClientReadPipe,
-    kUSBInterfaceUserClientWritePipe,
-    kUSBInterfaceUserClientGetPipeStatus,
-    kUSBInterfaceUserClientAbortPipe,
-    kUSBInterfaceUserClientResetPipe,
-    kUSBInterfaceUserClientClearPipeStall,
-    kUSBInterfaceUserClientControlRequestOut,
-    kUSBInterfaceUserClientControlRequestIn,
-    kUSBInterfaceUserClientSetPipePolicy,
-    kUSBInterfaceUserClientGetBandwidthAvailable,
-    kUSBInterfaceUserClientGetEndpointProperties,
-    kUSBInterfaceUserClientLowLatencyPrepareBuffer,
-    kUSBInterfaceUserClientLowLatencyReleaseBuffer,
-    kUSBInterfaceUserClientGetMicroFrameNumber,
-    kUSBInterfaceUserClientGetFrameListTime,
-    kUSBInterfaceUserClientGetFrameNumberWithTime,
-    kUSBInterfaceUserClientSetAsyncPort,
-    kUSBInterfaceUserClientReadIsochPipe,
-    kUSBInterfaceUserClientWriteIsochPipe,
-    kUSBInterfaceUserClientLowLatencyReadIsochPipe,
-    kUSBInterfaceUserClientLowLatencyWriteIsochPipe,
-    kUSBInterfaceUserClientGetConfigDescriptor,
-    kUSBInterfaceUserClientGetPipePropertiesV2,
-    kUSBInterfaceUserClientGetPipePropertiesV3,
-    kUSBInterfaceUserClientGetEndpointPropertiesV3,
-    kUSBInterfaceUserClientSupportsStreams,
-    kUSBInterfaceUserClientCreateStreams,
-    kUSBInterfaceUserClientGetConfiguredStreams,
-    kUSBInterfaceUserClientReadStreamsPipe,
-    kUSBInterfaceUserClientWriteStreamsPipe,
-    kUSBInterfaceUserClientAbortStreamsPipe,
-    kUSBInterfaceUserClientRegisterForNotification,
-    kUSBInterfaceUserClientUnregisterNotification,
-    kUSBInterfaceUserClientAcknowledgeNotification,
-    kUSBInterfaceUserClientRegisterDriver,
-    kUSBInterfaceUserClientSetDeviceIdlePolicy,
-    kUSBInterfaceUserClientSetPipeIdlePolicy,
-    kIOUSBLibInterfaceUserClientNumCommands
-};
-
-// this constant is used by both IOUSBDevice and IOUSBInterface to define the location of the IOUSBLib bundle
-#define kIOUSBLibBundleName                 "IOUSBFamily.kext/Contents/PlugIns/IOUSBLib.bundle"
-
-// this is a string representation of the UUID known as kIOUSBDeviceUserClientTypeID in IOUSBLib.h
-// it should never have to change, even as we add new functions to the IOUSBDeviceInterface
-#define kIOUSBDeviceUserClientTypeIDKey     "9dc7b780-9ec0-11d4-a54f-000a27052861"
-
-// this is a string representation of the UUID known as kIOUSBInterfaceUserClientTypeID in IOUSBLib.h
-// it should never have to change, even as we add new functions to the IOUSBInterfaceInterface
-#define kIOUSBInterfaceUserClientTypeIDKey     "2d9786c6-9ef3-11d4-ad51-000a27052861"
-
-// this is the class name of the IOUSBInterfaceUserClient in the kernel
-// if we ever have to go to IOUSBInterfaceeUserClientV4, this will need to change
-#define kIOUSBInterfaceUserClientClassNameStr     "IOUSBInterfaceUserClientV3"
-
-
-// this is the class name of the IOUSBDeviceUserClient in the kernel
-// if we ever have to go to IOUSBDeviceUserClientV3, this will need to change
-#define kIOUSBDeviceUserClientClassNameStr     "IOUSBDeviceUserClientV2"
-
-#define kNeedsDeviceAccessEntitlement   "NeedsDeviceAccessEntitlement"
-
-#if KERNEL
-#include <IOKit/IOService.h>
-#include <IOKit/IOUserClient.h>
-#include <IOKit/usb/USB.h>
-
-//================================================================================================
-//
-//   Structure declarations
-//
-//================================================================================================
-//
-typedef struct IOUSBUserClientAsyncParamBlock IOUSBUserClientAsyncParamBlock;
-
-struct IOUSBUserClientAsyncParamBlock
-{
-    OSAsyncReference64			fAsyncRef;
-    uint32_t					fAsyncCount;
-    uint32_t					fMax;
-    IOMemoryDescriptor *		fMem;
-    IOUSBDevRequestDesc			req;
-};
-
-typedef struct IOUSBInterfaceUserClientISOAsyncParamBlock IOUSBInterfaceUserClientISOAsyncParamBlock;
-struct IOUSBInterfaceUserClientISOAsyncParamBlock
-{
-    OSAsyncReference64			fAsyncRef;
-    uint32_t					fAsyncCount;
-    mach_vm_size_t				frameLen;	// In bytes
-    mach_vm_address_t           frameBase;	// In user task
-    IOMemoryDescriptor *        dataMem;
-    IOMemoryDescriptor *        countMem;
-    uint64_t					numFrames;
-    uint64_t					startFrame;
-    uint64_t					options;
-    IOUSBIsocFrame              frames[0];  // Must be the last one
-};
-
-class IOUSBDevice;
-class IOUSBInterface;
-
-// this class declaration may want to move to another header file (and maybe not)
-class IOUSBNotification : public OSObject
-{
-    OSDeclareDefaultStructors(IOUSBNotification);
-    
-    IOUserClient *              fpIOUserClient;              // the IOUserClient object which created this IOUSBNotification
-    IOUSBDevice *               fpIOUSBDevice;               // the device whose user client created this note (or the parent of the interface user client)
-    IOUSBInterface *            fpIOUSBInterface;            // the interface whose user client create this note (could be NULL)
-    UInt64                      fbmNotificationMask;         // a bitmask of the desired bits for this notification
-    OSAsyncReference64          fAsyncRef;                   // this contains the callback routine and the refCon in user space
-    UInt64                      fToken;                      // this token is unique for each user client
-    
-public:
-    static IOUSBNotification*   withUserClient(IOUserClient *pIOUserClient);
-    
-    // Accessors
-    inline IOUserClient *              GetIOUserClient(void)                                        {return fpIOUserClient;}
-    inline IOUSBDevice *               GetIOUSBDevice(void)                                         {return fpIOUSBDevice;}
-    inline IOUSBInterface *            GetIOUSBInterface(void)                                      {return fpIOUSBInterface;}
-    inline UInt64                      GetNotificationMask(void)                                    {return fbmNotificationMask;}
-    inline OSAsyncReference64 *        GetAsyncRefPtr(void)                                         {return &fAsyncRef;}
-    inline UInt64                      GetToken(void)                                               {return fToken;}
-    
-    inline void                        SetIOUSBDevice(IOUSBDevice *iousbdevice)                     {fpIOUSBDevice = iousbdevice;}
-    inline void                        SetIOUSBInterface(IOUSBInterface *iousbinterface)            {fpIOUSBInterface = iousbinterface;}
-    inline void                        SetNotificationMask(UInt64 notificationmask)                 {fbmNotificationMask = notificationmask;}
-    inline void                        SetAsyncRef(OSAsyncReference64 *pAsyncRef)                   {bcopy(pAsyncRef, &fAsyncRef, sizeof(OSAsyncReference64));}
-    inline void                        SetToken(UInt64 token)                                       {fToken = token;}
-    
-    // public methods
-    IOReturn                            SendNotification(UInt64 notificationmask, void* pToken);
-};
-
-enum {
-    // values used to talk between the UserClient KEXT and a device or interface
-    kUSBProcessNotificationRegisterNotification      = 1,
-    kUSBProcessNotificationUnregisterNotification    = 2,
-    kUSBProcessNotificationAcknowledgeNotification   = 3
-};
-
-
-class IOUSBUserClientLegacy : public IOUserClient
-{
-    OSDeclareAbstractStructors(IOUSBUserClientLegacy)
-    
-private:
-    IOService* _provider;
-    
-protected:
-    enum {
-        kMaxExtendedDataEntriesSupported = 20
-    };
-    
-    task_t          _task;
-    void*           _securityToken;
-    mach_port_t     _wakePort;
-    IOCommandGate*  _commandGate;
-    IOWorkLoop*     _workLoop;
-    bool            _entitled;
-    bool            _authorized;
-    bool            _privileged;
-    uint64_t        _pivilegedDeviceRequests[kMaxExtendedDataEntriesSupported];
-    uint32_t		_numPrivilegedRequests;
-    
-    
-public:
-    virtual bool start(IOService* provider);
-    virtual void stop(IOService* provider);
-    virtual bool open(IOService* forClient, IOOptionBits options = 0, void* arg = 0);
-    virtual void close(IOService* forClient, IOOptionBits options = 0);
-    virtual bool terminate(IOOptionBits options = 0);
-    virtual void free();
-    
-    virtual bool     initWithTask(task_t owningTask, void* security_id, UInt32 type, OSDictionary* properties);
-    virtual IOReturn clientClose(void);
-    
-protected:
-    static IOReturn _open(IOUSBUserClientLegacy* target, void* reference, IOExternalMethodArguments* arguments);
-    virtual IOReturn openGated(IOService* forClient, IOOptionBits options, void* arg);
-    
-    static IOReturn _close(IOUSBUserClientLegacy* target, void* reference, IOExternalMethodArguments* arguments);
-    virtual IOReturn closeGated(IOService* forClient, IOOptionBits options = 0);
-    
-    // TODO: is this superseded by registerNotificationPort?
-    static IOReturn _setAsyncPort(IOUSBUserClientLegacy* target, void* reference, IOExternalMethodArguments* arguments);
-    virtual IOReturn setAsyncPort(mach_port_t port);
-    
-    virtual IOReturn GetFrameNumber(IOUSBGetFrameStruct* data, UInt32* size);
-    virtual IOReturn GetMicroFrameNumber(IOUSBGetFrameStruct* data, UInt32* size);
-    virtual IOReturn GetFrameNumberWithTime(IOUSBGetFrameStruct* data, UInt32* size);
-    
-    virtual IOReturn GetConfigDescriptor(UInt8 configIndex, IOUSBConfigurationDescriptorPtr desc, UInt32* size);
-    virtual IOReturn GetConfigDescriptor(UInt8 configIndex, IOMemoryDescriptor* mem, uint32_t* size);
-    
-    virtual IOService* GetController(void) = 0;
-    virtual IOService* GetDevice(void)     = 0;
-    
-#pragma mark Miscellaneous
-protected:
-    enum tDebugLoggingMasks
-    {
-        kDebugLoggingAlways  = 0x0001,
-        kDebugLoggingVerbose = 0x0002,
-        kDebugLoggingSession = 0x0020,
-        
-        kDebugLoggingAssert  = 0x0100,
-        kDebugLoggingKprintf = 0x10000
-    };
-    
-    uint32_t _debugLoggingMask;
-    
-    virtual void requestCompletion(void* parameter, IOReturn status, uint32_t bytesTransferred);
-    virtual bool isAuthorized(void);
-};
-
-#endif
-
-#endif
-
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/usb/USB.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h
--- /tmp/59329-18111/IOKit.framework/Headers/usb/USB.h	2019-06-05 16:02:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USB.h	2019-06-01 13:49:35.000000000 -0700
@@ -2,14 +2,14 @@
  * Copyright � 1998-2014 Apple Inc. All rights reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,212 +17,214 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
 #ifndef _USB_H
 #define _USB_H
 
-#if KERNEL
-	#include <libkern/OSByteOrder.h>
-	#include <IOKit/IOMemoryDescriptor.h>
+#include <IOKit/IOTypes.h>
+#include <libkern/OSByteOrder.h>
+#include <IOKit/usb/USBSpec.h>
+#include <IOKit/usb/IOUSBHostFamilyDefinitions.h>
+#include <IOKit/usb/AppleUSBDefinitions.h>
 
-#ifndef __IOUSBFAMILY__
-#warning "Deprecated header file.  See IOUSBHostFamily for USB-Host KPI."
-#endif
 
-#else
-	#include <libkern/OSByteOrder.h>
+#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+//these headers were previously exported for iOS clients
+#include <IOKit/usb/IOUSBHostFamily.h>
+#include <IOKit/usb/StandardUSB.h>
+
+// These are for Apple internal use only
+#define kIOUSBMessageUpdateIdlePolicy    kUSBHostMessageUpdateIdlePolicy
+#define kIOUSBMessageRemoteWake          kUSBHostMessageRemoteWake
 #endif
 
-#include <IOKit/IOTypes.h>
+#if KERNEL
+#include <IOKit/IOMemoryDescriptor.h>
+#endif /* KERNEL */
 
-#if !defined(__USB__)
-#    include <IOKit/usb/USBSpec.h>
-#endif
 
 #ifdef __cplusplus
 extern "C" {
 #endif
 
-    /*!
-    @header		USB.h
-     @abstract	Public Interfaces to the USB implementation in Mac OS X.
-     @discussion	This header file contains definitions and structures that are used in the different USB API's in Mac OS X, both in the kernel and in the user space.
-     */
-
-    /*!
-    @defineblock	Endian conversion definitions
-     @discussion The USB API's use a convention of specifying parameters in the host order.  The USB spec specifies that multi-byte items should be
-     formatted in little endian order.  The following macros allow one to translate multi-byte values from Host order to USB order and vice versa.  There are separate macros for
-     in-kernel use and for user space use.
-     */
-#define USBToHostWord OSSwapLittleToHostInt16
-#define HostToUSBWord OSSwapHostToLittleInt16
-#define USBToHostLong OSSwapLittleToHostInt32
-#define HostToUSBLong OSSwapHostToLittleInt32
-    /*! @/defineblock */
+/*!
+   @header		USB.h
+   @abstract	Public Interfaces to the USB implementation in Mac OS X.
+   @discussion	This header file contains definitions and structures that are used in the different USB API's in Mac OS X, both in the kernel and in the user space.
+ */
+
+/*!
+   @defineblock	Endian conversion definitions
+   @discussion The USB API's use a convention of specifying parameters in the host order.  The USB spec specifies that multi-byte items should be
+   formatted in little endian order.  The following macros allow one to translate multi-byte values from Host order to USB order and vice versa.  There are separate macros for
+   in-kernel use and for user space use.
+ */
+#define USBToHostWord USBToHost16
+#define HostToUSBWord HostToUSB16
+#define USBToHostLong USBToHost32
+#define HostToUSBLong HostToUSB32
+/*! @/defineblock */
 
 #ifndef USBBitRange
-#define USBBitRange(start, end)				\
-(								\
-((((UInt32) 0xFFFFFFFF) << (31 - (end))) >>		\
-((31 - (end)) + (start))) <<				\
-(start)							\
-)
+#define USBBitRange(start, end) IOUSBBitRange(start, end)
 #endif
-	
+
 #ifndef USBBitRangePhase
-#define USBBitRangePhase(start, end)				\
-(start)
+#define USBBitRangePhase(start, end) IOUSBBitRangePhase(start, end)
 #endif
-	
-    /*!
-    @enum Miscellaneous Constants
-    @discussion 
-    */
-    enum {
-		kUSBDeviceIDShift = 7,
-		kUSBMaxDevices = 128,
-		kUSBMaxDevice = kUSBMaxDevices-1,
-		kUSBDeviceIDMask = 0x7f,
-        kUSBTooManyDevicesAddress = 0xfffe,
-		
-		kUSBPipeIDMask = 0xf,
-		kUSBMaxPipes = 32,	// In and Out pipes can have same pipe number.
-		
-		kUSBInterfaceIDShift = 8,
-		kUSBMaxInterfaces = 1 << kUSBInterfaceIDShift,
-		kUSBInterfaceIDMask = kUSBMaxInterfaces-1,
-		
-		kUSBEndPtShift = 7,
-		kUSBDeviceMask = ((1 << kUSBEndPtShift) -1),
-		
-		kUSBNoPipeIdx = -1,
-        
+
+/*!
+   @enum Miscellaneous Constants
+   @discussion
+ */
+enum
+{
+    kUSBDeviceIDShift         = 7,
+    kUSBMaxDevices            = 128,
+    kUSBMaxDevice             = kUSBMaxDevices - 1,
+    kUSBDeviceIDMask          = 0x7f,
+    kUSBTooManyDevicesAddress = 0xfffe,
+
+    kUSBPipeIDMask = 0xf,
+    kUSBMaxPipes   = 32,        // In and Out pipes can have same pipe number.
+
+    kUSBInterfaceIDShift = 8,
+    kUSBMaxInterfaces    = 1 << kUSBInterfaceIDShift,
+    kUSBInterfaceIDMask  = kUSBMaxInterfaces - 1,
+
+    kUSBEndPtShift = 7,
+    kUSBDeviceMask = ((1 << kUSBEndPtShift) - 1),
+
+    kUSBNoPipeIdx = -1,
+
 #ifndef __OPEN_SOURCE__
-        // In order to ameliorate the effects of PCI Pause on drivers that do not subscribe to the USB Notifications for it, we have decided to sleep threads that come into the UIM
-        // while we are in PCI Pause.  We will wake those threads up after the root hub drivers are back ON.  However, we needed a way to detect that an I/O was coming from user space.
-        // One way to solve that would be to power manage the user client and do the sleep/wake there, but that was a big undertaking.  Another way is for the user client to somehow
-        // let the UIM know through some APIs.  We decided on a quick way by using bits that are part of the API to communicate that the request is coming from user space.  For device
-        // requests we use the wLenDone field, a 32-bit quantity, but whose maximum value is only 16 bits.  Same goes for the streamID of bulk requests.  Those bits are set by the user
-        // client and cleared by the controller after checking them.  If they are set and PCI Pause is active, we will sleep that request.
+    // In order to ameliorate the effects of PCI Pause on drivers that do not subscribe to the USB Notifications for it, we have decided to sleep threads that come into the UIM
+    // while we are in PCI Pause.  We will wake those threads up after the root hub drivers are back ON.  However, we needed a way to detect that an I/O was coming from user space.
+    // One way to solve that would be to power manage the user client and do the sleep/wake there, but that was a big undertaking.  Another way is for the user client to somehow
+    // let the UIM know through some APIs.  We decided on a quick way by using bits that are part of the API to communicate that the request is coming from user space.  For device
+    // requests we use the wLenDone field, a 32-bit quantity, but whose maximum value is only 16 bits.  Same goes for the streamID of bulk requests.  Those bits are set by the user
+    // client and cleared by the controller after checking them.  If they are set and PCI Pause is active, we will sleep that request.
 #endif
-		kUSBUCRequestWithoutUSBNotificationMask = (1 << 30),
-		kUSBEndpointTransferTypeUCMask			= (1 << 7),
-		
-		// Constants for streams
-		kUSBStream0 					= 0,
-		kUSBMaxStream 					= 65533,
-		kUSBPRimeStream 				= 0xfffe,
-		kUSBNoStream 					= 0xffff,
-		kUSBAllStreams 					= 0xffffffff, 		// Obsolete, use kUSBStreamIDAllStreamsMask
-		kUSBStreamIDMask				= 0xffff,
-		kUSBStreamIDAllStreamsMask		= (1 << 31)
-	};
-
-/*!
-@enum bRequest Shifts and Masks
-@discussion These are used to create the macro to encode the bRequest filed of a Device Request
-*/
-enum {
-    kUSBRqDirnShift = 7,
-    kUSBRqDirnMask = 1,
-
-    kUSBRqTypeShift = 5,
-    kUSBRqTypeMask = 3,
-
-    kUSBRqRecipientMask = 0X1F
-};
-
-/*!
-@defined USBmakebmRequestType 
-@discussion Macro to encode the bRequest field of a Device Request.  It is used when constructing an IOUSBDevRequest.
-*/
-#define USBmakebmRequestType(direction, type, recipient)		\
-    (((direction & kUSBRqDirnMask) << kUSBRqDirnShift) |			\
-    ((type & kUSBRqTypeMask) << kUSBRqTypeShift) |			\
-    (recipient & kUSBRqRecipientMask))
-
-/*!
-@enum kUSBMaxIsocFrameReqCount 
-@discussion Maximum size in bytes allowed for one Isochronous frame
-*/
-enum {
-    kUSBMaxFSIsocEndpointReqCount = 1023,	// max size (bytes) of any one Isoc frame for 1 FS endpoint
-	kUSBMaxHSIsocEndpointReqCount = 3072,	// max size (bytes) of any one Isoc frame for 1 HS endpoint
-	kUSBMaxHSIsocFrameCount = 7168			// max size (bytes) of all Isoc transfers in a HS frame
-};
-
-/*!
-@defined EncodeRequest 
-@discussion Macro that encodes the bRequest and bRequestType fields of a IOUSBDevRequest into a single value.  It is useful when one needs
-to know what type of request the IOUSBDevRequest encodes and simplifies comparisons.
-*/
-#define EncodeRequest(request, direction, type, recipient)		\
-    (((UInt16)request << 8) +	    					\
-              ((UInt16)recipient +					\
-                        ((UInt16)type << kUSBRqTypeShift) +		\
-                        ((UInt16)direction << kUSBRqDirnShift)))
-
-
-/*!
-@enum Standard Device Requests
-@discussion Encoding of the standard device requests.
-<tt>
-<pre><b>
-bmRequestType bRequest          wValue        wIndex     wLength Data</b>
-00000000B     CLEAR_FEATURE     Feature       Zero       Zero    None (device)
-00000001B                       Feature       Interface  Zero    None (Interface)
-00000010B                       Feature       Endpoint   Zero    None (Endpoint)
-
-10000000B     GET_CONFIGURATION Zero          Zero       One     Configuration
-10000000B     GET_DESCRIPTOR    Type          LangID     Length  Descriptor
-10000001B     GET_INTERFACE     Zero          Interface  One     Alternate
-
-10000000B     GET_STATUS        Zero          Zero       Two     status (device)
-10000001B                       Zero          Interface  Two     status (Interface)
-10000010B                       Zero          Endpoint   Two     status (Endpoint)
-
-00000000B     SET_ADDRESS       Address       Zero       Zero    None
-00000000B     SET_CONFIGURATION Configuration Zero       Zero    None
-00000000B     SET_DESCRIPTOR    Type          LangID     Length  Descriptor
-
-00000000B     SET_FEATURE       Feature       Zero       Zero    None (device)
-00000001B                       Feature       Interface  Zero    None (Interface)
-00000010B                       Feature       Endpoint   Zero    None (Endpoint)
-
-00000001B     SET_INTERFACE     Alternate     Interface  Zero    None
-10000010B     SYNCH_FRAME       Zero          Endpoint   Two     Frame Number
-</pre>
-</tt>
-*/
-enum {
-    kClearDeviceFeature     = EncodeRequest(kUSBRqClearFeature,  kUSBOut, kUSBStandard, kUSBDevice),
-    kClearInterfaceFeature  = EncodeRequest(kUSBRqClearFeature,  kUSBOut, kUSBStandard, kUSBInterface),
-    kClearEndpointFeature   = EncodeRequest(kUSBRqClearFeature,  kUSBOut, kUSBStandard, kUSBEndpoint),
-    kGetConfiguration       = EncodeRequest(kUSBRqGetConfig,     kUSBIn,  kUSBStandard, kUSBDevice),
-    kGetDescriptor          = EncodeRequest(kUSBRqGetDescriptor, kUSBIn,  kUSBStandard, kUSBDevice),
-    kGetInterface           = EncodeRequest(kUSBRqGetInterface,  kUSBIn,  kUSBStandard, kUSBInterface),
-    kGetDeviceStatus        = EncodeRequest(kUSBRqGetStatus,     kUSBIn,  kUSBStandard, kUSBDevice),
-    kGetInterfaceStatus     = EncodeRequest(kUSBRqGetStatus,     kUSBIn,  kUSBStandard, kUSBInterface),
-    kGetEndpointStatus      = EncodeRequest(kUSBRqGetStatus,     kUSBIn,  kUSBStandard, kUSBEndpoint),
-    kSetAddress             = EncodeRequest(kUSBRqSetAddress,    kUSBOut, kUSBStandard, kUSBDevice),
-    kSetConfiguration       = EncodeRequest(kUSBRqSetConfig,     kUSBOut, kUSBStandard, kUSBDevice),
-    kSetDescriptor          = EncodeRequest(kUSBRqSetDescriptor, kUSBOut, kUSBStandard, kUSBDevice),
-    kSetDeviceFeature       = EncodeRequest(kUSBRqSetFeature,    kUSBOut, kUSBStandard, kUSBDevice),
-    kSetInterfaceFeature    = EncodeRequest(kUSBRqSetFeature,    kUSBOut, kUSBStandard, kUSBInterface),
-    kSetEndpointFeature     = EncodeRequest(kUSBRqSetFeature,    kUSBOut, kUSBStandard, kUSBEndpoint),
-    kSetInterface           = EncodeRequest(kUSBRqSetInterface,  kUSBOut, kUSBStandard, kUSBInterface),
-    kSyncFrame              = EncodeRequest(kUSBRqSyncFrame,     kUSBIn,  kUSBStandard, kUSBEndpoint),
+    kUSBUCRequestWithoutUSBNotificationMask = (1 << 30),
+    kUSBEndpointTransferTypeUCMask          = (1 << 7),
+
+    // Constants for streams
+    kUSBStream0                = 0,
+    kUSBMaxStream              = 65533,
+    kUSBPRimeStream            = 0xfffe,
+    kUSBNoStream               = 0xffff,
+    kUSBAllStreams             = 0xffffffff,                                            // Obsolete, use kUSBStreamIDAllStreamsMask
+    kUSBStreamIDMask           = 0xffff,
+    kUSBStreamIDAllStreamsMask = (1 << 31)
+};
+
+/*!
+   @enum bRequest Shifts and Masks
+   @discussion These are used to create the macro to encode the bRequest field of a Device Request
+ */
+enum
+{
+    kUSBRqDirnShift = kIOUSBDeviceRequestDirectionPhase,
+    kUSBRqDirnMask  = 1,
+
+    kUSBRqTypeShift = kIOUSBDeviceRequestTypePhase,
+    kUSBRqTypeMask  = 3,
+
+    kUSBRqRecipientMask = kIOUSBDeviceRequestRecipientMask
+};
+
+/*!
+   @defined USBmakebmRequestType
+   @discussion Macro to encode the bmRequestType field of a Device Request.  It is used when constructing an IOUSBDevRequest.
+ */
+#define USBmakebmRequestType(direction, type, recipient) \
+    (((direction & kUSBRqDirnMask) << kUSBRqDirnShift) | \
+     ((type & kUSBRqTypeMask) << kUSBRqTypeShift) |      \
+     (recipient & kUSBRqRecipientMask))
+
+/*!
+   @enum kUSBMaxIsocFrameReqCount
+   @discussion Maximum size in bytes allowed for one Isochronous frame
+ */
+enum
+{
+    kUSBMaxFSIsocEndpointReqCount = 1023,       // max size (bytes) of any one Isoc frame for 1 FS endpoint
+    kUSBMaxHSIsocEndpointReqCount = 3072,       // max size (bytes) of any one Isoc frame for 1 HS endpoint
+    kUSBMaxHSIsocFrameCount       = 7168                // max size (bytes) of all Isoc transfers in a HS frame
+};
+
+/*!
+   @defined EncodeRequest
+   @discussion Macro that encodes the bRequest and bRequestType fields of a IOUSBDevRequest into a single value.  It is useful when one needs
+   to know what type of request the IOUSBDevRequest encodes and simplifies comparisons.
+ */
+#define EncodeRequest(request, direction, type, recipient) \
+    (((UInt16)request << 8) +                              \
+     ((UInt16)recipient +                                  \
+      ((UInt16)type << kUSBRqTypeShift) +                  \
+      ((UInt16)direction << kUSBRqDirnShift)))
+
+
+/*!
+   @enum Standard Device Requests
+   @discussion Encoding of the standard device requests.
+   <tt>
+   <pre><b>
+   bmRequestType bRequest          wValue        wIndex     wLength Data</b>
+   00000000B     CLEAR_FEATURE     Feature       Zero       Zero    None (device)
+   00000001B                       Feature       Interface  Zero    None (Interface)
+   00000010B                       Feature       Endpoint   Zero    None (Endpoint)
+
+   10000000B     GET_CONFIGURATION Zero          Zero       One     Configuration
+   10000000B     GET_DESCRIPTOR    Type          LangID     Length  Descriptor
+   10000001B     GET_INTERFACE     Zero          Interface  One     Alternate
+
+   10000000B     GET_STATUS        Zero          Zero       Two     status (device)
+   10000001B                       Zero          Interface  Two     status (Interface)
+   10000010B                       Zero          Endpoint   Two     status (Endpoint)
+
+   00000000B     SET_ADDRESS       Address       Zero       Zero    None
+   00000000B     SET_CONFIGURATION Configuration Zero       Zero    None
+   00000000B     SET_DESCRIPTOR    Type          LangID     Length  Descriptor
+
+   00000000B     SET_FEATURE       Feature       Zero       Zero    None (device)
+   00000001B                       Feature       Interface  Zero    None (Interface)
+   00000010B                       Feature       Endpoint   Zero    None (Endpoint)
+
+   00000001B     SET_INTERFACE     Alternate     Interface  Zero    None
+   10000010B     SYNCH_FRAME       Zero          Endpoint   Two     Frame Number
+   </pre>
+   </tt>
+ */
+enum
+{
+    kClearDeviceFeature    = EncodeRequest(kUSBRqClearFeature,  kUSBOut, kUSBStandard, kUSBDevice),
+    kClearInterfaceFeature = EncodeRequest(kUSBRqClearFeature,  kUSBOut, kUSBStandard, kUSBInterface),
+    kClearEndpointFeature  = EncodeRequest(kUSBRqClearFeature,  kUSBOut, kUSBStandard, kUSBEndpoint),
+    kGetConfiguration      = EncodeRequest(kUSBRqGetConfig,     kUSBIn,  kUSBStandard, kUSBDevice),
+    kGetDescriptor         = EncodeRequest(kUSBRqGetDescriptor, kUSBIn,  kUSBStandard, kUSBDevice),
+    kGetInterface          = EncodeRequest(kUSBRqGetInterface,  kUSBIn,  kUSBStandard, kUSBInterface),
+    kGetDeviceStatus       = EncodeRequest(kUSBRqGetStatus,     kUSBIn,  kUSBStandard, kUSBDevice),
+    kGetInterfaceStatus    = EncodeRequest(kUSBRqGetStatus,     kUSBIn,  kUSBStandard, kUSBInterface),
+    kGetEndpointStatus     = EncodeRequest(kUSBRqGetStatus,     kUSBIn,  kUSBStandard, kUSBEndpoint),
+    kSetAddress            = EncodeRequest(kUSBRqSetAddress,    kUSBOut, kUSBStandard, kUSBDevice),
+    kSetConfiguration      = EncodeRequest(kUSBRqSetConfig,     kUSBOut, kUSBStandard, kUSBDevice),
+    kSetDescriptor         = EncodeRequest(kUSBRqSetDescriptor, kUSBOut, kUSBStandard, kUSBDevice),
+    kSetDeviceFeature      = EncodeRequest(kUSBRqSetFeature,    kUSBOut, kUSBStandard, kUSBDevice),
+    kSetInterfaceFeature   = EncodeRequest(kUSBRqSetFeature,    kUSBOut, kUSBStandard, kUSBInterface),
+    kSetEndpointFeature    = EncodeRequest(kUSBRqSetFeature,    kUSBOut, kUSBStandard, kUSBEndpoint),
+    kSetInterface          = EncodeRequest(kUSBRqSetInterface,  kUSBOut, kUSBStandard, kUSBInterface),
+    kSyncFrame             = EncodeRequest(kUSBRqSyncFrame,     kUSBIn,  kUSBStandard, kUSBEndpoint),
 };
 
 /*!
-@defined kCallInterfaceOpenWithGate
- @discussion If the USB Device has this property, drivers for any of its interfaces will have their handleOpen method called while holding the workloop gate.
+   @defined kCallInterfaceOpenWithGate
+   @discussion If the USB Device has this property, drivers for any of its interfaces will have their handleOpen method called while holding the workloop gate.
  */
-#define kCallInterfaceOpenWithGate	"kCallInterfaceOpenWithGate"
+#define kCallInterfaceOpenWithGate      "kCallInterfaceOpenWithGate"
 
 // TYPES
 
@@ -236,11 +238,12 @@
     @param frStatus Returns status associated with the frame.
     @param frReqCount Input specifiying how many bytes to read or write.
     @param frActCount Actual # of bytes transferred.
-*/
-typedef struct IOUSBIsocFrame {
-    IOReturn                        frStatus;
-    UInt16                          frReqCount;
-    UInt16                          frActCount;
+ */
+typedef struct IOUSBIsocFrame
+{
+    IOReturn frStatus;
+    UInt16   frReqCount;
+    UInt16   frActCount;
 } IOUSBIsocFrame;
 
 
@@ -252,44 +255,44 @@
     @param frReqCount Input specifiying how many bytes to read or write.
     @param frActCount Actual # of bytes transferred.
     @param frTimeStamp Time stamp that indicates time when frame was procesed.
-*/
-struct IOUSBLowLatencyIsocFrame {
-    IOReturn                        frStatus;
-    UInt16                          frReqCount;
-    UInt16                          frActCount;
-    AbsoluteTime		    frTimeStamp;
+ */
+struct IOUSBLowLatencyIsocFrame
+{
+    IOReturn     frStatus;
+    UInt16       frReqCount;
+    UInt16       frActCount;
+    AbsoluteTime frTimeStamp;
 };
+
 typedef struct IOUSBLowLatencyIsocFrame IOUSBLowLatencyIsocFrame;
 
 /*!
-@typedef IOUSBCompletionAction
- @discussion Function called when USB I/O completes.
- @param target The target specified in the IOUSBCompletion struct.
- @param parameter The parameter specified in the IOUSBCompletion struct.
- @param status Completion status.
- @param bufferSizeRemaining Bytes left to be transferred.
- */
-typedef void (*IOUSBCompletionAction)(
-                                      void *			target,
-                                      void *			parameter,
-                                      IOReturn		status,
-                                      UInt32			bufferSizeRemaining);
-
-/*!
-@typedef IOUSBCompletionActionWithTimeStamp
- @discussion Function called when USB I/O completes.
- @param target The target specified in the IOUSBCompletion struct.
- @param parameter The parameter specified in the IOUSBCompletion struct.
- @param status Completion status.
- @param bufferSizeRemaining Bytes left to be transferred.
- @param timeStamp Time at which the transaction was processed.
- */
-typedef void (*IOUSBCompletionActionWithTimeStamp)(
-                                      void *		target,
-                                      void *		parameter,
-                                      IOReturn		status,
-                                      UInt32		bufferSizeRemaining,
-                                      AbsoluteTime	timeStamp);
+   @typedef IOUSBCompletionAction
+   @discussion Function called when USB I/O completes.
+   @param target The target specified in the IOUSBCompletion struct.
+   @param parameter The parameter specified in the IOUSBCompletion struct.
+   @param status Completion status.
+   @param bufferSizeRemaining Bytes left to be transferred.
+ */
+typedef void (* IOUSBCompletionAction)(void*    target,
+                                       void*    parameter,
+                                       IOReturn status,
+                                       UInt32   bufferSizeRemaining);
+
+/*!
+   @typedef IOUSBCompletionActionWithTimeStamp
+   @discussion Function called when USB I/O completes.
+   @param target The target specified in the IOUSBCompletion struct.
+   @param parameter The parameter specified in the IOUSBCompletion struct.
+   @param status Completion status.
+   @param bufferSizeRemaining Bytes left to be transferred.
+   @param timeStamp Time at which the transaction was processed.
+ */
+typedef void (* IOUSBCompletionActionWithTimeStamp)(void*        target,
+                                                    void*        parameter,
+                                                    IOReturn     status,
+                                                    UInt32       bufferSizeRemaining,
+                                                    AbsoluteTime timeStamp);
 
 /*!
     @typedef IOUSBIsocCompletionAction
@@ -298,12 +301,11 @@
     @param parameter The parameter specified in the IOUSBIsocCompletion struct.
     @param status Completion status.
     @param pFrames Pointer to the frame list containing the status for each frame transferred.
-*/
-typedef void (*IOUSBIsocCompletionAction)(
-                void *			target,
-                void *			parameter,
-                IOReturn		status,
-                IOUSBIsocFrame		*pFrames);
+ */
+typedef void (* IOUSBIsocCompletionAction)(void*           target,
+                                           void*           parameter,
+                                           IOReturn        status,
+                                           IOUSBIsocFrame* pFrames);
 
 /*!
     @typedef IOUSBLowLatencyIsocCompletionAction
@@ -312,37 +314,38 @@
     @param parameter The parameter specified in the IOUSBLowLatencyIsocCompletion struct.
     @param status Completion status.
     @param pFrames Pointer to the low latency frame list containing the status for each frame transferred.
-*/
-typedef void (*IOUSBLowLatencyIsocCompletionAction)(
-                void *				target,
-                void *				parameter,
-                IOReturn			status,
-                IOUSBLowLatencyIsocFrame	*pFrames);
-
-/*!
-@typedef IOUSBCompletion
- @discussion Struct specifying action to perform when a USB I/O completes.
- @param target The target to pass to the action function.
- @param action The function to call.
- @param parameter The parameter to pass to the action function.
- */
-typedef struct IOUSBCompletion {
-    void * 			target;
-    IOUSBCompletionAction	action;
-    void *			parameter;
+ */
+typedef void (* IOUSBLowLatencyIsocCompletionAction)(void*                     target,
+                                                     void*                     parameter,
+                                                     IOReturn                  status,
+                                                     IOUSBLowLatencyIsocFrame* pFrames);
+
+/*!
+   @typedef IOUSBCompletion
+   @discussion Struct specifying action to perform when a USB I/O completes.
+   @param target The target to pass to the action function.
+   @param action The function to call.
+   @param parameter The parameter to pass to the action function.
+ */
+typedef struct IOUSBCompletion
+{
+    void*                 target;
+    IOUSBCompletionAction action;
+    void*                 parameter;
 } IOUSBCompletion;
 
 /*!
-@typedef IOUSBCompletionWithTimeStamp
- @discussion Struct specifying action to perform when a USB I/O completes.
- @param target The target to pass to the action function.
- @param action The function to call.
- @param parameter The parameter to pass to the action function.
- */
-typedef struct IOUSBCompletionWithTimeStamp {
-    void * 				target;
-    IOUSBCompletionActionWithTimeStamp	action;
-    void *				parameter;
+   @typedef IOUSBCompletionWithTimeStamp
+   @discussion Struct specifying action to perform when a USB I/O completes.
+   @param target The target to pass to the action function.
+   @param action The function to call.
+   @param parameter The parameter to pass to the action function.
+ */
+typedef struct IOUSBCompletionWithTimeStamp
+{
+    void*                              target;
+    IOUSBCompletionActionWithTimeStamp action;
+    void*                              parameter;
 } IOUSBCompletionWithTimeStamp;
 
 /*!
@@ -351,11 +354,12 @@
     @param target The target to pass to the action function.
     @param action The function to call.
     @param parameter The parameter to pass to the action function.
-*/
-typedef struct IOUSBIsocCompletion {
-    void * 			target;
-    IOUSBIsocCompletionAction	action;
-    void *			parameter;
+ */
+typedef struct IOUSBIsocCompletion
+{
+    void*                     target;
+    IOUSBIsocCompletionAction action;
+    void*                     parameter;
 } IOUSBIsocCompletion;
 
 /*!
@@ -364,417 +368,228 @@
     @param target The target to pass to the action function.
     @param action The function to call.
     @param parameter The parameter to pass to the action function.
-*/
-typedef struct IOUSBLowLatencyIsocCompletion {
-    void * 				target;
-    IOUSBLowLatencyIsocCompletionAction	action;
-    void *				parameter;
+ */
+typedef struct IOUSBLowLatencyIsocCompletion
+{
+    void*                               target;
+    IOUSBLowLatencyIsocCompletionAction action;
+    void*                               parameter;
 } IOUSBLowLatencyIsocCompletion;
 
+/*!
+   @defineblock IOUSBFamily error codes
+   @discussion  Errors specific to the IOUSBFamily.  Note that the iokit_usb_err(x) translates to 0xe0004xxx, where xxx is the value in parenthesis as a hex number.
+ */
+
+#define iokit_usb_err(return )                               (IOReturn)(sys_iokit | sub_iokit_usb | return )
+#define kIOUSBUnknownPipeErr                                iokit_usb_err(0x61)     // 0xe0004061  Pipe ref not recognized
+#define kIOUSBTooManyPipesErr                               iokit_usb_err(0x60)     // 0xe0004060  Too many pipes
+#define kIOUSBNoAsyncPortErr                                iokit_usb_err(0x5f)     // 0xe000405f  no async port
+#define kIOUSBNotEnoughPipesErr                             iokit_usb_err(0x5e)     // 0xe000405e  not enough pipes in interface
+#define kIOUSBNotEnoughPowerErr                             iokit_usb_err(0x5d)     // 0xe000405d  not enough power for selected configuration
+#define kIOUSBEndpointNotFound                              iokit_usb_err(0x57)     // 0xe0004057  Endpoint Not found
+#define kIOUSBConfigNotFound                                iokit_usb_err(0x56)     // 0xe0004056  Configuration Not found
+#define kIOUSBPortWasSuspended                              iokit_usb_err(0x52)     // 0xe0004052  The transaction was returned because the port was suspended
+#define kIOUSBPipeStalled                                   iokit_usb_err(0x4f)     // 0xe000404f  Pipe has stalled, error needs to be cleared
+#define kIOUSBInterfaceNotFound                             iokit_usb_err(0x4e)     // 0xe000404e  Interface ref not recognized
+#define kIOUSBLowLatencyBufferNotPreviouslyAllocated        iokit_usb_err(0x4d)     // 0xe000404d  Attempted to use user land low latency isoc calls w/out calling PrepareBuffer (on the data buffer) first
+#define kIOUSBLowLatencyFrameListNotPreviouslyAllocated     iokit_usb_err(0x4c)     // 0xe000404c  Attempted to use user land low latency isoc calls w/out calling PrepareBuffer (on the frame list) first
+#define kIOUSBHighSpeedSplitError                           iokit_usb_err(0x4b)     // 0xe000404b  Error to hub on high speed bus trying to do split transaction
+#define kIOUSBSyncRequestOnWLThread                         iokit_usb_err(0x4a)     // 0xe000404a  A synchronous USB request was made on the workloop thread (from a callback?).  Only async requests are permitted in that case
+#define kIOUSBDeviceNotHighSpeed                            iokit_usb_err(0x49)     // 0xe0004049  Name is deprecated, see below
+#define kIOUSBDeviceTransferredToCompanion                  iokit_usb_err(0x49)     // 0xe0004049  The device has been tranferred to another controller for enumeration
+#define kIOUSBClearPipeStallNotRecursive                    iokit_usb_err(0x48)     // 0xe0004048  IOUSBPipe::ClearPipeStall should not be called recursively
+#define kIOUSBDevicePortWasNotSuspended                     iokit_usb_err(0x47)     // 0xe0004047  Port was not suspended
+#define kIOUSBEndpointCountExceeded                         iokit_usb_err(0x46)     // 0xe0004046  The endpoint was not created because the controller cannot support more endpoints
+#define kIOUSBDeviceCountExceeded                           iokit_usb_err(0x45)     // 0xe0004045  The device cannot be enumerated because the controller cannot support more devices
+#define kIOUSBStreamsNotSupported                           iokit_usb_err(0x44)     // 0xe0004044  The request cannot be completed because the XHCI controller does not support streams
+#define kIOUSBInvalidSSEndpoint                             iokit_usb_err(0x43)     // 0xe0004043  An endpoint found in a SuperSpeed device is invalid (usually because there is no Endpoint Companion Descriptor)
+#define kIOUSBTooManyTransactionsPending                    iokit_usb_err(0x42)     // 0xe0004042  The transaction cannot be submitted because it would exceed the allowed number of pending transactions
+
+#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#define kIOUSBTransactionReturned                           kIOReturnAborted
+#define kIOUSBTransactionTimeout                            kIOReturnTimeout
+#else
+#define kIOUSBTransactionReturned                           iokit_usb_err(0x50)     // 0xe0004050  The transaction has been returned to the caller
+#define kIOUSBTransactionTimeout                            iokit_usb_err(0x51)     // 0xe0004051  Transaction timed out
+#endif
 
 /*!
-@defineblock IOUSBFamily error codes
-@discussion  Errors specific to the IOUSBFamily.  Note that the iokit_usb_err(x) translates to 0xe0004xxx, where xxx is the value in parenthesis as a hex number.
-*/
-
-#define	iokit_usb_err(return)								(IOReturn)(sys_iokit|sub_iokit_usb|return)
-#define kIOUSBUnknownPipeErr								iokit_usb_err(0x61)									// 0xe0004061  Pipe ref not recognized
-#define kIOUSBTooManyPipesErr								iokit_usb_err(0x60)									// 0xe0004060  Too many pipes
-#define kIOUSBNoAsyncPortErr								iokit_usb_err(0x5f)									// 0xe000405f  no async port
-#define kIOUSBNotEnoughPipesErr								iokit_usb_err(0x5e)									// 0xe000405e  not enough pipes in interface
-#define kIOUSBNotEnoughPowerErr								iokit_usb_err(0x5d)									// 0xe000405d  not enough power for selected configuration
-#define kIOUSBEndpointNotFound								iokit_usb_err(0x57)									// 0xe0004057  Endpoint Not found
-#define kIOUSBConfigNotFound								iokit_usb_err(0x56)									// 0xe0004056  Configuration Not found
-#define kIOUSBTransactionTimeout							iokit_usb_err(0x51)									// 0xe0004051  Transaction timed out
-#define kIOUSBTransactionReturned							iokit_usb_err(0x50)									// 0xe0004050  The transaction has been returned to the caller
-#define kIOUSBPipeStalled									iokit_usb_err(0x4f)									// 0xe000404f  Pipe has stalled, error needs to be cleared
-#define kIOUSBInterfaceNotFound								iokit_usb_err(0x4e)									// 0xe000404e  Interface ref not recognized
-#define kIOUSBLowLatencyBufferNotPreviouslyAllocated        iokit_usb_err(0x4d)									// 0xe000404d  Attempted to use user land low latency isoc calls w/out calling PrepareBuffer (on the data buffer) first 
-#define kIOUSBLowLatencyFrameListNotPreviouslyAllocated     iokit_usb_err(0x4c)									// 0xe000404c  Attempted to use user land low latency isoc calls w/out calling PrepareBuffer (on the frame list) first
-#define kIOUSBHighSpeedSplitError							iokit_usb_err(0x4b)									// 0xe000404b  Error to hub on high speed bus trying to do split transaction
-#define kIOUSBSyncRequestOnWLThread							iokit_usb_err(0x4a)									// 0xe000404a  A synchronous USB request was made on the workloop thread (from a callback?).  Only async requests are permitted in that case
-#define kIOUSBDeviceNotHighSpeed							iokit_usb_err(0x49)									// 0xe0004049  Name is deprecated, see below
-#define kIOUSBDeviceTransferredToCompanion					iokit_usb_err(0x49)									// 0xe0004049  The device has been tranferred to another controller for enumeration
-#define kIOUSBClearPipeStallNotRecursive 					iokit_usb_err(0x48)									// 0xe0004048  IOUSBPipe::ClearPipeStall should not be called recursively
-#define kIOUSBDevicePortWasNotSuspended 					iokit_usb_err(0x47)									// 0xe0004047  Port was not suspended
-#define kIOUSBEndpointCountExceeded							iokit_usb_err(0x46)									// 0xe0004046  The endpoint was not created because the controller cannot support more endpoints
-#define kIOUSBDeviceCountExceeded							iokit_usb_err(0x45)									// 0xe0004045  The device cannot be enumerated because the controller cannot support more devices
-#define kIOUSBStreamsNotSupported							iokit_usb_err(0x44)                                 // 0xe0004044  The request cannot be completed because the XHCI controller does not support streams
-#define kIOUSBInvalidSSEndpoint								iokit_usb_err(0x43)									// 0xe0004043  An endpoint found in a SuperSpeed device is invalid (usually because there is no Endpoint Companion Descriptor)
-#define kIOUSBTooManyTransactionsPending                    iokit_usb_err(0x42)                                 // 0xe0004042  The transaction cannot be submitted because it would exceed the allowed number of pending transactions
-    
-/*!
-@definedblock IOUSBFamily hardware error codes
-@discussion These errors are returned by the OHCI controller.  The # in parenthesis (xx) corresponds to the OHCI Completion Code.
-For the following Completion codes, we return a generic IOKit error instead of a USB specific error.  
-<tt>
-<pre>
-Completion Code         Error Returned              Description
-9                       kIOReturnUnderrun           (Data Underrun) EP returned less data than max packet size
-8                       kIOReturnOverrun            (Data Overrun) Packet too large or more data than buffer
-5                       kIOReturnNotResponding      Device Not responding
-4                       kIOUSBPipeStalled           Endpoint returned a STALL PID
-</pre>
-</tt>
-*/
-#define kIOUSBLinkErr           iokit_usb_err(0x10)		// 0xe0004010
-#define kIOUSBNotSent2Err       iokit_usb_err(0x0f)		// 0xe000400f Transaction not sent
-#define kIOUSBNotSent1Err       iokit_usb_err(0x0e)		// 0xe000400e Transaction not sent
-#define kIOUSBBufferUnderrunErr iokit_usb_err(0x0d)		// 0xe000400d Buffer Underrun (Host hardware failure on data out, PCI busy?)
-#define kIOUSBBufferOverrunErr  iokit_usb_err(0x0c)		// 0xe000400c Buffer Overrun (Host hardware failure on data out, PCI busy?)
-#define kIOUSBReserved2Err      iokit_usb_err(0x0b)		// 0xe000400b Reserved
-#define kIOUSBReserved1Err      iokit_usb_err(0x0a)		// 0xe000400a Reserved
-#define kIOUSBWrongPIDErr       iokit_usb_err(0x07)		// 0xe0004007 Pipe stall, Bad or wrong PID
-#define kIOUSBPIDCheckErr       iokit_usb_err(0x06)		// 0xe0004006 Pipe stall, PID CRC error
-#define kIOUSBDataToggleErr     iokit_usb_err(0x03)		// 0xe0004003 Pipe stall, Bad data toggle
-#define kIOUSBBitstufErr        iokit_usb_err(0x02)		// 0xe0004002 Pipe stall, bitstuffing
-#define kIOUSBCRCErr            iokit_usb_err(0x01)		// 0xe0004001 Pipe stall, bad CRC
+   @definedblock IOUSBFamily hardware error codes
+   @discussion These errors are returned by the OHCI controller.  The # in parenthesis (xx) corresponds to the OHCI Completion Code.
+   For the following Completion codes, we return a generic IOKit error instead of a USB specific error.
+   <tt>
+   <pre>
+   Completion Code         Error Returned              Description
+   9                       kIOReturnUnderrun           (Data Underrun) EP returned less data than max packet size
+   8                       kIOReturnOverrun            (Data Overrun) Packet too large or more data than buffer
+   5                       kIOReturnNotResponding      Device Not responding
+   4                       kIOUSBPipeStalled           Endpoint returned a STALL PID
+   </pre>
+   </tt>
+ */
+#define kIOUSBLinkErr           iokit_usb_err(0x10)             // 0xe0004010
+#define kIOUSBNotSent2Err       iokit_usb_err(0x0f)             // 0xe000400f Transaction not sent
+#define kIOUSBNotSent1Err       iokit_usb_err(0x0e)             // 0xe000400e Transaction not sent
+#define kIOUSBBufferUnderrunErr iokit_usb_err(0x0d)             // 0xe000400d Buffer Underrun (Host hardware failure on data out, PCI busy?)
+#define kIOUSBBufferOverrunErr  iokit_usb_err(0x0c)             // 0xe000400c Buffer Overrun (Host hardware failure on data out, PCI busy?)
+#define kIOUSBReserved2Err      iokit_usb_err(0x0b)             // 0xe000400b Reserved
+#define kIOUSBReserved1Err      iokit_usb_err(0x0a)             // 0xe000400a Reserved
+#define kIOUSBWrongPIDErr       iokit_usb_err(0x07)             // 0xe0004007 Pipe stall, Bad or wrong PID
+#define kIOUSBPIDCheckErr       iokit_usb_err(0x06)             // 0xe0004006 Pipe stall, PID CRC error
+#define kIOUSBDataToggleErr     iokit_usb_err(0x03)             // 0xe0004003 Pipe stall, Bad data toggle
+#define kIOUSBBitstufErr        iokit_usb_err(0x02)             // 0xe0004002 Pipe stall, bitstuffing
+#define kIOUSBCRCErr            iokit_usb_err(0x01)             // 0xe0004001 Pipe stall, bad CRC
 /*! @/definedblock */
 
 
 /*!
-@defineblock IOUSBFamily message codes
-@discussion  Messages specific to the IOUSBFamily.  Note that the iokit_usb_msg(x) translates to 0xe0004xxx, where xxx is the value in parenthesis as a hex number.
-*/
-#define iokit_usb_msg(message)						(UInt32)(sys_iokit|sub_iokit_usb|message)
-#define kIOUSBMessageHubResetPort					iokit_usb_msg(0x01)		// 0xe0004001  Message sent to a hub to reset a particular port
-#define kIOUSBMessageHubSuspendPort					iokit_usb_msg(0x02)		// 0xe0004002  Message sent to a hub to suspend a particular port
-#define kIOUSBMessageHubResumePort					iokit_usb_msg(0x03)		// 0xe0004003  Message sent to a hub to resume a particular port
-#define kIOUSBMessageHubIsDeviceConnected			iokit_usb_msg(0x04)		// 0xe0004004  Message sent to a hub to inquire whether a particular port has a device connected or not
-#define kIOUSBMessageHubIsPortEnabled				iokit_usb_msg(0x05)		// 0xe0004005  Message sent to a hub to inquire whether a particular port is enabled or not
-#define kIOUSBMessageHubReEnumeratePort				iokit_usb_msg(0x06)		// 0xe0004006  Message sent to a hub to reenumerate the device attached to a particular port
-#define kIOUSBMessagePortHasBeenReset				iokit_usb_msg(0x0a)		// 0xe000400a  Message sent to a device indicating that the port it is attached to has been reset
-#define kIOUSBMessagePortHasBeenResumed				iokit_usb_msg(0x0b)		// 0xe000400b  Message sent to a device indicating that the port it is attached to has been resumed
-#define kIOUSBMessageHubPortClearTT					iokit_usb_msg(0x0c)		// 0xe000400c  Message sent to a hub to clear the transaction translator
-#define kIOUSBMessagePortHasBeenSuspended			iokit_usb_msg(0x0d)		// 0xe000400d  Message sent to a device indicating that the port it is attached to has been suspended
-#define kIOUSBMessageFromThirdParty					iokit_usb_msg(0x0e)		// 0xe000400e  Message sent from a third party.  Uses IOUSBThirdPartyParam to encode the sender's ID
-#define kIOUSBMessagePortWasNotSuspended			iokit_usb_msg(0x0f)		// 0xe000400f  Message indicating that the hub driver received a resume request for a port that was not suspended
-#define kIOUSBMessageExpressCardCantWake			iokit_usb_msg(0x10)		// 0xe0004010  Message from a driver to a bus that an express card will disconnect on sleep and thus shouldn't wake
-#define kIOUSBMessageCompositeDriverReconfigured    iokit_usb_msg(0x11)		// 0xe0004011  Message from the composite driver indicating that it has finished re-configuring the device after a reset
-#define kIOUSBMessageHubSetPortRecoveryTime			iokit_usb_msg(0x12)		// 0xe0004012  Message sent to a hub to set the # of ms required when resuming a particular port
-#define kIOUSBMessageOvercurrentCondition			iokit_usb_msg(0x13)     // 0xe0004013  Message sent to the clients of the device's hub parent, when a device causes an overcurrent condition.  The message argument contains the locationID of the device
-#define kIOUSBMessageNotEnoughPower					iokit_usb_msg(0x14)     // 0xe0004014  Message sent to the clients of the device's hub parent, when a device causes an low power notice to be displayed.  The message argument contains the locationID of the device
-#define kIOUSBMessageController						iokit_usb_msg(0x15)		// 0xe0004015  Generic message sent from controller user client to controllers 
-#define	kIOUSBMessageRootHubWakeEvent				iokit_usb_msg(0x16)		// 0xe0004016  Message from the HC Wakeup code indicating that a Root Hub port has a wake event
-#define kIOUSBMessageReleaseExtraCurrent			iokit_usb_msg(0x17)		// 0xe0004017  Message to ask any clients using extra current to release it if possible
-#define kIOUSBMessageReallocateExtraCurrent			iokit_usb_msg(0x18)		// 0xe0004018  Message to ask any clients using extra current to attempt to allocate it some more
-#define kIOUSBMessageEndpointCountExceeded			iokit_usb_msg(0x19)		// 0xe0004019  Message sent to a device when endpoints cannot be created because the USB controller ran out of resources
-#define kIOUSBMessageDeviceCountExceeded			iokit_usb_msg(0x1a)		// 0xe000401a  Message sent by a hub when a device cannot be enumerated because the USB controller ran out of resources
-#define kIOUSBMessageHubPortDeviceDisconnected      iokit_usb_msg(0x1b)		// 0xe000401b  Message sent by a built-in hub when a device was disconnected
-#define kIOUSBMessageUnsupportedConfiguration		iokit_usb_msg(0x1c)     // 0xe000401c  Message sent to the clients of the device when a device is not supported in the current configuration.  The message argument contains the locationID of the device
-#define kIOUSBMessageHubCountExceeded               iokit_usb_msg(0x1d)     // 0xe000401d  Message sent when a 6th hub was plugged in and was not enumerated, as the USB spec only support 5 hubs in a chain
-#define kIOUSBMessageTDMLowBattery                  iokit_usb_msg(0x1e)     // 0xe000401e  Message sent when when an attached TDM system battery is running low.
-#define kIOUSBMessageLegacySuspendDevice            iokit_usb_msg(0x1f)     // 0xe000401f  Message sent to legacy interfaces when SuspedDevice() is called .
-#define kIOUSBMessageLegacyResetDevice              iokit_usb_msg(0x20)     // 0xe0004020  Message sent to legacy interfaces when ResetDevice() is called .
-#define kIOUSBMessageLegacyReEnumerateDevice        iokit_usb_msg(0x21)     // 0xe0004021  Message sent to legacy interfaces when ReEnumerateDevice() is called .
-#define kIOUSBMessageConfigurationSet               iokit_usb_msg(0x22)     // 0xe0004022  Message sent upon a SetConfiguration call 
-    
-/*! @/defineblock */
+   @defineblock IOUSBFamily message codes
+   @discussion  Messages specific to the IOUSBFamily.  Note that the iokit_usb_msg(x) translates to 0xe0004xxx, where xxx is the value in parenthesis as a hex number.
+ */
+#define iokit_usb_msg(message)                          (UInt32)(sys_iokit | sub_iokit_usb | message)
+#define kIOUSBMessageHubResetPort                       iokit_usb_msg(0x01)     // 0xe0004001  Message sent to a hub to reset a particular port
+#define kIOUSBMessageHubSuspendPort                     iokit_usb_msg(0x02)     // 0xe0004002  Message sent to a hub to suspend a particular port
+#define kIOUSBMessageHubResumePort                      iokit_usb_msg(0x03)     // 0xe0004003  Message sent to a hub to resume a particular port
+#define kIOUSBMessageHubIsDeviceConnected               iokit_usb_msg(0x04)     // 0xe0004004  Message sent to a hub to inquire whether a particular port has a device connected or not
+#define kIOUSBMessageHubIsPortEnabled                   iokit_usb_msg(0x05)     // 0xe0004005  Message sent to a hub to inquire whether a particular port is enabled or not
+#define kIOUSBMessageHubReEnumeratePort                 iokit_usb_msg(0x06)     // 0xe0004006  Message sent to a hub to reenumerate the device attached to a particular port
+#define kIOUSBMessagePortHasBeenReset                   iokit_usb_msg(0x0a)     // 0xe000400a  Message sent to a device indicating that the port it is attached to has been reset
+#define kIOUSBMessagePortHasBeenResumed                 iokit_usb_msg(0x0b)     // 0xe000400b  Message sent to a device indicating that the port it is attached to has been resumed
+#define kIOUSBMessageHubPortClearTT                     iokit_usb_msg(0x0c)     // 0xe000400c  Message sent to a hub to clear the transaction translator
+#define kIOUSBMessagePortHasBeenSuspended               iokit_usb_msg(0x0d)     // 0xe000400d  Message sent to a device indicating that the port it is attached to has been suspended
+#define kIOUSBMessageFromThirdParty                     iokit_usb_msg(0x0e)     // 0xe000400e  Message sent from a third party.  Uses IOUSBThirdPartyParam to encode the sender's ID
+#define kIOUSBMessagePortWasNotSuspended                iokit_usb_msg(0x0f)     // 0xe000400f  Message indicating that the hub driver received a resume request for a port that was not suspended
+#define kIOUSBMessageExpressCardCantWake                iokit_usb_msg(0x10)     // 0xe0004010  Message from a driver to a bus that an express card will disconnect on sleep and thus shouldn't wake
+#define kIOUSBMessageCompositeDriverReconfigured        iokit_usb_msg(0x11)     // 0xe0004011  Message from the composite driver indicating that it has finished re-configuring the device after a reset
+#define kIOUSBMessageHubSetPortRecoveryTime             iokit_usb_msg(0x12)     // 0xe0004012  Message sent to a hub to set the # of ms required when resuming a particular port
+#define kIOUSBMessageOvercurrentCondition               iokit_usb_msg(0x13)     // 0xe0004013  Message sent to the clients of the device's hub parent, when a device causes an overcurrent condition.  The message argument contains the locationID of the device
+#define kIOUSBMessageNotEnoughPower                     iokit_usb_msg(0x14)     // 0xe0004014  Message sent to the clients of the device's hub parent, when a device causes an low power notice to be displayed.  The message argument contains the locationID of the device
+#define kIOUSBMessageController                         iokit_usb_msg(0x15)     // 0xe0004015  Generic message sent from controller user client to controllers
+#define kIOUSBMessageRootHubWakeEvent                   iokit_usb_msg(0x16)     // 0xe0004016  Message from the HC Wakeup code indicating that a Root Hub port has a wake event
+#define kIOUSBMessageReleaseExtraCurrent                iokit_usb_msg(0x17)     // 0xe0004017  Message to ask any clients using extra current to release it if possible
+#define kIOUSBMessageReallocateExtraCurrent             iokit_usb_msg(0x18)     // 0xe0004018  Message to ask any clients using extra current to attempt to allocate it some more
+#define kIOUSBMessageEndpointCountExceeded              iokit_usb_msg(0x19)     // 0xe0004019  Message sent to a device when endpoints cannot be created because the USB controller ran out of resources
+#define kIOUSBMessageDeviceCountExceeded                iokit_usb_msg(0x1a)     // 0xe000401a  Message sent by a hub when a device cannot be enumerated because the USB controller ran out of resources
+#define kIOUSBMessageHubPortDeviceDisconnected          iokit_usb_msg(0x1b)     // 0xe000401b  Message sent by a built-in hub when a device was disconnected
+#define kIOUSBMessageUnsupportedConfiguration           iokit_usb_msg(0x1c)     // 0xe000401c  Message sent to the clients of the device when a device is not supported in the current configuration.  The message argument contains the locationID of the device
+#define kIOUSBMessageHubCountExceeded                   iokit_usb_msg(0x1d)     // 0xe000401d  Message sent when a 6th hub was plugged in and was not enumerated, as the USB spec only support 5 hubs in a chain
+#define kIOUSBMessageTDMLowBattery                      iokit_usb_msg(0x1e)     // 0xe000401e  Message sent when when an attached TDM system battery is running low.
+#define kIOUSBMessageLegacySuspendDevice                iokit_usb_msg(0x1f)     // 0xe000401f  Message sent to legacy interfaces when SuspedDevice() is called .
+#define kIOUSBMessageLegacyResetDevice                  iokit_usb_msg(0x20)     // 0xe0004020  Message sent to legacy interfaces when ResetDevice() is called .
+#define kIOUSBMessageLegacyReEnumerateDevice            iokit_usb_msg(0x21)     // 0xe0004021  Message sent to legacy interfaces when ReEnumerateDevice() is called .
 
-    
+#define kIOUSBMessageRenegotiateCurrent                 kUSBHostMessageRenegotiateCurrent
+
+#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#define kIOUSBMessageConfigurationSet               kUSBHostMessageConfigurationSet
+#else
+#define kIOUSBMessageConfigurationSet               iokit_usb_msg(0x22)     // 0xe0004022  Message sent upon a SetConfiguration call
+#endif
 
 // Obsolete
 //
-struct IOUSBMouseData {
-    UInt16 				buttons;
-    SInt16 				XDelta;
-    SInt16 				YDelta;
+struct IOUSBMouseData
+{
+    UInt16 buttons;
+    SInt16 XDelta;
+    SInt16 YDelta;
 };
-typedef struct IOUSBMouseData		IOUSBMouseData;
-typedef IOUSBMouseData *		IOUSBMouseDataPtr;
+
+typedef struct IOUSBMouseData IOUSBMouseData;
+typedef IOUSBMouseData*       IOUSBMouseDataPtr;
 
 // Obsolete
 //
-struct IOUSBKeyboardData {
-    UInt16 				keycount;
-    UInt16 				usbkeycode[32];
+struct IOUSBKeyboardData
+{
+    UInt16 keycount;
+    UInt16 usbkeycode[32];
 };
-typedef struct IOUSBKeyboardData	IOUSBKeyboardData;
-typedef IOUSBKeyboardData *		IOUSBKeyboardDataPtr;
+
+typedef struct IOUSBKeyboardData IOUSBKeyboardData;
+typedef IOUSBKeyboardData*       IOUSBKeyboardDataPtr;
 
 // Obsolete
 //
-union IOUSBHIDData {
-    IOUSBKeyboardData 			kbd;
-    IOUSBMouseData 			mouse;
-};
-typedef union IOUSBHIDData		IOUSBHIDData;
-typedef IOUSBHIDData *			IOUSBHIDDataPtr;
-
-/*!
-    @typedef IOUSBDeviceDescriptor
-    @discussion Descriptor for a USB Device.  See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
-*/
-struct IOUSBDeviceDescriptor {
-	UInt8 			bLength;
-	UInt8 			bDescriptorType;
-	UInt16 			bcdUSB;
-	UInt8 			bDeviceClass;
-	UInt8 			bDeviceSubClass;
-	UInt8 			bDeviceProtocol;
-	UInt8 			bMaxPacketSize0;
-	UInt16 			idVendor;
-	UInt16 			idProduct;
-	UInt16 			bcdDevice;
-	UInt8 			iManufacturer;
-	UInt8 			iProduct;
-	UInt8 			iSerialNumber;
-	UInt8 			bNumConfigurations;
-};
-typedef struct IOUSBDeviceDescriptor		IOUSBDeviceDescriptor;
-typedef IOUSBDeviceDescriptor *			IOUSBDeviceDescriptorPtr;
-
-/*!
-    @typedef IOUSBDescriptorHeader
-    @discussion Standard header used for all USB descriptors.  Used to read the length of a descriptor so that we can allocate storage for the whole descriptor later on.
-*/
-struct IOUSBDescriptorHeader {
-	UInt8 			bLength;
-	UInt8 			bDescriptorType;
-};
-typedef struct IOUSBDescriptorHeader		IOUSBDescriptorHeader;
-typedef IOUSBDescriptorHeader *			IOUSBDescriptorHeaderPtr;
-
-#pragma pack(1)
-	/*!
-	 @typedef IOUSBBOSDescriptor
-	 @discussion BOS Descriptor for a USB Device.  .
-	 */
-	struct IOUSBBOSDescriptor {
-		UInt8 			bLength;
-		UInt8 			bDescriptorType;
-		UInt16 			wTotalLength;
-		UInt8 			bNumDeviceCaps;
-	};
-	typedef struct IOUSBBOSDescriptor		IOUSBBOSDescriptor;
-	typedef IOUSBBOSDescriptor *			IOUSBBOSDescriptorPtr;
-	
-	
-	/*!
-	 @typedef IOUSBDeviceCapabilityDescriptorHeader
-	 @discussion Header for a Device Capability Descriptor for a USB Device.  .
-	 */
-	struct IOUSBDeviceCapabilityDescriptorHeader {
-		UInt8 			bLength;
-		UInt8 			bDescriptorType;
-		UInt8 			bDevCapabilityType;
-		UInt8 			bNumDeviceCaps;
-	};
-	typedef struct IOUSBDeviceCapabilityDescriptorHeader		IOUSBDeviceCapabilityDescriptorHeader;
-	typedef IOUSBDeviceCapabilityDescriptorHeader *				IOUSBDeviceCapabilityDescriptorHeaderPtr;
-	
-	
-	/*!
-	 @typedef IOUSBDeviceCapabilityUSB2Extension
-	 @discussion Device Capability USB 2.0 Extension
-	 */
-	struct IOUSBDeviceCapabilityUSB2Extension {
-		UInt8 			bLength;
-		UInt8 			bDescriptorType;
-		UInt8 			bDevCapabilityType;
-		UInt32 			bmAttributes;
-	};
-	typedef struct IOUSBDeviceCapabilityUSB2Extension		IOUSBDeviceCapabilityUSB2Extension;
-	typedef IOUSBDeviceCapabilityUSB2Extension *			IOUSBDeviceCapabilityUSB2ExtensionPtr;
-	
-
-	/*!
-	 @typedef IOUSBDeviceCapabilitySuperSpeedUSB
-	 @discussion Device Capability SuperSpeed USB
-	 */
-	struct IOUSBDeviceCapabilitySuperSpeedUSB {
-		UInt8 			bLength;
-		UInt8 			bDescriptorType;
-		UInt8 			bDevCapabilityType;
-		UInt8 			bmAttributes;
-		UInt16			wSpeedsSupported;
-		UInt8			bFunctionalitySupport;
-		UInt8			bU1DevExitLat;
-		UInt16			wU2DevExitLat;
-	};
-	typedef struct IOUSBDeviceCapabilitySuperSpeedUSB		IOUSBDeviceCapabilitySuperSpeedUSB;
-	typedef IOUSBDeviceCapabilitySuperSpeedUSB *			IOUSBDeviceCapabilitySuperSpeedUSBPtr;
-	
-	
-	/*!
-	 @typedef IOUSBDeviceCapabilityContainerID
-	 @discussion Device Capability Container ID
-	 */
-	struct IOUSBDeviceCapabilityContainerID {
-		UInt8 			bLength;
-		UInt8 			bDescriptorType;
-		UInt8 			bDevCapabilityType;
-		UInt8			bReservedID;
-		UInt8			containerID[16];
-
-	};
-	typedef struct IOUSBDeviceCapabilityContainerID		IOUSBDeviceCapabilityContainerID;
-	typedef IOUSBDeviceCapabilityContainerID *			IOUSBDeviceCapabilityContainerIDPtr;
-
-    /*!
-     @typedef IOUSBDeviceCapabilityBillboardAltConfig
-     @discussion Device Capability Billboard Alternate Setting Info
-     */
-    struct IOUSBDeviceCapabilityBillboardAltConfig {
-        UInt16          wSVID;
-        UInt8           bAltenateMode;
-        UInt8           iAlternateModeString;
-    };
-
-    typedef struct IOUSBDeviceCapabilityBillboardAltConfig		IOUSBDeviceCapabilityBillboardAltConfig;
-    typedef IOUSBDeviceCapabilityBillboardAltConfig *			IOUSBDeviceCapabilityBillboardAltConfigPtr;
-
-    /*!
-     @typedef IOUSBDeviceCapabilityBillboard
-     @discussion Device Capability Billboard
-     */
-    struct IOUSBDeviceCapabilityBillboard {
-        UInt8                                           bLength;
-        UInt8                                           bDescriptorType;
-        UInt8                                           bDevCapabilityType;
-        UInt8                                           iAdditionalInfoURL;
-        UInt8                                           bNumberOfAlternateModes;
-        UInt8                                           bPreferredAlternateMode;
-        UInt16                                          vCONNPower;
-        UInt8                                           bmConfigured[32];
-        UInt16                                          bcdVersion;
-        UInt8                                           bAdditionalFailureInfo;
-        UInt8                                           bReserved;
-        IOUSBDeviceCapabilityBillboardAltConfig         pAltConfigurations[];
-    };
-
-    typedef struct IOUSBDeviceCapabilityBillboard		IOUSBDeviceCapabilityBillboard;
-    typedef IOUSBDeviceCapabilityBillboard *			IOUSBDeviceCapabilityBillboardPtr;
-
-    /*!
-     @typedef IOUSBDeviceCapabilityBillboardAltMode
-     @discussion Device Capability Billboard Alternate mode
-     */
-    struct IOUSBDeviceCapabilityBillboardAltMode
-    {
-        uint8_t   bLength;
-        uint8_t   bDescriptorType;
-        uint8_t   bDevCapabilityType;
-        uint8_t   bIndex;
-        uint16_t  dwAlternateModeVdo;
-    };
-
-    typedef struct IOUSBDeviceCapabilityBillboardAltMode IOUSBDeviceCapabilityBillboardAltMode;
-    typedef IOUSBDeviceCapabilityBillboardAltMode *      IOUSBDeviceCapabilityBillboardAltModePtr;
-
-
-#pragma options align=reset
-	
-/*!
-    @typedef IOUSBConfigurationDescriptor
-    @discussion Standard USB Configuration Descriptor.  It is variable length, so this only specifies the known fields.  We use the wTotalLength field to read the whole descriptor.
-    See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
-*/
-struct IOUSBConfigurationDescriptor {
-	UInt8 			bLength;
-	UInt8 			bDescriptorType;
-	UInt16 			wTotalLength;
-	UInt8 			bNumInterfaces;
-	UInt8 			bConfigurationValue;
-	UInt8 			iConfiguration;
-	UInt8 			bmAttributes;
-	UInt8 			MaxPower;
-};
-typedef struct IOUSBConfigurationDescriptor 	IOUSBConfigurationDescriptor;
-typedef IOUSBConfigurationDescriptor *		IOUSBConfigurationDescriptorPtr;
-
-/*!
-    @typedef IOUSBConfigurationDescHeader
-    @discussion Header of a IOUSBConfigurationDescriptor.  Used to get the total length of the descriptor.
-*/
-struct IOUSBConfigurationDescHeader {
-	UInt8 			bLength;
-	UInt8 			bDescriptorType;
-	UInt16 			wTotalLength;
-};
-typedef struct IOUSBConfigurationDescHeader 	IOUSBConfigurationDescHeader;
-typedef IOUSBConfigurationDescHeader *		IOUSBConfigurationDescHeaderPtr;
-
-/*!
-    @typedef IOUSBInterfaceDescriptor
-    @discussion Descriptor for a USB Interface.  See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
-*/
-struct IOUSBInterfaceDescriptor {
-	UInt8 			bLength;
-	UInt8 			bDescriptorType;
-	UInt8 			bInterfaceNumber;
-	UInt8 			bAlternateSetting;
-	UInt8 			bNumEndpoints;
-	UInt8 			bInterfaceClass;
-	UInt8 			bInterfaceSubClass;
-	UInt8 			bInterfaceProtocol;
-	UInt8 			iInterface;
-};
-typedef struct IOUSBInterfaceDescriptor	IOUSBInterfaceDescriptor;
-typedef IOUSBInterfaceDescriptor *	IOUSBInterfaceDescriptorPtr;
-
-/*!
-    @typedef IOUSBEndpointDescriptor
-    @discussion Descriptor for a USB Endpoint.  See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
-*/
-struct IOUSBEndpointDescriptor {
-	UInt8 			bLength;
-	UInt8 			bDescriptorType;
-	UInt8 			bEndpointAddress;
-	UInt8 			bmAttributes;
-	UInt16 			wMaxPacketSize;	
-	UInt8 			bInterval;
-};
-typedef struct IOUSBEndpointDescriptor	IOUSBEndpointDescriptor;
-typedef IOUSBEndpointDescriptor *	IOUSBEndpointDescriptorPtr;
-    
-enum {
-    kUSB_EPDesc_bmAttributes_TranType_Mask      = USBBitRange(0,1),
-    kUSB_EPDesc_bmAttributes_TranType_Shift     = USBBitRangePhase(0,1),
-    kUSB_EPDesc_bmAttributes_SyncType_Mask      = USBBitRange(2, 3),
-    kUSB_EPDesc_bmAttributes_SyncType_Shift     = USBBitRangePhase(2, 3),
-    kUSB_EPDesc_bmAttributes_UsageType_Mask     = USBBitRange(4, 5),
-    kUSB_EPDesc_bmAttributes_UsageType_Shift    = USBBitRangePhase(4, 5),
-    
-    kUSB_EPDesc_wMaxPacketSize_MPS_Mask			= USBBitRange(0, 10),
-    kUSB_EPDesc_wMaxPacketSize_MPS_Shift		= USBBitRangePhase(0, 10),
-    kUSB_EPDesc_MaxMPS                          = 1024,                                    // this is the maximum no matter what
-	
-    kUSB_HSFSEPDesc_wMaxPacketSize_Mult_Mask    = USBBitRange(11, 12),
-    kUSB_HSFSEPDesc_wMaxPacketSize_Mult_Shift   = USBBitRangePhase(11, 12)
-};
-
-#pragma pack(1)
-/*!
- @typedef IOUSBSuperSpeedEndpointCompanionDescriptor
- @discussion Descriptor for a SuperSpeed USB Endpoint Companion.  See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
- */
-struct IOUSBSuperSpeedEndpointCompanionDescriptor {
-    UInt8 			bLength;
-    UInt8 			bDescriptorType;
-    UInt8 			bMaxBurst;
-    UInt8 			bmAttributes;
-    UInt16 			wBytesPerInterval;	
-};
-typedef struct IOUSBSuperSpeedEndpointCompanionDescriptor	IOUSBSuperSpeedEndpointCompanionDescriptor;
-typedef IOUSBSuperSpeedEndpointCompanionDescriptor *	IOUSBSuperSpeedEndpointCompanionDescriptorPtr;
-enum {
-    kUSB_SSCompDesc_Bulk_MaxStreams_Mask	= USBBitRange(0, 4),
-    kUSB_SSCompDesc_Bulk_MaxStreams_Shift	= USBBitRangePhase(0, 4),
-    kUSB_SSCompDesc_Isoc_Mult_Mask			= USBBitRange(0, 1),
-    kUSB_SSCompDesc_Isoc_Mult_Shift			= USBBitRangePhase(0, 1)
+union IOUSBHIDData
+{
+    IOUSBKeyboardData kbd;
+    IOUSBMouseData    mouse;
+};
+
+typedef union IOUSBHIDData IOUSBHIDData;
+typedef IOUSBHIDData*      IOUSBHIDDataPtr;
+
+
+typedef IOUSBDeviceDescriptor*                                     IOUSBDeviceDescriptorPtr;
+typedef IOUSBDescriptorHeader*                                     IOUSBDescriptorHeaderPtr;
+typedef IOUSBBOSDescriptor*                                        IOUSBBOSDescriptorPtr;
+typedef IOUSBDeviceCapabilityDescriptorHeader*                     IOUSBDeviceCapabilityDescriptorHeaderPtr;
+typedef IOUSBDeviceCapabilityUSB2Extension*                        IOUSBDeviceCapabilityUSB2ExtensionPtr;
+typedef IOUSBDeviceCapabilitySuperSpeedUSB*                        IOUSBDeviceCapabilitySuperSpeedUSBPtr;
+typedef IOUSBDeviceCapabilitySuperSpeedPlusUSB*                    IOUSBDeviceCapabilitySuperSpeedPlusUSBPtr;
+typedef IOUSBDeviceCapabilityContainerID*                          IOUSBDeviceCapabilityContainerIDPtr;
+typedef IOUSBPlatformCapabilityDescriptor*                         IOUSBPlatformCapabilityDescriptorPtr;
+typedef IOUSBDeviceCapabilityBillboardAltConfig*                   IOUSBDeviceCapabilityBillboardAltConfigPtr;
+typedef IOUSBDeviceCapabilityBillboard*                            IOUSBDeviceCapabilityBillboardPtr;
+typedef IOUSBDeviceCapabilityBillboardAltMode*                     IOUSBDeviceCapabilityBillboardAltModePtr;
+typedef IOUSBConfigurationDescriptor*                              IOUSBConfigurationDescriptorPtr;
+typedef IOUSBConfigurationDescHeader*                              IOUSBConfigurationDescHeaderPtr;
+typedef IOUSBInterfaceDescriptor*                                  IOUSBInterfaceDescriptorPtr;
+typedef IOUSBEndpointDescriptor*                                   IOUSBEndpointDescriptorPtr;
+typedef IOUSBStringDescriptor*                                     IOUSBStringDescriptorPtr;
+typedef IOUSBSuperSpeedEndpointCompanionDescriptor*                IOUSBSuperSpeedEndpointCompanionDescriptorPtr;
+typedef IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor* IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptorPtr;
+typedef UASPipeDescriptor*                                         UASPipeDescriptorPtr;
+typedef IOUSBHIDDescriptor*                                        IOUSBHIDDescriptorPtr;
+typedef IOUSBHIDReportDesc*                                        IOUSBHIDReportDescPtr;
+typedef IOUSBDeviceQualifierDescriptor*                            IOUSBDeviceQualifierDescriptorPtr;
+typedef IOUSBDFUDescriptor*                                        IOUSBDFUDescriptorPtr;
+typedef IOUSBInterfaceAssociationDescriptor*                       IOUSBInterfaceAssociationDescriptorPtr;
+
+enum
+{
+    kIOUSBDeviceCapabilityDescriptorType      = 16,
+    kIOUSBDeviceCapabilityDescriptorLengthMin = 3,
 };
-    
 
 
 
+enum
+{
+    kUSB_EPDesc_bmAttributes_TranType_Mask   = USBBitRange(0, 1),
+    kUSB_EPDesc_bmAttributes_TranType_Shift  = USBBitRangePhase(0, 1),
+    kUSB_EPDesc_bmAttributes_SyncType_Mask   = USBBitRange(2, 3),
+    kUSB_EPDesc_bmAttributes_SyncType_Shift  = USBBitRangePhase(2, 3),
+    kUSB_EPDesc_bmAttributes_UsageType_Mask  = USBBitRange(4, 5),
+    kUSB_EPDesc_bmAttributes_UsageType_Shift = USBBitRangePhase(4, 5),
+
+    kUSB_EPDesc_wMaxPacketSize_MPS_Mask  = USBBitRange(0, 10),
+    kUSB_EPDesc_wMaxPacketSize_MPS_Shift = USBBitRangePhase(0, 10),
+    kUSB_EPDesc_MaxMPS                   = 1024,                                           // this is the maximum no matter what
+
+    kUSB_HSFSEPDesc_wMaxPacketSize_Mult_Mask  = USBBitRange(11, 12),
+    kUSB_HSFSEPDesc_wMaxPacketSize_Mult_Shift = USBBitRangePhase(11, 12)
+};
+
+enum
+{
+    kUSB_SSCompDesc_Bulk_MaxStreams_Mask  = USBBitRange(0, 4),
+    kUSB_SSCompDesc_Bulk_MaxStreams_Shift = USBBitRangePhase(0, 4),
+    kUSB_SSCompDesc_Isoc_Mult_Mask        = USBBitRange(0, 1),
+    kUSB_SSCompDesc_Isoc_Mult_Shift       = USBBitRangePhase(0, 1)
+};
+
+
 #ifndef __OPEN_SOURCE__
 // Leave this here because it has existed for many years, but it never really belonged here in the first place
 #endif
 
-// these following 2 lines are deprecated and should not be used. 
-enum{addPacketShift = 11};  // Bits for additional packets in maxPacketField. (Table 9-13)
-#define mungeMaxPacketSize(w) ((w>1024)?(((w>>(addPacketShift))+1)*(w&((1<<addPacketShift)-1))):w)
+// these following 2 lines are deprecated and should not be used.
+enum {addPacketShift = 11};  // Bits for additional packets in maxPacketField. (Table 9-13)
+
+#define mungeMaxPacketSize(w) ((w > 1024) ? (((w >> (addPacketShift)) + 1) * (w & ((1 << addPacketShift) - 1))) : w)
 
 /*!
     @typedef IOUSBEndpointProperties
@@ -793,163 +608,63 @@
     @field bMult  For SuperSpeed isoc endpoints, this is the mult value from the SuperSpeed Endpoint Companion Descriptor. For High Speed isoc and interrupt endpoints, this is bits 11 and 12 of the Standard Endpoint Descriptor, which represents a similar value.
     @field wBytesPerInterval  For SuperSpeed interrupt and isoc endpoints, this is the wBytesPerInterval from the SuperSpeed Endpoint Companion Descriptor. For High Speed High Bandwidth isoc endpoints, this will be equal to wMaxPacketSize * (bMult+1).
  */
-struct IOUSBEndpointProperties {
-    UInt8 			bVersion;
-    UInt8			bAlternateSetting;
-    UInt8			bDirection;
-    UInt8			bEndpointNumber;
-    UInt8			bTransferType;
-    UInt8			bUsageType;
-    UInt8			bSyncType;
-    UInt8			bInterval;
-    UInt16			wMaxPacketSize;
-    UInt8			bMaxBurst;
-    UInt8			bMaxStreams;
-    UInt8			bMult;
-    UInt16			wBytesPerInterval;
-};
-typedef struct IOUSBEndpointProperties	IOUSBEndpointProperties;
-typedef IOUSBEndpointProperties *	IOUSBEndpointPropertiesPtr;
+struct IOUSBEndpointProperties
+{
+    UInt8  bVersion;
+    UInt8  bAlternateSetting;
+    UInt8  bDirection;
+    UInt8  bEndpointNumber;
+    UInt8  bTransferType;
+    UInt8  bUsageType;
+    UInt8  bSyncType;
+    UInt8  bInterval;
+    UInt16 wMaxPacketSize;
+    UInt8  bMaxBurst;
+    UInt8  bMaxStreams;
+    UInt8  bMult;
+    UInt16 wBytesPerInterval;
+} __attribute__((packed));
+
+typedef struct IOUSBEndpointProperties IOUSBEndpointProperties;
+typedef IOUSBEndpointProperties*       IOUSBEndpointPropertiesPtr;
 
 /*!
     @enum USBGetEndpointVersion
-    @discussion 	Version of the IOUSBEndpointProperties structure.
+    @discussion         Version of the IOUSBEndpointProperties structure.
     @constant	kUSBEndpointPropertiesVersion3			Version that has support for USB3 SuperSpeed Endpoint Companion fields.
-*/
-enum {
-    kUSBEndpointPropertiesVersion3	= 0x03
-};
-
-/*!
-    @typedef UASPipeDescriptor
-    @discussion  Structure used to specify the Mass Storage Specific UAS pipe usage descriptor
-*/
-struct UASPipeDescriptor {
-    UInt8	bLength;
-    UInt8	bDescriptorType;
-    UInt8	bPipeID;
-    UInt8   bReserved;
-};
-typedef struct 	UASPipeDescriptor	UASPipeDescriptor;
-typedef 		UASPipeDescriptor * UASPipeDescriptorPtr;
-
-#pragma options align=reset
-
-/*!
-    @typedef IOUSBHIDDescriptor
-    @discussion USB HID Descriptor.  See the USB HID Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.  (This structure
-    should have used the #pragma pack(1) compiler directive to get byte alignment.
-*/
-struct IOUSBHIDDescriptor {
-	UInt8 			descLen;
-	UInt8 			descType;
-	UInt16 			descVersNum;
-	UInt8 			hidCountryCode;
-	UInt8 			hidNumDescriptors;
-	UInt8 			hidDescriptorType;
-	UInt8 			hidDescriptorLengthLo;
-	UInt8 			hidDescriptorLengthHi;
-};
-typedef struct IOUSBHIDDescriptor	IOUSBHIDDescriptor;
-typedef IOUSBHIDDescriptor *IOUSBHIDDescriptorPtr;
-
-/*!
-    @typedef IOUSBHIDReportDesc
-    @discussion USB HID Report Descriptor header.  See the USB HID Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.  (This structure
-    should have used the #pragma pack(1) compiler directive to get byte alignment.
-*/
-struct IOUSBHIDReportDesc {
-	UInt8 			hidDescriptorType;
-	UInt8 			hidDescriptorLengthLo;	
-	UInt8 			hidDescriptorLengthHi;
-};
-typedef struct IOUSBHIDReportDesc	IOUSBHIDReportDesc;
-typedef IOUSBHIDReportDesc *		IOUSBHIDReportDescPtr;
-
-/*!
-    @typedef IOUSBDeviceQualifierDescriptor
-    @discussion USB Device Qualifier Descriptor.  See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
-*/
-#pragma pack(1)
-struct IOUSBDeviceQualifierDescriptor
-{
-	UInt8 			bLength;
-	UInt8 			bDescriptorType;
-	UInt16 			bcdUSB;
-	UInt8 			bDeviceClass;
-	UInt8 			bDeviceSubClass;
-	UInt8 			bDeviceProtocol;
-	UInt8 			bMaxPacketSize0;
-	UInt8 			bNumConfigurations;
-	UInt8 			bReserved;
-};
-typedef struct IOUSBDeviceQualifierDescriptor	IOUSBDeviceQualifierDescriptor;
-typedef IOUSBDeviceQualifierDescriptor *	IOUSBDeviceQualifierDescriptorPtr;
-#pragma options align=reset
-
-/*!
-    @typedef IOUSBDFUDescriptor
-    @discussion USB Device Firmware Update Descriptor.  See the USB Device Firmware Update Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
-*/
-#pragma pack(1)
-struct IOUSBDFUDescriptor 
-{
-        UInt8 			bLength;
-        UInt8 			bDescriptorType;
-        UInt8 			bmAttributes;
-        UInt16 			wDetachTimeout;
-        UInt16 			wTransferSize;
-};
-typedef struct 	IOUSBDFUDescriptor 		IOUSBDFUDescriptor;
-typedef 		IOUSBDFUDescriptor *	IOUSBDFUDescriptorPtr;
-
-#pragma options align=reset
-
-/*!
-@typedef IOUSBInterfaceAssociationDescriptor
- @discussion USB Inerface Association Descriptor.  ECN to the USB 2.0 Spec.  See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
- */
-#pragma pack(1)
-struct IOUSBInterfaceAssociationDescriptor
-{
-    UInt8 			bLength;
-    UInt8 			bDescriptorType;
-    UInt8 			bFirstInterface;
-    UInt8 			bInterfaceCount;
-    UInt8 			bFunctionClass;
-    UInt8 			bFunctionSubClass;
-    UInt8 			bFunctionProtocol;
-    UInt8			iFunction;
-};
-typedef struct IOUSBInterfaceAssociationDescriptor	IOUSBInterfaceAssociationDescriptor;
-typedef IOUSBInterfaceAssociationDescriptor *	IOUSBInterfaceAssociationDescriptorPtr;
-#pragma options align=reset
+ */
+enum
+{
+    kUSBEndpointPropertiesVersion3 = 0x03
+};
 
 /*!
     @typedef USBStatus
     @discussion Type used to get a DeviceStatus as a single quantity.
-*/
-typedef UInt16				USBStatus;
-typedef USBStatus *			USBStatusPtr;
+ */
+typedef UInt16 USBStatus;
+typedef USBStatus* USBStatusPtr;
 
 // These constants are obsolete
 //
-enum {
-    kIOUSBAnyClass	= 0xFFFF,
-    kIOUSBAnySubClass	= 0xFFFF,
-    kIOUSBAnyProtocol	= 0xFFFF,
-    kIOUSBAnyVendor	= 0xFFFF,
-    kIOUSBAnyProduct	= 0xFFFF
+enum
+{
+    kIOUSBAnyClass    = 0xFFFF,
+    kIOUSBAnySubClass = 0xFFFF,
+    kIOUSBAnyProtocol = 0xFFFF,
+    kIOUSBAnyVendor   = 0xFFFF,
+    kIOUSBAnyProduct  = 0xFFFF
 };
 
 // This structure are obsolete
 //
-typedef struct IOUSBMatch {
-    UInt16	usbClass;
-    UInt16	usbSubClass;
-    UInt16	usbProtocol;
-    UInt16	usbVendor;
-    UInt16	usbProduct;
+typedef struct IOUSBMatch
+{
+    UInt16 usbClass;
+    UInt16 usbSubClass;
+    UInt16 usbProtocol;
+    UInt16 usbVendor;
+    UInt16 usbProduct;
 } IOUSBMatch;
 
 /*!
@@ -962,12 +677,13 @@
     @field direction Direction of endpoint: kUSBOut, kUSBIn, kUSBAnyDirn.   If kUSBAnyDirn is specified, this field is treated as a don't care.
     @field maxPacketSize maximum packet size of endpoint.
     @field interval Polling interval in mSec for endpoint.
-*/
-typedef struct {
-	UInt8 type;	
-	UInt8 direction;
+ */
+typedef struct
+{
+    UInt8  type;
+    UInt8  direction;
     UInt16 maxPacketSize;
-    UInt8 interval;
+    UInt8  interval;
 } IOUSBFindEndpointRequest;
 
 /*!
@@ -981,18 +697,19 @@
     @field wLength Length of data part of request, 16 bits, host endianess
     @field pData Pointer to data for request - data returned in bus endianess
     @field wLenDone Set by standard completion routine to number of data bytes
-	actually transferred
-*/
-typedef struct {
-    UInt8       bmRequestType;
-    UInt8       bRequest;
-    UInt16      wValue;
-    UInt16      wIndex;
-    UInt16      wLength;
-    void *      pData;
-    UInt32      wLenDone;
+        actually transferred
+ */
+typedef struct
+{
+    UInt8  bmRequestType;
+    UInt8  bRequest;
+    UInt16 wValue;
+    UInt16 wIndex;
+    UInt16 wLength;
+    void*  pData;
+    UInt32 wLenDone;
 } IOUSBDevRequest;
-typedef IOUSBDevRequest * IOUSBDeviceRequestPtr;
+typedef IOUSBDevRequest* IOUSBDeviceRequestPtr;
 
 /*!
     @struct IOUSBDevRequestTO
@@ -1005,29 +722,30 @@
     @field wLength Length of data part of request, 16 bits, host endianess
     @field pData Pointer to data for request - data returned in bus endianess
     @field wLenDone Set by standard completion routine to number of data bytes
-	actually transferred
+        actually transferred
     @field noDataTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if no data is transferred in this amount of time, the request will be aborted and returned.
-    @field completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if the entire request is not completed in this amount of time, the request will be aborted and returned 
-*/
-typedef struct {
-    UInt8       bmRequestType;
-    UInt8       bRequest;
-    UInt16      wValue;
-    UInt16      wIndex;
-    UInt16      wLength;
-    void *      pData;
-    UInt32      wLenDone;
-    UInt32      noDataTimeout;
-    UInt32      completionTimeout;
+    @field completionTimeout Specifies a time value in milliseconds. Once the request is queued on the bus, if the entire request is not completed in this amount of time, the request will be aborted and returned
+ */
+typedef struct
+{
+    UInt8  bmRequestType;
+    UInt8  bRequest;
+    UInt16 wValue;
+    UInt16 wIndex;
+    UInt16 wLength;
+    void*  pData;
+    UInt32 wLenDone;
+    UInt32 noDataTimeout;
+    UInt32 completionTimeout;
 } IOUSBDevRequestTO;
 
 /*!
     @enum Default timeout values
     @discussion default values used for data and completion timeouts.
-*/
+ */
 enum
 {
-    kUSBDefaultControlNoDataTimeoutMS = 5000,
+    kUSBDefaultControlNoDataTimeoutMS     = 5000,
     kUSBDefaultControlCompletionTimeoutMS = 0
 };
 
@@ -1035,14 +753,13 @@
 //
 typedef struct
 {
-    UInt32      pipeRef;
-    void *      buf;
-    UInt32      size;
-    UInt32      noDataTimeout;
-    UInt32      completionTimeout;
+    UInt32 pipeRef;
+    void*  buf;
+    UInt32 size;
+    UInt32 noDataTimeout;
+    UInt32 completionTimeout;
 } IOUSBBulkPipeReq;
 
-
 #if KERNEL
 /*!
     @struct IOUSBDevRequestDesc
@@ -1056,90 +773,97 @@
     @field pData Pointer to memory descriptor for data for request - data returned in bus endianess
     @field wLenDone Set by standard completion routine to number of data bytes
      actually transferred
-*/
-typedef struct {
-    UInt8                   bmRequestType;
-    UInt8                   bRequest;
-    UInt16                  wValue;
-    UInt16                  wIndex;
-    UInt16                  wLength;
-    IOMemoryDescriptor *    pData;
-    UInt32                  wLenDone;
+ */
+typedef struct
+{
+    UInt8               bmRequestType;
+    UInt8               bRequest;
+    UInt16              wValue;
+    UInt16              wIndex;
+    UInt16              wLength;
+    IOMemoryDescriptor* pData;
+    UInt32              wLenDone;
 } IOUSBDevRequestDesc;
-
+// TODO: move IOUSBDevRequestDesc to be shared between kernel and user.
 
 /*!
-	@enum IOUSBFamilyIOOptionBit
-	@discussion Options used exclusively by the USB Family when calling calling IOService APIs, such as open() and close(). 
+        @enum IOUSBFamilyIOOptionBit
+        @discussion Options used exclusively by the USB Family when calling calling IOService APIs, such as open() and close().
     @constant kIOUSBInterfaceOpenAlt Open the alternate interface specified when creating the interface.
- @constant	kUSBOptionBitOpenExclusivelyBit	Used in open()'ing the IOUSBDevice or IOUSBInterface by the corresponding user client.  Only 1 user client can have exclusive access to those objects
-*/
-enum {
-    kIOUSBInterfaceOpenAlt	= 0x00010000,
-    kIOUSBInterfaceOpenAlternateInterfaceBit	= 16,
-	kUSBOptionBitOpenExclusivelyBit				= 17,
-	kIOUSBInterfaceOpenAlternateInterfaceMask	= ( 1 << kIOUSBInterfaceOpenAlternateInterfaceBit),
-	kUSBOptionBitOpenExclusivelyMask			= ( 1 << kUSBOptionBitOpenExclusivelyBit)
+    @constant	kUSBOptionBitOpenExclusivelyBit	Used in open()'ing the IOUSBDevice or IOUSBInterface by the corresponding user client.  Only 1 user client can have exclusive access to those objects
+ */
+enum
+{
+    kIOUSBInterfaceOpenAlt                    = 0x00010000,
+    kIOUSBInterfaceOpenAlternateInterfaceBit  = 16,
+    kUSBOptionBitOpenExclusivelyBit           = 17,
+    kIOUSBInterfaceOpenAlternateInterfaceMask = ( 1 << kIOUSBInterfaceOpenAlternateInterfaceBit ),
+    kUSBOptionBitOpenExclusivelyMask          = ( 1 << kUSBOptionBitOpenExclusivelyBit )
 };
+
 #endif
 
 // Internal structure to pass parameters between IOUSBLib and UserClient
 //
 // use a structure because there's a limit of 6 total arguments
 // to a user client method.
-typedef struct {
-    UInt8   	bmRequestType;
-    UInt8 	bRequest;
-    UInt16 	wValue;
-    UInt16 	wIndex;
-    UInt16	wLength;
-    void * 	pData;		// data pointer
-    UInt32	wLenDone;	// # bytes transferred
-    UInt8	pipeRef;
+typedef struct
+{
+    UInt8  bmRequestType;
+    UInt8  bRequest;
+    UInt16 wValue;
+    UInt16 wIndex;
+    UInt16 wLength;
+    void*  pData;               // data pointer
+    UInt32 wLenDone;            // # bytes transferred
+    UInt8  pipeRef;
 } IOUSBDevReqOOL;
 
 // Internal structure to pass parameters between IOUSBLib and UserClient
 //
-typedef struct {
-    UInt8   	bmRequestType;
-    UInt8 	bRequest;
-    UInt16 	wValue;
-    UInt16 	wIndex;
-    UInt16	wLength;
-    void * 	pData;		// data pointer
-    UInt32	wLenDone;	// # bytes transferred
-    UInt8	pipeRef;
-    UInt32	noDataTimeout;
-    UInt32	completionTimeout;
+typedef struct
+{
+    UInt8  bmRequestType;
+    UInt8  bRequest;
+    UInt16 wValue;
+    UInt16 wIndex;
+    UInt16 wLength;
+    void*  pData;               // data pointer
+    UInt32 wLenDone;            // # bytes transferred
+    UInt8  pipeRef;
+    UInt32 noDataTimeout;
+    UInt32 completionTimeout;
 } IOUSBDevReqOOLTO;
 
 // Internal structure to pass parameters between IOUSBLib and UserClient
 //
 // Structure to request isochronous transfer
 //
-typedef struct {
-    UInt32 		fPipe;
-    void 		*fBuffer;
-    UInt32 		fBufSize;
-    UInt64 		fStartFrame;
-    UInt32 		fNumFrames;
-    IOUSBIsocFrame 	*fFrameCounts;
+typedef struct
+{
+    UInt32          fPipe;
+    void*           fBuffer;
+    UInt32          fBufSize;
+    UInt64          fStartFrame;
+    UInt32          fNumFrames;
+    IOUSBIsocFrame* fFrameCounts;
 } IOUSBIsocStruct;
 
 // Internal structure to pass parameters between IOUSBLib and UserClient
 //
 // Structure to request low latency isochronous transfer
 //
-struct IOUSBLowLatencyIsocStruct {
-    UInt32 			fPipe;
-    UInt32 			fBufSize;
-    UInt64 			fStartFrame;
-    UInt32 			fNumFrames;
-    UInt32			fUpdateFrequency;
-    UInt32			fDataBufferCookie;
-    UInt32			fDataBufferOffset;
-    UInt32			fFrameListBufferCookie;
-    UInt32			fFrameListBufferOffset;
+struct IOUSBLowLatencyIsocStruct
+{
+    UInt32 fPipe;
+    UInt32 fBufSize;
+    UInt64 fStartFrame;
+    UInt32 fNumFrames;
+    UInt32 fUpdateFrequency;
+    UInt32 fDataBufferCookie;
+    UInt32 fDataBufferOffset;
+    UInt32 fFrameListBufferCookie;
+    UInt32 fFrameListBufferOffset;
 };
 
 typedef struct IOUSBLowLatencyIsocStruct IOUSBLowLatencyIsocStruct;
@@ -1150,140 +874,150 @@
     @discussion Structure used from user space to return the frame number and a timestamp on when the frame register was read.
     @field frame frame number
     @field timeStamp  AbsoluteTime when the frame was updated
-*/
-typedef struct {
-    UInt64			frame;
-    AbsoluteTime	timeStamp;
+ */
+typedef struct
+{
+    UInt64       frame;
+    AbsoluteTime timeStamp;
 } IOUSBGetFrameStruct;
 
 
 /*!
     @struct IOUSBFindInterfaceRequest
     @discussion Structure used with FindNextInterface.
-*/
-typedef struct {
-    UInt16	bInterfaceClass;		// requested class
-    UInt16 	bInterfaceSubClass;		// requested subclass
-    UInt16 	bInterfaceProtocol;		// requested protocol
-    UInt16	bAlternateSetting;		// requested alt setting
+ */
+typedef struct
+{
+    UInt16 bInterfaceClass;                     // requested class
+    UInt16 bInterfaceSubClass;                  // requested subclass
+    UInt16 bInterfaceProtocol;                  // requested protocol
+    UInt16 bAlternateSetting;                   // requested alt setting
 } IOUSBFindInterfaceRequest;
 
 /*!
     @enum kIOUSBFindInterfaceDontCare
-    @discussion Constant that can be used for the fields of IOUSBFindInterfaceRequest to specify that they should not be matched. 
-*/
-enum {
-        kIOUSBFindInterfaceDontCare		= 0xFFFF
-        };
+    @discussion Constant that can be used for the fields of IOUSBFindInterfaceRequest to specify that they should not be matched.
+ */
+enum
+{
+    kIOUSBFindInterfaceDontCare = 0xFFFF
+};
 
 /*!
     @enum kIOUSBVendorIDApple
-    @discussion USB Vendor ID for Apple, Inc. 
-*/
-    enum {
-        kIOUSBVendorIDAppleComputer		= 0x05AC,
-        kIOUSBVendorIDApple             = 0x05AC
-    };
-
-	/*!
-	 @enum USBDeviceSpeed
-	 @discussion Returns the speed of a particular USB device. 
-	 @constant	kUSBDeviceSpeedLow        The device is a low speed device.
-	 @constant	kUSBDeviceSpeedFull       The device is a full speed device.
-	 @constant	kUSBDeviceSpeedHigh       The device is a high speed device.
-	 @constant	kUSBDeviceSpeedSuper      The device is a SuperSpeed (Gen 1) 5Gbps device
+    @discussion USB Vendor ID for Apple, Inc.
+ */
+enum
+{
+    kIOUSBVendorIDAppleComputer = kIOUSBAppleVendorID,
+    kIOUSBVendorIDApple         = kIOUSBAppleVendorID
+};
+
+/*!
+     @enum USBDeviceSpeed
+     @discussion Returns the speed of a particular USB device.
+     @constant	kUSBDeviceSpeedLow        The device is a low speed device.
+     @constant	kUSBDeviceSpeedFull       The device is a full speed device.
+     @constant	kUSBDeviceSpeedHigh       The device is a high speed device.
+     @constant	kUSBDeviceSpeedSuper      The device is a SuperSpeed (Gen 1) 5Gbps device
      @constant	kUSBDeviceSpeedSuperGen2  The device is a SuperSpeed Plus (Gen 2) 10Gbps device
-	 */
-enum {
-        kUSBDeviceSpeedLow          = 0,
-        kUSBDeviceSpeedFull         = 1,
-		kUSBDeviceSpeedHigh         = 2,
-		kUSBDeviceSpeedSuper        = 3,
-        kUSBDeviceSpeedSuperPlus	= 4
+ */
+enum
+{
+    kUSBDeviceSpeedLow       = 0,
+    kUSBDeviceSpeedFull      = 1,
+    kUSBDeviceSpeedHigh      = 2,
+    kUSBDeviceSpeedSuper     = 3,
+    kUSBDeviceSpeedSuperPlus = 4
 };
 
 /*!
     @enum MicrosecondsInFrame
-    @discussion Returns the number of microseconds in a USB frame. 
+    @discussion Returns the number of microseconds in a USB frame.
     @constant	kUSBFullSpeedMicrosecondsInFrame	The device is attached to a bus running at full speed (1 ms / frame).
     @constant	kUSBHighSpeedMicrosecondsInFrame	The device is attached to a bus running at high speed (125 microseconds / frame).
-*/
-enum {
-    kUSBFullSpeedMicrosecondsInFrame		= 1000,	
-    kUSBHighSpeedMicrosecondsInFrame		= 125
+ */
+enum
+{
+    kUSBFullSpeedMicrosecondsInFrame = 1000,
+    kUSBHighSpeedMicrosecondsInFrame = 125
 };
 
-//  During low latency transfers, the stack will set the frStatus for each frame to this value.  A client can check that to see if the transfer has completed.  We set the frStatus to a 
+//  During low latency transfers, the stack will set the frStatus for each frame to this value.  A client can check that to see if the transfer has completed.  We set the frStatus to a
 //  valid return code when the transfer completes.
 //
-enum {
-        kUSBLowLatencyIsochTransferKey	= 'llit'	// Set frStatus field of first frame in isoch transfer to designate as low latency
-    };
-    
-// This structure is DEPRECATED.  See the LowLatencyUserBufferInfoV2  
+enum
+{
+    kUSBLowLatencyIsochTransferKey = 'llit'             // Set frStatus field of first frame in isoch transfer to designate as low latency
+};
+
+// This structure is DEPRECATED.  See the LowLatencyUserBufferInfoV2
 //
 typedef struct LowLatencyUserBufferInfo LowLatencyUserBufferInfo;
 
-struct LowLatencyUserBufferInfo {
-    UInt32				cookie;
-    void *				bufferAddress;
-    IOByteCount			bufferSize;
-    UInt32				bufferType;
-    Boolean				isPrepared;
-    LowLatencyUserBufferInfo *	nextBuffer;
+struct LowLatencyUserBufferInfo
+{
+    UInt32                    cookie;
+    void*                     bufferAddress;
+    IOByteCount               bufferSize;
+    UInt32                    bufferType;
+    Boolean                   isPrepared;
+    LowLatencyUserBufferInfo* nextBuffer;
 };
 
-// This structure is DEPRECATED.  See the LowLatencyUserBufferInfoV3  
+// This structure is DEPRECATED.  See the LowLatencyUserBufferInfoV3
 
 typedef struct LowLatencyUserBufferInfoV2 LowLatencyUserBufferInfoV2;
 
-struct LowLatencyUserBufferInfoV2 
+struct LowLatencyUserBufferInfoV2
 {
-	UInt32							cookie;
-	void *							bufferAddress;
-	IOByteCount						bufferSize;
-	UInt32							bufferType;
-	Boolean							isPrepared;
-	void *							mappedUHCIAddress;
-	LowLatencyUserBufferInfoV2 *	nextBuffer;
+    UInt32                      cookie;
+    void*                       bufferAddress;
+    IOByteCount                 bufferSize;
+    UInt32                      bufferType;
+    Boolean                     isPrepared;
+    void*                       mappedUHCIAddress;
+    LowLatencyUserBufferInfoV2* nextBuffer;
 };
 
-	
-// This structure is used to pass information for the low latency calls between user space and the kernel.  
+
+// This structure is used to pass information for the low latency calls between user space and the kernel.
 //
 typedef struct LowLatencyUserBufferInfoV3 LowLatencyUserBufferInfoV3;
 
-struct LowLatencyUserBufferInfoV3 
+struct LowLatencyUserBufferInfoV3
+{
+    uint64_t                    cookie;
+    mach_vm_address_t           bufferAddress;
+    mach_vm_size_t              bufferSize;
+    uint64_t                    bufferType;
+    uint64_t                    isPrepared;
+    mach_vm_address_t           mappedUHCIAddress;
+    LowLatencyUserBufferInfoV3* nextBuffer;
+};
+
+
+/*!
+   @enum USBLowLatencyBufferType
+   @discussion Used to specify what kind of buffer to create when calling LowLatencyCreateBuffer().
+   @constant	kUSBLowLatencyWriteBuffer	The buffer will be used to write data out to a device.
+   @constant	kUSBLowLatencyReadBuffer	The buffer will be used to read data from a device.
+   @constant	kUSBLowLatencyFrameListBuffer	The buffer will be used for a low latency isoch frame list.
+ */
+typedef enum
 {
-	uint64_t						cookie;
-	mach_vm_address_t				bufferAddress;
-	mach_vm_size_t					bufferSize;
-	uint64_t						bufferType;
-	uint64_t						isPrepared;
-	mach_vm_address_t				mappedUHCIAddress;
-	LowLatencyUserBufferInfoV3 *	nextBuffer;
-};
-	
-	
-	/*!
-    @enum USBLowLatencyBufferType
-    @discussion Used to specify what kind of buffer to create when calling LowLatencyCreateBuffer(). 
-    @constant	kUSBLowLatencyWriteBuffer	The buffer will be used to write data out to a device.
-    @constant	kUSBLowLatencyReadBuffer	The buffer will be used to read data from a device.
-    @constant	kUSBLowLatencyFrameListBuffer	The buffer will be used for a low latency isoch frame list.
-*/
-typedef enum {
-    kUSBLowLatencyWriteBuffer 		= 0,
-    kUSBLowLatencyReadBuffer		= 1,
-    kUSBLowLatencyFrameListBuffer	= 2
+    kUSBLowLatencyWriteBuffer     = 0,
+    kUSBLowLatencyReadBuffer      = 1,
+    kUSBLowLatencyFrameListBuffer = 2
 } USBLowLatencyBufferType;
 
 // USB User Notification Types
 //
-enum {
+enum
+{
     kUSBNoUserNotificationType                  = 0,
     kUSBNotEnoughPowerNotificationType          = 1,
-    kUSBIndividualOverCurrentNotificationType	= 2,
+    kUSBIndividualOverCurrentNotificationType   = 2,
     kUSBGangOverCurrentNotificationType         = 3,
     kUSBiOSDeviceNotEnoughPowerNotificationType = 4,
     kUSBNotEnoughPowerNoACNotificationType      = 5,
@@ -1299,206 +1033,240 @@
 };
 
 /*!
-    @defineblock Property Definitions
-    @discussion Useful property names in USB land. 
-*/
-#define kUSBDevicePropertySpeed                 "Device Speed"
-#define kUSBDevicePropertyBusPowerAvailable     "Bus Power Available"
-#define kUSBDevicePropertyAddress               "USB Address"
-#define kUSBDevicePropertyLocationID            "locationID"
-#define kUSBProductIDMask						"idProductMask"
-#define kUSBProductIdsArrayName					"idProductArray"
-#define kUSBPreferredConfiguration				"Preferred Configuration"
-#define kUSBPreferredInterface                  "Preferred Interface"
-#define kUSBPreferredInterfacePriority          "priority"
-#define kUSBSuspendPort							"kSuspendPort"
-#define kUSBExpressCardCantWake					"ExpressCardCantWake"
-#define kUSBControllerNeedsContiguousMemoryForIsoch	"Need contiguous memory for isoch"
-#define kUSBHubDontAllowLowPower				"kUSBHubDontAllowLowPower"
-#define kUSBDeviceResumeRecoveryTime			"kUSBDeviceResumeRecoveryTime"
-#define kUSBOutOfSpecMPSOK						"Out of spec MPS OK"
-#define kConfigurationDescriptorOverride		"ConfigurationDescriptorOverride"
-#define kOverrideIfAtLocationID					"OverrideIfAtLocationID"
-#define kOverrideAllowLowPower                  "kOverrideAllowLowPower"
-#define kUSBUserClientEntitlementRequired       "UsbUserClientEntitlementRequired"
-/*! @/defineblock */
+   @defined Property Definitions
+   @discussion Useful property names in USB land.
+ */
+#define kUSBDevicePropertyBusPowerAvailable         "Bus Power Available"
+#define kUSBDevicePropertyLocationID                kUSBHostPropertyLocationID
+#define kUSBProductIDMask                           kUSBHostMatchingPropertyProductIDMask
+#define kUSBProductIdsArrayName                     kUSBHostMatchingPropertyProductIDArray
+#define kUSBSuspendPort                             "kSuspendPort"
+#define kUSBExpressCardCantWake                     "ExpressCardCantWake"
+#define kUSBDeviceResumeRecoveryTime                kUSBHostDevicePropertyResumeRecoveryTime
+#define kUSBOutOfSpecMPSOK                          "Out of spec MPS OK"
+#define kOverrideIfAtLocationID                     "OverrideIfAtLocationID"
+#define kUSBDeviceCurrentConfiguration              kUSBHostDevicePropertyCurrentConfiguration
+#define kUSBDeviceRemoteWakeOverride                kUSBHostDevicePropertyRemoteWakeOverride
+#define kUSBDeviceConfigurationCurrentOverride      kUSBHostDevicePropertyConfigurationCurrentOverride
+#define kUSBDeviceResetDurationOverride             kUSBHostDevicePropertyResetDurationOverride
+#define kUSBDeviceDataToggleResetOverride           kUSBHostPropertyDataToggleResetOverride
+#define kUSBDeviceFailedRequestedPower              kUSBHostDevicePropertyFailedRequestedPower
+#define kUSBPropertyRemovable                       kUSBHostPortPropertyRemovable
+#define kUSBPropertyTestMode                        kUSBHostPortPropertyTestMode
+#define kUSBPropertyDebugLevel                      kUSBHostPropertyDebugOptions
+#define kUSBHubPropertyPowerSupply                  kUSBHostHubPropertyPowerSupply
+#define kUSBControllerSleepSupported                kUSBHostControllerPropertySleepSupported
+#define kUSBPortPropertyBusCurrentAllocation        kUSBHostPortPropertyBusCurrentAllocation
+
+// legacy properties
+#define kUSBPreferredInterface                     "Preferred Interface"
+#define kUSBPreferredInterfacePriority             "priority"
+#define kOverrideAllowLowPower                     "kOverrideAllowLowPower"
+#define kUSBUserClientEntitlementRequired          "UsbUserClientEntitlementRequired"
+#define kUSBDevicePropertySpeed                    "Device Speed"
+
+#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#define kUSBDevicePropertyAddress                   kUSBHostDevicePropertyAddress
+#define kUSBPreferredConfiguration                  kUSBHostDevicePropertyPreferredConfiguration
+#define kUSBControllerNeedsContiguousMemoryForIsoch kUSBHostControllerPropertyIsochronousRequiresContiguous
+#define kUSBHubDontAllowLowPower                    kUSBHostHubPropertyIdlePolicy
+#define kConfigurationDescriptorOverride            kUSBHostDevicePropertyConfigurationDescriptorOverride
+#else
+#if MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14
+#define kUSBDevicePropertyAddress                   "USB Address"
+#define kUSBPreferredConfiguration                  "Preferred Configuration"
+#define kUSBControllerNeedsContiguousMemoryForIsoch "Need contiguous memory for isoch"
+#define kUSBHubDontAllowLowPower                    "kUSBHubDontAllowLowPower"
+#define kConfigurationDescriptorOverride            "ConfigurationDescriptorOverride"
+#else
+#define kUSBDevicePropertyAddress                   kUSBHostDevicePropertyAddress
+#define kUSBPreferredConfiguration                  kUSBHostDevicePropertyPreferredConfiguration
+#define kUSBControllerNeedsContiguousMemoryForIsoch kUSBHostControllerPropertyIsochronousRequiresContiguous
+#define kUSBHubDontAllowLowPower                    kUSBHostHubPropertyIdlePolicy
+#define kConfigurationDescriptorOverride            kUSBHostDevicePropertyConfigurationDescriptorOverride
+#endif /* MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14 */
+#endif
+
 
 /*!
-@enum USBReEnumerateOptions
- @discussion Options used when calling ReEnumerateDevice. 
- @constant	kUSBAddExtraResetTimeBit	Setting this bit will cause the Hub driver to wait 100ms before addressing the device after the reset following the re-enumeration.
- @constant	kUSBReEnumerateCaptureDeviceBit	Setting this bit will terminate any drivers attached to an IOUSBInterface for the device and to the IOUSBDevice itself.  It will not terminate
- any drivers attached to a Mass Storage Class IOUSBInterface.  A client needs to have the appropriate permissions in order to specify this bit.  See IOUSBLib.h
- @constant	kUSBReEnumerateReleaseDeviceBit	Setting this bit will return return any device that was captured back to the OS.  The driver for the IOUSBDevice will be loaded.  A client needs to have the appropriate permissions in order to specify this bit.  See IOUSBLib.h
- */
-typedef enum {
-    kUSBAddExtraResetTimeBit            = 31,
-    kUSBReEnumerateCaptureDeviceBit     = 30,
-    kUSBReEnumerateReleaseDeviceBit     = 29,
-    kUSBAddExtraResetTimeMask           = ( 1 << kUSBAddExtraResetTimeBit),
-    kUSBReEnumerateCaptureDeviceMask    = ( 1 << kUSBReEnumerateCaptureDeviceBit),
-    kUSBReEnumerateReleaseDeviceMask    = ( 1 << kUSBReEnumerateReleaseDeviceBit)
+   @enum USBReEnumerateOptions
+   @discussion Options used when calling ReEnumerateDevice.
+   @constant	kUSBAddExtraResetTimeBit	Setting this bit will cause the Hub driver to wait 100ms before addressing the device after the reset following the re-enumeration.
+   @constant	kUSBReEnumerateCaptureDeviceBit	Setting this bit will terminate any drivers attached to an IOUSBInterface for the device and to the IOUSBDevice itself.  It will not terminate
+   any drivers attached to a Mass Storage Class IOUSBInterface.  A client needs to have the appropriate permissions in order to specify this bit.  See IOUSBLib.h
+   @constant	kUSBReEnumerateReleaseDeviceBit	Setting this bit will return return any device that was captured back to the OS.  The driver for the IOUSBDevice will be loaded.  A client needs to have the appropriate permissions in order to specify this bit.  See IOUSBLib.h
+ */
+typedef enum
+{
+    kUSBAddExtraResetTimeBit         = 31,
+    kUSBReEnumerateCaptureDeviceBit  = 30,
+    kUSBReEnumerateReleaseDeviceBit  = 29,
+    kUSBAddExtraResetTimeMask        = ( 1 << kUSBAddExtraResetTimeBit),
+    kUSBReEnumerateCaptureDeviceMask = ( 1 << kUSBReEnumerateCaptureDeviceBit),
+    kUSBReEnumerateReleaseDeviceMask = ( 1 << kUSBReEnumerateReleaseDeviceBit)
 } USBReEnumerateOptions;
 
 /*!
- @enum USBDeviceInformationBits
- @discussion 	GetUSBDeviceInformation will return a unit32_t value with bits set indicating that a particular state is present in the USB device.  These bits are described here 
- 
- @constant	kUSBInformationDeviceIsCaptiveBit			The USB device is directly attached to its hub and cannot be removed.
- @constant	kUSBInformationDeviceIsAttachedToRootHubBit	The USB device is directly attached to the root hub
- @constant	kUSBInformationDeviceIsInternalBit			The USB device is internal to the enclosure (all the hubs it attaches to are captive)
- @constant	kUSBInformationDeviceIsConnectedBit			The USB device is connected to its hub
- @constant	kUSBInformationDeviceIsEnabledBit			The hub port to which the USB device is attached is enabled
- @constant	kUSBInformationDeviceIsSuspendedBit			The hub port to which the USB device is attached is suspended
- @constant	kUSBInformationDeviceIsInResetBit			The hub port to which the USB device is attached is being reset
- @constant	kUSBInformationDeviceOvercurrentBit			The USB device generated an overcurrent
- @constant	kUSBInformationDevicePortIsInTestModeBit	The hub port to which the USB device is attached is in test mode
- @constant  kUSBInformationDeviceIsRootHub				The device is the root hub simulation
- @constant  kUSBInformationRootHubisBuiltIn				If this is a root hub simulation and it's built into the enclosure, this bit is set.  If it's on an expansion card, it will be cleared
- @constant  kUSBInformationDeviceIsRemote				This device is "attached" to the controller through a remote connection
- @constant  kUSBInformationDeviceIsAttachedToEnclosure	The hub port to which the USB device is connected has a USB connector on the enclosure
- @constant  kUSBInformationDeviceIsOnThunderboltBit		The USB device is downstream of a controller that is attached through Thunderbolt
- 
- */
-	typedef enum {
-		kUSBInformationDeviceIsCaptiveBit				= 0,
-		kUSBInformationDeviceIsAttachedToRootHubBit		= 1,
-		kUSBInformationDeviceIsInternalBit				= 2,
-		kUSBInformationDeviceIsConnectedBit				= 3,
-		kUSBInformationDeviceIsEnabledBit				= 4,
-		kUSBInformationDeviceIsSuspendedBit				= 5,
-		kUSBInformationDeviceIsInResetBit				= 6,
-		kUSBInformationDeviceOvercurrentBit				= 7,
-		kUSBInformationDevicePortIsInTestModeBit		= 8,
-		kUSBInformationDeviceIsRootHub					= 9,
-		kUSBInformationRootHubisBuiltIn					= 10,
-		kUSBInformationRootHubIsBuiltInBit				= 10,
-		kUSBInformationDeviceIsRemote					= 11,
-		kUSBInformationDeviceIsAttachedToEnclosure		= 12,
-		kUSBInformationDeviceIsOnThunderboltBit			= 13,
-		kUSBInformationDeviceIsCaptiveMask				= (1 << kUSBInformationDeviceIsCaptiveBit),
-		kUSBInformationDeviceIsAttachedToRootHubMask	= (1 << kUSBInformationDeviceIsAttachedToRootHubBit),
-		kUSBInformationDeviceIsInternalMask				= (1 << kUSBInformationDeviceIsInternalBit),
-		kUSBInformationDeviceIsConnectedMask			= (1 << kUSBInformationDeviceIsConnectedBit),
-		kUSBInformationDeviceIsEnabledMask				= (1 << kUSBInformationDeviceIsEnabledBit),
-		kUSBInformationDeviceIsSuspendedMask			= (1 << kUSBInformationDeviceIsSuspendedBit),
-		kUSBInformationDeviceIsInResetMask				= (1 << kUSBInformationDeviceIsInResetBit),
-		kUSBInformationDeviceOvercurrentMask			= (1 << kUSBInformationDeviceOvercurrentBit),
-		kUSBInformationDevicePortIsInTestModeMask		= (1 << kUSBInformationDevicePortIsInTestModeBit),
-		kUSBInformationDeviceIsRootHubMask				= (1 << kUSBInformationDeviceIsRootHub),
-		kUSBInformationRootHubisBuiltInMask				= (1 << kUSBInformationRootHubisBuiltIn),
-		kUSBInformationRootHubIsBuiltInMask				= (1 << kUSBInformationRootHubIsBuiltInBit),
-		kUSBInformationDeviceIsRemoteMask				= (1 << kUSBInformationDeviceIsRemote),
-		kUSBInformationDeviceIsAttachedToEnclosureMask	= (1 << kUSBInformationDeviceIsAttachedToEnclosure),
-		kUSBInformationDeviceIsOnThunderboltMask		= (1 << kUSBInformationDeviceIsOnThunderboltBit)
-	} USBDeviceInformationBits;
-	
-	/*!
-	 @enum USBPowerRequestTypes
-	 @discussion Used to specify what kind of power will be reserved using the IOUSBDevice RequestExtraPower and ReturnExtraPower APIs. 
-	 @constant	kUSBPowerDuringSleep	The power is to be used during sleep.  
-	 @constant	kUSBPowerDuringWake		The power is to be used while the system is awake (i.e not sleeping)
-	 @constant	kUSBPowerRequestWakeRelease		When used with ReturnExtraPower(), it will send a message to all devices to return any extra wake power if possible.
-	 @constant	kUSBPowerRequestSleepRelease	When used with ReturnExtraPower(), it will send a message to all devices to return any sleep power if possible.
-	 @constant	kUSBPowerRequestWakeReallocate		When used with ReturnExtraPower(), it will send a message to all devices indicating that they can ask for more wake power, as some device has released it.
-	 @constant	kUSBPowerRequestSleepReallocate		When used with ReturnExtraPower(), it will send a message to all devices indicating that they can ask for more sleep power, as some device has released it.
-	 @constant	kUSBPowerDuringWakeRevocable		The power is to be used while the system is awake (i.e not sleeping), but can be taken away (via the kUSBPowerRequestWakeRelease message).  The system can then allocate that extra power to another device.
-	 @constant	kUSBPowerDuringWakeUSB3				This is used by the USB stack to allocate the 400mA extra for USB3, above the 500ma allocated by USB2
-	 */
-	typedef enum {
-		kUSBPowerDuringSleep 			= 0,
-		kUSBPowerDuringWake				= 1,
-		kUSBPowerRequestWakeRelease 	= 2,
-		kUSBPowerRequestSleepRelease 	= 3,
-		kUSBPowerRequestWakeReallocate 	= 4,
-		kUSBPowerRequestSleepReallocate = 5,
-		kUSBPowerDuringWakeRevocable	= 6,
-		kUSBPowerDuringWakeUSB3			= 7
-	} USBPowerRequestTypes;
-
-
-	// these are not for a Public API, but are just the bits used below
-	enum {
-		kUSBNotificationPreForcedSuspendBit              =    0,
-		kUSBNotificationPostForcedSuspendBit             =    1,
-		kUSBNotificationPreForcedResumeBit               =    2,
-		kUSBNotificationPostForcedResumeBit              =    3,
-	};
-	
-		
-	/*!
-	 @enum USBNotificationTypes
-	 @discussion Used to register for USB notifications. These types may be OR'd together if more than one notification is desired. These notification are expected to be acknowledged before the process (e.g. system sleep or system wake) can be continued. See RegisterForNotification and AcknowledgeNotification in IOUSBDeviceInterface and IOUSBInterfaceInterface.
-	 @constant	kUSBNotificationPreForcedSuspend	A notification is sent prior to a forced suspend (e.g. system sleep).
-	 @constant	kUSBNotificationPostForcedSuspend	A notification is sent after a forced suspend has been completed (e.g. system sleep).
-	 @constant	kUSBNotificationPreForcedResume		A notification is sent before a resume which happens after a forced suspend (e.g. system wake).
-	 @constant	kUSBNotificationPostForcedResume	A notification is sent after a resume which happens after a forced suspend (e.g. system wake).
-	 */
-	typedef enum {
-		kUSBNotificationPreForcedSuspend             =    (1 << kUSBNotificationPreForcedSuspendBit),
-		kUSBNotificationPostForcedSuspend            =    (1 << kUSBNotificationPostForcedSuspendBit),
-		kUSBNotificationPreForcedResume              =    (1 << kUSBNotificationPreForcedResumeBit),
-		kUSBNotificationPostForcedResume             =    (1 << kUSBNotificationPostForcedResumeBit),
-	} USBNotificationTypes;
-	
-	
-
-	// Apple specific properties
-#define kAppleMaxPortCurrent				"AAPL,current-available"
-#define kAppleCurrentExtra					"AAPL,current-extra"
-#define kAppleMaxPortCurrentInSleep			"AAPL,max-port-current-in-sleep"
-#define kAppleCurrentExtraInSleep			"AAPL,current-extra-in-sleep"
-#define kAppleRevocableExtraCurrent			"AAPL,revocable-extra-current"
-#define kAppleExternalSuperSpeedPorts		"AAPL,ExternalSSPorts"
-#define kAppleUnconnectedSuperSpeedPorts	"AAPL,UnconnectedSSPorts"
-#define kAppleAcpiRootHubDepth				"AAPL,root-hub-depth"
-
-#define kAppleStandardPortCurrentInSleep	"AAPL,standard-port-current-in-sleep"
-
-#define kAppleInternalUSBDevice				"AAPL,device-internal"
-#define kAppleExternalConnectorBitmap       "AAPL,ExternalConnectorBitmap"
-#define kUSBBusID							"AAPL,bus-id"
-	
-	// Deprecated Names and/or values
-#define kAppleCurrentAvailable				"AAPL,current-available"
-#define kAppleCurrentInSleep				"AAPL,current-in-sleep"
-#define kApplePortCurrentInSleep			"AAPL,port-current-in-sleep"
+   @enum USBDeviceInformationBits
+   @discussion  GetUSBDeviceInformation will return a unit32_t value with bits set indicating that a particular state is present in the USB device.  These bits are described here
+
+   @constant	kUSBInformationDeviceIsCaptiveBit			The USB device is directly attached to its hub and cannot be removed.
+   @constant	kUSBInformationDeviceIsAttachedToRootHubBit	The USB device is directly attached to the root hub
+   @constant	kUSBInformationDeviceIsInternalBit			The USB device is internal to the enclosure (all the hubs it attaches to are captive)
+   @constant	kUSBInformationDeviceIsConnectedBit			The USB device is connected to its hub
+   @constant	kUSBInformationDeviceIsEnabledBit			The hub port to which the USB device is attached is enabled
+   @constant	kUSBInformationDeviceIsSuspendedBit			The hub port to which the USB device is attached is suspended
+   @constant	kUSBInformationDeviceIsInResetBit			The hub port to which the USB device is attached is being reset
+   @constant	kUSBInformationDeviceOvercurrentBit			The USB device generated an overcurrent
+   @constant	kUSBInformationDevicePortIsInTestModeBit	The hub port to which the USB device is attached is in test mode
+   @constant  kUSBInformationDeviceIsRootHub				The device is the root hub simulation
+   @constant  kUSBInformationRootHubisBuiltIn				If this is a root hub simulation and it's built into the enclosure, this bit is set.  If it's on an expansion card, it will be cleared
+   @constant  kUSBInformationDeviceIsRemote				This device is "attached" to the controller through a remote connection
+   @constant  kUSBInformationDeviceIsAttachedToEnclosure	The hub port to which the USB device is connected has a USB connector on the enclosure
+   @constant  kUSBInformationDeviceIsOnThunderboltBit		The USB device is downstream of a controller that is attached through Thunderbolt
+
+ */
+typedef enum
+{
+    kUSBInformationDeviceIsCaptiveBit              = 0,
+    kUSBInformationDeviceIsAttachedToRootHubBit    = 1,
+    kUSBInformationDeviceIsInternalBit             = 2,
+    kUSBInformationDeviceIsConnectedBit            = 3,
+    kUSBInformationDeviceIsEnabledBit              = 4,
+    kUSBInformationDeviceIsSuspendedBit            = 5,
+    kUSBInformationDeviceIsInResetBit              = 6,
+    kUSBInformationDeviceOvercurrentBit            = 7,
+    kUSBInformationDevicePortIsInTestModeBit       = 8,
+    kUSBInformationDeviceIsRootHub                 = 9,
+    kUSBInformationRootHubisBuiltIn                = 10,
+    kUSBInformationRootHubIsBuiltInBit             = 10,
+    kUSBInformationDeviceIsRemote                  = 11,
+    kUSBInformationDeviceIsAttachedToEnclosure     = 12,
+    kUSBInformationDeviceIsOnThunderboltBit        = 13,
+    kUSBInformationDeviceIsCaptiveMask             = (1 << kUSBInformationDeviceIsCaptiveBit),
+    kUSBInformationDeviceIsAttachedToRootHubMask   = (1 << kUSBInformationDeviceIsAttachedToRootHubBit),
+    kUSBInformationDeviceIsInternalMask            = (1 << kUSBInformationDeviceIsInternalBit),
+    kUSBInformationDeviceIsConnectedMask           = (1 << kUSBInformationDeviceIsConnectedBit),
+    kUSBInformationDeviceIsEnabledMask             = (1 << kUSBInformationDeviceIsEnabledBit),
+    kUSBInformationDeviceIsSuspendedMask           = (1 << kUSBInformationDeviceIsSuspendedBit),
+    kUSBInformationDeviceIsInResetMask             = (1 << kUSBInformationDeviceIsInResetBit),
+    kUSBInformationDeviceOvercurrentMask           = (1 << kUSBInformationDeviceOvercurrentBit),
+    kUSBInformationDevicePortIsInTestModeMask      = (1 << kUSBInformationDevicePortIsInTestModeBit),
+    kUSBInformationDeviceIsRootHubMask             = (1 << kUSBInformationDeviceIsRootHub),
+    kUSBInformationRootHubisBuiltInMask            = (1 << kUSBInformationRootHubisBuiltIn),
+    kUSBInformationRootHubIsBuiltInMask            = (1 << kUSBInformationRootHubIsBuiltInBit),
+    kUSBInformationDeviceIsRemoteMask              = (1 << kUSBInformationDeviceIsRemote),
+    kUSBInformationDeviceIsAttachedToEnclosureMask = (1 << kUSBInformationDeviceIsAttachedToEnclosure),
+    kUSBInformationDeviceIsOnThunderboltMask       = (1 << kUSBInformationDeviceIsOnThunderboltBit)
+} USBDeviceInformationBits;
+
+/*!
+   @enum USBPowerRequestTypes
+   @discussion Used to specify what kind of power will be reserved using the IOUSBDevice RequestExtraPower and ReturnExtraPower APIs.
+   @constant	kUSBPowerDuringSleep	The power is to be used during sleep.
+   @constant	kUSBPowerDuringWake		The power is to be used while the system is awake (i.e not sleeping)
+   @constant	kUSBPowerRequestWakeRelease		When used with ReturnExtraPower(), it will send a message to all devices to return any extra wake power if possible.
+   @constant	kUSBPowerRequestSleepRelease	When used with ReturnExtraPower(), it will send a message to all devices to return any sleep power if possible.
+   @constant	kUSBPowerRequestWakeReallocate		When used with ReturnExtraPower(), it will send a message to all devices indicating that they can ask for more wake power, as some device has released it.
+   @constant	kUSBPowerRequestSleepReallocate		When used with ReturnExtraPower(), it will send a message to all devices indicating that they can ask for more sleep power, as some device has released it.
+   @constant	kUSBPowerDuringWakeRevocable		The power is to be used while the system is awake (i.e not sleeping), but can be taken away (via the kUSBPowerRequestWakeRelease message).  The system can then allocate that extra power to another device.
+   @constant	kUSBPowerDuringWakeUSB3				This is used by the USB stack to allocate the 400mA extra for USB3, above the 500ma allocated by USB2
+ */
+typedef enum
+{
+    kUSBPowerDuringSleep            = 0,
+    kUSBPowerDuringWake             = 1,
+    kUSBPowerRequestWakeRelease     = 2,
+    kUSBPowerRequestSleepRelease    = 3,
+    kUSBPowerRequestWakeReallocate  = 4,
+    kUSBPowerRequestSleepReallocate = 5,
+    kUSBPowerDuringWakeRevocable    = 6,
+    kUSBPowerDuringWakeUSB3         = 7
+} USBPowerRequestTypes;
+
+// these are not for a Public API, but are just the bits used below
+enum
+{
+    kUSBNotificationPreForcedSuspendBit  =    0,
+    kUSBNotificationPostForcedSuspendBit =    1,
+    kUSBNotificationPreForcedResumeBit   =    2,
+    kUSBNotificationPostForcedResumeBit  =    3,
+};
+
+/*!
+   @enum USBNotificationTypes
+   @discussion Used to register for USB notifications. These types may be OR'd together if more than one notification is desired. These notification are expected to be acknowledged before the process (e.g. system sleep or system wake) can be continued. See RegisterForNotification and AcknowledgeNotification in IOUSBDeviceInterface and IOUSBInterfaceInterface.
+   @constant	kUSBNotificationPreForcedSuspend	A notification is sent prior to a forced suspend (e.g. system sleep).
+   @constant	kUSBNotificationPostForcedSuspend	A notification is sent after a forced suspend has been completed (e.g. system sleep).
+   @constant	kUSBNotificationPreForcedResume		A notification is sent before a resume which happens after a forced suspend (e.g. system wake).
+   @constant	kUSBNotificationPostForcedResume	A notification is sent after a resume which happens after a forced suspend (e.g. system wake).
+ */
+typedef enum
+{
+    kUSBNotificationPreForcedSuspend  =    (1 << kUSBNotificationPreForcedSuspendBit),
+    kUSBNotificationPostForcedSuspend =    (1 << kUSBNotificationPostForcedSuspendBit),
+    kUSBNotificationPreForcedResume   =    (1 << kUSBNotificationPreForcedResumeBit),
+    kUSBNotificationPostForcedResume  =    (1 << kUSBNotificationPostForcedResumeBit),
+} USBNotificationTypes;
+
+
+// Apple specific properties
+#define kAppleRevocableExtraCurrent             "AAPL,revocable-extra-current"
+#define kAppleExternalSuperSpeedPorts           "AAPL,ExternalSSPorts"
+#define kAppleUnconnectedSuperSpeedPorts        "AAPL,UnconnectedSSPorts"
+#define kAppleAcpiRootHubDepth                  "AAPL,root-hub-depth"
+
+#define kAppleStandardPortCurrentInSleep        "AAPL,standard-port-current-in-sleep"
+
+#define kAppleInternalUSBDevice                 "AAPL,device-internal"
+#define kAppleExternalConnectorBitmap           "AAPL,ExternalConnectorBitmap"
+#define kUSBBusID                               "AAPL,bus-id"
+#define kApplePowerSupply                       "AAPL,power-supply"
+
+// Deprecated Names and/or values
+#define kAppleCurrentAvailable                  "AAPL,current-available"
+#define kAppleCurrentInSleep                    "AAPL,current-in-sleep"
+#define kApplePortCurrentInSleep                "AAPL,port-current-in-sleep"
 
-#define kOverrideAttachedToCPU              "kOverrideAttachedToCPU"
+#define kOverrideAttachedToCPU                  "kOverrideAttachedToCPU"
 
 // UPC definitions from ACPI Rev 4.0
-typedef enum {
-	kUSBPortNotConnectable 		= 0,	// Port is not connectable
-	kUSBPortConnectable			= 1		// Port is connectable either user visible or invisible
+typedef enum
+{
+    kUSBPortNotConnectable = 0,                 // Port is not connectable
+    kUSBPortConnectable    = 1                  // Port is connectable either user visible or invisible
 } kUSBConnectable;
 
-typedef enum {
-	kUSBTypeAConnector				= 0x00,	// Type �A� connector
-	kUSBTypeMiniABConnector	        = 0x01,	// Mini-AB connector
-	kUSBTypeExpressCard				= 0x02,	// ExpressCard
-	kUSB3TypeStdAConnector			= 0x03, // USB 3 Standard-A connector
-	kUSB3TypeStdBConnector			= 0x04,	// USB 3 Standard-B connector
-	kUSB3TypeMicroBConnector		= 0x05,	// USB 3 Micro-B connector
-	kUSB3TypeMicroABConnector		= 0x06,	// USB 3 Micro-AB connector
-	kUSB3TypePowerBConnector		= 0x07, // USB 3 Power-B connector
-	kUSBProprietaryConnector		= 0xFF	// Proprietary connector
+typedef enum
+{
+    kUSBTypeAConnector        = 0x00,           // Type �A� connector
+    kUSBTypeMiniABConnector   = 0x01,           // Mini-AB connector
+    kUSBTypeExpressCard       = 0x02,           // ExpressCard
+    kUSB3TypeStdAConnector    = 0x03,           // USB 3 Standard-A connector
+    kUSB3TypeStdBConnector    = 0x04,           // USB 3 Standard-B connector
+    kUSB3TypeMicroBConnector  = 0x05,           // USB 3 Micro-B connector
+    kUSB3TypeMicroABConnector = 0x06,           // USB 3 Micro-AB connector
+    kUSB3TypePowerBConnector  = 0x07,           // USB 3 Power-B connector
+    kUSBProprietaryConnector  = 0xFF            // Proprietary connector
 } kUSBHostConnectorType;
 
 // Root hub definitions
-enum {
-	kUSBSpeed_Mask		= USBBitRange(0, 1),
-	kUSBSpeed_Shift		= USBBitRangePhase(0, 1),
-	
-	kUSBAddress_Mask	= USBBitRange(8, 15),
-	kUSBAddress_Shift	= USBBitRangePhase(8, 15)
+enum
+{
+    kUSBSpeed_Mask  = USBBitRange(0, 1),
+    kUSBSpeed_Shift = USBBitRangePhase(0, 1),
+
+    kUSBAddress_Mask  = USBBitRange(8, 15),
+    kUSBAddress_Shift = USBBitRangePhase(8, 15)
 };
 
-enum {
-	kXHCISSRootHubAddress	= kUSBMaxDevices,
-	kXHCIUSB2RootHubAddress = kUSBMaxDevices+1,
+enum
+{
+    kXHCISSRootHubAddress   = kUSBMaxDevices,
+    kXHCIUSB2RootHubAddress = kUSBMaxDevices + 1,
     kSuperSpeedBusBitMask   = 0x01000000
 };
-    
+
 #define ISROOTHUB(a) ((a == kXHCISSRootHubAddress) || (a == kXHCIUSB2RootHubAddress))
 
 // values (in nanoseconds) which are sent to requireMaxBusStall as appropriate
@@ -1510,7 +1278,7 @@
 #define kMaxBusStall25uS                 25000
 
 #ifdef __cplusplus
-}       
+}
 #endif
 
 #endif
diff -ruN /tmp/59329-18111/IOKit.framework/Headers/usb/USBSpec.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h
--- /tmp/59329-18111/IOKit.framework/Headers/usb/USBSpec.h	2019-06-05 16:02:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/USBSpec.h	2019-06-01 13:49:35.000000000 -0700
@@ -2,14 +2,14 @@
  * Copyright � 1998-2012 Apple Inc. All rights reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,7 +17,7 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
@@ -30,572 +30,656 @@
 #ifndef _USBSPEC_H
 #define _USBSPEC_H
 
-#if KERNEL
-#ifndef __IOUSBFAMILY__
-#warning "Deprecated header file.  See IOUSBHostFamily for USB-Host KPI."
-#endif
+#include <IOKit/usb/AppleUSBDefinitions.h>
+#include <IOKit/usb/IOUSBHostFamilyDefinitions.h>
+
+#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+// these headers were previously exported for iOS clients
+#include <IOKit/usb/IOUSBHostFamily.h>
+#include <IOKit/usb/StandardUSB.h>
 #endif
 
+
 #ifdef __cplusplus
+
+#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+using namespace StandardUSB;
+#endif
+
 extern "C" {
 #endif
 
-    /*!
-    @header     USBSpec.h
-     @abstract  Constants and definitions of parameters that are used in communcating with USB devices and interfaces.
-     @discussion    
-     */
-
-    /*!
-    @enum Endpoint type
-    @discussion Used in IOUSBFindEndpointRequest's type field
-    */
-enum {
-    kUSBControl     = 0,
-    kUSBIsoc        = 1,
-    kUSBBulk        = 2,
-    kUSBInterrupt   = 3,
-    kUSBAnyType     = 0xFF
-};
-
-    /*!
-    @enum Endpoint direction
-    @discussion Used in IOUSBFindEndpointRequest's direction field
-    */
-enum {
-    kUSBOut         = 0,
-    kUSBIn          = 1,
-    kUSBNone        = 2,
-    kUSBAnyDirn     = 3
-};
-
-    /*!
-    @enum Device Request Type
-    @discussion This type is encoded in the bmRequestType field of a Device Request.  It specifies the type of request: standard, class or vendor specific.
-    */
-enum {
-    kUSBStandard    = 0,
-    kUSBClass       = 1,
-    kUSBVendor      = 2
-};
-
-    /*!
-    @enum Device Request Recipient
-    @discussion This recipient is encoded in the bmRequestType field of a Device Request.  It specifies the type of recipient for a request:  the device, the interface, or an endpoint.
-    */
-enum {
-    kUSBDevice      = 0,
-    kUSBInterface   = 1,
-    kUSBEndpoint    = 2,
-    kUSBOther       = 3
-};
-
-    /*!
-    @enum Device Request
-    @discussion Specifies values for the bRequest field of a Device Request.
-    */
-enum {
-    kUSBRqGetStatus     = 0,
-    kUSBRqClearFeature  = 1,
-    kUSBRqGetState      = 2,
-    kUSBRqSetFeature    = 3,
+#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+/* @enum Feature constants
+   @discussion Used with SET_FEATURE requests
+ */
+enum
+{
+    kUSBFunctionSuspendLowPower         = kIOUSBInterfaceSuspendLowPower,
+    kUSBFunctionSuspendEnableRemoteWake = kIOUSBInterfaceSuspendRemoteWakeEnable
+};
+
+/*!
+   @enum Device Status
+   @discussion Specified bits returned by a get status request
+ */
+enum
+{
+    kUSBDeviceStatusSelfPowered = kIOUSBDeviceStatusSelfPowered,
+    kUSBDeviceStatusRemoteWake  = kIOUSBDeviceStatusRemoteWakeEnable,
+    kUSBDeviceStatusU1Enable    = kIOUSBDeviceStatusU1Enable,
+    kUSBDeviceStatusU2Enable    = kIOUSBDeviceStatusU2Enable,
+    kUSBDeviceStatusLTMEnable   = kIOUSBDeviceStatusLTMEnable,
+
+    kUSBInterfaceStatusFunctionRemoteWakeCapable = kIOUSBInterfaceStatusRemoteWakeCapable,
+    kUSBInterfaceStatusFunctionRemoteWake        = kIOUSBInterfaceStatusRemoteWakeEnable,
+
+    kUSBPipeStatusHalt = IOUSBEndpointStatusHalt
+};
+
+#endif
+
+/*!
+   @header     USBSpec.h
+   @abstract  Constants and definitions of parameters that are used in communcating with USB devices and interfaces.
+   @discussion
+ */
+
+/*!
+   @enum Endpoint type
+   @discussion Used in IOUSBFindEndpointRequest's type field
+ */
+enum
+{
+    kUSBControl   = kIOUSBEndpointTypeControl,
+    kUSBIsoc      = kIOUSBEndpointTypeIsochronous,
+    kUSBBulk      = kIOUSBEndpointTypeBulk,
+    kUSBInterrupt = kIOUSBEndpointTypeInterrupt,
+    kUSBAnyType   = 0xFF
+};
+
+/*!
+   @enum Endpoint direction
+   @discussion Used in IOUSBFindEndpointRequest's direction field
+ */
+enum
+{
+    kUSBOut     = kIOUSBEndpointDirectionOut,
+    kUSBIn      = kIOUSBEndpointDirectionIn,
+    kUSBNone    = kIOUSBEndpointDirectionUnknown,
+    kUSBAnyDirn = 3
+};
+
+/*!
+   @enum Device Request Type
+   @discussion This type is encoded in the bmRequestType field of a Device Request.  It specifies the type of request: standard, class or vendor specific.
+ */
+enum
+{
+    kUSBStandard = kIOUSBDeviceRequestTypeValueStandard,
+    kUSBClass    = kIOUSBDeviceRequestTypeValueClass,
+    kUSBVendor   = kIOUSBDeviceRequestTypeValueVendor
+};
+
+/*!
+   @enum Device Request Recipient
+   @discussion This recipient is encoded in the bmRequestType field of a Device Request.  It specifies the type of recipient for a request:  the device, the interface, or an endpoint.
+ */
+enum
+{
+    kUSBDevice    = kIOUSBDeviceRequestRecipientValueDevice,
+    kUSBInterface = kIOUSBDeviceRequestRecipientValueInterface,
+    kUSBEndpoint  = kIOUSBDeviceRequestRecipientValueEndpoint,
+    kUSBOther     = kIOUSBDeviceRequestRecipientValueOther
+};
+
+/*!
+   @enum Device Request
+   @discussion Specifies values for the bRequest field of a Device Request.
+ */
+enum
+{
+    kUSBRqGetStatus     = kIOUSBDeviceRequestGetStatus,
+    kUSBRqClearFeature  = kIOUSBDeviceRequestClearFeature,
+    kUSBRqGetState      = kIOUSBDeviceRequestGetState,
+    kUSBRqSetFeature    = kIOUSBDeviceRequestSetFeature,
     kUSBRqReserved2     = 4,
-    kUSBRqSetAddress    = 5,
-    kUSBRqGetDescriptor = 6,
-    kUSBRqSetDescriptor = 7,
-    kUSBRqGetConfig     = 8,
-    kUSBRqSetConfig     = 9,
-    kUSBRqGetInterface  = 10,
-    kUSBRqSetInterface  = 11,
-    kUSBRqSyncFrame     = 12,
-	kUSBSetSel			= 48,
-	kUSBSetIsochDelay	= 49
-};
-
-    /*!
-    @enum USB Descriptors
-    @discussion Specifies values for diffent descriptor types.
-    */
-enum {
-    kUSBAnyDesc             = 0,    // Wildcard for searches
-    kUSBDeviceDesc          = 1,
-    kUSBConfDesc            = 2,
-    kUSBStringDesc          = 3,
-    kUSBInterfaceDesc       = 4,
-    kUSBEndpointDesc        = 5,
-    kUSBDeviceQualifierDesc = 6,
-    kUSBOtherSpeedConfDesc  = 7,
-    kUSBInterfacePowerDesc  = 8,
-    kUSBOnTheGoDesc	    = 9,
-    kUSDebugDesc	    = 10,
-    kUSBInterfaceAssociationDesc 	= 11,
-	kUSBBOSDescriptor				= 15,
-	kUSBDeviceCapability			= 16,
-	kUSBSuperSpeedEndpointCompanion = 48,
-    kUSB3HUBDesc             		= 0x2A,
-    kUSBHIDDesc             		= 0x21,
-    kUSBReportDesc          		= 0x22,
-    kUSBPhysicalDesc        		= 0x23,
-    kUSBHUBDesc             		= 0x29,
-};
-
-	
-    /*!
-	 @enum Device Capability Types
-	 @discussion Used with decoding the Device Capability descriptor
-	 */
-	enum {
-		kUSBDeviceCapabilityWirelessUSB		 = 1,
-		kUSBDeviceCapabilityUSB20Extension	 = 2,
-		kUSBDeviceCapabilitySuperSpeedUSB	 = 3,
-		kUSBDeviceCapabilityContainerID		 = 4,
-        kUSBDeviceCapabilityBillboard        = 13,
-        kUSBDeviceCapabilityBillboardAltMode = 15
-};
-
-    /*!
-    @enum Feature Selectors
-    @discussion Used with SET/CLEAR_FEATURE requests.
-    */
-enum {
-	kUSBFeatureEndpointStall 		= 0,		// Endpoint
-	kUSBFeatureDeviceRemoteWakeup	= 1,		// Device
-	kUSBFeatureTestMode				= 2,		// Device
-	kUSBFeatureFunctionSuspend		= 0,		// Interface
-	kUSBFeatureU1Enable				= 48,		// Device
-	kUSBFeatureU2Enable				= 49,		// Device
-	kUSBFeatureLTMEnable			= 50		// Device
-};
-
-    /*!
-	 @enum Miscellaneous bits and masks
-	 */
-	enum {
-		kUSBFunctionRemoteWakeCapableBit	=	0,		//  GET_STATUS
-		kUSBFunctionRemoteWakeupBit			=	1,		//  GET_STATUS
-		kUSBLowPowerSuspendStateBit			=	0,		//  SET_FEATURE(FUNCTION_SUSPEND)
-		kUSBFunctionRemoteWakeEnableBit		=	1		//  SET_FEATURE(FUNCTION_SUSPEND)
-		};
-	
-    /*!
-    @enum USB Power constants
-    @discussion Constants relating to USB Power.
-    */
-enum {
-    kUSB100mAAvailable  = 50,
-    kUSB500mAAvailable  = 250,
-    kUSB100mA           = 50,
-    kUSBAtrBusPowered   = 0x80,
-    kUSBAtrSelfPowered  = 0x40,
-    kUSBAtrRemoteWakeup = 0x20,
-	kUSB2MaxPowerPerPort = kUSB500mAAvailable * 2,
-    kUSB150mAAvailable  = 75,
-    kUSB900mAAvailable  = 450,
-    kUSB150mA           = 75,
-	kUSB3MaxPowerPerPort = kUSB900mAAvailable * 2
-};
-
-    /*!
-    @enum USB Release constants
-    @discussion Constants relating to USB releases as found in the bcdUSB field of the Device Descriptor.
-    */
-enum {
-    kUSBRel10       = 0x0100,
-    kUSBRel11       = 0x0110,
-    kUSBRel20       = 0x0200,
-    kUSBRel30       = 0x0300
-};
-
-
-    /*!
-    @enum HID requests
-    @discussion Constants for HID requests.
-    */
-enum {
-    kHIDRqGetReport     = 1,
-    kHIDRqGetIdle       = 2,
-    kHIDRqGetProtocol   = 3,
-    kHIDRqSetReport     = 9,
-    kHIDRqSetIdle       = 10,
-    kHIDRqSetProtocol   = 11
-};
-
-    /*!
-    @enum HID report types
-    @discussion Constants for the three kinds of HID reports.
-    */
-enum {
-    kHIDRtInputReport       = 1,
-    kHIDRtOutputReport      = 2,
-    kHIDRtFeatureReport     = 3
-};
-
-
-    /*!
-    @enum HID Protocol
-    @discussion  Used in the SET_PROTOCOL device request
-    */
-enum {
+    kUSBRqSetAddress    = kIOUSBDeviceRequestSetAddress,
+    kUSBRqGetDescriptor = kIOUSBDeviceRequestGetDescriptor,
+    kUSBRqSetDescriptor = kIOUSBDeviceRequestSetDescriptor,
+    kUSBRqGetConfig     = kIOUSBDeviceRequestGetConfiguration,
+    kUSBRqSetConfig     = kIOUSBDeviceRequestSetConfiguration,
+    kUSBRqGetInterface  = kIOUSBDeviceRequestGetInterface,
+    kUSBRqSetInterface  = kIOUSBDeviceRequestSetInterface,
+    kUSBRqSyncFrame     = kIOUSBDeviceRequestSynchFrame,
+    kUSBSetSel          = kIOUSBDeviceRequestSetSel,
+    kUSBSetIsochDelay   = kIOUSBDeviceRequestSetIsochronousDelay
+};
+
+/*!
+   @enum USB Descriptors
+   @discussion Specifies values for diffent descriptor types.
+ */
+enum
+{
+    kUSBAnyDesc                     = 0, // Wildcard for searches
+    kUSBDeviceDesc                  = kIOUSBDescriptorTypeDevice,
+    kUSBConfDesc                    = kIOUSBDescriptorTypeConfiguration,
+    kUSBStringDesc                  = kIOUSBDescriptorTypeString,
+    kUSBInterfaceDesc               = kIOUSBDescriptorTypeInterface,
+    kUSBEndpointDesc                = kIOUSBDescriptorTypeEndpoint,
+    kUSBDeviceQualifierDesc         = kIOUSBDescriptorTypeDeviceQualifier,
+    kUSBOtherSpeedConfDesc          = kIOUSBDescriptorTypeOtherSpeedConfiguration,
+    kUSBInterfacePowerDesc          = kIOUSBDescriptorTypeInterfacePower,
+    kUSBOnTheGoDesc                 = kIOUSBDescriptorTypeOTG,
+    kUSDebugDesc                    = kIOUSBDescriptorTypeDebug,
+    kUSBInterfaceAssociationDesc    = kIOUSBDescriptorTypeInterfaceAssociation,
+    kUSBBOSDescriptor               = kIOUSBDescriptorTypeBOS,
+    kUSBDeviceCapability            = kIOUSBDescriptorTypeDeviceCapability,
+    kUSBSuperSpeedEndpointCompanion = kIOUSBDescriptorTypeSuperSpeedUSBEndpointCompanion,
+    kUSB3HUBDesc                    = kIOUSBDescriptorTypeSuperSpeedHub,
+    kUSBHIDDesc                     = kIOUSBDecriptorTypeHID,
+    kUSBReportDesc                  = kIOUSBDecriptorTypeReport,
+    kUSBPhysicalDesc                = 0x23,
+    kUSBHUBDesc                     = kIOUSBDescriptorTypeHub,
+};
+
+
+/*!
+   @enum Device Capability Types
+   @discussion Used with decoding the Device Capability descriptor
+ */
+enum
+{
+    kUSBDeviceCapabilityWirelessUSB      = kIOUSBDeviceCapabilityTypeWireless,
+    kUSBDeviceCapabilityUSB20Extension   = kIOUSBDeviceCapabilityTypeUSB20Extension,
+    kUSBDeviceCapabilitySuperSpeedUSB    = kIOUSBDeviceCapabilityTypeSuperSpeed,
+    kUSBDeviceCapabilityContainerID      = kIOUSBDeviceCapabilityTypeContainerID,
+    kUSBDeviceCapabilityBillboard        = kIOUSBDeviceCapabilityTypeBillboard,
+    kUSBDeviceCapabilityBillboardAltMode = kIOUSBDeviceCapabilityTypeBillboardAltMode
+};
+
+/*!
+   @enum Feature Selectors
+   @discussion Used with SET/CLEAR_FEATURE requests.
+ */
+enum
+{
+    kUSBFeatureEndpointStall      = IOUSBEndpointFeatureSelectorStall,      // Endpoint
+    kUSBFeatureDeviceRemoteWakeup = kIOUSBDeviceFeatureSelectorRemoteWakeup,      // Device
+    kUSBFeatureTestMode           = kIOUSBDeviceFeatureSelectorTestMode,      // Device
+    kUSBFeatureFunctionSuspend    = kIOUSBInterfaceFeatureSelectorSuspend,      // Interface
+    kUSBFeatureU1Enable           = kIOUSBDeviceFeatureSelectorU1Enable,     // Device
+    kUSBFeatureU2Enable           = kIOUSBDeviceFeatureSelectorU2Enable,     // Device
+    kUSBFeatureLTMEnable          = kIOUSBDeviceFeatureSelectorLTMEnable      // Device
+};
+
+/*!
+   @enum Miscellaneous bits and masks
+ */
+enum
+{
+    kUSBFunctionRemoteWakeCapableBit = IOUSBBit(0),   //  GET_STATUS
+    kUSBFunctionRemoteWakeupBit      = IOUSBBit(1),   //  GET_STATUS
+    kUSBLowPowerSuspendStateBit      = IOUSBBit(0),   //  SET_FEATURE(FUNCTION_SUSPEND)
+    kUSBFunctionRemoteWakeEnableBit  = IOUSBBit(1)    //  SET_FEATURE(FUNCTION_SUSPEND)
+};
+
+/*!
+   @enum USB Power constants
+   @discussion Constants relating to USB Power.
+ */
+enum
+{
+    kUSB100mAAvailable   = 50,
+    kUSB500mAAvailable   = 250,
+    kUSB100mA            = 50,
+    kUSBAtrBusPowered    = 0x80,
+    kUSBAtrSelfPowered   = 0x40,
+    kUSBAtrRemoteWakeup  = 0x20,
+    kUSB2MaxPowerPerPort = kIOUSB20BusCurrentDefault,
+    kUSB150mAAvailable   = 75,
+    kUSB900mAAvailable   = 450,
+    kUSB150mA            = 75,
+    kUSB3MaxPowerPerPort = kIOUSB30BusCurrentDefault
+};
+
+/*!
+   @enum USB Release constants
+   @discussion Constants relating to USB releases as found in the bcdUSB field of the Device Descriptor.
+ */
+enum
+{
+    kUSBRel10 = 0x0100,
+    kUSBRel11 = 0x0110,
+    kUSBRel20 = 0x0200,
+    kUSBRel30 = 0x0300
+};
+
+
+/*!
+   @enum HID requests
+   @discussion Constants for HID requests.
+ */
+enum
+{
+    kHIDRqGetReport   = 1,
+    kHIDRqGetIdle     = 2,
+    kHIDRqGetProtocol = 3,
+    kHIDRqSetReport   = 9,
+    kHIDRqSetIdle     = 10,
+    kHIDRqSetProtocol = 11
+};
+
+/*!
+   @enum HID report types
+   @discussion Constants for the three kinds of HID reports.
+ */
+enum
+{
+    kHIDRtInputReport   = 1,
+    kHIDRtOutputReport  = 2,
+    kHIDRtFeatureReport = 3
+};
+
+
+/*!
+   @enum HID Protocol
+   @discussion  Used in the SET_PROTOCOL device request
+ */
+enum
+{
     kHIDBootProtocolValue   = 0,
     kHIDReportProtocolValue = 1
 };
 
 
 
-enum {
-    kUSBCapsLockKey         = 0x39,
-    kUSBNumLockKey          = 0x53,
-    kUSBScrollLockKey       = 0x47
+enum
+{
+    kUSBCapsLockKey   = 0x39,
+    kUSBNumLockKey    = 0x53,
+    kUSBScrollLockKey = 0x47
 };
 
 /*!
-@enum Device Class Codes
- @discussion Constants for USB Device classes (bDeviceClass).
+   @enum Device Class Codes
+   @discussion Constants for USB Device classes (bDeviceClass).
  */
-enum {
-    kUSBCompositeClass          	= 0,
-    kUSBCommClass               	= 2,		// Deprecated
-    kUSBCommunicationClass			= 2,	
-    kUSBHubClass                	= 9,
-    kUSBDataClass               	= 10,
-	kUSBPersonalHealthcareClass		= 15,
-    kUSBBillBoardClass              = 17,
-    kUSBDiagnosticClass				= 220,
-    kUSBWirelessControllerClass 	= 224,
-    kUSBMiscellaneousClass			= 239,
-    kUSBApplicationSpecificClass 	= 254,
-    kUSBVendorSpecificClass     	= 255
+enum
+{
+    kUSBCompositeClass           = 0,
+    kUSBCommClass                = 2,   // Deprecated
+    kUSBCommunicationClass       = 2,
+    kUSBHubClass                 = 9,
+    kUSBDataClass                = 10,
+    kUSBPersonalHealthcareClass  = 15,
+    kUSBBillBoardClass           = 17,
+    kUSBDiagnosticClass          = 220,
+    kUSBWirelessControllerClass  = 224,
+    kUSBMiscellaneousClass       = 239,
+    kUSBApplicationSpecificClass = 254,
+    kUSBVendorSpecificClass      = 255
 };
 
 /*!
-@enum Interface Class
- @discussion Constants for Interface classes (bInterfaceClass).
+   @enum Interface Class
+   @discussion Constants for Interface classes (bInterfaceClass).
  */
-enum {
-    kUSBAudioClass							= 1,		// Deprecated
-    kUSBAudioInterfaceClass					= 1,
+enum
+{
+    kUSBAudioClass          = 1,    // Deprecated
+    kUSBAudioInterfaceClass = 1,
+
+    kUSBCommunicationControlInterfaceClass = 2,
+    kUSBCommunicationDataInterfaceClass    = 10,
+
+    kUSBHIDClass          = 3,
+    kUSBHIDInterfaceClass = 3,
+
+    kUSBPhysicalInterfaceClass = 5,
+
+    kUSBImageInterfaceClass = 6,
 
-    kUSBCommunicationControlInterfaceClass	= 2,
-    kUSBCommunicationDataInterfaceClass		= 10,
+    kUSBPrintingClass          = 7, // Deprecated
+    kUSBPrintingInterfaceClass = 7,
 
-    kUSBHIDClass							= 3,
-    kUSBHIDInterfaceClass					= 3,
+    kUSBMassStorageClass          = 8,  // Deprecated
+    kUSBMassStorageInterfaceClass = 8,
 
-    kUSBPhysicalInterfaceClass				= 5,
+    kUSBChipSmartCardInterfaceClass = 11,
 
-    kUSBImageInterfaceClass					= 6,
+    kUSBContentSecurityInterfaceClass = 13,
 
-    kUSBPrintingClass						= 7,		// Deprecated
-    kUSBPrintingInterfaceClass				= 7,
+    kUSBVideoInterfaceClass = 14,
 
-    kUSBMassStorageClass					= 8,		// Deprecated
-    kUSBMassStorageInterfaceClass			= 8,
+    kUSBPersonalHealthcareInterfaceClass = 15,
 
-    kUSBChipSmartCardInterfaceClass			= 11,
-    
-    kUSBContentSecurityInterfaceClass 		= 13,
-    
-    kUSBVideoInterfaceClass					= 14,
-	
-	kUSBPersonalHealthcareInterfaceClass	= 15,
-    
-    kUSBDiagnosticDeviceInterfaceClass 		= 220,
+    kUSBDiagnosticDeviceInterfaceClass = 220,
 
-    kUSBWirelessControllerInterfaceClass	= 224,
+    kUSBWirelessControllerInterfaceClass = 224,
 
-    kUSBApplicationSpecificInterfaceClass	= 254,
-    
-    kUSBVendorSpecificInterfaceClass     	= 255
+    kUSBApplicationSpecificInterfaceClass = 254,
+
+    kUSBVendorSpecificInterfaceClass = 255
 };
 
 // Obsolete
-enum {
-        
-    kUSBDisplayClass            = 4,		// Obsolete
+enum
+{
+    kUSBDisplayClass = 4   // Obsolete
 };
 
 /*!
     @enum Interface SubClass
     @discussion Constants for USB Interface SubClasses (bInterfaceSubClass).
-*/
-enum {
-    kUSBCompositeSubClass               = 0,
-    
-    kUSBHubSubClass                     = 0,
+ */
+enum
+{
+    kUSBCompositeSubClass = 0,
+
+    kUSBHubSubClass = 0,
 
     // For the kUSBAudioInterfaceClass
     //
-    kUSBAudioControlSubClass		= 0x01,
-    kUSBAudioStreamingSubClass		= 0x02,
-    kUSBMIDIStreamingSubClass		= 0x03,
-    
+    kUSBAudioControlSubClass   = 0x01,
+    kUSBAudioStreamingSubClass = 0x02,
+    kUSBMIDIStreamingSubClass  = 0x03,
+
     // For the kUSBApplicationSpecificInterfaceClass
     //
-    kUSBDFUSubClass                     = 0x01,
-    kUSBIrDABridgeSubClass              = 0x02,
-    kUSBTestMeasurementSubClass		= 0x03,
+    kUSBDFUSubClass             = 0x01,
+    kUSBIrDABridgeSubClass      = 0x02,
+    kUSBTestMeasurementSubClass = 0x03,
 
     // For the kUSBMassStorageInterfaceClass
     //
-    kUSBMassStorageRBCSubClass          = 0x01,
-    kUSBMassStorageATAPISubClass        = 0x02,
-    kUSBMassStorageQIC157SubClass       = 0x03,
-    kUSBMassStorageUFISubClass          = 0x04,
-    kUSBMassStorageSFF8070iSubClass     = 0x05,
-    kUSBMassStorageSCSISubClass         = 0x06,
+    kUSBMassStorageRBCSubClass      = 0x01,
+    kUSBMassStorageATAPISubClass    = 0x02,
+    kUSBMassStorageQIC157SubClass   = 0x03,
+    kUSBMassStorageUFISubClass      = 0x04,
+    kUSBMassStorageSFF8070iSubClass = 0x05,
+    kUSBMassStorageSCSISubClass     = 0x06,
 
     // For the kUSBHIDInterfaceClass
     //
-    kUSBHIDBootInterfaceSubClass        = 0x01,
+    kUSBHIDBootInterfaceSubClass = 0x01,
 
     // For the kUSBCommunicationDataInterfaceClass
     //
-    kUSBCommDirectLineSubClass          = 0x01,
-    kUSBCommAbstractSubClass            = 0x02,
-    kUSBCommTelephoneSubClass           = 0x03,
-    kUSBCommMultiChannelSubClass        = 0x04,
-    kUSBCommCAPISubClass                = 0x05,
-    kUSBCommEthernetNetworkingSubClass  = 0x06,
-    kUSBATMNetworkingSubClass           = 0x07,
+    kUSBCommDirectLineSubClass         = 0x01,
+    kUSBCommAbstractSubClass           = 0x02,
+    kUSBCommTelephoneSubClass          = 0x03,
+    kUSBCommMultiChannelSubClass       = 0x04,
+    kUSBCommCAPISubClass               = 0x05,
+    kUSBCommEthernetNetworkingSubClass = 0x06,
+    kUSBATMNetworkingSubClass          = 0x07,
 
     // For the kUSBDiagnosticDeviceInterfaceClass
     //
-    kUSBReprogrammableDiagnosticSubClass	= 0x01,
+    kUSBReprogrammableDiagnosticSubClass = 0x01,
 
     // For the kUSBWirelessControllerInterfaceClass
     //
-    kUSBRFControllerSubClass		= 0x01,
+    kUSBRFControllerSubClass = 0x01,
 
     // For the kUSBMiscellaneousClass
     //
-    kUSBCommonClassSubClass		= 0x02,
+    kUSBCommonClassSubClass = 0x02,
 
     // For the kUSBVideoInterfaceClass
     //
-    kUSBVideoControlSubClass		= 0x01,
-    kUSBVideoStreamingSubClass		= 0x02,
+    kUSBVideoControlSubClass             = 0x01,
+    kUSBVideoStreamingSubClass           = 0x02,
     kUSBVideoInterfaceCollectionSubClass = 0x03
-    
+
+};
+
+enum USBClassSpecificDesc
+{
+    kUSBClassSpecificDescriptor = 0x24
 };
 
-	enum USBClassSpecificDesc {
-		kUSBClassSpecificDescriptor		= 0x24
-	};
-	
 
 /*!
-@enum	Interface Protocol
- @discussion Reported in the bInterfaceProtocol field of the Interface Descriptor.
+   @enum	Interface Protocol
+   @discussion Reported in the bInterfaceProtocol field of the Interface Descriptor.
  */
-enum {
+enum
+{
+
+    // For kUSBHubClass
+    kHubSuperSpeedProtocol = 3,
 
-	// For kUSBHubClass
-	kHubSuperSpeedProtocol			= 3,
-	
     // For kUSBHIDInterfaceClass
     //
-    kHIDNoInterfaceProtocol		= 0,
-    kHIDKeyboardInterfaceProtocol	= 1,
-    kHIDMouseInterfaceProtocol		= 2,
-    kUSBVendorSpecificProtocol		= 0xff,
+    kHIDNoInterfaceProtocol       = 0,
+    kHIDKeyboardInterfaceProtocol = 1,
+    kHIDMouseInterfaceProtocol    = 2,
+    kUSBVendorSpecificProtocol    = 0xff,
 
     // For kUSBDiagnosticDeviceInterfaceClass
     //
-    kUSB2ComplianceDeviceProtocol	= 0x01,
+    kUSB2ComplianceDeviceProtocol = 0x01,
 
     // For kUSBWirelessControllerInterfaceClass
     //
-    kUSBBluetoothProgrammingInterfaceProtocol	= 0x01,
+    kUSBBluetoothProgrammingInterfaceProtocol = 0x01,
 
     // For kUSBMiscellaneousClass
     //
-    KUSBInterfaceAssociationDescriptorProtocol	= 0x01,
-	
-	// For Mass Storage
-	//
-	kMSCProtocolControlBulkInterrupt	= 0x00,
-	kMSCProtocolControlBulk				= 0x01,
-	kMSCProtocolBulkOnly				= 0x50,
-	kMSCProtocolUSBAttachedSCSI			= 0x62
+    KUSBInterfaceAssociationDescriptorProtocol = 0x01,
+
+    // For Mass Storage
+    //
+    kMSCProtocolControlBulkInterrupt = 0x00,
+    kMSCProtocolControlBulk          = 0x01,
+    kMSCProtocolBulkOnly             = 0x50,
+    kMSCProtocolUSBAttachedSCSI      = 0x62
 };
 
 
 /*!
     @enum DFU Class Attributes
-    @discussion 
-*/
-enum {
-    kUSBDFUAttributesMask       = 0x07,
-    kUSBDFUCanDownloadBit       = 0,
-    kUSBDFUCanUploadBit         = 1,
-    kUSBDFUManifestationTolerantBit     = 2
-};
-
-/*!
- @enum Printer Class Requests
- @discussion The bRequest parameter for Printing Class Sepcific Requests
- */
-enum {
-	kUSPrintingClassGetDeviceID		= 0,
-	kUSPrintingClassGePortStatus	= 1,
-	kUSPrintingClassSoftReset		= 2
-};
-
-	/*!
-@enum Endpoint Descriptor bits
- @discussion Bit definitions for endpoint descriptor fields
- */
-enum {
-    kUSBbEndpointAddressMask				= 0x0f,
-    kUSBbEndpointDirectionBit				= 7,
-    kUSBbEndpointDirectionMask				= ( 1 << kUSBbEndpointDirectionBit ),
-    kUSBEndpointDirectionOut				= 0x00,
-    kUSBEndpointDirectionIn					= 0x80,
-	
-    kUSBEndpointbmAttributesTransferTypeMask			= 0x03,
-    kUSBEndpointbmAttributesSynchronizationTypeMask		= 0x0c,
-    kUSBEndpointbmAttributesSynchronizationTypeShift	= 2,
-    kUSBEndpointbmAttributesUsageTypeMask				= 0x30,
-    kUSBEndpointbmAttributesUsageTypeShift				= 4,
-	
-	kUSBPeriodicInterruptUsageType			= 0,
-	kUSBNotificationInterruptUsageType 		= 1,
-	kUSBNoSynchronizationIsocSyncType		= 0,
-	kUSBAsynchronousIsocSyncType			= 1,
-	kUSBAdaptiveIsocSyncType				= 2,
-	kUSBSynchronousIsocSyncType				= 3,
-	kUSBDataIsocUsageType					= 0,
-	kUSBFeedbackIsocUsageType				= 1,
-	kUSBImplicitFeedbackDataIsocUsageType 	= 2
-};
-
-	/*!
-	 @enum USB Device Capability Type constants
-	 @discussion Bit definitions and constants for different values of USB Device Capability types
-	 */
-	enum {
-		kUSB20ExtensionLPMSupported	=	1,		// Bit 1 of bmAttributes of USB 2.0 Extension Device Capability
-		kUSBSuperSpeedLTMCapable	=	1,		// Bit 1 of bmAttributes of SuperSpeed USB Device Capability
-		kUSBSuperSpeedSupportsLS	=	0,		// Value of wSpeedSupported indicating that the device supports low speed
-		kUSBSuperSpeedSupportsFS	=	1,		// Value of wSpeedSupported indicating that the device supports full speed
-		kUSBSuperSpeedSupportsHS	=	2,		// Value of wSpeedSupported indicating that the device supports high speed
-		kUSBSuperSpeedSupportsSS	=	3,		// Value of wSpeedSupported indicating that the device supports 5 Gbps
-	};
-
-    /*!
-     @enum USB Device Billboard Capability Vconn Power constants
-     @discussion Power needed by the adapter for full functionality
-     */
-    enum {
-        kUSBBillboardVConn1Watt     =   0,
-        kUSBBillboardVConn1P5Watt   =   1,
-        kUSBBillboardVConn2Watt     =   2,
-        kUSBBillboardVConn3Watt     =   3,
-        kUSBBillboardVConn4Watt     =   4,
-        kUSBBillboardVConn5Watt     =   5,
-        kUSBBillboardVConn6Watt     =   6,
-        kUSBBillboardVConnReserved  =   7
-    };
-    /*!
-     @defineblock USB Billboard Capability Descriptor Constant
-     @define	kUSBBillboardVConnNoPowerReq	bit position for No Power Required, VConn b2:0 are ignored when this bit is set
-     */
+    @discussion
+ */
+enum
+{
+    kUSBDFUAttributesMask           = 0x07,
+    kUSBDFUCanDownloadBit           = 0,
+    kUSBDFUCanUploadBit             = 1,
+    kUSBDFUManifestationTolerantBit = 2
+};
+
+/*!
+   @enum Printer Class Requests
+   @discussion The bRequest parameter for Printing Class Sepcific Requests
+ */
+enum
+{
+    kUSPrintingClassGetDeviceID  = 0,
+    kUSPrintingClassGePortStatus = 1,
+    kUSPrintingClassSoftReset    = 2
+};
+
+/*!
+   @enum Endpoint Descriptor bits
+   @discussion Bit definitions for endpoint descriptor fields
+ */
+enum
+{
+    kUSBbEndpointAddressMask   = 0x0f,
+    kUSBbEndpointDirectionBit  = kIOUSBEndpointDescriptorDirectionPhase,
+    kUSBbEndpointDirectionMask = kIOUSBEndpointDescriptorDirection,
+    kUSBEndpointDirectionOut   = kIOUSBEndpointDescriptorDirectionOut,
+    kUSBEndpointDirectionIn    = kIOUSBEndpointDescriptorDirectionIn,
+
+    kUSBEndpointbmAttributesTransferTypeMask         = kIOUSBEndpointDescriptorTransferType,
+    kUSBEndpointbmAttributesSynchronizationTypeMask  = kIOUSBEndpointDescriptorSynchronizationType,
+    kUSBEndpointbmAttributesSynchronizationTypeShift = 2,
+    kUSBEndpointbmAttributesUsageTypeMask            = kIOUSBEndpointDescriptorUsageType,
+    kUSBEndpointbmAttributesUsageTypeShift           = 4,
+
+    kUSBPeriodicInterruptUsageType        = 0,
+    kUSBNotificationInterruptUsageType    = 1,
+    kUSBNoSynchronizationIsocSyncType     = 0,
+    kUSBAsynchronousIsocSyncType          = 1,
+    kUSBAdaptiveIsocSyncType              = 2,
+    kUSBSynchronousIsocSyncType           = 3,
+    kUSBDataIsocUsageType                 = 0,
+    kUSBFeedbackIsocUsageType             = 1,
+    kUSBImplicitFeedbackDataIsocUsageType = 2
+};
+
+/*!
+   @enum USB Device Capability Type constants
+   @discussion Bit definitions and constants for different values of USB Device Capability types
+ */
+enum
+{
+    kUSB20ExtensionLPMSupported =       1,  // Bit 1 of bmAttributes of USB 2.0 Extension Device Capability
+    kUSBSuperSpeedLTMCapable    =       1,  // Bit 1 of bmAttributes of SuperSpeed USB Device Capability
+    kUSBSuperSpeedSupportsLS    =       0,  // Value of wSpeedSupported indicating that the device supports low speed
+    kUSBSuperSpeedSupportsFS    =       1,  // Value of wSpeedSupported indicating that the device supports full speed
+    kUSBSuperSpeedSupportsHS    =       2,  // Value of wSpeedSupported indicating that the device supports high speed
+    kUSBSuperSpeedSupportsSS    =       3,  // Value of wSpeedSupported indicating that the device supports 5 Gbps
+};
+
+/*!
+   @enum USB Device Billboard Capability Vconn Power constants
+   @discussion Power needed by the adapter for full functionality
+ */
+enum
+{
+    kUSBBillboardVConn1Watt    =   0,
+    kUSBBillboardVConn1P5Watt  =   1,
+    kUSBBillboardVConn2Watt    =   2,
+    kUSBBillboardVConn3Watt    =   3,
+    kUSBBillboardVConn4Watt    =   4,
+    kUSBBillboardVConn5Watt    =   5,
+    kUSBBillboardVConn6Watt    =   6,
+    kUSBBillboardVConnReserved =   7
+};
+
+/*!
+   @defineblock USB Billboard Capability Descriptor Constant
+   @define	kUSBBillboardVConnNoPowerReq	bit position for No Power Required, VConn b2:0 are ignored when this bit is set
+ */
 
 #define kUSBBillboardVConnNoPowerReq    15
 
-    /*! @/defineblock */
+/*! @/defineblock */
+
+/*!
+   @enum USB Device Billboard Capability bmConfigured constants
+   @ A bit pair signifying the state of Alternate Modes
+ */
+enum
+{
+    kUSBBillboardUnspecifiedError     =   0,
+    kUSBBillboardConfigNotAttempted   =   1,
+    kUSBBillboardConfigUnsuccessful   =   2,
+    kUSBBillboardAltModeConfigSuccess =   3
+};
+
+/*!
+   @enum USB Device Billboard Capability AdditionalFailureInfo constants
+   @ A bit field signifying additional failure information
+ */
+enum
+{
+    kUSBBillboardAdditinalInfoNoPower =   1,
+    kUSBBillboardAdditinalInfoNoUSBPD =   2
+};
+
+/*!
+   @defineblock USB Descriptor and IORegistry constants
+   @discussion  Various constants used to describe the fields in the various USB Device Descriptors and IORegistry names used for some of those fields
+
+   @define	kUSBDeviceClass				The field in the USB Device Descriptor corresponding to the device class
+   @define	kUSBDeviceSubClass			The field in the USB Device Descriptor corresponding to the device sub class
+   @define	kUSBDeviceProtocol			The field in the USB Device Descriptor corresponding to the device protocol
+   @define	kUSBDeviceMaxPacketSize		The field in the USB Device Descriptor corresponding to the maximum packet size for endpoint 0
+   @define	kUSBVendorID				The field in the USB Device Descriptor corresponding to the device USB Vendor ID
+   @define	kUSBVendorName				Deprecated.  Use kUSBVendorID
+   @define	kUSBProductID				The field in the USB Device Descriptor corresponding to the device USB Product ID
+   @define	kUSBProductName				Deprecated.  Use kUSBProductID
+   @define	kUSBDeviceReleaseNumber		The field in the USB Device Descriptor corresponding to the device release version
+   @define	kUSBManufacturerStringIndex	The field in the USB Device Descriptor corresponding to the index for the manufacturer's string
+   @define	kUSBProductStringIndex		The field in the USB Device Descriptor corresponding to the index for the product name's string
+   @define	kUSBSerialNumberStringIndex	The field in the USB Device Descriptor corresponding to the index for the serial number's string
+   @define	kUSBDeviceNumConfigs		The field in the USB Configuration Descriptor corresponding to the number of configurations
+   @define	kUSBInterfaceNumber			The field in the USB Configuration Descriptor corresponding to the number of configurations
+   @define	kUSBAlternateSetting		The field in the USB Configuration Descriptor corresponding to the number of configurations
+   @define	kUSBNumEndpoints			The field in the USB Configuration Descriptor corresponding to the number of configurations
+   @define	kUSBInterfaceClass			The field in the USB Interface Descriptor corresponding to the interface class
+   @define	kUSBInterfaceSubClass		The field in the USB Interface Descriptor corresponding to the interface sub class
+   @define	kUSBInterfaceProtocol		The field in the USB Interface Descriptor corresponding to the interface protocol
+   @define	kUSBInterfaceStringIndex	The field in the USB Interface Descriptor corresponding to the index for the interface name's string
+   @define	kUSBConfigurationValue		The field in the USB Interface Descriptor corresponding to the configuration
+   @define	kUSBProductString			IORegistry key for the device's USB Product string
+   @define	kUSBVendorString			IORegistry key for the device's USB manufacturer string
+   @define	kUSBSerialNumberString		IORegistry key for the device's USB serial number string
+   @define	kUSB1284DeviceID			IORegistry key for the 1284 Device ID of a printer
+
+ */
+#define kUSBDeviceClass             kUSBHostMatchingPropertyDeviceClass
+#define kUSBDeviceSubClass          kUSBHostMatchingPropertyDeviceSubClass
+#define kUSBDeviceProtocol          kUSBHostMatchingPropertyDeviceProtocol
+#define kUSBDeviceMaxPacketSize     kUSBHostDevicePropertyMaxPacketSize
+#define kUSBVendorID                kUSBHostMatchingPropertyVendorID
+#define kUSBVendorName              kUSBVendorID // bad name - keep for backward compatibility
+#define kUSBProductID               kUSBHostMatchingPropertyProductID
+#define kUSBProductName             kUSBProductID // bad name - keep for backward compatibility
+#define kUSBDeviceReleaseNumber     kUSBHostMatchingPropertyDeviceReleaseNumber
+#define kUSBManufacturerStringIndex kUSBHostDevicePropertyManufacturerStringIndex
+#define kUSBProductStringIndex      kUSBHostDevicePropertyProductStringIndex
+#define kUSBSerialNumberStringIndex kUSBHostDevicePropertySerialNumberStringIndex
+#define kUSBDeviceNumConfigs        kUSBHostDevicePropertyNumConfigs
+#define kUSBInterfaceNumber         kUSBHostMatchingPropertyInterfaceNumber
+#define kUSBAlternateSetting        kUSBHostInterfacePropertyAlternateSetting
+#define kUSBNumEndpoints            kUSBHostInterfacePropertyNumEndpoints
+#define kUSBInterfaceClass          kUSBHostMatchingPropertyInterfaceClass
+#define kUSBInterfaceSubClass       kUSBHostMatchingPropertyInterfaceSubClass
+#define kUSBInterfaceProtocol       kUSBHostMatchingPropertyInterfaceProtocol
+#define kUSBInterfaceStringIndex    kUSBHostInterfacePropertyStringIndex
+#define kUSBConfigurationValue      kUSBHostMatchingPropertyConfigurationValue
+#define kUSBInterfaceString         kUSBHostInterfacePropertyString
+#define kUSB1284DeviceID            "1284 Device ID"
 
-    /*!
-     @enum USB Device Billboard Capability bmConfigured constants
-     @ A bit pair signifying the state of Alternate Modes
-     */
-    enum {
-        kUSBBillboardUnspecifiedError     =   0,
-        kUSBBillboardConfigNotAttempted   =   1,
-        kUSBBillboardConfigUnsuccessful   =   2,
-        kUSBBillboardAltModeConfigSuccess =   3
-    };
-
-    /*!
-     @enum USB Device Billboard Capability AdditionalFailureInfo constants
-     @ A bit field signifying additional failure information
-     */
-    enum {
-        kUSBBillboardAdditinalInfoNoPower =   1,
-        kUSBBillboardAdditinalInfoNoUSBPD =   2
-    };
-
-	/*!
-	 @defineblock USB Descriptor and IORegistry constants
-	 @discussion 	Various constants used to describe the fields in the various USB Device Descriptors and IORegistry names used for some of those fields 
-	 
-	 @define	kUSBDeviceClass				The field in the USB Device Descriptor corresponding to the device class
-	 @define	kUSBDeviceSubClass			The field in the USB Device Descriptor corresponding to the device sub class
-	 @define	kUSBDeviceProtocol			The field in the USB Device Descriptor corresponding to the device protocol
-	 @define	kUSBDeviceMaxPacketSize		The field in the USB Device Descriptor corresponding to the maximum packet size for endpoint 0
-	 @define	kUSBVendorID				The field in the USB Device Descriptor corresponding to the device USB Vendor ID
-	 @define	kUSBVendorName				Deprecated.  Use kUSBVendorID 
-	 @define	kUSBProductID				The field in the USB Device Descriptor corresponding to the device USB Product ID
-	 @define	kUSBProductName				Deprecated.  Use kUSBProductID
-	 @define	kUSBDeviceReleaseNumber		The field in the USB Device Descriptor corresponding to the device release version
-	 @define	kUSBManufacturerStringIndex	The field in the USB Device Descriptor corresponding to the index for the manufacturer's string
-	 @define	kUSBProductStringIndex		The field in the USB Device Descriptor corresponding to the index for the product name's string
-	 @define	kUSBSerialNumberStringIndex	The field in the USB Device Descriptor corresponding to the index for the serial number's string
-	 @define	kUSBDeviceNumConfigs		The field in the USB Configuration Descriptor corresponding to the number of configurations
-	 @define	kUSBInterfaceNumber			The field in the USB Configuration Descriptor corresponding to the number of configurations
-	 @define	kUSBAlternateSetting		The field in the USB Configuration Descriptor corresponding to the number of configurations
-	 @define	kUSBNumEndpoints			The field in the USB Configuration Descriptor corresponding to the number of configurations
-	 @define	kUSBInterfaceClass			The field in the USB Interface Descriptor corresponding to the interface class
-	 @define	kUSBInterfaceSubClass		The field in the USB Interface Descriptor corresponding to the interface sub class
-	 @define	kUSBInterfaceProtocol		The field in the USB Interface Descriptor corresponding to the interface protocol
-	 @define	kUSBInterfaceStringIndex	The field in the USB Interface Descriptor corresponding to the index for the interface name's string
-	 @define	kUSBConfigurationValue		The field in the USB Interface Descriptor corresponding to the configuration
-	 @define	kUSBProductString			IORegistry key for the device's USB Product string
-	 @define	kUSBVendorString			IORegistry key for the device's USB manufacturer string
-	 @define	kUSBSerialNumberString		IORegistry key for the device's USB serial number string
-	 @define	kUSB1284DeviceID			IORegistry key for the 1284 Device ID of a printer
-	 
-	 */
-#define kUSBDeviceClass             "bDeviceClass"
-#define kUSBDeviceSubClass          "bDeviceSubClass"
-#define kUSBDeviceProtocol          "bDeviceProtocol"
-#define kUSBDeviceMaxPacketSize     "bMaxPacketSize0"
 #define kUSBCompatibilityMatch      "USBCompatibilityMatch"
-#define kUSBVendorID                "idVendor"          // good name
-#define kUSBVendorName              kUSBVendorID        // bad name - keep for backward compatibility
-#define kUSBProductID               "idProduct"         // good name
-#define kUSBProductName             kUSBProductID       // bad name - keep for backward compatibility
-#define kUSBDeviceReleaseNumber     "bcdDevice"
-#define kUSBSpecReleaseNumber       "bcdUSB"
-#define kUSBManufacturerStringIndex "iManufacturer"
-#define kUSBProductStringIndex      "iProduct"
-#define kUSBSerialNumberStringIndex "iSerialNumber"
-#define kUSBDeviceNumConfigs        "bNumConfigurations"
-#define kUSBInterfaceNumber         "bInterfaceNumber"
-#define kUSBAlternateSetting        "bAlternateSetting"
-#define kUSBNumEndpoints            "bNumEndpoints"
-#define kUSBInterfaceClass          "bInterfaceClass"
-#define kUSBInterfaceSubClass       "bInterfaceSubClass"
-#define kUSBInterfaceProtocol       "bInterfaceProtocol"
-#define kUSBInterfaceStringIndex    "iInterface"
-#define kUSBConfigurationValue      "bConfigurationValue"
-#define kUSBProductString			"USB Product Name"	
-#define kUSBVendorString			"USB Vendor Name"
-#define kUSBSerialNumberString		"USB Serial Number"
-#define kUSB1284DeviceID			"1284 Device ID"
-#define kUSBDeviceContainerID       "kUSBContainerID"
- /*! @/defineblock */
-	
-	/*!
-    @enum Apple USB Vendor ID
-    @discussion Apple's vendor ID, assigned by the USB-IF
-*/
-enum {
-	kAppleVendorID      = 0x05AC
+#define kUSBStandardVersion         kUSBHostDevicePropertyStandardVersion
+#define kUSBSpecReleaseNumber       kUSBStandardVersion
+#define kUSBDeviceContainerID       kUSBContainerID
+#define kUSBContainerID             kUSBHostDevicePropertyContainerID
+
+#if !__OPEN_SOURCE__ && TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#define kUSBProductString           kUSBHostDevicePropertyProductString
+#define kUSBVendorString            kUSBHostDevicePropertyVendorString
+#define kUSBSerialNumberString      kUSBHostDevicePropertySerialNumberString
+#else
+#if MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14
+#define kUSBProductString           "USB Product Name"
+#define kUSBVendorString            "USB Vendor Name"
+#define kUSBSerialNumberString      "USB Serial Number"
+#else
+#define kUSBProductString           kUSBHostDevicePropertyProductString
+#define kUSBVendorString            kUSBHostDevicePropertyVendorString
+#define kUSBSerialNumberString      kUSBHostDevicePropertySerialNumberString
+#endif /* MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_14 */
+#endif
+
+/*!
+   @enum Apple USB Vendor ID
+   @discussion Apple's vendor ID, assigned by the USB-IF
+ */
+enum
+{
+    kAppleVendorID = kIOUSBAppleVendorID
 };
-	
+
 #ifdef __cplusplus
-}       
+}
 #endif
 
 #endif

```