#DriverKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h	2020-06-06 07:22:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h	2020-07-17 02:24:40.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from DriverKit.iig */
+/* iig(DriverKit-106) generated from DriverKit.iig */
 
 /* DriverKit.iig:1- */
 /*
@@ -55,6 +55,7 @@
 #include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */
 #include <DriverKit/IOMemoryMap.h>  /* .iig include */
 #include <DriverKit/IOBufferMemoryDescriptor.h>  /* .iig include */
+#include <DriverKit/IODMACommand.h>  /* .iig include */
 #include <DriverKit/IOService.h>  /* .iig include */
 #include <DriverKit/IOUserClient.h>  /* .iig include */
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig	2020-05-30 23:15:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig	2020-07-17 02:24:40.000000000 -0400
@@ -52,6 +52,7 @@
 #include <DriverKit/IOMemoryDescriptor.iig>
 #include <DriverKit/IOMemoryMap.iig>
 #include <DriverKit/IOBufferMemoryDescriptor.iig>
+#include <DriverKit/IODMACommand.iig>
 #include <DriverKit/IOService.iig>
 #include <DriverKit/IOUserClient.iig>
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h	2020-06-13 21:00:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOBufferMemoryDescriptor.iig */
+/* iig(DriverKit-106) generated from IOBufferMemoryDescriptor.iig */
 
 /* IOBufferMemoryDescriptor.iig:1-40 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODMACommand.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODMACommand.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODMACommand.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODMACommand.h	2020-07-17 02:24:38.000000000 -0400
@@ -0,0 +1,407 @@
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
+extern OSMetaClass          * gIODMACommandMetaClass;
+extern const OSClassLoadInformation IODMACommand_Class;
+
+class IODMACommandMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+
+
+class IODMACommandInterface : public OSInterface
+{
+public:
+};
+
+struct IODMACommand_IVars;
+struct IODMACommand_LocalIVars;
+
+class IODMACommand : public OSObject, public IODMACommandInterface
+{
+    friend class IODMACommandMetaClass;
+
+public:
+    union
+    {
+        IODMACommand_IVars * ivars;
+        IODMACommand_LocalIVars * lvars;
+    };
+
+    using super = OSObject;
+
+    IODMACommand_Methods
+    IODMACommand_VirtualMethods
+
+};
+
+
+#endif /* !__DOCUMENTATION__ */
+
+/* IODMACommand.iig:190- */
+
+#endif /* ! _IOKIT_UIODMACOMMMAND_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODMACommand.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODMACommand.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODMACommand.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODMACommand.iig	2020-07-17 02:24:40.000000000 -0400
@@ -0,0 +1,188 @@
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
+#endif
+
+#ifndef _IOKIT_UIODMACOMMMAND_H
+#define _IOKIT_UIODMACOMMMAND_H
+
+#include <DriverKit/IOMemoryDescriptor.iig>
+#include <DriverKit/IOService.iig>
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
+#endif /* ! _IOKIT_UIODMACOMMMAND_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h	2020-06-13 21:00:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h	2020-07-17 02:24:40.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IODataQueueDispatchSource.iig */
+/* iig(DriverKit-106) generated from IODataQueueDispatchSource.iig */
 
 /* IODataQueueDispatchSource.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h	2020-06-13 21:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IODispatchQueue.iig */
+/* iig(DriverKit-106) generated from IODispatchQueue.iig */
 
 /* IODispatchQueue.iig:1-41 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h	2020-06-13 21:00:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IODispatchSource.iig */
+/* iig(DriverKit-106) generated from IODispatchSource.iig */
 
 /* IODispatchSource.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h	2020-06-13 21:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h	2020-07-17 02:24:38.000000000 -0400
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
@@ -307,6 +348,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOInterruptDispatchSource.iig:117- */
+/* IOInterruptDispatchSource.iig:138- */
 
 #endif /* ! _IOKIT_UIOINTERRUPTDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.iig	2020-06-13 20:59:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.iig	2020-07-17 02:24:40.000000000 -0400
@@ -37,6 +37,11 @@
 	uint64_t count;
 };
 
+enum {
+	kIOInterruptDispatchSourceTypeEdge  = 0x00000000,
+	kIOInterruptDispatchSourceTypeLevel = 0x00000001
+};
+
 /*!
  * @class IOInterruptDispatchSource
  *
@@ -67,6 +72,22 @@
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
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h	2020-06-13 21:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h	2020-07-17 02:24:40.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOMemoryDescriptor.iig */
+/* iig(DriverKit-106) generated from IOMemoryDescriptor.iig */
 
 /* IOMemoryDescriptor.iig:1-71 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h	2020-06-13 21:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h	2020-07-17 02:24:40.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOMemoryMap.iig */
+/* iig(DriverKit-106) generated from IOMemoryMap.iig */
 
 /* IOMemoryMap.iig:1-46 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h	2020-06-13 21:00:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOService.iig */
+/* iig(DriverKit-106) generated from IOService.iig */
 
 /* IOService.iig:1-60 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h	2020-06-13 21:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h	2020-07-17 02:24:40.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOServiceNotificationDispatchSource.iig */
+/* iig(DriverKit-106) generated from IOServiceNotificationDispatchSource.iig */
 
 /* IOServiceNotificationDispatchSource.iig:1-45 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h	2020-06-06 07:22:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOTimerDispatchSource.iig */
+/* iig(DriverKit-106) generated from IOTimerDispatchSource.iig */
 
 /* IOTimerDispatchSource.iig:1-69 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h	2020-06-13 21:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h	2020-07-17 02:24:41.000000000 -0400
@@ -44,7 +44,11 @@
 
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h	2020-06-13 21:00:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserClient.iig */
+/* iig(DriverKit-106) generated from IOUserClient.iig */
 
 /* IOUserClient.iig:1-154 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h	2020-06-13 21:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserServer.iig */
+/* iig(DriverKit-106) generated from IOUserServer.iig */
 
 /* IOUserServer.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h	2020-06-13 21:00:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSAction.iig */
+/* iig(DriverKit-106) generated from OSAction.iig */
 
 /* OSAction.iig:1-38 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h	2020-06-06 07:22:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSArray.iig */
+/* iig(DriverKit-106) generated from OSArray.iig */
 
 /* OSArray.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h	2020-06-06 07:23:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSBoolean.iig */
+/* iig(DriverKit-106) generated from OSBoolean.iig */
 
 /* OSBoolean.iig:1-64 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h	2020-06-06 07:22:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSCollection.iig */
+/* iig(DriverKit-106) generated from OSCollection.iig */
 
 /* OSCollection.iig:1-42 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h	2020-06-06 07:22:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSContainer.iig */
+/* iig(DriverKit-106) generated from OSContainer.iig */
 
 /* OSContainer.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h	2020-06-06 07:22:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSData.iig */
+/* iig(DriverKit-106) generated from OSData.iig */
 
 /* OSData.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h	2020-06-06 07:23:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSDictionary.iig */
+/* iig(DriverKit-106) generated from OSDictionary.iig */
 
 /* OSDictionary.iig:1-42 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h	2020-06-06 07:22:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSNumber.iig */
+/* iig(DriverKit-106) generated from OSNumber.iig */
 
 /* OSNumber.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h	2020-06-13 21:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSObject.iig */
+/* iig(DriverKit-106) generated from OSObject.iig */
 
 /* OSObject.iig:1-145 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h	2020-06-06 07:23:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSSerialization.iig */
+/* iig(DriverKit-106) generated from OSSerialization.iig */
 
 /* OSSerialization.iig:1-38 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h	2020-06-06 07:22:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from OSString.iig */
+/* iig(DriverKit-106) generated from OSString.iig */
 
 /* OSString.iig:1-40 */
 /*

```