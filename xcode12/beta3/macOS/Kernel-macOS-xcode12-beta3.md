#Kernel.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityInternal.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityInternal.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityInternal.h	2020-06-29 19:05:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityInternal.h	2020-07-17 06:22:32.000000000 -0400
@@ -2887,7 +2887,7 @@
                #if __has_builtin(__is_target_environment)
                 #if __has_builtin(__is_target_variant_os)
                  #if __has_builtin(__is_target_variant_environment)
-                  #if (__is_target_arch(x86_64) && __is_target_vendor(apple) && __is_target_os(ios) && __is_target_environment(macabi))
+                  #if ((__is_target_arch(x86_64) || __is_target_arch(arm64) || __is_target_arch(arm64e)) && __is_target_vendor(apple) && __is_target_os(ios) && __is_target_environment(macabi))
                     #define __AVAILABILITY_INTERNAL__IPHONE_COMPAT_VERSION __attribute__((availability(ios,introduced=4.0)))
                     #define __AVAILABILITY_INTERNAL__IPHONE_COMPAT_VERSION_DEP__IPHONE_COMPAT_VERSION               __attribute__((availability(ios,unavailable)))
                     #define __AVAILABILITY_INTERNAL__IPHONE_COMPAT_VERSION_DEP__IPHONE_COMPAT_VERSION_MSG(_msg)     __attribute__((availability(ios,unavailable)))
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityVersions.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityVersions.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityVersions.h	2020-06-06 04:58:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityVersions.h	2020-07-17 02:24:54.000000000 -0400
@@ -57,6 +57,7 @@
 #define __MAC_10_15_1       101501
 #define __MAC_10_15_4       101504
 #define __MAC_10_16         101600
+#define __MAC_11_0          110000
 /* __MAC_NA is not defined to a value but is used as a token by macros to indicate that the API is unavailable */
 
 #define __IPHONE_2_0      20000
@@ -104,7 +105,7 @@
 #define __IPHONE_13_3    130300
 #define __IPHONE_13_4    130400
 #define __IPHONE_13_5    130500
-#define __IPHONE_13_5_2  130502
+#define __IPHONE_13_6    130600
 #define __IPHONE_14_0    140000
 /* __IPHONE_NA is not defined to a value but is used as a token by macros to indicate that the API is unavailable */
 
@@ -190,6 +191,7 @@
 #define MAC_OS_X_VERSION_10_15      101500
 #define MAC_OS_X_VERSION_10_15_1    101501
 #define MAC_OS_X_VERSION_10_16      101600
+#define MAC_OS_VERSION_11_0         110000
 
 #endif /* #if (!defined(_POSIX_C_SOURCE) && !defined(_XOPEN_SOURCE)) || defined(_DARWIN_C_SOURCE) */
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOBufferMemoryDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOBufferMemoryDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOBufferMemoryDescriptor.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOBufferMemoryDescriptor.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOBufferMemoryDescriptor.iig */
+/* iig(DriverKit-106) generated from IOBufferMemoryDescriptor.iig */
 
 /* IOBufferMemoryDescriptor.iig:1-40 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODMACommand.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODMACommand.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODMACommand.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODMACommand.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,369 @@
+/* iig(DriverKit-106) generated from IODMACommand.iig */
+
+/* IODMACommand.iig:1-73 */
+/*
+ * Copyright (c) 2020 Apple Inc. All rights reserved.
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
+#if !__IIG
+#include <IOKit/IODMACommand.h>
+#endif
+
+#ifndef _IOKIT_UIODMACOMMMAND_H
+#define _IOKIT_UIODMACOMMMAND_H
+
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */
+#include <DriverKit/IOService.h>  /* .iig include */
+
+// IODMACommand Create options
+enum {
+	kIODMACommandCreateNoOptions = 0,
+};
+
+// IODMACommand PrepareForDMA options
+enum {
+	kIODMACommandPrepareForDMANoOptions = 0,
+};
+
+// IODMACommand CompleteDMA options
+enum {
+	kIODMACommandCompleteDMANoOptions = 0,
+};
+
+// IODMACommand PerformOperation options
+enum {
+	kIODMACommandPerformOperationOptionRead  = 0x00000001,
+	kIODMACommandPerformOperationOptionWrite = 0x00000002,
+	kIODMACommandPerformOperationOptionZero  = 0x00000004,
+};
+
+// IODMACommandSpecification options
+enum {
+	kIODMACommandSpecificationNoOptions = 0,
+};
+
+struct IODMACommandSpecification {
+	uint64_t options;
+	uint64_t maxAddressBits;
+	uint64_t _resv[16];
+};
+
+/* source class IODMACommand IODMACommand.iig:74-188 */
+
+#if __DOCUMENTATION__
+#define KERNEL IIG_KERNEL
+
+/*!
+ * @class IODMACommand
+ *
+ * @abstract
+ * IODMACommand allows a mapping for DMA to be created from an IOMemoryDescriptor. 
+ *
+ * @discussion
+ * IODMACommand allows a mapping for DMA to be created from an IOMemoryDescriptor. 
+ * The IODMACommand instance represents the mapping and should be kept prepared for the
+ * duration of the I/O, and completed when the I/O is finished.
+ * IODMACommand does not perform bounce buffering but allows access to the mapping with
+ * the PerformOperation method so that data can moved into and out of the mapping, eg.
+ * to/from a driver allocated bounce buffer.
+ *
+*/
+
+class KERNEL IODMACommand : public OSObject
+{
+public:
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+    /*!
+     * @brief       Create an IODMACommand instance.
+	 * @param       device The device (typically an IOPCIDevice instance that will be
+	 *              generating the I/O.
+     * @param       options
+	 *              kIODMACommandCreateNoOptions No options needed
+     * @param       specification A caller initialized structure describing
+     *              the hardware's DMA capaibilities
+	 * @param       command Returned IODMACommand object with +1 retain count. 
+	 *              It should be retained until the map is no longer required.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	static kern_return_t
+	Create(
+		IOService * device,
+		uint64_t options,
+		const IODMACommandSpecification * specification,
+		IODMACommand ** command);
+
+    /*!
+     * @brief       Create a DMA mapping for memory.
+     * @param       options
+	 *              kIODMACommandPrepareForDMANoOptions No options needed.
+	 * @param       memory IOMemoryDescriptor for memory.
+	 * @param       offset Start offset of the DMA operation in the descriptor.
+	 * @param       length Pass zero to map the entire memory, or a value <= the length of the descriptor.
+	 * @param       flags Returned bit mask of flags 
+					kIOMemoryDirectionOut the memory is readable
+					kIOMemoryDirectionIn the memory is writable
+	 * @param       segmentsCount Returned count of segements returned in segments
+	 * @param       segments Returned DMA physical address and length segments covering the DMA
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	PrepareForDMA(
+		uint64_t options,
+		IOMemoryDescriptor * memory,
+		uint64_t offset,
+		uint64_t length,
+		uint64_t * flags,
+		uint32_t * segmentsCount,
+		IOAddressSegment segments[32]);
+
+    /*!
+     * @brief       Release a DMA mapping for memory.
+     * @param       options
+	 *              kIODMACommandCompleteDMANoOptions No options needed.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	CompleteDMA(
+		uint64_t options);
+
+    /*!
+     * @brief       Obtain the parameters of a DMA preparation.
+     * @param       offset Returned starting offset of the preparation.
+     * @param       length Returned length of the preparation.
+     * @param       memory Returned IOMemoryDescriptor of the preparation. This should be
+     *              released by the caller.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	GetPreparation(
+		uint64_t * offset,
+		uint64_t * length,
+		IOMemoryDescriptor ** memory);
+
+    /*!
+     * @brief       Perform CPU access to the DMA mapping.
+	 * @param       options Flags for the operation to be performed
+					kIODMACommandPerformOperationOptionRead read from the DMA mapping to
+					the memory specified with the data param
+					kIODMACommandPerformOperationOptionWrite write to the DMA mapping from
+					the memory specified with the data param
+					kIODMACommandPerformOperationOptionZero zero the DMA mapping
+     * @param       dmaOffset Offset into the DMA mapping for the operation to begin.
+     * @param       length Length of the operation.
+     * @param       dataffset Offset into the memory specified with the data param
+     * @param       data Callers buffer to read into or write from. Pass NULL when 
+     *              using kIODMACommandPerformOperationOptionZero.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+	virtual kern_return_t
+	PerformOperation(
+		uint64_t options,
+		uint64_t dmaOffset,
+		uint64_t length,
+		uint64_t dataOffset,
+		IOMemoryDescriptor * data);
+};
+
+#undef KERNEL
+#else /* __DOCUMENTATION__ */
+
+/* generated class IODMACommand IODMACommand.iig:74-188 */
+
+#define IODMACommand_Create_ID            0xf296a92bb435af2eULL
+#define IODMACommand_PrepareForDMA_ID            0xf88a8c08b75b1110ULL
+#define IODMACommand_CompleteDMA_ID            0xae15e446c7041259ULL
+#define IODMACommand_GetPreparation_ID            0xcb1908ddf3b73cdeULL
+#define IODMACommand_PerformOperation_ID            0xc41cd97d9b3042eeULL
+
+#define IODMACommand_Create_Args \
+        IOService * device, \
+        uint64_t options, \
+        const IODMACommandSpecification * specification, \
+        IODMACommand ** command
+
+#define IODMACommand_PrepareForDMA_Args \
+        uint64_t options, \
+        IOMemoryDescriptor * memory, \
+        uint64_t offset, \
+        uint64_t length, \
+        uint64_t * flags, \
+        uint32_t * segmentsCount, \
+        IOAddressSegment * segments
+
+#define IODMACommand_CompleteDMA_Args \
+        uint64_t options
+
+#define IODMACommand_GetPreparation_Args \
+        uint64_t * offset, \
+        uint64_t * length, \
+        IOMemoryDescriptor ** memory
+
+#define IODMACommand_PerformOperation_Args \
+        uint64_t options, \
+        uint64_t dmaOffset, \
+        uint64_t length, \
+        uint64_t dataOffset, \
+        IOMemoryDescriptor * data
+
+#define IODMACommand_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IODMACommand * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        IOService * device,\
+        uint64_t options,\
+        const IODMACommandSpecification * specification,\
+        IODMACommand ** command);\
+\
+    kern_return_t\
+    PrepareForDMA(\
+        uint64_t options,\
+        IOMemoryDescriptor * memory,\
+        uint64_t offset,\
+        uint64_t length,\
+        uint64_t * flags,\
+        uint32_t * segmentsCount,\
+        IOAddressSegment * segments,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CompleteDMA(\
+        uint64_t options,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetPreparation(\
+        uint64_t * offset,\
+        uint64_t * length,\
+        IOMemoryDescriptor ** memory,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    PerformOperation(\
+        uint64_t options,\
+        uint64_t dmaOffset,\
+        uint64_t length,\
+        uint64_t dataOffset,\
+        IOMemoryDescriptor * data,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+    typedef kern_return_t (*Create_Handler)(IODMACommand_Create_Args);\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        Create_Handler func);\
+\
+    typedef kern_return_t (*PrepareForDMA_Handler)(OSMetaClassBase * target, IODMACommand_PrepareForDMA_Args);\
+    static kern_return_t\
+    PrepareForDMA_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        PrepareForDMA_Handler func);\
+\
+    typedef kern_return_t (*CompleteDMA_Handler)(OSMetaClassBase * target, IODMACommand_CompleteDMA_Args);\
+    static kern_return_t\
+    CompleteDMA_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        CompleteDMA_Handler func);\
+\
+    typedef kern_return_t (*GetPreparation_Handler)(OSMetaClassBase * target, IODMACommand_GetPreparation_Args);\
+    static kern_return_t\
+    GetPreparation_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        GetPreparation_Handler func);\
+\
+    typedef kern_return_t (*PerformOperation_Handler)(OSMetaClassBase * target, IODMACommand_PerformOperation_Args);\
+    static kern_return_t\
+    PerformOperation_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        PerformOperation_Handler func);\
+\
+
+
+#define IODMACommand_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IODMACommand_Create_Args);\
+\
+    kern_return_t\
+    PrepareForDMA_Impl(IODMACommand_PrepareForDMA_Args);\
+\
+    kern_return_t\
+    CompleteDMA_Impl(IODMACommand_CompleteDMA_Args);\
+\
+    kern_return_t\
+    GetPreparation_Impl(IODMACommand_GetPreparation_Args);\
+\
+    kern_return_t\
+    PerformOperation_Impl(IODMACommand_PerformOperation_Args);\
+\
+
+
+#define IODMACommand_VirtualMethods \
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
+
+
+#endif /* !__DOCUMENTATION__ */
+
+/* IODMACommand.iig:190- */
+
+#endif /* ! _IOKIT_UIODMACOMMMAND_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODataQueueDispatchSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODataQueueDispatchSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODataQueueDispatchSource.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODataQueueDispatchSource.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IODataQueueDispatchSource.iig */
+/* iig(DriverKit-106) generated from IODataQueueDispatchSource.iig */
 
 /* IODataQueueDispatchSource.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODispatchQueue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODispatchQueue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODispatchQueue.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODispatchQueue.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IODispatchQueue.iig */
+/* iig(DriverKit-106) generated from IODispatchQueue.iig */
 
 /* IODispatchQueue.iig:1-41 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODispatchSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODispatchSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODispatchSource.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IODispatchSource.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IODispatchSource.iig */
+/* iig(DriverKit-106) generated from IODispatchSource.iig */
 
 /* IODispatchSource.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOInterruptDispatchSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOInterruptDispatchSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOInterruptDispatchSource.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOInterruptDispatchSource.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,6 +1,6 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOInterruptDispatchSource.iig */
+/* iig(DriverKit-106) generated from IOInterruptDispatchSource.iig */
 
-/* IOInterruptDispatchSource.iig:1-39 */
+/* IOInterruptDispatchSource.iig:1-44 */
 /*
  * Copyright (c) 2019-2019 Apple Inc. All rights reserved.
  *
@@ -40,7 +40,12 @@
 	uint64_t count;
 };
 
-/* source class IOInterruptDispatchSource IOInterruptDispatchSource.iig:40-115 */
+enum {
+	kIOInterruptDispatchSourceTypeEdge  = 0x00000000,
+	kIOInterruptDispatchSourceTypeLevel = 0x00000001
+};
+
+/* source class IOInterruptDispatchSource IOInterruptDispatchSource.iig:45-136 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -75,6 +80,22 @@
 	    IODispatchQueue * queue,
 	    IOInterruptDispatchSource ** source) LOCAL;
 
+    /*!
+     * @brief       Returns the type of interrupt used for a device supplying hardware interrupts, by index from an IOService provider.
+     * @param       provider The IOService object representing the HW device producing the interrupt.
+     * @param       index Index for the interrupt.
+     * @param 		interruptType The interrupt type for the interrupt source will be stored here.
+     *              kIOInterruptTypeEdge will be returned for edge-trigggered sources.
+     *              kIOInterruptTypeLevel will be returned for level-trigggered sources.
+     *              Other flags may be returned depending on the provider, for example PCI flags for messaged interrupts.
+     * @return      kIOReturnSuccess on success. See IOReturn.h for error codes.
+     */
+
+	static kern_return_t
+	GetInterruptType(IOService * provider,
+	    uint32_t index,
+	    uint64_t * interruptType);
+
 	virtual bool
 	init() override;
 
@@ -126,9 +147,10 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOInterruptDispatchSource IOInterruptDispatchSource.iig:40-115 */
+/* generated class IOInterruptDispatchSource IOInterruptDispatchSource.iig:45-136 */
 
 #define IOInterruptDispatchSource_Create_ID            0xb6a948b1585fc259ULL
+#define IOInterruptDispatchSource_GetInterruptType_ID            0x846d2df6b6bef33bULL
 #define IOInterruptDispatchSource_SetHandler_ID            0xfcc79b0928501bb1ULL
 #define IOInterruptDispatchSource_InterruptOccurred_ID            0xce0513291cfa1ee1ULL
 
@@ -138,6 +160,11 @@
         IODispatchQueue * queue, \
         IOInterruptDispatchSource ** source
 
+#define IOInterruptDispatchSource_GetInterruptType_Args \
+        IOService * provider, \
+        uint32_t index, \
+        uint64_t * interruptType
+
 #define IOInterruptDispatchSource_SetHandler_Args \
         OSAction * action
 
@@ -174,6 +201,12 @@
         IODispatchQueue * queue,\
         IOInterruptDispatchSource ** source);\
 \
+    static kern_return_t\
+    GetInterruptType(\
+        IOService * provider,\
+        uint32_t index,\
+        uint64_t * interruptType);\
+\
     kern_return_t\
     SetHandler(\
         OSAction * action,\
@@ -218,6 +251,11 @@
     Create_Invoke(const IORPC rpc,\
         Create_Handler func);\
 \
+    typedef kern_return_t (*GetInterruptType_Handler)(IOInterruptDispatchSource_GetInterruptType_Args);\
+    static kern_return_t\
+    GetInterruptType_Invoke(const IORPC rpc,\
+        GetInterruptType_Handler func);\
+\
     typedef kern_return_t (*SetHandler_Handler)(OSMetaClassBase * target, IOInterruptDispatchSource_SetHandler_Args);\
     static kern_return_t\
     SetHandler_Invoke(const IORPC rpc,\
@@ -246,6 +284,9 @@
     static kern_return_t\
     Create_Impl(IOInterruptDispatchSource_Create_Args);\
 \
+    static kern_return_t\
+    GetInterruptType_Impl(IOInterruptDispatchSource_GetInterruptType_Args);\
+\
 
 
 #define IOInterruptDispatchSource_VirtualMethods \
@@ -291,6 +332,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOInterruptDispatchSource.iig:117- */
+/* IOInterruptDispatchSource.iig:138- */
 
 #endif /* ! _IOKIT_UIOINTERRUPTDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOMemoryDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOMemoryDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOMemoryDescriptor.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOMemoryDescriptor.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOMemoryDescriptor.iig */
+/* iig(DriverKit-106) generated from IOMemoryDescriptor.iig */
 
 /* IOMemoryDescriptor.iig:1-71 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOMemoryMap.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOMemoryMap.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOMemoryMap.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOMemoryMap.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOMemoryMap.iig */
+/* iig(DriverKit-106) generated from IOMemoryMap.iig */
 
 /* IOMemoryMap.iig:1-46 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOService.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOService.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOService.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOService.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOService.iig */
+/* iig(DriverKit-106) generated from IOService.iig */
 
 /* IOService.iig:1-60 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOServiceNotificationDispatchSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOServiceNotificationDispatchSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOServiceNotificationDispatchSource.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOServiceNotificationDispatchSource.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOServiceNotificationDispatchSource.iig */
+/* iig(DriverKit-106) generated from IOServiceNotificationDispatchSource.iig */
 
 /* IOServiceNotificationDispatchSource.iig:1-45 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOTypes.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOTypes.h	2020-07-17 02:24:42.000000000 -0400
@@ -43,7 +43,11 @@
 
 #ifndef NULL
 #if defined (__cplusplus)
+#if __cplusplus >= 201103L && (defined(__arm__) || defined(__arm64__))
+#define NULL nullptr
+#else
 #define NULL    0
+#endif
 #else
 #define NULL ((void *)0)
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOUserClient.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOUserClient.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOUserClient.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOUserClient.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserClient.iig */
+/* iig(DriverKit-106) generated from IOUserClient.iig */
 
 /* IOUserClient.iig:1-154 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOUserServer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOUserServer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOUserServer.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/IOUserServer.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserServer.iig */
+/* iig(DriverKit-106) generated from IOUserServer.iig */
 
 /* IOUserServer.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/OSAction.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/OSAction.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/OSAction.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/OSAction.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSAction.iig */
+/* iig(DriverKit-106) generated from OSAction.iig */
 
 /* OSAction.iig:1-38 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/OSObject.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/OSObject.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/OSObject.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/DriverKit/OSObject.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSObject.iig */
+/* iig(DriverKit-106) generated from OSObject.iig */
 
 /* OSObject.iig:1-145 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDevice.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDevice.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDDevice.iig */
+/* iig(DriverKit-106) generated from IOHIDDevice.iig */
 
 /* IOHIDDevice.iig:1-44 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDeviceTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDeviceTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDeviceTypes.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDeviceTypes.h	2020-07-17 02:24:42.000000000 -0400
@@ -218,6 +218,10 @@
  *
  * @field kIOHIDValueOptionsFlagRelativeSimple
  * Compares against previous value
+ *
+ * @field kIOHIDValueOptionsUpdateElementValues
+ * Generates a get report before reading the element value when getting an element.
+ * Generates a set report with the passed value, even if it did not change, to the device when setting a value.
  */
 enum {
     kIOHIDValueOptionsFlagRelativeSimple    = (1<<0),
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDigitizerCollection.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDigitizerCollection.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDigitizerCollection.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDDigitizerCollection.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDDigitizerCollection.iig */
+/* iig(DriverKit-106) generated from IOHIDDigitizerCollection.iig */
 
 /* IOHIDDigitizerCollection.iig:1-44 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDElement.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDElement.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDElement.h	2020-06-07 23:28:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDElement.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDElement.iig */
+/* iig(DriverKit-106) generated from IOHIDElement.iig */
 
 /* IOHIDElement.iig:1-39 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDEventService.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDEventService.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDEventService.h	2020-06-07 23:28:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDEventService.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDEventService.iig */
+/* iig(DriverKit-106) generated from IOHIDEventService.iig */
 
 /* IOHIDEventService.iig:1-47 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDInterface.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDInterface.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDInterface.h	2020-06-07 23:51:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDInterface.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDInterface.iig */
+/* iig(DriverKit-106) generated from IOHIDInterface.iig */
 
 /* IOHIDInterface.iig:1-46 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDUsageTables.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDUsageTables.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDUsageTables.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOHIDUsageTables.h	2020-07-17 06:25:28.000000000 -0400
@@ -72,7 +72,9 @@
     /* ReservedPointofSalepages 0x8F */
     kHIDPage_CameraControl          = 0x90,    /* USB Device Class Definition for Image Class Devices */
     kHIDPage_Arcade                 = 0x91,    /* OAAF Definitions for arcade and coinop related Devices */
-    /* Reserved 0x92 - 0xFEFF */
+    /* Reserved 0x92 - 0xF1CF */
+    kHIDPage_FIDO                   = 0xF1D0,
+    /* Reserved 0xF1D1 - 0xFEFF */
     /* VendorDefined 0xFF00 - 0xFFFF */
     kHIDPage_VendorDefinedStart     = 0xFF00
 };
@@ -151,7 +153,6 @@
     kHIDUsage_GD_SFShiftLockIndicator = 0x99,   /* Dynamic Value */
     kHIDUsage_GD_SystemDismissNotification = 0x9A, /* One-Shot Control */
     kHIDUsage_GD_DoNotDisturb  = 0x9B,          /* On/Off Control */
-    kHIDUsage_GD_DoNotDisburb  = kHIDUsage_GD_DoNotDisturb, /* DO NOT USE, TEMPORARY VALUE */
     /* 0x9C - 0xFFFF Reserved */
     kHIDUsage_GD_Reserved = 0xFFFF
 };
@@ -2594,4 +2595,15 @@
     kHIDUsage_CC_Shutter = 0x21,        /* One-Shot Control */
 };
 
+/* Fast IDentify Online (FIDO) Alliance Page (0xF1D0) */
+enum
+{
+    kHIDUsage_FIDO_Undefined    = 0x00,  /* FIDO Undefined Usage */
+    kHIDUsage_FIDO_U2FDevice    = 0x01,  /* CA - U2F Authenticator Device */
+    /* Reserved 0x02 - 0x1F */
+    kHIDUsage_FIDO_InputData    = 0x20,  /* DV - Input Report Data */
+    kHIDUsage_FIDO_OutputData   = 0x21,  /* DV - Output Report Data */
+    /* Reserved 0x22 - 0xFFFF */
+};
+
 #endif /* _IOHIDUSAGETABLES_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDDevice.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDDevice.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserHIDDevice.iig */
+/* iig(DriverKit-106) generated from IOUserHIDDevice.iig */
 
 /* IOUserHIDDevice.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDEventDriver.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDEventDriver.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDEventDriver.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDEventDriver.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserHIDEventDriver.iig */
+/* iig(DriverKit-106) generated from IOUserHIDEventDriver.iig */
 
 /* IOUserHIDEventDriver.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDEventService.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDEventService.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDEventService.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserHIDEventService.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserHIDEventService.iig */
+/* iig(DriverKit-106) generated from IOUserHIDEventService.iig */
 
 /* IOUserHIDEventService.iig:1-38 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserUSBHostHIDDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserUSBHostHIDDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserUSBHostHIDDevice.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/HIDDriverKit/IOUserUSBHostHIDDevice.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserUSBHostHIDDevice.iig */
+/* iig(DriverKit-106) generated from IOUserUSBHostHIDDevice.iig */
 
 /* IOUserUSBHostHIDDevice.iig:1-41 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IODMACommand.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IODMACommand.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IODMACommand.h	2020-06-13 21:16:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IODMACommand.h	2020-07-17 02:24:42.000000000 -0400
@@ -30,6 +30,7 @@
 
 #include <IOKit/IOCommand.h>
 #include <IOKit/IOMemoryDescriptor.h>
+#include <DriverKit/IODMACommand.h>
 class IOMapper;
 class IOBufferMemoryDescriptor;
 
@@ -61,7 +62,7 @@
 
 class IODMACommand : public IOCommand
 {
-	OSDeclareDefaultStructors(IODMACommand);
+	OSDeclareDefaultStructorsWithDispatch(IODMACommand);
 
 	friend class IODMAEventSource;
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IODeviceTreeSupport.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IODeviceTreeSupport.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IODeviceTreeSupport.h	2020-06-13 21:17:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IODeviceTreeSupport.h	2020-07-17 02:24:42.000000000 -0400
@@ -77,8 +77,13 @@
 OSCollectionIterator * IODTFindMatchingEntries( IORegistryEntry * from,
     IOOptionBits options, const char * keys );
 
+#if !defined(__arm64__)
 typedef SInt32 (*IODTCompareAddressCellFunc)
 (UInt32 cellCount, UInt32 left[], UInt32 right[]);
+#else
+typedef SInt64 (*IODTCompareAddressCellFunc)
+(UInt32 cellCount, UInt32 left[], UInt32 right[]);
+#endif
 
 typedef void (*IODTNVLocationFunc)
 (IORegistryEntry * entry,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOMemoryDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOMemoryDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOMemoryDescriptor.h	2020-06-13 21:16:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOMemoryDescriptor.h	2020-07-17 06:24:25.000000000 -0400
@@ -39,6 +39,7 @@
 
 #include <mach/memory_object_types.h>
 
+class IOMemoryDescriptor;
 class IOMemoryMap;
 class IOMapper;
 class IOService;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IONVRAM.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IONVRAM.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IONVRAM.h	2020-06-13 21:16:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IONVRAM.h	2020-07-17 06:24:25.000000000 -0400
@@ -43,7 +43,7 @@
 #define kIODTNVRAMXPRAMPartitionName    "APL,MacOS75"
 #define kIODTNVRAMPanicInfoPartitonName "APL,OSXPanic"
 #define kIODTNVRAMFreePartitionName     "wwwwwwwwwwww"
-#define kIODTNVRAMSystemPartitionName   "system"
+#define kIODTNVRAMSystemPartitionName   "secure"
 
 #define MIN_SYNC_NOW_INTERVAL 15*60 /* Minimum 15 Minutes interval mandated */
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOService.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOService.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOService.h	2020-06-13 21:16:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOService.h	2020-07-17 06:24:25.000000000 -0400
@@ -137,7 +137,6 @@
 extern const OSSymbol *     gIOUserServerClassKey;
 extern const OSSymbol *     gIOUserServerNameKey;
 extern const OSSymbol *     gIOUserServerTagKey;
-extern const OSSymbol *     gIOUserServerCDHashKey;
 extern const OSSymbol *     gIOUserUserClientKey;
 
 extern const OSSymbol *     gIOKitDebugKey;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOTypes.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOTypes.h	2020-07-17 02:24:42.000000000 -0400
@@ -43,7 +43,11 @@
 
 #ifndef NULL
 #if defined (__cplusplus)
+#if __cplusplus >= 201103L && (defined(__arm__) || defined(__arm64__))
+#define NULL nullptr
+#else
 #define NULL    0
+#endif
 #else
 #define NULL ((void *)0)
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/audio/IOAudioEngine.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/audio/IOAudioEngine.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/audio/IOAudioEngine.h	2020-06-13 20:46:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/audio/IOAudioEngine.h	2020-07-17 06:24:26.000000000 -0400
@@ -913,6 +913,21 @@
 
 	static void setCommandGateUsage(IOAudioEngine *engine, bool increment ) AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_10;		// <rdar://8518215>
 
+#if TARGET_OS_OSX && TARGET_CPU_ARM64
+    /*!
+     * @function driverDesiresHiResSampleIntervals
+     * @abstract Queries a subclassing driver to determine whether that driver desires IOAudioEngine to use Hi Resolution sample intervals from the HAL .
+     * @discussion  (see useHiResSampleInterval and calculateSampleTimeoutHiRes for a discussion of these Hi Resolution sample intervals)
+     * this is a new, pure virtual method which only exists on ARM platforms and which therefore breaks binary compatibility if this is compiled
+     * on Intel platforms. That is intentional, and that is why it does not use a padding slot.
+     * A driver subclass which runs on ARM must implement this method
+     *      • the driver subclass should return TRUE if it would like the IOAudioEngine to call useHiResSampleInterval(), thus telling the HAL to use fixed point sample intervals
+     *      • the driver subclass should return FALSE if it would like the IOAudioEngine to use the integer sample intervals (which means more error on ARM machines)
+     * The driver subclass need not call useHiResSampleInterval() itself, although it may do so if desired
+     * Because this call does not exist on x86 architectures, a driver which desires to use the fixed point sample intervals on those platforms must call useHiResSampleInterval()
+     */
+    virtual bool    driverDesiresHiResSampleIntervals(void) = 0;
+#endif
 };
 
 #endif /* _IOKIT_IOAUDIOENGINE_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2020-06-13 20:56:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2020-07-17 02:24:42.000000000 -0400
@@ -34,7 +34,7 @@
 #include <IOKit/graphics/IOFramebufferShared.h>
 
 
-#define IOFRAMEBUFFER_REV           7
+#define IOFRAMEBUFFER_REV           8
 
 
 class IOFramebuffer;
@@ -562,6 +562,8 @@
     IOReturn deliverFramebufferNotification(
                     IOIndex event, void * info = 0 );
 
+    static void handleVBL(IOFramebuffer * inst, void * unused);
+
 #ifdef IOFRAMEBUFFER_PRIVATE
 #include <IOKit/graphics/IOFramebufferPrivate.h>
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDDeviceTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDDeviceTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDDeviceTypes.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDDeviceTypes.h	2020-07-17 02:24:42.000000000 -0400
@@ -218,6 +218,10 @@
  *
  * @field kIOHIDValueOptionsFlagRelativeSimple
  * Compares against previous value
+ *
+ * @field kIOHIDValueOptionsUpdateElementValues
+ * Generates a get report before reading the element value when getting an element.
+ * Generates a set report with the passed value, even if it did not change, to the device when setting a value.
  */
 enum {
     kIOHIDValueOptionsFlagRelativeSimple    = (1<<0),
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDElement.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDElement.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDElement.h	2020-06-13 21:04:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDElement.h	2020-07-17 06:24:27.000000000 -0400
@@ -95,7 +95,8 @@
     OSMetaClassDeclareReservedUsed(IOHIDElement,  7);
     virtual IOFixed                         getScaledFixedValue(IOHIDValueScaleType type, IOOptionBits options)  = 0;
 
-    OSMetaClassDeclareReservedUnused(IOHIDElement,  8);
+    OSMetaClassDeclareReservedUsed(IOHIDElement,  8);
+    virtual void                            setValue(UInt32 value, IOOptionBits options) = 0;
     OSMetaClassDeclareReservedUnused(IOHIDElement,  9);
     OSMetaClassDeclareReservedUnused(IOHIDElement, 10);
     OSMetaClassDeclareReservedUnused(IOHIDElement, 11);
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDUsageTables.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDUsageTables.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDUsageTables.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDUsageTables.h	2020-07-17 06:25:28.000000000 -0400
@@ -72,7 +72,9 @@
     /* ReservedPointofSalepages 0x8F */
     kHIDPage_CameraControl          = 0x90,    /* USB Device Class Definition for Image Class Devices */
     kHIDPage_Arcade                 = 0x91,    /* OAAF Definitions for arcade and coinop related Devices */
-    /* Reserved 0x92 - 0xFEFF */
+    /* Reserved 0x92 - 0xF1CF */
+    kHIDPage_FIDO                   = 0xF1D0,
+    /* Reserved 0xF1D1 - 0xFEFF */
     /* VendorDefined 0xFF00 - 0xFFFF */
     kHIDPage_VendorDefinedStart     = 0xFF00
 };
@@ -151,7 +153,6 @@
     kHIDUsage_GD_SFShiftLockIndicator = 0x99,   /* Dynamic Value */
     kHIDUsage_GD_SystemDismissNotification = 0x9A, /* One-Shot Control */
     kHIDUsage_GD_DoNotDisturb  = 0x9B,          /* On/Off Control */
-    kHIDUsage_GD_DoNotDisburb  = kHIDUsage_GD_DoNotDisturb, /* DO NOT USE, TEMPORARY VALUE */
     /* 0x9C - 0xFFFF Reserved */
     kHIDUsage_GD_Reserved = 0xFFFF
 };
@@ -2594,4 +2595,15 @@
     kHIDUsage_CC_Shutter = 0x21,        /* One-Shot Control */
 };
 
+/* Fast IDentify Online (FIDO) Alliance Page (0xF1D0) */
+enum
+{
+    kHIDUsage_FIDO_Undefined    = 0x00,  /* FIDO Undefined Usage */
+    kHIDUsage_FIDO_U2FDevice    = 0x01,  /* CA - U2F Authenticator Device */
+    /* Reserved 0x02 - 0x1F */
+    kHIDUsage_FIDO_InputData    = 0x20,  /* DV - Input Report Data */
+    kHIDUsage_FIDO_OutputData   = 0x21,  /* DV - Output Report Data */
+    /* Reserved 0x22 - 0xFFFF */
+};
+
 #endif /* _IOHIDUSAGETABLES_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventDriver.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventDriver.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventDriver.h	2020-06-13 21:04:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventDriver.h	2020-07-17 06:24:27.000000000 -0400
@@ -201,6 +201,7 @@
             OSArray *           phaseElements;
             IOHIDElement *      longPress;
             IOOptionBits        phaseFlags;
+            IOOptionBits        prevPhaseFlags;
         } phase;
 
         UInt64  lastReportTime;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDUsageTables.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDUsageTables.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDUsageTables.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDUsageTables.h	2020-07-17 06:25:28.000000000 -0400
@@ -72,7 +72,9 @@
     /* ReservedPointofSalepages 0x8F */
     kHIDPage_CameraControl          = 0x90,    /* USB Device Class Definition for Image Class Devices */
     kHIDPage_Arcade                 = 0x91,    /* OAAF Definitions for arcade and coinop related Devices */
-    /* Reserved 0x92 - 0xFEFF */
+    /* Reserved 0x92 - 0xF1CF */
+    kHIDPage_FIDO                   = 0xF1D0,
+    /* Reserved 0xF1D1 - 0xFEFF */
     /* VendorDefined 0xFF00 - 0xFFFF */
     kHIDPage_VendorDefinedStart     = 0xFF00
 };
@@ -151,7 +153,6 @@
     kHIDUsage_GD_SFShiftLockIndicator = 0x99,   /* Dynamic Value */
     kHIDUsage_GD_SystemDismissNotification = 0x9A, /* One-Shot Control */
     kHIDUsage_GD_DoNotDisturb  = 0x9B,          /* On/Off Control */
-    kHIDUsage_GD_DoNotDisburb  = kHIDUsage_GD_DoNotDisturb, /* DO NOT USE, TEMPORARY VALUE */
     /* 0x9C - 0xFFFF Reserved */
     kHIDUsage_GD_Reserved = 0xFFFF
 };
@@ -2594,4 +2595,15 @@
     kHIDUsage_CC_Shutter = 0x21,        /* One-Shot Control */
 };
 
+/* Fast IDentify Online (FIDO) Alliance Page (0xF1D0) */
+enum
+{
+    kHIDUsage_FIDO_Undefined    = 0x00,  /* FIDO Undefined Usage */
+    kHIDUsage_FIDO_U2FDevice    = 0x01,  /* CA - U2F Authenticator Device */
+    /* Reserved 0x02 - 0x1F */
+    kHIDUsage_FIDO_InputData    = 0x20,  /* DV - Input Report Data */
+    kHIDUsage_FIDO_OutputData   = 0x21,  /* DV - Output Report Data */
+    /* Reserved 0x22 - 0xFFFF */
+};
+
 #endif /* _IOHIDUSAGETABLES_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOAGPDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOAGPDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOAGPDevice.h	2020-06-13 20:52:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOAGPDevice.h	2020-07-17 06:24:25.000000000 -0400
@@ -103,7 +103,8 @@
     @discussion The discovery of an AGP master device by the PCI bus family results in an instance of the IOAGPDevice being created and published. It provides services specific to AGP, in addition to the PCI services supplied by its superclass IOPCIDevice.
 */
 
-class IOAGPDevice : public IOPCIDevice
+__exported_push
+class __kpi_deprecated("Use PCIDriverKit") IOAGPDevice : public IOPCIDevice
 {
     OSDeclareDefaultStructors(IOAGPDevice)
 
@@ -218,5 +219,6 @@
     OSMetaClassDeclareReservedUnused(IOAGPDevice, 15);
     OSMetaClassDeclareReservedUnused(IOAGPDevice, 16);
 };
+__exported_pop
 
 #endif /* ! _IOKIT_IOAGPDEVICE_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h	2020-06-13 20:52:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h	2020-07-17 06:24:25.000000000 -0400
@@ -54,7 +54,8 @@
     @abstract   Base class for all PCI bridge drivers.
 */
 
-class IOPCIBridge : public IOService
+__exported_push
+class __kpi_deprecated("Use PCIDriverKit") IOPCIBridge : public IOService
 {
     friend class IOPCIDevice;
     friend class IOPCI2PCIBridge;
@@ -320,7 +321,7 @@
 
 /* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
 
-class IOPCI2PCIBridge : public IOPCIBridge
+class __kpi_deprecated("Use PCIDriverKit") IOPCI2PCIBridge : public IOPCIBridge
 {
     friend class IOPCIEventSource;
     friend class IOPCIDevice;
@@ -461,6 +462,7 @@
                              int                      count );
 	void timerProbe(IOTimerEventSource * es);
 };
+__exported_pop
 
 #define kIOPCI2PCIBridgeName	"IOPP"
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIDevice.h	2020-06-13 20:52:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIDevice.h	2020-07-17 06:24:25.000000000 -0400
@@ -264,7 +264,8 @@
     uint32_t      data[5];
 };
 
-class IOPCIEventSource : public IOEventSource
+__exported_push
+class __kpi_deprecated("Use PCIDriverKit") IOPCIEventSource : public IOEventSource
 {
     friend class IOPCIBridge;
     friend class IOPCI2PCIBridge;
@@ -291,6 +292,7 @@
     virtual void free( void ) APPLE_KEXT_OVERRIDE;
     virtual bool checkForWork( void ) APPLE_KEXT_OVERRIDE;
 };
+__exported_pop
 
 
 typedef IOReturn (*IOPCIDeviceConfigHandler)(void * ref,
@@ -358,7 +360,8 @@
 
 */
 
-class IOPCIDevice : public IOService
+__exported_push
+class __kpi_deprecated("Use PCIDriverKit") IOPCIDevice : public IOService
 {
 #if TARGET_OS_OSX
     OSDeclareDefaultStructorsWithDispatch(IOPCIDevice)
@@ -800,6 +803,7 @@
 
     void copyAERErrorDescriptionForBit(bool correctable, uint32_t bit, char * string, size_t maxLength);
 };
+__exported_pop
 
 #endif /* defined(KERNEL) */
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/platform/AppleGPIOICController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/platform/AppleGPIOICController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/platform/AppleGPIOICController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/platform/AppleGPIOICController.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,248 @@
+#ifndef _OPEN_SOURCE_
+
+/*
+ * Copyright (c) 2019 Apple Inc. All rights reserved.
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * The contents of this file constitute Original Code as defined in and
+ * are subject to the Apple Public Source License Version 1.1 (the
+ * "License").  You may not use this file except in compliance with the
+ * License.  Please obtain a copy of the License at
+ * http://www.apple.com/publicsource and read it before using this file.
+ *
+ * This Original Code and all software distributed under the License are
+ * distributed on an "AS IS" basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE OR NON-INFRINGEMENT.  Please see the
+ * License for the specific language governing rights and limitations
+ * under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef _IOKIT_APPLEARMGPIO_H
+#define _IOKIT_APPLEARMGPIO_H
+
+#include <IOKit/IOInterrupts.h>
+#include <IOKit/IOInterruptController.h>
+#include <IOKit/platform/AppleARMFunction.h>
+#include <IOKit/IOPlatformExpert.h>
+#include <IOKit/pwr_mgt/IOPMPrivate.h>
+#include <IOKit/pwr_mgt/RootDomain.h>
+#include <IOKit/assert.h>
+#include <string.h>
+
+#define kAppleARMFunctionGPIcSignature		(0x47504963)
+
+#define kFSELFuncIn				(0x0)
+#define kFSELFuncOut				(0x1)
+#define kFSELFuncPri				(0x2)
+#define kFSELFuncAlt0				(0x2)
+#define kFSELFuncAlt				(0x3)
+#define kFSELFuncAlt1				(0x3)
+#define kFSELFuncAlt2				(0x4)
+#define kFSELFuncDisable			(0x5)
+#define kFSELFuncLock				(0xA)
+#define kFSELFuncODOutLow			(0xC)
+#define kFSELFuncODOutHigh			(0xD)
+#define kFSELFuncOutLow				(0xE)
+#define kFSELFuncOutHigh			(0xF)
+
+// Vector-info in device tree
+// 4 bytes followed by vector number:
+// ggxxxxxxxt
+//	gg: interrupt group
+//	 t: interrupt type info
+//
+#define kVectorInfo_IntGrp_Mask			(0xFF)
+#define kVectorInfo_IntGrp_Shift		(24)
+#define kVectorInfo_Type_Mask			(1)
+#define kVectorInfo_Type_AnyEdge_Shift		(2)
+#define kVectorInfo_Type_LevelType_Shift	(1)
+#define kVectorInfo_Type_EdgeType_Shift		(1)
+#define kVectorInfo_Type_EdgeLevel_Shift	(0)
+
+#define MAX_UINT32				(0xFFFFFFFF)
+#define ROLE_SIZE				(4)
+
+class AppleGPIOICController;
+
+typedef struct {
+	uint32_t	gpioIndex;
+	uint8_t		gpioDirection;
+	uint8_t		gpioPolarity;
+	uint8_t		gpioDefault;
+	uint8_t		gpioAltFunction;
+	uint32_t	gpioRole;
+} AppleGPIOData;
+
+class AppleGPIODevice : public OSObject
+{
+	OSDeclareDefaultStructors(AppleGPIODevice);
+	friend class AppleGPIOICController;
+
+	public:
+		virtual void		setGPIODirection(uint32_t gpioDirection);
+		virtual void		setGPIOData(uint32_t gpioData);
+		virtual uint32_t	getGPIOData(void);
+		virtual uint32_t	readGPIOState(void);
+		virtual void		setGPIOCFG(uint32_t gpioCFG);
+		virtual bool		lockGPIO(void);
+		void			setGPIODefault(void);
+
+	protected:
+		void 			initWithParams(AppleGPIOICController *controller, const AppleGPIOData *edtData);
+
+	private:
+		AppleGPIOData		_gpioData;
+		AppleGPIOICController	*_controller;
+		uint32_t		_index;
+};
+
+class AppleGPIOICController : public IOInterruptController
+{
+	OSDeclareAbstractStructors(AppleGPIOICController);
+	friend class AppleARMGPIOFunction;
+	friend class AppleARMGPICFunction;
+	friend class AppleGPIODevice;
+
+public:
+	virtual bool			start(IOService *provider);
+	virtual IOReturn		callPlatformFunction(const OSSymbol *functionName,
+								bool waitForFunction,
+								void *param1, void *param2,
+								void *param3, void *param4) APPLE_KEXT_OVERRIDE;
+
+	virtual AppleGPIODevice		*getGPIODeviceWithName(IOService *nub, const char *name);
+	virtual AppleGPIODevice		*getGPIODeviceWithName(IOService *nub, OSString *name);
+	
+protected:
+	virtual uint32_t		initPinsAndGroups(uint32_t numPins, uint32_t numIntGroups) = 0;
+	virtual void			startDone(IOService *provider);
+
+	virtual IOReturn		getInterruptType(IOService *nub, int source, int *interruptType) APPLE_KEXT_OVERRIDE;
+	virtual IOInterruptAction	getInterruptHandlerAddress(void) APPLE_KEXT_OVERRIDE;
+	virtual IOReturn		handleInterrupt(void *refCon, IOService *nub, int source) = 0;
+	virtual bool			vectorCanBeShared(IOInterruptVectorNumber vectorNumber, IOInterruptVector *vector) APPLE_KEXT_OVERRIDE;
+	virtual void			initVector(IOInterruptVectorNumber vectorNumber, IOInterruptVector *vector) = 0;
+	virtual void			disableVectorHard(IOInterruptVectorNumber vectorNumber, IOInterruptVector *vector) = 0;
+	virtual void			enableVector(IOInterruptVectorNumber vectorNumber, IOInterruptVector *vector) = 0;
+
+	static OSDictionary		*matchingDictionaryWithRole(uint32_t role);
+
+	virtual void			setGPIODirection(uint32_t gpioIndex, uint32_t gpioDirection) = 0;
+	virtual void			setGPIOData(uint32_t gpioIndex, uint32_t gpioData) = 0;
+	virtual uint32_t		getGPIOData(uint32_t gpioIndex) = 0;
+	virtual uint32_t		readGPIOState(uint32_t gpioIndex) = 0;
+	virtual void 			setGPIOCFG(uint32_t gpioIndex, uint32_t gpioData) = 0;
+	virtual bool			lockGPIO(uint32_t gpioIndex){ return false; };
+
+	IOLogicalAddress		_gpioicBaseAddress;
+	IOMemoryMap			*_gpioicMemoryMap;
+
+	OSSymbol			*_interruptControllerName;
+	IOSimpleLock			*_gpioicLock;
+
+	uint32_t			*_cfgs;
+	uint32_t			_numPins;
+	uint32_t			_numIntGroups;
+	uint32_t			_numVectors;
+	uint32_t			_numGCBs;
+	uint32_t			_numPinsPerGCB;
+	uint32_t			_wakeNoInterruptGroup;
+	uint32_t			_numSupportedIntGroups;
+	uint32_t			*_supportedIntGroups;
+	bool				*_isWakeupIntGroup;
+
+	uint32_t			*_irqCount;
+	uint32_t			*_activeirqs;
+	bool				_stormDebug;
+
+	// Don't restore state on PlatformActiveAction (e.g. owned by always-on domain)
+	bool				_noResumeRestore;
+
+	uint32_t			**_intStatus;
+
+	uint32_t			_nplInputEnable;
+
+	OSString 			*_role;
+	uint32_t			_role4cc;
+
+	struct wake_event_info {
+		uint8_t group;
+		uint8_t source;
+	};
+	struct wake_event_info		*_wakeEvents;
+	uint32_t			_numWakeEvents;
+
+	virtual void			_safeReconfigure(uint32_t offset, uint32_t data) = 0;
+	virtual uint8_t			_decodeVectorInfo(uint32_t vectorInfo) = 0;
+
+	virtual void			enableWakeOnly(uint32_t gpioIndex, uint8_t grp, uint8_t cfg) = 0;
+	virtual void			disableWakeOnly(uint32_t gpioIndex, uint8_t grp) = 0;
+	virtual bool			isInterruptLevelType(uint32_t gpioIndex){ return false; };
+
+};
+
+typedef struct {
+	uint32_t	gpioPHandle;
+	uint32_t	gpioSignature;
+	uint32_t	gpioIndex;
+	uint8_t		gpioDirection;
+	uint8_t		gpioPolarity;
+	uint8_t		gpioDefault;
+	uint8_t		gpioAltFunction;
+} AppleARMGPIOFunctionData;
+
+class AppleARMGPIOFunction : public AppleARMFunction
+{
+	OSDeclareDefaultStructors(AppleARMGPIOFunction);
+
+public:
+	static AppleARMGPIOFunction	*withProvider(IOService *provider, const char *name);
+	static AppleARMGPIOFunction	*withProvider(IOService *provider, const OSSymbol *symbol);
+
+	virtual IOReturn		callFunction(void *param1=nullptr, void *param2=nullptr, void *param3=nullptr) APPLE_KEXT_OVERRIDE;
+
+private:
+	AppleGPIOICController		*_gpioTarget;
+	AppleARMGPIOFunctionData	_gpioData;
+	
+	virtual bool			initWithTargetDataAndSymbol(IOService *target, const OSData *data, 
+								    const OSSymbol *symbol) APPLE_KEXT_OVERRIDE;
+};
+
+typedef struct {
+	uint32_t	gpioPHandle;
+	uint32_t	gpioSignature;
+	uint32_t	gpioIndex;
+	struct {
+		uint8_t	gpioIntCfg;
+		uint8_t	rsvd1;
+		uint8_t	rsvd2;
+		uint8_t	gpioIntGrp;
+	} gpioCfg[2];
+} AppleARMGPICFunctionData;
+
+class AppleARMGPICFunction : public AppleARMFunction 
+{
+	OSDeclareDefaultStructors(AppleARMGPICFunction);
+
+public:
+	static AppleARMGPICFunction	*withProvider(IOService *provider, const char *name);
+	static AppleARMGPICFunction	*withProvider(IOService *provider, const OSSymbol *symbol);
+
+	IOReturn			callFunction(void *param1, void *param2, void *param3) APPLE_KEXT_OVERRIDE;
+
+private:
+	AppleGPIOICController		*_gpioTarget;
+	AppleARMGPICFunctionData	_gpioData;
+
+	virtual bool			initWithTargetDataAndSymbol(IOService *target, const OSData *data,
+									const OSSymbol *symbol) APPLE_KEXT_OVERRIDE;
+};
+
+#endif /* ! _IOKIT_APPLEARMGPIO_H */
+#endif /* _OPEN_SOURCE_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSICmds_REQUEST_SENSE_Defs.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSICmds_REQUEST_SENSE_Defs.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSICmds_REQUEST_SENSE_Defs.h	2020-06-06 04:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSICmds_REQUEST_SENSE_Defs.h	2020-07-17 02:24:41.000000000 -0400
@@ -24,13 +24,17 @@
 #ifndef _IOKIT_SCSI_CMDS_REQUEST_SENSE_H_
 #define _IOKIT_SCSI_CMDS_REQUEST_SENSE_H_
 
-#if defined(KERNEL) && !TARGET_OS_DRIVERKIT
+#include <TargetConditionals.h>
+
+#if TARGET_OS_DRIVERKIT
+typedef uint8_t     UInt8;
+#else
+#if KERNEL
 #include <IOKit/IOTypes.h>
-#elif TARGET_OS_DRIVERKIT
-typedef uint8_t UInt8;
 #else
 #include <CoreFoundation/CoreFoundation.h>
 #endif
+#endif
 
 
 /*! @header SCSI Request Sense Definitions
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSITask.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSITask.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSITask.h	2020-06-13 20:52:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSITask.h	2020-07-17 02:24:38.000000000 -0400
@@ -25,14 +25,18 @@
 #ifndef _IOKIT_SCSI_TASK_H_
 #define _IOKIT_SCSI_TASK_H_
 
-#if defined(KERNEL) && !TARGET_OS_DRIVERKIT
-#include <IOKit/IOTypes.h>
-#elif TARGET_OS_DRIVERKIT
+#include <TargetConditionals.h>
+
+#if TARGET_OS_DRIVERKIT
 typedef uint8_t     UInt8;
 typedef uint64_t    UInt64;
 #else
+#if KERNEL
+#include <IOKit/IOTypes.h>
+#else
 #include <CoreFoundation/CoreFoundation.h>
 #endif
+#endif
 
 
 /*! @header SCSITask
@@ -423,18 +427,14 @@
 };
 
 
-#if ((defined(KERNEL) && defined(__cplusplus)) || TARGET_OS_DRIVERKIT)
-
-#if (defined(KERNEL) && defined(__cplusplus) && !TARGET_OS_DRIVERKIT)
-
 /* Libkern includes */
-#include <libkern/c++/OSObject.h>
-
-#elif defined (TARGET_OS_DRIVERKIT)
-
+#if defined(KERNEL) && defined(__cplusplus)
+#if TARGET_OS_DRIVERKIT
 #include <DriverKit/OSObject.h>
+#else
+#include <libkern/c++/OSObject.h>
+#endif
 
-#endif  /* (defined(KERNEL) && defined(__cplusplus) && !TARGET_OS_DRIVERKIT) */
 
 /*!
 	@enum SCSITaskMode
@@ -469,6 +469,6 @@
 typedef void ( *SCSITaskCompletion )( SCSITaskIdentifier completedTask );
 
 
-#endif	/* ((defined(KERNEL) && defined(__cplusplus)) || TARGET_OS_DRIVERKIT) */
+#endif	/* defined(KERNEL) && defined(__cplusplus) */
 
 #endif /* _IOKIT_SCSI_TASK_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIODevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIODevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIODevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIODevice.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,213 @@
+/*
+ * Copyright (c) 2007-2010 Apple Inc. All rights reserved.
+ *
+ * This document is the property of Apple Inc.
+ * It is considered confidential and proprietary.
+ *
+ * This document may not be reproduced or transmitted in any form,
+ * in whole or in part, without the express written permission of
+ * Apple Inc.
+ */
+
+#ifndef IOSDIOFamily_IOSDIODevice_h
+#define IOSDIOFamily_IOSDIODevice_h
+
+#include <IOKit/IOService.h>
+#include <IOKit/IOCommandGate.h>
+#include <IOKit/IOInterruptEventSource.h>
+
+#include <IOKit/sdio/IOSDIOTypes.h>
+#include <sys/kernel_types.h>
+
+
+
+class IOSDIOTransaction;
+class IOSDIOController;
+class IOSDIOLogger;
+class IOCommandPool;
+class CCLogStream;
+class IOSDIOTransactionQueueEventSource;
+struct CCTimestamp;
+class IOSimpleReporter;
+class IOHistogramReporter;
+class IOStateReporter;
+
+extern const OSSymbol *kIOSDIOSlotKey;
+
+
+class IOSDIODevice : public IOService
+{
+	OSDeclareAbstractStructors(IOSDIODevice);
+ public:
+	uint8_t getSlot() const	{ return fSlot;	}
+	
+	virtual IOMemoryDescriptor* allocBufferMD(IOByteCount size, IOOptionBits options, uint8_t **buffer, task_t inTask=kernel_task) const;
+	virtual mbuf_t allocMbuf(IOByteCount size, IOOptionBits options) const;	
+
+	virtual IOInterruptEventSource* createCardInterruptSource(OSObject *owner, IOInterruptEventSource::Action action);
+	virtual void destroyCardInterruptSource(IOInterruptEventSource **cardInterruptSource);
+	
+	virtual IOReturn reset();
+	
+	virtual IOReturn capture(CCTimestamp* id, const char* reason);
+    virtual IOReturn capture(const CCTimestamp id, const char* reason);
+	
+	virtual IOReturn configureReport(IOReportChannelList *channels, IOReportConfigureAction action, void *result, void *destination);
+	virtual IOReturn updateReport(IOReportChannelList *channels, IOReportUpdateAction action, void *result, void *destination);
+	
+
+	virtual IOWorkLoop*	getWorkLoop() const;
+	virtual const char* stringFromReturn(IOReturn ret);
+	virtual int errnoFromReturn(IOReturn ret);
+	
+	
+	// DEPRECATED
+	virtual IOReturn setClockState(IOSDIOBusClockState state);
+
+
+ protected:
+	
+	// TRANSACTIONS -------------------
+	virtual IOSDIOTransaction* newIOSDIOTransaction() const = 0;
+
+	
+	IOSDIOTransaction *dequeueFreeTransaction();
+	void enqueueFreeTransaction(IOSDIOTransaction *transaction);
+	
+	
+	IOReturn runTransaction(IOSDIOTransaction *transaction);
+		
+	typedef void (*TransactionCompletion)(OSObject *owner, IOSDIOTransaction *transaction, IOSDIOTransactionFlags flags, void *param0);
+	
+	/** Adds a transaction to the pending queue. */
+	IOReturn submitTransaction(IOSDIOTransaction *transaction, OSObject *owner, TransactionCompletion action);
+	
+	
+	// BUS CONFIG -------------------
+	virtual IOReturn setClockRate(IOSDIOBusClockRate rateInHz);
+	virtual IOReturn setBusWidth(IOSDIOBusWidth width);
+	virtual IOReturn setBusSpeedMode(IOSDIOBusSpeedMode speed);
+    
+	// IOKIT INFRASTRUCTURE -------------------
+	virtual bool init(IOSDIOController *provider, uint8_t slot = 0);
+ 	virtual bool attach(IOService *provider);
+	virtual bool start(IOService *provider);
+	virtual void stop(IOService *provider);
+	virtual void free();
+	virtual bool matchPropertyTable(OSDictionary *personality, SInt32 *score);
+
+	
+	
+	// NUB STATE (set at init) -------------------------------
+	
+	IOSDIOController *fProvider;
+	
+	CCLogStream	*fLogger;
+	
+	IOWorkLoop *fDeviceWorkLoop;
+	IOCommandGate *fDeviceCommandGate;
+	
+	
+private:
+	friend class IOSDIOController;
+	
+	// TRANSACTIONS -------------------
+	IOReturn runTransactionGated(IOSDIOTransaction *transaction);
+	
+	/** Adds a transaction to the completed queue. */
+	IOReturn enqueueCompletedTransaction(IOSDIOTransaction *transaction);
+	
+	/** Used by driver to signal that completions should be processed. */
+	IOReturn requestIOCompletion();
+	
+	/** Processes completed transactions on device workloop. */
+	virtual IOReturn processCompletedTransactions();
+	
+	/** Completes a transaction. */
+	IOReturn completeTransaction(IOSDIOTransaction *transaction, IOSDIOTransactionFlags flags);
+	
+	IOReturn fillTransactionPool(IOCommandPool *destPool, uint32_t count);
+	
+	
+	// IOReporting Statistics -------------------
+	IOReturn createReporters();
+	
+	
+	// SDIO MATCHING -------------------
+	typedef bool (*ComparisonMethod)(const OSObject *owner, const OSObject *object, const OSArray *anyValue);
+	bool performSDIOMatching(OSDictionary *personality, int32_t *score, bool missingOK) const;
+	bool matchPersonalityEntries(const OSDictionary *personalityEntries, ComparisonMethod method) const;
+	bool matchPersonalityValues(const OSString *key, const OSObject *propertyValue, const OSArray *personalityValues, ComparisonMethod method) const;
+	bool objectEqualsAnyOf(const OSObject *object, const OSArray *anyValue) const;
+	bool stringContainsAnyOf(const OSObject *osString, const OSArray *anyString) const;
+	bool dataContainsAnyOf(const OSObject *osData, const OSArray *anyData) const;
+	void hexdump(const char *prompt, const uint8_t *buffer, size_t length) const;
+	void logDict(const char *func, const char *prompt, const OSDictionary *dict) const;
+	const char* comparisonMethodToString(const ComparisonMethod method) const;
+	
+	
+	// INTERNAL -------------------
+	void freeResources();
+	const char *getClassName() 	{ return "IOSDIODevice"; }
+	
+	
+	
+	// NUB STATE (init) -------------------
+	
+	uint8_t				fSlot;
+	
+	// TRANSACTIONS (runtime changes) -------------------------------
+    
+	uint32_t fTransactionCount;
+	uint32_t fMaxTransactionCount;
+    
+    IOSDIOTransactionID fNextSubmittedTransactionID;
+    IOSDIOTransactionID fNextCompletedTransactionID;
+	
+    
+	IOSDIOTransactionQueueEventSource *fCompletionQueue;
+
+	/** Pool of free IOSDIOTransactions.
+	 * This should be managed using the dequeue / enqueue APIs.
+	 *
+	 * Access is gated to handle multiple clients.
+	 */
+	IOCommandPool    *fFreeTransactionPool;
+	
+	
+	// SDIO MATCHING -------------------
+	
+	ComparisonMethod fObjectEqualsAny;
+	ComparisonMethod fStringContainsAny;
+	ComparisonMethod fDataContainsAny;
+	
+	
+	// Statistics -------------------
+	
+	OSSet *fReporters;
+	
+	IOSimpleReporter *fEventCountReporter;
+	IOSimpleReporter *fTransactionCountReporter;
+	IOStateReporter *fTransactionStateReporter;
+	IOHistogramReporter *fCompletionEnqueueBurstReporter;
+	IOHistogramReporter *fCompletionDequeueBurstReporter;
+	IOHistogramReporter *fCompletionDelayReporter;
+	IOHistogramReporter *fRoundTripDelayReporter;
+	
+	/** Statistics go here.
+	 * Note that by definition, statistics MUST NOT change the driver's operating behavior.
+	 *
+	 * Statistics should be reported via IOReporting, so items below should only serve as temporary storage.
+	 */
+	struct Statistics
+	{
+        uint32_t freePoolDepth;
+        uint32_t completionEnqueueBurstCount;
+	};
+	
+	Statistics fStatistics;
+};
+
+
+#endif /* IOSDIOFamily_IOSDIODevice_h */
+
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOIoCardDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOIoCardDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOIoCardDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOIoCardDevice.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,556 @@
+/*
+ * Copyright (c) 2007-2010 Apple Inc. All rights reserved.
+ *
+ * This document is the property of Apple Inc.
+ * It is considered confidential and proprietary.
+ *
+ * This document may not be reproduced or transmitted in any form,
+ * in whole or in part, without the express written permission of
+ * Apple Inc.
+ */
+
+#ifndef IOSDIOFamily_IOSDIOIoCardDevice_h
+#define IOSDIOFamily_IOSDIOIoCardDevice_h
+
+#include <IOKit/sdio/IOSDIODevice.h>
+
+#include <IOKit/sdio/IOSDIOTypes.h>
+#include <IOKit/sdio/IOSDIOIoCardTypes.h>
+
+class IOSDIOTransaction;
+class IOSDIOController;
+struct SDIOCISTupleVers1;
+
+extern const OSSymbol *kIOSDIOFunctionCount;
+
+extern const OSSymbol *kIOSDIOManufacturerTupleKey;
+extern const OSSymbol *kIOSDIOManufacturerIdKey;
+extern const OSSymbol *kIOSDIOProductIdKey;
+
+extern const OSSymbol *kIOSDIOManufacturerKey;
+extern const OSSymbol *kIOSDIOProductKey;
+extern const OSSymbol *kIOSDIOProductInfo0Key;
+extern const OSSymbol *kIOSDIOProductInfo1Key;
+
+
+
+
+class IOSDIOIoCardDevice : public IOSDIODevice
+{
+	OSDeclareDefaultStructors(IOSDIOIoCardDevice);
+	
+	
+	enum IOSDIOCmd52Type
+	{
+		kIOSDIOCmd52Read = kIODirectionIn,
+		kIOSDIOCmd52Write = kIODirectionOut,
+		kIOSDIOCmd52RAW = kIODirectionOutIn,
+	};
+	
+	
+	enum IOSDIOCmd53AddressMode
+	{
+		kIOSDIOCmd53FixedAddress     = (0 << 26),
+		kIOSDIOCmd53IncrementAddress = (1 << 26)
+	};
+	
+	
+	enum IOSDIOCmd53TransferMode
+	{
+		kIOSDIOCmd53ByteTransfer  = (0 << 27),
+		kIOSDIOCmd53BlockTransfer = (1 << 27)
+	};
+	
+	enum IOSDIOCmd53Type
+	{
+		kIOSDIOCmd53MemoryByteRead   = kIOSDIOCmd53IncrementAddress | kIOSDIOCmd53ByteTransfer  | kIODirectionIn,
+		kIOSDIOCmd53MemoryByteWrite  = kIOSDIOCmd53IncrementAddress | kIOSDIOCmd53ByteTransfer  | kIODirectionOut,
+		kIOSDIOCmd53MemoryBlockRead  = kIOSDIOCmd53IncrementAddress | kIOSDIOCmd53BlockTransfer | kIODirectionIn,
+		kIOSDIOCmd53MemoryBlockWrite = kIOSDIOCmd53IncrementAddress | kIOSDIOCmd53BlockTransfer | kIODirectionOut,
+		
+		kIOSDIOCmd53FIFOByteRead     = kIOSDIOCmd53FixedAddress     | kIOSDIOCmd53ByteTransfer  | kIODirectionIn,
+		kIOSDIOCmd53FIFOByteWrite    = kIOSDIOCmd53FixedAddress     | kIOSDIOCmd53ByteTransfer  | kIODirectionOut,
+		kIOSDIOCmd53FIFOBlockRead    = kIOSDIOCmd53FixedAddress     | kIOSDIOCmd53BlockTransfer | kIODirectionIn,
+		kIOSDIOCmd53FIFOBlockWrite   = kIOSDIOCmd53FixedAddress     | kIOSDIOCmd53BlockTransfer | kIODirectionOut,
+		
+	};
+	
+
+
+	
+ public:
+	
+	// Cmd 52 I/O -------------------
+	
+	
+	
+	IOReturn runCmd52Read(const IOSDIOIoCardLocation& location, uint8_t& payload)
+	{
+		return submitCmd52(location, kIOSDIOCmd52Read, NULL, NULL, &payload, NULL);
+	}
+	
+	IOReturn runCmd52Write(const IOSDIOIoCardLocation& location, const uint8_t payload)
+	{
+		return submitCmd52(location, kIOSDIOCmd52Write, NULL, &payload, NULL, NULL);
+	}
+	
+	IOReturn runCmd52RAW(const IOSDIOIoCardLocation& location, uint8_t& payload)
+	{
+		return submitCmd52(location, kIOSDIOCmd52RAW, NULL, &payload, &payload, NULL);
+	}
+	
+	
+	IOReturn sendCmd52Read(const IOSDIOIoCardLocation& location, const IOSDIOCmd52Completion& completion, void *context = NULL)
+	{
+		return submitCmd52(location, kIOSDIOCmd52Read, &completion, NULL, NULL, context);
+	}
+	
+	IOReturn sendCmd52Write(const IOSDIOIoCardLocation& location, const IOSDIOCmd52Completion& completion, const uint8_t payload, void *context = NULL)
+	{
+		return submitCmd52(location, kIOSDIOCmd52Write, &completion, &payload, NULL, context);
+	}
+	
+	IOReturn sendCmd52RAW(const IOSDIOIoCardLocation& location, const IOSDIOCmd52Completion& completion, const uint8_t payload, void *context = NULL)
+	{
+		return submitCmd52(location, kIOSDIOCmd52RAW, &completion, &payload, NULL, context);
+	}
+
+	
+	
+	
+	
+	// Cmd 53 I/O -------------------
+
+	
+	IOReturn runCmd53MemByteRead(const IOSDIOIoCardLocation& location, IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53MemoryByteRead, NULL, payload, payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53MemByteRead(const IOSDIOIoCardLocation& location, mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53MemoryByteRead, NULL, payload, payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53MemByteWrite(const IOSDIOIoCardLocation& location, const IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53MemoryByteWrite, NULL, const_cast<IOMemoryDescriptor*>(payload), payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53MemByteWrite(const IOSDIOIoCardLocation& location, const mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53MemoryByteWrite, NULL, payload, payloadRange, NULL);
+	}
+	
+	
+	
+	
+	IOReturn runCmd53MemBlockRead(const IOSDIOIoCardLocation& location, IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53MemoryBlockRead, NULL, payload, payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53MemBlockRead(const IOSDIOIoCardLocation& location, mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53MemoryBlockRead, NULL, payload, payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53MemBlockWrite(const IOSDIOIoCardLocation& location, const IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53MemoryBlockWrite, NULL, const_cast<IOMemoryDescriptor*>(payload), payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53MemBlockWrite(const IOSDIOIoCardLocation& location, const mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53MemoryBlockWrite, NULL, payload, payloadRange, NULL);
+	}
+	
+	
+	
+	
+	
+	
+	
+	IOReturn runCmd53FIFOByteRead(const IOSDIOIoCardLocation& location, IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53FIFOByteRead, NULL, payload, payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53FIFOByteRead(const IOSDIOIoCardLocation& location, mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53FIFOByteRead, NULL, payload, payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53FIFOByteWrite(const IOSDIOIoCardLocation& location, const IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53FIFOByteWrite, NULL, const_cast<IOMemoryDescriptor*>(payload), payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53FIFOByteWrite(const IOSDIOIoCardLocation& location, const mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53FIFOByteWrite, NULL, payload, payloadRange, NULL);
+	}
+	
+	
+	
+	IOReturn runCmd53FIFOBlockRead(const IOSDIOIoCardLocation& location, IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53FIFOBlockRead, NULL, payload, payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53FIFOBlockRead(const IOSDIOIoCardLocation& location, mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53FIFOBlockRead, NULL, payload, payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53FIFOBlockWrite(const IOSDIOIoCardLocation& location, const IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53FIFOBlockWrite, NULL, const_cast<IOMemoryDescriptor*>(payload), payloadRange, NULL);
+	}
+	
+	IOReturn runCmd53FIFOBlockWrite(const IOSDIOIoCardLocation& location, const mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53FIFOBlockWrite, NULL, payload, payloadRange, NULL);
+	}
+	
+	
+
+	
+	
+	
+	
+	IOReturn sendCmd53MemByteRead(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MDCompletion& completion, IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53MemoryByteRead, &completion, payload, payloadRange, context);
+	}
+	
+	IOReturn sendCmd53MemByteRead(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MbufCompletion& completion, mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53MemoryByteRead, &completion, payload, payloadRange, context);
+	}
+	
+	IOReturn sendCmd53MemByteWrite(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MDCompletion& completion, const IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53MemoryByteWrite, &completion, const_cast<IOMemoryDescriptor*>(payload), payloadRange, context);
+	}
+	
+	IOReturn sendCmd53MemByteWrite(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MbufCompletion& completion, const mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53MemoryByteWrite, &completion, payload, payloadRange, context);
+	}
+	
+	IOReturn sendCmd53MemBlockRead(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MDCompletion& completion, IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53MemoryBlockRead, &completion, payload, payloadRange, context);
+	}
+	
+	IOReturn sendCmd53MemBlockRead(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MbufCompletion& completion, mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53MemoryBlockRead, &completion, payload, payloadRange, context);
+	}
+	
+	IOReturn sendCmd53MemBlockWrite(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MDCompletion& completion, const IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53MemoryBlockWrite, &completion, const_cast<IOMemoryDescriptor*>(payload), payloadRange, context);
+	}
+	
+	IOReturn sendCmd53MemBlockWrite(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MbufCompletion& completion, const mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53MemoryBlockWrite, &completion, payload, payloadRange, context);
+	}
+	
+	
+	
+	
+	
+	IOReturn sendCmd53FIFOByteRead(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MDCompletion& completion, IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53FIFOByteRead, &completion, payload, payloadRange, context);
+	}
+	
+	IOReturn sendCmd53FIFOByteRead(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MbufCompletion& completion, mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53FIFOByteRead, &completion, payload, payloadRange, context);
+	}
+	
+	IOReturn sendCmd53FIFOByteWrite(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MDCompletion& completion, const IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53FIFOByteWrite, &completion, const_cast<IOMemoryDescriptor*>(payload), payloadRange, context);
+	}
+	
+	IOReturn sendCmd53FIFOByteWrite(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MbufCompletion& completion, const mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53FIFOByteWrite, &completion, payload, payloadRange, context);
+	}
+	
+	
+	
+	IOReturn sendCmd53FIFOBlockRead(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MDCompletion& completion, IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53FIFOBlockRead, &completion, payload, payloadRange, context);
+	}
+	
+	IOReturn sendCmd53FIFOBlockRead(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MbufCompletion& completion, mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53FIFOBlockRead, &completion, payload, payloadRange, context);
+	}
+	
+	IOReturn sendCmd53FIFOBlockWrite(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MDCompletion& completion, const IOMemoryDescriptor *payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53MD(location, kIOSDIOCmd53FIFOBlockWrite, &completion, const_cast<IOMemoryDescriptor*>(payload), payloadRange, context);
+	}
+	
+	IOReturn sendCmd53FIFOBlockWrite(const IOSDIOIoCardLocation& location, const IOSDIOCmd53MbufCompletion& completion, const mbuf_t payload, const IOSDIORange& payloadRange = kIOSDIORangeAll, void *context = NULL)
+	{
+		return submitCmd53Mbuf(location, kIOSDIOCmd53FIFOBlockWrite, &completion, payload, payloadRange, context);
+	}
+	
+	
+	
+	
+	// Card Interrupts -------------------
+	
+	IOReturn readInterruptStatus(IOSDIOFunctionFlags &interruptStatus);
+	
+	IOReturn enableMasterInterrupt()
+	{
+		return modifyInterruptMask(kIOSDIOFn0Flag, true);
+	}
+	
+	IOReturn disableMasterInterrupt()
+	{
+		return modifyInterruptMask(kIOSDIOFn0Flag, false);
+	}
+	IOReturn enableFunctionInterrupt(IOSDIOFunction function)
+	{
+  		return modifyInterruptMask(static_cast<IOSDIOFunctionFlags>(1 << function), true);
+	}
+	IOReturn disableFunctionInterrupt(IOSDIOFunction function)
+	{
+		return modifyInterruptMask(static_cast<IOSDIOFunctionFlags>(1 << function), false);
+	}
+	
+
+	// Card Functions -------------------
+
+	IOReturn enableFunction(IOSDIOFunction function)
+	{ 
+		return modifyFunctionEnables(static_cast<IOSDIOFunctionFlags>(1 << function), true);
+	}
+	
+	IOReturn disableFunction(IOSDIOFunction function)
+	{ 
+		return modifyFunctionEnables(static_cast<IOSDIOFunctionFlags>(1 << function), false);
+	}
+	
+	
+	// Reset -------------------
+
+	IOReturn reset();
+
+	
+	// Bus Config -------------------
+	
+	IOReturn setBlockSize(IOSDIOFunction function, uint16_t size);
+	uint16_t getBlockSize(IOSDIOFunction function)
+	{
+		return (fCurrentCardConfig.blockSizes[function]);
+	}
+	
+	IOReturn setSpeedMode(IOSDIOBusSpeedMode speedMode);
+
+
+	IOReturn setBusWidth(IOSDIOBusWidth width);
+	IOSDIOBusWidth getBusWidth()
+	{
+		assert(fCurrentCardConfig.width);
+		
+		return static_cast<IOSDIOBusWidth>(fCurrentCardConfig.width);
+	}
+
+	
+	// CIS -------------------
+	
+	typedef IOReturn (*CISTupleParser)(OSObject *parserOwner, IOSDIOFunction function, uint8_t tupleCode, uint8_t tupleLink, const void *tupleBody, void *context);
+	
+	IOReturn parseCIS(IOSDIOFunction function, OSObject *parserOwner, CISTupleParser parser, void *context);
+	
+	
+	
+	// DEPRECATED -------------------
+	virtual IOReturn setClockState(IOSDIOBusClockState state);
+	
+
+protected:
+	// IOKIT INFRASTRUCTURE -------------------
+	virtual bool	init(IOSDIOController *provider, uint8_t slot, uint8_t numFunctions);
+	virtual bool	start(IOService *provider);
+	virtual void	free();
+    
+    // IOKIT POWER INFRASTRUCTURE -------------------
+    IOReturn setPowerState(unsigned long powerState, IOService * whatDevice);
+	
+	// BUS CONFIG -------------------
+	virtual IOReturn setClockRate(IOSDIOBusClockRate rateInHz);
+	
+	
+private:
+	friend IOSDIOController;
+	
+	// Cmd 52
+	
+	IOReturn submitCmd52(const IOSDIOIoCardLocation& location, IOSDIOCmd52Type type, const IOSDIOCmd52Completion * completion, const uint8_t *txPayload, uint8_t *rxPayload, void *context);
+	void completeCmd52(IOSDIOTransaction *transaction, IOSDIOTransactionFlags flags, uint8_t *rxValue = NULL);
+	
+	
+	// Cmd 52
+	
+	IOReturn generateCmd53(IOSDIOTransaction *transaction, const IOSDIOIoCardLocation& location, IOSDIOCmd53Type type, IOSDIOTransactionOptions options);
+	
+	
+	IOReturn submitCmd53MD(const IOSDIOIoCardLocation& location, IOSDIOCmd53Type type, const IOSDIOCmd53MDCompletion * completion, IOMemoryDescriptor *payload, const IOSDIORange& payloadRange, void *context);
+	
+	void completeCmd53MD(IOSDIOTransaction *transaction, IOSDIOTransactionFlags flags, void *param0);
+	
+	
+	IOReturn submitCmd53Mbuf(const IOSDIOIoCardLocation& location, IOSDIOCmd53Type type, const IOSDIOCmd53MbufCompletion * completion, mbuf_t payload, const IOSDIORange& payloadRange, void *context);
+	
+	void completeCmd53Mbuf(IOSDIOTransaction *transaction, IOSDIOTransactionFlags flags, void *param0);
+
+
+	
+	
+	// Card Interrupts -------------------
+
+	IOReturn modifyInterruptMask(IOSDIOFunctionFlags functions, bool enable);
+	
+	
+	// Card Functions -------------------
+
+	IOReturn modifyFunctionEnables(IOSDIOFunctionFlags functions, bool enable);
+
+	
+	// Bus Config -------------------
+
+	struct CardConfig
+	{
+		IOSDIOBusWidthChange		width;
+		IOSDIOBusSpeedModeChange	speedMode;
+		IOSDIOBusClockStateChange	clockState;
+		IOSDIOBusClockRate			clockRate;
+		
+		uint16_t blockSizes[kIOSDIOMaxFunctions];
+		
+	};
+	
+	IOReturn    configureCard(const CardConfig & configuration);
+	
+	IOReturn	doEnableHighSpeedMode(bool enable);
+	
+	
+	// Transaction support -------------------
+	
+	virtual IOSDIOTransaction* newIOSDIOTransaction() const;
+	
+	
+	// Power Management -------------------
+	
+	IOReturn setPowerStateGated(unsigned long powerState, IOService * whatDevice);
+	
+	
+	// CIS -------------------
+	
+	IOReturn	readCIS(IOSDIOFunction function);
+	IOReturn    readCISBaseAddress(IOSDIOFunction function, IOSDIOCardAddress &cisBaseAddress);
+	IOReturn    readCISData(IOSDIOCardAddress cisBaseAddress, OSData *data);
+	IOReturn    parseCISData(IOSDIOFunction function, const OSData *cisData, OSObject *owner, CISTupleParser parser, void *context);
+	IOReturn	parseFn0CISTuple(IOSDIOFunction function, uint8_t tupleCode, uint8_t tupleLink, const void *tupleBody, void *context);
+	void		parseVersion1Tuple(uint8_t tupleCode, uint8_t tupleLink, const SDIOCISTupleVers1 *vers1Body);
+	IOReturn	parseFnXCISTuple(IOSDIOFunction function, uint8_t tupleCode, uint8_t tupleLink, const void *tupleBody, void *context);
+	
+	
+	// Factory -------------------
+	
+	static IOSDIOIoCardDevice*	withOptions(IOSDIOController *provider, uint8_t slot, uint8_t numFunctions);
+	
+	
+	// Object Info -------------------
+	
+	const char *getClassName() const	{ return "IOSDIOIoCardDevice"; }
+	
+	
+	
+	
+	
+	
+	
+	// Power Management  -------------------
+	
+	enum PowerState
+	{
+		kPowerStateOff,
+		kPowerStateOn,
+		
+		kPowerStateCount,
+	};
+	
+	static const IOPMPowerState kPowerStates[kPowerStateCount];
+	
+	PowerState fCurrentPowerState;
+	
+	
+	
+	// Card Interrupts -------------------
+	
+	IOSDIOFunctionFlags fCardInterruptMask;
+
+
+	// Bus Config -------------------
+	
+	static CardConfig kDefaultInitialCardConfig;
+
+	CardConfig fInitialCardConfig;
+	
+	CardConfig fCurrentCardConfig;
+    bool       fDisableCardReconfig;
+
+	
+	// Locks
+	lck_grp_attr_t *fBusParamLockGroupAttrib;
+	lck_grp_t *fBusParamLockGroup;
+	
+	lck_attr_t *fBusParamLockAttrib;
+	
+	lck_mtx_t *fBlockSizeLock;
+	lck_mtx_t *fFunctionEnableLock;
+	lck_mtx_t *fInterruptEnableLock;
+	lck_mtx_t *fBusWidthLock;
+	lck_mtx_t *fBusSpeedLock;
+	
+	
+	// CARD INFO (init) -------------------
+	
+	OSData	*fCIS[kIOSDIOMaxFunctions];
+	uint8_t	fNumFunctions;
+	
+	uint8_t	fCardCapabilities;
+	
+	uint16_t fMaxBlockSize[kIOSDIOMaxFunctions];
+	
+	uint16_t fFnEnableTimeout_ms[kIOSDIOMaxFunctions];
+	
+	OSDictionary *fManufacturerTuple;
+	OSNumber *fManufacturerID;
+	OSNumber *fProductID;
+	
+	OSString *fManufacturer;
+	OSString *fProduct;
+	OSString *fProductInfo0;
+	OSString *fProductInfo1;
+};
+
+
+
+
+#endif /* IOSDIOFamily_IOSDIOIoCardDevice_h */
+
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOIoCardTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOIoCardTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOIoCardTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOIoCardTypes.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,92 @@
+/*
+ * Copyright (c) 2014 Apple Inc. All rights reserved.
+ *
+ * This document is the property of Apple Inc.
+ * It is considered confidential and proprietary.
+ *
+ * This document may not be reproduced or transmitted in any form,
+ * in whole or in part, without the express written permission of
+ * Apple Inc.
+ */
+
+
+#ifndef IOSDIOFamily_IOSDIOIoCardTypes_h
+#define IOSDIOFamily_IOSDIOIoCardTypes_h
+
+#include <IOKit/sdio/IOSDIOTypes.h>
+#include <sys/kernel_types.h>
+
+
+class OSObject;
+class IOMemoryDescriptor;
+
+
+
+struct IOSDIOCmd52Result
+{
+	IOReturn status;
+    IOSDIOTransactionFlags flags;
+};
+
+typedef void (*IOSDIOCmd52CompletionAction)(OSObject *target, const IOSDIOCmd52Result& result, uint8_t payload, void *context);
+
+struct IOSDIOCmd52Completion
+{
+	OSObject *target;
+	IOSDIOCmd52CompletionAction action;
+	
+	IOSDIOLatencyTolerance_ns latencyTolerance;
+	IOSDIOTransactionOptions options;
+};
+
+
+
+
+struct IOSDIOCmd53MDResult
+{
+	IOReturn status;
+	IOSDIOTransactionFlags flags;
+};
+
+typedef void (*IOSDIOCmd53MDCompletionAction)(OSObject *target, const IOSDIOCmd53MDResult& result, IOMemoryDescriptor *payload, const IOSDIORange & payloadRange, void *context);
+
+struct IOSDIOCmd53MDCompletion
+{
+	OSObject *target;
+	IOSDIOCmd53MDCompletionAction action;
+	
+	IOSDIOLatencyTolerance_ns latencyTolerance;
+	IOSDIOTransactionOptions options;
+};
+
+
+
+
+struct IOSDIOCmd53MbufResult
+{
+	IOReturn status;
+	IOSDIOTransactionFlags flags;
+};
+
+
+typedef void (*IOSDIOCmd53MbufCompletionAction)(OSObject *target, const IOSDIOCmd53MbufResult& result, mbuf_t payload, const IOSDIORange & payloadRange, void *context);
+
+struct IOSDIOCmd53MbufCompletion
+{
+	OSObject *target;
+	IOSDIOCmd53MbufCompletionAction action;
+	
+	IOSDIOLatencyTolerance_ns latencyTolerance;
+	IOSDIOTransactionOptions options;
+};
+
+
+
+
+
+
+
+
+#endif /* IOSDIOFamily_IOSDIOIoCardTypes_h */
+
+
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/IOSDIOTypes.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,193 @@
+/*
+ * Copyright (c) 2008-2010 Apple Inc. All rights reserved.
+ *
+ * This document is the property of Apple Inc.
+ * It is considered confidential and proprietary.
+ *
+ * This document may not be reproduced or transmitted in any form,
+ * in whole or in part, without the express written permission of
+ * Apple Inc.
+ */
+
+ 
+#ifndef IOSDIOFamily_IOSDIOTypes_h
+#define IOSDIOFamily_IOSDIOTypes_h
+
+#include <IOKit/sdio/sdio_types.h>
+#include <IOKit/IOTypes.h>
+
+
+enum
+{
+	kIOSDIOCardAddressBits = 17,
+	kIOSDIOCardAddressMask = (1 << kIOSDIOCardAddressBits) - 1,
+};
+
+typedef uint32_t IOSDIOCardAddress;
+
+
+enum
+{
+	kIOSDIOMaxFunctions = 8
+};
+
+enum IOSDIOFunction
+{
+	kIOSDIOFn0 = 0,
+	kIOSDIOFn1 = 1,
+	kIOSDIOFn2 = 2,
+	kIOSDIOFn3 = 3,
+	kIOSDIOFn4 = 4,
+	kIOSDIOFn5 = 5,
+	kIOSDIOFn6 = 6,
+	kIOSDIOFn7 = 7
+};
+
+enum IOSDIOFunctionFlag
+{
+	kIOSDIOFn0Flag = (1 << kIOSDIOFn0),
+	kIOSDIOFn1Flag = (1 << kIOSDIOFn1),
+	kIOSDIOFn2Flag = (1 << kIOSDIOFn2),
+	kIOSDIOFn3Flag = (1 << kIOSDIOFn3),
+	kIOSDIOFn4Flag = (1 << kIOSDIOFn4),
+	kIOSDIOFn5Flag = (1 << kIOSDIOFn5),
+	kIOSDIOFn6Flag = (1 << kIOSDIOFn6),
+	kIOSDIOFn7Flag = (1 << kIOSDIOFn7)
+};
+typedef uint8_t IOSDIOFunctionFlags;
+
+
+struct IOSDIOIoCardLocation
+{
+	enum IOSDIOFunction function;
+	IOSDIOCardAddress address;
+};
+
+inline struct IOSDIOIoCardLocation
+sdioCardLocation(enum IOSDIOFunction function, IOSDIOCardAddress address)
+{
+	struct IOSDIOIoCardLocation location = { function, address };
+	return location;
+}
+
+
+
+
+enum IOSDIOReturn
+{
+// General SDIO Errors
+	/** @brief General SDIO Error. */
+	kIOSDIOReturnSDIOError            = iokit_family_err(sub_iokit_sdio, kSDIOReturnSDIOError),
+
+
+// Host Controller Errors
+
+	/** @brief General Host Controller Error. */
+	kIOSDIOReturnSDHCError            = iokit_family_err(sub_iokit_sdio, kSDIOReturnSDHCError),
+
+	/** @brief Host controller physical address invalid. */
+	kIOSDIOReturnNoHostController     = iokit_family_err(sub_iokit_sdio, kSDIOReturnNoHostController),
+
+	/** @brief Couldn't perform command because SD Clock is disabled. */
+	kIOSDIOReturnInternalClockUnstable= iokit_family_err(sub_iokit_sdio, kSDIOReturnInternalClockUnstable),
+
+	/** @brief Couldn't perform command because SD Clock is disabled. */
+	kIOSDIOReturnSDClockDisabled      = iokit_family_err(sub_iokit_sdio, kSDIOReturnSDClockDisabled),
+
+	/** @brief Failed due to errors in ADMA transfer. */
+	kIOSDIOReturnADMAError            = iokit_family_err(sub_iokit_sdio, kSDIOReturnADMAError),
+
+	/** @brief Failed due to errors in SDMA transfer. */
+	kIOSDIOReturnSDMAError            = iokit_family_err(sub_iokit_sdio, kSDIOReturnSDMAError),
+
+	/** @brief Error performing Auto CMD12. */
+	kIOSDIOReturnAutoCMD12Error       = iokit_family_err(sub_iokit_sdio, kSDIOReturnAutoCMD12Error),
+
+	/** @brief HC not supplying power to card. */
+	kIOSDIOReturnCurrentLimitError    = iokit_family_err(sub_iokit_sdio, kSDIOReturnCurrentLimitError),
+
+	/** @brief Vendor-specific error. */
+	kIOSDIOReturnVendorError          = iokit_family_err(sub_iokit_sdio, kSDIOReturnVendorError),
+
+	/** @brief Device in reset. */
+	kIOSDIOReturnInReset              = iokit_family_err(sub_iokit_sdio, kSDIOReturnInReset),
+
+	/** @brief Block never signaled command complete. */
+	kIOSDIOReturnNoCmdComplete        = iokit_family_err(sub_iokit_sdio, kSDIOReturnNoCmdComplete),
+
+	/** @brief Block never signaled transfer complete. */
+	kIOSDIOReturnNoTransferComplete   = iokit_family_err(sub_iokit_sdio, kSDIOReturnNoTransferComplete),
+
+	/** @brief DMA transfer timed out. */
+	kIOSDIOReturnDMATimeout           = iokit_family_err(sub_iokit_sdio, kSDIOReturnDMATimeout),
+
+
+// Card Errors
+
+	/** @brief General Card Error. */
+	kIOSDIOReturnCardError            = iokit_family_err(sub_iokit_sdio, kSDIOReturnCardError),
+
+	/** @brief Failed because no card is inserted. */
+	kIOSDIOReturnNoCard               = iokit_family_err(sub_iokit_sdio, kSDIOReturnNoCard),
+
+	/** @brief Failed because the card was ejected. */
+	kIOSDIOReturnCardEjected          = iokit_family_err(sub_iokit_sdio, kSDIOReturnCardEjected),
+
+	/** @brief Failed because card is write protected. */
+	kIOSDIOReturnWriteProtected       = iokit_family_err(sub_iokit_sdio, kSDIOReturnWriteProtected),
+
+
+// Problems on SDIO Command Line
+
+	/** @brief General SDIO Cmd line error. */
+	kIOSDIOReturnCmdError             = iokit_family_err(sub_iokit_sdio, kSDIOReturnCmdError),
+
+	/** @brief SDIO Cmd line is busy. */
+	kIOSDIOReturnCmdLineBusy          = iokit_family_err(sub_iokit_sdio, kSDIOReturnCmdLineBusy),
+
+	/** @brief SDIO Cmd line's signal level is incorrect. */
+	kIOSDIOReturnCmdSignalInvalid     = iokit_family_err(sub_iokit_sdio, kSDIOReturnCmdSignalInvalid),
+
+	/** @brief Command index error in response. */
+	kIOSDIOReturnCmdIndexError        = iokit_family_err(sub_iokit_sdio, kSDIOReturnCmdIndexError),
+
+	/** @brief Conflict on SDIO Command Line. */
+	kIOSDIOReturnCmdLineConflict      = iokit_family_err(sub_iokit_sdio, kSDIOReturnCmdLineConflict),
+
+	/** @brief SDIO Cmd failed with a CRC error. */
+	kIOSDIOReturnCmdCRCError          = iokit_family_err(sub_iokit_sdio, kSDIOReturnCmdCRCError),
+
+	/** @brief SDIO Cmd failed with a End Bit error. */
+	kIOSDIOReturnCmdEndBitError       = iokit_family_err(sub_iokit_sdio, kSDIOReturnCmdEndBitError),
+
+	/** @brief SDIO Cmd Timed out (no response). */
+	kIOSDIOReturnCmdTimeout           = iokit_family_err(sub_iokit_sdio, kSDIOReturnCmdTimeout),
+
+
+// Problems on SDIO Data Line
+
+	/** @brief General SDIO Data Line Error. */
+	kIOSDIOReturnDataError            = iokit_family_err(sub_iokit_sdio, kSDIOReturnDataError),
+
+	/** @brief SDIO Data line is busy. */
+	kIOSDIOReturnDataLineBusy         = iokit_family_err(sub_iokit_sdio, kSDIOReturnDataLineBusy),
+
+	/** @brief SDIO Data line's signal level is incorrect. */
+	kIOSDIOReturnDataSignalInvalid    = iokit_family_err(sub_iokit_sdio, kSDIOReturnDataSignalInvalid),
+
+	/** @brief SDIO Data failed with a CRC error. */
+	kIOSDIOReturnDataCRCError         = iokit_family_err(sub_iokit_sdio, kSDIOReturnDataCRCError),
+
+	/** @brief SDIO Data failed with a CRC error. */
+	kIOSDIOReturnDataEndBitError      = iokit_family_err(sub_iokit_sdio, kSDIOReturnDataEndBitError),
+
+	/** @brief SDIO Data Timed out (no response). */
+	kIOSDIOReturnDataTimeout          = iokit_family_err(sub_iokit_sdio, kSDIOReturnDataTimeout),
+};
+
+typedef uint32_t IOSDIOReturn_t;
+
+
+#endif /* IOSDIOFamily_IOSDIOTypes_h */
+
+
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/sdio_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/sdio_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/sdio_types.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/sdio/sdio_types.h	2020-07-17 06:24:27.000000000 -0400
@@ -0,0 +1,412 @@
+/*
+ * Copyright (c) 2009-2010 Apple Inc. All rights reserved.
+ *
+ * This document is the property of Apple Inc.
+ * It is considered confidential and proprietary.
+ *
+ * This document may not be reproduced or transmitted in any form,
+ * in whole or in part, without the express written permission of
+ * Apple Inc.
+ */
+
+
+#ifndef IOSDIOFamily_sdio_types_h
+#define IOSDIOFamily_sdio_types_h
+
+
+#ifdef PLATFORM_VARIANT_IOP
+#include <sys/types.h>
+#else
+#include <stdint.h>
+#include <stdbool.h>
+#endif
+
+
+__BEGIN_DECLS
+
+#ifdef __GNUC__
+#define SDIO_PACKED			__attribute__((packed))
+#define SDIO_DEPRECATED		__attribute__((deprecated))
+#define SDIO_RESERVED		__attribute__((deprecated))
+#define SDIO_LIKELY(x)		__builtin_expect(!!(x), 1)
+#define SDIO_UNLIKELY(x)	__builtin_expect(!!(x), 0)
+#else
+#error Unknown Compiler
+#endif
+
+
+
+
+
+
+
+
+
+
+
+
+
+
+#pragma mark -
+#pragma mark Sizes & Counts
+
+typedef uint32_t IOSDIOByteCount;
+typedef uint32_t IOSDIOBlockCount;
+typedef uint32_t IOSDIOItemCount;
+typedef uint32_t IOSDIOIndex;
+
+
+struct IOSDIORange
+{
+	IOSDIOByteCount offset;
+	IOSDIOByteCount length;
+};
+
+inline struct IOSDIORange
+sdioRange(IOSDIOByteCount offset, IOSDIOByteCount length)
+{
+	struct IOSDIORange range = {offset, length};
+	return range;
+}
+
+static const struct IOSDIORange kIOSDIORangeAll = {0, 0};
+
+
+#pragma mark -
+#pragma mark Transaction Options
+
+
+typedef uint16_t IOSDIOTransactionID;
+
+
+
+
+typedef uint32_t IOSDIOLatencyTolerance_ns;
+
+/** Specifies an option that controls transaction behavior. */
+enum IOSDIOTransactionOption
+{
+	kIOSDIOTransactionOptionNone = 0,
+	
+	
+	/** Indicates that more data will be provided in an immediately following call. */
+	kIOSDIOTransactionOptionMoreData = (1 << 0),
+};
+typedef uint32_t IOSDIOTransactionOptions;
+
+
+/** Specifies a flag that describes transaction behavior. */
+enum IOSDIOTransactionFlag
+{
+    kIOSDIOTransactionFlagNone = 0,
+    
+    
+    /** Indicates that more data will be provided in an immediately following call. */
+    kIOSDIOTransactionFlagMoreData = (1 << 0),
+};
+typedef uint32_t IOSDIOTransactionFlags;
+
+
+#pragma mark -
+#pragma mark Bus Config
+
+typedef uint32_t IOSDIOBusClockRate;
+
+enum
+{
+	kIOSDIOBusClockRateUnchanged = 0,
+};
+
+
+enum IOSDIOBusClockState
+{
+	kIOSDIOBusClockOff			= -1,
+	kIOSDIOBusClockOn			= +1
+};
+
+enum IOSDIOBusClockStateChange
+{
+	kIOSDIOBusClockTurnOff		= kIOSDIOBusClockOff,
+	kIOSDIOBusClockUnchanged	= 0,
+	kIOSDIOBusClockTurnOn		= kIOSDIOBusClockOn
+};
+
+
+enum IOSDIOBusWidth
+{
+	kIOSDIOBusWidth1 = 1,
+	kIOSDIOBusWidth4 = 4
+};
+
+enum IOSDIOBusWidthChange
+{
+	kIOSDIOBusWidthUnchanged	= 0,
+	kIOSDIOBusWidthChange1		= kIOSDIOBusWidth1,
+	kIOSDIOBusWidthChange4		= kIOSDIOBusWidth4
+};
+
+
+
+enum IOSDIOBusSpeedModeFlag
+{
+	kIOSDIOBusSpeedModeDefault = (1 << 4),
+	kIOSDIOBusSpeedModeUHS1    = (1 << 5)
+};
+
+enum IOSDIOBusSpeedMode
+{
+	kIOSDIOBusSpeedModeNormal		 = 0x0 | kIOSDIOBusSpeedModeDefault,
+	kIOSDIOBusSpeedModeHigh			 = 0x1 | kIOSDIOBusSpeedModeDefault,
+	
+	kIOSDIOBusSpeedModeSDR12         = 0x0 | kIOSDIOBusSpeedModeUHS1,
+	kIOSDIOBusSpeedModeSDR25         = 0x1 | kIOSDIOBusSpeedModeUHS1,
+	kIOSDIOBusSpeedModeSDR50         = 0x2 | kIOSDIOBusSpeedModeUHS1,
+	kIOSDIOBusSpeedModeSDR104        = 0x3 | kIOSDIOBusSpeedModeUHS1,
+	kIOSDIOBusSpeedModeDDR50         = 0x4 | kIOSDIOBusSpeedModeUHS1,
+	
+};
+
+
+enum IOSDIOBusSpeedModeChange
+{
+	kIOSDIOBusSpeedModeUnchanged	 = 0x0,
+	
+	kIOSDIOBusSpeedModeChangeNormal		 = kIOSDIOBusSpeedModeNormal,
+	kIOSDIOBusSpeedModeChangeHigh			 = kIOSDIOBusSpeedModeHigh,
+	
+	kIOSDIOBusSpeedModeChangeSDR12         = kIOSDIOBusSpeedModeSDR12,
+	kIOSDIOBusSpeedModeChangeSDR25         = kIOSDIOBusSpeedModeSDR25,
+	kIOSDIOBusSpeedModeChangeSDR50         = kIOSDIOBusSpeedModeSDR50,
+	kIOSDIOBusSpeedModeChangeSDR104        = kIOSDIOBusSpeedModeSDR104,
+	kIOSDIOBusSpeedModeChangeDDR50         = kIOSDIOBusSpeedModeDDR50,
+	
+};
+
+
+
+struct IOSDIOCommandResponse
+{
+	union
+	{
+		uint32_t word[4];
+		uint8_t  byte[16];
+	};
+};
+
+
+
+
+enum SDIOCommandIndex
+{
+	kSDIOCmd0_GoIdleState          = 0,
+	kSDIOCmd1_SendOpCond           = 1,
+	kSDIOCmd2_AllSendCID           = 2,
+	kSDIOCmd3_SendRelativeAddr     = 3,
+	kSDIOCmd4_SetDSR               = 4,
+	kSDIOCmd5_IOSendOpCond         = 5,
+	kSDIOCmd6_SwitchFunc           = 6,
+	kSDIOCmd7_SelectDeselectCard   = 7,
+	kSDIOCmd9_SendCSD              = 9,
+	kSDIOCmd10_SendCID             = 10,
+	kSDIOCmd12_StopTransmission    = 12,
+	kSDIOCmd13_SendStatus          = 13,
+	kSDIOCmd15_GoInactiveState     = 15,
+	kSDIOCmd16_SetBlockLength      = 16,
+	kSDIOCmd17_ReadSingleBlock     = 17,
+	kSDIOCmd18_ReadMultipleBlock   = 18,
+	kSDIOCmd24_WriteBlock          = 24,
+	kSDIOCmd25_WriteMultipleBlock  = 25,
+	kSDIOCmd27_ProgramCSD          = 27,
+	kSDIOCmd28_SetWriteProt        = 28,
+	kSDIOCmd29_ClearWriteProt      = 29,
+	kSDIOCmd30_SendWriteProt       = 30,
+	kSDIOCmd32_EraseWrBlkStart     = 32,
+	kSDIOCmd33_EraseWrBlkEnd       = 33,
+	kSDIOCmd38_Erase               = 38,
+	kSDIOCmd42_LockUnlock          = 42,
+	kSDIOCmd52_IORWDirect          = 52,
+	kSDIOCmd53_IORWExtended        = 53,
+	kSDIOCmd55_AppCmd              = 55,
+	kSDIOCmd56_GenCmd              = 56,
+	kSDIOCmd58_ReadOCR             = 58,
+	kSDIOCmd59_CRCOnOff            = 59,
+	
+	kSDIOAcmd6_SetBusWidth         = 6,
+	kSDIOAcmd13_SDStatus           = 13,
+	kSDIOAcmd22_SendNumWrBlocks    = 22,
+	kSDIOAcmd23_SetWrBlkEraseCount = 23,
+	kSDIOAcmd41_SDAppOpCond        = 41,
+	kSDIOAcmd42_SetClrCardDetect   = 42,
+	kSDIOAcmd51_SendSCR            = 51,
+};
+	
+	
+enum SDIODirection
+{
+	kSDIODirectionNone  = 0,        // Same as kIODirectionNone
+	kSDIODirectionRead  = (1 << 0),	// Same as kIODirectionIn
+	kSDIODirectionWrite = (1 << 1),	// Same as kIODirectionOut
+};
+	
+struct SDIOCommand
+{
+	uint16_t index;		// SDIOCommandIndex
+	uint32_t argument;
+};
+
+struct SDIOCommandResponse
+{
+	uint32_t response[4];
+};
+
+struct SDIOMemorySegments
+{
+	uint64_t dataLength;
+	uint32_t segmentCount;
+	void *segmentList;
+};
+	
+struct SDIOTransfer
+{
+	struct SDIOCommand command;
+	uint8_t direction;	// SDIODirection
+	uint16_t blockSize;
+	uint16_t blockCount;
+};
+
+
+
+enum SDIOReturn
+{
+	/** @brief Success. */
+	kSDIOReturnSuccess              = 0,
+	
+// Generic IOReturn-derived Errors
+	
+	/** @brief Invalid Argument. */
+	kSDIOReturnBadArgument          = 0x2c2,
+	
+	/** @brief Can't allocate memory. */
+	kSDIOReturnNoMemory             = 0x2bd,
+
+	
+// General SDIO Errors
+
+	/** @brief General SDIO Error. */
+	kSDIOReturnSDIOError            = 0x300,
+	
+	
+// Host Controller Errors
+	
+	/** @brief General Host Controller Error. */
+	kSDIOReturnSDHCError            = 0x400,
+	
+	/** @brief Host controller physical address invalid. */
+	kSDIOReturnNoHostController     = 0x401,
+	
+	/** @brief Couldn't perform command because SD Clock is disabled. */
+	kSDIOReturnInternalClockUnstable= 0x402,
+	
+	/** @brief Couldn't perform command because SD Clock is disabled. */
+	kSDIOReturnSDClockDisabled      = 0x403,
+	
+	/** @brief Failed due to errors in ADMA transfer. */
+	kSDIOReturnADMAError            = 0x404,
+	
+	/** @brief Failed due to errors in SDMA transfer. */
+	kSDIOReturnSDMAError            = 0x405,
+	
+	/** @brief Error performing Auto CMD12. */
+	kSDIOReturnAutoCMD12Error       = 0x406,
+	
+	/** @brief HC not supplying power to card. */
+	kSDIOReturnCurrentLimitError    = 0x407,
+	
+	/** @brief Vendor-specific error. */
+	kSDIOReturnVendorError          = 0x408,
+	
+	/** @brief Device in reset. */
+	kSDIOReturnInReset              = 0x409,
+	
+	/** @brief Block never signaled command complete. */
+	kSDIOReturnNoCmdComplete        = 0x40A,
+	
+	/** @brief Block never signaled transfer complete. */
+	kSDIOReturnNoTransferComplete   = 0x40B,
+	
+	/** @brief DMA transfer timed out. */
+	kSDIOReturnDMATimeout           = 0x40C,
+	
+	
+// Card Errors
+	
+	/** @brief General Card Error. */
+	kSDIOReturnCardError            = 0x500,
+	
+	/** @brief Failed because no card is inserted. */
+	kSDIOReturnNoCard               = 0x501,
+	
+	/** @brief Failed because the card was ejected. */
+	kSDIOReturnCardEjected          = 0x502,
+	
+	/** @brief Failed because card is write protected. */
+	kSDIOReturnWriteProtected       = 0x503,
+	
+	
+// Problems on SDIO Command Line
+	
+	/** @brief General SDIO Cmd line error. */
+	kSDIOReturnCmdError             = 0x600,
+	
+	/** @brief SDIO Cmd line is busy. */
+	kSDIOReturnCmdLineBusy          = 0x601,
+	
+	/** @brief SDIO Cmd line's signal level is incorrect. */
+	kSDIOReturnCmdSignalInvalid     = 0x602,
+	
+	/** @brief Command index error in response. */
+	kSDIOReturnCmdIndexError        = 0x603,
+	
+	/** @brief Conflict on SDIO Command Line. */
+	kSDIOReturnCmdLineConflict      = 0x604,
+	
+	/** @brief SDIO Cmd failed with a CRC error. */
+	kSDIOReturnCmdCRCError          = 0x605,
+	
+	/** @brief SDIO Cmd failed with a End Bit error. */
+	kSDIOReturnCmdEndBitError       = 0x606,
+	
+	/** @brief SDIO Cmd Timed out (no response. */
+	kSDIOReturnCmdTimeout           = 0x666,
+	
+	
+// Problems on SDIO Data Line
+	
+	/** @brief General SDIO Data Line Error. */
+	kSDIOReturnDataError            = 0x700,
+	
+	/** @brief SDIO Data line is busy. */
+	kSDIOReturnDataLineBusy         = 0x701,
+	
+	/** @brief SDIO Data line's signal level is incorrect. */
+	kSDIOReturnDataSignalInvalid    = 0x702,
+	
+	/** @brief SDIO Data failed with a CRC error. */
+	kSDIOReturnDataCRCError         = 0x703,
+	
+	/** @brief SDIO Data failed with a CRC error. */
+	kSDIOReturnDataEndBitError      = 0x704,
+	
+	/** @brief SDIO Data Timed out (no response. */
+	kSDIOReturnDataTimeout          = 0x705,
+};
+
+typedef enum SDIOReturn SDIOReturn_t;
+
+
+
+__END_DECLS
+
+
+#endif /* IOSDIOFamily_sdio_types_h */
+
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageControllerCharacteristics.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageControllerCharacteristics.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageControllerCharacteristics.h	2020-06-06 05:06:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageControllerCharacteristics.h	2020-07-17 02:24:42.000000000 -0400
@@ -24,6 +24,7 @@
 #ifndef _IOKIT_IO_STORAGE_CONTROLLER_CHARACTERISTICS_H_
 #define _IOKIT_IO_STORAGE_CONTROLLER_CHARACTERISTICS_H_
 
+#include <TargetConditionals.h>
 
 /*
  *	Controller Characteristics - Characteristics defined for controllers.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageDeviceCharacteristics.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageDeviceCharacteristics.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageDeviceCharacteristics.h	2020-06-06 05:06:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageDeviceCharacteristics.h	2020-07-17 02:24:41.000000000 -0400
@@ -24,6 +24,8 @@
 #ifndef _IOKIT_IO_STORAGE_DEVICE_CHARACTERISTICS_H_
 #define _IOKIT_IO_STORAGE_DEVICE_CHARACTERISTICS_H_
 
+#include <TargetConditionals.h>
+
 #if TARGET_OS_DRIVERKIT
 #include <DriverKit/storage/IOStorageProtocolCharacteristics.h>
 #else
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageProtocolCharacteristics.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageProtocolCharacteristics.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageProtocolCharacteristics.h	2020-06-06 05:06:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorageProtocolCharacteristics.h	2020-07-17 02:24:42.000000000 -0400
@@ -24,6 +24,8 @@
 #ifndef _IOKIT_IO_STORAGE_PROTOCOL_CHARACTERISTICS_H_
 #define _IOKIT_IO_STORAGE_PROTOCOL_CHARACTERISTICS_H_
 
+#include <TargetConditionals.h>
+
 #if TARGET_OS_DRIVERKIT
 #include <DriverKit/storage/IOStorageControllerCharacteristics.h>
 #else
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/AppleUSBHostBulkHIDDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/AppleUSBHostBulkHIDDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/AppleUSBHostBulkHIDDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/AppleUSBHostBulkHIDDevice.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,54 @@
+/*
+ * Copyright (c) 2020 Apple Computer, Inc. All rights reserved.
+ *
+ * @APPLE_LICENSE_HEADER_START@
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
+#ifndef APPLEUSBHOSTBULKHIDDEVICE_H
+#define APPLEUSBHOSTBULKHIDDEVICE_H
+
+#include <IOKit/usb/IOUSBHostHIDDevice.h>
+
+/*!
+ @class AppleUSBHostBulkHIDDevice
+ @abstract Driver that matches to USB HID devices, adds support for using USB Bulk pipes for HID Devices
+ @discussion This class extends HID Devices to use USB Bulk pipes is available.
+ */
+class AppleUSBHostBulkHIDDevice : public IOUSBHostHIDDevice
+{
+    OSDeclareDefaultStructors(AppleUSBHostBulkHIDDevice);
+
+private:
+    typedef struct
+    {
+        uint8_t             _bInterfaceNumber;
+        IOUSBHostPipe      *_inputPipe;
+        IOUSBHostPipe      *_outputPipe;
+        uint32_t            _outputMaxSize;
+    } AppleUSBBulkHidExpansionData;
+
+    AppleUSBBulkHidExpansionData *_expansionData;
+
+public:
+    virtual bool handleStart(IOService *provider) APPLE_KEXT_OVERRIDE;
+    virtual void free() APPLE_KEXT_OVERRIDE;
+};
+
+
+#endif /* APPLEUSBHOSTBULKHIDDEVICE_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h	2020-06-13 20:57:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h	2020-07-17 06:24:26.000000000 -0400
@@ -219,6 +219,7 @@
 #define kUSBLegacyMessagePortHasBeenResumed           iokit_usblegacy_err_msg(0x0b) // 0xe000400b  Apple Internal use only. Message sent by an IOUSBDevice indicating the completion of a power change on the compatibility service
 #define kUSBHostMessageOvercurrentCondition           iokit_usblegacy_err_msg(0x13) // 0xe0004013  Apple Internal use only.  Message sent to the clients of the device's hub parent, when a device causes an overcurrent condition.  The message argument contains the locationID of the device
 #define kUSBHostMessageNotEnoughPower                 iokit_usblegacy_err_msg(0x14) // 0xe0004014  Apple Internal use only.  Message sent to the clients of the device's hub parent, when a device causes an low power notice to be displayed.  The message argument contains the locationID of the device
+#define kIOUSBHostMessageReallocateExtraCurrent       iokit_usblegacy_err_msg(0x18) // 0xe0004018  Message to ask any clients using extra current to attempt to allocate it some more
 #define kUSBHostMessageEndpointCountExceeded          iokit_usblegacy_err_msg(0x19) // 0xe0004019  Apple Internal use only.  Message sent to a device when endpoints cannot be created because the USB controller ran out of resources
 #define kUSBHostMessageDeviceCountExceeded            iokit_usblegacy_err_msg(0x1a) // 0xe000401a  Apple Internal use only.  Message sent by a hub when a device cannot be enumerated because the USB controller ran out of resources
 #define kUSBHostMessageUnsupportedConfiguration       iokit_usblegacy_err_msg(0x1c) // 0xe000401c  Apple Internal use only.  Message sent to the clients of the device when a device is not supported in the current configuration.  The message argument contains the locationID of the device
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamilyDefinitions.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamilyDefinitions.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamilyDefinitions.h	2020-06-13 20:57:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamilyDefinitions.h	2020-07-17 02:24:42.000000000 -0400
@@ -196,6 +196,7 @@
 #define kUSBHostPropertyForcePower                              "UsbForcePower"
 #define kUSBHostPropertyForceLinkSpeed                          "UsbLinkSpeed"
 #define kUSBHostPropertyForceHardwareException                  "UsbHardwareException"
+#define kUSBHostPropertyAllowSoftRetry                          "UsbAllowSoftRetry"
 
 #define kUSBHostDevicePropertyVendorString                      "kUSBVendorString"
 #define kUSBHostDevicePropertySerialNumberString                "kUSBSerialNumberString"
@@ -240,6 +241,7 @@
 #define kUSBHostPortPropertyPortNumber                          "port"
 #define kUSBHostPortPropertyRemovable                           "removable"
 #define kUSBHostPortPropertyTestMode                            "kUSBTestMode"
+#define kUSBHostPortPropertyUsb3ComplianceMode                  "kUSBHostPortPropertyUsb3ComplianceMode"
 #define kUSBHostPortPropertySimulateInterrupt                   "kUSBSimulateInterrupt"
 #define kUSBHostPortPropertyBusCurrentAllocation                "kUSBBusCurrentAllocation"
 #define kUSBHostPortPropertyBusCurrentSleepAllocation           "kUSBBusCurrentSleepAllocation"
@@ -274,6 +276,7 @@
 #define kUSBHostControllerPropertyDisableUSB2LPM                "kUSBHostControllerDisableUSB2LPM"      // OSBoolean true to disable USB2 LPM on a given controller
 #define kUSBHostControllerPropertyDisableWakeSources            "UsbHostControllerDisableWakeSources"   // OSBoolean true to disable connect/disconnect/overcurrent wake sources
 #define kUSBHostControllerPropertyPersistFullSpeedIsochronous   "UsbHostControllerPersistFullSpeedIsochronous"  // OSBoolean true to reduce commands related to full-speed isochronous endpoints
+#define kUSBHostControllerPropertyDeferRegisterService          "UsbHostControllerDeferRegisterService" // OSBoolean true to defer registerService call by base class during start
 
 #define kUSBHostPortPropertyExternalDeviceResetController       "kUSBHostPortExternalDeviceResetController"
 #define kUSBHostPortPropertyExternalDevicePowerController       "kUSBHostPortExternalDevicePowerController"
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostIOSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostIOSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostIOSource.h	2020-06-13 20:57:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostIOSource.h	2020-07-17 06:24:26.000000000 -0400
@@ -395,6 +395,7 @@
         tPacketFilterMetadata             _metadata;
         void*                             _dkMemoryDescriptorRing;
         IOCommandGate*                    _controllerCommandGate;
+        uint32_t                          _ioSourceSignature;
     };
     
     tExpansionData* _expansionData;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/PCIDriverKit/IOPCIDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/PCIDriverKit/IOPCIDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/PCIDriverKit/IOPCIDevice.h	2020-06-13 20:52:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/PCIDriverKit/IOPCIDevice.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOPCIDevice.iig */
+/* iig(DriverKit-106) generated from IOPCIDevice.iig */
 
 /* IOPCIDevice.iig:1-35 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/TargetConditionals.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/TargetConditionals.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/TargetConditionals.h	2020-06-29 19:05:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/TargetConditionals.h	2020-07-17 06:22:30.000000000 -0400
@@ -133,7 +133,9 @@
     #if __has_builtin(__is_target_environment)
 
     /* “-target=x86_64-apple-ios12-macabi” */
-    #if __is_target_arch(x86_64) && __is_target_vendor(apple) && __is_target_os(ios) && __is_target_environment(macabi)
+    /* “-target=arm64-apple-ios12-macabi” */
+    /* “-target=arm64e-apple-ios12-macabi” */
+    #if (__is_target_arch(x86_64) || __is_target_arch(arm64) || __is_target_arch(arm64e)) && __is_target_vendor(apple) && __is_target_os(ios) && __is_target_environment(macabi)
         #define TARGET_OS_OSX               0
         #define TARGET_OS_IPHONE            1
         #define TARGET_OS_IOS               1
@@ -173,7 +175,9 @@
     #endif 
 
     /* -target=x86_64-apple-driverkit19.0 */
-    #if __is_target_arch(x86_64) && __is_target_vendor(apple) && __is_target_os(driverkit)
+    /* -target=arm64-apple-driverkit19.0 */
+    /* -target=arm64e-apple-driverkit19.0 */
+    #if (__is_target_arch(x86_64) || __is_target_arch(arm64) || __is_target_arch(arm64e)) && __is_target_vendor(apple) && __is_target_os(driverkit)
         #define TARGET_OS_OSX               0
         #define TARGET_OS_IPHONE            0
         #define TARGET_OS_IOS               0
@@ -231,7 +235,8 @@
     
     #define TARGET_IPHONE_SIMULATOR     TARGET_OS_SIMULATOR /* deprecated */
     #define TARGET_OS_NANO              TARGET_OS_WATCH /* deprecated */ 
-    #define TARGET_ABI_USES_IOS_VALUES  (TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST)
+
+    #define TARGET_ABI_USES_IOS_VALUES  (!TARGET_CPU_X86_64 || (TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST))
     #if defined(__ppc__)
         #define TARGET_CPU_PPC          1
         #define TARGET_CPU_PPC64        0
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostDevice.h	2020-06-06 05:42:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostDevice.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUSBHostDevice.iig */
+/* iig(DriverKit-106) generated from IOUSBHostDevice.iig */
 
 /* IOUSBHostDevice.iig:1-38 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostFamilyDefinitions.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostFamilyDefinitions.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostFamilyDefinitions.h	2020-06-13 20:57:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostFamilyDefinitions.h	2020-07-17 02:24:42.000000000 -0400
@@ -196,6 +196,7 @@
 #define kUSBHostPropertyForcePower                              "UsbForcePower"
 #define kUSBHostPropertyForceLinkSpeed                          "UsbLinkSpeed"
 #define kUSBHostPropertyForceHardwareException                  "UsbHardwareException"
+#define kUSBHostPropertyAllowSoftRetry                          "UsbAllowSoftRetry"
 
 #define kUSBHostDevicePropertyVendorString                      "kUSBVendorString"
 #define kUSBHostDevicePropertySerialNumberString                "kUSBSerialNumberString"
@@ -240,6 +241,7 @@
 #define kUSBHostPortPropertyPortNumber                          "port"
 #define kUSBHostPortPropertyRemovable                           "removable"
 #define kUSBHostPortPropertyTestMode                            "kUSBTestMode"
+#define kUSBHostPortPropertyUsb3ComplianceMode                  "kUSBHostPortPropertyUsb3ComplianceMode"
 #define kUSBHostPortPropertySimulateInterrupt                   "kUSBSimulateInterrupt"
 #define kUSBHostPortPropertyBusCurrentAllocation                "kUSBBusCurrentAllocation"
 #define kUSBHostPortPropertyBusCurrentSleepAllocation           "kUSBBusCurrentSleepAllocation"
@@ -274,6 +276,7 @@
 #define kUSBHostControllerPropertyDisableUSB2LPM                "kUSBHostControllerDisableUSB2LPM"      // OSBoolean true to disable USB2 LPM on a given controller
 #define kUSBHostControllerPropertyDisableWakeSources            "UsbHostControllerDisableWakeSources"   // OSBoolean true to disable connect/disconnect/overcurrent wake sources
 #define kUSBHostControllerPropertyPersistFullSpeedIsochronous   "UsbHostControllerPersistFullSpeedIsochronous"  // OSBoolean true to reduce commands related to full-speed isochronous endpoints
+#define kUSBHostControllerPropertyDeferRegisterService          "UsbHostControllerDeferRegisterService" // OSBoolean true to defer registerService call by base class during start
 
 #define kUSBHostPortPropertyExternalDeviceResetController       "kUSBHostPortExternalDeviceResetController"
 #define kUSBHostPortPropertyExternalDevicePowerController       "kUSBHostPortExternalDevicePowerController"
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostInterface.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostInterface.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostInterface.h	2020-06-06 05:42:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostInterface.h	2020-07-17 02:24:47.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUSBHostInterface.iig */
+/* iig(DriverKit-106) generated from IOUSBHostInterface.iig */
 
 /* IOUSBHostInterface.iig:1-39 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostPipe.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostPipe.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostPipe.h	2020-06-13 20:57:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/USBDriverKit/IOUSBHostPipe.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUSBHostPipe.iig */
+/* iig(DriverKit-106) generated from IOUSBHostPipe.iig */
 
 /* IOUSBHostPipe.iig:1-95 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_limits.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_limits.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_limits.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_limits.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,9 @@
+/*
+ * Copyright (c) 2004-2007 Apple Inc. All rights reserved.
+ */
+#ifndef _ARM__LIMITS_H_
+#define _ARM__LIMITS_H_
+
+#define __DARWIN_CLK_TCK                100     /* ticks per second */
+
+#endif  /* _ARM__LIMITS_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_mcontext.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_mcontext.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_mcontext.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_mcontext.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,91 @@
+/*
+ * Copyright (c) 2003-2012 Apple Inc. All rights reserved.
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
+#ifndef __ARM_MCONTEXT_H_
+#define __ARM_MCONTEXT_H_
+
+#include <sys/cdefs.h> /* __DARWIN_UNIX03 */
+#include <sys/appleapiopts.h>
+#include <mach/machine/_structs.h>
+
+#ifndef _STRUCT_MCONTEXT32
+#if __DARWIN_UNIX03
+#define _STRUCT_MCONTEXT32        struct __darwin_mcontext32
+_STRUCT_MCONTEXT32
+{
+	_STRUCT_ARM_EXCEPTION_STATE     __es;
+	_STRUCT_ARM_THREAD_STATE        __ss;
+	_STRUCT_ARM_VFP_STATE           __fs;
+};
+
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_MCONTEXT32        struct mcontext32
+_STRUCT_MCONTEXT32
+{
+	_STRUCT_ARM_EXCEPTION_STATE     es;
+	_STRUCT_ARM_THREAD_STATE        ss;
+	_STRUCT_ARM_VFP_STATE           fs;
+};
+
+#endif /* __DARWIN_UNIX03 */
+#endif /* _STRUCT_MCONTEXT32 */
+
+
+#ifndef _STRUCT_MCONTEXT64
+#if __DARWIN_UNIX03
+#define _STRUCT_MCONTEXT64      struct __darwin_mcontext64
+_STRUCT_MCONTEXT64
+{
+	_STRUCT_ARM_EXCEPTION_STATE64   __es;
+	_STRUCT_ARM_THREAD_STATE64      __ss;
+	_STRUCT_ARM_NEON_STATE64        __ns;
+};
+
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_MCONTEXT64      struct mcontext64
+_STRUCT_MCONTEXT64
+{
+	_STRUCT_ARM_EXCEPTION_STATE64   es;
+	_STRUCT_ARM_THREAD_STATE64      ss;
+	_STRUCT_ARM_NEON_STATE64        ns;
+};
+#endif /* __DARWIN_UNIX03 */
+#endif /* _STRUCT_MCONTEXT32 */
+
+#ifndef _MCONTEXT_T
+#define _MCONTEXT_T
+#if defined(__arm64__)
+typedef _STRUCT_MCONTEXT64      *mcontext_t;
+#define _STRUCT_MCONTEXT _STRUCT_MCONTEXT64
+#else
+typedef _STRUCT_MCONTEXT32      *mcontext_t;
+#define _STRUCT_MCONTEXT        _STRUCT_MCONTEXT32
+#endif
+#endif /* _MCONTEXT_T */
+
+#endif /* __ARM_MCONTEXT_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_param.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_param.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_param.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_param.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,22 @@
+/*
+ * Copyright (c) 2006-2007 Apple Inc. All rights reserved.
+ */
+
+#ifndef _ARM__PARAM_H_
+#define _ARM__PARAM_H_
+
+#include <arm/_types.h>
+
+/*
+ * Round p (pointer or byte index) up to a correctly-aligned value for all
+ * data types (int, long, ...).   The result is unsigned int and must be
+ * cast to any desired pointer type.
+ */
+#define __DARWIN_ALIGNBYTES     (sizeof(__darwin_size_t) - 1)
+#define __DARWIN_ALIGN(p)       ((__darwin_size_t)((__darwin_size_t)(p) + __DARWIN_ALIGNBYTES) &~ __DARWIN_ALIGNBYTES)
+
+#define      __DARWIN_ALIGNBYTES32     (sizeof(__uint32_t) - 1)
+#define       __DARWIN_ALIGN32(p)       ((__darwin_size_t)((__darwin_size_t)(p) + __DARWIN_ALIGNBYTES32) &~ __DARWIN_ALIGNBYTES32)
+
+
+#endif /* _ARM__PARAM_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_types.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/_types.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,98 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
+ */
+#ifndef _BSD_ARM__TYPES_H_
+#define _BSD_ARM__TYPES_H_
+
+/*
+ * This header file contains integer types.  It's intended to also contain
+ * flotaing point and other arithmetic types, as needed, later.
+ */
+
+#ifdef __GNUC__
+typedef __signed char           __int8_t;
+#else   /* !__GNUC__ */
+typedef char                    __int8_t;
+#endif  /* !__GNUC__ */
+typedef unsigned char           __uint8_t;
+typedef short                   __int16_t;
+typedef unsigned short          __uint16_t;
+typedef int                     __int32_t;
+typedef unsigned int            __uint32_t;
+typedef long long               __int64_t;
+typedef unsigned long long      __uint64_t;
+
+typedef long                    __darwin_intptr_t;
+typedef unsigned int            __darwin_natural_t;
+
+/*
+ * The rune type below is declared to be an ``int'' instead of the more natural
+ * ``unsigned long'' or ``long''.  Two things are happening here.  It is not
+ * unsigned so that EOF (-1) can be naturally assigned to it and used.  Also,
+ * it looks like 10646 will be a 31 bit standard.  This means that if your
+ * ints cannot hold 32 bits, you will be in trouble.  The reason an int was
+ * chosen over a long is that the is*() and to*() routines take ints (says
+ * ANSI C), but they use __darwin_ct_rune_t instead of int.  By changing it
+ * here, you lose a bit of ANSI conformance, but your programs will still
+ * work.
+ *
+ * NOTE: rune_t is not covered by ANSI nor other standards, and should not
+ * be instantiated outside of lib/libc/locale.  Use wchar_t.  wchar_t and
+ * rune_t must be the same type.  Also wint_t must be no narrower than
+ * wchar_t, and should also be able to hold all members of the largest
+ * character set plus one extra value (WEOF). wint_t must be at least 16 bits.
+ */
+
+typedef int                     __darwin_ct_rune_t;     /* ct_rune_t */
+
+/*
+ * mbstate_t is an opaque object to keep conversion state, during multibyte
+ * stream conversions.  The content must not be referenced by user programs.
+ */
+typedef union {
+	char            __mbstate8[128];
+	long long       _mbstateL;                      /* for alignment */
+} __mbstate_t;
+
+typedef __mbstate_t             __darwin_mbstate_t;     /* mbstate_t */
+
+#if defined(__PTRDIFF_TYPE__)
+typedef __PTRDIFF_TYPE__        __darwin_ptrdiff_t;     /* ptr1 - ptr2 */
+#elif defined(__LP64__)
+typedef long                    __darwin_ptrdiff_t;     /* ptr1 - ptr2 */
+#else
+typedef int                     __darwin_ptrdiff_t;     /* ptr1 - ptr2 */
+#endif /* __GNUC__ */
+
+#if defined(__SIZE_TYPE__)
+typedef __SIZE_TYPE__           __darwin_size_t;        /* sizeof() */
+#else
+typedef unsigned long           __darwin_size_t;        /* sizeof() */
+#endif
+
+#if (__GNUC__ > 2)
+typedef __builtin_va_list       __darwin_va_list;       /* va_list */
+#else
+typedef void *                  __darwin_va_list;       /* va_list */
+#endif
+
+#if defined(__WCHAR_TYPE__)
+typedef __WCHAR_TYPE__          __darwin_wchar_t;       /* wchar_t */
+#else
+typedef __darwin_ct_rune_t      __darwin_wchar_t;       /* wchar_t */
+#endif
+
+typedef __darwin_wchar_t        __darwin_rune_t;        /* rune_t */
+
+#if defined(__WINT_TYPE__)
+typedef __WINT_TYPE__           __darwin_wint_t;        /* wint_t */
+#else
+typedef __darwin_ct_rune_t      __darwin_wint_t;        /* wint_t */
+#endif
+
+typedef unsigned long           __darwin_clock_t;       /* clock() */
+typedef __uint32_t              __darwin_socklen_t;     /* socklen_t (duh) */
+typedef long                    __darwin_ssize_t;       /* byte count or error */
+typedef long                    __darwin_time_t;        /* time() */
+
+#endif  /* _BSD_ARM__TYPES_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/arch.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/arch.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/arch.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/arch.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,67 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+#ifndef _ARM_ARCH_H
+#define _ARM_ARCH_H
+
+/* Collect the __ARM_ARCH_*__ compiler flags into something easier to use. */
+#if defined (__ARM_ARCH_7A__) || defined (__ARM_ARCH_7S__) || defined (__ARM_ARCH_7F__) || defined (__ARM_ARCH_7K__)
+#define _ARM_ARCH_7
+#endif
+
+#if defined (_ARM_ARCH_7) || defined (__ARM_ARCH_6K__) || defined (__ARM_ARCH_6ZK__)
+#define _ARM_ARCH_6K
+#endif
+
+#if defined (_ARM_ARCH_7) || defined (__ARM_ARCH_6Z__) || defined (__ARM_ARCH_6ZK__)
+#define _ARM_ARCH_6Z
+#endif
+
+#if defined (__ARM_ARCH_6__) || defined (__ARM_ARCH_6J__) || \
+        defined (_ARM_ARCH_6Z) || defined (_ARM_ARCH_6K)
+#define _ARM_ARCH_6
+#endif
+
+#if defined (_ARM_ARCH_6) || defined (__ARM_ARCH_5E__) || \
+        defined (__ARM_ARCH_5TE__) || defined (__ARM_ARCH_5TEJ__)
+#define _ARM_ARCH_5E
+#endif
+
+#if defined (_ARM_ARCH_5E) || defined (__ARM_ARCH_5__) || \
+        defined (__ARM_ARCH_5T__)
+#define _ARM_ARCH_5
+#endif
+
+#if defined (_ARM_ARCH_5) || defined (__ARM_ARCH_4T__)
+#define _ARM_ARCH_4T
+#endif
+
+#if defined (_ARM_ARCH_4T) || defined (__ARM_ARCH_4__)
+#define _ARM_ARCH_4
+#endif
+
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/atomic.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/atomic.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/atomic.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/atomic.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,69 @@
+/*
+ * Copyright (c) 2015-2018 Apple Inc. All rights reserved.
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
+#ifndef _MACHINE_ATOMIC_H
+#error "Do not include <arm/atomic.h> directly, use <machine/atomic.h>"
+#endif
+
+#ifndef _ARM_ATOMIC_H_
+#define _ARM_ATOMIC_H_
+
+#include <mach/boolean.h>
+
+// Parameter for __builtin_arm_dmb
+#define DMB_OSHLD       0x1
+#define DMB_OSHST       0x2
+#define DMB_OSH         0x3
+#define DMB_NSHLD       0x5
+#define DMB_NSHST       0x6
+#define DMB_NSH         0x7
+#define DMB_ISHLD       0x9
+#define DMB_ISHST       0xa
+#define DMB_ISH         0xb
+#define DMB_LD          0xd
+#define DMB_ST          0xe
+#define DMB_SY          0xf
+
+// Parameter for __builtin_arm_dsb
+#define DSB_OSHLD       0x1
+#define DSB_OSHST       0x2
+#define DSB_OSH         0x3
+#define DSB_NSHLD       0x5
+#define DSB_NSHST       0x6
+#define DSB_NSH         0x7
+#define DSB_ISHLD       0x9
+#define DSB_ISHST       0xa
+#define DSB_ISH         0xb
+#define DSB_LD          0xd
+#define DSB_ST          0xe
+#define DSB_SY          0xf
+
+// Parameter for __builtin_arm_isb
+#define ISB_SY          0xf
+
+#endif // _ARM_ATOMIC_H_
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/cpuid.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/cpuid.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/cpuid.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/cpuid.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,252 @@
+/*
+ * Copyright (c) 2007-2016 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+
+/*
+ * ARM CPU identification
+ */
+
+#ifndef _MACHINE_CPUID_H_
+#define _MACHINE_CPUID_H_
+
+#include <stdint.h>
+#include <mach/boolean.h>
+#include <machine/machine_cpuid.h>
+
+typedef struct {
+	uint32_t arm_rev : 4,  /* 00:03 revision number */
+	    arm_part         : 12,/* 04:15 primary part number */
+	    arm_arch         : 4,/* 16:19 architecture */
+	    arm_variant      : 4,/* 20:23 variant  */
+	    arm_implementor  : 8;/* 24:31 implementor (0x41) */
+} arm_cpuid_bits_t;
+
+typedef union {
+	arm_cpuid_bits_t arm_info; /* ARM9xx,  ARM11xx, and later processors */
+	uint32_t         value;
+} arm_cpu_info_t;
+
+/* Implementor codes */
+#define CPU_VID_ARM      0x41 // ARM Limited
+#define CPU_VID_DEC      0x44 // Digital Equipment Corporation
+#define CPU_VID_MOTOROLA 0x4D // Motorola - Freescale Semiconductor Inc.
+#define CPU_VID_MARVELL  0x56 // Marvell Semiconductor Inc.
+#define CPU_VID_INTEL    0x69 // Intel ARM parts.
+#define CPU_VID_APPLE    0x61 // Apple Inc.
+
+
+/* ARM Architecture Codes */
+
+#define CPU_ARCH_ARMv4    0x1 /* ARMv4 */
+#define CPU_ARCH_ARMv4T   0x2 /* ARMv4 + Thumb */
+#define CPU_ARCH_ARMv5    0x3 /* ARMv5 */
+#define CPU_ARCH_ARMv5T   0x4 /* ARMv5 + Thumb */
+#define CPU_ARCH_ARMv5TE  0x5 /* ARMv5 + Thumb + Extensions(?) */
+#define CPU_ARCH_ARMv5TEJ 0x6 /* ARMv5 + Thumb + Extensions(?) + //Jazelle(?) XXX */
+#define CPU_ARCH_ARMv6    0x7 /* ARMv6 */
+#define CPU_ARCH_ARMv7    0x8 /* ARMv7 */
+#define CPU_ARCH_ARMv7f   0x9 /* ARMv7 for Cortex A9 */
+#define CPU_ARCH_ARMv7s   0xa /* ARMv7 for Swift */
+#define CPU_ARCH_ARMv7k   0xb /* ARMv7 for Cortex A7 */
+
+#define CPU_ARCH_ARMv8    0xc /* Subtype for CPU_TYPE_ARM64 */
+
+#define CPU_ARCH_ARMv8E   0xd /* ARMv8.3a + Apple Private ISA Subtype for CPU_TYPE_ARM64 */
+
+/* special code indicating we need to look somewhere else for the architecture version */
+#define CPU_ARCH_EXTENDED 0xF
+
+/* ARM Part Numbers */
+/*
+ * XXX: ARM Todo
+ * Fill out these part numbers more completely
+ */
+
+/* ARM9 (ARMv4T architecture) */
+#define CPU_PART_920T               0x920
+#define CPU_PART_926EJS             0x926 /* ARM926EJ-S */
+
+/* ARM11  (ARMv6 architecture) */
+#define CPU_PART_1136JFS            0xB36 /* ARM1136JF-S or ARM1136J-S */
+#define CPU_PART_1176JZFS           0xB76 /* ARM1176JZF-S */
+
+/* G1 (ARMv7 architecture) */
+#define CPU_PART_CORTEXA5           0xC05
+
+/* M7 (ARMv7 architecture) */
+#define CPU_PART_CORTEXA7           0xC07
+
+/* H2 H3 (ARMv7 architecture) */
+#define CPU_PART_CORTEXA8           0xC08
+
+/* H4 (ARMv7 architecture) */
+#define CPU_PART_CORTEXA9           0xC09
+
+/* H5 (SWIFT architecture) */
+#define CPU_PART_SWIFT              0x0
+
+/* H6 (ARMv8 architecture) */
+#define CPU_PART_CYCLONE            0x1
+
+/* H7 (ARMv8 architecture) */
+#define CPU_PART_TYPHOON            0x2
+
+/* H7G (ARMv8 architecture) */
+#define CPU_PART_TYPHOON_CAPRI      0x3
+
+/* H8 (ARMv8 architecture) */
+#define CPU_PART_TWISTER            0x4
+
+/* H8G H8M (ARMv8 architecture) */
+#define CPU_PART_TWISTER_ELBA_MALTA 0x5
+
+/* H9 (ARMv8 architecture) */
+#define CPU_PART_HURRICANE          0x6
+
+/* H9G (ARMv8 architecture) */
+#define CPU_PART_HURRICANE_MYST     0x7
+
+/* H10 p-Core (ARMv8 architecture) */
+#define CPU_PART_MONSOON            0x8
+
+/* H10 e-Core (ARMv8 architecture) */
+#define CPU_PART_MISTRAL            0x9
+
+/* H11 p-Core (ARMv8 architecture) */
+#define CPU_PART_VORTEX             0xB
+
+/* H11 e-Core (ARMv8 architecture) */
+#define CPU_PART_TEMPEST            0xC
+
+/* M9 e-Core (ARMv8 architecture) */
+#define CPU_PART_TEMPEST_M9         0xF
+
+/* H11G p-Core (ARMv8 architecture) */
+#define CPU_PART_VORTEX_ARUBA       0x10
+
+/* H11G e-Core (ARMv8 architecture) */
+#define CPU_PART_TEMPEST_ARUBA      0x11
+
+/* H12 p-Core (ARMv8 architecture) */
+#define CPU_PART_LIGHTNING          0x12
+
+/* H12 e-Core (ARMv8 architecture) */
+#define CPU_PART_THUNDER            0x13
+
+
+
+/* Cache type identification */
+
+/* Supported Cache Types */
+typedef enum {
+	CACHE_WRITE_THROUGH,
+	CACHE_WRITE_BACK,
+	CACHE_READ_ALLOCATION,
+	CACHE_WRITE_ALLOCATION,
+	CACHE_UNKNOWN
+} cache_type_t;
+
+typedef struct {
+	boolean_t    c_unified;          /* unified I & D cache? */
+	uint32_t     c_isize;            /* in Bytes (ARM caches can be 0.5 KB) */
+	boolean_t    c_i_ppage;          /* protected page restriction for I cache
+	                                  * (see B6-11 in ARM DDI 0100I document). */
+	uint32_t     c_dsize;            /* in Bytes (ARM caches can be 0.5 KB) */
+	boolean_t    c_d_ppage;          /* protected page restriction for I cache
+	                                  * (see B6-11 in ARM DDI 0100I document). */
+	cache_type_t c_type;             /* WB or WT */
+	uint32_t     c_linesz;           /* number of bytes */
+	uint32_t     c_assoc;            /* n-way associativity */
+	uint32_t     c_l2size;           /* L2 size, if present */
+	uint32_t     c_bulksize_op;      /* bulk operation size limit. 0 if disabled */
+	uint32_t     c_inner_cache_size; /* inner dache size */
+} cache_info_t;
+
+typedef struct {
+	uint32_t
+	    RB:4, /* 3:0 - 32x64-bit media register bank supported: 0x2 */
+	    SP:4, /* 7:4 - Single precision supported in VFPv3: 0x2 */
+	    DP:4, /* 8:11 - Double precision supported in VFPv3: 0x2 */
+	    TE:4, /* 12-15 - Only untrapped exception handling can be selected: 0x0 */
+	    D:4, /* 19:16 - VFP hardware divide supported: 0x1 */
+	    SR:4, /* 23:20 - VFP hardware square root supported: 0x1 */
+	    SV:4, /* 27:24 - VFP short vector supported: 0x1 */
+	    RM:4; /* 31:28 - All VFP rounding modes supported: 0x1 */
+} arm_mvfr0_t;
+
+typedef union {
+	arm_mvfr0_t bits;
+	uint32_t    value;
+} arm_mvfr0_info_t;
+
+typedef struct {
+	uint32_t
+	    FZ:4, /* 3:0 - Full denormal arithmetic supported for VFP: 0x1 */
+	    DN:4, /* 7:4 - Propagation of NaN values supported for VFP: 0x1 */
+	    LS:4, /* 11:8 - Load/store instructions supported for NEON: 0x1 */
+	    I:4, /* 15:12 - Integer instructions supported for NEON: 0x1 */
+	    SP:4, /* 19:16 - Single precision floating-point instructions supported for NEON: 0x1 */
+	    HPFP:4, /* 23:20 - Half precision floating-point instructions supported */
+	    RSVP:8; /* 31:24 - Reserved */
+} arm_mvfr1_t;
+
+typedef union {
+	arm_mvfr1_t bits;
+	uint32_t    value;
+} arm_mvfr1_info_t;
+
+typedef struct {
+	uint32_t neon;
+	uint32_t neon_hpfp;
+	uint32_t neon_fp16;
+} arm_mvfp_info_t;
+
+#ifdef __cplusplus
+extern "C" {
+#endif /* __cplusplus */
+
+extern void do_cpuid(void);
+extern arm_cpu_info_t *cpuid_info(void);
+extern int cpuid_get_cpufamily(void);
+
+extern void do_debugid(void);
+extern arm_debug_info_t *arm_debug_info(void);
+
+extern void do_cacheid(void);
+extern cache_info_t *cache_info(void);
+
+extern void do_mvfpid(void);
+extern arm_mvfp_info_t *arm_mvfp_info(void);
+
+#ifdef __cplusplus
+}
+#endif /* __cplusplus */
+
+#endif // _MACHINE_CPUID_H_
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/cpuid_internal.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/cpuid_internal.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/cpuid_internal.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/cpuid_internal.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,58 @@
+/*
+ * Copyright (c) 2011 Apple Inc. All rights reserved.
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
+#ifndef _ARM_CPUID_INTERNAL_H_
+#define _ARM_CPUID_INTERNAL_H_
+
+#include <arm/cpuid.h>
+#include <machine/machine_cpuid.h>
+
+void machine_do_debugid(void);
+arm_debug_info_t *machine_arm_debug_info(void);
+
+void machine_do_mvfpid(void);
+arm_mvfp_info_t *machine_arm_mvfp_info(void);
+
+uint32_t machine_read_midr(void);
+uint32_t machine_read_clidr(void);
+uint32_t machine_read_ccsidr(void);
+
+typedef enum {
+	CSSELR_L1 = 0x0,
+	CSSELR_L2 = 0x2,
+	CSSELR_L3 = 0x4
+} csselr_cache_level;
+
+typedef enum {
+	CSSELR_DATA_UNIFIED = 0x0,
+	CSSELR_INSTR = 0x1
+} csselr_cache_type;
+
+void machine_write_csselr(csselr_cache_level level, csselr_cache_type type);
+
+#endif /* _ARM_CPUID_INTERNAL_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/endian.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/endian.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/endian.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/endian.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,76 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
+ */
+/*
+ * Copyright 1995 NeXT Computer, Inc. All rights reserved.
+ */
+/*
+ * Copyright (c) 1987, 1991, 1993
+ *	The Regents of the University of California.  All rights reserved.
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, this list of conditions and the following disclaimer.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. All advertising materials mentioning features or use of this software
+ *    must display the following acknowledgement:
+ *	This product includes software developed by the University of
+ *	California, Berkeley and its contributors.
+ * 4. Neither the name of the University nor the names of its contributors
+ *    may be used to endorse or promote products derived from this software
+ *    without specific prior written permission.
+ *
+ * THIS SOFTWARE IS PROVIDED BY THE REGENTS AND CONTRIBUTORS ``AS IS'' AND
+ * ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
+ * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
+ * ARE DISCLAIMED.  IN NO EVENT SHALL THE REGENTS OR CONTRIBUTORS BE LIABLE
+ * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
+ * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
+ * OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
+ * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
+ * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
+ * OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
+ * SUCH DAMAGE.
+ *
+ *	@(#)endian.h	8.1 (Berkeley) 6/11/93
+ */
+
+#ifndef _ARM__ENDIAN_H_
+#define _ARM__ENDIAN_H_
+
+#include <sys/cdefs.h>
+/*
+ * Define _NOQUAD if the compiler does NOT support 64-bit integers.
+ */
+/* #define _NOQUAD */
+
+/*
+ * Define the order of 32-bit words in 64-bit words.
+ */
+#define _QUAD_HIGHWORD 1
+#define _QUAD_LOWWORD 0
+
+/*
+ * Definitions for byte order, according to byte significance from low
+ * address to high.
+ */
+#define __DARWIN_LITTLE_ENDIAN  1234    /* LSB first: i386, vax */
+#define __DARWIN_BIG_ENDIAN     4321    /* MSB first: 68000, ibm, net */
+#define __DARWIN_PDP_ENDIAN     3412    /* LSB first in word, MSW first in long */
+
+#define __DARWIN_BYTE_ORDER     __DARWIN_LITTLE_ENDIAN
+
+
+#define LITTLE_ENDIAN   __DARWIN_LITTLE_ENDIAN
+#define BIG_ENDIAN      __DARWIN_BIG_ENDIAN
+#define PDP_ENDIAN      __DARWIN_PDP_ENDIAN
+
+#define BYTE_ORDER      __DARWIN_BYTE_ORDER
+
+#include <sys/_endian.h>
+
+#endif /* !_ARM__ENDIAN_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/limits.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/limits.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/limits.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/limits.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,110 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
+ */
+/*
+ * Copyright (c) 1988, 1993
+ *	The Regents of the University of California.  All rights reserved.
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, this list of conditions and the following disclaimer.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. All advertising materials mentioning features or use of this software
+ *    must display the following acknowledgement:
+ *	This product includes software developed by the University of
+ *	California, Berkeley and its contributors.
+ * 4. Neither the name of the University nor the names of its contributors
+ *    may be used to endorse or promote products derived from this software
+ *    without specific prior written permission.
+ *
+ * THIS SOFTWARE IS PROVIDED BY THE REGENTS AND CONTRIBUTORS ``AS IS'' AND
+ * ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
+ * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
+ * ARE DISCLAIMED.  IN NO EVENT SHALL THE REGENTS OR CONTRIBUTORS BE LIABLE
+ * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
+ * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
+ * OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
+ * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
+ * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
+ * OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
+ * SUCH DAMAGE.
+ *
+ *	@(#)limits.h	8.3 (Berkeley) 1/4/94
+ */
+
+#ifndef _ARM_LIMITS_H_
+#define _ARM_LIMITS_H_
+
+#include <sys/cdefs.h>
+#include <arm/_limits.h>
+
+#define CHAR_BIT        8               /* number of bits in a char */
+#define MB_LEN_MAX      6               /* Allow 31 bit UTF2 */
+
+#if !defined(_ANSI_SOURCE) && (!defined(_POSIX_C_SOURCE) || defined(_DARWIN_C_SOURCE))
+#define CLK_TCK         __DARWIN_CLK_TCK        /* ticks per second */
+#endif /* !_ANSI_SOURCE && (!_POSIX_C_SOURCE || _DARWIN_C_SOURCE) */
+
+/*
+ * According to ANSI (section 2.2.4.2), the values below must be usable by
+ * #if preprocessing directives.  Additionally, the expression must have the
+ * same type as would an expression that is an object of the corresponding
+ * type converted according to the integral promotions.  The subtraction for
+ * INT_MIN and LONG_MIN is so the value is not unsigned; 2147483648 is an
+ * unsigned int for 32-bit two's complement ANSI compilers (section 3.1.3.2).
+ * These numbers work for pcc as well.  The UINT_MAX and ULONG_MAX values
+ * are written as hex so that GCC will be quiet about large integer constants.
+ */
+#define SCHAR_MAX       127             /* min value for a signed char */
+#define SCHAR_MIN       (-128)          /* max value for a signed char */
+
+#define UCHAR_MAX       255             /* max value for an unsigned char */
+#define CHAR_MAX        127             /* max value for a char */
+#define CHAR_MIN        (-128)          /* min value for a char */
+
+#define USHRT_MAX       65535           /* max value for an unsigned short */
+#define SHRT_MAX        32767           /* max value for a short */
+#define SHRT_MIN        (-32768)        /* min value for a short */
+
+#define UINT_MAX        0xffffffff      /* max value for an unsigned int */
+#define INT_MAX         2147483647      /* max value for an int */
+#define INT_MIN         (-2147483647-1) /* min value for an int */
+
+#ifdef __LP64__
+#define ULONG_MAX       0xffffffffffffffffUL    /* max unsigned long */
+#define LONG_MAX        0x7fffffffffffffffL     /* max signed long */
+#define LONG_MIN        (-0x7fffffffffffffffL-1) /* min signed long */
+#else /* !__LP64__ */
+#define ULONG_MAX       0xffffffffUL    /* max unsigned long */
+#define LONG_MAX        2147483647L     /* max signed long */
+#define LONG_MIN        (-2147483647L-1) /* min signed long */
+#endif /* __LP64__ */
+
+#define ULLONG_MAX      0xffffffffffffffffULL   /* max unsigned long long */
+#define LLONG_MAX       0x7fffffffffffffffLL    /* max signed long long */
+#define LLONG_MIN       (-0x7fffffffffffffffLL-1) /* min signed long long */
+
+#if !defined(_ANSI_SOURCE)
+#ifdef __LP64__
+#define LONG_BIT        64
+#else /* !__LP64__ */
+#define LONG_BIT        32
+#endif /* __LP64__ */
+#define SSIZE_MAX       LONG_MAX        /* max value for a ssize_t */
+#define WORD_BIT        32
+
+#if (!defined(_POSIX_C_SOURCE) && !defined(_XOPEN_SOURCE)) || defined(_DARWIN_C_SOURCE)
+#define SIZE_T_MAX      ULONG_MAX       /* max value for a size_t */
+
+#define UQUAD_MAX       ULLONG_MAX
+#define QUAD_MAX        LLONG_MAX
+#define QUAD_MIN        LLONG_MIN
+
+#endif /* (!_POSIX_C_SOURCE && !_XOPEN_SOURCE) || _DARWIN_C_SOURCE */
+#endif /* !_ANSI_SOURCE */
+
+#endif /* _ARM_LIMITS_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/locks.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/locks.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/locks.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/locks.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,42 @@
+/*
+ * Copyright (c) 2007-2017 Apple Inc. All rights reserved.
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
+#ifndef _ARM_LOCKS_H_
+#define _ARM_LOCKS_H_
+
+#include <kern/kern_types.h>
+
+
+
+typedef struct __lck_spin_t__   lck_spin_t;
+
+typedef struct __lck_mtx_t__    lck_mtx_t;
+
+typedef struct __lck_rw_t__     lck_rw_t;
+
+#endif  /* _ARM_LOCKS_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_cpu.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_cpu.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_cpu.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_cpu.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,60 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+#ifndef _ARM_MACHINE_CPU_H_
+#define _ARM_MACHINE_CPU_H_
+
+#include <mach/mach_types.h>
+#include <mach/boolean.h>
+#include <kern/kern_types.h>
+#include <pexpert/pexpert.h>
+#include <arm/cpu_data_internal.h>
+
+extern void cpu_machine_init(void);
+
+extern kern_return_t cpu_register(int *slot_nump);
+
+extern void cpu_signal_handler(void);
+extern void cpu_signal_handler_internal(boolean_t disable_signal);
+
+extern void cpu_doshutdown(void (*doshutdown)(processor_t), processor_t processor);
+
+extern void cpu_idle(void);
+extern void cpu_idle_exit(boolean_t from_reset) __attribute__((noreturn));
+extern void cpu_idle_tickle(void);
+
+extern void cpu_machine_idle_init(boolean_t from_boot);
+
+extern void arm_init_cpu(cpu_data_t *args);
+
+extern void arm_init_idle_cpu(cpu_data_t *args);
+
+extern void init_cpu_timebase(boolean_t enable_fiq);
+
+#define cpu_pause() do {} while (0)     /* Not for this architecture */
+
+#endif /* _ARM_MACHINE_CPU_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_cpuid.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_cpuid.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_cpuid.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_cpuid.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,106 @@
+/*
+ * Copyright (c) 2017 Apple Inc. All rights reserved.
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
+#ifndef _ARM_MACHINE_CPUID_H_
+#define _ARM_MACHINE_CPUID_H_
+
+/* CPU feature identification */
+
+typedef struct {
+	uint32_t        arm_32bit_isa   : 4,
+	    arm_thumb_ver   : 4,
+	    arm_jazelle             : 4,
+	    arm_thumb2              : 4,
+	    reserved                : 16;
+} arm_feature_bits_t;
+
+typedef union {
+	arm_feature_bits_t      field;
+	uint32_t                        value;
+} arm_feature0_reg_t;
+
+// Register 0, subtype 21: Instruction Set Features #1
+typedef struct{
+	uint32_t endianness_support     : 4;
+	uint32_t exception_1_support    : 4;
+	uint32_t exception_2_support    : 4;
+	uint32_t sign_zero_ext_support  : 4;
+	uint32_t if_then_support        : 4;
+	uint32_t immediate_support      : 4;
+	uint32_t interworking_support   : 4;
+	uint32_t jazelle_support        : 4;
+}
+syscp_ID_instructions_feat_1_reg;
+
+typedef union {
+	uint32_t value;
+	syscp_ID_instructions_feat_1_reg field;
+} arm_isa_feat1_reg;
+
+arm_isa_feat1_reg machine_read_isa_feat1(void);
+
+/* Debug identification */
+
+/* ID_DFR0 */
+typedef union {
+	struct {
+		uint32_t    coprocessor_core_debug      : 4,
+		    coprocessor_secure_debug    : 4,
+		    memory_mapped_core_debug    : 4,
+		    coprocessor_trace_debug     : 4,
+		    memory_mapped_trace_debug   : 4,
+		    microcontroller_debug       : 4;
+	} debug_feature;
+	uint32_t value;
+} arm_cpuid_id_dfr0;
+
+/* DBGDIDR */
+typedef union {
+	struct {
+		uint32_t    revision                    : 4,
+		    variant                     : 4,
+		: 4,
+		    se_imp                      : 1,
+		    pcsr_imp                    : 1,
+		    nsuhd_imp                   : 1,
+		: 1,
+		    version                     : 4,
+		    ctx_cmps                    : 4,
+		    brps                        : 4,
+		    wrps                        : 4;
+	} debug_id;
+	uint32_t value;
+} arm_debug_dbgdidr;
+
+typedef struct {
+	boolean_t               memory_mapped_core_debug;
+	boolean_t               coprocessor_core_debug;
+	uint32_t                num_watchpoint_pairs;
+	uint32_t                num_breakpoint_pairs;
+} arm_debug_info_t;
+
+#endif /* _ARM_MACHINE_CPUID_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_routines.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_routines.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_routines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/machine_routines.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,697 @@
+/*
+ * Copyright (c) 2007-2020 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+
+#ifndef _ARM_MACHINE_ROUTINES_H_
+#define _ARM_MACHINE_ROUTINES_H_
+
+#include <mach/mach_types.h>
+#include <mach/vm_types.h>
+#include <mach/boolean.h>
+#include <kern/kern_types.h>
+#include <pexpert/pexpert.h>
+
+#include <sys/cdefs.h>
+#include <sys/appleapiopts.h>
+
+#include <stdarg.h>
+
+__BEGIN_DECLS
+
+
+/* Interrupt handling */
+
+void ml_cpu_signal(unsigned int cpu_id);
+void ml_cpu_signal_deferred_adjust_timer(uint64_t nanosecs);
+uint64_t ml_cpu_signal_deferred_get_timer(void);
+void ml_cpu_signal_deferred(unsigned int cpu_id);
+void ml_cpu_signal_retract(unsigned int cpu_id);
+bool ml_cpu_signal_is_enabled(void);
+
+/* Initialize Interrupts */
+void    ml_init_interrupt(void);
+
+/* Get Interrupts Enabled */
+boolean_t ml_get_interrupts_enabled(void);
+
+/* Set Interrupts Enabled */
+boolean_t ml_set_interrupts_enabled(boolean_t enable);
+boolean_t ml_early_set_interrupts_enabled(boolean_t enable);
+
+/* Check if running at interrupt context */
+boolean_t ml_at_interrupt_context(void);
+
+/* Generate a fake interrupt */
+void ml_cause_interrupt(void);
+
+/* Clear interrupt spin debug state for thread */
+#if INTERRUPT_MASKED_DEBUG
+extern boolean_t interrupt_masked_debug;
+extern uint64_t interrupt_masked_timeout;
+extern uint64_t stackshot_interrupt_masked_timeout;
+
+#define INTERRUPT_MASKED_DEBUG_START(handler_addr, type)                                    \
+do {                                                                                        \
+    if (interrupt_masked_debug) {                                                           \
+	    thread_t thread = current_thread();                                                 \
+	    thread->machine.int_type = type;                                                    \
+	    thread->machine.int_handler_addr = (uintptr_t)VM_KERNEL_STRIP_PTR(handler_addr);    \
+	    thread->machine.inthandler_timestamp = ml_get_timebase();                           \
+	    thread->machine.int_vector = (uintptr_t)NULL;                                       \
+    }                                                                                       \
+} while (0)
+
+#define INTERRUPT_MASKED_DEBUG_END()                                                        \
+do {                                                                                        \
+	if (interrupt_masked_debug) {                                                           \
+	    thread_t thread = current_thread();                                                 \
+	    ml_check_interrupt_handler_duration(thread);                                        \
+	}                                                                                       \
+} while (0)
+
+void ml_irq_debug_start(uintptr_t handler, uintptr_t vector);
+void ml_irq_debug_end(void);
+
+void ml_spin_debug_reset(thread_t thread);
+void ml_spin_debug_clear(thread_t thread);
+void ml_spin_debug_clear_self(void);
+void ml_check_interrupts_disabled_duration(thread_t thread);
+void ml_check_stackshot_interrupt_disabled_duration(thread_t thread);
+void ml_check_interrupt_handler_duration(thread_t thread);
+#else
+#define INTERRUPT_MASKED_DEBUG_START(handler_addr, type)
+#define INTERRUPT_MASKED_DEBUG_END()
+#endif
+
+
+/* Type for the Time Base Enable function */
+typedef void (*time_base_enable_t)(cpu_id_t cpu_id, boolean_t enable);
+
+#define CacheConfig                     0x00000000UL
+#define CacheControl                    0x00000001UL
+#define CacheClean                      0x00000002UL
+#define CacheCleanRegion                0x00000003UL
+#define CacheCleanFlush                 0x00000004UL
+#define CacheCleanFlushRegion           0x00000005UL
+#define CacheShutdown                   0x00000006UL
+
+#define CacheControlEnable              0x00000000UL
+
+#define CacheConfigCCSIDR               0x00000001UL
+#define CacheConfigSize                 0x00000100UL
+
+/* Type for the Processor Idle function */
+typedef void (*processor_idle_t)(cpu_id_t cpu_id, boolean_t enter, uint64_t *new_timeout_ticks);
+
+/* Type for the Idle Tickle function */
+typedef void (*idle_tickle_t)(void);
+
+/* Type for the Idle Timer function */
+typedef void (*idle_timer_t)(void *refcon, uint64_t *new_timeout_ticks);
+
+/* Type for the IPI Hander */
+typedef void (*ipi_handler_t)(void);
+
+/* Type for the Lockdown Hander */
+typedef void (*lockdown_handler_t)(void *);
+
+/* Type for the Platform specific Error Handler */
+typedef void (*platform_error_handler_t)(void *refcon, vm_offset_t fault_addr);
+
+/*
+ * The exception callback (ex_cb) module allows kernel drivers to
+ * register and receive callbacks for exceptions, and indicate
+ * actions to be taken by the platform kernel
+ * Currently this is supported for ARM64 but extending support for ARM32
+ * should be straightforward
+ */
+
+/* Supported exception classes for callbacks */
+typedef enum{
+	EXCB_CLASS_ILLEGAL_INSTR_SET,
+#ifdef CONFIG_XNUPOST
+	EXCB_CLASS_TEST1,
+	EXCB_CLASS_TEST2,
+	EXCB_CLASS_TEST3,
+#endif
+	EXCB_CLASS_MAX          // this must be last
+}
+ex_cb_class_t;
+
+/* Actions indicated by callbacks to be taken by platform kernel */
+typedef enum{
+	EXCB_ACTION_RERUN,      // re-run the faulting instruction
+	EXCB_ACTION_NONE,       // continue normal exception handling
+#ifdef CONFIG_XNUPOST
+	EXCB_ACTION_TEST_FAIL,
+#endif
+}
+ex_cb_action_t;
+
+/*
+ * Exception state
+ * We cannot use a private kernel data structure such as arm_saved_state_t
+ * The CPSR and ESR are not clobbered when the callback function is invoked so
+ * those registers can be examined by the callback function;
+ * the same is done in the platform error handlers
+ */
+typedef struct{
+	vm_offset_t far;
+}
+ex_cb_state_t;
+
+/* callback type definition */
+typedef ex_cb_action_t (*ex_cb_t) (
+	ex_cb_class_t           cb_class,
+	void                            *refcon,// provided at registration
+	const ex_cb_state_t     *state  // exception state
+	);
+
+/*
+ * Callback registration
+ * Currently we support only one registered callback per class but
+ * it should be possible to support more callbacks
+ */
+kern_return_t ex_cb_register(
+	ex_cb_class_t   cb_class,
+	ex_cb_t                 cb,
+	void                    *refcon );
+
+/*
+ * Called internally by platform kernel to invoke the registered callback for class
+ */
+ex_cb_action_t ex_cb_invoke(
+	ex_cb_class_t   cb_class,
+	vm_offset_t         far);
+
+
+void ml_parse_cpu_topology(void);
+
+unsigned int ml_get_cpu_count(void);
+
+unsigned int ml_get_cluster_count(void);
+
+int ml_get_boot_cpu_number(void);
+
+int ml_get_cpu_number(uint32_t phys_id);
+
+int ml_get_cluster_number(uint32_t phys_id);
+
+int ml_get_max_cpu_number(void);
+
+int ml_get_max_cluster_number(void);
+
+unsigned int ml_get_first_cpu_id(unsigned int cluster_id);
+
+#ifdef __arm64__
+int ml_get_cluster_number_local(void);
+unsigned int ml_get_cpu_number_local(void);
+#endif /* __arm64__ */
+
+/* Struct for ml_cpu_get_info */
+struct ml_cpu_info {
+	unsigned long           vector_unit;
+	unsigned long           cache_line_size;
+	unsigned long           l1_icache_size;
+	unsigned long           l1_dcache_size;
+	unsigned long           l2_settings;
+	unsigned long           l2_cache_size;
+	unsigned long           l3_settings;
+	unsigned long           l3_cache_size;
+};
+typedef struct ml_cpu_info ml_cpu_info_t;
+
+typedef enum {
+	CLUSTER_TYPE_SMP,
+} cluster_type_t;
+
+cluster_type_t ml_get_boot_cluster(void);
+
+/*!
+ * @typedef ml_topology_cpu_t
+ * @brief Describes one CPU core in the topology.
+ *
+ * @field cpu_id            Logical CPU ID (EDT: cpu-id): 0, 1, 2, 3, 4, ...
+ * @field phys_id           Physical CPU ID (EDT: reg).  Same as MPIDR[15:0], i.e.
+ *                          (cluster_id << 8) | core_number_within_cluster
+ * @field cluster_id        Cluster ID (EDT: cluster-id)
+ * @field die_id            Die ID (EDT: die-id)
+ * @field cluster_type      The type of CPUs found in this cluster.
+ * @field l2_access_penalty Indicates that the scheduler should try to de-prioritize a core because
+ *                          L2 accesses are slower than on the boot processor.
+ * @field l2_cache_size     Size of the L2 cache, in bytes.  0 if unknown or not present.
+ * @field l2_cache_id       l2-cache-id property read from EDT.
+ * @field l3_cache_size     Size of the L3 cache, in bytes.  0 if unknown or not present.
+ * @field l3_cache_id       l3-cache-id property read from EDT.
+ * @field cpu_IMPL_regs     IO-mapped virtual address of cpuX_IMPL (implementation-defined) register block.
+ * @field cpu_IMPL_pa       Physical address of cpuX_IMPL register block.
+ * @field cpu_IMPL_len      Length of cpuX_IMPL register block.
+ * @field cpu_UTTDBG_regs   IO-mapped virtual address of cpuX_UTTDBG register block.
+ * @field cpu_UTTDBG_pa     Physical address of cpuX_UTTDBG register block, if set in DT, else zero
+ * @field cpu_UTTDBG_len    Length of cpuX_UTTDBG register block, if set in DT, else zero
+ * @field coresight_regs    IO-mapped virtual address of CoreSight debug register block.
+ * @field coresight_pa      Physical address of CoreSight register block.
+ * @field coresight_len     Length of CoreSight register block.
+ * @field self_ipi_irq      AIC IRQ vector for self IPI (cpuX->cpuX).  0 if unsupported.
+ * @field other_ipi_irq     AIC IRQ vector for other IPI (cpuX->cpuY).  0 if unsupported.
+ * @field pmi_irq           AIC IRQ vector for performance management IRQ.  0 if unsupported.
+ * @field die_cluster_id    Cluster ID within the local die (EDT: die-cluster-id)
+ * @field cluster_core_id   Core ID within the local cluster (EDT: cluster-core-id)
+ */
+typedef struct ml_topology_cpu {
+	unsigned int                    cpu_id;
+	uint32_t                        phys_id;
+	unsigned int                    cluster_id;
+	unsigned int                    die_id;
+	cluster_type_t                  cluster_type;
+	uint32_t                        l2_access_penalty;
+	uint32_t                        l2_cache_size;
+	uint32_t                        l2_cache_id;
+	uint32_t                        l3_cache_size;
+	uint32_t                        l3_cache_id;
+	vm_offset_t                     cpu_IMPL_regs;
+	uint64_t                        cpu_IMPL_pa;
+	uint64_t                        cpu_IMPL_len;
+	vm_offset_t                     cpu_UTTDBG_regs;
+	uint64_t                        cpu_UTTDBG_pa;
+	uint64_t                        cpu_UTTDBG_len;
+	vm_offset_t                     coresight_regs;
+	uint64_t                        coresight_pa;
+	uint64_t                        coresight_len;
+	int                             self_ipi_irq;
+	int                             other_ipi_irq;
+	int                             pmi_irq;
+	unsigned int                    die_cluster_id;
+	unsigned int                    cluster_core_id;
+} ml_topology_cpu_t;
+
+/*!
+ * @typedef ml_topology_cluster_t
+ * @brief Describes one cluster in the topology.
+ *
+ * @field cluster_id        Cluster ID (EDT: cluster-id)
+ * @field cluster_type      The type of CPUs found in this cluster.
+ * @field num_cpus          Total number of usable CPU cores in this cluster.
+ * @field first_cpu_id      The cpu_id of the first CPU in the cluster.
+ * @field cpu_mask          A bitmask representing the cpu_id's that belong to the cluster.  Example:
+ *                          If the cluster contains CPU4 and CPU5, cpu_mask will be 0x30.
+ * @field acc_IMPL_regs     IO-mapped virtual address of acc_IMPL (implementation-defined) register block.
+ * @field acc_IMPL_pa       Physical address of acc_IMPL register block.
+ * @field acc_IMPL_len      Length of acc_IMPL register block.
+ * @field cpm_IMPL_regs     IO-mapped virtual address of cpm_IMPL (implementation-defined) register block.
+ * @field cpm_IMPL_pa       Physical address of cpm_IMPL register block.
+ * @field cpm_IMPL_len      Length of cpm_IMPL register block.
+ */
+typedef struct ml_topology_cluster {
+	unsigned int                    cluster_id;
+	cluster_type_t                  cluster_type;
+	unsigned int                    num_cpus;
+	unsigned int                    first_cpu_id;
+	uint64_t                        cpu_mask;
+	vm_offset_t                     acc_IMPL_regs;
+	uint64_t                        acc_IMPL_pa;
+	uint64_t                        acc_IMPL_len;
+	vm_offset_t                     cpm_IMPL_regs;
+	uint64_t                        cpm_IMPL_pa;
+	uint64_t                        cpm_IMPL_len;
+} ml_topology_cluster_t;
+
+// Bump this version number any time any ml_topology_* struct changes, so
+// that KPI users can check whether their headers are compatible with
+// the running kernel.
+#define CPU_TOPOLOGY_VERSION 1
+
+/*!
+ * @typedef ml_topology_info_t
+ * @brief Describes the CPU topology for all APs in the system.  Populated from EDT and read-only at runtime.
+ * @discussion This struct only lists CPU cores that are considered usable by both iBoot and XNU.  Some
+ *             physically present CPU cores may be considered unusable due to configuration options like
+ *             the "cpus=" boot-arg.  Cores that are disabled in hardware will not show up in EDT at all, so
+ *             they also will not be present in this struct.
+ *
+ * @field version           Version of the struct (set to CPU_TOPOLOGY_VERSION).
+ * @field num_cpus          Total number of usable CPU cores.
+ * @field max_cpu_id        The highest usable logical CPU ID.
+ * @field num_clusters      Total number of AP CPU clusters on the system (usable or not).
+ * @field max_cluster_id    The highest cluster ID found in EDT.
+ * @field cpus              List of |num_cpus| entries.
+ * @field clusters          List of |num_clusters| entries.
+ * @field boot_cpu          Points to the |cpus| entry for the boot CPU.
+ * @field boot_cluster      Points to the |clusters| entry which contains the boot CPU.
+ * @field chip_revision     Silicon revision reported by iBoot, which comes from the
+ *                          SoC-specific fuse bits.  See CPU_VERSION_xx macros for definitions.
+ */
+typedef struct ml_topology_info {
+	unsigned int                    version;
+	unsigned int                    num_cpus;
+	unsigned int                    max_cpu_id;
+	unsigned int                    num_clusters;
+	unsigned int                    max_cluster_id;
+	unsigned int                    max_die_id;
+	ml_topology_cpu_t               *cpus;
+	ml_topology_cluster_t           *clusters;
+	ml_topology_cpu_t               *boot_cpu;
+	ml_topology_cluster_t           *boot_cluster;
+	unsigned int                    chip_revision;
+} ml_topology_info_t;
+
+/*!
+ * @function ml_get_topology_info
+ * @result A pointer to the read-only topology struct.  Does not need to be freed.  Returns NULL
+ *         if the struct hasn't been initialized or the feature is unsupported.
+ */
+const ml_topology_info_t *ml_get_topology_info(void);
+
+/*!
+ * @function ml_map_cpu_pio
+ * @brief Maps per-CPU and per-cluster PIO registers found in EDT.  This needs to be
+ *        called after arm_vm_init() so it can't be part of ml_parse_cpu_topology().
+ */
+void ml_map_cpu_pio(void);
+
+/* Struct for ml_processor_register */
+struct ml_processor_info {
+	cpu_id_t                        cpu_id;
+	vm_offset_t                     start_paddr;
+	boolean_t                       supports_nap;
+	void                            *platform_cache_dispatch;
+	time_base_enable_t              time_base_enable;
+	processor_idle_t                processor_idle;
+	idle_tickle_t                   *idle_tickle;
+	idle_timer_t                    idle_timer;
+	void                            *idle_timer_refcon;
+	vm_offset_t                     powergate_stub_addr;
+	uint32_t                        powergate_stub_length;
+	uint32_t                        powergate_latency;
+	platform_error_handler_t        platform_error_handler;
+	uint64_t                        regmap_paddr;
+	uint32_t                        phys_id;
+	uint32_t                        log_id;
+	uint32_t                        l2_access_penalty;
+	uint32_t                        cluster_id;
+	cluster_type_t                  cluster_type;
+	uint32_t                        l2_cache_id;
+	uint32_t                        l2_cache_size;
+	uint32_t                        l3_cache_id;
+	uint32_t                        l3_cache_size;
+};
+typedef struct ml_processor_info ml_processor_info_t;
+
+
+/*!
+ * @function ml_processor_register
+ *
+ * @abstract callback from platform kext to register processor
+ *
+ * @discussion This function is called by the platform kext when a processor is
+ * being registered.  This is called while running on the CPU itself, as part of
+ * its initialization.
+ *
+ * @param ml_processor_info provides machine-specific information about the
+ * processor to xnu.
+ *
+ * @param processor is set as an out-parameter to an opaque handle that should
+ * be used by the platform kext when referring to this processor in the future.
+ *
+ * @param ipi_handler is set as an out-parameter to the function that should be
+ * registered as the IPI handler.
+ *
+ * @param pmi_handler is set as an out-parameter to the function that should be
+ * registered as the PMI handler.
+ *
+ * @returns KERN_SUCCESS on success and an error code, otherwise.
+ */
+kern_return_t ml_processor_register(ml_processor_info_t *ml_processor_info,
+    processor_t *processor, ipi_handler_t *ipi_handler,
+    perfmon_interrupt_handler_func *pmi_handler);
+
+/* Register a lockdown handler */
+kern_return_t ml_lockdown_handler_register(lockdown_handler_t, void *);
+
+
+/* Initialize Interrupts */
+void ml_install_interrupt_handler(
+	void *nub,
+	int source,
+	void *target,
+	IOInterruptHandler handler,
+	void *refCon);
+
+vm_offset_t
+    ml_static_vtop(
+	vm_offset_t);
+
+kern_return_t
+ml_static_verify_page_protections(
+	uint64_t base, uint64_t size, vm_prot_t prot);
+
+vm_offset_t
+    ml_static_ptovirt(
+	vm_offset_t);
+
+vm_offset_t ml_static_slide(
+	vm_offset_t vaddr);
+
+vm_offset_t ml_static_unslide(
+	vm_offset_t vaddr);
+
+/* Offset required to obtain absolute time value from tick counter */
+uint64_t ml_get_abstime_offset(void);
+
+/* Offset required to obtain continuous time value from tick counter */
+uint64_t ml_get_conttime_offset(void);
+
+#ifdef __APPLE_API_UNSTABLE
+/* PCI config cycle probing */
+boolean_t ml_probe_read(
+	vm_offset_t paddr,
+	unsigned int *val);
+boolean_t ml_probe_read_64(
+	addr64_t paddr,
+	unsigned int *val);
+
+/* Read physical address byte */
+unsigned int ml_phys_read_byte(
+	vm_offset_t paddr);
+unsigned int ml_phys_read_byte_64(
+	addr64_t paddr);
+
+/* Read physical address half word */
+unsigned int ml_phys_read_half(
+	vm_offset_t paddr);
+unsigned int ml_phys_read_half_64(
+	addr64_t paddr);
+
+/* Read physical address word*/
+unsigned int ml_phys_read(
+	vm_offset_t paddr);
+unsigned int ml_phys_read_64(
+	addr64_t paddr);
+unsigned int ml_phys_read_word(
+	vm_offset_t paddr);
+unsigned int ml_phys_read_word_64(
+	addr64_t paddr);
+
+unsigned long long ml_io_read(uintptr_t iovaddr, int iovsz);
+unsigned int ml_io_read8(uintptr_t iovaddr);
+unsigned int ml_io_read16(uintptr_t iovaddr);
+unsigned int ml_io_read32(uintptr_t iovaddr);
+unsigned long long ml_io_read64(uintptr_t iovaddr);
+
+extern void ml_io_write(uintptr_t vaddr, uint64_t val, int size);
+extern void ml_io_write8(uintptr_t vaddr, uint8_t val);
+extern void ml_io_write16(uintptr_t vaddr, uint16_t val);
+extern void ml_io_write32(uintptr_t vaddr, uint32_t val);
+extern void ml_io_write64(uintptr_t vaddr, uint64_t val);
+
+/* Read physical address double word */
+unsigned long long ml_phys_read_double(
+	vm_offset_t paddr);
+unsigned long long ml_phys_read_double_64(
+	addr64_t paddr);
+
+/* Write physical address byte */
+void ml_phys_write_byte(
+	vm_offset_t paddr, unsigned int data);
+void ml_phys_write_byte_64(
+	addr64_t paddr, unsigned int data);
+
+/* Write physical address half word */
+void ml_phys_write_half(
+	vm_offset_t paddr, unsigned int data);
+void ml_phys_write_half_64(
+	addr64_t paddr, unsigned int data);
+
+/* Write physical address word */
+void ml_phys_write(
+	vm_offset_t paddr, unsigned int data);
+void ml_phys_write_64(
+	addr64_t paddr, unsigned int data);
+void ml_phys_write_word(
+	vm_offset_t paddr, unsigned int data);
+void ml_phys_write_word_64(
+	addr64_t paddr, unsigned int data);
+
+/* Write physical address double word */
+void ml_phys_write_double(
+	vm_offset_t paddr, unsigned long long data);
+void ml_phys_write_double_64(
+	addr64_t paddr, unsigned long long data);
+
+void ml_static_mfree(
+	vm_offset_t,
+	vm_size_t);
+
+kern_return_t
+ml_static_protect(
+	vm_offset_t start,
+	vm_size_t size,
+	vm_prot_t new_prot);
+
+/* virtual to physical on wired pages */
+vm_offset_t ml_vtophys(
+	vm_offset_t vaddr);
+
+/* Get processor cache info */
+void ml_cpu_get_info(ml_cpu_info_t *ml_cpu_info);
+
+#endif /* __APPLE_API_UNSTABLE */
+
+#ifdef __APPLE_API_PRIVATE
+
+/* Zero bytes starting at a physical address */
+void bzero_phys(
+	addr64_t phys_address,
+	vm_size_t length);
+
+void bzero_phys_nc(addr64_t src64, vm_size_t bytes);
+
+
+void ml_thread_policy(
+	thread_t thread,
+	unsigned policy_id,
+	unsigned policy_info);
+
+#define MACHINE_GROUP                                   0x00000001
+#define MACHINE_NETWORK_GROUP                   0x10000000
+#define MACHINE_NETWORK_WORKLOOP                0x00000001
+#define MACHINE_NETWORK_NETISR                  0x00000002
+
+/* Set the maximum number of CPUs */
+void ml_set_max_cpus(
+	unsigned int max_cpus);
+
+/* Return the maximum number of CPUs set by ml_set_max_cpus(), waiting if necessary */
+unsigned int ml_wait_max_cpus(
+	void);
+
+/* Return the maximum memory size */
+unsigned int ml_get_machine_mem(void);
+
+
+extern void     ml_cpu_up(void);
+extern void     ml_cpu_down(void);
+extern void     ml_arm_sleep(void);
+
+extern uint64_t ml_get_wake_timebase(void);
+extern uint64_t ml_get_conttime_wake_time(void);
+
+/* Time since the system was reset (as part of boot/wake) */
+uint64_t ml_get_time_since_reset(void);
+
+/*
+ * Called by ApplePMGR to set wake time.  Units and epoch are identical
+ * to mach_continuous_time().  Has no effect on !HAS_CONTINUOUS_HWCLOCK
+ * chips.  If wake_time == UINT64_MAX, that means the wake time is
+ * unknown and calls to ml_get_time_since_reset() will return UINT64_MAX.
+ */
+void ml_set_reset_time(uint64_t wake_time);
+
+
+/* Bytes available on current stack */
+vm_offset_t ml_stack_remaining(void);
+
+
+extern  uint32_t        arm_debug_read_dscr(void);
+
+extern int      set_be_bit(void);
+extern int      clr_be_bit(void);
+extern int      be_tracing(void);
+
+/* Please note that cpu_broadcast_xcall is not as simple is you would like it to be.
+ * It will sometimes put the calling thread to sleep, and it is up to your callback
+ * to wake it up as needed, where "as needed" is defined as "all other CPUs have
+ * called the broadcast func". Look around the kernel for examples, or instead use
+ * cpu_broadcast_xcall_simple() which does indeed act like you would expect, given
+ * the prototype. cpu_broadcast_immediate_xcall has the same caveats and has a similar
+ * _simple() wrapper
+ */
+typedef void (*broadcastFunc) (void *);
+unsigned int cpu_broadcast_xcall(uint32_t *, boolean_t, broadcastFunc, void *);
+unsigned int cpu_broadcast_xcall_simple(boolean_t, broadcastFunc, void *);
+kern_return_t cpu_xcall(int, broadcastFunc, void *);
+unsigned int cpu_broadcast_immediate_xcall(uint32_t *, boolean_t, broadcastFunc, void *);
+unsigned int cpu_broadcast_immediate_xcall_simple(boolean_t, broadcastFunc, void *);
+kern_return_t cpu_immediate_xcall(int, broadcastFunc, void *);
+
+
+boolean_t machine_timeout_suspended(void);
+void ml_get_power_state(boolean_t *, boolean_t *);
+
+uint32_t get_arm_cpu_version(void);
+boolean_t user_cont_hwclock_allowed(void);
+uint8_t user_timebase_type(void);
+boolean_t ml_thread_is64bit(thread_t thread);
+
+#ifdef __arm64__
+bool ml_feature_supported(uint32_t feature_bit);
+void ml_set_align_checking(void);
+boolean_t arm64_wfe_allowed(void);
+#endif /* __arm64__ */
+
+void sleh_init(void);
+
+void ml_timer_evaluate(void);
+boolean_t ml_timer_forced_evaluation(void);
+uint64_t ml_energy_stat(thread_t);
+void ml_gpu_stat_update(uint64_t);
+uint64_t ml_gpu_stat(thread_t);
+#endif /* __APPLE_API_PRIVATE */
+
+
+
+
+
+void ml_hibernate_active_pre(void);
+void ml_hibernate_active_post(void);
+
+__END_DECLS
+
+#endif /* _ARM_MACHINE_ROUTINES_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/memory_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/memory_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/memory_types.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/memory_types.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,55 @@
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
+#ifndef _ARM_MEMORY_TYPES_H_
+#define _ARM_MEMORY_TYPES_H_
+
+#include <machine/config.h>
+
+/*
+ * WIMG control
+ */
+#define VM_MEM_INNER                      0x10
+#define VM_MEM_RT                         0x10 // intentionally alias VM_MEM_INNER; will be used with mutually exclusive caching policies
+#define VM_MEM_EARLY_ACK                  0x20
+
+#define VM_WIMG_DEFAULT                   (VM_MEM_COHERENT) // 0x2
+#define VM_WIMG_COPYBACK                  (VM_MEM_COHERENT) // 0x2
+#define VM_WIMG_INNERWBACK                (VM_MEM_COHERENT | VM_MEM_INNER) // 0x12
+#define VM_WIMG_IO                        (VM_MEM_COHERENT | VM_MEM_NOT_CACHEABLE | VM_MEM_GUARDED) // 0x7
+#define VM_WIMG_POSTED                    (VM_MEM_COHERENT | VM_MEM_NOT_CACHEABLE | VM_MEM_GUARDED | VM_MEM_EARLY_ACK) // 0x27
+#define VM_WIMG_WTHRU                     (VM_MEM_WRITE_THROUGH | VM_MEM_COHERENT | VM_MEM_GUARDED) // 0xb
+#define VM_WIMG_WCOMB                     (VM_MEM_NOT_CACHEABLE | VM_MEM_COHERENT) // 0x6
+#if HAS_UCNORMAL_MEM
+#define VM_WIMG_RT                        (VM_WIMG_WCOMB | VM_MEM_RT) // 0x16
+#else
+#define VM_WIMG_RT                        (VM_WIMG_IO | VM_MEM_RT) // 0x17
+#endif
+#define VM_WIMG_POSTED_REORDERED          (VM_MEM_NOT_CACHEABLE | VM_MEM_COHERENT | VM_MEM_WRITE_THROUGH | VM_MEM_EARLY_ACK) // 0x2e
+#define VM_WIMG_POSTED_COMBINED_REORDERED (VM_MEM_NOT_CACHEABLE | VM_MEM_COHERENT | VM_MEM_EARLY_ACK) // 0x26
+
+#endif /* _ARM_MEMORY_TYPES_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/pal_routines.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/pal_routines.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/pal_routines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/pal_routines.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,52 @@
+/*
+ * Copyright (c) 2009 Apple Inc. All rights reserved.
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
+#ifndef _ARM_PAL_ROUTINES_H
+#define _ARM_PAL_ROUTINES_H
+
+#include <stdint.h>
+#include <string.h>
+
+#if defined(__cplusplus)
+extern "C" {
+#endif
+
+
+/* Allows us to set a property on the IOResources object. Unused on ARM. */
+static inline void
+pal_get_resource_property(const char **property_name,
+    int *property_value)
+{
+	*property_name = NULL;
+	(void) property_value;
+}
+
+#if defined(__cplusplus)
+}
+#endif
+
+#endif /* _ARM_PAL_ROUTINES_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/param.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/param.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/param.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/param.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,143 @@
+/*
+ * Copyright (c) 2000-2010 Apple Inc. All rights reserved.
+ */
+/*-
+ * Copyright (c) 1990, 1993
+ *	The Regents of the University of California.  All rights reserved.
+ * (c) UNIX System Laboratories, Inc.
+ * All or some portions of this file are derived from material licensed
+ * to the University of California by American Telephone and Telegraph
+ * Co. or Unix System Laboratories, Inc. and are reproduced herein with
+ * the permission of UNIX System Laboratories, Inc.
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, this list of conditions and the following disclaimer.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. All advertising materials mentioning features or use of this software
+ *    must display the following acknowledgement:
+ *	This product includes software developed by the University of
+ *	California, Berkeley and its contributors.
+ * 4. Neither the name of the University nor the names of its contributors
+ *    may be used to endorse or promote products derived from this software
+ *    without specific prior written permission.
+ *
+ * THIS SOFTWARE IS PROVIDED BY THE REGENTS AND CONTRIBUTORS ``AS IS'' AND
+ * ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
+ * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
+ * ARE DISCLAIMED.  IN NO EVENT SHALL THE REGENTS OR CONTRIBUTORS BE LIABLE
+ * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
+ * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
+ * OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
+ * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
+ * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
+ * OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
+ * SUCH DAMAGE.
+ *
+ *	@(#)param.h	8.1 (Berkeley) 4/4/95
+ */
+
+/*
+ * Machine dependent constants for ARM
+ */
+
+#ifndef _ARM_PARAM_H_
+#define _ARM_PARAM_H_
+
+#include <arm/_param.h>
+
+/*
+ * Round p (pointer or byte index) up to a correctly-aligned value for all
+ * data types (int, long, ...).   The result is unsigned int and must be
+ * cast to any desired pointer type.
+ */
+#define ALIGNBYTES      __DARWIN_ALIGNBYTES
+#define ALIGN(p)        __DARWIN_ALIGN(p)
+
+#define NBPG            4096            /* bytes/page */
+#define PGOFSET         (NBPG-1)        /* byte offset into page */
+#define PGSHIFT         12              /* LOG2(NBPG) */
+
+#define DEV_BSIZE       512
+#define DEV_BSHIFT      9               /* log2(DEV_BSIZE) */
+#define BLKDEV_IOSIZE   2048
+#define MAXPHYS         (64 * 1024)     /* max raw I/O transfer size */
+
+#define CLSIZE          1
+#define CLSIZELOG2      0
+
+/*
+ * Constants related to network buffer management.
+ * MCLBYTES must be no larger than CLBYTES (the software page size), and,
+ * on machines that exchange pages of input or output buffers with mbuf
+ * clusters (MAPPED_MBUFS), MCLBYTES must also be an integral multiple
+ * of the hardware page size.
+ */
+#define MSIZESHIFT      8                       /* 256 */
+#define MSIZE           (1 << MSIZESHIFT)       /* size of an mbuf */
+#define MCLSHIFT        11                      /* 2048 */
+#define MCLBYTES        (1 << MCLSHIFT)         /* size of an mbuf cluster */
+#define MBIGCLSHIFT     12                      /* 4096 */
+#define MBIGCLBYTES     (1 << MBIGCLSHIFT)      /* size of a big cluster */
+#define M16KCLSHIFT     14                      /* 16384 */
+#define M16KCLBYTES     (1 << M16KCLSHIFT)      /* size of a jumbo cluster */
+
+#define MCLOFSET        (MCLBYTES - 1)
+#ifndef NMBCLUSTERS
+#define NMBCLUSTERS     CONFIG_NMBCLUSTERS      /* cl map size */
+#endif
+
+/*
+ * Some macros for units conversion
+ */
+/* Core clicks (NeXT_page_size bytes) to segments and vice versa */
+#define ctos(x) (x)
+#define stoc(x) (x)
+
+/* Core clicks (4096 bytes) to disk blocks */
+#define ctod(x) ((x)<<(PGSHIFT-DEV_BSHIFT))
+#define dtoc(x) ((x)>>(PGSHIFT-DEV_BSHIFT))
+#define dtob(x) ((x)<<DEV_BSHIFT)
+
+/* clicks to bytes */
+#define ctob(x) ((x)<<PGSHIFT)
+
+/* bytes to clicks */
+#define btoc(x) (((unsigned)(x)+(NBPG-1))>>PGSHIFT)
+
+#ifdef __APPLE__
+#define  btodb(bytes, devBlockSize)         \
+	((unsigned)(bytes) / devBlockSize)
+#define  dbtob(db, devBlockSize)            \
+	((unsigned)(db) * devBlockSize)
+#else
+#define btodb(bytes)                    /* calculates (bytes / DEV_BSIZE) */ \
+	((unsigned)(bytes) >> DEV_BSHIFT)
+#define dbtob(db)                       /* calculates (db * DEV_BSIZE) */ \
+	((unsigned)(db) << DEV_BSHIFT)
+#endif
+
+/*
+ * Map a ``block device block'' to a file system block.
+ * This should be device dependent, and will be if we
+ * add an entry to cdevsw/bdevsw for that purpose.
+ * For now though just use DEV_BSIZE.
+ */
+#define bdbtofsb(bn)    ((bn) / (BLKDEV_IOSIZE/DEV_BSIZE))
+
+/*
+ * Macros to decode (and encode) processor status word.
+ */
+#define STATUS_WORD(rpl, ipl)   (((ipl) << 8) | (rpl))
+#define USERMODE(x)             (((x) & 3) == 3)
+#define BASEPRI(x)              (((x) & (255 << 8)) == 0)
+
+
+#define DELAY(n) delay(n)
+
+
+#endif /* _ARM_PARAM_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/profile.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/profile.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/profile.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/profile.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,30 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
+ */
+/*
+ * Copyright (c) 1997, Apple Computer, Inc. All rights reserved.
+ *
+ */
+
+#ifndef _BSD_ARM_PROFILE_H_
+#define _BSD_ARM_PROFILE_H_
+
+#include <sys/appleapiopts.h>
+
+#ifdef __APPLE_API_UNSTABLE
+
+/*
+ * Block interrupts during mcount so that those interrupts can also be
+ * counted (as soon as we get done with the current counting).  On the
+ * arm platfom, can't do splhigh/splx as those are C routines and can
+ * recursively invoke mcount.
+ */
+#warning MCOUNT_* not implemented yet.
+
+#define MCOUNT_INIT
+#define MCOUNT_ENTER    /* s = splhigh(); */ /* XXX TODO */
+#define MCOUNT_EXIT     /* (void) splx(s); */ /* XXX TODO */
+
+#endif /* __APPLE_API_UNSTABLE */
+
+#endif /* _BSD_ARM_PROFILE_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/signal.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/signal.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/signal.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/signal.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,18 @@
+/*
+ * Copyright (c) 2000-2009 Apple, Inc. All rights reserved.
+ */
+/*
+ * Copyright (c) 1992 NeXT Computer, Inc.
+ *
+ */
+
+#ifndef _ARM_SIGNAL_
+#define _ARM_SIGNAL_ 1
+
+#include <sys/cdefs.h>
+
+#ifndef _ANSI_SOURCE
+typedef int sig_atomic_t;
+#endif /* ! _ANSI_SOURCE */
+
+#endif  /* _ARM_SIGNAL_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/thread.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/thread.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/thread.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/thread.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,113 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+/*
+ * Mach Operating System
+ * Copyright (c) 1991,1990,1989 Carnegie Mellon University
+ * All Rights Reserved.
+ *
+ * Permission to use, copy, modify and distribute this software and its
+ * documentation is hereby granted, provided that both the copyright
+ * notice and this permission notice appear in all copies of the
+ * software, derivative works or modified versions, and any portions
+ * thereof, and that both notices appear in supporting documentation.
+ *
+ * CARNEGIE MELLON ALLOWS FREE USE OF THIS SOFTWARE IN ITS "AS IS"
+ * CONDITION.  CARNEGIE MELLON DISCLAIMS ANY LIABILITY OF ANY KIND FOR
+ * ANY DAMAGES WHATSOEVER RESULTING FROM THE USE OF THIS SOFTWARE.
+ *
+ * Carnegie Mellon requests users of this software to return to
+ *
+ *  Software Distribution Coordinator  or  Software.Distribution@CS.CMU.EDU
+ *  School of Computer Science
+ *  Carnegie Mellon University
+ *  Pittsburgh PA 15213-3890
+ *
+ * any improvements or extensions that they make and grant Carnegie Mellon
+ * the rights to redistribute these changes.
+ */
+/*
+ */
+
+#ifndef _ARM_THREAD_H_
+#define _ARM_THREAD_H_
+
+#include <mach/mach_types.h>
+#include <mach/boolean.h>
+#include <mach/arm/vm_types.h>
+#include <mach/thread_status.h>
+
+
+struct perfcontrol_state {
+	uint64_t opaque[8] __attribute__((aligned(8)));
+};
+
+/*
+ * Maps state flavor to number of words in the state:
+ */
+extern unsigned int _MachineStateCount[];
+
+
+extern struct arm_saved_state *    get_user_regs(thread_t);
+extern struct arm_saved_state *    find_user_regs(thread_t);
+extern struct arm_saved_state *    find_kern_regs(thread_t);
+extern struct arm_vfpsaved_state * find_user_vfp(thread_t);
+#if defined(__arm__)
+extern arm_debug_state_t *         find_debug_state(thread_t);
+#elif defined(__arm64__)
+extern arm_debug_state32_t *       find_debug_state32(thread_t);
+extern arm_debug_state64_t *       find_debug_state64(thread_t);
+extern arm_neon_saved_state_t *    get_user_neon_regs(thread_t);
+#if __ARM_VHE__
+extern const arm_saved_state_t *   get_vcpu_user_regs(thread_t);
+#endif
+#else
+#error unknown arch
+#endif
+
+#define FIND_PERFCONTROL_STATE(th) (&th->machine.perfctrl_state)
+
+
+extern void *act_thread_csave(void);
+extern void act_thread_catt(void *ctx);
+extern void act_thread_cfree(void *ctx);
+
+#if (__AMX_VERSION__ > 0) && !defined(RC_HIDE_XNU_AMX)
+extern kern_return_t machine_thread_amx_state_alloc(thread_t thread);
+extern void machine_thread_amx_state_free(thread_t thread);
+#endif /* (__AMX_VERSION__ > 0) */
+
+/*
+ * Return address of the function that called current function, given
+ * address of the first parameter of current function.
+ */
+#define GET_RETURN_PC(addr) (__builtin_return_address(0))
+
+#endif /* _ARM_THREAD_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/trap.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/trap.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/trap.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/trap.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,88 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+/*
+ * Mach Operating System
+ * Copyright (c) 1991,1990 Carnegie Mellon University
+ * All Rights Reserved.
+ *
+ * Permission to use, copy, modify and distribute this software and its
+ * documentation is hereby granted, provided that both the copyright
+ * notice and this permission notice appear in all copies of the
+ * software, derivative works or modified versions, and any portions
+ * thereof, and that both notices appear in supporting documentation.
+ *
+ * CARNEGIE MELLON ALLOWS FREE USE OF THIS SOFTWARE IN ITS "AS IS"
+ * CONDITION.  CARNEGIE MELLON DISCLAIMS ANY LIABILITY OF ANY KIND FOR
+ * ANY DAMAGES WHATSOEVER RESULTING FROM THE USE OF THIS SOFTWARE.
+ *
+ * Carnegie Mellon requests users of this software to return to
+ *
+ *  Software Distribution Coordinator  or  Software.Distribution@CS.CMU.EDU
+ *  School of Computer Science
+ *  Carnegie Mellon University
+ *  Pittsburgh PA 15213-3890
+ *
+ * any improvements or extensions that they make and grant Carnegie Mellon
+ * the rights to redistribute these changes.
+ */
+/*
+ */
+
+#ifndef _ARM_TRAP_H_
+#define _ARM_TRAP_H_
+
+/*
+ * Hardware trap vectors for ARM.
+ */
+
+#define T_RESET                 0
+#define T_UNDEF                 1
+#define T_SWI                   2
+#define T_PREFETCH_ABT          3
+#define T_DATA_ABT              4
+#define T_IRQ                   6
+#define T_FIQ                   7
+#define T_PMU                   8
+
+
+#define TRAP_NAMES "reset", "undefined instruction", "software interrupt", \
+	           "prefetch abort", "data abort", "irq interrupt", \
+	           "fast interrupt", "perfmon"
+
+/*
+ * Page-fault trap codes.
+ */
+#define T_PF_PROT               0x1             /* protection violation */
+#define T_PF_WRITE              0x2             /* write access */
+#define T_PF_USER               0x4             /* from user state */
+
+
+#endif  /* _ARM_TRAP_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/types.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/types.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,156 @@
+/*
+ * Copyright (c) 2000-2008 Apple Inc. All rights reserved.
+ */
+/*
+ * Copyright 1995 NeXT Computer, Inc. All rights reserved.
+ */
+/*
+ * Copyright (c) 1990, 1993
+ *	The Regents of the University of California.  All rights reserved.
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, this list of conditions and the following disclaimer.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. All advertising materials mentioning features or use of this software
+ *    must display the following acknowledgement:
+ *	This product includes software developed by the University of
+ *	California, Berkeley and its contributors.
+ * 4. Neither the name of the University nor the names of its contributors
+ *    may be used to endorse or promote products derived from this software
+ *    without specific prior written permission.
+ *
+ * THIS SOFTWARE IS PROVIDED BY THE REGENTS AND CONTRIBUTORS ``AS IS'' AND
+ * ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
+ * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
+ * ARE DISCLAIMED.  IN NO EVENT SHALL THE REGENTS OR CONTRIBUTORS BE LIABLE
+ * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
+ * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
+ * OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
+ * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
+ * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
+ * OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
+ * SUCH DAMAGE.
+ *
+ *	@(#)types.h	8.3 (Berkeley) 1/5/94
+ */
+
+#ifndef _MACHTYPES_H_
+#define _MACHTYPES_H_
+
+#ifndef __ASSEMBLER__
+#include <arm/_types.h>
+#include <sys/cdefs.h>
+/*
+ * Basic integral types.  Omit the typedef if
+ * not possible for a machine/compiler combination.
+ */
+#include <sys/_types/_int8_t.h>
+#include <sys/_types/_int16_t.h>
+#include <sys/_types/_int32_t.h>
+#include <sys/_types/_int64_t.h>
+
+#include <sys/_types/_u_int8_t.h>
+#include <sys/_types/_u_int16_t.h>
+#include <sys/_types/_u_int32_t.h>
+#include <sys/_types/_u_int64_t.h>
+
+#if __LP64__
+typedef int64_t                 register_t;
+#else
+typedef int32_t                 register_t;
+#endif
+
+#include <sys/_types/_intptr_t.h>
+#include <sys/_types/_uintptr_t.h>
+
+#if !defined(_ANSI_SOURCE) && (!defined(_POSIX_C_SOURCE) || defined(_DARWIN_C_SOURCE))
+/* These types are used for reserving the largest possible size. */
+#ifdef __arm64__
+typedef u_int64_t               user_addr_t;
+typedef u_int64_t               user_size_t;
+typedef int64_t                 user_ssize_t;
+typedef int64_t                 user_long_t;
+typedef u_int64_t               user_ulong_t;
+typedef int64_t                 user_time_t;
+typedef int64_t                 user_off_t;
+#else
+typedef u_int32_t               user_addr_t;
+typedef u_int32_t               user_size_t;
+typedef int32_t                 user_ssize_t;
+typedef int32_t                 user_long_t;
+typedef u_int32_t               user_ulong_t;
+typedef int32_t                 user_time_t;
+typedef int64_t                 user_off_t;
+#endif
+
+#define USER_ADDR_NULL  ((user_addr_t) 0)
+#define CAST_USER_ADDR_T(a_ptr)   ((user_addr_t)((uintptr_t)(a_ptr)))
+
+
+/*
+ * These types are used when you know the word size of the target
+ * user process. They can be used to create struct layouts independent
+ * of the types and alignment requirements of the current running
+ * kernel.
+ */
+
+/*
+ * The user64_ types are not used on the ARM platform, but exist
+ * so that APIs that conditionalize their behavior based on the
+ * size of an input structure (like many ioctl(2) implementations)
+ * can differentiate those structures without a duplicate case
+ * value.
+ */
+
+/*
+ * The default ABI for the ARM platform aligns fundamental integral
+ * data types to their natural boundaries, with a maximum alignment
+ * of 4, even for 8-byte quantites.
+ */
+
+typedef __uint64_t              user64_addr_t;
+typedef __uint64_t              user64_size_t;
+typedef __int64_t               user64_ssize_t;
+typedef __int64_t               user64_long_t;
+typedef __uint64_t              user64_ulong_t;
+typedef __int64_t               user64_time_t;
+typedef __int64_t               user64_off_t;
+
+typedef __uint32_t              user32_addr_t;
+typedef __uint32_t              user32_size_t;
+typedef __int32_t               user32_ssize_t;
+typedef __int32_t               user32_long_t;
+typedef __uint32_t              user32_ulong_t;
+typedef __int32_t               user32_time_t;
+
+/*
+ * This alignment is required to ensure symmetry between userspace and kernelspace
+ * when the kernel is 64-bit and the user application is 32-bit. All currently
+ * supported ARM slices (arm64/armv7k/arm64_32) contain the same type alignment
+ * ABI so this alignment isn't needed for ARM.
+ */
+#if defined(__x86_64__)
+typedef __int64_t               user32_off_t __attribute__((aligned(4)));
+#else
+typedef __int64_t               user32_off_t;
+#endif
+
+
+#endif /* !_ANSI_SOURCE && (!_POSIX_C_SOURCE || _DARWIN_C_SOURCE) */
+
+/* This defines the size of syscall arguments after copying into the kernel: */
+#if defined(__arm__)
+typedef u_int32_t               syscall_arg_t;
+#elif defined(__arm64__)
+typedef u_int64_t               syscall_arg_t;
+#else
+#error Unknown architecture.
+#endif
+
+#endif /* __ASSEMBLER__ */
+#endif  /* _MACHTYPES_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/vmparam.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/vmparam.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/vmparam.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm/vmparam.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,48 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
+ */
+
+#ifndef _BSD_ARM_VMPARAM_H_
+#define _BSD_ARM_VMPARAM_H_ 1
+
+#include <sys/resource.h>
+
+
+#define USRSTACK        (0x27E00000)    /* ASLR slides stack down by up to 1MB */
+#define USRSTACK64      (0x000000016FE00000ULL)
+
+/*
+ * Virtual memory related constants, all in bytes
+ */
+#ifndef DFLDSIZ
+#define DFLDSIZ         (RLIM_INFINITY)         /* initial data size limit */
+#endif
+#ifndef MAXDSIZ
+#define MAXDSIZ         (RLIM_INFINITY)         /* max data size */
+#endif
+#ifndef DFLSSIZ
+/* XXX stack size default is a platform property: use getrlimit(2) */
+#if (defined(TARGET_OS_OSX) && (TARGET_OS_OSX != 0)) || \
+        (defined(KERNEL) && !defined(CONFIG_EMBEDDED) || (CONFIG_EMBEDDED == 0))
+#define DFLSSIZ         (8*1024*1024 - 16*1024)
+#else
+#define DFLSSIZ         (1024*1024 - 16*1024)   /* initial stack size limit */
+#endif /* TARGET_OS_OSX .. || XNU_KERNEL_PRIVATE .. */
+#endif /* DFLSSIZ */
+#ifndef MAXSSIZ
+/* XXX stack size limit is a platform property: use getrlimit(2) */
+#if (defined(TARGET_OS_OSX) && (TARGET_OS_OSX != 0)) || \
+        (defined(KERNEL) && !defined(CONFIG_EMBEDDED) || (CONFIG_EMBEDDED == 0))
+#define MAXSSIZ         (64*1024*1024)          /* max stack size */
+#else
+#define MAXSSIZ         (1024*1024)             /* max stack size */
+#endif /* TARGET_OS_OSX .. || XNU_KERNEL_PRIVATE .. */
+#endif /* MAXSSIZ */
+#ifndef DFLCSIZ
+#define DFLCSIZ         (0)                     /* initial core size limit */
+#endif
+#ifndef MAXCSIZ
+#define MAXCSIZ         (RLIM_INFINITY)         /* max core size */
+#endif  /* MAXCSIZ */
+
+#endif  /* _BSD_ARM_VMPARAM_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm64/machine_cpuid.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm64/machine_cpuid.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm64/machine_cpuid.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm64/machine_cpuid.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,70 @@
+/*
+ * Copyright (c) 2017 Apple Inc. All rights reserved.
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
+#ifndef _ARM64_MACHINE_CPUID_H_
+#define _ARM64_MACHINE_CPUID_H_
+
+typedef struct {
+	uint64_t        el0_not_implemented             : 1,
+	    el0_aarch64_only                : 1,
+	    el0_aarch32_and_64              : 1,
+	    el1_not_implemented             : 1,
+	    el1_aarch64_only                : 1,
+	    el1_aarch32_and_64              : 1,
+	    el2_not_implemented             : 1,
+	    el2_aarch64_only                : 1,
+	    el2_aarch32_and_64              : 1,
+	    el3_not_implemented             : 1,
+	    el3_aarch64_only                : 1,
+	    el3_aarch32_and_64              : 1,
+	    reserved                                : 52;
+} arm_feature_bits_t;
+
+/* Debug identification */
+
+/* ID_AA64DFR0_EL1 */
+typedef union {
+	struct {
+		uint64_t debug_arch_version             : 4,
+		    trace_extn_version             : 4,
+		    perf_extn_version              : 4,
+		    brps                                   : 4,
+		    reserved0                              : 4,
+		    wrps                                   : 4,
+		    reserved1                              : 4,
+		    ctx_cmps                               : 4,
+		    reserved32                             : 32;
+	} debug_feature;
+	uint64_t value;
+} arm_cpuid_id_aa64dfr0_el1;
+
+typedef struct {
+	uint32_t        num_watchpoint_pairs;
+	uint32_t        num_breakpoint_pairs;
+} arm_debug_info_t;
+
+#endif /* _MACHINE_CPUID_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm64/machine_machdep.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm64/machine_machdep.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm64/machine_machdep.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/arm64/machine_machdep.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,42 @@
+/*
+ * Copyright (c) 2017 Apple Inc. All rights reserved.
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
+#ifndef _MACHDEP_INTERNAL_H_
+#define _MACHDEP_INTERNAL_H_
+
+/* We cache the current cthread pointer in the high bits of TPIDRRO_EL0 and
+ * the current CPU number in the low bits. The cthread pointer must be aligned
+ * sufficiently that the maximum CPU number will fit.
+ *
+ * NOTE: Keep this in sync with libsyscall/os/tsd.h, specifically _os_cpu_number()
+ */
+
+#define MACHDEP_CTHREAD_ALIGNMENT       (1 << 3)
+#define MACHDEP_CPUNUM_MASK                     (MACHDEP_CTHREAD_ALIGNMENT - 1)
+#define MACHDEP_CTHREAD_MASK            (~MACHDEP_CPUNUM_MASK)
+
+#endif /* _MACHDEP_INTERNAL_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/console/serial_protos.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/console/serial_protos.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/console/serial_protos.h	2020-06-13 21:17:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/console/serial_protos.h	2020-07-17 02:24:42.000000000 -0400
@@ -54,6 +54,12 @@
 extern uint32_t cons_ops_index;
 extern const uint32_t nconsops;
 extern unsigned int disable_serial_output;
+#if defined(__arm__) || defined(__arm64__)
+/* ARM64_TODO */
+extern void *console_cpu_alloc(boolean_t);
+extern void console_cpu_free(void *);
+void console_init(void);
+#endif
 
 int _serial_getc(int unit, int line, boolean_t wait, boolean_t raw);
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h	2020-07-17 02:24:42.000000000 -0400
@@ -181,6 +181,7 @@
 #define CPUID_LEAF7_EXTFEATURE_AVX5124VNNIW     _Bit(2)         /* AVX512_4VNNIW */
 #define CPUID_LEAF7_EXTFEATURE_AVX5124FMAPS     _Bit(3)         /* AVX512_4FMAPS */
 #define CPUID_LEAF7_EXTFEATURE_FSREPMOV         _Bit(4)         /* Fast Short REP MOV */
+#define CPUID_LEAF7_EXTFEATURE_SRBDS_CTRL       _Bit(9)         /* SRBDS MSR Presence and Mitigation Control */
 #define CPUID_LEAF7_EXTFEATURE_MDCLEAR          _Bit(10)        /* Overloaded VERW / L1D_FLUSH */
 #define CPUID_LEAF7_EXTFEATURE_TSXFA            _Bit(13)        /* TSX RTM_FORCE_ABORT MSR */
 #define CPUID_LEAF7_EXTFEATURE_IBRS             _Bit(26)        /* IBRS / IBPB */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/proc_reg.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/proc_reg.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/proc_reg.h	2020-06-13 21:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/proc_reg.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2019 Apple Inc. All rights reserved.
+ * Copyright (c) 2000-2020 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
@@ -497,6 +497,14 @@
 }
 
 static inline uint64_t
+rdtsc64_nofence(void)
+{
+	uint64_t lo, hi;
+	rdtsc_nofence(lo, hi);
+	return ((hi) << 32) | (lo);
+}
+
+static inline uint64_t
 rdtscp64(uint32_t *aux)
 {
 	uint64_t lo, hi;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/bits.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/bits.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/bits.h	2020-06-13 21:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/bits.h	2020-07-17 02:24:42.000000000 -0400
@@ -52,15 +52,26 @@
 inline static uint64_t
 bit_ror64(uint64_t bitmap, uint n)
 {
+#if defined(__arm64__)
+	uint64_t result;
+	uint64_t _n = (uint64_t)n;
+	asm volatile ("ror %0, %1, %2" : "=r" (result) : "r" (bitmap), "r" (_n));
+	return result;
+#else
 	n = n & 63;
 	return (bitmap >> n) | (bitmap << (64 - n));
+#endif
 }
 
 inline static uint64_t
 bit_rol64(uint64_t bitmap, uint n)
 {
+#if defined(__arm64__)
+	return bit_ror64(bitmap, 64U - n);
+#else
 	n = n & 63;
 	return (bitmap << n) | (bitmap >> (64 - n));
+#endif
 }
 
 /* Non-atomically clear the bit and returns whether the bit value was changed */
@@ -85,7 +96,13 @@
 inline static int
 bit_first(uint64_t bitmap)
 {
+#if defined(__arm64__)
+	int64_t result;
+	asm volatile ("clz %0, %1" : "=r" (result) : "r" (bitmap));
+	return 63 - (int)result;
+#else
 	return (bitmap == 0) ? -1 : 63 - __builtin_clzll(bitmap);
+#endif
 }
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/cambria_layout.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/cambria_layout.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/cambria_layout.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/cambria_layout.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,41 @@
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
+#ifndef KERN_CAMBRIA_LAYOUT_H
+#define KERN_CAMBRIA_LAYOUT_H
+
+/*
+ * xnu's current understanding of Cambria's structure layout.  Cambria
+ * should include static_asserts to check that these values are accurate.
+ */
+
+#define KCAMBRIA_THCTX_RSP_OFFSET (96)
+#define KCAMBRIA_THCTX_RBP_OFFSET (104)
+#define KCAMBRIA_THCTX_LR_OFFSET  (344)
+
+#endif /* !defined(KERN_CAMBRIA_LAYOUT_H) */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h	2020-06-13 21:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h	2020-07-17 06:24:24.000000000 -0400
@@ -202,6 +202,23 @@
 	uint32_t    pathOffset;         // offset from start of cache file
 };
 
+#if CONFIG_X86_64_COMPAT
+/*
+ * mirrors the AotCacheHeader struct defined in SharedCacheMetadata.h from cambria source code
+ */
+#define CAMBRIA_VERSION_INFO_SIZE 32
+struct _aot_cache_header {
+	char     magic[8];
+	uint8_t  uuid[16];
+	uint8_t  x86_uuid[16];
+	uint8_t  cambria_version[CAMBRIA_VERSION_INFO_SIZE];
+	uint64_t code_signature_offset;
+	uint64_t code_signature_size;
+	uint32_t num_code_fragments;
+	uint32_t header_size;
+	// shared_file_mapping_np mappings is omitted here
+};
+#endif /* CONFIG_X86_64_COMPAT */
 
 enum micro_snapshot_flags {
 	kInterruptRecord        = 0x1,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h	2020-06-13 21:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h	2020-07-17 02:24:42.000000000 -0400
@@ -447,6 +447,7 @@
 #define KCDATA_TYPE_PID 0x36u                /* int32_t */
 #define KCDATA_TYPE_PROCNAME 0x37u           /* char * */
 #define KCDATA_TYPE_NESTED_KCDATA 0x38u      /* nested kcdata buffer */
+#define KCDATA_TYPE_LIBRARY_AOTINFO 0x39u    /* struct user64_dyld_aot_info */
 
 #define KCDATA_TYPE_BUFFER_END 0xF19158EDu
 
@@ -530,6 +531,7 @@
 #define STACKSHOT_KCTYPE_LATENCY_INFO_TASK           0x92cu /* struct stackshot_latency_task */
 #define STACKSHOT_KCTYPE_LATENCY_INFO_THREAD         0x92du /* struct stackshot_latency_thread */
 #define STACKSHOT_KCTYPE_LOADINFO64_TEXT_EXEC        0x92eu /* TEXT_EXEC load info -- same as KCDATA_TYPE_LIBRARY_LOADINFO64 */
+#define STACKSHOT_KCTYPE_AOTCACHE_LOADINFO           0x92fu /* struct dyld_aot_cache_uuid_info */
 
 #define STACKSHOT_KCTYPE_TASK_DELTA_SNAPSHOT 0x940u   /* task_delta_snapshot_v2 */
 #define STACKSHOT_KCTYPE_THREAD_DELTA_SNAPSHOT 0x941u /* thread_delta_snapshot_v* */
@@ -561,6 +563,13 @@
 	uint64_t imageSlidBaseAddress; /* slid base address of image */
 };
 
+struct dyld_aot_cache_uuid_info {
+	uint64_t x86SlidBaseAddress; /* slid base address of x86 shared cache */
+	uuid_t x86UUID; /* UUID of x86 shared cache */
+	uint64_t aotSlidBaseAddress; /* slide base address of aot cache */
+	uuid_t aotUUID; /* UUID of aot shared cache */
+};
+
 struct user32_dyld_uuid_info {
 	uint32_t        imageLoadAddress;       /* base address image is mapped into */
 	uuid_t                  imageUUID;                      /* UUID of image */
@@ -571,6 +580,15 @@
 	uuid_t                  imageUUID;                      /* UUID of image */
 };
 
+#define DYLD_AOT_IMAGE_KEY_SIZE 32
+
+struct user64_dyld_aot_info {
+	uint64_t x86LoadAddress;
+	uint64_t aotLoadAddress;
+	uint64_t aotImageSize;
+	uint8_t  aotImageKey[DYLD_AOT_IMAGE_KEY_SIZE];
+};
+
 enum task_snapshot_flags {
 	/* k{User,Kernel}64_p (values 0x1 and 0x2) are defined in generic_snapshot_flags */
 	kTaskRsrcFlagged                      = 0x4, // In the EXC_RESOURCE danger zone?
@@ -599,6 +617,7 @@
 	/* 0x2000000 unused */
 	kTaskIsDirtyTracked                   = 0x4000000,
 	kTaskAllowIdleExit                    = 0x8000000,
+	kTaskIsTranslated                     = 0x10000000,
 };
 
 enum thread_snapshot_flags {
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kern_cdata.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kern_cdata.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kern_cdata.h	2020-06-13 21:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kern_cdata.h	2020-07-17 02:24:42.000000000 -0400
@@ -66,6 +66,7 @@
 
 uint32_t kcdata_estimate_required_buffer_size(uint32_t num_items, uint32_t payload_size);
 uint64_t kcdata_memory_get_used_bytes(kcdata_descriptor_t kcd);
+uint64_t kcdata_memory_get_uncompressed_bytes(kcdata_descriptor_t kcd);
 kern_return_t kcdata_memcpy(kcdata_descriptor_t data, mach_vm_address_t dst_addr, const void * src_addr, uint32_t size);
 kern_return_t kcdata_bzero(kcdata_descriptor_t data, mach_vm_address_t dst_addr, uint32_t size);
 kern_return_t kcdata_get_memory_addr(kcdata_descriptor_t data, uint32_t type, uint32_t size, mach_vm_address_t * user_addr);
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kpc.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kpc.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kpc.h	2020-06-13 21:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kpc.h	2020-07-17 02:24:42.000000000 -0400
@@ -282,26 +282,35 @@
 	uint64_t *buf;
 };
 
-extern int kpc_get_all_cpus_counters(uint32_t classes, int *curcpu, uint64_t *buf);
-extern int kpc_get_curcpu_counters(uint32_t classes, int *curcpu, uint64_t *buf);
-extern int kpc_get_fixed_counters(uint64_t *counterv);
-extern int kpc_get_configurable_counters(uint64_t *counterv, uint64_t pmc_mask);
-extern boolean_t kpc_is_running_fixed(void);
-extern boolean_t kpc_is_running_configurable(uint64_t pmc_mask);
-extern uint32_t kpc_fixed_count(void);
-extern uint32_t kpc_configurable_count(void);
-extern uint32_t kpc_fixed_config_count(void);
-extern uint32_t kpc_configurable_config_count(uint64_t pmc_mask);
-extern uint32_t kpc_rawpmu_config_count(void);
-extern int kpc_get_fixed_config(kpc_config_t *configv);
-extern int kpc_get_configurable_config(kpc_config_t *configv, uint64_t pmc_mask);
-extern int kpc_get_rawpmu_config(kpc_config_t *configv);
-extern uint64_t kpc_fixed_max(void);
-extern uint64_t kpc_configurable_max(void);
-extern int kpc_set_config_arch(struct kpc_config_remote *mp_config);
-extern int kpc_set_period_arch(struct kpc_config_remote *mp_config);
-extern void kpc_sample_kperf(uint32_t actionid);
-extern int kpc_set_running_arch(struct kpc_running_remote *mp_config);
+int kpc_get_all_cpus_counters(uint32_t classes, int *curcpu, uint64_t *buf);
+int kpc_get_curcpu_counters(uint32_t classes, int *curcpu, uint64_t *buf);
+int kpc_get_fixed_counters(uint64_t *counterv);
+int kpc_get_configurable_counters(uint64_t *counterv, uint64_t pmc_mask);
+boolean_t kpc_is_running_fixed(void);
+boolean_t kpc_is_running_configurable(uint64_t pmc_mask);
+uint32_t kpc_fixed_count(void);
+uint32_t kpc_configurable_count(void);
+uint32_t kpc_fixed_config_count(void);
+uint32_t kpc_configurable_config_count(uint64_t pmc_mask);
+uint32_t kpc_rawpmu_config_count(void);
+int kpc_get_fixed_config(kpc_config_t *configv);
+int kpc_get_configurable_config(kpc_config_t *configv, uint64_t pmc_mask);
+int kpc_get_rawpmu_config(kpc_config_t *configv);
+uint64_t kpc_fixed_max(void);
+uint64_t kpc_configurable_max(void);
+int kpc_set_config_arch(struct kpc_config_remote *mp_config);
+int kpc_set_period_arch(struct kpc_config_remote *mp_config);
+
+__options_decl(kperf_kpc_flags_t, uint16_t, {
+	KPC_KERNEL_PC = 0x01,
+	KPC_KERNEL_COUNTING = 0x02,
+	KPC_USER_COUNTING = 0x04,
+});
+
+void kpc_sample_kperf(uint32_t actionid, uint32_t counter, uint64_t config,
+    uint64_t count, uintptr_t pc, kperf_kpc_flags_t flags);
+
+int kpc_set_running_arch(struct kpc_running_remote *mp_config);
 
 
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/queue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/queue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/queue.h	2020-06-13 21:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/queue.h	2020-07-17 02:24:42.000000000 -0400
@@ -198,7 +198,18 @@
 	struct queue_entry      *next;          /* next element */
 	struct queue_entry      *prev;          /* previous element */
 
+#if __arm__ && (__BIGGEST_ALIGNMENT__ > 4)
+/* For the newer ARMv7k ABI where 64-bit types are 64-bit aligned, but pointers
+ * are 32-bit:
+ * Since this type is so often cast to various 64-bit aligned types
+ * aligning it to 64-bits will avoid -wcast-align without needing
+ * to disable it entirely. The impact on memory footprint should be
+ * negligible.
+ */
+} __attribute__ ((aligned(8)));
+#else
 };
+#endif
 
 typedef struct queue_entry      *queue_t;
 typedef struct queue_entry      queue_head_t;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/sched_prim.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/sched_prim.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/sched_prim.h	2020-06-13 21:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/sched_prim.h	2020-07-17 02:24:42.000000000 -0400
@@ -76,6 +76,8 @@
 #include <kern/thread.h>
 #include <kern/block_hint.h>
 
+extern int              thread_get_current_cpuid(void);
+
 
 __BEGIN_DECLS
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/task.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/task.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/task.h	2020-06-13 21:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/task.h	2020-07-17 02:24:42.000000000 -0400
@@ -160,6 +160,10 @@
 	task_t task,
 	boolean_t value);
 
+#if CONFIG_X86_64_COMPAT
+extern boolean_t task_is_translated(task_t task);
+#endif
+
 __END_DECLS
 
 #endif  /* _KERN_TASK_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSAtomic.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSAtomic.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSAtomic.h	2020-06-13 21:17:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSAtomic.h	2020-07-17 02:24:42.000000000 -0400
@@ -546,10 +546,14 @@
  * @discussion
  * The OSSynchronizeIO routine ensures orderly load and store operations to noncached memory mapped I/O devices. It executes the eieio instruction on PowerPC processors.
  */
+#if defined(__arm__) || defined(__arm64__)
+extern void OSSynchronizeIO(void);
+#else
 static __inline__ void
 OSSynchronizeIO(void)
 {
 }
+#endif
 
 
 #if defined(__cplusplus)
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSByteOrder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSByteOrder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSByteOrder.h	2020-06-13 21:17:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSByteOrder.h	2020-07-17 02:24:42.000000000 -0400
@@ -37,10 +37,22 @@
 #define OSSwapConstInt32(x)     __DARWIN_OSSwapConstInt32(x)
 #define OSSwapConstInt64(x)     __DARWIN_OSSwapConstInt64(x)
 
+#if !defined(__DARWIN_OS_INLINE)
+# if defined(__STDC_VERSION__) && __STDC_VERSION__ >= 199901L
+#        define __DARWIN_OS_INLINE static inline
+# elif defined(__MWERKS__) || defined(__cplusplus)
+#        define __DARWIN_OS_INLINE static inline
+# else
+#        define __DARWIN_OS_INLINE static __inline__
+# endif
+#endif
+
 #if defined(__GNUC__)
 
 #if (defined(__i386__) || defined(__x86_64__))
 #include <libkern/i386/OSByteOrder.h>
+#elif defined (__arm__) || defined(__arm64__)
+#include <libkern/arm/OSByteOrder.h>
 #else
 #include <libkern/machine/OSByteOrder.h>
 #endif
@@ -61,7 +73,7 @@
 	OSBigEndian
 };
 
-OS_INLINE
+__DARWIN_OS_INLINE
 int32_t
 OSHostByteOrder(void)
 {
@@ -85,7 +97,7 @@
 
 /* Functions for loading native endian values. */
 
-OS_INLINE
+__DARWIN_OS_INLINE
 uint16_t
 _OSReadInt16(
 	const volatile void               * base,
@@ -95,7 +107,7 @@
 	return *(volatile uint16_t *)((uintptr_t)base + byteOffset);
 }
 
-OS_INLINE
+__DARWIN_OS_INLINE
 uint32_t
 _OSReadInt32(
 	const volatile void               * base,
@@ -105,7 +117,7 @@
 	return *(volatile uint32_t *)((uintptr_t)base + byteOffset);
 }
 
-OS_INLINE
+__DARWIN_OS_INLINE
 uint64_t
 _OSReadInt64(
 	const volatile void               * base,
@@ -117,7 +129,7 @@
 
 /* Functions for storing native endian values. */
 
-OS_INLINE
+__DARWIN_OS_INLINE
 void
 _OSWriteInt16(
 	volatile void               * base,
@@ -128,7 +140,7 @@
 	*(volatile uint16_t *)((uintptr_t)base + byteOffset) = data;
 }
 
-OS_INLINE
+__DARWIN_OS_INLINE
 void
 _OSWriteInt32(
 	volatile void               * base,
@@ -139,7 +151,7 @@
 	*(volatile uint32_t *)((uintptr_t)base + byteOffset) = data;
 }
 
-OS_INLINE
+__DARWIN_OS_INLINE
 void
 _OSWriteInt64(
 	volatile void               * base,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/_OSByteOrder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/_OSByteOrder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/_OSByteOrder.h	2020-06-13 21:17:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/_OSByteOrder.h	2020-07-17 02:24:42.000000000 -0400
@@ -62,10 +62,23 @@
 
 #if defined(__GNUC__)
 
+#if !defined(__DARWIN_OS_INLINE)
+# if defined(__STDC_VERSION__) && __STDC_VERSION__ >= 199901L
+#        define __DARWIN_OS_INLINE static inline
+# elif defined(__MWERKS__) || defined(__cplusplus)
+#        define __DARWIN_OS_INLINE static inline
+# else
+#        define __DARWIN_OS_INLINE static __inline__
+# endif
+#endif
+
 #if defined(__i386__) || defined(__x86_64__)
 #include <libkern/i386/_OSByteOrder.h>
 #endif
 
+#if defined (__arm__) || defined(__arm64__)
+#include <libkern/arm/OSByteOrder.h>
+#endif
 
 
 #define __DARWIN_OSSwapInt16(x) \
@@ -81,16 +94,6 @@
 
 #if defined(__i386__) || defined(__x86_64__)
 
-#if !defined(__DARWIN_OS_INLINE)
-# if defined(__STDC_VERSION__) && __STDC_VERSION__ >= 199901L
-#        define __DARWIN_OS_INLINE static inline
-# elif defined(__MWERKS__) || defined(__cplusplus)
-#        define __DARWIN_OS_INLINE static inline
-# else
-#        define __DARWIN_OS_INLINE static __inline__
-# endif
-#endif
-
 __DARWIN_OS_INLINE
 uint16_t
 _OSSwapInt16(
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/arm/OSByteOrder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/arm/OSByteOrder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/arm/OSByteOrder.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/arm/OSByteOrder.h	2020-07-17 02:24:42.000000000 -0400
@@ -0,0 +1,216 @@
+/*
+ * Copyright (c) 1999-2007 Apple Inc. All rights reserved.
+ */
+
+#ifndef _OS_OSBYTEORDERARM_H
+#define _OS_OSBYTEORDERARM_H
+
+#include <stdint.h>
+#include <arm/arch.h> /* for _ARM_ARCH_6 */
+
+/* Generic byte swapping functions. */
+
+__DARWIN_OS_INLINE
+uint16_t
+_OSSwapInt16(
+	uint16_t        _data
+	)
+{
+	/* Reduces to 'rev16' with clang */
+	return (uint16_t)(_data << 8 | _data >> 8);
+}
+
+__DARWIN_OS_INLINE
+uint32_t
+_OSSwapInt32(
+	uint32_t        _data
+	)
+{
+#if defined(__llvm__)
+	_data = __builtin_bswap32(_data);
+#else
+	/* This actually generates the best code */
+	_data = (((_data ^ (_data >> 16 | (_data << 16))) & 0xFF00FFFF) >> 8) ^ (_data >> 8 | _data << 24);
+#endif
+
+	return _data;
+}
+
+__DARWIN_OS_INLINE
+uint64_t
+_OSSwapInt64(
+	uint64_t        _data
+	)
+{
+#if defined(__llvm__)
+	return __builtin_bswap64(_data);
+#else
+	union {
+		uint64_t _ull;
+		uint32_t _ul[2];
+	} _u;
+
+	/* This actually generates the best code */
+	_u._ul[0] = (uint32_t)(_data >> 32);
+	_u._ul[1] = (uint32_t)(_data & 0xffffffff);
+	_u._ul[0] = _OSSwapInt32(_u._ul[0]);
+	_u._ul[1] = _OSSwapInt32(_u._ul[1]);
+	return _u._ull;
+#endif
+}
+
+/* Functions for byte reversed loads. */
+
+struct _OSUnalignedU16 {
+	volatile uint16_t __val;
+} __attribute__((__packed__));
+
+struct _OSUnalignedU32 {
+	volatile uint32_t __val;
+} __attribute__((__packed__));
+
+struct _OSUnalignedU64 {
+	volatile uint64_t __val;
+} __attribute__((__packed__));
+
+#if defined(_POSIX_C_SOURCE) || defined(_XOPEN_SOURCE)
+__DARWIN_OS_INLINE
+uint16_t
+_OSReadSwapInt16(
+	const volatile void   * _base,
+	uintptr_t       _offset
+	)
+{
+	return _OSSwapInt16(((struct _OSUnalignedU16 *)((uintptr_t)_base + _offset))->__val);
+}
+#else
+__DARWIN_OS_INLINE
+uint16_t
+OSReadSwapInt16(
+	const volatile void   * _base,
+	uintptr_t       _offset
+	)
+{
+	return _OSSwapInt16(((struct _OSUnalignedU16 *)((uintptr_t)_base + _offset))->__val);
+}
+#endif
+
+#if defined(_POSIX_C_SOURCE) || defined(_XOPEN_SOURCE)
+__DARWIN_OS_INLINE
+uint32_t
+_OSReadSwapInt32(
+	const volatile void   * _base,
+	uintptr_t       _offset
+	)
+{
+	return _OSSwapInt32(((struct _OSUnalignedU32 *)((uintptr_t)_base + _offset))->__val);
+}
+#else
+__DARWIN_OS_INLINE
+uint32_t
+OSReadSwapInt32(
+	const volatile void   * _base,
+	uintptr_t       _offset
+	)
+{
+	return _OSSwapInt32(((struct _OSUnalignedU32 *)((uintptr_t)_base + _offset))->__val);
+}
+#endif
+
+#if defined(_POSIX_C_SOURCE) || defined(_XOPEN_SOURCE)
+__DARWIN_OS_INLINE
+uint64_t
+_OSReadSwapInt64(
+	const volatile void   * _base,
+	uintptr_t       _offset
+	)
+{
+	return _OSSwapInt64(((struct _OSUnalignedU64 *)((uintptr_t)_base + _offset))->__val);
+}
+#else
+__DARWIN_OS_INLINE
+uint64_t
+OSReadSwapInt64(
+	const volatile void   * _base,
+	uintptr_t       _offset
+	)
+{
+	return _OSSwapInt64(((struct _OSUnalignedU64 *)((uintptr_t)_base + _offset))->__val);
+}
+#endif
+
+/* Functions for byte reversed stores. */
+
+#if defined(_POSIX_C_SOURCE) || defined(_XOPEN_SOURCE)
+__DARWIN_OS_INLINE
+void
+_OSWriteSwapInt16(
+	volatile void   * _base,
+	uintptr_t       _offset,
+	uint16_t        _data
+	)
+{
+	((struct _OSUnalignedU16 *)((uintptr_t)_base + _offset))->__val = _OSSwapInt16(_data);
+}
+#else
+__DARWIN_OS_INLINE
+void
+OSWriteSwapInt16(
+	volatile void   * _base,
+	uintptr_t       _offset,
+	uint16_t        _data
+	)
+{
+	((struct _OSUnalignedU16 *)((uintptr_t)_base + _offset))->__val = _OSSwapInt16(_data);
+}
+#endif
+
+#if defined(_POSIX_C_SOURCE) || defined(_XOPEN_SOURCE)
+__DARWIN_OS_INLINE
+void
+_OSWriteSwapInt32(
+	volatile void   * _base,
+	uintptr_t       _offset,
+	uint32_t        _data
+	)
+{
+	((struct _OSUnalignedU32 *)((uintptr_t)_base + _offset))->__val = _OSSwapInt32(_data);
+}
+#else
+__DARWIN_OS_INLINE
+void
+OSWriteSwapInt32(
+	volatile void   * _base,
+	uintptr_t       _offset,
+	uint32_t        _data
+	)
+{
+	((struct _OSUnalignedU32 *)((uintptr_t)_base + _offset))->__val = _OSSwapInt32(_data);
+}
+#endif
+
+#if defined(_POSIX_C_SOURCE) || defined(_XOPEN_SOURCE)
+__DARWIN_OS_INLINE
+void
+_OSWriteSwapInt64(
+	volatile void    * _base,
+	uintptr_t        _offset,
+	uint64_t         _data
+	)
+{
+	((struct _OSUnalignedU64 *)((uintptr_t)_base + _offset))->__val = _OSSwapInt64(_data);
+}
+#else
+__DARWIN_OS_INLINE
+void
+OSWriteSwapInt64(
+	volatile void    * _base,
+	uintptr_t        _offset,
+	uint64_t         _data
+	)
+{
+	((struct _OSUnalignedU64 *)((uintptr_t)_base + _offset))->__val = _OSSwapInt64(_data);
+}
+#endif
+
+#endif /* ! _OS_OSBYTEORDERARM_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSKext.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSKext.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSKext.h	2020-06-13 21:17:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSKext.h	2020-07-17 02:24:42.000000000 -0400
@@ -423,8 +423,9 @@
  */
 	static OSReturn loadFileSetKexts(OSDictionary * requestDict);
 
-#if defined(__x86_64__) || defined(__i386__)
 	static OSReturn loadKCFileSet(const char *filepath, kc_kind_t type);
+
+#if defined(__x86_64__) || defined(__i386__)
 	static OSReturn mapKCFileSet(
 		void                 *control,
 		vm_size_t            fsize,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSMetaClass.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSMetaClass.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSMetaClass.h	2020-06-13 21:17:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSMetaClass.h	2020-07-17 06:24:28.000000000 -0400
@@ -153,12 +153,12 @@
 
 #include <TargetConditionals.h>
 
-#if (TARGET_OS_IPHONE && !TARGET_OS_SIMULATOR)
+#if (TARGET_OS_IPHONE && !TARGET_OS_SIMULATOR) || (TARGET_OS_OSX && TARGET_CPU_ARM64)
 #define APPLE_KEXT_VTABLE_PADDING   0
-#else /* (TARGET_OS_IPHONE && !TARGET_OS_SIMULATOR) */
+#else /* (TARGET_OS_IPHONE && !TARGET_OS_SIMULATOR) || (TARGET_OS_OSX && TARGET_CPU_ARM64) */
 /*! @parseOnly */
 #define APPLE_KEXT_VTABLE_PADDING   1
-#endif /* (TARGET_OS_IPHONE && !TARGET_OS_SIMULATOR) */
+#endif /* (TARGET_OS_IPHONE && !TARGET_OS_SIMULATOR) || (TARGET_OS_OSX && TARGET_CPU_ARM64) */
 
 
 #define APPLE_KEXT_ALIGN_CONTAINERS     (0 == APPLE_KEXT_VTABLE_PADDING)
@@ -166,6 +166,8 @@
 #if defined(__LP64__)
 /*! @parseOnly */
 #define APPLE_KEXT_LEGACY_ABI  0
+#elif defined(__arm__) && (__GNUC__ > 4 || (__GNUC__ == 4 && __GNUC_MINOR__ >= 2))
+#define APPLE_KEXT_LEGACY_ABI  0
 #else
 #define APPLE_KEXT_LEGACY_ABI  1
 #endif
@@ -428,7 +430,11 @@
 
 	typedef void (*_ptf_t)(void);
 
-#if   defined(__i386__) || defined(__x86_64__)
+#if defined(__arm__) || defined(__arm64__)
+
+	static _ptf_t _ptmf2ptf(const OSMetaClassBase * self, void (OSMetaClassBase::*func)(void));
+
+#elif defined(__i386__) || defined(__x86_64__)
 
 // Slightly less arcane and slightly less evil code to do
 // the same for kexts compiled with the standard Itanium C++
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/libkern.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/libkern.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/libkern.h	2020-06-13 21:17:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/libkern.h	2020-07-17 06:24:29.000000000 -0400
@@ -80,6 +80,9 @@
 #include <libkern/crc.h>
 #include <libkern/copyio.h>
 
+#if defined(__arm__) || defined(__arm64__)
+#include <arm/arch.h> /* for _ARM_ARCH_* */
+#endif
 
 #ifdef __APPLE_API_OBSOLETE
 /* BCD conversions. */
@@ -200,8 +203,13 @@
 static inline int
 clz(unsigned int num)
 {
+#if (__arm__ || __arm64__)
+	// On ARM, clz(0) is defined to return number of bits in the input type
+	return __builtin_clz(num);
+#else
 	// On Intel, clz(0) is undefined
 	return num ? __builtin_clz(num) : sizeof(num) * CHAR_BIT;
+#endif
 }
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/_structs.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/_structs.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/_structs.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/_structs.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,338 @@
+/*
+ * Copyright (c) 2004-2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+#ifndef _MACH_ARM__STRUCTS_H_
+#define _MACH_ARM__STRUCTS_H_
+
+#include <sys/cdefs.h> /* __DARWIN_UNIX03 */
+#include <machine/types.h> /* __uint32_t */
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_EXCEPTION_STATE struct __darwin_arm_exception_state
+_STRUCT_ARM_EXCEPTION_STATE
+{
+	__uint32_t __exception; /* number of arm exception taken */
+	__uint32_t __fsr;       /* Fault status */
+	__uint32_t __far;       /* Virtual Fault Address */
+};
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_ARM_EXCEPTION_STATE struct arm_exception_state
+_STRUCT_ARM_EXCEPTION_STATE
+{
+	__uint32_t exception;   /* number of arm exception taken */
+	__uint32_t fsr;         /* Fault status */
+	__uint32_t far;         /* Virtual Fault Address */
+};
+#endif /* __DARWIN_UNIX03 */
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_EXCEPTION_STATE64 struct __darwin_arm_exception_state64
+_STRUCT_ARM_EXCEPTION_STATE64
+{
+	__uint64_t __far;       /* Virtual Fault Address */
+	__uint32_t __esr;       /* Exception syndrome */
+	__uint32_t __exception; /* number of arm exception taken */
+};
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_ARM_EXCEPTION_STATE64 struct arm_exception_state64
+_STRUCT_ARM_EXCEPTION_STATE64
+{
+	__uint64_t far;         /* Virtual Fault Address */
+	__uint32_t esr;         /* Exception syndrome */
+	__uint32_t exception;   /* number of arm exception taken */
+};
+#endif /* __DARWIN_UNIX03 */
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_THREAD_STATE struct __darwin_arm_thread_state
+_STRUCT_ARM_THREAD_STATE
+{
+	__uint32_t __r[13]; /* General purpose register r0-r12 */
+	__uint32_t __sp;    /* Stack pointer r13 */
+	__uint32_t __lr;    /* Link register r14 */
+	__uint32_t __pc;    /* Program counter r15 */
+	__uint32_t __cpsr;  /* Current program status register */
+};
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_ARM_THREAD_STATE struct arm_thread_state
+_STRUCT_ARM_THREAD_STATE
+{
+	__uint32_t r[13];   /* General purpose register r0-r12 */
+	__uint32_t sp;      /* Stack pointer r13 */
+	__uint32_t lr;      /* Link register r14 */
+	__uint32_t pc;      /* Program counter r15 */
+	__uint32_t cpsr;    /* Current program status register */
+};
+#endif /* __DARWIN_UNIX03 */
+
+
+#define __DARWIN_OPAQUE_ARM_THREAD_STATE64 0
+#define __DARWIN_ARM_THREAD_STATE64_FLAGS_NO_PTRAUTH 0x1
+#define __DARWIN_ARM_THREAD_STATE64_FLAGS_IB_SIGNED_LR 0x2
+
+#define _STRUCT_ARM_THREAD_STATE64      struct arm_thread_state64
+_STRUCT_ARM_THREAD_STATE64
+{
+	__uint64_t    x[29];    /* General purpose registers x0-x28 */
+	__uint64_t    fp;               /* Frame pointer x29 */
+	__uint64_t    lr;               /* Link register x30 */
+	__uint64_t    sp;               /* Stack pointer x31 */
+	__uint64_t    pc;               /* Program counter */
+	__uint32_t    cpsr;             /* Current program status register */
+	__uint32_t    flags;    /* Flags describing structure format */
+};
+
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_VFP_STATE struct __darwin_arm_vfp_state
+_STRUCT_ARM_VFP_STATE
+{
+	__uint32_t __r[64];
+	__uint32_t __fpscr;
+};
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_ARM_VFP_STATE struct arm_vfp_state
+_STRUCT_ARM_VFP_STATE
+{
+	__uint32_t r[64];
+	__uint32_t fpscr;
+};
+#endif /* __DARWIN_UNIX03 */
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_NEON_STATE64 struct __darwin_arm_neon_state64
+#define _STRUCT_ARM_NEON_STATE   struct __darwin_arm_neon_state
+
+#if defined(__arm64__)
+_STRUCT_ARM_NEON_STATE64
+{
+	__uint128_t __v[32];
+	__uint32_t  __fpsr;
+	__uint32_t  __fpcr;
+};
+
+_STRUCT_ARM_NEON_STATE
+{
+	__uint128_t __v[16];
+	__uint32_t  __fpsr;
+	__uint32_t  __fpcr;
+};
+#elif defined(__arm__)
+/*
+ * No 128-bit intrinsic for ARM; leave it opaque for now.
+ */
+_STRUCT_ARM_NEON_STATE64
+{
+	char opaque[(32 * 16) + (2 * sizeof(__uint32_t))];
+} __attribute__((aligned(16)));
+
+_STRUCT_ARM_NEON_STATE
+{
+	char opaque[(16 * 16) + (2 * sizeof(__uint32_t))];
+} __attribute__((aligned(16)));
+
+#else
+#error Unknown architecture.
+#endif
+
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_ARM_NEON_STATE64 struct arm_neon_state64
+#define _STRUCT_ARM_NEON_STATE struct arm_neon_state
+
+#if defined(__arm64__)
+_STRUCT_ARM_NEON_STATE64
+{
+	__uint128_t q[32];
+	uint32_t    fpsr;
+	uint32_t    fpcr;
+};
+
+_STRUCT_ARM_NEON_STATE
+{
+	__uint128_t q[16];
+	uint32_t    fpsr;
+	uint32_t    fpcr;
+};
+#elif defined(__arm__)
+/*
+ * No 128-bit intrinsic for ARM; leave it opaque for now.
+ */
+_STRUCT_ARM_NEON_STATE64
+{
+	char opaque[(32 * 16) + (2 * sizeof(__uint32_t))];
+} __attribute__((aligned(16)));
+
+_STRUCT_ARM_NEON_STATE
+{
+	char opaque[(16 * 16) + (2 * sizeof(__uint32_t))];
+} __attribute__((aligned(16)));
+
+#else
+#error Unknown architecture.
+#endif
+
+#endif /* __DARWIN_UNIX03 */
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_AMX_STATE_V1 struct __darwin_arm_amx_state_v1
+_STRUCT_ARM_AMX_STATE_V1
+{
+	__uint8_t  __x[8][64];        /* 8 64-byte registers */
+	__uint8_t  __y[8][64];        /* 8 64-byte registers */
+	__uint8_t  __z[64][64];       /* 64 64-byte registers in an M-by-N matrix */
+	__uint64_t __amx_state_t_el1; /* AMX_STATE_T_EL1 value */
+} __attribute__((aligned(64)));
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_ARM_AMX_STATE_V1 struct arm_amx_state_v1
+_STRUCT_ARM_AMX_STATE_V1
+{
+	__uint8_t  x[8][64];        /* 8 64-byte registers */
+	__uint8_t  y[8][64];        /* 8 64-byte registers */
+	__uint8_t  z[64][64];       /* 64 64-byte registers in an M-by-N matrix */
+	__uint64_t amx_state_t_el1; /* AMX_STATE_T_EL1 value. */
+} __attribute__((aligned(64)));
+#endif /* __DARWIN_UNIX03 */
+
+#define _STRUCT_ARM_PAGEIN_STATE struct __arm_pagein_state
+_STRUCT_ARM_PAGEIN_STATE
+{
+	int __pagein_error;
+};
+
+/*
+ * Debug State
+ */
+#if defined(__arm__)
+/* Old-fashioned debug state is only for ARM */
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_DEBUG_STATE struct __darwin_arm_debug_state
+_STRUCT_ARM_DEBUG_STATE
+{
+	__uint32_t __bvr[16];
+	__uint32_t __bcr[16];
+	__uint32_t __wvr[16];
+	__uint32_t __wcr[16];
+};
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_ARM_DEBUG_STATE struct arm_debug_state
+_STRUCT_ARM_DEBUG_STATE
+{
+	__uint32_t bvr[16];
+	__uint32_t bcr[16];
+	__uint32_t wvr[16];
+	__uint32_t wcr[16];
+};
+#endif /* __DARWIN_UNIX03 */
+
+#elif defined(__arm64__)
+
+/* ARM's arm_debug_state is ARM64's arm_legacy_debug_state */
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_LEGACY_DEBUG_STATE struct __arm_legacy_debug_state
+_STRUCT_ARM_LEGACY_DEBUG_STATE
+{
+	__uint32_t __bvr[16];
+	__uint32_t __bcr[16];
+	__uint32_t __wvr[16];
+	__uint32_t __wcr[16];
+};
+#else /* __DARWIN_UNIX03 */
+#define _STRUCT_ARM_LEGACY_DEBUG_STATE struct arm_legacy_debug_state
+_STRUCT_ARM_LEGACY_DEBUG_STATE
+{
+	__uint32_t bvr[16];
+	__uint32_t bcr[16];
+	__uint32_t wvr[16];
+	__uint32_t wcr[16];
+};
+#endif /* __DARWIN_UNIX03 */
+#else
+#error unknown architecture
+#endif
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_DEBUG_STATE32 struct __darwin_arm_debug_state32
+_STRUCT_ARM_DEBUG_STATE32
+{
+	__uint32_t __bvr[16];
+	__uint32_t __bcr[16];
+	__uint32_t __wvr[16];
+	__uint32_t __wcr[16];
+	__uint64_t __mdscr_el1; /* Bit 0 is SS (Hardware Single Step) */
+};
+
+#define _STRUCT_ARM_DEBUG_STATE64 struct __darwin_arm_debug_state64
+_STRUCT_ARM_DEBUG_STATE64
+{
+	__uint64_t __bvr[16];
+	__uint64_t __bcr[16];
+	__uint64_t __wvr[16];
+	__uint64_t __wcr[16];
+	__uint64_t __mdscr_el1; /* Bit 0 is SS (Hardware Single Step) */
+};
+#else /* !__DARWIN_UNIX03 */
+#define _STRUCT_ARM_DEBUG_STATE32 struct arm_debug_state32
+_STRUCT_ARM_DEBUG_STATE32
+{
+	__uint32_t bvr[16];
+	__uint32_t bcr[16];
+	__uint32_t wvr[16];
+	__uint32_t wcr[16];
+	__uint64_t mdscr_el1; /* Bit 0 is SS (Hardware Single Step) */
+};
+
+#define _STRUCT_ARM_DEBUG_STATE64 struct arm_debug_state64
+_STRUCT_ARM_DEBUG_STATE64
+{
+	__uint64_t bvr[16];
+	__uint64_t bcr[16];
+	__uint64_t wvr[16];
+	__uint64_t wcr[16];
+	__uint64_t mdscr_el1; /* Bit 0 is SS (Hardware Single Step) */
+};
+#endif /* __DARWIN_UNIX03 */
+
+#if __DARWIN_UNIX03
+#define _STRUCT_ARM_CPMU_STATE64 struct __darwin_arm_cpmu_state64
+_STRUCT_ARM_CPMU_STATE64
+{
+	__uint64_t __ctrs[16];
+};
+#else /* __DARWIN_UNIX03 */
+#define _STRUCT_ARM_CPMU_STATE64 struct arm_cpmu_state64
+_STRUCT_ARM_CPMU_STATE64
+{
+	__uint64_t ctrs[16];
+};
+#endif /* !__DARWIN_UNIX03 */
+
+#endif /* _MACH_ARM__STRUCTS_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/asm.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/asm.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/asm.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/asm.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,320 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+/* 
+ * Mach Operating System
+ * Copyright (c) 1991,1990,1989 Carnegie Mellon University
+ * All Rights Reserved.
+ * 
+ * Permission to use, copy, modify and distribute this software and its
+ * documentation is hereby granted, provided that both the copyright
+ * notice and this permission notice appear in all copies of the
+ * software, derivative works or modified versions, and any portions
+ * thereof, and that both notices appear in supporting documentation.
+ * 
+ * CARNEGIE MELLON ALLOWS FREE USE OF THIS SOFTWARE IN ITS "AS IS"
+ * CONDITION.  CARNEGIE MELLON DISCLAIMS ANY LIABILITY OF ANY KIND FOR
+ * ANY DAMAGES WHATSOEVER RESULTING FROM THE USE OF THIS SOFTWARE.
+ * 
+ * Carnegie Mellon requests users of this software to return to
+ * 
+ *  Software Distribution Coordinator  or  Software.Distribution@CS.CMU.EDU
+ *  School of Computer Science
+ *  Carnegie Mellon University
+ *  Pittsburgh PA 15213-3890
+ * 
+ * any improvements or extensions that they make and grant Carnegie Mellon
+ * the rights to redistribute these changes.
+ */
+
+#ifndef	_ARM_ASM_H_
+#define	_ARM_ASM_H_
+
+#include <arm/arch.h>
+
+#define FRAME	pushl %ebp; movl %esp, %ebp
+#define EMARF	leave
+
+
+/* There is another definition of ALIGN for .c sources */
+#ifdef ASSEMBLER
+#define ALIGN 2
+#endif /* ASSEMBLER */
+
+#ifndef FALIGN
+#define FALIGN ALIGN
+#endif
+
+#define LB(x,n) n
+#if	__STDC__
+#ifndef __NO_UNDERSCORES__
+#define	LCL(x)	L ## x
+#define EXT(x) _ ## x
+#define LEXT(x) _ ## x ## :
+#else
+#define	LCL(x)	.L ## x
+#define EXT(x) x
+#define LEXT(x) x ## :
+#endif
+#define LBc(x,n) n ## :
+#define LBb(x,n) n ## b
+#define LBf(x,n) n ## f
+#else /* __STDC__ */
+#ifndef __NO_UNDERSCORES__
+#define LCL(x) L/**/x
+#define EXT(x) _/**/x
+#define LEXT(x) _/**/x/**/:
+#else /* __NO_UNDERSCORES__ */
+#define	LCL(x)	.L/**/x
+#define EXT(x) x
+#define LEXT(x) x/**/:
+#endif /* __NO_UNDERSCORES__ */
+#define LBc(x,n) n/**/:
+#define LBb(x,n) n/**/b
+#define LBf(x,n) n/**/f
+#endif /* __STDC__ */
+
+#define String	.asciz
+#define Value	.word
+#define Times(a,b) (a*b)
+#define Divide(a,b) (a/b)
+
+#if 0 /* TOTOJK */
+#ifdef __ELF__
+#define ELF_FUNC(x)	.type x,@function
+#define ELF_DATA(x)	.type x,@object
+#define ELF_SIZE(x,s)	.size x,s
+#else
+#define ELF_FUNC(x)
+#define ELF_DATA(x)
+#define ELF_SIZE(x,s)
+#endif
+#else
+#define ELF_FUNC(x)
+#define ELF_DATA(x)
+#define ELF_SIZE(x,s)
+#endif /* TODOJK */
+
+#define	Entry(x)	.globl EXT(x); ELF_FUNC(EXT(x)); .align FALIGN; LEXT(x)
+#define	ENTRY(x)	Entry(x) MCOUNT
+#define	ENTRY2(x,y)	.globl EXT(x); .globl EXT(y); \
+			ELF_FUNC(EXT(x)); ELF_FUNC(EXT(y)); \
+			.align FALIGN; LEXT(x); LEXT(y) \
+			MCOUNT
+#if __STDC__
+#define	ASENTRY(x) 	.globl x; .align FALIGN; x ## : ELF_FUNC(x) MCOUNT
+#else
+#define	ASENTRY(x) 	.globl x; .align FALIGN; x: ELF_FUNC(x) MCOUNT
+#endif /* __STDC__ */
+
+#define	DATA(x)		.globl EXT(x); ELF_DATA(EXT(x)); .align ALIGN; LEXT(x)
+
+#define End(x)		ELF_SIZE(x,.-x)
+#define END(x)		End(EXT(x))
+#define ENDDATA(x)	END(x)
+#define Enddata(x)	End(x)
+
+#ifdef ASSEMBLER
+
+#define MCOUNT
+
+#else /* NOT ASSEMBLER */
+
+/* These defines are here for .c files that wish to reference global symbols
+ * within __asm__ statements. 
+ */
+#ifndef __NO_UNDERSCORES__
+#define CC_SYM_PREFIX "_"
+#else
+#define CC_SYM_PREFIX ""
+#endif /* __NO_UNDERSCORES__ */
+#endif /* ASSEMBLER */
+
+#ifdef ASSEMBLER
+
+#if defined (_ARM_ARCH_4T)
+# define RET    bx      lr
+# define RETeq  bxeq    lr
+# define RETne  bxne    lr
+# ifdef __STDC__
+#  define RETc(c) bx##c lr
+# else
+#  define RETc(c) bx/**/c       lr
+# endif
+#else
+# define RET    mov     pc, lr
+# define RETeq  moveq   pc, lr
+# define RETne  movne   pc, lr
+# ifdef __STDC__
+#  define RETc(c) mov##c        pc, lr
+# else
+#  define RETc(c) mov/**/c      pc, lr
+# endif
+#endif
+
+#if defined (__thumb__)
+/* Provide a PI mechanism for thumb branching. */
+# define BRANCH_EXTERN(x)	ldr	pc, [pc, #-4] ;	\
+				.long	EXT(x)
+#else
+# define BRANCH_EXTERN(x)	b	EXT(x)
+#endif
+
+/*
+ * arg0: Register for thread pointer
+ */
+.macro READ_THREAD
+	mrc p15, 0, $0, c13, c0, 4  /* Read TPIDRPRW */
+.endmacro
+
+
+/* Macros for loading up addresses that are external to the .s file.
+ * LOAD_ADDR:  loads the address for (label) into (reg). Not safe for
+ *   loading to the PC.
+ * LOAD_ADDR_PC:  Variant for loading to the PC; load the address of (label)
+ *   into the pc.
+ * LOAD_ADDR_GEN_DEF:  The general definition needed to support loading
+ *   a label address.
+ *
+ * Usage:  For any label accessed, we require one (and only one) instance
+ *   of LOAD_ADDR_GEN_DEF(label).
+ * 
+ * Example:
+ *   LOAD_ADDR(r0, arm_init)
+ *   LOAD_ADDR(lr, arm_init_cpu)
+ *   LOAD_ADDR_PC(arm_init)
+ *   ...
+ *
+ *   LOAD_ADDR_GEN_DEF(arm_init)
+ *   LOAD_ADDR_GEN_DEF(arm_init_cpu)
+ */
+
+#if SLIDABLE
+/* Definitions for a position dependent kernel using non-lazy pointers.
+ */
+
+/* TODO: Make this work with thumb .s files. */
+#define PC_INC	0x8
+
+/* We need wrapper macros in order to ensure that __LINE__ is expanded.
+ *
+ * There is some small potential for duplicate labels here, but because
+ *   we do not export the generated labels, it should not be an issue.
+ */
+
+#define GLUE_LABEL_GUTS(label, tag) L_##label##_##tag##_glue
+#define GLUE_LABEL(label, tag) GLUE_LABEL_GUTS(label, tag)
+
+#define LOAD_ADDR(reg, label)                                                                   \
+	movw	reg, :lower16:(label##$non_lazy_ptr - (GLUE_LABEL(label, __LINE__) + PC_INC)) ; \
+	movt	reg, :upper16:(label##$non_lazy_ptr - (GLUE_LABEL(label, __LINE__) + PC_INC)) ; \
+GLUE_LABEL(label, __LINE__): ;                                                                  \
+	ldr	reg, [pc, reg]
+
+/* Designed with the understanding that directly branching to thumb code
+ *   is unreliable; this should allow for dealing with __thumb__ in
+ *   assembly; the non-thumb variant still needs to provide the glue label
+ *   to avoid failing to build on undefined symbols.
+ *
+ * TODO: Make this actually use a scratch register; this macro is convenient
+ *   for translating (ldr pc, [?]) to a slidable format without the risk of
+ *   clobbering registers, but it is also wasteful.
+ */
+#if defined(__thumb__)
+#define LOAD_ADDR_PC(label)    \
+	stmfd	sp!, { r0 } ;  \
+	stmfd	sp!, { r0 } ;  \
+	LOAD_ADDR(r0, label) ; \
+	str	r0, [sp, #4] ; \
+	ldmfd	sp!, { r0 } ;  \
+	ldmfd	sp!, { pc }
+#else
+#define LOAD_ADDR_PC(label) \
+	b	EXT(label)
+#endif
+
+#define LOAD_ADDR_GEN_DEF(label)                                   \
+	.section __DATA,__nl_symbol_ptr,non_lazy_symbol_pointers ; \
+	.align 2 ;                                                 \
+label##$non_lazy_ptr: ;                                            \
+	.indirect_symbol	EXT(label) ;                       \
+	.long			0
+
+#else /* !SLIDABLE */
+
+/* Definitions for a position dependent kernel */
+#define LOAD_ADDR(reg, label)  \
+	ldr	reg, L_##label
+
+#if defined(__thumb__)
+#define LOAD_ADDR_PC(label)   \
+	ldr	pc, L_##label
+#else
+#define LOAD_ADDR_PC(label) \
+	b	EXT(label)
+#endif
+
+#define LOAD_ADDR_GEN_DEF(label)  \
+	.text ;                   \
+	.align 2 ;                \
+L_##label: ;                      \
+	.long	EXT(label)
+
+#endif /* SLIDABLE */
+
+/* The linker can deal with branching from ARM to thumb in unconditional
+ *   branches, but not in conditional branches.  To support this in our
+ *   assembly (which allows us to build xnu without -mno-thumb), use the
+ *   following macros for branching conditionally to external symbols.
+ *   These macros are used just like the corresponding conditional branch
+ *   instructions.
+ */
+
+#define SHIM_LABEL_GUTS(line_num) L_cond_extern_##line_num##_shim
+#define SHIM_LABEL(line_num) SHIM_LABEL_GUTS(line_num)
+
+#define COND_EXTERN_BEQ(label)         \
+	bne	SHIM_LABEL(__LINE__) ; \
+	b	EXT(label) ;           \
+SHIM_LABEL(__LINE__):
+
+#define COND_EXTERN_BLNE(label)        \
+	beq	SHIM_LABEL(__LINE__) ; \
+	bl	EXT(label) ;           \
+SHIM_LABEL(__LINE__):
+
+#define COND_EXTERN_BLGT(label)        \
+	ble	SHIM_LABEL(__LINE__) ; \
+	bl	EXT(label) ;           \
+SHIM_LABEL(__LINE__):
+
+#endif /* ASSEMBLER */
+
+#endif /* _ARM_ASM_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/boolean.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/boolean.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/boolean.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/boolean.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,70 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+/*
+ * Mach Operating System
+ * Copyright (c) 1991,1990,1989 Carnegie Mellon University
+ * All Rights Reserved.
+ *
+ * Permission to use, copy, modify and distribute this software and its
+ * documentation is hereby granted, provided that both the copyright
+ * notice and this permission notice appear in all copies of the
+ * software, derivative works or modified versions, and any portions
+ * thereof, and that both notices appear in supporting documentation.
+ *
+ * CARNEGIE MELLON ALLOWS FREE USE OF THIS SOFTWARE IN ITS "AS IS"
+ * CONDITION.  CARNEGIE MELLON DISCLAIMS ANY LIABILITY OF ANY KIND FOR
+ * ANY DAMAGES WHATSOEVER RESULTING FROM THE USE OF THIS SOFTWARE.
+ *
+ * Carnegie Mellon requests users of this software to return to
+ *
+ *  Software Distribution Coordinator  or  Software.Distribution@CS.CMU.EDU
+ *  School of Computer Science
+ *  Carnegie Mellon University
+ *  Pittsburgh PA 15213-3890
+ *
+ * any improvements or extensions that they make and grant Carnegie Mellon
+ * the rights to redistribute these changes.
+ */
+/*
+ */
+
+/*
+ *	File:	boolean.h
+ *
+ *	Boolean type, for ARM.
+ */
+
+#ifndef _MACH_ARM_BOOLEAN_H_
+#define _MACH_ARM_BOOLEAN_H_
+
+typedef int             boolean_t;
+
+#endif  /* _MACH_ARM_BOOLEAN_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/exception.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/exception.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/exception.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/exception.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,79 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+#ifndef _MACH_ARM_EXCEPTION_H_
+#define _MACH_ARM_EXCEPTION_H_
+
+#define EXC_TYPES_COUNT         14      /* incl. illegal exception 0 */
+
+#define EXC_MASK_MACHINE         0
+
+#define EXCEPTION_CODE_MAX       2      /*  code and subcode */
+
+
+/*
+ *	Trap numbers as defined by the hardware exception vectors.
+ */
+
+/*
+ *      EXC_BAD_INSTRUCTION
+ */
+
+#define EXC_ARM_UNDEFINED       1       /* Undefined */
+
+/*
+ *      EXC_ARITHMETIC
+ */
+
+#define EXC_ARM_FP_UNDEFINED    0       /* Undefined Floating Point Exception */
+#define EXC_ARM_FP_IO           1       /* Invalid Floating Point Operation */
+#define EXC_ARM_FP_DZ           2       /* Floating Point Divide by Zero */
+#define EXC_ARM_FP_OF           3       /* Floating Point Overflow */
+#define EXC_ARM_FP_UF           4       /* Floating Point Underflow */
+#define EXC_ARM_FP_IX           5       /* Inexact Floating Point Result */
+#define EXC_ARM_FP_ID           6       /* Floating Point Denormal Input */
+
+/*
+ *      EXC_BAD_ACCESS
+ *      Note: do not conflict with kern_return_t values returned by vm_fault
+ */
+
+#define EXC_ARM_DA_ALIGN        0x101   /* Alignment Fault */
+#define EXC_ARM_DA_DEBUG        0x102   /* Debug (watch/break) Fault */
+#define EXC_ARM_SP_ALIGN        0x103   /* SP Alignment Fault */
+#define EXC_ARM_SWP             0x104   /* SWP instruction */
+#define EXC_ARM_PAC_FAIL        0x105   /* PAC authentication failure */
+
+/*
+ *	EXC_BREAKPOINT
+ */
+
+#define EXC_ARM_BREAKPOINT      1       /* breakpoint trap */
+
+
+#endif  /* _MACH_ARM_EXCEPTION_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/kern_return.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/kern_return.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/kern_return.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/kern_return.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,74 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+/*
+ * Mach Operating System
+ * Copyright (c) 1991,1990,1989 Carnegie Mellon University
+ * All Rights Reserved.
+ *
+ * Permission to use, copy, modify and distribute this software and its
+ * documentation is hereby granted, provided that both the copyright
+ * notice and this permission notice appear in all copies of the
+ * software, derivative works or modified versions, and any portions
+ * thereof, and that both notices appear in supporting documentation.
+ *
+ * CARNEGIE MELLON ALLOWS FREE USE OF THIS SOFTWARE IN ITS "AS IS"
+ * CONDITION.  CARNEGIE MELLON DISCLAIMS ANY LIABILITY OF ANY KIND FOR
+ * ANY DAMAGES WHATSOEVER RESULTING FROM THE USE OF THIS SOFTWARE.
+ *
+ * Carnegie Mellon requests users of this software to return to
+ *
+ *  Software Distribution Coordinator  or  Software.Distribution@CS.CMU.EDU
+ *  School of Computer Science
+ *  Carnegie Mellon University
+ *  Pittsburgh PA 15213-3890
+ *
+ * any improvements or extensions that they make and grant Carnegie Mellon
+ * the rights to redistribute these changes.
+ */
+/*
+ */
+
+/*
+ *	File:	kern_return.h
+ *	Author:	Avadis Tevanian, Jr., Michael Wayne Young
+ *	Date:	1985
+ *
+ *	Machine-dependent kernel return definitions.
+ */
+
+#ifndef _MACH_ARM_KERN_RETURN_H_
+#define _MACH_ARM_KERN_RETURN_H_
+
+#ifndef ASSEMBLER
+typedef int             kern_return_t;
+#endif  /* ASSEMBLER */
+
+#endif  /* _MACH_ARM_KERN_RETURN_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/ndr_def.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/ndr_def.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/ndr_def.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/ndr_def.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,45 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+
+/* NDR record for Intel x86s */
+
+#include <mach/ndr.h>
+
+NDR_record_t NDR_record = {
+	0,                      /* mig_reserved */
+	0,                      /* mig_reserved */
+	0,                      /* mig_reserved */
+	NDR_PROTOCOL_2_0,
+	NDR_INT_LITTLE_ENDIAN,
+	NDR_CHAR_ASCII,
+	NDR_FLOAT_IEEE,
+	0,
+};
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/processor_info.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/processor_info.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/processor_info.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/processor_info.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,72 @@
+/*
+ * Copyright (c) 2007-2018 Apple Inc. All rights reserved.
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
+#ifndef _MACH_ARM_PROCESSOR_INFO_H_
+#define _MACH_ARM_PROCESSOR_INFO_H_
+
+#define PROCESSOR_CPU_STAT   0x10000003 /* Low-level CPU statistics */
+#define PROCESSOR_CPU_STAT64 0x10000004 /* Low-level CPU statistics, in full 64-bit */
+
+#include <stdint.h> /* uint32_t, uint64_t */
+
+struct processor_cpu_stat {
+	uint32_t irq_ex_cnt;
+	uint32_t ipi_cnt;
+	uint32_t timer_cnt;
+	uint32_t undef_ex_cnt;
+	uint32_t unaligned_cnt;
+	uint32_t vfp_cnt;
+	uint32_t vfp_shortv_cnt;
+	uint32_t data_ex_cnt;
+	uint32_t instr_ex_cnt;
+};
+
+typedef struct processor_cpu_stat  processor_cpu_stat_data_t;
+typedef struct processor_cpu_stat *processor_cpu_stat_t;
+#define PROCESSOR_CPU_STAT_COUNT ((mach_msg_type_number_t) \
+	        (sizeof(processor_cpu_stat_data_t) / sizeof(natural_t)))
+
+struct processor_cpu_stat64 {
+	uint64_t irq_ex_cnt;
+	uint64_t ipi_cnt;
+	uint64_t timer_cnt;
+	uint64_t undef_ex_cnt;
+	uint64_t unaligned_cnt;
+	uint64_t vfp_cnt;
+	uint64_t vfp_shortv_cnt;
+	uint64_t data_ex_cnt;
+	uint64_t instr_ex_cnt;
+	uint64_t pmi_cnt;
+} __attribute__((packed, aligned(4)));
+
+typedef struct processor_cpu_stat64  processor_cpu_stat64_data_t;
+typedef struct processor_cpu_stat64 *processor_cpu_stat64_t;
+#define PROCESSOR_CPU_STAT64_COUNT ((mach_msg_type_number_t) \
+	        (sizeof(processor_cpu_stat64_data_t) / sizeof(integer_t)))
+
+#endif /* _MACH_ARM_PROCESSOR_INFO_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/rpc.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/rpc.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/rpc.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/rpc.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,35 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+
+#ifndef _MACH_ARM_RPC_H_
+#define _MACH_ARM_RPC_H_
+
+#endif /* _MACH_ARM_RPC_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/sdt_isa.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/sdt_isa.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/sdt_isa.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/sdt_isa.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,443 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
+ */
+/*
+ * CDDL HEADER START
+ *
+ * The contents of this file are subject to the terms of the
+ * Common Development and Distribution License, Version 1.0 only
+ * (the "License").  You may not use this file except in compliance
+ * with the License.
+ *
+ * You can obtain a copy of the license at usr/src/OPENSOLARIS.LICENSE
+ * or http://www.opensolaris.org/os/licensing.
+ * See the License for the specific language governing permissions
+ * and limitations under the License.
+ *
+ * When distributing Covered Code, include this CDDL HEADER in each
+ * file and include the License file at usr/src/OPENSOLARIS.LICENSE.
+ * If applicable, add the following below this CDDL HEADER, with the
+ * fields enclosed by brackets "[]" replaced with your own identifying
+ * information: Portions Copyright [yyyy] [name of copyright owner]
+ *
+ * CDDL HEADER END
+ */
+/*
+ * Copyright 2004 Sun Microsystems, Inc.  All rights reserved.
+ * Use is subject to license terms.
+ */
+
+#ifndef _MACH_ARM_SDT_ISA_H
+#define _MACH_ARM_SDT_ISA_H
+
+/*
+ * Only define when testing.  This makes the calls into actual calls to
+ * test functions.
+ */
+/* #define DTRACE_CALL_TEST */
+
+#define DTRACE_STRINGIFY(s) #s
+#define DTRACE_TOSTRING(s) DTRACE_STRINGIFY(s)
+
+/*
+ * For the kernel, set an explicit global label so the symbol can be located
+ */
+#ifdef __arm__
+
+#define DTRACE_LABEL(p, n)                                                              \
+	".pushsection __DATA, __sdt_cstring, cstring_literals\n\t"                      \
+	"1: .ascii \"" DTRACE_STRINGIFY(p##___) "\\0\"\n\t"                             \
+	"2: .ascii \"" DTRACE_STRINGIFY(n) "\\0\"\n\t"                                  \
+	".popsection" "\n\t"                                                            \
+	".pushsection __DATA, __sdt, regular, live_support\n\t"                         \
+	".p2align	2\n\t"                                                          \
+	"l3_%=:\n\t"                                                                    \
+	".long 4f""\n\t"                                                                \
+	".long 1b""\n\t"                                                                \
+	".long 2b""\n\t"                                                                \
+	".popsection" "\n\t"                                                            \
+	"4:"
+#else /* __arm64__ */
+
+#define DTRACE_LABEL(p, n)                                                              \
+	".pushsection __DATA, __sdt_cstring, cstring_literals\n\t"                      \
+	"1: .ascii \"" DTRACE_STRINGIFY(p##___) "\\0\"\n\t"                             \
+	"2: .ascii \"" DTRACE_STRINGIFY(n) "\\0\"\n\t"                                  \
+	".popsection" "\n\t"                                                            \
+	".pushsection __DATA, __sdt, regular, live_support\n\t"                         \
+	".p2align 3\n\t"                                                                \
+	"l3_%=:\n\t"                                                                    \
+	".quad 4f""\n\t"                                                                \
+	".quad 1b""\n\t"                                                                \
+	".quad 2b""\n\t"                                                                \
+	".popsection" "\n\t"                                                            \
+	"4:"
+#endif
+
+#ifdef DTRACE_CALL_TEST
+
+#define DTRACE_CALL(p, n)        \
+	DTRACE_LABEL(p,n)       \
+	DTRACE_CALL_INSN(p,n)
+
+#else   /* !DTRACE_CALL_TEST */
+
+#define DTRACE_CALL(p, n)        \
+	DTRACE_LABEL(p,n)       \
+	DTRACE_NOPS
+
+#endif  /* !DTRACE_CALL_TEST */
+
+#if defined(__arm__)
+
+#define DTRACE_NOPS                     \
+	"nop"			"\n\t"
+
+#define DTRACE_CALL_INSN(p, n)                                           \
+	"blx _dtracetest" DTRACE_STRINGIFY(_##p##_##n)	"\n\t"
+
+#ifdef __thumb__
+#define DTRACE_ALLOC_STACK(n)           \
+	"sub sp, #" #n		"\n\t"
+#define DTRACE_DEALLOC_STACK(n)         \
+	"add sp, #" #n		"\n\t"
+#else
+#define DTRACE_ALLOC_STACK(n)           \
+	"sub sp, sp, #" #n	"\n\t"
+#define DTRACE_DEALLOC_STACK(n)         \
+	"add sp, sp, #" #n	"\n\t"
+#endif
+
+#define ARG1_EXTENT     1
+#define ARGS2_EXTENT    2
+#define ARGS3_EXTENT    3
+#define ARGS4_EXTENT    4
+#define ARGS5_EXTENT    5
+#define ARGS6_EXTENT    6
+#define ARGS7_EXTENT    7
+#define ARGS8_EXTENT    8
+#define ARGS9_EXTENT    9
+#define ARGS10_EXTENT   10
+
+#define DTRACE_CALL0ARGS(provider, name)                        \
+	asm volatile (                                          \
+	        DTRACE_CALL(provider, name)                     \
+	        "# eat trailing nl+tab from DTRACE_CALL"        \
+	        :                                               \
+	        :                                               \
+	);
+
+#define DTRACE_CALL1ARG(provider, name)                         \
+	asm volatile ("ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0"                                                          \
+	);
+
+#define DTRACE_CALL2ARGS(provider, name)                        \
+	asm volatile ("ldr r1, [%0, #4]"						"\n\t"  \
+	              "ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0", "r1"                                                    \
+	);
+
+#define DTRACE_CALL3ARGS(provider, name)                        \
+	asm volatile ("ldr r2, [%0, #8]"						"\n\t"  \
+	              "ldr r1, [%0, #4]"						"\n\t"  \
+	              "ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0", "r1", "r2"                                              \
+	);
+
+#define DTRACE_CALL4ARGS(provider, name)                        \
+	asm volatile ("ldr r3, [%0, #12]"						"\n\t"  \
+	              "ldr r2, [%0, #8]"						"\n\t"  \
+	              "ldr r1, [%0, #4]"						"\n\t"  \
+	              "ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0", "r1", "r2", "r3"                                        \
+	);
+
+/*
+ * One of our ARM32 ABIs (armv7k) mandates that the stack be aligned to 16 bytes.
+ * We currently apply this constraint to all ARM32 DTRACE_CALL macros; hence the
+ * macros below will overallocate for some ABIs.
+ */
+#define DTRACE_CALL5ARGS(provider, name)                        \
+	asm volatile (                                                                          \
+	              DTRACE_ALLOC_STACK(16)                                                    \
+	              "ldr r0, [%0, #16]"						"\n\t"  \
+	              "str r0, [sp]"							"\n\t"  \
+	              "ldr r3, [%0, #12]"						"\n\t"  \
+	              "ldr r2, [%0, #8]"						"\n\t"  \
+	              "ldr r1, [%0, #4]"						"\n\t"  \
+	              "ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              DTRACE_DEALLOC_STACK(16)                                                  \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0", "r1", "r2", "r3"                                        \
+	);
+
+#define DTRACE_CALL6ARGS(provider, name)                        \
+	asm volatile (                                                                          \
+	              DTRACE_ALLOC_STACK(16)                                                    \
+	              "ldr r1, [%0, #20]"						"\n\t"  \
+	              "ldr r0, [%0, #16]"						"\n\t"  \
+	              "str r1, [sp, #4]"						"\n\t"  \
+	              "str r0, [sp]"							"\n\t"  \
+	              "ldr r3, [%0, #12]"						"\n\t"  \
+	              "ldr r2, [%0, #8]"						"\n\t"  \
+	              "ldr r1, [%0, #4]"						"\n\t"  \
+	              "ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              DTRACE_DEALLOC_STACK(16)                                                  \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0", "r1", "r2", "r3"                                        \
+	);
+
+#define DTRACE_CALL7ARGS(provider, name)                        \
+	asm volatile (                                                                          \
+	              DTRACE_ALLOC_STACK(16)                                                    \
+	              "ldr r2, [%0, #24]"						"\n\t"  \
+	              "ldr r1, [%0, #20]"						"\n\t"  \
+	              "ldr r0, [%0, #16]"						"\n\t"  \
+	              "str r2, [sp, #8]"						"\n\t"  \
+	              "str r1, [sp, #4]"						"\n\t"  \
+	              "str r0, [sp]"							"\n\t"  \
+	              "ldr r3, [%0, #12]"						"\n\t"  \
+	              "ldr r2, [%0, #8]"						"\n\t"  \
+	              "ldr r1, [%0, #4]"						"\n\t"  \
+	              "ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              DTRACE_DEALLOC_STACK(16)                                                  \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0", "r1", "r2", "r3"                                        \
+	);
+
+#define DTRACE_CALL8ARGS(provider, name)                        \
+	asm volatile (                                                                          \
+	              DTRACE_ALLOC_STACK(16)                                                    \
+	              "ldr r3, [%0, #28]"						"\n\t"  \
+	              "ldr r2, [%0, #24]"						"\n\t"  \
+	              "ldr r1, [%0, #20]"						"\n\t"  \
+	              "ldr r0, [%0, #16]"						"\n\t"  \
+	              "str r3, [sp, #12]"						"\n\t"  \
+	              "str r2, [sp, #8]"						"\n\t"  \
+	              "str r1, [sp, #4]"						"\n\t"  \
+	              "str r0, [sp]"							"\n\t"  \
+	              "ldr r3, [%0, #12]"						"\n\t"  \
+	              "ldr r2, [%0, #8]"						"\n\t"  \
+	              "ldr r1, [%0, #4]"						"\n\t"  \
+	              "ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              DTRACE_DEALLOC_STACK(16)                                                  \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0", "r1", "r2", "r3"                                        \
+	);
+
+#define DTRACE_CALL9ARGS(provider, name)                        \
+	asm volatile (                                                                          \
+	              DTRACE_ALLOC_STACK(32)                                                    \
+	              "ldr r0, [%0, #32]"						"\n\t"  \
+	              "str r0, [sp, #16]"						"\n\t"  \
+	              "ldr r3, [%0, #28]"						"\n\t"  \
+	              "ldr r2, [%0, #24]"						"\n\t"  \
+	              "ldr r1, [%0, #20]"						"\n\t"  \
+	              "ldr r0, [%0, #16]"						"\n\t"  \
+	              "str r3, [sp, #12]"						"\n\t"  \
+	              "str r2, [sp, #8]"						"\n\t"  \
+	              "str r1, [sp, #4]"						"\n\t"  \
+	              "str r0, [sp]"							"\n\t"  \
+	              "ldr r3, [%0, #12]"						"\n\t"  \
+	              "ldr r2, [%0, #8]"						"\n\t"  \
+	              "ldr r1, [%0, #4]"						"\n\t"  \
+	              "ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              DTRACE_DEALLOC_STACK(32)                                                  \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0", "r1", "r2", "r3"                                        \
+	);
+
+#define DTRACE_CALL10ARGS(provider, name)                       \
+	asm volatile (                                                                          \
+	              DTRACE_ALLOC_STACK(32)                                                    \
+	              "ldr r1, [%0, #36]"						"\n\t"  \
+	              "ldr r0, [%0, #32]"						"\n\t"  \
+	              "str r1, [sp, #20]"						"\n\t"  \
+	              "str r0, [sp, #16]"						"\n\t"  \
+	              "ldr r3, [%0, #28]"						"\n\t"  \
+	              "ldr r2, [%0, #24]"						"\n\t"  \
+	              "ldr r1, [%0, #20]"						"\n\t"  \
+	              "ldr r0, [%0, #16]"						"\n\t"  \
+	              "str r3, [sp, #12]"						"\n\t"  \
+	              "str r2, [sp, #8]"						"\n\t"  \
+	              "str r1, [sp, #4]"						"\n\t"  \
+	              "str r0, [sp]"							"\n\t"  \
+	              "ldr r3, [%0, #12]"						"\n\t"  \
+	              "ldr r2, [%0, #8]"						"\n\t"  \
+	              "ldr r1, [%0, #4]"						"\n\t"  \
+	              "ldr r0, [%0]"							"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              DTRACE_DEALLOC_STACK(32)                                                  \
+	              :                                                                         \
+	              : "l" (__dtrace_args)                                                     \
+	              : "memory", "r0", "r1", "r2", "r3"                                        \
+	);
+
+#elif defined(__arm64__)
+
+#define DTRACE_NOPS                                                     \
+	"nop"                   "\n\t"
+
+
+#define DTRACE_CALL_INSN(p, n)                                           \
+	"bl _dtracetest" DTRACE_STRINGIFY(_##p##_##n)	"\n\t"
+
+#define DTRACE_ALLOC_STACK(n)           \
+	"sub sp, sp, #" #n	"\n\t"
+#define DTRACE_DEALLOC_STACK(n)         \
+	"add sp, sp, #" #n	"\n\t"
+
+#define ARG1_EXTENT     1
+#define ARGS2_EXTENT    2
+#define ARGS3_EXTENT    3
+#define ARGS4_EXTENT    4
+#define ARGS5_EXTENT    5
+#define ARGS6_EXTENT    6
+#define ARGS7_EXTENT    7
+#define ARGS8_EXTENT    8
+#define ARGS9_EXTENT    9
+#define ARGS10_EXTENT   10
+
+#define DTRACE_CALL0ARGS(provider, name)                        \
+	asm volatile (                                          \
+	        DTRACE_CALL(provider, name)                     \
+	        "# eat trailing nl+tab from DTRACE_CALL"        \
+	        :                                               \
+	        :                                               \
+	);
+
+#define DTRACE_CALL1ARG(provider, name)                         \
+	asm volatile ("ldr x0, [%0]"							"\n\t"  \
+	    DTRACE_CALL(provider, name)                                                         \
+	              :                                                                         \
+	              : "r" (__dtrace_args)                                                     \
+	              : "memory", "x0"                                                          \
+	);
+
+#define DTRACE_CALL2ARGS(provider, name)                        \
+	asm volatile ("ldp x0, x1, [%0]"						"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "r" (__dtrace_args)                                                     \
+	              : "memory", "x0", "x1"                                                    \
+	);
+
+#define DTRACE_CALL3ARGS(provider, name)                        \
+	asm volatile ("ldr x2, [%0, #16]"						"\n\t"  \
+	              "ldp x0, x1, [%0]"						"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "r" (__dtrace_args)                                                     \
+	              : "memory", "x0", "x1", "x2"                                              \
+	);
+
+#define DTRACE_CALL4ARGS(provider, name)                        \
+	asm volatile ("ldp x2, x3, [%0, #16]"						"\n\t"  \
+	              "ldp x0, x1, [%0]"						"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "r" (__dtrace_args)                                                     \
+	              : "memory", "x0", "x1", "x2", "x3"                                        \
+	);
+
+#define DTRACE_CALL5ARGS(provider, name)                        \
+	asm volatile ("ldr x4, [%0, #32]"						"\n\t"  \
+	              "ldp x2, x3, [%0, #16]"						"\n\t"  \
+	              "ldp x0, x1, [%0]"						"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "r" (__dtrace_args)                                                     \
+	              : "memory", "x0", "x1", "x2", "x3", "x4"                                  \
+	);
+
+#define DTRACE_CALL6ARGS(provider, name)                        \
+	asm volatile ("ldp x4, x5, [%0, #32]"						"\n\t"  \
+	              "ldp x2, x3, [%0, #16]"						"\n\t"  \
+	              "ldp x0, x1, [%0]"						"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "r" (__dtrace_args)                                                     \
+	              : "memory", "x0", "x1", "x2", "x3", "x4", "x5"                            \
+	);
+
+#define DTRACE_CALL7ARGS(provider, name)                        \
+	asm volatile ("ldr x6, [%0, #48]"						"\n\t"  \
+	              "ldp x4, x5, [%0, #32]"						"\n\t"  \
+	              "ldp x2, x3, [%0, #16]"						"\n\t"  \
+	              "ldp x0, x1, [%0]"						"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "r" (__dtrace_args)                                                     \
+	              : "memory", "x0", "x1", "x2", "x3", "x4", "x5", "x6"                      \
+	);
+
+#define DTRACE_CALL8ARGS(provider, name)                        \
+	asm volatile ("ldp x6, x7, [%0, #48]"						"\n\t"  \
+	              "ldp x4, x5, [%0, #32]"						"\n\t"  \
+	              "ldp x2, x3, [%0, #16]"						"\n\t"  \
+	              "ldp x0, x1, [%0]"						"\n\t"  \
+	              DTRACE_CALL(provider, name)                                               \
+	              :                                                                         \
+	              : "r" (__dtrace_args)                                                     \
+	              : "memory", "x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7"                \
+	);
+
+/* Keep stack 16 byte aligned per ABI requirements */
+#define DTRACE_CALL9ARGS(provider, name)                        \
+	asm volatile (                                                                                  \
+	                      DTRACE_ALLOC_STACK(16)                                                    \
+	                      "ldr x0, [%0, #64]"						"\n\t"  \
+	                      "str x0, [sp]"							"\n\t"  \
+	                      "ldp x6, x7, [%0, #48]"						"\n\t"  \
+	                      "ldp x4, x5, [%0, #32]"						"\n\t"  \
+	                      "ldp x2, x3, [%0, #16]"						"\n\t"  \
+	                      "ldp x0, x1, [%0]"						"\n\t"  \
+	                      DTRACE_CALL(provider, name)                                               \
+	                      DTRACE_DEALLOC_STACK(16)                                                  \
+	                      :                                                                         \
+	                      : "r" (__dtrace_args)                                                     \
+	                      : "memory", "x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7"                \
+	        );
+
+#define DTRACE_CALL10ARGS(provider, name)                       \
+	asm volatile (                                                                          \
+	                      DTRACE_ALLOC_STACK(16)                                                    \
+	                      "ldp x0, x1, [%0, #64]"						"\n\t"  \
+	                      "stp x0, x1, [sp]"						"\n\t"  \
+	                      "ldp x6, x7, [%0, #48]"						"\n\t"  \
+	                      "ldp x4, x5, [%0, #32]"						"\n\t"  \
+	                      "ldp x2, x3, [%0, #16]"						"\n\t"  \
+	                      "ldp x0, x1, [%0]"						"\n\t"  \
+	                      DTRACE_CALL(provider, name)                                               \
+	                      DTRACE_DEALLOC_STACK(16)                                                  \
+	                      :                                                                         \
+	                      : "r" (__dtrace_args)                                                     \
+	                      : "memory", "x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7"                \
+	        );
+
+#endif /* __arm__ */
+
+#endif  /* _MACH_ARM_SDT_ISA_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/syscall_sw.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/syscall_sw.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/syscall_sw.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/syscall_sw.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,123 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+ * FILE_ID: syscall_sw.h
+ */
+
+#ifndef	_MACH_ARM_SYSCALL_SW_H_
+#define _MACH_ARM_SYSCALL_SW_H_
+
+#if defined(__arm__)
+
+#include <mach/machine/vm_param.h>
+#include <architecture/arm/asm_help.h>
+
+/* 0 to 4 args are already loaded in r0-r3 */
+#define _kernel_trap_0to4(trap_name, trap_number) \
+	mov		r12, # ## trap_number			/* load syscall number */ ; \
+	swi		#SWI_SYSCALL					; \
+	bx		lr								/* return */ ;
+
+#define _kernel_trap_5(trap_name, trap_number) \
+	mov		ip, sp							/* save pointer to args */ ; \
+	stmfd	sp!, { r4-r5 }					/* save r4-r5, keep stack 64-bit aligned */; \
+	ldr		r4, [ ip ]						/* load arg 5 */ ; \
+	mov		r12, # ## trap_number			/* load syscall number */ ; \
+	swi		#SWI_SYSCALL					; \
+	ldmfd	sp!, { r4-r5 }					/* restore r4-r5 */ ;\
+	bx		lr								/* return */ ;
+
+#define _kernel_trap_6to9(trap_name, trap_number, save_regs, arg_regs) \
+	mov		ip, sp							/* save pointer to args */ ; \
+	stmfd	sp!, { save_regs }				/* callee saved regs */; \
+	ldmia	ip, { arg_regs }				/* load arg registers (above r0-r3) */ ;\
+	mov		r12, # ## trap_number			/* load syscall number */ ; \
+	swi		#SWI_SYSCALL					; \
+	ldmfd	sp!, { save_regs }	 			/* restore callee saved regs */ ;\
+	bx		lr								/* return */ ;
+
+#define COMMA ,
+
+/* For the armv7k ABI, the alignment requirements may add padding. So we
+ * let the kernel figure it out and push extra on the stack to avoid un-needed
+ * copy-ins. We are relying on arguments that aren't in registers starting 
+ * 32 bytes from sp.  */
+#if __BIGGEST_ALIGNMENT__ > 4
+
+#define _kernel_trap_0(trap_name, trap_number) _kernel_trap_0to4(trap_name, trap_number)
+#define _kernel_trap_1(trap_name, trap_number) _kernel_trap_0to4(trap_name, trap_number)
+#define _kernel_trap_2(trap_name, trap_number) _kernel_trap_0to4(trap_name, trap_number)
+#define _kernel_trap_3(trap_name, trap_number) _kernel_trap_0to4(trap_name, trap_number)
+#define _kernel_trap_4(trap_name, trap_number) _kernel_trap_6to9(trap_name, trap_number, r4-r5, r4-r5)
+#undef _kernel_trap_5
+#define _kernel_trap_5(trap_name, trap_number) _kernel_trap_6to9(trap_name, trap_number, r4-r5, r4-r5)
+#define _kernel_trap_6(trap_name, trap_number) _kernel_trap_6to9(trap_name, trap_number, r4-r6 COMMA r8, r4-r6 COMMA r8)
+#define _kernel_trap_7(trap_name, trap_number) _kernel_trap_6to9(trap_name, trap_number, r4-r6 COMMA r8, r4-r6 COMMA r8)
+#define _kernel_trap_8(trap_name, trap_number) _kernel_trap_6to9(trap_name, trap_number, r4-r6 COMMA r8, r4-r6 COMMA r8)
+#define _kernel_trap_9(trap_name, trap_number) _kernel_trap_6to9(trap_name, trap_number, r4-r6 COMMA r8, r4-r6 COMMA r8)
+#else // !(__BIGGEST_ALIGNMENT__ > 4)
+
+#define _kernel_trap_0(trap_name, trap_number) _kernel_trap_0to4(trap_name, trap_number)
+#define _kernel_trap_1(trap_name, trap_number) _kernel_trap_0to4(trap_name, trap_number)
+#define _kernel_trap_2(trap_name, trap_number) _kernel_trap_0to4(trap_name, trap_number)
+#define _kernel_trap_3(trap_name, trap_number) _kernel_trap_0to4(trap_name, trap_number)
+#define _kernel_trap_4(trap_name, trap_number) _kernel_trap_0to4(trap_name, trap_number)
+/* _kernel_trap_5 defined above */
+#define _kernel_trap_6(trap_name, trap_number) _kernel_trap_6to9(trap_name, trap_number, r4-r5, r4-r5)
+/* need to save r8 not just for alignment but because mach_msg_trap overwrites the eighth argument */
+#define _kernel_trap_7(trap_name, trap_number) _kernel_trap_6to9(trap_name, trap_number, r4-r6 COMMA r8, r4-r6)
+#define _kernel_trap_8(trap_name, trap_number) _kernel_trap_6to9(trap_name, trap_number, r4-r6 COMMA r8, r4-r6 COMMA r8)
+/* there is only one nine-argument trap (mach_msg_overwrite_trap) and it doesn't use the ninth argument */
+#define _kernel_trap_9(trap_name, trap_number) _kernel_trap_8(trap_name, trap_number)
+
+#endif // __BIGGEST_ALIGNMENT__ > 4
+
+
+/* select the appropriate trap macro based off the number of args */
+#define kernel_trap(trap_name, trap_number, num_args) \
+	LEAF(_##trap_name, 0)	\
+	_kernel_trap_##num_args(trap_name, trap_number)
+
+#elif defined(__arm64__)
+
+#include <mach/machine/vm_param.h>
+
+#define kernel_trap(trap_name, trap_number, num_args) \
+.globl _##trap_name                                           %% \
+.text                                                         %% \
+.align  2                                                     %% \
+_##trap_name:                                                 %% \
+    mov x16, #(trap_number)                                   %% \
+    svc #SWI_SYSCALL                                          %% \
+    ret
+
+#else
+#error Unsupported architecture
+#endif
+
+#endif	/* _MACH_ARM_SYSCALL_SW_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/thread_state.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/thread_state.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/thread_state.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/thread_state.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,44 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+
+#ifndef _MACH_ARM_THREAD_STATE_H_
+#define _MACH_ARM_THREAD_STATE_H_
+
+/* Size of maximum exported thread state in words */
+#define ARM_THREAD_STATE_MAX    (1296)    /* Size of biggest state possible */
+
+#if defined (__arm__) || defined(__arm64__)
+#define THREAD_STATE_MAX        ARM_THREAD_STATE_MAX
+#else
+#error Unsupported arch
+#endif
+
+#endif  /* _MACH_ARM_THREAD_STATE_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/thread_status.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/thread_status.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/thread_status.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/thread_status.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,205 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+ * FILE_ID: thread_status.h
+ */
+
+
+#ifndef _ARM_THREAD_STATUS_H_
+#define _ARM_THREAD_STATUS_H_
+
+#include <mach/machine/_structs.h>
+#include <mach/message.h>
+#include <mach/vm_types.h>
+#include <mach/arm/thread_state.h>
+
+/*
+ *    Support for determining the state of a thread
+ */
+
+
+/*
+ *  Flavors
+ */
+
+#define ARM_THREAD_STATE         1
+#define ARM_UNIFIED_THREAD_STATE ARM_THREAD_STATE
+#define ARM_VFP_STATE            2
+#define ARM_EXCEPTION_STATE      3
+#define ARM_DEBUG_STATE          4 /* pre-armv8 */
+#define THREAD_STATE_NONE        5
+#define ARM_THREAD_STATE64       6
+#define ARM_EXCEPTION_STATE64    7
+//      ARM_THREAD_STATE_LAST    8 /* legacy */
+#define ARM_THREAD_STATE32       9
+
+/* API */
+#define ARM_DEBUG_STATE32        14
+#define ARM_DEBUG_STATE64        15
+#define ARM_NEON_STATE           16
+#define ARM_NEON_STATE64         17
+#define ARM_CPMU_STATE64         18
+
+
+/* API */
+#define ARM_AMX_STATE            24
+#define ARM_AMX_STATE_V1         25
+#define ARM_STATE_FLAVOR_IS_OTHER_VALID(_flavor_) \
+	((_flavor_) == ARM_AMX_STATE_V1)
+#define ARM_PAGEIN_STATE         27
+
+#define VALID_THREAD_STATE_FLAVOR(x) \
+	((x == ARM_THREAD_STATE) ||           \
+	 (x == ARM_VFP_STATE) ||              \
+	 (x == ARM_EXCEPTION_STATE) ||        \
+	 (x == ARM_DEBUG_STATE) ||            \
+	 (x == THREAD_STATE_NONE) ||          \
+	 (x == ARM_THREAD_STATE32) ||         \
+	 (x == ARM_THREAD_STATE64) ||         \
+	 (x == ARM_EXCEPTION_STATE64) ||      \
+	 (x == ARM_NEON_STATE) ||             \
+	 (x == ARM_NEON_STATE64) ||           \
+	 (x == ARM_DEBUG_STATE32) ||          \
+	 (x == ARM_DEBUG_STATE64) ||          \
+	 (x == ARM_PAGEIN_STATE) ||           \
+	 (ARM_STATE_FLAVOR_IS_OTHER_VALID(x)))
+
+struct arm_state_hdr {
+	uint32_t flavor;
+	uint32_t count;
+};
+typedef struct arm_state_hdr arm_state_hdr_t;
+
+typedef _STRUCT_ARM_THREAD_STATE   arm_thread_state_t;
+typedef _STRUCT_ARM_THREAD_STATE   arm_thread_state32_t;
+typedef _STRUCT_ARM_THREAD_STATE64 arm_thread_state64_t;
+
+
+struct arm_unified_thread_state {
+	arm_state_hdr_t ash;
+	union {
+		arm_thread_state32_t ts_32;
+		arm_thread_state64_t ts_64;
+	} uts;
+};
+#define ts_32 uts.ts_32
+#define ts_64 uts.ts_64
+typedef struct arm_unified_thread_state arm_unified_thread_state_t;
+
+#define ARM_THREAD_STATE_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_thread_state_t)/sizeof(uint32_t)))
+#define ARM_THREAD_STATE32_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_thread_state32_t)/sizeof(uint32_t)))
+#define ARM_THREAD_STATE64_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_thread_state64_t)/sizeof(uint32_t)))
+#define ARM_UNIFIED_THREAD_STATE_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_unified_thread_state_t)/sizeof(uint32_t)))
+
+
+typedef _STRUCT_ARM_VFP_STATE         arm_vfp_state_t;
+typedef _STRUCT_ARM_NEON_STATE        arm_neon_state_t;
+typedef _STRUCT_ARM_NEON_STATE        arm_neon_state32_t;
+typedef _STRUCT_ARM_NEON_STATE64      arm_neon_state64_t;
+
+typedef _STRUCT_ARM_AMX_STATE_V1       arm_amx_state_v1_t;
+
+typedef _STRUCT_ARM_EXCEPTION_STATE   arm_exception_state_t;
+typedef _STRUCT_ARM_EXCEPTION_STATE   arm_exception_state32_t;
+typedef _STRUCT_ARM_EXCEPTION_STATE64 arm_exception_state64_t;
+
+typedef _STRUCT_ARM_DEBUG_STATE32     arm_debug_state32_t;
+typedef _STRUCT_ARM_DEBUG_STATE64     arm_debug_state64_t;
+
+typedef _STRUCT_ARM_PAGEIN_STATE      arm_pagein_state_t;
+
+/*
+ * Otherwise not ARM64 kernel and we must preserve legacy ARM definitions of
+ * arm_debug_state for binary compatability of userland consumers of this file.
+ */
+#if defined(__arm__)
+typedef _STRUCT_ARM_DEBUG_STATE        arm_debug_state_t;
+#elif defined(__arm64__)
+typedef _STRUCT_ARM_LEGACY_DEBUG_STATE arm_debug_state_t;
+#else /* defined(__arm__) */
+#error Undefined architecture
+#endif /* defined(__arm__) */
+
+#define ARM_VFP_STATE_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_vfp_state_t)/sizeof(uint32_t)))
+
+#define ARM_EXCEPTION_STATE_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_exception_state_t)/sizeof(uint32_t)))
+
+#define ARM_EXCEPTION_STATE64_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_exception_state64_t)/sizeof(uint32_t)))
+
+#define ARM_DEBUG_STATE_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_debug_state_t)/sizeof(uint32_t)))
+
+#define ARM_DEBUG_STATE32_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_debug_state32_t)/sizeof(uint32_t)))
+
+#define ARM_PAGEIN_STATE_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_pagein_state_t)/sizeof(uint32_t)))
+
+#define ARM_DEBUG_STATE64_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_debug_state64_t)/sizeof(uint32_t)))
+
+#define ARM_NEON_STATE_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_neon_state_t)/sizeof(uint32_t)))
+
+#define ARM_NEON_STATE64_COUNT ((mach_msg_type_number_t) \
+	(sizeof (arm_neon_state64_t)/sizeof(uint32_t)))
+
+#define MACHINE_THREAD_STATE       ARM_THREAD_STATE
+#define MACHINE_THREAD_STATE_COUNT ARM_UNIFIED_THREAD_STATE_COUNT
+
+
+struct arm_amx_state {
+	arm_state_hdr_t ash;
+	union {
+		arm_amx_state_v1_t as_v1;
+	} uas;
+};
+#define as_v1 uas.as_v1
+typedef struct arm_amx_state arm_amx_state_t;
+
+#define ARM_AMX_STATE_V1_COUNT ((mach_msg_type_number_t) \
+	(sizeof(arm_amx_state_v1_t)/sizeof(unsigned int)))
+
+#define ARM_AMX_STATE_COUNT ((mach_msg_type_number_t) \
+	(sizeof(arm_amx_state_t)/sizeof(unsigned int)))
+
+
+/*
+ * Largest state on this machine:
+ */
+#define THREAD_MACHINE_STATE_MAX THREAD_STATE_MAX
+
+
+#endif /* _ARM_THREAD_STATUS_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/traps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/traps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/traps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/traps.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,32 @@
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
+#pragma once
+
+#define MACH_ARM_TRAP_ABSTIME -3
+#define MACH_ARM_TRAP_CONTTIME -4
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/vm_param.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/vm_param.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/vm_param.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/vm_param.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,154 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+ * FILE_ID: vm_param.h
+ */
+
+/*
+ *	ARM machine dependent virtual memory parameters.
+ */
+
+#ifndef _MACH_ARM_VM_PARAM_H_
+#define _MACH_ARM_VM_PARAM_H_
+
+
+
+#define BYTE_SIZE       8       /* byte size in bits */
+
+
+#ifndef __ASSEMBLER__
+
+#ifdef  __arm__
+#define PAGE_SHIFT_CONST        12
+#elif defined(__arm64__)
+extern int PAGE_SHIFT_CONST;
+#else
+#error Unsupported arch
+#endif
+
+#define PAGE_SHIFT              PAGE_SHIFT_CONST
+#define PAGE_SIZE               (1 << PAGE_SHIFT)
+#define PAGE_MASK               (PAGE_SIZE-1)
+
+#define VM_PAGE_SIZE            PAGE_SIZE
+
+#define machine_ptob(x)         ((x) << PAGE_SHIFT)
+
+/*
+ * Defined for the purpose of testing the pmap advertised page
+ * size; this does not necessarily match the hardware page size.
+ */
+#define TEST_PAGE_SIZE_16K      ((PAGE_SHIFT_CONST == 14))
+#define TEST_PAGE_SIZE_4K       ((PAGE_SHIFT_CONST == 12))
+
+#endif  /* !__ASSEMBLER__ */
+
+
+#define PAGE_MAX_SHIFT          14
+#define PAGE_MAX_SIZE           (1 << PAGE_MAX_SHIFT)
+#define PAGE_MAX_MASK           (PAGE_MAX_SIZE-1)
+
+#define PAGE_MIN_SHIFT          12
+#define PAGE_MIN_SIZE           (1 << PAGE_MIN_SHIFT)
+#define PAGE_MIN_MASK           (PAGE_MIN_SIZE-1)
+
+#define VM_MAX_PAGE_ADDRESS     MACH_VM_MAX_ADDRESS
+
+#ifndef __ASSEMBLER__
+
+
+#if defined (__arm__)
+
+#define VM_MIN_ADDRESS          ((vm_address_t) 0x00000000)
+#define VM_MAX_ADDRESS          ((vm_address_t) 0x80000000)
+
+/* system-wide values */
+#define MACH_VM_MIN_ADDRESS     ((mach_vm_offset_t) 0)
+#define MACH_VM_MAX_ADDRESS     ((mach_vm_offset_t) VM_MAX_ADDRESS)
+
+#elif defined (__arm64__)
+
+#define VM_MIN_ADDRESS          ((vm_address_t) 0x0000000000000000ULL)
+#define VM_MAX_ADDRESS          ((vm_address_t) 0x0000000080000000ULL)
+
+/* system-wide values */
+#define MACH_VM_MIN_ADDRESS_RAW 0x0ULL
+#define MACH_VM_MAX_ADDRESS_RAW 0x00007FFFFE000000ULL
+
+#define MACH_VM_MIN_ADDRESS     ((mach_vm_offset_t) MACH_VM_MIN_ADDRESS_RAW)
+#define MACH_VM_MAX_ADDRESS     ((mach_vm_offset_t) MACH_VM_MAX_ADDRESS_RAW)
+
+
+#else /* defined(__arm64__) */
+#error architecture not supported
+#endif
+
+#define VM_MAP_MIN_ADDRESS      VM_MIN_ADDRESS
+#define VM_MAP_MAX_ADDRESS      VM_MAX_ADDRESS
+
+
+#if defined (__arm__)
+#define VM_KERNEL_POINTER_SIGNIFICANT_BITS  32
+#define VM_MIN_KERNEL_ADDRESS   ((vm_address_t) 0x80000000)
+#define VM_MAX_KERNEL_ADDRESS   ((vm_address_t) 0xFFFEFFFF)
+#define VM_HIGH_KERNEL_WINDOW   ((vm_address_t) 0xFFFE0000)
+#elif defined (__arm64__)
+/*
+ * The minimum and maximum kernel address; some configurations may
+ * constrain the address space further.
+ */
+#define TiB(x) ((0ULL + (x)) << 40)
+#define GiB(x) ((0ULL + (x)) << 30)
+
+// Inform kexts about largest possible kernel address space
+#define VM_MIN_KERNEL_ADDRESS ((vm_address_t) (0ULL - TiB(2)))
+#define VM_MAX_KERNEL_ADDRESS   ((vm_address_t) 0xfffffffbffffffffULL)
+#else
+#error architecture not supported
+#endif
+
+#define VM_MIN_KERNEL_AND_KEXT_ADDRESS  \
+	                        VM_MIN_KERNEL_ADDRESS
+
+#if __has_feature(ptrauth_calls)
+#include <ptrauth.h>
+#define VM_KERNEL_STRIP_PTR(_v) (ptrauth_strip((void *)(uintptr_t)(_v), ptrauth_key_asia))
+#else /* !ptrauth_calls */
+#define VM_KERNEL_STRIP_PTR(_v) (_v)
+#endif /* ptrauth_calls */
+
+#define VM_KERNEL_ADDRESS(_va)  \
+	((((vm_address_t)VM_KERNEL_STRIP_PTR(_va)) >= VM_MIN_KERNEL_ADDRESS) && \
+	 (((vm_address_t)VM_KERNEL_STRIP_PTR(_va)) <= VM_MAX_KERNEL_ADDRESS))
+
+
+#endif  /* !__ASSEMBLER__ */
+
+#define SWI_SYSCALL     0x80
+
+#endif  /* _MACH_ARM_VM_PARAM_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/vm_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/vm_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/vm_types.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm/vm_types.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,157 @@
+/*
+ * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+/*
+ * Mach Operating System
+ * Copyright (c) 1991,1990,1989,1988 Carnegie Mellon University
+ * All Rights Reserved.
+ *
+ * Permission to use, copy, modify and distribute this software and its
+ * documentation is hereby granted, provided that both the copyright
+ * notice and this permission notice appear in all copies of the
+ * software, derivative works or modified versions, and any portions
+ * thereof, and that both notices appear in supporting documentation.
+ *
+ * CARNEGIE MELLON ALLOWS FREE USE OF THIS SOFTWARE IN ITS "AS IS"
+ * CONDITION.  CARNEGIE MELLON DISCLAIMS ANY LIABILITY OF ANY KIND FOR
+ * ANY DAMAGES WHATSOEVER RESULTING FROM THE USE OF THIS SOFTWARE.
+ *
+ * Carnegie Mellon requests users of this software to return to
+ *
+ *  Software Distribution Coordinator  or  Software.Distribution@CS.CMU.EDU
+ *  School of Computer Science
+ *  Carnegie Mellon University
+ *  Pittsburgh PA 15213-3890
+ *
+ * any improvements or extensions that they make and grant Carnegie Mellon
+ * the rights to redistribute these changes.
+ */
+/*
+ */
+
+/*
+ *	File:	vm_types.h
+ *	Author:	Avadis Tevanian, Jr.
+ *	Date: 1985
+ *
+ *	Header file for VM data types.  ARM version.
+ */
+
+#ifndef _MACH_ARM_VM_TYPES_H_
+#define _MACH_ARM_VM_TYPES_H_
+
+#ifndef ASSEMBLER
+
+#include <arm/_types.h>
+#include <stdint.h>
+#include <Availability.h>
+
+/*
+ * natural_t and integer_t are Mach's legacy types for machine-
+ * independent integer types (unsigned, and signed, respectively).
+ * Their original purpose was to define other types in a machine/
+ * compiler independent way.
+ *
+ * They also had an implicit "same size as pointer" characteristic
+ * to them (i.e. Mach's traditional types are very ILP32 or ILP64
+ * centric).  We will likely support x86 ABIs that do not follow
+ * either ofthese models (specifically LP64).  Therefore, we had to
+ * make a choice between making these types scale with pointers or stay
+ * tied to integers.  Because their use is predominantly tied to
+ * to the size of an integer, we are keeping that association and
+ * breaking free from pointer size guarantees.
+ *
+ * New use of these types is discouraged.
+ */
+typedef __darwin_natural_t      natural_t;
+typedef int                     integer_t;
+
+/*
+ * A vm_offset_t is a type-neutral pointer,
+ * e.g. an offset into a virtual memory space.
+ */
+#ifdef __LP64__
+typedef uintptr_t               vm_offset_t;
+typedef uintptr_t               vm_size_t;
+
+typedef uint64_t                mach_vm_address_t;
+typedef uint64_t                mach_vm_offset_t;
+typedef uint64_t                mach_vm_size_t;
+
+typedef uint64_t                vm_map_offset_t;
+typedef uint64_t                vm_map_address_t;
+typedef uint64_t                vm_map_size_t;
+#else
+typedef natural_t               vm_offset_t;
+/*
+ * A vm_size_t is the proper type for e.g.
+ * expressing the difference between two
+ * vm_offset_t entities.
+ */
+typedef natural_t               vm_size_t;
+
+/*
+ * This new type is independent of a particular vm map's
+ * implementation size - and represents appropriate types
+ * for all possible maps.  This is used for interfaces
+ * where the size of the map is not known - or we don't
+ * want to have to distinguish.
+ */
+#if defined(__IPHONE_OS_VERSION_MIN_REQUIRED) && (__IPHONE_OS_VERSION_MIN_REQUIRED < __IPHONE_5_0)
+typedef uint32_t                mach_vm_address_t;
+typedef uint32_t                mach_vm_offset_t;
+typedef uint32_t                mach_vm_size_t;
+#else
+typedef uint64_t                mach_vm_address_t;
+typedef uint64_t                mach_vm_offset_t;
+typedef uint64_t                mach_vm_size_t;
+#endif
+
+typedef uint32_t                vm_map_offset_t;
+typedef uint32_t                vm_map_address_t;
+typedef uint32_t                vm_map_size_t;
+#endif /* __LP64__ */
+
+
+typedef uint32_t                vm32_offset_t;
+typedef uint32_t                vm32_address_t;
+typedef uint32_t                vm32_size_t;
+
+typedef vm_offset_t             mach_port_context_t;
+
+
+#endif  /* ASSEMBLER */
+
+/*
+ * If composing messages by hand (please do not)
+ */
+#define MACH_MSG_TYPE_INTEGER_T MACH_MSG_TYPE_INTEGER_32
+
+#endif  /* _MACH_ARM_VM_TYPES_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm64/asm.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm64/asm.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm64/asm.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/arm64/asm.h	2020-07-17 02:24:43.000000000 -0400
@@ -0,0 +1,203 @@
+/*
+ * Copyright (c) 2007 Apple Inc. All rights reserved.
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
+ * @OSF_COPYRIGHT@
+ */
+/* 
+ * Mach Operating System
+ * Copyright (c) 1991,1990,1989 Carnegie Mellon University
+ * All Rights Reserved.
+ * 
+ * Permission to use, copy, modify and distribute this software and its
+ * documentation is hereby granted, provided that both the copyright
+ * notice and this permission notice appear in all copies of the
+ * software, derivative works or modified versions, and any portions
+ * thereof, and that both notices appear in supporting documentation.
+ * 
+ * CARNEGIE MELLON ALLOWS FREE USE OF THIS SOFTWARE IN ITS "AS IS"
+ * CONDITION.  CARNEGIE MELLON DISCLAIMS ANY LIABILITY OF ANY KIND FOR
+ * ANY DAMAGES WHATSOEVER RESULTING FROM THE USE OF THIS SOFTWARE.
+ * 
+ * Carnegie Mellon requests users of this software to return to
+ * 
+ *  Software Distribution Coordinator  or  Software.Distribution@CS.CMU.EDU
+ *  School of Computer Science
+ *  Carnegie Mellon University
+ *  Pittsburgh PA 15213-3890
+ * 
+ * any improvements or extensions that they make and grant Carnegie Mellon
+ * the rights to redistribute these changes.
+ */
+
+#ifndef	_ARM_ASM_H_
+#define	_ARM_ASM_H_
+
+#include <arm/arch.h>
+
+#ifndef __arm64__
+#error Why are we  including this?
+#endif 
+
+/* There is another definition of ALIGN for .c sources */
+#ifdef __ASSEMBLER__
+#define ALIGN 2
+#endif /* ASSEMBLER */
+
+#ifndef FALIGN
+#define FALIGN ALIGN
+#endif
+
+#define LB(x,n) n
+#if	__STDC__
+#ifndef __NO_UNDERSCORES__
+#define	LCL(x)	L ## x
+#define EXT(x) _ ## x
+#define LEXT(x) _ ## x ## :
+#else
+#define	LCL(x)	.L ## x
+#define EXT(x) x
+#define LEXT(x) x ## :
+#endif
+#define LBc(x,n) n ## :
+#define LBb(x,n) n ## b
+#define LBf(x,n) n ## f
+#else /* __STDC__ */
+#ifndef __NO_UNDERSCORES__
+#define LCL(x) L/**/x
+#define EXT(x) _/**/x
+#define LEXT(x) _/**/x/**/:
+#else /* __NO_UNDERSCORES__ */
+#define	LCL(x)	.L/**/x
+#define EXT(x) x
+#define LEXT(x) x/**/:
+#endif /* __NO_UNDERSCORES__ */
+#define LBc(x,n) n/**/:
+#define LBb(x,n) n/**/b
+#define LBf(x,n) n/**/f
+#endif /* __STDC__ */
+
+#define String	.asciz
+#define Value	.word
+#define Times(a,b) (a*b)
+#define Divide(a,b) (a/b)
+
+#ifdef __ASSEMBLER__
+#if	MACH_KDB
+#include <ddb/stab.h>
+/*
+ * This pseudo-assembler line is added so that there will be at least
+ *	one N_SO entry in the symbol stable to define the current file name.
+ */
+#endif	/* MACH_KDB */
+
+/*
+ * Multiline macros must use .macro syntax for now,
+ * as there is no ARM64 statement separator.
+ */
+.macro ENTRY 
+	.align FALIGN
+	.globl _$0 
+	_$0 : 
+.endmacro
+
+.macro ENTRY2
+	.align FALIGN
+	.globl _$0 
+	.globl _$1 
+	_$0 :
+	_$1 :
+.endmacro
+
+.macro READ_THREAD
+	mrs $0, TPIDR_EL1
+.endmacro
+
+.macro BRANCH_EXTERN
+	b _$0 
+.endmacro
+
+.macro CALL_EXTERN
+	bl _$0 
+.endmacro
+
+.macro MOV64
+	movk $0, #((($1) >> 48) & 0x000000000000FFFF), lsl #48
+	movk $0, #((($1) >> 32) & 0x000000000000FFFF), lsl #32
+	movk $0, #((($1) >> 16) & 0x000000000000FFFF), lsl #16
+	movk $0, #((($1) >> 00) & 0x000000000000FFFF), lsl #00
+.endmacro
+
+.macro MOV32
+	movz $0, #((($1) >> 16) & 0x000000000000FFFF), lsl #16
+	movk $0, #((($1) >> 00) & 0x000000000000FFFF), lsl #00
+.endmacro
+
+.macro ARM64_STACK_PROLOG
+#if __has_feature(ptrauth_returns)
+	pacibsp
+#endif
+.endmacro
+
+.macro ARM64_STACK_EPILOG
+#if __has_feature(ptrauth_returns)
+	retab
+#else
+	ret
+#endif
+.endmacro
+
+#define PUSH_FRAME			\
+	stp fp, lr, [sp, #-16]!		%% \
+	mov fp, sp			%%
+
+#define POP_FRAME			\
+	mov sp, fp			%% \
+	ldp fp, lr, [sp], #16		%%
+
+#define EXT(x) _ ## x
+
+
+#else /* NOT __ASSEMBLER__ */
+
+/* These defines are here for .c files that wish to reference global symbols
+ * within __asm__ statements. 
+ */
+#ifndef __NO_UNDERSCORES__
+#define CC_SYM_PREFIX "_"
+#else
+#define CC_SYM_PREFIX ""
+#endif /* __NO_UNDERSCORES__ */
+#endif /* __ASSEMBLER__ */
+
+#ifdef __ASSEMBLER__
+
+# define BRANCH_EXTERN(x)	b	EXT(x)
+
+#endif /* __ASSEMBLER__ */
+
+#endif /* _ARM_ASM_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/exc_server.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/exc_server.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/exc_server.h	2020-06-13 21:17:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/exc_server.h	2020-07-17 02:24:43.000000000 -0400
@@ -189,7 +189,7 @@
 		integer_t code[2];
 		int flavor;
 		mach_msg_type_number_t old_stateCnt;
-		natural_t old_state[614];
+		natural_t old_state[1296];
 	} __Request__exception_raise_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -211,7 +211,7 @@
 		integer_t code[2];
 		int flavor;
 		mach_msg_type_number_t old_stateCnt;
-		natural_t old_state[614];
+		natural_t old_state[1296];
 	} __Request__exception_raise_state_identity_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -255,7 +255,7 @@
 		kern_return_t RetCode;
 		int flavor;
 		mach_msg_type_number_t new_stateCnt;
-		natural_t new_state[614];
+		natural_t new_state[1296];
 	} __Reply__exception_raise_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -270,7 +270,7 @@
 		kern_return_t RetCode;
 		int flavor;
 		mach_msg_type_number_t new_stateCnt;
-		natural_t new_state[614];
+		natural_t new_state[1296];
 	} __Reply__exception_raise_state_identity_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_exc_server.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_exc_server.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_exc_server.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_exc_server.h	2020-07-17 02:24:43.000000000 -0400
@@ -189,7 +189,7 @@
 		int64_t code[2];
 		int flavor;
 		mach_msg_type_number_t old_stateCnt;
-		natural_t old_state[614];
+		natural_t old_state[1296];
 	} __Request__mach_exception_raise_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -211,7 +211,7 @@
 		int64_t code[2];
 		int flavor;
 		mach_msg_type_number_t old_stateCnt;
-		natural_t old_state[614];
+		natural_t old_state[1296];
 	} __Request__mach_exception_raise_state_identity_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -255,7 +255,7 @@
 		kern_return_t RetCode;
 		int flavor;
 		mach_msg_type_number_t new_stateCnt;
-		natural_t new_state[614];
+		natural_t new_state[1296];
 	} __Reply__mach_exception_raise_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -270,7 +270,7 @@
 		kern_return_t RetCode;
 		int flavor;
 		mach_msg_type_number_t new_stateCnt;
-		natural_t new_state[614];
+		natural_t new_state[1296];
 	} __Reply__mach_exception_raise_state_identity_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_vm.defs /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_vm.defs
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_vm.defs	2020-06-13 20:55:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_vm.defs	2020-07-17 02:24:43.000000000 -0400
@@ -326,8 +326,12 @@
 #if !defined(_MACH_VM_PUBLISH_AS_LOCAL_)
 routine PREFIX(KERNEL_SERVER_SUFFIX(mach_vm_map)) (
 #else
+#if defined(__arm__) && !LIBSYSCALL_INTERFACE
+routine _vm_map_arm(
+#else
 routine PREFIX(KERNEL_SERVER_SUFFIX(vm_map)) (
 #endif
+#endif
 		target_task	: vm_task_entry_t;
 	inout	address		: mach_vm_address_t;
 		size		: mach_vm_size_t;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/_structs.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/_structs.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/_structs.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/_structs.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/_structs.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/_structs.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/asm.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/asm.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/asm.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/asm.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,10 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/asm.h"
+#elif defined (__arm__) 
+#include "mach/arm/asm.h"
+#elif defined(__arm64__)
+#include "mach/arm64/asm.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/boolean.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/boolean.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/boolean.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/boolean.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/boolean.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/boolean.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/exception.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/exception.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/exception.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/exception.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/exception.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/exception.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/kern_return.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/kern_return.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/kern_return.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/kern_return.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/kern_return.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/kern_return.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/ndr_def.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/ndr_def.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/ndr_def.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/ndr_def.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/ndr_def.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/ndr_def.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/processor_info.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/processor_info.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/processor_info.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/processor_info.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/processor_info.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/processor_info.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/rpc.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/rpc.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/rpc.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/rpc.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/rpc.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/rpc.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/sdt_isa.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/sdt_isa.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/sdt_isa.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/sdt_isa.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include <mach/i386/sdt_isa.h>
+#elif defined (__arm__) || defined (__arm64__)
+#include <mach/arm/sdt_isa.h>
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/thread_state.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/thread_state.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/thread_state.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/thread_state.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/thread_state.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/thread_state.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/thread_status.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/thread_status.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/thread_status.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/thread_status.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/thread_status.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/thread_status.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/vm_param.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/vm_param.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/vm_param.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/vm_param.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/vm_param.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/vm_param.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/vm_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/vm_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/vm_types.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/vm_types.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "mach/i386/vm_types.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "mach/arm/vm_types.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/message.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/message.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/message.h	2020-06-13 21:17:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/message.h	2020-07-17 02:24:43.000000000 -0400
@@ -596,6 +596,7 @@
 #define round_msg(x)    (((mach_msg_size_t)(x) + sizeof (natural_t) - 1) & \
 	                        ~(sizeof (natural_t) - 1))
 
+
 /*
  *  There is no fixed upper bound to the size of Mach messages.
  */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_memory_server.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_memory_server.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_memory_server.h	2020-06-13 21:17:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_memory_server.h	2020-07-17 02:24:43.000000000 -0400
@@ -55,12 +55,21 @@
 #define VM_PROT_COW  0x8  /* must not interfere with normal prot assignments */
 #define VM_PROT_ZF  0x10  /* must not interfere with normal prot assignments */
 
+#ifdef  __arm__
+#define GLOBAL_SHARED_TEXT_SEGMENT      0x30000000U
+#define GLOBAL_SHARED_DATA_SEGMENT      0x38000000U
+#define GLOBAL_SHARED_SEGMENT_MASK      0xF8000000U
+
+#define SHARED_TEXT_REGION_SIZE         0x08000000
+#define SHARED_DATA_REGION_SIZE         0x08000000
+#else
 #define GLOBAL_SHARED_TEXT_SEGMENT      0x90000000U
 #define GLOBAL_SHARED_DATA_SEGMENT      0xA0000000U
 #define GLOBAL_SHARED_SEGMENT_MASK      0xF0000000U
 
 #define SHARED_TEXT_REGION_SIZE         0x10000000
 #define SHARED_DATA_REGION_SIZE         0x10000000
+#endif
 
 #if !defined(__LP64__)
 
@@ -74,8 +83,13 @@
  *  i.e. if the size is 0x10000000 the object can be mapped at
  *  0x20000000, or 0x30000000, but not 0x1000000
  */
+#ifdef  __arm__
+#define SHARED_TEXT_REGION_MASK         0x07FFFFFF
+#define SHARED_DATA_REGION_MASK         0x07FFFFFF
+#else
 #define SHARED_TEXT_REGION_MASK         0x0FFFFFFF
 #define SHARED_DATA_REGION_MASK         0x0FFFFFFF
+#endif
 
 
 /* flags field aliases for copyin_shared_file and load_shared_file */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_region.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_region.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_region.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_region.h	2020-07-17 02:24:43.000000000 -0400
@@ -49,6 +49,7 @@
 #define SHARED_REGION_NESTING_MIN_X86_64        0x0000000000200000ULL
 #define SHARED_REGION_NESTING_MAX_X86_64        0xFFFFFFFFFFE00000ULL
 
+
 #define SHARED_REGION_BASE_PPC                  0x90000000ULL
 #define SHARED_REGION_SIZE_PPC                  0x20000000ULL
 #define SHARED_REGION_NESTING_BASE_PPC          0x90000000ULL
@@ -79,8 +80,8 @@
 
 #define SHARED_REGION_BASE_ARM64                0x180000000ULL
 #define SHARED_REGION_SIZE_ARM64                0x100000000ULL
-#define SHARED_REGION_NESTING_BASE_ARM64        0x180000000ULL
-#define SHARED_REGION_NESTING_SIZE_ARM64        0x100000000ULL
+#define SHARED_REGION_NESTING_BASE_ARM64        SHARED_REGION_BASE_ARM64
+#define SHARED_REGION_NESTING_SIZE_ARM64        SHARED_REGION_SIZE_ARM64
 #define SHARED_REGION_NESTING_MIN_ARM64         ?
 #define SHARED_REGION_NESTING_MAX_ARM64         ?
 
@@ -98,6 +99,27 @@
 #define SHARED_REGION_NESTING_SIZE              SHARED_REGION_NESTING_SIZE_X86_64
 #define SHARED_REGION_NESTING_MIN               SHARED_REGION_NESTING_MIN_X86_64
 #define SHARED_REGION_NESTING_MAX               SHARED_REGION_NESTING_MAX_X86_64
+#elif defined(__arm__)
+#define SHARED_REGION_BASE                      SHARED_REGION_BASE_ARM
+#define SHARED_REGION_SIZE                      SHARED_REGION_SIZE_ARM
+#define SHARED_REGION_NESTING_BASE              SHARED_REGION_NESTING_BASE_ARM
+#define SHARED_REGION_NESTING_SIZE              SHARED_REGION_NESTING_SIZE_ARM
+#define SHARED_REGION_NESTING_MIN               SHARED_REGION_NESTING_MIN_ARM
+#define SHARED_REGION_NESTING_MAX               SHARED_REGION_NESTING_MAX_ARM
+#elif defined(__arm64__) && !defined(__LP64__)
+#define SHARED_REGION_BASE                      SHARED_REGION_BASE_ARM64_32
+#define SHARED_REGION_SIZE                      SHARED_REGION_SIZE_ARM64_32
+#define SHARED_REGION_NESTING_BASE              SHARED_REGION_NESTING_BASE_ARM64_32
+#define SHARED_REGION_NESTING_SIZE              SHARED_REGION_NESTING_SIZE_ARM64_32
+#define SHARED_REGION_NESTING_MIN               SHARED_REGION_NESTING_MIN_ARM64_32
+#define SHARED_REGION_NESTING_MAX               SHARED_REGION_NESTING_MAX_ARM64_32
+#elif defined(__arm64__) && defined(__LP64__)
+#define SHARED_REGION_BASE                      SHARED_REGION_BASE_ARM64
+#define SHARED_REGION_SIZE                      SHARED_REGION_SIZE_ARM64
+#define SHARED_REGION_NESTING_BASE              SHARED_REGION_NESTING_BASE_ARM64
+#define SHARED_REGION_NESTING_SIZE              SHARED_REGION_NESTING_SIZE_ARM64
+#define SHARED_REGION_NESTING_MIN               SHARED_REGION_NESTING_MIN_ARM64
+#define SHARED_REGION_NESTING_MAX               SHARED_REGION_NESTING_MAX_ARM64
 #endif
 
 /*
@@ -146,10 +168,11 @@
  *                  with VM_PROT_SLIDE, pages are shareable across different
  *                  shared regions which map the same file with the same relocation info.
  */
-#define VM_PROT_COW    0x08
-#define VM_PROT_ZF     0x10
-#define VM_PROT_SLIDE  0x20
-#define VM_PROT_NOAUTH 0x40
+#define VM_PROT_COW                      0x08
+#define VM_PROT_ZF                       0x10
+#define VM_PROT_SLIDE                    0x20
+#define VM_PROT_NOAUTH                   0x40
+#define VM_PROT_TRANSLATED_ALLOW_EXECUTE 0x80
 
 
 #endif /* _MACH_SHARED_REGION_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.h	2020-06-13 21:17:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.h	2020-07-17 02:24:43.000000000 -0400
@@ -976,7 +976,7 @@
 		NDR_record_t NDR;
 		thread_state_flavor_t flavor;
 		mach_msg_type_number_t new_stateCnt;
-		natural_t new_state[614];
+		natural_t new_state[1296];
 	} __Request__thread_create_running_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -1285,7 +1285,7 @@
 		NDR_record_t NDR;
 		thread_state_flavor_t flavor;
 		mach_msg_type_number_t new_stateCnt;
-		natural_t new_state[614];
+		natural_t new_state[1296];
 	} __Request__task_set_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -2065,7 +2065,7 @@
 		NDR_record_t NDR;
 		kern_return_t RetCode;
 		mach_msg_type_number_t old_stateCnt;
-		natural_t old_state[614];
+		natural_t old_state[1296];
 	} __Reply__task_get_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task_info.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task_info.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task_info.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task_info.h	2020-07-17 02:24:43.000000000 -0400
@@ -112,8 +112,14 @@
 /* Don't use this, use MACH_TASK_BASIC_INFO instead */
 struct task_basic_info_64 {
 	integer_t       suspend_count;  /* suspend count for task */
+#if defined(__arm__) || defined(__arm64__)
+	/* Compatibility with old 32-bit mach_vm_size_t */
+	natural_t       virtual_size;   /* virtual memory size (bytes) */
+	natural_t       resident_size;  /* resident memory size (bytes) */
+#else /* defined(__arm__) || defined(__arm64__) */
 	mach_vm_size_t  virtual_size;   /* virtual memory size (bytes) */
 	mach_vm_size_t  resident_size;  /* resident memory size (bytes) */
+#endif /* defined(__arm__) || defined(__arm64__) */
 	time_value_t    user_time;      /* total user run time for
 	                                 *  terminated threads */
 	time_value_t    system_time;    /* total system run time for
@@ -123,9 +129,24 @@
 typedef struct task_basic_info_64       task_basic_info_64_data_t;
 typedef struct task_basic_info_64       *task_basic_info_64_t;
 
+#if defined(__arm__) || defined(__arm64__)
+/*
+ * Backwards-compatibility for old mach_vm*_t types.
+ * The kernel knows about old and new, and if you are compiled
+ * to run on an earlier iOS version, you interact with the old
+ * (narrow) version.  If you are compiled for a newer OS
+ * version, however, you are mapped to the wide version.
+ */
+
+	#define TASK_BASIC_INFO_64      5
+	#define TASK_BASIC_INFO_64_COUNT   \
+	        (sizeof(task_basic_info_64_data_t) / sizeof(natural_t))
+
+#else /* defined(__arm__) || defined(__arm64__) */
 #define TASK_BASIC_INFO_64      5       /* 64-bit capable basic info */
 #define TASK_BASIC_INFO_64_COUNT   \
 	        (sizeof(task_basic_info_64_data_t) / sizeof(natural_t))
+#endif
 
 
 /* localized structure - cannot be safely passed between tasks of differing sizes */
@@ -249,6 +270,27 @@
 #define TASK_DYLD_ALL_IMAGE_INFO_32     0       /* format value */
 #define TASK_DYLD_ALL_IMAGE_INFO_64     1       /* format value */
 
+#if defined(__arm__) || defined(__arm64__)
+
+/* Don't use this, use MACH_TASK_BASIC_INFO instead */
+/* Compatibility for old 32-bit mach_vm_*_t */
+#define TASK_BASIC_INFO_64_2     18       /* 64-bit capable basic info */
+
+struct task_basic_info_64_2 {
+	integer_t       suspend_count;  /* suspend count for task */
+	mach_vm_size_t  virtual_size;   /* virtual memory size (bytes) */
+	mach_vm_size_t  resident_size;  /* resident memory size (bytes) */
+	time_value_t    user_time;      /* total user run time for
+	                                 *  terminated threads */
+	time_value_t    system_time;    /* total system run time for
+	                                 *  terminated threads */
+	policy_t        policy;         /* default policy for new threads */
+};
+typedef struct task_basic_info_64_2       task_basic_info_64_2_data_t;
+typedef struct task_basic_info_64_2       *task_basic_info_64_2_t;
+#define TASK_BASIC_INFO_64_2_COUNT   \
+	        (sizeof(task_basic_info_64_2_data_t) / sizeof(natural_t))
+#endif
 
 #define TASK_EXTMOD_INFO                        19
 
@@ -412,6 +454,9 @@
 struct task_power_info_v2 {
 	task_power_info_data_t  cpu_energy;
 	gpu_energy_data gpu_energy;
+#if defined(__arm__) || defined(__arm64__)
+	uint64_t                task_energy;
+#endif /* defined(__arm__) || defined(__arm64__) */
 	uint64_t                task_ptime;
 	uint64_t                task_pset_switches;
 };
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.defs /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.defs
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.defs	2020-06-13 20:55:17.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.defs	2020-07-17 02:24:43.000000000 -0400
@@ -380,4 +380,5 @@
 		in_state	: thread_state_t;
 	out	out_state	: thread_state_t, CountInOut);
 
+
 /* vim: set ft=c : */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.h	2020-06-13 21:17:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.h	2020-07-17 02:24:43.000000000 -0400
@@ -503,7 +503,7 @@
 		NDR_record_t NDR;
 		int flavor;
 		mach_msg_type_number_t new_stateCnt;
-		natural_t new_state[614];
+		natural_t new_state[1296];
 	} __Request__act_set_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -530,7 +530,7 @@
 		NDR_record_t NDR;
 		thread_state_flavor_t flavor;
 		mach_msg_type_number_t new_stateCnt;
-		natural_t new_state[614];
+		natural_t new_state[1296];
 	} __Request__thread_set_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -848,7 +848,7 @@
 		int direction;
 		thread_state_flavor_t flavor;
 		mach_msg_type_number_t in_stateCnt;
-		natural_t in_state[614];
+		natural_t in_state[1296];
 		mach_msg_type_number_t out_stateCnt;
 	} __Request__thread_convert_thread_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
@@ -917,7 +917,7 @@
 		NDR_record_t NDR;
 		kern_return_t RetCode;
 		mach_msg_type_number_t old_stateCnt;
-		natural_t old_state[614];
+		natural_t old_state[1296];
 	} __Reply__act_get_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -943,7 +943,7 @@
 		NDR_record_t NDR;
 		kern_return_t RetCode;
 		mach_msg_type_number_t old_stateCnt;
-		natural_t old_state[614];
+		natural_t old_state[1296];
 	} __Reply__thread_get_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
@@ -1272,7 +1272,7 @@
 		NDR_record_t NDR;
 		kern_return_t RetCode;
 		mach_msg_type_number_t out_stateCnt;
-		natural_t out_state[614];
+		natural_t out_state[1296];
 	} __Reply__thread_convert_thread_state_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack(pop)
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_statistics.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_statistics.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_statistics.h	2020-06-13 21:17:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_statistics.h	2020-07-17 02:24:43.000000000 -0400
@@ -524,6 +524,16 @@
 /* memory allocated by EmbeddedAcousticRecognition for speech decoder */
 #define VM_MEMORY_EAR_DECODER 102
 
+/* Reserve 230-239 for Rosetta */
+#define VM_MEMORY_ROSETTA 230
+#define VM_MEMORY_ROSETTA_THREAD_CONTEXT 231
+#define VM_MEMORY_ROSETTA_INDIRECT_BRANCH_MAP 232
+#define VM_MEMORY_ROSETTA_RETURN_STACK 233
+#define VM_MEMORY_ROSETTA_EXECUTABLE_HEAP 234
+#define VM_MEMORY_ROSETTA_USER_LDT 235
+#define VM_MEMORY_ROSETTA_ARENA 236
+#define VM_MEMORY_ROSETTA_10 239
+
 /* Reserve 240-255 for application */
 #define VM_MEMORY_APPLICATION_SPECIFIC_1 240
 #define VM_MEMORY_APPLICATION_SPECIFIC_16 255
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_limits.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_limits.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_limits.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_limits.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/_limits.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/_limits.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_mcontext.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_mcontext.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_mcontext.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_mcontext.h	2020-07-17 02:24:43.000000000 -0400
@@ -27,6 +27,8 @@
  */
 #if defined (__i386__) || defined (__x86_64__)
 #include "i386/_mcontext.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/_mcontext.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_param.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_param.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_param.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_param.h	2020-07-17 02:24:43.000000000 -0400
@@ -27,6 +27,8 @@
  */
 #if defined (__i386__) || defined (__x86_64__)
 #include <i386/_param.h>
+#elif defined (__arm__) || defined (__arm64__)
+#include <arm/_param.h>
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_types.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/_types.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/_types.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/_types.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/atomic.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/atomic.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/atomic.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/atomic.h	2020-07-17 02:24:43.000000000 -0400
@@ -33,6 +33,8 @@
 
 #if defined (__x86_64__)
 #include "i386/atomic.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/atomic.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/config.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/config.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/config.h	2020-06-13 21:17:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/config.h	2020-07-17 02:24:43.000000000 -0400
@@ -29,6 +29,10 @@
 #define _MACHINE_CONFIG_H
 
 #if defined (__i386__) || defined (__x86_64__)
+#elif defined (__arm__)
+#include <pexpert/arm/board_config.h>
+#elif defined (__arm64__)
+#include <pexpert/arm64/board_config.h>
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/disklabel.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/disklabel.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/disklabel.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/disklabel.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/disklabel.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/disklabel.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/endian.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/endian.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/endian.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/endian.h	2020-07-17 02:24:43.000000000 -0400
@@ -33,6 +33,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/endian.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/endian.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/limits.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/limits.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/limits.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/limits.h	2020-07-17 02:24:43.000000000 -0400
@@ -4,6 +4,8 @@
  *  This file is public domain.  */
 #if defined (__i386__) || defined(__x86_64__)
 #include <i386/limits.h>
+#elif defined (__arm__) || defined (__arm64__)
+#include <arm/limits.h>
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/locks.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/locks.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/locks.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/locks.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined (__x86_64__)
 #include "i386/locks.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/locks.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_kpc.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_kpc.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_kpc.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_kpc.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,10 @@
 
 #if defined (__x86_64__)
 #include "x86_64/machine_kpc.h"
+#elif defined (__arm64__)
+#include "arm64/machine_kpc.h"
+#elif defined (__arm__)
+#include "arm/machine_kpc.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_remote_time.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_remote_time.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_remote_time.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_remote_time.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__x86_64__)
 #include "x86_64/machine_remote_time.h"
+#elif defined (__arm64__)
+#include "arm64/machine_remote_time.h"
 #endif
 
 #define BT_SLEEP_SENTINEL_TS  (~1ULL)
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_routines.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_routines.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_routines.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/machine_routines.h	2020-07-17 02:24:43.000000000 -0400
@@ -32,6 +32,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/machine_routines.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/machine_routines.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/memory_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/memory_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/memory_types.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/memory_types.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/memory_types.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/memory_types.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/monotonic.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/monotonic.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/monotonic.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/monotonic.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,10 @@
 
 #if defined(__x86_64__)
 #include <x86_64/monotonic.h>
+#elif defined(__arm64__)
+#include <arm64/monotonic.h>
+#elif defined(__arm__)
+#include <arm/monotonic.h>
 #else
 #error unsupported architecture
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/pal_hibernate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/pal_hibernate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/pal_hibernate.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/pal_hibernate.h	2020-07-17 02:24:43.000000000 -0400
@@ -36,6 +36,10 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/pal_hibernate.h"
+#elif defined (__arm__)
+//#include "arm/pal_hibernate.h"
+#elif defined(__arm64__)
+#include "arm64/pal_hibernate.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/pal_routines.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/pal_routines.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/pal_routines.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/pal_routines.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/pal_routines.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/pal_routines.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/param.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/param.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/param.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/param.h	2020-07-17 02:24:43.000000000 -0400
@@ -33,6 +33,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include <i386/param.h>
+#elif defined (__arm__) || defined (__arm64__)
+#include <arm/param.h>
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/profile.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/profile.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/profile.h	2020-06-13 21:17:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/profile.h	2020-07-17 02:24:43.000000000 -0400
@@ -35,6 +35,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/profile.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/profile.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/signal.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/signal.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/signal.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/signal.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/signal.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/signal.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/smp.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/smp.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/smp.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/smp.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,6 +31,7 @@
 
 #if defined (__x86_64__)
 #include "i386/smp.h"
+#elif defined (__arm__) || defined (__arm64__)
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/trap.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/trap.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/trap.h	2020-06-13 21:17:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/trap.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined (__x86_64__)
 #include "i386/trap.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/trap.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/types.h	2020-06-13 21:17:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/types.h	2020-07-17 02:24:43.000000000 -0400
@@ -33,6 +33,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/types.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/types.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/vmparam.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/vmparam.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/vmparam.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/vmparam.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "i386/vmparam.h"
+#elif defined (__arm__) || defined (__arm64__)
+#include "arm/vmparam.h"
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/math.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/math.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/math.h	2020-06-13 20:45:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/math.h	2020-07-17 06:25:27.000000000 -0400
@@ -547,6 +547,7 @@
 #define islessgreater(x, y) __builtin_islessgreater((x),(y))
 #define isunordered(x, y) __builtin_isunordered((x),(y))
 
+#if defined __i386__ || defined __x86_64__
 /* Deprecated functions; use the INFINITY and NAN macros instead.             */
 extern float __inff(void)
 __API_DEPRECATED("use `(float)INFINITY` instead", macos(10.0, 10.9)) __API_UNAVAILABLE(ios, watchos, tvos);
@@ -556,6 +557,7 @@
 __API_DEPRECATED("use `(long double)INFINITY` instead", macos(10.0, 10.9)) __API_UNAVAILABLE(ios, watchos, tvos);
 extern float __nan(void)
 __API_DEPRECATED("use `NAN` instead", macos(10.0, 10.14)) __API_UNAVAILABLE(ios, watchos, tvos);
+#endif
 
 /******************************************************************************
  *  Reentrant variants of lgamma[fl]                                          *
@@ -736,6 +738,7 @@
 #define	TLOSS		5
 #define	PLOSS		6
 
+#if defined __i386__ || defined __x86_64__
 /* Legacy BSD API; use the C99 `lrint( )` function instead.                   */
 extern long int rinttol(double)
 __API_DEPRECATED_WITH_REPLACEMENT("lrint", macos(10.0, 10.9)) __API_UNAVAILABLE(ios, watchos, tvos);
@@ -754,6 +757,7 @@
 /* Legacy BSD API; use `2*frexp( )` or `scalbn(x, -ilogb(x))` instead.        */
 extern double significand(double)
 __API_DEPRECATED("Use `2*frexp( )` or `scalbn(x, -ilogb(x))` instead.", macos(10.0, 10.9)) __API_UNAVAILABLE(ios, watchos, tvos);
+#endif
 
 #if !defined __cplusplus
 struct exception {
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/machine/boot.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/machine/boot.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/machine/boot.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/machine/boot.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,8 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "pexpert/i386/boot.h"
+#elif defined (__arm64__)
+#elif defined (__arm__)
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/machine/protos.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/machine/protos.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/machine/protos.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/machine/protos.h	2020-07-17 02:24:43.000000000 -0400
@@ -30,6 +30,7 @@
 
 #if defined (__i386__) || defined(__x86_64__)
 #include "pexpert/i386/protos.h"
+#elif defined (__arm__) || defined (__arm64__)
 #else
 #error architecture not supported
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/pexpert.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/pexpert.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/pexpert.h	2020-06-13 21:17:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/pexpert.h	2020-07-17 02:24:43.000000000 -0400
@@ -67,6 +67,11 @@
 
 int PE_stub_poll_input(unsigned int options, char *c);
 
+#if defined(__arm__) || defined(__arm64__)
+boolean_t PE_panic_debugging_enabled(void);
+
+void PE_mark_hwaccess(uint64_t thread);
+#endif /* defined(__arm__) || defined(__arm64__) */
 
 /* Return the offset of the specified address into the panic region */
 uint32_t PE_get_offset_into_panic_region(
@@ -337,6 +342,18 @@
 
 extern void PE_handle_ext_interrupt(void);
 
+#if defined(__arm__) || defined(__arm64__)
+typedef void (*perfmon_interrupt_handler_func)(cpu_id_t source);
+extern kern_return_t PE_cpu_perfmon_interrupt_install_handler(perfmon_interrupt_handler_func handler);
+extern void PE_cpu_perfmon_interrupt_enable(cpu_id_t target, boolean_t enable);
+
+#if DEVELOPMENT || DEBUG
+extern void PE_arm_debug_enable_trace(void);
+extern void (*PE_arm_debug_panic_hook)(const char *str);
+#else
+extern void(*const PE_arm_debug_panic_hook)(const char *str);
+#endif
+#endif
 
 
 typedef enum kc_kind {
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/cdefs.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/cdefs.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/cdefs.h	2020-06-13 21:17:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/cdefs.h	2020-07-17 06:24:28.000000000 -0400
@@ -174,6 +174,15 @@
 #define __cold
 #endif
 
+/* __exported denotes symbols that should be exported even when symbols
+ * are hidden by default.
+ * __exported_push/_exported_pop are pragmas used to delimit a range of
+ *  symbols that should be exported even when symbols are hidden by default.
+ */
+#define __exported                      __attribute__((__visibility__("default")))
+#define __exported_push         _Pragma("GCC visibility push(default)")
+#define __exported_pop          _Pragma("GCC visibility pop")
+
 /* __deprecated causes the compiler to produce a warning when encountering
  * code using the deprecated functionality.
  * __deprecated_msg() does the same, and compilers that support it will print
@@ -202,9 +211,15 @@
 #define __kpi_deprecated(_msg) __deprecated_msg(_msg)
 
 /* __unavailable causes the compiler to error out when encountering
- * code using the tagged function of variable.
+ * code using the tagged function
  */
-#define __unavailable   __attribute__((__unavailable__))
+#if __has_attribute(unavailable)
+#define __unavailable __attribute__((__unavailable__))
+#else
+#define __unavailable
+#endif
+
+#define __kpi_unavailable __unavailable
 
 /* Delete pseudo-keywords wherever they are not available or needed. */
 #ifndef __dead
@@ -498,14 +513,6 @@
  * pre-10.5, and it is the default compilation environment, revert the
  * compilation environment to pre-__DARWIN_UNIX03.
  */
-#if !defined(__DARWIN_ONLY_UNIX_CONFORMANCE)
-#  if defined(__LP64__)
-#    define __DARWIN_ONLY_UNIX_CONFORMANCE 1
-#  else /* !__LP64__ */
-#    define __DARWIN_ONLY_UNIX_CONFORMANCE 0
-#  endif /* __LP64__ */
-#endif /* !__DARWIN_ONLY_UNIX_CONFORMANCE */
-
 #if !defined(__DARWIN_UNIX03)
 #    define __DARWIN_UNIX03     0
 #endif /* !__DARWIN_UNIX03 */
@@ -754,6 +761,8 @@
  */
 #if !defined(__sys_cdefs_arch_unknown__) && defined(__i386__)
 #elif !defined(__sys_cdefs_arch_unknown__) && defined(__x86_64__)
+#elif !defined(__sys_cdefs_arch_unknown__) && defined(__arm__)
+#elif !defined(__sys_cdefs_arch_unknown__) && defined(__arm64__)
 #else
 #error Unsupported architecture
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/fcntl.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/fcntl.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/fcntl.h	2020-06-13 21:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/fcntl.h	2020-07-17 02:24:43.000000000 -0400
@@ -314,6 +314,7 @@
 
 #define F_ADDFILESIGS_INFO      103     /* Add signature from same file, return information */
 #define F_ADDFILESUPPL          104     /* Add supplemental signature from same file with fd reference to original */
+#define F_GETSIGSINFO           105     /* Look up code signature information attached to a file or slice */
 
 // FS-specific fcntl()'s numbers begin at 0x00010000 and go up
 #define FCNTL_FS_SPECIFIC_BASE  0x00010000
@@ -502,6 +503,19 @@
 } user_fchecklv_t;
 
 
+/* At this time F_GETSIGSINFO can only indicate platformness.
+ *  As additional requestable information is defined, new keys will be added and the
+ *  fgetsigsinfo_t structure will be lengthened to add space for the additional information
+ */
+#define GETSIGSINFO_PLATFORM_BINARY 1
+
+/* fgetsigsinfo_t used by F_GETSIGSINFO command */
+typedef struct fgetsigsinfo {
+	off_t fg_file_start; /* IN: Offset in the file to look for a signature, -1 for any signature */
+	int   fg_info_request; /* IN: Key indicating the info requested */
+	int   fg_sig_is_platform; /* OUT: 1 if the signature is a plat form binary, 0 if not */
+} fgetsigsinfo_t;
+
 
 /* lock operations for flock(2) */
 #define LOCK_SH         0x01            /* shared file lock */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/imgact.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/imgact.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/imgact.h	2020-06-13 21:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/imgact.h	2020-07-17 02:24:43.000000000 -0400
@@ -151,6 +151,10 @@
 #define IMGPF_RESLIDE           0x000001000     /* reslide the shared cache */
 #define IMGPF_NOJOP             0x80000000
 
+#if CONFIG_X86_64_COMPAT
+#define IMGPF_X86_64             0x40000000      /* x86_64 compatibility */
+#endif
+
 /*
  * Simulator binary flags
  */
@@ -158,4 +162,5 @@
 #define IMGPF_SB_TRUE            1               /* Binary is a simulator binary */
 #define IMGPF_SB_FALSE           2               /* Binary is not a simulator binary */
 
+
 #endif  /* !_SYS_IMGACT */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2020-06-13 21:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2020-07-17 02:24:43.000000000 -0400
@@ -144,8 +144,10 @@
 
 /* **** The Kernel Debug Sub Classes for Mach (DBG_MACH) **** */
 #define DBG_MACH_EXCP_KTRAP_x86 0x02 /* Kernel Traps on x86 */
-#define DBG_MACH_EXCP_DFLT      0x03 /* Data Translation Fault */
-#define DBG_MACH_EXCP_IFLT      0x04 /* Inst Translation Fault */
+#define DBG_MACH_EXCP_DFLT      0x03 /* deprecated name */
+#define DBG_MACH_EXCP_SYNC_ARM  0x03 /* arm/arm64 synchronous exception */
+#define DBG_MACH_EXCP_IFLT      0x04 /* deprecated name */
+#define DBG_MACH_EXCP_SERR_ARM  0x04 /* arm/arm64 SError (async) exception */
 #define DBG_MACH_EXCP_INTR      0x05 /* Interrupts */
 #define DBG_MACH_EXCP_ALNG      0x06 /* Alignment Exception */
 #define DBG_MACH_EXCP_UTRAP_x86 0x07 /* User Traps on x86 */
@@ -699,6 +701,8 @@
 #define DBG_DYLD_UUID_SHARED_CACHE_32_A (12)
 #define DBG_DYLD_UUID_SHARED_CACHE_32_B (13)
 #define DBG_DYLD_UUID_SHARED_CACHE_32_C (14)
+#define DBG_DYLD_AOT_UUID_MAP_A         (15)
+#define DBG_DYLD_AOT_UUID_MAP_B         (16)
 
 /* The Kernel Debug modifiers for the DBG_DKRW sub class */
 #define DKIO_DONE       0x01
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug_private.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug_private.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug_private.h	2020-06-13 21:17:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug_private.h	2020-07-17 02:24:43.000000000 -0400
@@ -144,7 +144,11 @@
  * Ensure that both LP32 and LP64 variants of arm64 use the same kd_buf
  * structure.
  */
+#if defined(__arm64__)
+typedef uint64_t kd_buf_argtype;
+#else
 typedef uintptr_t kd_buf_argtype;
+#endif
 
 typedef struct {
 	uint64_t timestamp;
@@ -293,7 +297,11 @@
 
 typedef struct {
 	/* the thread ID */
+#if defined(__arm64__)
+	uint64_t thread;
+#else
 	uintptr_t thread;
+#endif
 	/* 0 for invalid, otherwise the PID (or 1 for kernel_task) */
 	int valid;
 	/* the name of the process owning the thread */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mman.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mman.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mman.h	2020-06-13 21:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mman.h	2020-07-17 02:24:43.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2019 Apple Computer, Inc. All rights reserved.
+ * Copyright (c) 2000-2020 Apple Computer, Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
@@ -89,6 +89,7 @@
 #include <sys/_types/_off_t.h>
 #include <sys/_types/_size_t.h>
 
+
 /*
  * Protections are chosen from these bits, or-ed together
  */
@@ -145,10 +146,15 @@
 #define MAP_RESILIENT_CODESIGN  0x2000 /* no code-signing failures */
 #define MAP_RESILIENT_MEDIA     0x4000 /* no backing-store failures */
 
-#if !defined(CONFIG_EMBEDDED)
-#define MAP_32BIT       0x8000          /* Return virtual addresses <4G only: Requires entitlement */
-#endif  /* !defined(CONFIG_EMBEDDED) */
+#if defined(__MAC_OS_X_VERSION_MIN_REQUIRED) && __MAC_OS_X_VERSION_MIN_REQUIRED >= 101500
+#define MAP_32BIT       0x8000          /* Return virtual addresses <4G only */
+#endif /* defined(__MAC_OS_X_VERSION_MIN_REQUIRED) && __MAC_OS_X_VERSION_MIN_REQUIRED >= 101500 */
+
 
+/*
+ * Flags used to support translated processes.
+ */
+#define MAP_TRANSLATED_ALLOW_EXECUTE 0x20000 /* allow execute in translated processes */
 
 #define MAP_UNIX03       0x40000 /* UNIX03 compliance */
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/proc.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/proc.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/proc.h	2020-06-13 21:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/proc.h	2020-07-17 06:24:27.000000000 -0400
@@ -88,6 +88,8 @@
 extern proc_t kernproc;
 
 extern int proc_is_classic(proc_t p);
+extern bool proc_is_exotic(proc_t p);
+extern bool proc_is_alien(proc_t p);
 proc_t current_proc_EXTERNAL(void);
 
 extern int      msleep(void *chan, lck_mtx_t *mtx, int pri, const char *wmesg, struct timespec * ts );
@@ -154,6 +156,8 @@
 extern int proc_is64bit(proc_t);
 /* this routine returns 1 if the process is running with a 64bit register state, else 0 */
 extern int proc_is64bit_data(proc_t);
+/* this routine returns 1 if the process is initproc */
+extern int proc_isinitproc(proc_t);
 /* is this process exiting? */
 extern int proc_exiting(proc_t);
 /* returns whether the process has started down proc_exit() */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/resource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/resource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/resource.h	2020-06-13 21:17:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/resource.h	2020-07-17 02:24:43.000000000 -0400
@@ -464,6 +464,7 @@
 #define IOPOL_TYPE_VFS_MATERIALIZE_DATALESS_FILES 3
 #define IOPOL_TYPE_VFS_STATFS_NO_DATA_VOLUME 4
 #define IOPOL_TYPE_VFS_TRIGGER_RESOLVE 5
+#define IOPOL_TYPE_VFS_IGNORE_CONTENT_PROTECTION 6
 
 /* scope */
 #define IOPOL_SCOPE_PROCESS   0
@@ -496,6 +497,9 @@
 #define IOPOL_VFS_TRIGGER_RESOLVE_DEFAULT 0
 #define IOPOL_VFS_TRIGGER_RESOLVE_OFF     1
 
+#define IOPOL_VFS_CONTENT_PROTECTION_DEFAULT 0
+#define IOPOL_VFS_CONTENT_PROTECTION_IGNORE  1
+
 #endif /* __DARWIN_C_LEVEL >= __DARWIN_C_FULL */
 
 #endif  /* !_SYS_RESOURCE_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/shm.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/shm.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/shm.h	2020-06-13 21:17:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/shm.h	2020-07-17 02:24:43.000000000 -0400
@@ -109,7 +109,11 @@
  *		headers at this time, to avoid the resulting namespace
  *		pollution, which is why we discourages its use.
  */
+#if __arm64__
+#define SHMLBA      (16*1024)   /* [XSI] Segment low boundary address multiple*/
+#else /* __arm64__ */
 #define SHMLBA      4096        /* [XSI] Segment low boundary address multiple*/
+#endif /* __arm64__ */
 
 /* "official" access mode definitions; somewhat braindead since you have
  *  to specify (SHM_* >> 3) for group and (SHM_* >> 6) for world permissions */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/time.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/time.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/time.h	2020-06-13 21:17:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/time.h	2020-07-17 02:24:43.000000000 -0400
@@ -130,6 +130,10 @@
 	(ts)->tv_sec = (tv)->tv_sec;                                    \
 	(ts)->tv_nsec = (tv)->tv_usec * 1000;                           \
 }
+#define TIMEVAL64_TO_TIMESPEC(tv, ts){                                                                  \
+	(ts)->tv_sec = (time_t)((tv)->tv_sec);                                          \
+	(ts)->tv_nsec = (tv)->tv_usec * 1000;                                           \
+}
 #define TIMESPEC_TO_TIMEVAL(tv, ts) {                                   \
 	(tv)->tv_sec = (ts)->tv_sec;                                    \
 	(tv)->tv_usec = (ts)->tv_nsec / 1000;                           \
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h	2020-06-13 20:44:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h	2020-07-17 06:24:27.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Basic Algebraic Operations for AltiVec
  
-     Version:    vecLib-758.0
+     Version:    vecLib-760.0
  
      Copyright:  Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h	2020-06-13 20:44:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h	2020-07-17 06:24:27.000000000 -0400
@@ -3,7 +3,7 @@
 
     Contains:   AltiVec DSP Interfaces
 
-    Version:    vecLib-758.0
+    Version:    vecLib-760.0
 
     Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
 
@@ -244,7 +244,7 @@
     vDSP_Version0 is a major version number.
     vDSP_Version1 is a minor version number.
 */
-#define vDSP_Version0   758
+#define vDSP_Version0   760
 #define vDSP_Version1   0
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h	2020-06-13 20:44:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h	2020-07-17 06:24:27.000000000 -0400
@@ -1,5 +1,5 @@
 /*
-vForce.h (from vecLib-758.0)
+vForce.h (from vecLib-760.0)
 Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
 
 @APPLE_LICENSE_HEADER_START@
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h	2020-06-13 20:44:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h	2020-07-17 02:24:43.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-758.0
+     Version:    vecLib-760.0
  
      Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h	2020-06-13 20:44:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h	2020-07-17 02:24:43.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-758.0
+     Version:    vecLib-760.0
  
      Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vm/WKdm_new.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vm/WKdm_new.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vm/WKdm_new.h	2020-06-13 21:17:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vm/WKdm_new.h	2020-07-17 02:24:43.000000000 -0400
@@ -73,6 +73,30 @@
 
 typedef unsigned int WK_word;
 
+#if defined(__arm64__)
+
+void
+WKdm_decompress_4k(const WK_word* src_buf,
+    WK_word* dest_buf,
+    WK_word* scratch,
+    unsigned int bytes);
+int
+WKdm_compress_4k(const WK_word* src_buf,
+    WK_word* dest_buf,
+    WK_word* scratch,
+    unsigned int limit);
+
+void
+WKdm_decompress_16k(WK_word* src_buf,
+    WK_word* dest_buf,
+    WK_word* scratch,
+    unsigned int bytes);
+int
+WKdm_compress_16k(WK_word* src_buf,
+    WK_word* dest_buf,
+    WK_word* scratch,
+    unsigned int limit);
+#else
 
 void
 WKdm_decompress_new(WK_word* src_buf,
@@ -84,6 +108,7 @@
     WK_word* dest_buf,
     WK_word* scratch,
     unsigned int limit);
+#endif
 
 #ifdef __cplusplus
 } /* extern "C" */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vm/pmap.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vm/pmap.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vm/pmap.h	2020-06-13 21:17:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/vm/pmap.h	2020-07-17 02:24:43.000000000 -0400
@@ -77,4 +77,5 @@
 #include <kern/trustcache.h>
 
 
+
 #endif  /* _VM_PMAP_H_ */

```