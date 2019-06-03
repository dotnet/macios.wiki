#DriverKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,38 @@
+/* iig(DriverKit-54.0.0.111.1) generated from DriverKit.iig */
+
+/* DriverKit.iig:1- */
+//
+//  DriverKit.h
+//  DriverKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#include <sys/cdefs.h>
+#include <DriverKit/IOLib.h>
+
+#if __IIG
+#include <DriverKit/OSDictionary.h>  /* .iig include */ 
+#include <DriverKit/OSArray.h>  /* .iig include */ 
+#include <DriverKit/OSDictionary.h>  /* .iig include */ 
+#include <DriverKit/OSString.h>  /* .iig include */ 
+#include <DriverKit/OSData.h>  /* .iig include */ 
+#include <DriverKit/OSNumber.h>  /* .iig include */ 
+#include <DriverKit/OSBoolean.h>  /* .iig include */ 
+#include <DriverKit/OSSerialization.h>  /* .iig include */ 
+#else
+#include <DriverKit/OSCollections.h>
+#endif
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */ 
+#include <DriverKit/IODispatchSource.h>  /* .iig include */ 
+#include <DriverKit/IODataQueueDispatchSource.h>  /* .iig include */ 
+#include <DriverKit/IOInterruptDispatchSource.h>  /* .iig include */ 
+#include <DriverKit/IOTimerDispatchSource.h>  /* .iig include */ 
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */ 
+#include <DriverKit/IOMemoryMap.h>  /* .iig include */ 
+#include <DriverKit/IOBufferMemoryDescriptor.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,36 @@
+
+//
+//  DriverKit.h
+//  DriverKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#include <sys/cdefs.h>
+#include <DriverKit/IOLib.h>
+
+#if __IIG
+#include <DriverKit/OSDictionary.iig>
+#include <DriverKit/OSArray.iig>
+#include <DriverKit/OSDictionary.iig>
+#include <DriverKit/OSString.iig>
+#include <DriverKit/OSData.iig>
+#include <DriverKit/OSNumber.iig>
+#include <DriverKit/OSBoolean.iig>
+#include <DriverKit/OSSerialization.iig>
+#else
+#include <DriverKit/OSCollections.h>
+#endif
+
+#include <DriverKit/OSObject.iig>
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IODispatchQueue.iig>
+#include <DriverKit/IODispatchSource.iig>
+#include <DriverKit/IODataQueueDispatchSource.iig>
+#include <DriverKit/IOInterruptDispatchSource.iig>
+#include <DriverKit/IOTimerDispatchSource.iig>
+#include <DriverKit/IOMemoryDescriptor.iig>
+#include <DriverKit/IOMemoryMap.iig>
+#include <DriverKit/IOBufferMemoryDescriptor.iig>
+#include <DriverKit/IOService.iig>
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBlockStorageDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBlockStorageDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBlockStorageDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBlockStorageDevice.h	2019-05-24 20:37:44.000000000 -0400
@@ -0,0 +1,182 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOBlockStorageDevice.iig */
+
+/* IOBlockStorageDevice.iig:1-8 */
+#ifndef _IOKIT_UIOBLOCKSTORAGEDEVICE_H
+#define _IOKIT_UIOBLOCKSTORAGEDEVICE_H
+
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */ 
+#include <DriverKit/IODataQueueDispatchSource.h>  /* .iig include */ 
+
+/* class _IOBlockStorageDevice IOBlockStorageDevice.iig:9-42 */
+
+#define _IOBlockStorageDevice_DoAsyncReadWriteCompletion_ID            0x4f3d0282014e62d4ULL
+#define _IOBlockStorageDevice_DoAsyncReadWrite_ID            0x531da66b034f3069ULL
+#define _IOBlockStorageDevice_CopyProducerDataQueue_ID            0x5eb9e790228e9cfaULL
+#define _IOBlockStorageDevice_CopyReceiverDataQueue_ID            0x48630eeb0d6b8b14ULL
+#define _IOBlockStorageDevice_KernelCompletion_ID            0xade816e976e7c376ULL
+
+#define _IOBlockStorageDevice_DoAsyncReadWriteCompletion_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint64_t actualByteCount
+
+#define _IOBlockStorageDevice_DoAsyncReadWrite_Args \
+        IOMemoryDescriptor * buffer, \
+        uint64_t block, \
+        uint64_t nblks, \
+        OSAction * completion
+
+#define _IOBlockStorageDevice_CopyProducerDataQueue_Args \
+        IODataQueueDispatchSource ** dataQueue
+
+#define _IOBlockStorageDevice_CopyReceiverDataQueue_Args \
+        IODataQueueDispatchSource ** dataQueue
+
+#define _IOBlockStorageDevice_KernelCompletion_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint64_t actualByteCount
+
+#define _IOBlockStorageDevice_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(_IOBlockStorageDevice * self, const IORPC rpc);\
+\
+    void\
+    DoAsyncReadWriteCompletion(\
+        OSAction * action,\
+        IOReturn status,\
+        uint64_t actualByteCount,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    DoAsyncReadWrite(\
+        IOMemoryDescriptor * buffer,\
+        uint64_t block,\
+        uint64_t nblks,\
+        OSAction * completion,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyProducerDataQueue(\
+        IODataQueueDispatchSource ** dataQueue,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyReceiverDataQueue(\
+        IODataQueueDispatchSource ** dataQueue,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    KernelCompletion(\
+        OSAction * action,\
+        IOReturn status,\
+        uint64_t actualByteCount,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    DoAsyncReadWriteCompletion_Invoke(const IORPC rpc,\
+        void (_IOBlockStorageDevice::*func)(_IOBlockStorageDevice_DoAsyncReadWriteCompletion_Args));\
+\
+    kern_return_t\
+    DoAsyncReadWrite_Invoke(const IORPC rpc,\
+        kern_return_t (_IOBlockStorageDevice::*func)(_IOBlockStorageDevice_DoAsyncReadWrite_Args));\
+\
+    kern_return_t\
+    CopyProducerDataQueue_Invoke(const IORPC rpc,\
+        kern_return_t (_IOBlockStorageDevice::*func)(_IOBlockStorageDevice_CopyProducerDataQueue_Args));\
+\
+    kern_return_t\
+    CopyReceiverDataQueue_Invoke(const IORPC rpc,\
+        kern_return_t (_IOBlockStorageDevice::*func)(_IOBlockStorageDevice_CopyReceiverDataQueue_Args));\
+\
+    kern_return_t\
+    KernelCompletion_Invoke(const IORPC rpc,\
+        void (_IOBlockStorageDevice::*func)(_IOBlockStorageDevice_KernelCompletion_Args));\
+\
+
+
+#define _IOBlockStorageDevice_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    void\
+    KernelCompletion_Impl(_IOBlockStorageDevice_KernelCompletion_Args);\
+\
+
+
+#define _IOBlockStorageDevice_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * g_IOBlockStorageDeviceMetaClass;
+extern OSClassLoadInformation _IOBlockStorageDevice_Class;
+
+class _IOBlockStorageDeviceMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class _IOBlockStorageDeviceInterface : public OSInterface
+{
+public:
+};
+
+struct _IOBlockStorageDevice_IVars;
+struct _IOBlockStorageDevice_LocalIVars;
+
+class _IOBlockStorageDevice : public IOService, public _IOBlockStorageDeviceInterface
+{
+#if !KERNEL
+    friend class _IOBlockStorageDeviceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        _IOBlockStorageDevice_IVars * ivars;
+        _IOBlockStorageDevice_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOService;
+
+#if !KERNEL
+    _IOBlockStorageDevice_Methods
+    _IOBlockStorageDevice_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOBlockStorageDevice.iig:44- */
+#endif /* ! _IOKIT_UIOBLOCKSTORAGEDEVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBlockStorageDevice.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBlockStorageDevice.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBlockStorageDevice.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBlockStorageDevice.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,45 @@
+#ifndef _IOKIT_UIOBLOCKSTORAGEDEVICE_H
+#define _IOKIT_UIOBLOCKSTORAGEDEVICE_H
+
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+#include <DriverKit/IOMemoryDescriptor.iig>
+#include <DriverKit/IODataQueueDispatchSource.iig>
+
+class REMOTE _IOBlockStorageDevice : public IOService
+{
+public:
+
+    virtual void
+    DoAsyncReadWriteCompletion(
+        OSAction      * action TARGET,
+        IOReturn        status,
+        uint64_t        actualByteCount) = 0;
+
+    virtual kern_return_t
+        DoAsyncReadWrite(
+        IOMemoryDescriptor * buffer,
+        uint64_t             block,
+        uint64_t             nblks,
+        OSAction           * completion TYPE(DoAsyncReadWriteCompletion)) = 0;
+
+    virtual kern_return_t
+        CopyProducerDataQueue(
+        IODataQueueDispatchSource ** dataQueue) = 0;
+
+    virtual kern_return_t
+        CopyReceiverDataQueue(
+        IODataQueueDispatchSource ** dataQueue) = 0;
+
+private:
+
+    virtual void
+    KernelCompletion(
+        OSAction      * action,
+        IOReturn        status,
+        uint64_t        actualByteCount)
+        KERNEL
+        TYPE(_IOBlockStorageDevice::DoAsyncReadWriteCompletion);
+};
+
+#endif /* ! _IOKIT_UIOBLOCKSTORAGEDEVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,163 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOBufferMemoryDescriptor.iig */
+
+/* IOBufferMemoryDescriptor.iig:1-17 */
+#if !__IIG
+#endif
+
+
+#ifndef _IOKIT_UIOBUFFERMEMORYDESCRIPTOR_H
+#define _IOKIT_UIOBUFFERMEMORYDESCRIPTOR_H
+
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */ 
+
+struct IOBMDPrivateState {
+	IOMDPrivateState mdstate;
+	uint64_t         address;
+};
+
+/* class IOBufferMemoryDescriptor IOBufferMemoryDescriptor.iig:18-39 */
+
+#define IOBufferMemoryDescriptor__CopyState_ID            0xd41ab86053a70affULL
+#define IOBufferMemoryDescriptor_Create_ID            0xb78de684e17d5a4bULL
+#define IOBufferMemoryDescriptor_SetLength_ID            0xc115230c191a6a9aULL
+
+#define IOBufferMemoryDescriptor__CopyState_Args \
+        IOBMDPrivateState * state
+
+#define IOBufferMemoryDescriptor_Create_Args \
+        uint64_t options, \
+        uint64_t length, \
+        uint64_t alignment, \
+        IOBufferMemoryDescriptor ** memory
+
+#define IOBufferMemoryDescriptor_SetLength_Args \
+        uint64_t length
+
+#define IOBufferMemoryDescriptor_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOBufferMemoryDescriptor * self, const IORPC rpc);\
+\
+    kern_return_t\
+    _CopyState(\
+        IOBMDPrivateState * state,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    static kern_return_t\
+    Create(\
+        uint64_t options,\
+        uint64_t length,\
+        uint64_t alignment,\
+        IOBufferMemoryDescriptor ** memory);\
+\
+    kern_return_t\
+    GetAddressRange(\
+        IOAddressSegment * range);\
+\
+    kern_return_t\
+    SetLength(\
+        uint64_t length,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    _CopyState_Invoke(const IORPC rpc,\
+        kern_return_t (IOBufferMemoryDescriptor::*func)(IOBufferMemoryDescriptor__CopyState_Args));\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOBufferMemoryDescriptor_Create_Args));\
+\
+    kern_return_t\
+    SetLength_Invoke(const IORPC rpc,\
+        kern_return_t (IOBufferMemoryDescriptor::*func)(IOBufferMemoryDescriptor_SetLength_Args));\
+\
+
+
+#define IOBufferMemoryDescriptor_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _CopyState_Impl(IOBufferMemoryDescriptor__CopyState_Args);\
+\
+    static kern_return_t\
+    Create_Impl(IOBufferMemoryDescriptor_Create_Args);\
+\
+    kern_return_t\
+    SetLength_Impl(IOBufferMemoryDescriptor_SetLength_Args);\
+\
+
+
+#define IOBufferMemoryDescriptor_VirtualMethods \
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
+extern OSMetaClass          * gIOBufferMemoryDescriptorMetaClass;
+extern OSClassLoadInformation IOBufferMemoryDescriptor_Class;
+
+class IOBufferMemoryDescriptorMetaClass : public OSMetaClass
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
+class IOBufferMemoryDescriptorInterface : public OSInterface
+{
+public:
+};
+
+struct IOBufferMemoryDescriptor_IVars;
+struct IOBufferMemoryDescriptor_LocalIVars;
+
+class IOBufferMemoryDescriptor : public IOMemoryDescriptor, public IOBufferMemoryDescriptorInterface
+{
+    friend class IOBufferMemoryDescriptorMetaClass;
+
+public:
+    union
+    {
+        IOBufferMemoryDescriptor_IVars * ivars;
+        IOBufferMemoryDescriptor_LocalIVars * lvars;
+    };
+
+    using super = IOMemoryDescriptor;
+
+    IOBufferMemoryDescriptor_Methods
+    IOBufferMemoryDescriptor_VirtualMethods
+
+};
+
+
+/* IOBufferMemoryDescriptor.iig:48- */
+
+#endif /* ! _IOKIT_UIOBUFFERMEMORYDESCRIPTOR_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.iig	2019-05-24 20:34:59.000000000 -0400
@@ -0,0 +1,47 @@
+#if !__IIG
+#endif
+
+
+#ifndef _IOKIT_UIOBUFFERMEMORYDESCRIPTOR_H
+#define _IOKIT_UIOBUFFERMEMORYDESCRIPTOR_H
+
+#include <DriverKit/IOMemoryDescriptor.iig>
+
+struct IOBMDPrivateState {
+	IOMDPrivateState mdstate;
+	uint64_t         address;
+};
+
+class KERNEL IOBufferMemoryDescriptor : public IOMemoryDescriptor
+{
+public:
+
+	static kern_return_t
+	Create(
+		uint64_t options,
+		uint64_t length,
+		uint64_t alignment,
+		IOBufferMemoryDescriptor ** memory);
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+	kern_return_t
+	GetAddressRange(IOAddressSegment * range) LOCALONLY;
+
+	virtual kern_return_t
+	SetLength(uint64_t length);
+};
+
+class EXTENDS (IOBufferMemoryDescriptor) IOBufferMemoryDescriptorPrivate
+{
+	virtual kern_return_t
+	_CopyState(
+		IOBMDPrivateState * state);
+};
+
+
+#endif /* ! _IOKIT_UIOBUFFERMEMORYDESCRIPTOR_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,280 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IODataQueueDispatchSource.iig */
+
+/* IODataQueueDispatchSource.iig:1-9 */
+#ifndef _IOKIT_UIODATAQUEUEDISPATCHSOURCE_H
+#define _IOKIT_UIODATAQUEUEDISPATCHSOURCE_H
+
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */ 
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */ 
+
+typedef void (^IODataQueueClientEnqueueEntryBlock)(void *data, size_t dataSize);
+typedef void (^IODataQueueClientDequeueEntryBlock)(const void *data, size_t dataSize);
+
+/* class IODataQueueDispatchSource IODataQueueDispatchSource.iig:10-86 */
+
+#define IODataQueueDispatchSource_Create_ID            0xe8544306a54d09e0ULL
+#define IODataQueueDispatchSource_CopyMemory_ID            0x9be617ec7d8cd728ULL
+#define IODataQueueDispatchSource_SetDataAvailableHandler_ID            0xd2c1d8cc6ec3a591ULL
+#define IODataQueueDispatchSource_SetDataServicedHandler_ID            0xd0aac29bba67b644ULL
+#define IODataQueueDispatchSource_CopyDataAvailableHandler_ID            0xc856b17471f65d99ULL
+#define IODataQueueDispatchSource_CopyDataServicedHandler_ID            0xd8759c8da406b3fcULL
+#define IODataQueueDispatchSource_DataAvailable_ID            0xf799c876baf566f3ULL
+#define IODataQueueDispatchSource_DataServiced_ID            0x8daa79f78047d8d8ULL
+
+#define IODataQueueDispatchSource_Create_Args \
+        uint64_t queueByteCount, \
+        IODispatchQueue * queue, \
+        IODataQueueDispatchSource ** source
+
+#define IODataQueueDispatchSource_CopyMemory_Args \
+        IOMemoryDescriptor ** memory
+
+#define IODataQueueDispatchSource_SetDataAvailableHandler_Args \
+        OSAction * action
+
+#define IODataQueueDispatchSource_SetDataServicedHandler_Args \
+        OSAction * action
+
+#define IODataQueueDispatchSource_CopyDataAvailableHandler_Args \
+        OSAction ** action
+
+#define IODataQueueDispatchSource_CopyDataServicedHandler_Args \
+        OSAction ** action
+
+#define IODataQueueDispatchSource_SetEnable_Args \
+        bool enable
+
+#define IODataQueueDispatchSource_Cancel_Args \
+        IODispatchSourceCancelHandler handler
+
+#define IODataQueueDispatchSource_CheckForWork_Args \
+        const IORPC rpc, \
+        bool synchronous
+
+#define IODataQueueDispatchSource_DataAvailable_Args \
+        OSAction * action
+
+#define IODataQueueDispatchSource_DataServiced_Args \
+        OSAction * action
+
+#define IODataQueueDispatchSource_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IODataQueueDispatchSource * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        uint64_t queueByteCount,\
+        IODispatchQueue * queue,\
+        IODataQueueDispatchSource ** source);\
+\
+    kern_return_t\
+    CopyMemory(\
+        IOMemoryDescriptor ** memory,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetDataAvailableHandler(\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetDataServicedHandler(\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    SendDataAvailable(\
+);\
+\
+    void\
+    SendDataServiced(\
+);\
+\
+    kern_return_t\
+    CopyDataAvailableHandler(\
+        OSAction ** action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyDataServicedHandler(\
+        OSAction ** action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    DataAvailable(\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    DataServiced(\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    bool\
+    IsDataAvailable(\
+);\
+\
+    kern_return_t\
+    Peek(\
+        IODataQueueClientDequeueEntryBlock callback);\
+\
+    kern_return_t\
+    Dequeue(\
+        IODataQueueClientDequeueEntryBlock callback);\
+\
+    kern_return_t\
+    DequeueWithCoalesce(\
+        bool * sendDataServiced,\
+        IODataQueueClientDequeueEntryBlock callback);\
+\
+    kern_return_t\
+    Enqueue(\
+        uint32_t dataSize,\
+        IODataQueueClientEnqueueEntryBlock callback);\
+\
+    kern_return_t\
+    EnqueueWithCoalesce(\
+        uint32_t dataSize,\
+        bool * sendDataAvailable,\
+        IODataQueueClientEnqueueEntryBlock callback);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    SetEnable_Impl(IODispatchSource_SetEnable_Args);\
+\
+    kern_return_t\
+    Cancel_Impl(IODispatchSource_Cancel_Args);\
+\
+    kern_return_t\
+    CheckForWork_Impl(IODispatchSource_CheckForWork_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IODataQueueDispatchSource_Create_Args));\
+\
+    kern_return_t\
+    CopyMemory_Invoke(const IORPC rpc,\
+        kern_return_t (IODataQueueDispatchSource::*func)(IODataQueueDispatchSource_CopyMemory_Args));\
+\
+    kern_return_t\
+    SetDataAvailableHandler_Invoke(const IORPC rpc,\
+        kern_return_t (IODataQueueDispatchSource::*func)(IODataQueueDispatchSource_SetDataAvailableHandler_Args));\
+\
+    kern_return_t\
+    SetDataServicedHandler_Invoke(const IORPC rpc,\
+        kern_return_t (IODataQueueDispatchSource::*func)(IODataQueueDispatchSource_SetDataServicedHandler_Args));\
+\
+    kern_return_t\
+    CopyDataAvailableHandler_Invoke(const IORPC rpc,\
+        kern_return_t (IODataQueueDispatchSource::*func)(IODataQueueDispatchSource_CopyDataAvailableHandler_Args));\
+\
+    kern_return_t\
+    CopyDataServicedHandler_Invoke(const IORPC rpc,\
+        kern_return_t (IODataQueueDispatchSource::*func)(IODataQueueDispatchSource_CopyDataServicedHandler_Args));\
+\
+    kern_return_t\
+    DataAvailable_Invoke(const IORPC rpc,\
+        void (IODataQueueDispatchSource::*func)(IODataQueueDispatchSource_DataAvailable_Args));\
+\
+    kern_return_t\
+    DataServiced_Invoke(const IORPC rpc,\
+        void (IODataQueueDispatchSource::*func)(IODataQueueDispatchSource_DataServiced_Args));\
+\
+
+
+#define IODataQueueDispatchSource_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IODataQueueDispatchSource_Create_Args);\
+\
+    kern_return_t\
+    CopyMemory_Impl(IODataQueueDispatchSource_CopyMemory_Args);\
+\
+    kern_return_t\
+    SetDataAvailableHandler_Impl(IODataQueueDispatchSource_SetDataAvailableHandler_Args);\
+\
+    kern_return_t\
+    SetDataServicedHandler_Impl(IODataQueueDispatchSource_SetDataServicedHandler_Args);\
+\
+    kern_return_t\
+    CopyDataAvailableHandler_Impl(IODataQueueDispatchSource_CopyDataAvailableHandler_Args);\
+\
+    kern_return_t\
+    CopyDataServicedHandler_Impl(IODataQueueDispatchSource_CopyDataServicedHandler_Args);\
+\
+
+
+#define IODataQueueDispatchSource_VirtualMethods \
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
+extern OSMetaClass          * gIODataQueueDispatchSourceMetaClass;
+extern OSClassLoadInformation IODataQueueDispatchSource_Class;
+
+class IODataQueueDispatchSourceMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+
+class IODataQueueDispatchSourceInterface : public OSInterface
+{
+public:
+};
+
+struct IODataQueueDispatchSource_IVars;
+struct IODataQueueDispatchSource_LocalIVars;
+
+class IODataQueueDispatchSource : public IODispatchSource, public IODataQueueDispatchSourceInterface
+{
+
+    friend class IODataQueueDispatchSourceMetaClass;
+
+public:
+    union
+    {
+        IODataQueueDispatchSource_IVars * ivars;
+        IODataQueueDispatchSource_LocalIVars * lvars;
+    };
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(IODataQueueDispatchSource); };
+
+    using super = IODispatchSource;
+
+    IODataQueueDispatchSource_Methods
+
+    IODataQueueDispatchSource_VirtualMethods
+};
+/* IODataQueueDispatchSource.iig:88- */
+#endif /* ! _IOKIT_UIODATAQUEUEDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.iig	2019-05-24 20:34:59.000000000 -0400
@@ -0,0 +1,89 @@
+#ifndef _IOKIT_UIODATAQUEUEDISPATCHSOURCE_H
+#define _IOKIT_UIODATAQUEUEDISPATCHSOURCE_H
+
+#include <DriverKit/IODispatchQueue.iig>
+#include <DriverKit/IOMemoryDescriptor.iig>
+
+typedef void (^IODataQueueClientEnqueueEntryBlock)(void *data, size_t dataSize);
+typedef void (^IODataQueueClientDequeueEntryBlock)(const void *data, size_t dataSize);
+
+class NATIVE KERNEL IODataQueueDispatchSource : public IODispatchSource
+{
+public:
+
+	static kern_return_t
+	Create(
+		uint64_t queueByteCount,
+	    IODispatchQueue * queue,
+	    IODataQueueDispatchSource ** source);
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+	virtual kern_return_t
+	CopyMemory(
+	IOMemoryDescriptor ** memory);
+
+	virtual kern_return_t
+	SetDataAvailableHandler(
+	OSAction * action TYPE(DataAvailable));
+
+	virtual kern_return_t
+	SetDataServicedHandler(
+	OSAction * action TYPE(DataServiced));
+
+	void
+	SendDataAvailable(void) LOCALONLY;
+
+	void
+	SendDataServiced(void) LOCALONLY;
+
+
+	virtual kern_return_t
+	CopyDataAvailableHandler(
+	OSAction ** action);
+
+	virtual kern_return_t
+	CopyDataServicedHandler(
+	OSAction ** action);
+
+	virtual kern_return_t
+	SetEnable(bool enable) override LOCAL;
+
+	virtual kern_return_t
+	Cancel(IODispatchSourceCancelHandler handler) override LOCAL;
+
+	virtual kern_return_t
+	CheckForWork(bool synchronous) override LOCAL;
+
+	virtual void
+	DataAvailable(
+		OSAction * action TARGET) LOCAL = 0;
+
+	virtual void
+	DataServiced(
+		OSAction * action TARGET) LOCAL = 0;
+
+	bool
+	IsDataAvailable(void) LOCALONLY;
+
+	kern_return_t
+	Peek(IODataQueueClientDequeueEntryBlock callback) LOCALONLY;
+
+	kern_return_t
+	Dequeue(IODataQueueClientDequeueEntryBlock callback) LOCALONLY;
+
+	kern_return_t
+	DequeueWithCoalesce(bool * sendDataServiced, IODataQueueClientDequeueEntryBlock callback) LOCALONLY;
+
+	kern_return_t
+	Enqueue(uint32_t dataSize, IODataQueueClientEnqueueEntryBlock callback) LOCALONLY;
+
+	kern_return_t
+	EnqueueWithCoalesce(uint32_t dataSize,  bool * sendDataAvailable, IODataQueueClientEnqueueEntryBlock callback) LOCALONLY;
+};
+
+#endif /* ! _IOKIT_UIODATAQUEUEDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,182 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IODispatchQueue.iig */
+
+/* IODispatchQueue.iig:1-12 */
+#ifndef _IOKIT_UIODISPATCHQUEUE_H
+#define _IOKIT_UIODISPATCHQUEUE_H
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IODispatchSource.h>  /* .iig include */ 
+
+typedef int (*IODispatchLogFunction)(const char *format, ...);
+typedef void (^IODispatchBlock)(void);
+typedef void (*IODispatchFunction)(void * context);
+typedef void (^IODispatchQueueCancelHandler)(void);
+
+/* class IODispatchQueue IODispatchQueue.iig:13-51 */
+
+#define IODispatchQueue_SetPort_ID            0xc437e970b5609767ULL
+#define IODispatchQueue_Create_ID            0xac000428df2a91d0ULL
+
+#define IODispatchQueue_SetPort_Args \
+        mach_port_t port
+
+#define IODispatchQueue_Create_Args \
+        const char * name, \
+        uint64_t options, \
+        uint64_t priority, \
+        IODispatchQueue ** queue
+
+#define IODispatchQueue_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IODispatchQueue * self, const IORPC rpc);\
+\
+    kern_return_t\
+    SetPort(\
+        mach_port_t port,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    static kern_return_t\
+    Create(\
+        const IODispatchQueueName name,\
+        uint64_t options,\
+        uint64_t priority,\
+        IODispatchQueue ** queue);\
+\
+    bool\
+    OnQueue(\
+);\
+\
+    const char *\
+    GetName(\
+);\
+\
+    kern_return_t\
+    Cancel(\
+        IODispatchQueueCancelHandler handler);\
+\
+    void\
+    DispatchAsync(\
+        IODispatchBlock block);\
+\
+    void\
+    DispatchAsync_f(\
+        void * context,\
+        IODispatchFunction function);\
+\
+    void\
+    DispatchSync(\
+        IODispatchBlock block);\
+\
+    void\
+    DispatchSync_f(\
+        void * context,\
+        IODispatchFunction function);\
+\
+    static void\
+    Log(\
+        const char * message,\
+        IODispatchLogFunction output);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Call(IODispatchQueue_Create_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    SetPort_Invoke(const IORPC rpc,\
+        kern_return_t (IODispatchQueue::*func)(IODispatchQueue_SetPort_Args));\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IODispatchQueue_Create_Args));\
+\
+
+
+#define IODispatchQueue_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    SetPort_Impl(IODispatchQueue_SetPort_Args);\
+\
+    static kern_return_t\
+    Create_Impl(IODispatchQueue_Create_Args);\
+\
+
+
+#define IODispatchQueue_VirtualMethods \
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
+extern OSMetaClass          * gIODispatchQueueMetaClass;
+extern OSClassLoadInformation IODispatchQueue_Class;
+
+class IODispatchQueueMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+
+class IODispatchQueueInterface : public OSInterface
+{
+public:
+};
+
+struct IODispatchQueue_IVars;
+struct IODispatchQueue_LocalIVars;
+
+class IODispatchQueue : public OSObject, public IODispatchQueueInterface
+{
+
+    friend class IODispatchQueueMetaClass;
+
+public:
+    union
+    {
+        IODispatchQueue_IVars * ivars;
+        IODispatchQueue_LocalIVars * lvars;
+    };
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(IODispatchQueue); };
+
+    using super = OSObject;
+
+    IODispatchQueue_Methods
+
+    IODispatchQueue_VirtualMethods
+};
+/* IODispatchQueue.iig:53-54 */
+
+#if DRIVERKIT_PRIVATE
+/* IODispatchQueue.iig:61- */#endif
+
+#endif /* ! _IOKIT_UIODISPATCH_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.iig	2019-05-24 20:35:00.000000000 -0400
@@ -0,0 +1,63 @@
+#ifndef _IOKIT_UIODISPATCHQUEUE_H
+#define _IOKIT_UIODISPATCHQUEUE_H
+
+#include <DriverKit/OSObject.iig>
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IODispatchSource.iig>
+
+typedef int (*IODispatchLogFunction)(const char *format, ...);
+typedef void (^IODispatchBlock)(void);
+typedef void (*IODispatchFunction)(void * context);
+typedef void (^IODispatchQueueCancelHandler)(void);
+
+class NATIVE KERNEL IODispatchQueue : public OSObject
+{
+public:
+	static kern_return_t
+	Create(
+		const IODispatchQueueName name,
+		uint64_t                  options,
+		uint64_t                  priority,
+		IODispatchQueue        ** queue) LOCAL;
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+	bool
+	OnQueue() LOCALONLY;
+
+	const char *
+	GetName() LOCALONLY;
+
+	kern_return_t
+	Cancel(IODispatchQueueCancelHandler handler) LOCALONLY;
+
+	void
+	DispatchAsync(IODispatchBlock block) LOCALONLY;
+
+	void
+	DispatchAsync_f(void * context, IODispatchFunction function) LOCALONLY;
+
+	void
+	DispatchSync(IODispatchBlock block) LOCALONLY;
+
+	void
+	DispatchSync_f(void * context, IODispatchFunction function) LOCALONLY;
+
+	static void
+	Log(const char * message, IODispatchLogFunction output) LOCALONLY;
+};
+
+#if DRIVERKIT_PRIVATE
+class EXTENDS (IODispatchQueue) IODispatchQueuePrivate
+{
+	virtual kern_return_t
+	SetPort(
+		mach_port_t port PORTMAKESEND);
+};
+#endif
+
+#endif /* ! _IOKIT_UIODISPATCH_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,139 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IODispatchSource.iig */
+
+/* IODispatchSource.iig:1-8 */
+#ifndef _IOKIT_UIODISPATCHSOURCE_H
+#define _IOKIT_UIODISPATCHSOURCE_H
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+
+
+typedef void (^IODispatchSourceCancelHandler)(void);
+
+/* class IODispatchSource IODispatchSource.iig:9-26 */
+
+#define IODispatchSource_Cancel_ID            0xd963bb196f70bb93ULL
+#define IODispatchSource_SetEnable_ID            0xbbc036b4c2a26c45ULL
+#define IODispatchSource_CheckForWork_ID            0xef19d38d4f945fd0ULL
+
+#define IODispatchSource_Cancel_Args \
+        IODispatchSourceCancelHandler handler
+
+#define IODispatchSource_SetEnable_Args \
+        bool enable
+
+#define IODispatchSource_CheckForWork_Args \
+        const IORPC rpc, \
+        bool synchronous
+
+#define IODispatchSource_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IODispatchSource * self, const IORPC rpc);\
+\
+    kern_return_t\
+    Cancel(\
+        IODispatchSourceCancelHandler handler,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetEnable(\
+        bool enable,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CheckForWork(\
+        bool synchronous,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    Cancel_Invoke(const IORPC rpc,\
+        kern_return_t (IODispatchSource::*func)(IODispatchSource_Cancel_Args));\
+\
+    kern_return_t\
+    SetEnable_Invoke(const IORPC rpc,\
+        kern_return_t (IODispatchSource::*func)(IODispatchSource_SetEnable_Args));\
+\
+    kern_return_t\
+    CheckForWork_Invoke(const IORPC rpc,\
+        kern_return_t (IODispatchSource::*func)(IODispatchSource_CheckForWork_Args));\
+\
+
+
+#define IODispatchSource_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define IODispatchSource_VirtualMethods \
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
+extern OSMetaClass          * gIODispatchSourceMetaClass;
+extern OSClassLoadInformation IODispatchSource_Class;
+
+class IODispatchSourceMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+
+class IODispatchSourceInterface : public OSInterface
+{
+public:
+};
+
+struct IODispatchSource_IVars;
+struct IODispatchSource_LocalIVars;
+
+class IODispatchSource : public OSObject, public IODispatchSourceInterface
+{
+
+    friend class IODispatchSourceMetaClass;
+
+public:
+    union
+    {
+        IODispatchSource_IVars * ivars;
+        IODispatchSource_LocalIVars * lvars;
+    };
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(IODispatchSource); };
+
+    using super = OSObject;
+
+    IODispatchSource_Methods
+
+    IODispatchSource_VirtualMethods
+};
+/* IODispatchSource.iig:28- */
+#endif /* ! _IOKIT_UIODISPATCHSOURCE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.iig	2019-05-24 20:35:01.000000000 -0400
@@ -0,0 +1,29 @@
+#ifndef _IOKIT_UIODISPATCHSOURCE_H
+#define _IOKIT_UIODISPATCHSOURCE_H
+
+#include <DriverKit/OSObject.iig>
+
+
+typedef void (^IODispatchSourceCancelHandler)(void);
+
+class NATIVE KERNEL IODispatchSource : public OSObject
+{
+public:
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+	virtual kern_return_t
+	Cancel(IODispatchSourceCancelHandler handler) = 0;
+
+	virtual kern_return_t
+	SetEnable(bool enable) = 0;
+
+	virtual kern_return_t
+	CheckForWork(bool synchronous) INVOKEREPLY = 0;
+};
+
+#endif /* ! _IOKIT_UIODISPATCHSOURCE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,182 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOInterruptDispatchSource.iig */
+
+/* IOInterruptDispatchSource.iig:1-11 */
+#ifndef _IOKIT_UIOINTERRUPTDISPATCHSOURCE_H
+#define _IOKIT_UIOINTERRUPTDISPATCHSOURCE_H
+
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+
+struct IOInterruptDispatchSourcePayload {
+	uint64_t time;
+	uint64_t count;
+};
+
+/* class IOInterruptDispatchSource IOInterruptDispatchSource.iig:12-45 */
+
+#define IOInterruptDispatchSource_Create_ID            0xb6a948b1585fc259ULL
+#define IOInterruptDispatchSource_SetHandler_ID            0xfcc79b0928501bb1ULL
+#define IOInterruptDispatchSource_InterruptOccurred_ID            0xce0513291cfa1ee1ULL
+
+#define IOInterruptDispatchSource_Create_Args \
+        IOService * provider, \
+        uint32_t index, \
+        IODispatchQueue * queue, \
+        IOInterruptDispatchSource ** source
+
+#define IOInterruptDispatchSource_SetHandler_Args \
+        OSAction * action
+
+#define IOInterruptDispatchSource_SetEnable_Args \
+        bool enable
+
+#define IOInterruptDispatchSource_Cancel_Args \
+        IODispatchSourceCancelHandler handler
+
+#define IOInterruptDispatchSource_CheckForWork_Args \
+        const IORPC rpc, \
+        bool synchronous
+
+#define IOInterruptDispatchSource_InterruptOccurred_Args \
+        OSAction * action, \
+        uint64_t count, \
+        uint64_t time
+
+#define IOInterruptDispatchSource_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOInterruptDispatchSource * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        IOService * provider,\
+        uint32_t index,\
+        IODispatchQueue * queue,\
+        IOInterruptDispatchSource ** source);\
+\
+    kern_return_t\
+    SetHandler(\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    InterruptOccurred(\
+        IORPC rpc,\
+        OSAction * action,\
+        uint64_t count,\
+        uint64_t time,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Call(IOInterruptDispatchSource_Create_Args);\
+\
+    kern_return_t\
+    SetHandler_Impl(IOInterruptDispatchSource_SetHandler_Args);\
+\
+    kern_return_t\
+    SetEnable_Impl(IODispatchSource_SetEnable_Args);\
+\
+    kern_return_t\
+    Cancel_Impl(IODispatchSource_Cancel_Args);\
+\
+    kern_return_t\
+    CheckForWork_Impl(IODispatchSource_CheckForWork_Args);\
+\
+    void\
+    InterruptOccurred_Impl(IOInterruptDispatchSource_InterruptOccurred_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOInterruptDispatchSource_Create_Args));\
+\
+    kern_return_t\
+    SetHandler_Invoke(const IORPC rpc,\
+        kern_return_t (IOInterruptDispatchSource::*func)(IOInterruptDispatchSource_SetHandler_Args));\
+\
+    kern_return_t\
+    InterruptOccurred_Invoke(const IORPC rpc,\
+        void (IOInterruptDispatchSource::*func)(IOInterruptDispatchSource_InterruptOccurred_Args));\
+\
+
+
+#define IOInterruptDispatchSource_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IOInterruptDispatchSource_Create_Args);\
+\
+
+
+#define IOInterruptDispatchSource_VirtualMethods \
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
+extern OSMetaClass          * gIOInterruptDispatchSourceMetaClass;
+extern OSClassLoadInformation IOInterruptDispatchSource_Class;
+
+class IOInterruptDispatchSourceMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+
+class IOInterruptDispatchSourceInterface : public OSInterface
+{
+public:
+};
+
+struct IOInterruptDispatchSource_IVars;
+struct IOInterruptDispatchSource_LocalIVars;
+
+class IOInterruptDispatchSource : public IODispatchSource, public IOInterruptDispatchSourceInterface
+{
+
+    friend class IOInterruptDispatchSourceMetaClass;
+
+public:
+    union
+    {
+        IOInterruptDispatchSource_IVars * ivars;
+        IOInterruptDispatchSource_LocalIVars * lvars;
+    };
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(IOInterruptDispatchSource); };
+
+    using super = IODispatchSource;
+
+    IOInterruptDispatchSource_Methods
+
+    IOInterruptDispatchSource_VirtualMethods
+};
+/* IOInterruptDispatchSource.iig:47- */
+#endif /* ! _IOKIT_UIOINTERRUPTDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.iig	2019-05-24 20:35:01.000000000 -0400
@@ -0,0 +1,48 @@
+#ifndef _IOKIT_UIOINTERRUPTDISPATCHSOURCE_H
+#define _IOKIT_UIOINTERRUPTDISPATCHSOURCE_H
+
+#include <DriverKit/IODispatchQueue.iig>
+#include <DriverKit/IOService.iig>
+
+struct IOInterruptDispatchSourcePayload {
+	uint64_t time;
+	uint64_t count;
+};
+
+class NATIVE KERNEL IOInterruptDispatchSource : public IODispatchSource
+{
+public:
+
+	static kern_return_t
+	Create(IOService * provider,
+	    uint32_t index,
+	    IODispatchQueue * queue,
+	    IOInterruptDispatchSource ** source) LOCAL;
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+	virtual kern_return_t
+	    SetHandler(
+		OSAction * action TYPE(InterruptOccurred)) LOCAL;
+
+	virtual kern_return_t
+	SetEnable(bool enable) override LOCAL;
+
+	virtual kern_return_t
+	Cancel(IODispatchSourceCancelHandler handler) override LOCAL;
+
+	virtual kern_return_t
+	CheckForWork(bool synchronous) override LOCAL;
+
+	virtual void
+	InterruptOccurred(
+		OSAction * action TARGET,
+		uint64_t   count,
+		uint64_t   time) REPLY LOCAL;
+};
+
+#endif /* ! _IOKIT_UIOINTERRUPTDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOBlockStorageDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOBlockStorageDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOBlockStorageDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOBlockStorageDevice.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IOBlockStorageDevice.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOBufferMemoryDescriptor.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOBufferMemoryDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOBufferMemoryDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOBufferMemoryDescriptor.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IOBufferMemoryDescriptor.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODataQueueDispatchSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODataQueueDispatchSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODataQueueDispatchSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODataQueueDispatchSource.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IODataQueueDispatchSource.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODispatchQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODispatchQueue.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODispatchQueue.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODispatchQueue.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IODispatchQueue.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODispatchSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODispatchSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODispatchSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IODispatchSource.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IODispatchSource.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOInterruptDispatchSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOInterruptDispatchSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOInterruptDispatchSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOInterruptDispatchSource.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IOInterruptDispatchSource.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOMemoryDescriptor.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOMemoryDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOMemoryDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOMemoryDescriptor.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IOMemoryDescriptor.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOMemoryMap.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOMemoryMap.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOMemoryMap.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOMemoryMap.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IOMemoryMap.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOService.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOService.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOService.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOService.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IOService.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOTimerDispatchSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOTimerDispatchSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOTimerDispatchSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOTimerDispatchSource.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IOTimerDispatchSource.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOUserServer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOUserServer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOUserServer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/IOUserServer.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/IOUserServer.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSAction.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSAction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSAction.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSAction.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSArray.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSArray.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSArray.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSArray.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSArray.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSBoolean.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSBoolean.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSBoolean.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSBoolean.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSBoolean.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSCollection.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSCollection.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSCollection.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSCollection.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSCollection.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSContainer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSContainer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSContainer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSContainer.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSContainer.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSData.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSData.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSData.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSData.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSData.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSDictionary.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSDictionary.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSDictionary.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSDictionary.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSDictionary.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSNumber.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSNumber.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSNumber.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSNumber.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSNumber.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSObject.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSObject.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSObject.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSObject.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSSerialization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSSerialization.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSSerialization.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSSerialization.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSSerialization.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSString.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSString.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSString.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitUser/OSString.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1 @@
+#include <DriverKit/OSString.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,235 @@
+#include <DriverKit/IOReturn.h>
+#include <sys/cdefs.h>
+#include <stdint.h>
+#include <stdbool.h>
+#include <stdlib.h>
+#include <stddef.h>
+#include <os/overflow.h>
+#include <TargetConditionals.h>
+
+#ifndef DRIVERKIT_IOLIB_H
+#define DRIVERKIT_IOLIB_H
+
+__BEGIN_DECLS
+
+void 
+IOLogBuffer(const char * title, const void * buffer, size_t size,
+                          void (*output)(const char *format, ...));
+uint32_t
+crc32(uint32_t crc, const void *buf, size_t size);
+
+void IOLog(const char *format, ...)
+__attribute__((format(printf, 1, 2)));
+
+void *
+IOMalloc(size_t length)
+__attribute__((alloc_size(1)));
+
+void * 
+IOMallocZero(size_t length)
+__attribute__((alloc_size(1)));
+
+void
+IOFree(void * address, size_t length);
+
+void
+IOSleep(uint64_t ms);
+
+void
+IODelay(uint64_t us);
+
+#if TARGET_OS_DRIVERKIT && !DRIVERKIT_PRIVATE
+
+/*!
+ * @functiongroup Raw Mach Time API
+ * In general prefer to use the <time.h> API clock_gettime_nsec_np(3), which
+ * deals in the same clocks (and more) in ns units.
+ * Conversion of ns to (resp. from) tick units as returned by the mach time APIs
+ * is performed by division (resp. multiplication) with the fraction returned by
+ * mach_timebase_info().
+ */
+
+struct mach_timebase_info {
+	uint32_t numer;
+	uint32_t denom;
+};
+
+typedef struct mach_timebase_info *mach_timebase_info_t;
+typedef struct mach_timebase_info  mach_timebase_info_data_t;
+
+/*!
+ * @function mach_timebase_info
+ * Returns fraction to multiply a value in mach tick units with to convert it
+ * to nanoseconds.
+ *
+ * @param info	Timebase fraction out parameter.
+ * @result		KERN_SUCCESS if `info` was filled in.
+ */
+kern_return_t
+mach_timebase_info(mach_timebase_info_t info);
+
+/*!
+ * @function mach_absolute_time
+ * Returns current value of a clock that increments monotonically in tick units
+ * (starting at an arbitrary point), this clock does not increment while the
+ * system is asleep.
+ *
+ * Prefer to use the equivalent clock_gettime_nsec_np(CLOCK_UPTIME_RAW) in
+ * nanoseconds.
+ *
+ * @result		Value of mach absolute time clock.
+ */
+uint64_t
+mach_absolute_time(void);
+
+/*!
+ * @function mach_continuous_time
+ * Returns current value of a clock that increments monotonically in tick units
+ * (starting at an arbitrary point), including while the system is asleep.
+ *
+ * Prefer to use the equivalent clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW) in
+ * nanoseconds.
+ *
+ * @result		Value of mach continous time clock.
+ */
+uint64_t
+mach_continuous_time(void);
+
+#endif // TARGET_OS_DRIVERKIT && !DRIVERKIT_PRIVATE
+
+void
+OSSynchronizeIO(void);
+
+bool
+IOParseBootArgNumber(
+	const char      *arg_string,
+	void            *arg_ptr,
+	int                     max_len);
+
+bool
+IOParseBootArgString(
+	const char      *arg_string,
+	char            *arg_ptr,
+	int                     strlen);
+
+void __attribute__((noinline, not_tail_called))
+OSReportWithBacktrace(const char *str, ...);
+
+
+enum {
+	kIODKEnable            = 0x00000001ULL,
+	kIODKLogSetup          = 0x00000002ULL,
+	kIODKLogIPC            = 0x00000004ULL,
+	kIODKLogPM             = 0x00000008ULL,
+	kIODKLogMessages       = 0x00000010ULL,
+	kIODKLogConsole        = 0x00000800ULL,
+	kIODKDisableDextLaunch = 0x00001000ULL,
+	kIODKDisableDextTag    = 0x00002000ULL,
+};
+
+extern int64_t gIODKDebug;
+
+#define OSSafeReleaseNULL(o) { if (o) { (o)->release(); (o) = NULL; } }
+
+#define IONew(type, count)                              \
+({                                                      \
+    size_t __size;                                      \
+    (os_mul_overflow(sizeof(type), (count), &__size)    \
+    ? ((type *) NULL)                                   \
+    : ((type *) IOMalloc(__size)));                     \
+})
+
+#define IONewZero(type, count)                          \
+({                                                      \
+    size_t __size;                                      \
+    (os_mul_overflow(sizeof(type), (count), &__size)    \
+    ? ((type *) NULL)                                   \
+    : ((type *) IOMallocZero(__size)));                 \
+})
+
+#define IODelete(ptr, type, count)                          \
+({                                                          \
+    size_t __size;                                          \
+    if (!os_mul_overflow(sizeof(type), (count), &__size)) { \
+        IOFree(ptr, __size);                                \
+    }                                                       \
+})
+
+#define IOSafeDeleteNULL(ptr, type, count)              \
+    do {                                                \
+        if (NULL != (ptr)) {                            \
+            IODelete((ptr), type, count);               \
+            (ptr) = NULL;                               \
+        }                                               \
+    } while (0)                                         \
+
+#if TARGET_OS_DRIVERKIT && !DRIVERKIT_PRIVATE
+
+/*!
+ * @functiongroup OSByteOrder Macros
+ * Subset of historical OSByteOrder macros that may still be in use by driver
+ * projects. Should be considered as deprecated.
+ */
+
+#if defined(__BIG_ENDIAN__)
+
+#define OSSwapLittleToHostInt16(x) __builtin_bswap16((uint16_t)(x))
+#define OSSwapHostToLittleInt16(x) __builtin_bswap16((uint16_t)(x))
+#define OSSwapLittleToHostInt32(x) __builtin_bswap32((uint32_t)(x))
+#define OSSwapHostToLittleInt32(x) __builtin_bswap32((uint32_t)(x))
+#define OSSwapLittleToHostInt64(x) __builtin_bswap64((uint64_t)(x))
+#define OSSwapHostToLittleInt64(x) __builtin_bswap64((uint64_t)(x))
+
+#define OSSwapBigToHostInt16(x) ((uint16_t)(x))
+#define OSSwapHostToBigInt16(x) ((uint16_t)(x))
+#define OSSwapBigToHostInt32(x) ((uint32_t)(x))
+#define OSSwapHostToBigInt32(x) ((uint32_t)(x))
+#define OSSwapBigToHostInt64(x) ((uint64_t)(x))
+#define OSSwapHostToBigInt64(x) ((uint64_t)(x))
+
+#elif defined(__LITTLE_ENDIAN__)
+
+#define OSSwapLittleToHostInt16(x) ((uint16_t)(x))
+#define OSSwapHostToLittleInt16(x) ((uint16_t)(x))
+#define OSSwapLittleToHostInt32(x) ((uint32_t)(x))
+#define OSSwapHostToLittleInt32(x) ((uint32_t)(x))
+#define OSSwapLittleToHostInt64(x) ((uint64_t)(x))
+#define OSSwapHostToLittleInt64(x) ((uint64_t)(x))
+
+#define OSSwapBigToHostInt16(x) __builtin_bswap16((uint16_t)(x))
+#define OSSwapHostToBigInt16(x) __builtin_bswap16((uint16_t)(x))
+#define OSSwapBigToHostInt32(x) __builtin_bswap32((uint32_t)(x))
+#define OSSwapHostToBigInt32(x) __builtin_bswap32((uint32_t)(x))
+#define OSSwapBigToHostInt64(x) __builtin_bswap64((uint64_t)(x))
+#define OSSwapHostToBigInt64(x) __builtin_bswap64((uint64_t)(x))
+
+#else
+#error Unknown endianess.
+#endif
+
+#endif // TARGET_OS_DRIVERKIT && !DRIVERKIT_PRIVATE
+
+#if !TARGET_OS_DRIVERKIT
+extern kern_return_t
+IOUserServerMain(const char * serverName, const char * serverTagStr, uint32_t bundleCount, const char * bundles[]);
+
+extern int
+DriverExecutableMain(int argc, char * argv[]);
+#endif // TARGET_OS_DRIVERKIT
+
+extern uint64_t IOVMPageSize;
+
+kern_return_t
+_ZN18IOMemoryDescriptor3MapEyyyyPyS0_PFiP15OSMetaClassBase5IORPCE(
+		void * md,
+		uint64_t options,
+		uint64_t address,
+		uint64_t length,
+		uint64_t alignment,
+		uint64_t * returnAddress,
+		uint64_t * returnLength,
+		void * supermethod);
+
+__END_DECLS
+
+#endif /* DRIVERKIT_IOLIB_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,232 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOMemoryDescriptor.iig */
+
+/* IOMemoryDescriptor.iig:1-38 */
+#if !__IIG
+#endif
+
+#ifndef _IOKIT_UIOMEMORYDESCRIPTOR_H
+#define _IOKIT_UIOMEMORYDESCRIPTOR_H
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+
+class IOService;
+class IOMemoryMap;
+
+
+enum{
+	kIOMemoryDirectionIn    = 0x00000001,
+	kIOMemoryDirectionOut   = 0x00000002,
+	kIOMemoryDirectionOutIn = kIOMemoryDirectionIn | kIOMemoryDirectionOut,
+	kIOMemoryDirectionInOut = kIOMemoryDirectionOutIn,
+};
+
+struct IOAddressSegment {
+	uint64_t address;
+	uint64_t length;
+};
+
+struct IOMDPrivateState {
+	uint64_t length;
+	uint64_t options;
+};
+
+/*!
+@iig implementation
+#include <DriverKit/IOService.h>
+@iig end
+*/
+
+/* class IOMemoryDescriptor IOMemoryDescriptor.iig:39-88 */
+
+#define IOMemoryDescriptor__CopyState_ID            0xa2c0861d4118ce5eULL
+#define IOMemoryDescriptor_Create_ID            0xf6b547659b5665d4ULL
+#define IOMemoryDescriptor_CreateMapping_ID            0xc5e69b0414ff6ee5ULL
+#define IOMemoryDescriptor_PrepareForDMA_ID            0xfd78519a57b70575ULL
+
+#define IOMemoryDescriptor__CopyState_Args \
+        IOMDPrivateState * state
+
+#define IOMemoryDescriptor_Create_Args \
+        uint64_t options, \
+        uint32_t segmentsCount, \
+        const IOAddressSegment * segments, \
+        IOMemoryDescriptor ** memory
+
+#define IOMemoryDescriptor_CreateMapping_Args \
+        uint64_t options, \
+        uint64_t address, \
+        uint64_t length, \
+        uint64_t alignment, \
+        IOMemoryMap ** map
+
+#define IOMemoryDescriptor_PrepareForDMA_Args \
+        uint64_t options, \
+        IOService * device, \
+        uint64_t offset, \
+        uint64_t length, \
+        uint64_t * flags, \
+        uint64_t * returnLength, \
+        uint32_t * segmentsCount, \
+        IOAddressSegment * segments
+
+#define IOMemoryDescriptor_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOMemoryDescriptor * self, const IORPC rpc);\
+\
+    kern_return_t\
+    _CopyState(\
+        IOMDPrivateState * state,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    static kern_return_t\
+    Create(\
+        uint64_t options,\
+        uint32_t segmentsCount,\
+        const IOAddressSegment * segments,\
+        IOMemoryDescriptor ** memory);\
+\
+    kern_return_t\
+    GetLength(\
+        uint64_t * returnLength);\
+\
+    kern_return_t\
+    Map(\
+        uint64_t options,\
+        uint64_t address,\
+        uint64_t length,\
+        uint64_t alignment,\
+        uint64_t * returnAddress,\
+        uint64_t * returnLength);\
+\
+    kern_return_t\
+    CreateMapping(\
+        uint64_t options,\
+        uint64_t address,\
+        uint64_t length,\
+        uint64_t alignment,\
+        IOMemoryMap ** map,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    PrepareForDMA(\
+        uint64_t options,\
+        IOService * device,\
+        uint64_t offset,\
+        uint64_t length,\
+        uint64_t * flags,\
+        uint64_t * returnLength,\
+        uint32_t * segmentsCount,\
+        IOAddressSegment * segments,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    _CopyState_Invoke(const IORPC rpc,\
+        kern_return_t (IOMemoryDescriptor::*func)(IOMemoryDescriptor__CopyState_Args));\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOMemoryDescriptor_Create_Args));\
+\
+    kern_return_t\
+    CreateMapping_Invoke(const IORPC rpc,\
+        kern_return_t (IOMemoryDescriptor::*func)(IOMemoryDescriptor_CreateMapping_Args));\
+\
+    kern_return_t\
+    PrepareForDMA_Invoke(const IORPC rpc,\
+        kern_return_t (IOMemoryDescriptor::*func)(IOMemoryDescriptor_PrepareForDMA_Args));\
+\
+
+
+#define IOMemoryDescriptor_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _CopyState_Impl(IOMemoryDescriptor__CopyState_Args);\
+\
+    static kern_return_t\
+    Create_Impl(IOMemoryDescriptor_Create_Args);\
+\
+    kern_return_t\
+    CreateMapping_Impl(IOMemoryDescriptor_CreateMapping_Args);\
+\
+    kern_return_t\
+    PrepareForDMA_Impl(IOMemoryDescriptor_PrepareForDMA_Args);\
+\
+
+
+#define IOMemoryDescriptor_VirtualMethods \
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
+extern OSMetaClass          * gIOMemoryDescriptorMetaClass;
+extern OSClassLoadInformation IOMemoryDescriptor_Class;
+
+class IOMemoryDescriptorMetaClass : public OSMetaClass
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
+class IOMemoryDescriptorInterface : public OSInterface
+{
+public:
+};
+
+struct IOMemoryDescriptor_IVars;
+struct IOMemoryDescriptor_LocalIVars;
+
+class IOMemoryDescriptor : public OSObject, public IOMemoryDescriptorInterface
+{
+    friend class IOMemoryDescriptorMetaClass;
+
+public:
+    union
+    {
+        IOMemoryDescriptor_IVars * ivars;
+        IOMemoryDescriptor_LocalIVars * lvars;
+    };
+
+    using super = OSObject;
+
+    IOMemoryDescriptor_Methods
+    IOMemoryDescriptor_VirtualMethods
+
+};
+
+
+/* IOMemoryDescriptor.iig:97- */
+
+
+#endif /* ! _IOKIT_UIOMEMORYDESCRIPTOR_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.iig	2019-05-24 20:35:01.000000000 -0400
@@ -0,0 +1,97 @@
+#if !__IIG
+#endif
+
+#ifndef _IOKIT_UIOMEMORYDESCRIPTOR_H
+#define _IOKIT_UIOMEMORYDESCRIPTOR_H
+
+#include <DriverKit/OSObject.iig>
+
+class IOService;
+class IOMemoryMap;
+
+
+enum{
+	kIOMemoryDirectionIn    = 0x00000001,
+	kIOMemoryDirectionOut   = 0x00000002,
+	kIOMemoryDirectionOutIn = kIOMemoryDirectionIn | kIOMemoryDirectionOut,
+	kIOMemoryDirectionInOut = kIOMemoryDirectionOutIn,
+};
+
+struct IOAddressSegment {
+	uint64_t address;
+	uint64_t length;
+};
+
+struct IOMDPrivateState {
+	uint64_t length;
+	uint64_t options;
+};
+
+/*!
+@iig implementation
+#include <DriverKit/IOService.h>
+@iig end
+*/
+
+class KERNEL IOMemoryDescriptor : public OSObject
+{
+public:
+
+	static kern_return_t
+	Create(
+		uint64_t options,
+		uint32_t segmentsCount,
+		const IOAddressSegment segments[32],
+		IOMemoryDescriptor ** memory);
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+	kern_return_t
+	GetLength(
+		uint64_t * returnLength) LOCALONLY;
+
+	kern_return_t
+	Map(
+		uint64_t options,
+		uint64_t address,
+		uint64_t length,
+		uint64_t alignment,
+
+		uint64_t * returnAddress,
+		uint64_t * returnLength) LOCALONLY;
+
+	virtual kern_return_t
+	CreateMapping(
+		uint64_t options,
+		uint64_t address,
+		uint64_t length,
+		uint64_t alignment,
+		IOMemoryMap ** map);
+
+	virtual kern_return_t
+	PrepareForDMA(
+		uint64_t options,
+		IOService * device,
+		uint64_t offset,
+		uint64_t length,
+
+		uint64_t * flags,
+		uint64_t * returnLength,
+		uint32_t * segmentsCount,
+		IOAddressSegment segments[32]);
+};
+
+class EXTENDS (IOMemoryDescriptor) IOMemoryDescriptorPrivate
+{
+	virtual kern_return_t
+	_CopyState(
+		IOMDPrivateState * state);
+};
+
+
+
+#endif /* ! _IOKIT_UIOMEMORYDESCRIPTOR_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,129 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOMemoryMap.iig */
+
+/* IOMemoryMap.iig:1-17 */
+#if !__IIG
+#endif
+
+#ifndef _IOKIT_UIOMEMORYMAP_H
+#define _IOKIT_UIOMEMORYMAP_H
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+
+struct IOMemoryMapPrivateState {
+	uint64_t length;
+	uint64_t options;
+	uint64_t address;
+};
+
+/* class IOMemoryMap IOMemoryMap.iig:18-32 */
+
+#define IOMemoryMap__CopyState_ID            0xfc92b3d7f2d48ec7ULL
+
+#define IOMemoryMap__CopyState_Args \
+        IOMemoryMapPrivateState * state
+
+#define IOMemoryMap_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOMemoryMap * self, const IORPC rpc);\
+\
+    kern_return_t\
+    _CopyState(\
+        IOMemoryMapPrivateState * state,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    uint64_t\
+    GetAddress(\
+);\
+\
+    uint64_t\
+    GetLength(\
+);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    _CopyState_Invoke(const IORPC rpc,\
+        kern_return_t (IOMemoryMap::*func)(IOMemoryMap__CopyState_Args));\
+\
+
+
+#define IOMemoryMap_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _CopyState_Impl(IOMemoryMap__CopyState_Args);\
+\
+
+
+#define IOMemoryMap_VirtualMethods \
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
+extern OSMetaClass          * gIOMemoryMapMetaClass;
+extern OSClassLoadInformation IOMemoryMap_Class;
+
+class IOMemoryMapMetaClass : public OSMetaClass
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
+class IOMemoryMapInterface : public OSInterface
+{
+public:
+};
+
+struct IOMemoryMap_IVars;
+struct IOMemoryMap_LocalIVars;
+
+class IOMemoryMap : public OSObject, public IOMemoryMapInterface
+{
+    friend class IOMemoryMapMetaClass;
+
+public:
+    union
+    {
+        IOMemoryMap_IVars * ivars;
+        IOMemoryMap_LocalIVars * lvars;
+    };
+
+    using super = OSObject;
+
+    IOMemoryMap_Methods
+    IOMemoryMap_VirtualMethods
+
+};
+
+
+/* IOMemoryMap.iig:41- */
+#endif /* ! _IOKIT_UIOMEMORYMAP_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.iig	2019-05-24 20:35:01.000000000 -0400
@@ -0,0 +1,39 @@
+#if !__IIG
+#endif
+
+#ifndef _IOKIT_UIOMEMORYMAP_H
+#define _IOKIT_UIOMEMORYMAP_H
+
+#include <DriverKit/OSObject.iig>
+
+struct IOMemoryMapPrivateState {
+	uint64_t length;
+	uint64_t options;
+	uint64_t address;
+};
+
+class KERNEL IOMemoryMap : public OSObject
+{
+public:
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+	
+	uint64_t
+	GetAddress() LOCALONLY;
+
+	uint64_t
+	GetLength() LOCALONLY;
+};
+
+class EXTENDS (IOMemoryMap) IOMemoryMapPrivate
+{
+	virtual kern_return_t
+	_CopyState(
+		IOMemoryMapPrivateState * state);
+};
+
+#endif /* ! _IOKIT_UIOMEMORYMAP_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOPCIDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOPCIDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOPCIDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOPCIDevice.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,154 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOPCIDevice.iig */
+
+/* IOPCIDevice.iig:1-20 */
+#ifndef _IOKIT_UIOPCIDEVICE_H
+#define _IOKIT_UIOPCIDEVICE_H
+
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */ 
+
+enum {
+    kIOPCIMemoryApertureAccessReadDevice   = 0x00000100,
+    kIOPCIMemoryApertureAccessWriteDevice  = 0x00000200,
+    kIOPCIMemoryApertureAccessApertureMask = 0x000000FF,
+
+    kIOPCIMemoryConfigAccessReadDevice     = 0x00000300,
+    kIOPCIMemoryConfigAccessWriteDevice    = 0x00000400,
+
+    kIOPCIMemoryAccess8Bit                 = 0x00080000,
+    kIOPCIMemoryAccess16Bit                = 0x00100000,
+    kIOPCIMemoryAccess32Bit                = 0x00200000,
+    kIOPCIMemoryAccess64Bit                = 0x00400000,
+};
+
+/* class IOPCIDevice IOPCIDevice.iig:21-36 */
+
+#define IOPCIDevice_MemoryAccess_ID            0x9d3d9c1d611e2483ULL
+#define IOPCIDevice_CopyMemoryDescriptor_ID            0xc6f0a79ac2e3c858ULL
+
+#define IOPCIDevice_MemoryAccess_Args \
+        uint64_t operation, \
+        uint64_t space, \
+        uint64_t address, \
+        uint64_t data, \
+        uint64_t * returnData
+
+#define IOPCIDevice_CopyMemoryDescriptor_Args \
+        uint64_t index, \
+        IOMemoryDescriptor ** memory
+
+#define IOPCIDevice_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOPCIDevice * self, const IORPC rpc);\
+\
+    kern_return_t\
+    MemoryAccess(\
+        uint64_t operation,\
+        uint64_t space,\
+        uint64_t address,\
+        uint64_t data,\
+        uint64_t * returnData,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyMemoryDescriptor(\
+        uint64_t index,\
+        IOMemoryDescriptor ** memory,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    MemoryAccess_Invoke(const IORPC rpc,\
+        kern_return_t (IOPCIDevice::*func)(IOPCIDevice_MemoryAccess_Args));\
+\
+    kern_return_t\
+    CopyMemoryDescriptor_Invoke(const IORPC rpc,\
+        kern_return_t (IOPCIDevice::*func)(IOPCIDevice_CopyMemoryDescriptor_Args));\
+\
+
+
+#define IOPCIDevice_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    MemoryAccess_Impl(IOPCIDevice_MemoryAccess_Args);\
+\
+    kern_return_t\
+    CopyMemoryDescriptor_Impl(IOPCIDevice_CopyMemoryDescriptor_Args);\
+\
+
+
+#define IOPCIDevice_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOPCIDeviceMetaClass;
+extern OSClassLoadInformation IOPCIDevice_Class;
+
+class IOPCIDeviceMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class IOPCIDeviceInterface : public OSInterface
+{
+public:
+};
+
+struct IOPCIDevice_IVars;
+struct IOPCIDevice_LocalIVars;
+
+class IOPCIDevice : public IOService, public IOPCIDeviceInterface
+{
+#if !KERNEL
+    friend class IOPCIDeviceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOPCIDevice_IVars * ivars;
+        IOPCIDevice_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOService;
+
+#if !KERNEL
+    IOPCIDevice_Methods
+    IOPCIDevice_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOPCIDevice.iig:38- */
+#endif /* ! _IOKIT_UIOPCIDEVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOPCIDevice.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOPCIDevice.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOPCIDevice.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOPCIDevice.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,39 @@
+#ifndef _IOKIT_UIOPCIDEVICE_H
+#define _IOKIT_UIOPCIDEVICE_H
+
+#include <DriverKit/IOService.iig>
+#include <DriverKit/IOMemoryDescriptor.iig>
+
+enum {
+    kIOPCIMemoryApertureAccessReadDevice   = 0x00000100,
+    kIOPCIMemoryApertureAccessWriteDevice  = 0x00000200,
+    kIOPCIMemoryApertureAccessApertureMask = 0x000000FF,
+
+    kIOPCIMemoryConfigAccessReadDevice     = 0x00000300,
+    kIOPCIMemoryConfigAccessWriteDevice    = 0x00000400,
+
+    kIOPCIMemoryAccess8Bit                 = 0x00080000,
+    kIOPCIMemoryAccess16Bit                = 0x00100000,
+    kIOPCIMemoryAccess32Bit                = 0x00200000,
+    kIOPCIMemoryAccess64Bit                = 0x00400000,
+};
+
+class KERNEL IOPCIDevice : public IOService
+{
+public:
+    virtual kern_return_t
+    MemoryAccess(
+        uint64_t operation,
+        uint64_t space,
+        uint64_t address,
+        uint64_t data,
+
+        uint64_t * returnData);
+
+    virtual kern_return_t
+    CopyMemoryDescriptor(
+        uint64_t index,
+        IOMemoryDescriptor ** memory);
+};
+
+#endif /* ! _IOKIT_UIOPCIDEVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IORPC.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IORPC.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IORPC.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IORPC.h	2019-05-24 20:54:47.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOReturn.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOReturn.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOReturn.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOReturn.h	2019-05-24 20:54:49.000000000 -0400
@@ -0,0 +1,155 @@
+/*
+ * Copyright (c) 1998-2002 Apple Computer, Inc. All rights reserved.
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
+ * HISTORY
+ */
+
+/*
+ * Core IOReturn values. Others may be family defined.
+ */
+
+#ifndef __IOKIT_IORETURN_H
+#define __IOKIT_IORETURN_H
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+
+#include <mach/error.h>
+
+
+typedef kern_return_t           IOReturn;
+
+#ifndef sys_iokit
+#define sys_iokit                         err_system(0x38)
+#endif /* sys_iokit */
+#define sub_iokit_common                  err_sub(0)
+#define sub_iokit_usb                     err_sub(1)
+#define sub_iokit_firewire                err_sub(2)
+#define sub_iokit_block_storage           err_sub(4)
+#define sub_iokit_graphics                err_sub(5)
+#define sub_iokit_networking              err_sub(6)
+#define sub_iokit_bluetooth               err_sub(8)
+#define sub_iokit_pmu                     err_sub(9)
+#define sub_iokit_acpi                    err_sub(10)
+#define sub_iokit_smbus                   err_sub(11)
+#define sub_iokit_ahci                    err_sub(12)
+#define sub_iokit_powermanagement         err_sub(13)
+#define sub_iokit_hidsystem               err_sub(14)
+#define sub_iokit_scsi                    err_sub(16)
+#define sub_iokit_usbaudio                err_sub(17)
+#define sub_iokit_wirelesscharging        err_sub(18)
+//#define sub_iokit_pccard                err_sub(21)
+#define sub_iokit_thunderbolt             err_sub(29)
+#define sub_iokit_graphics_acceleration   err_sub(30)
+#define sub_iokit_keystore                err_sub(31)
+#define sub_iokit_apfs                    err_sub(33)
+#define sub_iokit_platform                err_sub(0x2A)
+#define sub_iokit_audio_video             err_sub(0x45)
+#define sub_iokit_cec                     err_sub(0x46)
+#define sub_iokit_baseband                err_sub(0x80)
+#define sub_iokit_HDA                     err_sub(0xFE)
+#define sub_iokit_hsic                    err_sub(0x147)
+#define sub_iokit_sdio                    err_sub(0x174)
+#define sub_iokit_wlan                    err_sub(0x208)
+#define sub_iokit_appleembeddedsleepwakehandler  err_sub(0x209)
+#define sub_iokit_appleppm                err_sub(0x20A)
+
+#define sub_iokit_vendor_specific         err_sub(-2)
+#define sub_iokit_reserved                err_sub(-1)
+
+#define iokit_common_err(return )          (sys_iokit|sub_iokit_common|return)
+#define iokit_family_err(sub, return )      (sys_iokit|sub|return)
+#define iokit_vendor_specific_err(return ) (sys_iokit|sub_iokit_vendor_specific|return)
+
+#define kIOReturnSuccess         KERN_SUCCESS            // OK
+#define kIOReturnError           iokit_common_err(0x2bc) // general error
+#define kIOReturnNoMemory        iokit_common_err(0x2bd) // can't allocate memory
+#define kIOReturnNoResources     iokit_common_err(0x2be) // resource shortage
+#define kIOReturnIPCError        iokit_common_err(0x2bf) // error during IPC
+#define kIOReturnNoDevice        iokit_common_err(0x2c0) // no such device
+#define kIOReturnNotPrivileged   iokit_common_err(0x2c1) // privilege violation
+#define kIOReturnBadArgument     iokit_common_err(0x2c2) // invalid argument
+#define kIOReturnLockedRead      iokit_common_err(0x2c3) // device read locked
+#define kIOReturnLockedWrite     iokit_common_err(0x2c4) // device write locked
+#define kIOReturnExclusiveAccess iokit_common_err(0x2c5) // exclusive access and
+                                                         //   device already open
+#define kIOReturnBadMessageID    iokit_common_err(0x2c6) // sent/received messages
+                                                         //   had different msg_id
+#define kIOReturnUnsupported     iokit_common_err(0x2c7) // unsupported function
+#define kIOReturnVMError         iokit_common_err(0x2c8) // misc. VM failure
+#define kIOReturnInternalError   iokit_common_err(0x2c9) // internal error
+#define kIOReturnIOError         iokit_common_err(0x2ca) // General I/O error
+//#define kIOReturn???Error      iokit_common_err(0x2cb) // ???
+#define kIOReturnCannotLock      iokit_common_err(0x2cc) // can't acquire lock
+#define kIOReturnNotOpen         iokit_common_err(0x2cd) // device not open
+#define kIOReturnNotReadable     iokit_common_err(0x2ce) // read not supported
+#define kIOReturnNotWritable     iokit_common_err(0x2cf) // write not supported
+#define kIOReturnNotAligned      iokit_common_err(0x2d0) // alignment error
+#define kIOReturnBadMedia        iokit_common_err(0x2d1) // Media Error
+#define kIOReturnStillOpen       iokit_common_err(0x2d2) // device(s) still open
+#define kIOReturnRLDError        iokit_common_err(0x2d3) // rld failure
+#define kIOReturnDMAError        iokit_common_err(0x2d4) // DMA failure
+#define kIOReturnBusy            iokit_common_err(0x2d5) // Device Busy
+#define kIOReturnTimeout         iokit_common_err(0x2d6) // I/O Timeout
+#define kIOReturnOffline         iokit_common_err(0x2d7) // device offline
+#define kIOReturnNotReady        iokit_common_err(0x2d8) // not ready
+#define kIOReturnNotAttached     iokit_common_err(0x2d9) // device not attached
+#define kIOReturnNoChannels      iokit_common_err(0x2da) // no DMA channels left
+#define kIOReturnNoSpace         iokit_common_err(0x2db) // no space for data
+//#define kIOReturn???Error      iokit_common_err(0x2dc) // ???
+#define kIOReturnPortExists      iokit_common_err(0x2dd) // port already exists
+#define kIOReturnCannotWire      iokit_common_err(0x2de) // can't wire down
+                                                         //   physical memory
+#define kIOReturnNoInterrupt     iokit_common_err(0x2df) // no interrupt attached
+#define kIOReturnNoFrames        iokit_common_err(0x2e0) // no DMA frames enqueued
+#define kIOReturnMessageTooLarge iokit_common_err(0x2e1) // oversized msg received
+                                                         //   on interrupt port
+#define kIOReturnNotPermitted    iokit_common_err(0x2e2) // not permitted
+#define kIOReturnNoPower         iokit_common_err(0x2e3) // no power to device
+#define kIOReturnNoMedia         iokit_common_err(0x2e4) // media not present
+#define kIOReturnUnformattedMedia iokit_common_err(0x2e5)// media not formatted
+#define kIOReturnUnsupportedMode iokit_common_err(0x2e6) // no such mode
+#define kIOReturnUnderrun        iokit_common_err(0x2e7) // data underrun
+#define kIOReturnOverrun         iokit_common_err(0x2e8) // data overrun
+#define kIOReturnDeviceError     iokit_common_err(0x2e9) // the device is not working properly!
+#define kIOReturnNoCompletion    iokit_common_err(0x2ea) // a completion routine is required
+#define kIOReturnAborted         iokit_common_err(0x2eb) // operation aborted
+#define kIOReturnNoBandwidth     iokit_common_err(0x2ec) // bus bandwidth would be exceeded
+#define kIOReturnNotResponding   iokit_common_err(0x2ed) // device not responding
+#define kIOReturnIsoTooOld       iokit_common_err(0x2ee) // isochronous I/O request for distant past!
+#define kIOReturnIsoTooNew       iokit_common_err(0x2ef) // isochronous I/O request for distant future
+#define kIOReturnNotFound        iokit_common_err(0x2f0) // data was not found
+#define kIOReturnInvalid         iokit_common_err(0x1)   // should never be seen
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* ! __IOKIT_IORETURN_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h	2019-05-24 20:36:45.000000000 -0400
@@ -0,0 +1,285 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOService.iig */
+
+/* IOService.iig:1-23 */
+#if !__IIG
+#endif
+
+#ifndef _IOKIT_UIOSERVICE_H
+#define _IOKIT_UIOSERVICE_H
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+
+class IOMemoryDescriptor;
+class IOBufferMemoryDescriptor;
+
+class OSDictionary;
+typedef OSDictionary * OSDictionaryPtr;
+
+/*!
+@iig implementation
+#include <DriverKit/IOBufferMemoryDescriptor.h>
+@iig end
+*/
+
+/* class IOService IOService.iig:24-69 */
+
+#define IOService__CopyProperties_ID            0xcc1ef14b3f8e4a96ULL
+#define IOService__SetProperties_ID            0xcbf7f6d6ac0ac588ULL
+#define IOService_GetRegistryEntryID_ID            0x8a6f522f3894a0d7ULL
+#define IOService_Start_ID            0xab6f76dde6d693f2ULL
+#define IOService_Stop_ID            0x98e715041c459fa5ULL
+#define IOService_RegisterService_ID            0xe9722c2bb1347c28ULL
+#define IOService_SetProperties_ID            0xd8a753ea156f9162ULL
+#define IOService_CopyProperties_ID            0x833ec8f92f8b5362ULL
+#define IOService_SetPowerState_ID            0xd200fde7d57ecca6ULL
+#define IOService_ChangePowerState_ID            0xdb75cfc3395484a0ULL
+
+#define IOService__CopyProperties_Args \
+        IOBufferMemoryDescriptor ** serialization
+
+#define IOService__SetProperties_Args \
+        IOMemoryDescriptor * serialization
+
+#define IOService_GetRegistryEntryID_Args \
+        uint64_t * registryEntryID
+
+#define IOService_Start_Args \
+        IOService * provider
+
+#define IOService_Stop_Args \
+        IOService * provider
+
+#define IOService_RegisterService_Args \
+
+
+#define IOService_SetDispatchQueue_Args \
+        const char * name, \
+        IODispatchQueue * queue
+
+#define IOService_CopyDispatchQueue_Args \
+        const char * name, \
+        IODispatchQueue ** queue
+
+#define IOService_SetProperties_Args \
+        OSObjectPtr properties
+
+#define IOService_CopyProperties_Args \
+        OSDictionaryPtr * properties
+
+#define IOService_SetPowerState_Args \
+        uint32_t powerState
+
+#define IOService_ChangePowerState_Args \
+        uint32_t powerState
+
+#define IOService_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOService * self, const IORPC rpc);\
+\
+    kern_return_t\
+    _CopyProperties(\
+        IOBufferMemoryDescriptor ** serialization,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    _SetProperties(\
+        IOMemoryDescriptor * serialization,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetRegistryEntryID(\
+        uint64_t * registryEntryID,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    Start(\
+        IOService * provider,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    Stop(\
+        IOService * provider,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    RegisterService(\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetProperties(\
+        OSObjectPtr properties,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyProperties(\
+        OSDictionaryPtr * properties,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetPowerState(\
+        uint32_t powerState,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    ChangePowerState(\
+        uint32_t powerState,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    GetRegistryEntryID_Impl(IOService_GetRegistryEntryID_Args);\
+\
+    kern_return_t\
+    Start_Impl(IOService_Start_Args);\
+\
+    kern_return_t\
+    Stop_Impl(IOService_Stop_Args);\
+\
+    kern_return_t\
+    SetDispatchQueue_Impl(OSObject_SetDispatchQueue_Args);\
+\
+    kern_return_t\
+    SetProperties_Impl(IOService_SetProperties_Args);\
+\
+    kern_return_t\
+    CopyProperties_Impl(IOService_CopyProperties_Args);\
+\
+    kern_return_t\
+    SetPowerState_Impl(IOService_SetPowerState_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    _CopyProperties_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService__CopyProperties_Args));\
+\
+    kern_return_t\
+    _SetProperties_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService__SetProperties_Args));\
+\
+    kern_return_t\
+    GetRegistryEntryID_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService_GetRegistryEntryID_Args));\
+\
+    kern_return_t\
+    Start_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService_Start_Args));\
+\
+    kern_return_t\
+    Stop_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService_Stop_Args));\
+\
+    kern_return_t\
+    RegisterService_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService_RegisterService_Args));\
+\
+    kern_return_t\
+    SetProperties_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService_SetProperties_Args));\
+\
+    kern_return_t\
+    CopyProperties_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService_CopyProperties_Args));\
+\
+    kern_return_t\
+    SetPowerState_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService_SetPowerState_Args));\
+\
+    kern_return_t\
+    ChangePowerState_Invoke(const IORPC rpc,\
+        kern_return_t (IOService::*func)(IOService_ChangePowerState_Args));\
+\
+
+
+#define IOService_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _CopyProperties_Impl(IOService__CopyProperties_Args);\
+\
+    kern_return_t\
+    _SetProperties_Impl(IOService__SetProperties_Args);\
+\
+    kern_return_t\
+    RegisterService_Impl(IOService_RegisterService_Args);\
+\
+    kern_return_t\
+    CopyDispatchQueue_Impl(OSObject_CopyDispatchQueue_Args);\
+\
+    kern_return_t\
+    ChangePowerState_Impl(IOService_ChangePowerState_Args);\
+\
+
+
+#define IOService_VirtualMethods \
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
+extern OSMetaClass          * gIOServiceMetaClass;
+extern OSClassLoadInformation IOService_Class;
+
+class IOServiceMetaClass : public OSMetaClass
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
+class IOServiceInterface : public OSInterface
+{
+public:
+};
+
+struct IOService_IVars;
+struct IOService_LocalIVars;
+
+class IOService : public OSObject, public IOServiceInterface
+{
+    friend class IOServiceMetaClass;
+
+public:
+    union
+    {
+        IOService_IVars * ivars;
+        IOService_LocalIVars * lvars;
+    };
+
+    using super = OSObject;
+
+    IOService_Methods
+    IOService_VirtualMethods
+
+};
+
+
+/* IOService.iig:83- */
+
+#endif /* ! _IOKIT_UIOSERVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.iig	2019-05-24 20:35:01.000000000 -0400
@@ -0,0 +1,82 @@
+#if !__IIG
+#endif
+
+#ifndef _IOKIT_UIOSERVICE_H
+#define _IOKIT_UIOSERVICE_H
+
+#include <DriverKit/OSObject.iig>
+
+class IOMemoryDescriptor;
+class IOBufferMemoryDescriptor;
+
+class OSDictionary;
+typedef OSDictionary * OSDictionaryPtr;
+
+/*!
+@iig implementation
+#include <DriverKit/IOBufferMemoryDescriptor.h>
+@iig end
+*/
+
+class KERNEL IOService : public OSObject
+{
+public:
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+	virtual kern_return_t
+	GetRegistryEntryID(uint64_t * registryEntryID) LOCAL;
+
+	virtual kern_return_t
+	Start(IOService * provider) LOCAL;
+
+	virtual kern_return_t
+	Stop(IOService * provider) LOCAL;
+
+	virtual kern_return_t
+	RegisterService();
+
+	virtual kern_return_t
+	SetDispatchQueue(
+		const IODispatchQueueName name,
+		IODispatchQueue         * queue) override LOCAL;
+
+	virtual kern_return_t
+	CopyDispatchQueue(
+		const IODispatchQueueName name,
+		IODispatchQueue        ** queue) override;
+
+	virtual kern_return_t
+	SetProperties(
+		OSObjectPtr properties) LOCAL;
+
+	virtual kern_return_t
+	CopyProperties(
+		OSDictionaryPtr * properties) LOCAL;
+
+	virtual kern_return_t
+	SetPowerState(
+		uint32_t powerState) LOCAL;
+
+	virtual kern_return_t
+	ChangePowerState(
+		uint32_t powerState);
+};
+
+class EXTENDS (IOService) IOServicePrivate
+{
+public:
+	virtual kern_return_t
+	_SetProperties(
+		IOMemoryDescriptor * serialization);
+
+	virtual kern_return_t
+	_CopyProperties(
+		IOBufferMemoryDescriptor ** serialization);
+};
+
+
+#endif /* ! _IOKIT_UIOSERVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h	2019-05-24 20:37:44.000000000 -0400
@@ -0,0 +1,235 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOTimerDispatchSource.iig */
+
+/* IOTimerDispatchSource.iig:1-41 */
+#ifndef _IOKIT_UIOTIMERDISPATCHSOURCE_H
+#define _IOKIT_UIOTIMERDISPATCHSOURCE_H
+
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */ 
+
+/*!
+ * @enum Clock type to pass in IOTimerDispatchSource::WakeAtTime() `options`
+ * @discussion Determines how `deadline` and `leeway` arguments are interpreted.
+ *
+ * @constant kIOTimerClockUptimeRaw
+ * Type of a clock value from clock_gettime_nsec_np(CLOCK_UPTIME_RAW).
+ * Equivalent to a value from mach_absolute_time() but in nanoseconds.
+ *
+ * @constant kIOTimerClockMonotonicRaw
+ * Type of a clock value from clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW).
+ * Equivalent to a value from mach_continuous_time() but in nanoseconds.
+ *
+ * @constant kIOTimerClockRealTime
+ * @constant kIOTimerClockWallTime
+ * Type of a clock value from clock_gettime_nsec_np(CLOCK_REALTIME).
+ * Equivalent to a value from gettimeofday() but in nanoseconds.
+ *
+ * @constant kIOTimerClockMachAbsoluteTime
+ * Type of a clock value from mach_absolute_time() in tick units.
+ * Prefer to use equivalent clock_gettime_nsec_np(CLOCK_UPTIME_RAW) in
+ * nanoseconds.
+ *
+ * @constant kIOTimerClockMachContinuousTime
+ * Type of a clock value from mach_continuous_time() in tick units.
+ * Prefer to use equivalent clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW) in
+ * nanoseconds.
+ */
+enum {
+	kIOTimerClockUptimeRaw = 0x88ull,
+	kIOTimerClockMonotonicRaw = 0x84ull,
+	kIOTimerClockRealTime = 0x80ull,
+	kIOTimerClockWallTime = 0x80ull,
+	kIOTimerClockMachAbsoluteTime = 0xC8ull,
+	kIOTimerClockMachContinuousTime = 0xC4ull,
+};
+
+/* class IOTimerDispatchSource IOTimerDispatchSource.iig:42-79 */
+
+#define IOTimerDispatchSource_Create_ID            0x5703101ba090eaf0ULL
+#define IOTimerDispatchSource_SetHandler_ID            0x487f4f13f1a0a074ULL
+#define IOTimerDispatchSource_WakeAtTime_ID            0x1da868f27d5d7d37ULL
+#define IOTimerDispatchSource_TimerOccurred_ID            0x0f4ab1c3cbb5ae47ULL
+
+#define IOTimerDispatchSource_Create_Args \
+        IODispatchQueue * queue, \
+        IOTimerDispatchSource ** source
+
+#define IOTimerDispatchSource_SetHandler_Args \
+        OSAction * action
+
+#define IOTimerDispatchSource_SetEnable_Args \
+        bool enable
+
+#define IOTimerDispatchSource_Cancel_Args \
+        IODispatchSourceCancelHandler handler
+
+#define IOTimerDispatchSource_CheckForWork_Args \
+        const IORPC rpc, \
+        bool synchronous
+
+#define IOTimerDispatchSource_WakeAtTime_Args \
+        uint64_t options, \
+        uint64_t deadline, \
+        uint64_t leeway
+
+#define IOTimerDispatchSource_TimerOccurred_Args \
+        OSAction * action, \
+        uint64_t time
+
+#define IOTimerDispatchSource_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOTimerDispatchSource * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        IODispatchQueue * queue,\
+        IOTimerDispatchSource ** source);\
+\
+    kern_return_t\
+    SetHandler(\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    WakeAtTime(\
+        uint64_t options,\
+        uint64_t deadline,\
+        uint64_t leeway,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    TimerOccurred(\
+        IORPC rpc,\
+        OSAction * action,\
+        uint64_t time,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IOTimerDispatchSource_Create_Args);\
+\
+    kern_return_t\
+    SetHandler_Impl(IOTimerDispatchSource_SetHandler_Args);\
+\
+    kern_return_t\
+    SetEnable_Impl(IODispatchSource_SetEnable_Args);\
+\
+    kern_return_t\
+    Cancel_Impl(IODispatchSource_Cancel_Args);\
+\
+    kern_return_t\
+    CheckForWork_Impl(IODispatchSource_CheckForWork_Args);\
+\
+    kern_return_t\
+    WakeAtTime_Impl(IOTimerDispatchSource_WakeAtTime_Args);\
+\
+    void\
+    TimerOccurred_Impl(IOTimerDispatchSource_TimerOccurred_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOTimerDispatchSource_Create_Args));\
+\
+    kern_return_t\
+    SetHandler_Invoke(const IORPC rpc,\
+        kern_return_t (IOTimerDispatchSource::*func)(IOTimerDispatchSource_SetHandler_Args));\
+\
+    kern_return_t\
+    WakeAtTime_Invoke(const IORPC rpc,\
+        kern_return_t (IOTimerDispatchSource::*func)(IOTimerDispatchSource_WakeAtTime_Args));\
+\
+    kern_return_t\
+    TimerOccurred_Invoke(const IORPC rpc,\
+        void (IOTimerDispatchSource::*func)(IOTimerDispatchSource_TimerOccurred_Args));\
+\
+
+
+#define IOTimerDispatchSource_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define IOTimerDispatchSource_VirtualMethods \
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
+#if !KERNEL
+
+extern OSMetaClass          * gIOTimerDispatchSourceMetaClass;
+extern OSClassLoadInformation IOTimerDispatchSource_Class;
+
+class IOTimerDispatchSourceMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+#endif /* !KERNEL */
+
+class IOTimerDispatchSourceInterface : public OSInterface
+{
+public:
+};
+
+struct IOTimerDispatchSource_IVars;
+struct IOTimerDispatchSource_LocalIVars;
+
+class IOTimerDispatchSource : public IODispatchSource, public IOTimerDispatchSourceInterface
+{
+#if KERNEL
+    OSDeclareDefaultStructorsWithDispatch(IOTimerDispatchSource);
+#endif /* KERNEL */
+
+#if !KERNEL
+    friend class IOTimerDispatchSourceMetaClass;
+#endif /* !KERNEL */
+
+public:
+    union
+    {
+        IOTimerDispatchSource_IVars * ivars;
+        IOTimerDispatchSource_LocalIVars * lvars;
+    };
+#if !KERNEL
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(IOTimerDispatchSource); };
+#endif /* KERNEL */
+
+    using super = IODispatchSource;
+
+#if !KERNEL
+    IOTimerDispatchSource_Methods
+#endif /* !KERNEL */
+
+    IOTimerDispatchSource_VirtualMethods
+};
+/* IOTimerDispatchSource.iig:81- */
+
+#endif /* ! _IOKIT_UIOTIMERDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,83 @@
+#ifndef _IOKIT_UIOTIMERDISPATCHSOURCE_H
+#define _IOKIT_UIOTIMERDISPATCHSOURCE_H
+
+#include <DriverKit/IODispatchQueue.iig>
+
+/*!
+ * @enum Clock type to pass in IOTimerDispatchSource::WakeAtTime() `options`
+ * @discussion Determines how `deadline` and `leeway` arguments are interpreted.
+ *
+ * @constant kIOTimerClockUptimeRaw
+ * Type of a clock value from clock_gettime_nsec_np(CLOCK_UPTIME_RAW).
+ * Equivalent to a value from mach_absolute_time() but in nanoseconds.
+ *
+ * @constant kIOTimerClockMonotonicRaw
+ * Type of a clock value from clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW).
+ * Equivalent to a value from mach_continuous_time() but in nanoseconds.
+ *
+ * @constant kIOTimerClockRealTime
+ * @constant kIOTimerClockWallTime
+ * Type of a clock value from clock_gettime_nsec_np(CLOCK_REALTIME).
+ * Equivalent to a value from gettimeofday() but in nanoseconds.
+ *
+ * @constant kIOTimerClockMachAbsoluteTime
+ * Type of a clock value from mach_absolute_time() in tick units.
+ * Prefer to use equivalent clock_gettime_nsec_np(CLOCK_UPTIME_RAW) in
+ * nanoseconds.
+ *
+ * @constant kIOTimerClockMachContinuousTime
+ * Type of a clock value from mach_continuous_time() in tick units.
+ * Prefer to use equivalent clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW) in
+ * nanoseconds.
+ */
+enum {
+	kIOTimerClockUptimeRaw = 0x88ull,
+	kIOTimerClockMonotonicRaw = 0x84ull,
+	kIOTimerClockRealTime = 0x80ull,
+	kIOTimerClockWallTime = 0x80ull,
+	kIOTimerClockMachAbsoluteTime = 0xC8ull,
+	kIOTimerClockMachContinuousTime = 0xC4ull,
+};
+
+class NATIVE LOCAL IOTimerDispatchSource : public IODispatchSource
+{
+public:
+
+	static kern_return_t
+	Create(
+		IODispatchQueue * queue,
+		IOTimerDispatchSource ** source);
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+	virtual kern_return_t
+	    SetHandler(
+		OSAction * action TYPE(TimerOccurred));
+
+	virtual kern_return_t
+	SetEnable(bool enable) override;
+
+	virtual kern_return_t
+	Cancel(IODispatchSourceCancelHandler handler) override;
+
+	virtual kern_return_t
+	CheckForWork(bool synchronous) override;
+
+	virtual kern_return_t
+	WakeAtTime(
+		uint64_t options,
+		uint64_t deadline,
+		uint64_t leeway);
+
+	virtual void
+	TimerOccurred(
+		OSAction      * action TARGET,
+		uint64_t        time) REPLY LOCAL;
+};
+
+
+#endif /* ! _IOKIT_UIOTIMERDISPATCHSOURCE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,242 @@
+/*
+ * Copyright (c) 1998-2012 Apple Computer, Inc. All rights reserved.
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
+#ifndef __IOKIT_IOTYPES_H
+#define __IOKIT_IOTYPES_H
+
+
+#ifndef IOKIT
+#define IOKIT 1
+#endif /* !IOKIT */
+
+#include <mach/message.h>
+#include <mach/vm_types.h>
+
+#include <IOKit/IOReturn.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#ifndef NULL
+#if defined (__cplusplus)
+#define NULL    0
+#else
+#define NULL ((void *)0)
+#endif
+#endif
+
+/*
+ * Simple data types.
+ */
+#include <stdbool.h>
+#include <libkern/OSTypes.h>
+
+
+typedef UInt32          IOOptionBits;
+typedef SInt32          IOFixed;
+typedef UInt32          IOVersion;
+typedef UInt32          IOItemCount;
+typedef UInt32          IOCacheMode;
+
+typedef UInt32          IOByteCount32;
+typedef UInt64          IOByteCount64;
+
+typedef UInt32  IOPhysicalAddress32;
+typedef UInt64  IOPhysicalAddress64;
+typedef UInt32  IOPhysicalLength32;
+typedef UInt64  IOPhysicalLength64;
+
+#if !defined(__arm__) && !defined(__i386__)
+typedef mach_vm_address_t       IOVirtualAddress;
+#else
+typedef vm_address_t            IOVirtualAddress;
+#endif
+
+#if !defined(__arm__) && !defined(__i386__) && !(defined(__x86_64__) && !defined(KERNEL)) && !(defined(__arm64__) && !defined(__LP64__))
+typedef IOByteCount64           IOByteCount;
+#else
+typedef IOByteCount32           IOByteCount;
+#endif
+
+typedef IOVirtualAddress    IOLogicalAddress;
+
+#if !defined(__arm__) && !defined(__i386__) && !(defined(__x86_64__) && !defined(KERNEL))
+
+typedef IOPhysicalAddress64      IOPhysicalAddress;
+typedef IOPhysicalLength64       IOPhysicalLength;
+#define IOPhysical32( hi, lo )          ((UInt64) lo + ((UInt64)(hi) << 32))
+#define IOPhysSize      64
+
+#else
+
+typedef IOPhysicalAddress32      IOPhysicalAddress;
+typedef IOPhysicalLength32       IOPhysicalLength;
+#define IOPhysical32( hi, lo )          (lo)
+#define IOPhysSize      32
+
+#endif
+
+
+typedef struct{
+	IOPhysicalAddress   address;
+	IOByteCount         length;
+} IOPhysicalRange;
+
+typedef struct{
+	IOVirtualAddress    address;
+	IOByteCount         length;
+} IOVirtualRange;
+
+#if !defined(__arm__) && !defined(__i386__)
+typedef IOVirtualRange  IOAddressRange;
+#else
+typedef struct{
+	mach_vm_address_t   address;
+	mach_vm_size_t      length;
+} IOAddressRange;
+#endif
+
+/*
+ * Map between #defined or enum'd constants and text description.
+ */
+typedef struct {
+	int value;
+	const char *name;
+} IONamedValue;
+
+
+/*
+ * Memory alignment -- specified as a power of two.
+ */
+typedef unsigned int    IOAlignment;
+
+#define IO_NULL_VM_TASK         ((vm_task_t)0)
+
+
+/*
+ * Pull in machine specific stuff.
+ */
+
+//#include <IOKit/machine/IOTypes.h>
+
+#ifndef MACH_KERNEL
+
+#ifndef __IOKIT_PORTS_DEFINED__
+#define __IOKIT_PORTS_DEFINED__
+typedef mach_port_t     io_object_t;
+#endif /* __IOKIT_PORTS_DEFINED__ */
+
+#include <device/device_types.h>
+
+typedef io_object_t     io_connect_t;
+typedef io_object_t     io_enumerator_t;
+typedef io_object_t     io_iterator_t;
+typedef io_object_t     io_registry_entry_t;
+typedef io_object_t     io_service_t;
+typedef io_object_t     uext_object_t;
+
+#define IO_OBJECT_NULL  ((io_object_t) 0)
+
+#endif /* MACH_KERNEL */
+
+// IOConnectMapMemory memoryTypes
+enum {
+	kIODefaultMemoryType        = 0
+};
+
+enum {
+	kIODefaultCache             = 0,
+	kIOInhibitCache             = 1,
+	kIOWriteThruCache           = 2,
+	kIOCopybackCache            = 3,
+	kIOWriteCombineCache        = 4,
+	kIOCopybackInnerCache       = 5,
+	kIOPostedWrite              = 6,
+	kIORealTimeCache            = 7,
+	kIOPostedReordered          = 8,
+};
+
+// IOMemory mapping options
+enum {
+	kIOMapAnywhere              = 0x00000001,
+
+	kIOMapCacheMask             = 0x00000f00,
+	kIOMapCacheShift            = 8,
+	kIOMapDefaultCache          = kIODefaultCache       << kIOMapCacheShift,
+	kIOMapInhibitCache          = kIOInhibitCache       << kIOMapCacheShift,
+	kIOMapWriteThruCache        = kIOWriteThruCache     << kIOMapCacheShift,
+	kIOMapCopybackCache         = kIOCopybackCache      << kIOMapCacheShift,
+	kIOMapWriteCombineCache     = kIOWriteCombineCache  << kIOMapCacheShift,
+	kIOMapCopybackInnerCache    = kIOCopybackInnerCache << kIOMapCacheShift,
+	kIOMapPostedWrite           = kIOPostedWrite        << kIOMapCacheShift,
+	kIOMapRealTimeCache         = kIORealTimeCache      << kIOMapCacheShift,
+	kIOMapPostedReordered       = kIOPostedReordered    << kIOMapCacheShift,
+
+	kIOMapUserOptionsMask       = 0x00000fff,
+
+	kIOMapReadOnly              = 0x00001000,
+
+	kIOMapStatic                = 0x01000000,
+	kIOMapReference             = 0x02000000,
+	kIOMapUnique                = 0x04000000,
+	kIOMapPrefault              = 0x10000000,
+	kIOMapOverwrite     = 0x20000000
+};
+
+/*! @enum Scale Factors
+ *   @discussion Used when a scale_factor parameter is required to define a unit of time.
+ *   @constant kNanosecondScale Scale factor for nanosecond based times.
+ *   @constant kMicrosecondScale Scale factor for microsecond based times.
+ *   @constant kMillisecondScale Scale factor for millisecond based times.
+ *   @constant kTickScale Scale factor for the standard (100Hz) tick.
+ *   @constant kSecondScale Scale factor for second based times. */
+
+enum {
+	kNanosecondScale  = 1,
+	kMicrosecondScale = 1000,
+	kMillisecondScale = 1000 * 1000,
+	kSecondScale      = 1000 * 1000 * 1000,
+	kTickScale        = (kSecondScale / 100)
+};
+
+enum {
+	kIOConnectMethodVarOutputSize = -3
+};
+
+/* compatibility types */
+
+
+typedef unsigned int IODeviceNumber;
+
+
+#ifdef __cplusplus
+}
+#endif
+
+
+#endif /* ! __IOKIT_IOTYPES_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,141 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUserServer.iig */
+
+/* IOUserServer.iig:1-14 */
+#ifndef _IOKIT_UIOUSERSERVER_H
+#define _IOKIT_UIOUSERSERVER_H
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+
+
+/*!
+@iig implementation
+#include <IOKit/IOUserServer.h>
+@iig end
+*/
+
+/* class IOUserServer IOUserServer.iig:15-32 */
+
+#define IOUserServer_Create_ID            0xc1dbaee5e75e22b9ULL
+#define IOUserServer_LoadModule_ID            0xd96f074a91a53982ULL
+
+#define IOUserServer_Create_Args \
+        const char * name, \
+        uint64_t tag, \
+        uint64_t options, \
+        IOUserServer ** server
+
+#define IOUserServer_LoadModule_Args \
+        const char * path
+
+#define IOUserServer_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserServer * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        const char * name,\
+        uint64_t tag,\
+        uint64_t options,\
+        IOUserServer ** server);\
+\
+    kern_return_t\
+    LoadModule(\
+        const char * path,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    LoadModule_Impl(IOUserServer_LoadModule_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOUserServer_Create_Args));\
+\
+    kern_return_t\
+    LoadModule_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserServer::*func)(IOUserServer_LoadModule_Args));\
+\
+
+
+#define IOUserServer_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IOUserServer_Create_Args);\
+\
+
+
+#define IOUserServer_VirtualMethods \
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
+extern OSMetaClass          * gIOUserServerMetaClass;
+extern OSClassLoadInformation IOUserServer_Class;
+
+class IOUserServerMetaClass : public OSMetaClass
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
+class IOUserServerInterface : public OSInterface
+{
+public:
+};
+
+struct IOUserServer_IVars;
+struct IOUserServer_LocalIVars;
+
+class IOUserServer : public IOService, public IOUserServerInterface
+{
+    friend class IOUserServerMetaClass;
+
+public:
+    union
+    {
+        IOUserServer_IVars * ivars;
+        IOUserServer_LocalIVars * lvars;
+    };
+
+    using super = IOService;
+
+    IOUserServer_Methods
+    IOUserServer_VirtualMethods
+
+};
+
+/* IOUserServer.iig:34- */
+#endif /* ! _IOKIT_UIOUSERSERVER_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.iig	2019-05-24 20:35:01.000000000 -0400
@@ -0,0 +1,35 @@
+#ifndef _IOKIT_UIOUSERSERVER_H
+#define _IOKIT_UIOUSERSERVER_H
+
+#include <DriverKit/OSObject.iig>
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+
+
+/*!
+@iig implementation
+#include <IOKit/IOUserServer.h>
+@iig end
+*/
+
+class KERNEL IOUserServer : public IOService
+{
+public:
+	static kern_return_t
+	Create(
+		const char      name[64],
+		uint64_t        tag,
+		uint64_t        options,
+		IOUserServer ** server);
+
+	virtual bool
+	init() override;
+
+	virtual void
+	free() override;
+
+	virtual kern_return_t
+	LoadModule(const char path[1024]) LOCAL;
+};
+
+#endif /* ! _IOKIT_UIOUSERSERVER_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,128 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSAction.iig */
+
+/* OSAction.iig:1-7 */
+#ifndef _IOKIT_OSACTION_H
+#define _IOKIT_OSACTION_H
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+
+typedef void (^OSActionCancelHandler)(void);
+
+/* class OSAction OSAction.iig:8-26 */
+
+#define OSAction_Create_ID            0xaa1fc3ce85ce5497ULL
+
+#define OSAction_Create_Args \
+        OSObject * target, \
+        uint64_t targetmsgid, \
+        uint64_t msgid, \
+        size_t referenceSize, \
+        OSAction ** action
+
+#define OSAction_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        OSObject * target,\
+        uint64_t targetmsgid,\
+        uint64_t msgid,\
+        size_t referenceSize,\
+        OSAction ** action);\
+\
+    void *\
+    GetReference(\
+);\
+\
+    kern_return_t\
+    Cancel(\
+        OSActionCancelHandler handler);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Call(OSAction_Create_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(OSAction_Create_Args));\
+\
+
+
+#define OSAction_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(OSAction_Create_Args);\
+\
+
+
+#define OSAction_VirtualMethods \
+\
+public:\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+
+
+
+extern OSMetaClass          * gOSActionMetaClass;
+extern OSClassLoadInformation OSAction_Class;
+
+class OSActionMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+
+class OSActionInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IVars;
+struct OSAction_LocalIVars;
+
+class OSAction : public OSObject, public OSActionInterface
+{
+
+    friend class OSActionMetaClass;
+
+public:
+    union
+    {
+        OSAction_IVars * ivars;
+        OSAction_LocalIVars * lvars;
+    };
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction); };
+
+    using super = OSObject;
+
+    OSAction_Methods
+
+    OSAction_VirtualMethods
+};
+/* OSAction.iig:28- */
+#endif /* ! _IOKIT_OSACTION_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig	2019-05-24 20:35:01.000000000 -0400
@@ -0,0 +1,29 @@
+#ifndef _IOKIT_OSACTION_H
+#define _IOKIT_OSACTION_H
+
+#include <DriverKit/OSObject.iig>
+
+typedef void (^OSActionCancelHandler)(void);
+
+class NATIVE KERNEL OSAction : public OSObject
+{
+public:
+	static kern_return_t
+	Create(
+		OSObject      * target,
+		uint64_t        targetmsgid,
+		uint64_t        msgid,
+		size_t          referenceSize,
+		OSAction     ** action) LOCAL;
+
+	virtual void
+	free() override;
+
+	void *
+	GetReference() LOCALONLY;
+
+	kern_return_t
+	Cancel(OSActionCancelHandler handler) LOCALONLY;
+};
+
+#endif /* ! _IOKIT_OSACTION_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,174 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSArray.iig */
+
+/* OSArray.iig:1-8 */
+#ifndef _IOKIT_OSARRAY_H
+#define _IOKIT_OSARRAY_H
+
+#include <DriverKit/OSCollection.h>  /* .iig include */ 
+
+class OSArray;
+typedef OSArray * OSArrayPtr;
+
+/* class OSArray OSArray.iig:9-82 */
+
+
+#define OSArray_Methods \
+\
+public:\
+\
+    static OSArrayPtr\
+    withCapacity(\
+        uint32_t capacity);\
+\
+    static OSArrayPtr\
+    withObjects(\
+        const OSObject ** values,\
+        uint32_t count,\
+        uint32_t capacity);\
+\
+    static OSArrayPtr\
+    withArray(\
+        const OSArray * array,\
+        uint32_t capacity);\
+\
+    bool\
+    setObject(\
+        const OSMetaClassBase * anObject);\
+\
+    bool\
+    setObject(\
+        uint32_t index,\
+        const OSMetaClassBase * anObject);\
+\
+    bool\
+    merge(\
+        const OSArray * otherArray);\
+\
+    void\
+    replaceObject(\
+        uint32_t index,\
+        const OSMetaClassBase * anObject);\
+\
+    void\
+    removeObject(\
+        uint32_t index);\
+\
+    bool\
+    isEqualTo(\
+        const OSArray * anArray) const;\
+\
+    OSObject *\
+    getObject(\
+        uint32_t index) const;\
+\
+    OSObject *\
+    getLastObject(\
+) const;\
+\
+    uint32_t\
+    getNextIndexOfObject(\
+        const OSMetaClassBase * anObject,\
+        uint32_t index) const;\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define OSArray_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSArray_VirtualMethods \
+\
+public:\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint32_t\
+    getCount(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint32_t\
+    getCapacity(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint32_t\
+    ensureCapacity(\
+        uint32_t newCapacity) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    flushCollection(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    iterateObjects(\
+        OSCollectionIterateObjectsBlock block) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    isEqualTo(\
+        const OSMetaClassBase * anObject) const APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSArrayMetaClass;
+extern OSClassLoadInformation OSArray_Class;
+
+class OSArrayMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class OSArrayInterface : public OSInterface
+{
+public:
+};
+
+struct OSArray_IVars;
+struct OSArray_LocalIVars;
+
+class OSArray : public OSCollection, public OSArrayInterface
+{
+#if !KERNEL
+    friend class OSArrayMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        OSArray_IVars * ivars;
+        OSArray_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSCollection;
+
+#if !KERNEL
+    OSArray_Methods
+    OSArray_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* OSArray.iig:84- */
+#endif /* ! _IOKIT_OSARRAY_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,85 @@
+#ifndef _IOKIT_OSARRAY_H
+#define _IOKIT_OSARRAY_H
+
+#include <DriverKit/OSCollection.iig>
+
+class OSArray;
+typedef OSArray * OSArrayPtr;
+
+class LOCALONLY OSArray : public OSCollection
+{
+public:
+
+	// OSObject
+
+	virtual void
+	free() override;
+
+	// OSCollection
+
+	virtual uint32_t
+	getCount() const override;
+
+	virtual uint32_t
+	getCapacity() const override;
+
+	virtual uint32_t
+	ensureCapacity(uint32_t newCapacity) override;
+
+	virtual void
+	flushCollection() override;
+
+	bool
+	iterateObjects(OSCollectionIterateObjectsBlock block) const override;
+
+	// OSArray
+
+	static OSArrayPtr withCapacity(uint32_t capacity);
+
+	static OSArrayPtr withObjects(
+		const OSObject ** values,
+		uint32_t     count,
+		uint32_t     capacity);
+
+	static OSArrayPtr withArray(
+		const OSArray * array,
+		uint32_t    capacity);
+
+	bool
+	setObject(const OSMetaClassBase * anObject);
+
+	bool
+	setObject(
+		uint32_t            index,
+		const OSMetaClassBase * anObject);
+
+	bool
+	merge(const OSArray * otherArray);
+
+	void
+	replaceObject(
+		uint32_t            index,
+		const OSMetaClassBase * anObject);
+
+	void
+	removeObject(uint32_t index);
+
+	bool
+	isEqualTo(const OSArray * anArray) const;
+
+	bool
+	isEqualTo(const OSMetaClassBase * anObject) const override;
+
+	OSObject *
+	getObject(uint32_t index) const;
+
+	OSObject *
+	getLastObject() const;
+
+	uint32_t
+	getNextIndexOfObject(
+		const OSMetaClassBase * anObject,
+		uint32_t            index) const;
+};
+
+#endif /* ! _IOKIT_OSARRAY_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h	2019-05-24 20:35:54.000000000 -0400
@@ -0,0 +1,107 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSBoolean.iig */
+
+/* OSBoolean.iig:1-11 */
+#ifndef _IOKIT_OSBOOLEAN_H
+#define _IOKIT_OSBOOLEAN_H
+
+#include <DriverKit/OSCollection.h>  /* .iig include */ 
+
+class OSBoolean;
+typedef OSBoolean * OSBooleanPtr;
+
+extern OSBooleanPtr kOSBooleanTrue;
+extern OSBooleanPtr kOSBooleanFalse;
+
+/* class OSBoolean OSBoolean.iig:12-26 */
+
+
+#define OSBoolean_Methods \
+\
+public:\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define OSBoolean_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSBoolean_VirtualMethods \
+\
+public:\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    retain(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    release(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSBooleanMetaClass;
+extern OSClassLoadInformation OSBoolean_Class;
+
+class OSBooleanMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class OSBooleanInterface : public OSInterface
+{
+public:
+};
+
+struct OSBoolean_IVars;
+struct OSBoolean_LocalIVars;
+
+class OSBoolean : public OSContainer, public OSBooleanInterface
+{
+#if !KERNEL
+    friend class OSBooleanMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        OSBoolean_IVars * ivars;
+        OSBoolean_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSContainer;
+
+#if !KERNEL
+    OSBoolean_Methods
+    OSBoolean_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* OSBoolean.iig:28- */
+#endif /* ! _IOKIT_OSBOOLEAN_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,29 @@
+#ifndef _IOKIT_OSBOOLEAN_H
+#define _IOKIT_OSBOOLEAN_H
+
+#include <DriverKit/OSCollection.iig>
+
+class OSBoolean;
+typedef OSBoolean * OSBooleanPtr;
+
+extern OSBooleanPtr kOSBooleanTrue;
+extern OSBooleanPtr kOSBooleanFalse;
+
+class LOCALONLY OSBoolean : public OSContainer
+{
+public:
+	// OSObject
+
+    virtual void
+    free() override;
+
+    virtual void
+    retain() const override;
+
+    virtual void
+    release() const override;
+
+	// OSBoolean
+};
+
+#endif /* ! _IOKIT_OSBOOLEAN_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,130 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSCollection.iig */
+
+/* OSCollection.iig:1-15 */
+#ifndef _IOKIT_OSCOLLECTION_H
+#define _IOKIT_OSCOLLECTION_H
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+#include <DriverKit/OSContainer.h>  /* .iig include */ 
+
+
+class OSCollection;
+typedef OSCollection * OSCollectionPtr;
+
+class OSDictionary;
+
+typedef bool (^OSCollectionIterateObjectsBlock)(OSObject * object);
+typedef bool (*OSCollectionIterateObjectsCallback)(void * refcon, OSObject * object);
+
+/* class OSCollection OSCollection.iig:16-39 */
+
+
+#define OSCollection_Methods \
+\
+public:\
+\
+    bool\
+    iterateObjects(\
+        void * refcon,\
+        OSCollectionIterateObjectsCallback callback) const;\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define OSCollection_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSCollection_VirtualMethods \
+\
+public:\
+\
+    virtual bool\
+    iterateObjects(\
+        OSCollectionIterateObjectsBlock block) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual OSCollectionPtr\
+    copyCollection(\
+        OSDictionary * cycleDict) const APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSCollectionMetaClass;
+extern OSClassLoadInformation OSCollection_Class;
+
+class OSCollectionMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class OSCollectionInterface : public OSInterface
+{
+public:
+    virtual uint32_t
+    getCount() const = 0;
+
+    virtual uint32_t
+    getCapacity() const = 0;
+
+    virtual uint32_t
+    ensureCapacity(uint32_t newCapacity) = 0;
+
+    virtual void
+    flushCollection() = 0;
+
+    virtual bool
+    iterateObjects(OSCollectionIterateObjectsBlock block) const = 0;
+
+    virtual OSCollectionPtr
+    copyCollection(OSDictionary * cycleDict) const = 0;
+
+};
+
+struct OSCollection_IVars;
+struct OSCollection_LocalIVars;
+
+class OSCollection : public OSContainer, public OSCollectionInterface
+{
+#if !KERNEL
+    friend class OSCollectionMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        OSCollection_IVars * ivars;
+        OSCollection_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSContainer;
+
+#if !KERNEL
+    OSCollection_Methods
+    OSCollection_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* OSCollection.iig:41- */
+#endif /* ! _IOKIT_OSCOLLECTION_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,42 @@
+#ifndef _IOKIT_OSCOLLECTION_H
+#define _IOKIT_OSCOLLECTION_H
+
+#include <DriverKit/OSObject.iig>
+#include <DriverKit/OSContainer.iig>
+
+
+class OSCollection;
+typedef OSCollection * OSCollectionPtr;
+
+class OSDictionary;
+
+typedef bool (^OSCollectionIterateObjectsBlock)(OSObject * object);
+typedef bool (*OSCollectionIterateObjectsCallback)(void * refcon, OSObject * object);
+
+class LOCALONLY OSCollection : public OSContainer
+{
+public:
+
+	virtual uint32_t
+	getCount() const = 0;
+
+	virtual uint32_t
+	getCapacity() const = 0;
+
+	virtual uint32_t
+	ensureCapacity(uint32_t newCapacity) = 0;
+
+	virtual void
+	flushCollection() = 0;
+
+	virtual bool
+	iterateObjects(OSCollectionIterateObjectsBlock block) const;
+
+	virtual
+	OSCollectionPtr copyCollection(OSDictionary * cycleDict) const;
+
+	bool
+	iterateObjects(void * refcon, OSCollectionIterateObjectsCallback callback) const;
+};
+
+#endif /* ! _IOKIT_OSCOLLECTION_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollections.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollections.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollections.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollections.h	2019-05-24 20:37:44.000000000 -0400
@@ -0,0 +1,293 @@
+#include <stdint.h>
+#include <stdlib.h>
+#include <sys/cdefs.h>
+
+#include <DriverKit/OSCollection.h>
+#include <DriverKit/OSContainer.h>
+#include <DriverKit/OSSerialization.h>
+#include <DriverKit/OSDictionary.h>
+#include <DriverKit/OSArray.h>
+#include <DriverKit/OSDictionary.h>
+#include <DriverKit/OSString.h>
+#include <DriverKit/OSData.h>
+#include <DriverKit/OSNumber.h>
+#include <DriverKit/OSBoolean.h>
+
+#ifndef DRIVERKIT_OSCOLLECTIONS_H
+#define DRIVERKIT_OSCOLLECTIONS_H
+
+__BEGIN_DECLS
+
+#ifdef __cplusplus
+class OSObject;
+#else
+typedef struct OSObject OSObject;
+#endif
+
+typedef OSObject * OSObjectPtr;
+
+typedef uint64_t OSCollectionType;
+
+enum 
+{
+     kOSCollectionTypeDictionary    = 1,
+     kOSCollectionTypeArray         = 2,
+     kOSCollectionTypeSet           = 3,
+     kOSCollectionTypeNumber        = 4,
+     kOSCollectionTypeSymbol        = 8,
+     kOSCollectionTypeString        = 9,
+     kOSCollectionTypeData          = 10,
+     kOSCollectionTypeBoolean       = 11,
+     kOSCollectionTypeSerialization = 13,
+};
+
+const char *
+OSCollectionTypeName(OSCollectionType t);
+
+OSCollectionType
+OSCollectionTypeID(OSObjectPtr obj);
+
+void
+OSObjectRetain(OSObjectPtr container);
+
+void
+OSObjectRelease(OSObjectPtr container);
+
+#define OSObjectSafeReleaseNULL(ptr)                 \
+    do {                                                \
+        if ((ptr)) {                                    \
+            OSObjectRelease(ptr);                    \
+            (ptr) = NULL;                               \
+        }                                               \
+    } while (0)                                         \
+
+
+void
+OSCollectionsInitialize();
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+/*
+ * DRIVERKIT_ macros below can be used to describe the ownership semantics
+ * of functions handling subclasses of OSObject.
+ * The attributes propagate with inheritance, but can be overriden.
+ * New versions of the Clang Static Analyzer can use this knowledge to
+ * check the code for leaks or uses-after-free.
+ */
+
+/*
+ * By default, methods returning OSObjects are assumed to have the following
+ * owneship semantics:
+ *   - Functions and methods that have "Get" in their name are assumed to be getters.
+ *  They return at "+0" and the caller is not responsible for releasing the
+ *  returned object.
+ *
+ *  - All other methods are assumed to return at "+1", and the caller is
+ *  responsible for releasing the returned object.
+ *
+ *  The semantics implied by the naming convention described above can be
+ *  overriden using either DRIVERKIT_RETURNS_RETAINED or DRIVERKIT_RETURNS_NOT_RETAINED
+ *  attribute applied to a function.
+ *  In the former case, it stipulates that the function is returning at "+1",
+ *  and in the latter case "+0".
+ *
+ *  DRIVERKIT_RETURNS_RETAINED and DRIVERKIT_RETURNS_NOT_RETAINED attributes
+ *  can be also applied to out parameters, in which case they specify
+ *  that an out parameter is written into at +1 or +0 respectively.
+ *  Behavior of out parameters of non-void functions can be additionally
+ *  customized via annotations that explain how a function returns a retained
+ *  or a non-retained value through its out-parameter depending on its
+ *  return value: DRIVERKIT_RETURNS_RETAINED_ON_ZERO and
+ *  DRIVERKIT_RETURNS_RETAINED_ON_NONZERO.
+ */
+#if __has_attribute(os_returns_retained)
+#define DRIVERKIT_RETURNS_RETAINED __attribute__((os_returns_retained))
+#else
+#define DRIVERKIT_RETURNS_RETAINED
+#endif
+#if __has_attribute(os_returns_not_retained)
+#define DRIVERKIT_RETURNS_NOT_RETAINED __attribute__((os_returns_not_retained))
+#else
+#define DRIVERKIT_RETURNS_NOT_RETAINED
+#endif
+
+/*
+ * DRIVERKIT_CONSUMED attribute can be applied to parameters.
+ * It specifies that this function call would consume the reference to the
+ * annotated parameter.
+ */
+#if __has_attribute(os_consumed)
+#define DRIVERKIT_CONSUMED __attribute__((os_consumed))
+#else
+#define DRIVERKIT_CONSUMED
+#endif
+
+/*
+ * DRIVERKIT_CONSUMES_THIS attribute can be applied to C++ methods.
+ * It specifies that this method call consumes a reference to "this" (e.g.
+ * by storing a reference to "this" in a passed parameter).
+ */
+#if __has_attribute(os_consumes_this)
+#define DRIVERKIT_CONSUMES_THIS __attribute__((os_consumes_this))
+#else
+#define DRIVERKIT_CONSUMES_THIS
+#endif
+
+/*
+ * DRIVERKIT_RETURNS_RETAINED_ON_ZERO is an attribute applicable to out
+ * parameters.
+ * It specifies that an out parameter at +1 is written into an argument iff
+ * the function returns a zero return value.
+ */
+#if __has_attribute(os_returns_retained_on_zero)
+#define DRIVERKIT_RETURNS_RETAINED_ON_ZERO __attribute__((os_returns_retained_on_zero))
+#else
+#define DRIVERKIT_RETURNS_RETAINED_ON_ZERO
+#endif
+
+/*
+ * DRIVERKIT_RETURNS_RETAINED_ON_NON_ZERO is an attribute applicable to out
+ * parameters.
+ * It specifies that an out parameter at +1 is written into an argument iff
+ * the function returns a non-zero return value.
+ */
+#if __has_attribute(os_returns_retained_on_non_zero)
+#define DRIVERKIT_RETURNS_RETAINED_ON_NONZERO __attribute__((os_returns_retained_on_non_zero))
+#else
+#define DRIVERKIT_RETURNS_RETAINED_ON_NONZERO
+#endif
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+const char *
+OSStringGetStringPtr(OSStringPtr obj);
+
+size_t
+OSStringGetLength(OSStringPtr string);
+
+OSStringPtr
+OSStringCreate(const char * cstring, size_t length);
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+size_t
+OSDataGetLength(OSDataPtr obj);
+
+const void *
+OSDataGetBytesPtr(OSDataPtr obj, size_t offset, size_t length);
+
+size_t
+OSDataGetBytes(OSDataPtr obj, void * buffer, size_t offset, size_t length);
+
+OSDataPtr
+OSDataCreate(const void * bytes, size_t length);
+
+bool
+OSDataAppendBytes(OSDataPtr data, const void * bytes, size_t length);
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+uint64_t
+OSNumberGetUInt64Value(OSNumberPtr obj);
+
+OSNumberPtr
+OSNumberCreateWithUInt64Value(uint64_t value);
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+// return true to terminate the iteration
+typedef bool (^OSDictionaryApplier)(const char * key, OSObjectPtr value);
+
+OSDictionaryPtr
+OSDictionaryCreate(void);
+
+uint32_t
+OSDictionaryGetCount(OSDictionaryPtr obj);
+
+bool
+OSDictionaryApply(OSDictionaryPtr obj, OSDictionaryApplier applier);
+
+bool
+OSDictionarySetValue(OSDictionaryPtr obj, const char * key, OSObjectPtr value);
+
+OSObjectPtr
+OSDictionaryGetValue(OSDictionaryPtr obj, const char * key);
+
+const char *
+OSDictionaryGetStringValue(OSDictionaryPtr obj, const char * key);
+
+uint64_t
+OSDictionaryGetUInt64Value(OSDictionaryPtr obj, const char * key);
+
+void
+OSDictionarySetStringValue(OSDictionaryPtr obj, const char * key, const char * value);
+void
+OSDictionarySetUInt64Value(OSDictionaryPtr obj, const char * key, uint64_t value);
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+// return true to terminate the iteration
+typedef bool (^OSArrayApplier)(OSObjectPtr value);
+
+enum
+{
+     kOSArrayAppend = ((size_t)(-1))
+};
+
+OSArrayPtr
+OSArrayCreate(void);
+
+uint32_t
+OSArrayGetCount(OSArrayPtr obj);
+
+bool
+OSArrayApply(OSArrayPtr obj, OSArrayApplier applier);
+
+bool
+OSArraySetValue(OSArrayPtr obj, size_t index, OSObjectPtr value);
+
+void
+OSArrayReplaceValue(OSArrayPtr obj, size_t index, OSObjectPtr value);
+
+bool
+OSArrayAppendValue(OSArrayPtr obj, OSObjectPtr value);
+
+OSObjectPtr
+OSArrayGetValue(OSArrayPtr obj, size_t index);
+
+const char *
+OSArrayGetStringValue(OSArrayPtr obj, size_t index);
+
+void
+OSArraySetStringValue(OSArrayPtr obj, size_t index, const char * value);
+
+uint64_t
+OSArrayGetUInt64Value(OSArrayPtr obj, size_t index);
+
+void
+OSArraySetUInt64Value(OSArrayPtr obj, size_t index, uint64_t value);
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+OSObjectPtr
+OSCreateObjectFromSerialization(OSSerializationPtr serial);
+
+OSSerializationPtr
+OSCreateSerializationFromObject(OSObjectPtr obj);
+
+OSSerializationPtr
+OSCreateSerializationFromBytes(const void * bytes, size_t length, OSSerializationFreeBufferHandler freeBuffer);
+
+const void *
+OSSerializationGetBytes(OSSerializationPtr serial, size_t * length);
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+void
+OSObjectLog(OSObjectPtr obj);
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+__END_DECLS
+
+#endif /* DRIVERKIT_OSCOLLECTIONS_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,93 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSContainer.iig */
+
+/* OSContainer.iig:1-9 */
+#ifndef _IOKIT_OSCONTAINER_H
+#define _IOKIT_OSCONTAINER_H
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+
+
+class OSContainer;
+typedef OSContainer * OSContainerPtr;
+
+/* class OSContainer OSContainer.iig:10-11 */
+
+
+#define OSContainer_Methods \
+\
+public:\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define OSContainer_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSContainer_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSContainerMetaClass;
+extern OSClassLoadInformation OSContainer_Class;
+
+class OSContainerMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class OSContainerInterface : public OSInterface
+{
+public:
+};
+
+struct OSContainer_IVars;
+struct OSContainer_LocalIVars;
+
+class OSContainer : public OSObject, public OSContainerInterface
+{
+#if !KERNEL
+    friend class OSContainerMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        OSContainer_IVars * ivars;
+        OSContainer_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSObject;
+
+#if !KERNEL
+    OSContainer_Methods
+    OSContainer_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* OSContainer.iig:13- */
+#endif /* ! _IOKIT_OSCONTAINER_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,14 @@
+#ifndef _IOKIT_OSCONTAINER_H
+#define _IOKIT_OSCONTAINER_H
+
+#include <DriverKit/OSObject.iig>
+
+
+class OSContainer;
+typedef OSContainer * OSContainerPtr;
+
+class LOCALONLY OSContainer : public OSObject
+{
+};
+
+#endif /* ! _IOKIT_OSCONTAINER_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,164 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSData.iig */
+
+/* OSData.iig:1-9 */
+#ifndef _IOKIT_OSDATA_H
+#define _IOKIT_OSDATA_H
+
+#include <DriverKit/OSContainer.h>  /* .iig include */ 
+
+class OSData;
+typedef OSData * OSDataPtr;
+class OSString;
+
+/* class OSData OSData.iig:10-76 */
+
+
+#define OSData_Methods \
+\
+public:\
+\
+    static OSDataPtr\
+    withCapacity(\
+        uint32_t capacity);\
+\
+    static OSDataPtr\
+    withBytes(\
+        const void * bytes,\
+        size_t numBytes);\
+\
+    static OSDataPtr\
+    withBytesNoCopy(\
+        void * bytes,\
+        size_t numBytes);\
+\
+    static OSDataPtr\
+    withData(\
+        const OSData * inData);\
+\
+    static OSDataPtr\
+    withData(\
+        const OSData * inData,\
+        size_t start,\
+        size_t numBytes);\
+\
+    size_t\
+    getLength(\
+) const;\
+\
+    size_t\
+    getCapacity(\
+) const;\
+\
+    bool\
+    appendBytes(\
+        const void * bytes,\
+        size_t numBytes);\
+\
+    bool\
+    appendBytes(\
+        const OSData * aDataObj);\
+\
+    const void *\
+    getBytesNoCopy(\
+) const;\
+\
+    const void *\
+    getBytesNoCopy(\
+        size_t start,\
+        size_t numBytes) const;\
+\
+    bool\
+    isEqualTo(\
+        const OSData * aDataObj) const;\
+\
+    bool\
+    isEqualTo(\
+        const OSString * aString) const;\
+\
+    bool\
+    isEqualTo(\
+        const void * bytes,\
+        size_t numBytes) const;\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define OSData_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSData_VirtualMethods \
+\
+public:\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    isEqualTo(\
+        const OSMetaClassBase * anObject) const APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSDataMetaClass;
+extern OSClassLoadInformation OSData_Class;
+
+class OSDataMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class OSDataInterface : public OSInterface
+{
+public:
+};
+
+struct OSData_IVars;
+struct OSData_LocalIVars;
+
+class OSData : public OSContainer, public OSDataInterface
+{
+#if !KERNEL
+    friend class OSDataMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        OSData_IVars * ivars;
+        OSData_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSContainer;
+
+#if !KERNEL
+    OSData_Methods
+    OSData_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* OSData.iig:78- */
+#endif /* ! _IOKIT_OSDATA_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,79 @@
+#ifndef _IOKIT_OSDATA_H
+#define _IOKIT_OSDATA_H
+
+#include <DriverKit/OSContainer.iig>
+
+class OSData;
+typedef OSData * OSDataPtr;
+class OSString;
+
+class LOCALONLY OSData : public OSContainer
+{
+public:
+
+	// OSObject
+
+	virtual void
+	free() override;
+
+	virtual
+	bool isEqualTo(const OSMetaClassBase * anObject) const override;
+
+	// OSData
+
+	static OSDataPtr
+	withCapacity(uint32_t capacity);
+
+	static OSDataPtr
+	withBytes(
+		const void   * bytes,
+		size_t         numBytes);
+
+	static OSDataPtr
+	withBytesNoCopy(
+		void         * bytes,
+		size_t         numBytes);
+
+	static OSDataPtr
+	withData(const OSData * inData);
+
+	static OSDataPtr
+	withData(
+		const OSData * inData,
+		size_t         start,
+		size_t         numBytes);
+
+	size_t
+	getLength() const;
+
+	size_t
+	getCapacity() const;
+
+	bool
+	appendBytes(
+		const void   * bytes,
+		size_t         numBytes);
+
+	bool
+	appendBytes(const OSData * aDataObj);
+	
+	const void *
+	getBytesNoCopy() const;
+
+	const void *
+	getBytesNoCopy(
+		size_t start,
+		size_t numBytes) const;
+
+	bool
+	isEqualTo(const OSData * aDataObj) const;
+
+	bool isEqualTo(const OSString * aString) const;
+
+    bool isEqualTo(
+		const void   * bytes,
+		size_t         numBytes) const;
+
+};
+
+#endif /* ! _IOKIT_OSDATA_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,189 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSDictionary.iig */
+
+/* OSDictionary.iig:1-13 */
+#ifndef _IOKIT_OSDICTIONARY_H
+#define _IOKIT_OSDICTIONARY_H
+
+#include <DriverKit/OSCollection.h>  /* .iig include */ 
+
+class OSDictionary;
+typedef OSDictionary * OSDictionaryPtr;
+
+class OSString;
+
+typedef bool (^OSDictionaryIterateObjectsBlock)(OSObject * key, OSObject * value);
+typedef bool (*OSDictionaryIterateObjectsCallback)(void * refcon, OSObject * key, OSObject * value);
+
+/* class OSDictionary OSDictionary.iig:14-91 */
+
+
+#define OSDictionary_Methods \
+\
+public:\
+\
+    static OSDictionaryPtr\
+    withCapacity(\
+        uint32_t capacity);\
+\
+    static OSDictionaryPtr\
+    withObjects(\
+        const OSObject ** values,\
+        const OSObject ** keys,\
+        uint32_t count,\
+        uint32_t capacity);\
+\
+    static OSDictionaryPtr\
+    withDictionary(\
+        const OSDictionary * dict,\
+        uint32_t capacity);\
+\
+    bool\
+    setObject(\
+        const OSObject * aKey,\
+        const OSMetaClassBase * anObject);\
+\
+    bool\
+    setObject(\
+        const char * aKey,\
+        const OSMetaClassBase * anObject);\
+\
+    void\
+    removeObject(\
+        const OSObject * aKey);\
+\
+    void\
+    removeObject(\
+        const char * aKey);\
+\
+    bool\
+    merge(\
+        const OSDictionary * aDictionary);\
+\
+    OSObject *\
+    getObject(\
+        const OSObject * aKey) const;\
+\
+    OSObject *\
+    getObject(\
+        const char * aKey) const;\
+\
+    bool\
+    isEqualTo(\
+        const OSDictionary * aDictionary,\
+        const OSCollection * keys) const;\
+\
+    bool\
+    isEqualTo(\
+        const OSDictionary * aDictionary) const;\
+\
+    bool\
+    iterateObjects(\
+        void * refcon,\
+        OSDictionaryIterateObjectsCallback callback) const;\
+\
+    bool\
+    iterateObjects(\
+        OSDictionaryIterateObjectsBlock block) const;\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define OSDictionary_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSDictionary_VirtualMethods \
+\
+public:\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint32_t\
+    getCount(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint32_t\
+    getCapacity(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint32_t\
+    ensureCapacity(\
+        uint32_t newCapacity) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    flushCollection(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    iterateObjects(\
+        OSCollectionIterateObjectsBlock block) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    isEqualTo(\
+        const OSMetaClassBase * anObject) const APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSDictionaryMetaClass;
+extern OSClassLoadInformation OSDictionary_Class;
+
+class OSDictionaryMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class OSDictionaryInterface : public OSInterface
+{
+public:
+};
+
+struct OSDictionary_IVars;
+struct OSDictionary_LocalIVars;
+
+class OSDictionary : public OSCollection, public OSDictionaryInterface
+{
+#if !KERNEL
+    friend class OSDictionaryMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        OSDictionary_IVars * ivars;
+        OSDictionary_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSCollection;
+
+#if !KERNEL
+    OSDictionary_Methods
+    OSDictionary_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* OSDictionary.iig:93- */
+#endif /* ! _IOKIT_OSDICTIONARY_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,94 @@
+#ifndef _IOKIT_OSDICTIONARY_H
+#define _IOKIT_OSDICTIONARY_H
+
+#include <DriverKit/OSCollection.iig>
+
+class OSDictionary;
+typedef OSDictionary * OSDictionaryPtr;
+
+class OSString;
+
+typedef bool (^OSDictionaryIterateObjectsBlock)(OSObject * key, OSObject * value);
+typedef bool (*OSDictionaryIterateObjectsCallback)(void * refcon, OSObject * key, OSObject * value);
+
+class LOCALONLY OSDictionary : public OSCollection
+{
+public:
+
+	// OSObject
+
+	virtual void
+	free() override;
+
+	// OSCollection
+
+	virtual uint32_t
+	getCount() const override;
+
+	virtual uint32_t
+	getCapacity() const override;
+	virtual uint32_t
+	ensureCapacity(uint32_t newCapacity) override;
+
+	virtual void
+	flushCollection() override;
+
+	bool
+	iterateObjects(OSCollectionIterateObjectsBlock block) const override;
+
+	// OSDictionary
+
+	static OSDictionaryPtr
+	withCapacity(uint32_t capacity);
+
+	static OSDictionaryPtr
+	withObjects(
+		const OSObject ** values,
+		const OSObject ** keys,
+		uint32_t     count,
+		uint32_t     capacity);
+
+	static OSDictionaryPtr
+	withDictionary(
+		const OSDictionary * dict,
+		uint32_t         capacity);
+
+	bool
+	setObject(
+		const OSObject        * aKey,
+		const OSMetaClassBase * anObject);
+
+	bool
+	setObject(
+		const char            * aKey,
+		const OSMetaClassBase * anObject);
+
+	void
+	removeObject(const OSObject * aKey);
+	void
+	removeObject(const char * aKey);
+
+	bool
+	merge(const OSDictionary * aDictionary);
+
+	OSObject *
+	getObject(const OSObject * aKey) const;
+	OSObject *
+	getObject(const char * aKey) const;
+
+	bool
+	isEqualTo(
+		const OSDictionary * aDictionary,
+		const OSCollection * keys) const;
+	bool
+	isEqualTo(const OSDictionary * aDictionary) const;
+	bool
+	isEqualTo(const OSMetaClassBase * anObject) const override;
+
+	bool
+	iterateObjects(void * refcon, OSDictionaryIterateObjectsCallback callback) const;
+	bool
+	iterateObjects(OSDictionaryIterateObjectsBlock block) const;
+};
+
+#endif /* ! _IOKIT_OSDICTIONARY_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSMetaClass.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSMetaClass.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSMetaClass.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSMetaClass.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,133 @@
+
+
+#ifndef _IOKIT_UOSMETACLASS_H
+#define _IOKIT_UOSMETACLASS_H
+
+#include <stddef.h>
+#include <DriverKit/IORPC.h>
+
+
+struct OSMetaClassBasePrivate;
+class IODispatchQueue;
+class OSMetaClass;
+class OSObject;
+
+
+struct OSClassLoadInformation
+{
+    const OSClassDescription * description;
+    uint32_t                   instanceSize;
+    uint64_t                   resv2[8];
+
+    kern_return_t (*New)(OSMetaClass * instance);
+};
+
+
+class OSMetaClassBase
+{
+public:
+    _Atomic mutable int32_t  refcount;
+    int32_t                  reserved;
+    OSMetaClass            * meta;
+
+public:
+    inline void * operator new(size_t sz, void * placed) { return (placed); }
+
+    static OSMetaClassBase *
+    safeMetaCast(const OSMetaClassBase * anObject,
+                 const OSMetaClass     * toMeta);
+
+    static OSMetaClassBase *
+    requiredMetaCast(const OSMetaClassBase * anObject,
+                     const OSMetaClass     * toMeta);
+
+    OSMetaClassBasePrivate *
+    Private() const;
+
+    bool
+    IsRemote();
+
+    const OSMetaClass *
+    GetClass();
+
+    const char *
+    GetClassName();
+
+    IODispatchQueue *
+    QueueForObject(uint64_t msgid);
+
+	//
+
+	virtual const OSMetaClass *
+	getMetaClass() const;
+
+    virtual void
+    retain() const;
+
+    virtual void
+    release() const;
+
+	virtual bool
+    isEqualTo(const OSMetaClassBase * anObject) const;
+
+    virtual kern_return_t
+    Dispatch(IORPC invoke);
+
+    kern_return_t
+    Invoke(IORPC invoke);
+};
+
+struct OSMetaClassPrivate;
+
+class OSMetaClass : public OSMetaClassBase
+{
+public:
+    OSMetaClassPrivate * metaClassPrivate;
+
+    virtual kern_return_t
+    New(OSObject * instance) = 0;
+};
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+class OSInterface
+{
+};
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+#define SUPERDISPATCH ((OSDispatchMethod) &super::_Dispatch)
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+extern kern_return_t
+OSObjectAllocate(
+    OSMetaClass * meta,
+    OSObject ** pObject);
+
+#define OSTypeID(type)     g ## type ## MetaClass
+
+#define OSTypeIDInst(inst) (inst)->GetClass()
+
+#define OSMTypeID(type)    OSTypeID(type)
+
+#define OSDynamicCast(type, inst)   \
+    (inst ? ((type *) OSMetaClassBase::safeMetaCast((inst), OSTypeID(type))) : NULL)
+
+#define OSRequiredCast(type, inst)   \
+    (inst ? ((type *) OSMetaClassBase::requiredMetaCast((inst), OSTypeID(type))) : NULL)
+
+#define OSTypeAlloc(type) \
+({ \
+    kern_return_t ret; \
+    type * inst; \
+    ret = OSObjectAllocate(OSTypeID(type), (OSObject **) &inst); \
+    if (kIOReturnSuccess != ret) inst = NULL; \
+    inst; \
+})
+
+
+
+#define APPLE_KEXT_OVERRIDE override
+
+#endif  /* _IOKIT_UOSMETACLASS_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,135 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSNumber.iig */
+
+/* OSNumber.iig:1-9 */
+#ifndef _IOKIT_OSNUMBER_H
+#define _IOKIT_OSNUMBER_H
+
+#include <DriverKit/OSContainer.h>  /* .iig include */ 
+
+class OSNumber;
+typedef OSNumber * OSNumberPtr;
+
+
+/* class OSNumber OSNumber.iig:10-50 */
+
+
+#define OSNumber_Methods \
+\
+public:\
+\
+    static OSNumberPtr\
+    withNumber(\
+        uint64_t value,\
+        size_t numberOfBits);\
+\
+    static OSNumberPtr\
+    withNumber(\
+        const char * valueString,\
+        size_t numberOfBits);\
+\
+    size_t\
+    numberOfBits(\
+) const;\
+\
+    uint8_t\
+    unsigned8BitValue(\
+) const;\
+\
+    uint16_t\
+    unsigned16BitValue(\
+) const;\
+\
+    uint32_t\
+    unsigned32BitValue(\
+) const;\
+\
+    uint64_t\
+    unsigned64BitValue(\
+) const;\
+\
+    bool\
+    isEqualTo(\
+        const OSNumber * aNumber) const;\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define OSNumber_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSNumber_VirtualMethods \
+\
+public:\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    isEqualTo(\
+        const OSMetaClassBase * anObject) const APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSNumberMetaClass;
+extern OSClassLoadInformation OSNumber_Class;
+
+class OSNumberMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class OSNumberInterface : public OSInterface
+{
+public:
+};
+
+struct OSNumber_IVars;
+struct OSNumber_LocalIVars;
+
+class OSNumber : public OSContainer, public OSNumberInterface
+{
+#if !KERNEL
+    friend class OSNumberMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        OSNumber_IVars * ivars;
+        OSNumber_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSContainer;
+
+#if !KERNEL
+    OSNumber_Methods
+    OSNumber_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* OSNumber.iig:52- */
+#endif /* ! _IOKIT_OSNUMBER_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,53 @@
+#ifndef _IOKIT_OSNUMBER_H
+#define _IOKIT_OSNUMBER_H
+
+#include <DriverKit/OSContainer.iig>
+
+class OSNumber;
+typedef OSNumber * OSNumberPtr;
+
+
+class LOCALONLY OSNumber : public OSContainer
+{
+public:
+
+	// OSObject
+
+	virtual void
+	free() override;
+
+	bool
+	isEqualTo(const OSMetaClassBase * anObject) const override;
+
+	// OSNumber
+
+	static OSNumberPtr
+	withNumber(
+		uint64_t value,
+		size_t   numberOfBits);
+
+	static OSNumberPtr
+	withNumber(
+		const char   * valueString,
+		size_t         numberOfBits);
+
+	size_t
+	numberOfBits() const;
+
+	uint8_t
+	unsigned8BitValue() const;
+
+	uint16_t
+	unsigned16BitValue() const;
+
+	uint32_t
+	unsigned32BitValue() const;
+
+	uint64_t
+	unsigned64BitValue() const;
+
+	bool
+	isEqualTo(const OSNumber * aNumber) const;
+};
+
+#endif /* ! _IOKIT_OSNUMBER_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h	2019-05-24 20:54:47.000000000 -0400
@@ -0,0 +1,208 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSObject.iig */
+
+/* OSObject.iig:1-61 */
+#if !__IIG
+#endif
+
+#ifndef _IOKIT_UOSOBJECT_H
+#define _IOKIT_UOSOBJECT_H
+
+#include <stddef.h>
+#include <stdint.h>
+#include <DriverKit/IOReturn.h>
+#if DRIVERKIT_PRIVATE
+#include <mach/port.h>
+#endif
+#if !__IIG
+#include <string.h>
+#include <DriverKit/OSMetaClass.h>
+#endif
+class OSObject;
+typedef OSObject * OSObjectPtr;
+
+#if __IIG && !__IIG_ATTRIBUTES_DEFINED__
+
+#define __IIG_ATTRIBUTES_DEFINED__	1
+
+#define KERNEL       __attribute__((annotate("kernel")))
+#define NATIVE       __attribute__((annotate("native")))
+#define LOCAL        __attribute__((annotate("local")))
+#define LOCALONLY    __attribute__((annotate("localonly")))
+#define REMOTE       __attribute__((annotate("remote")))
+
+#define LOCALHOST    __attribute__((annotate("localhost")))
+
+#define INVOKEREPLY  __attribute__((annotate("invokereply")))
+#define REPLY        __attribute__((annotate("reply")))
+
+#define PORTMAKESEND __attribute__((annotate("MACH_MSG_TYPE_MAKE_SEND")))
+#define PORTCOPYSEND __attribute__((annotate("MACH_MSG_TYPE_COPY_SEND")))
+
+#define TARGET       __attribute__((annotate("target")))
+#define TYPE(p)      __attribute__((annotate("type=" # p)))
+
+//#define ARRAY(maxcount) __attribute__((annotate(# maxcount), annotate("array")))
+#define EXTENDS(cls) __attribute__((annotate("extends=" # cls)))
+
+//#define INTERFACE    __attribute__((annotate("interface")))
+//#define IMPLEMENTS(i)   void implements(i *);
+
+#define QUEUENAME(name) __attribute__((annotate("queuename=" # name)))
+
+#endif /* __IIG */
+
+class OSMetaClass;
+class IODispatchQueue;
+typedef char IODispatchQueueName[256];
+
+
+#if __IIG
+/* OSObject.iig:76-84 */
+#endif /* __IIG */
+
+
+/*!
+@iig implementation
+#include <DriverKit/IODispatchQueue.h>
+@iig end
+*/
+
+/* class OSObject OSObject.iig:85-109 */
+
+#define OSObject_SetDispatchQueue_ID            0xe608ae8273dae1bcULL
+#define OSObject_CopyDispatchQueue_ID            0x95115b48fd29f7c9ULL
+
+#define OSObject_SetDispatchQueue_Args \
+        const char * name, \
+        IODispatchQueue * queue
+
+#define OSObject_CopyDispatchQueue_Args \
+        const char * name, \
+        IODispatchQueue ** queue
+
+#define OSObject_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSObject * self, const IORPC rpc);\
+\
+    kern_return_t\
+    SetDispatchQueue(\
+        const IODispatchQueueName name,\
+        IODispatchQueue * queue,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyDispatchQueue(\
+        const IODispatchQueueName name,\
+        IODispatchQueue ** queue,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    SetDispatchQueue_Invoke(const IORPC rpc,\
+        kern_return_t (OSObject::*func)(OSObject_SetDispatchQueue_Args));\
+\
+    kern_return_t\
+    CopyDispatchQueue_Invoke(const IORPC rpc,\
+        kern_return_t (OSObject::*func)(OSObject_CopyDispatchQueue_Args));\
+\
+
+
+#define OSObject_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSObject_VirtualMethods \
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
+    virtual void\
+    retain(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    release(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+
+
+
+extern OSMetaClass          * gOSObjectMetaClass;
+extern OSClassLoadInformation OSObject_Class;
+
+class OSObjectMetaClass : public OSMetaClass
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
+class OSObjectInterface : public OSInterface
+{
+public:
+    virtual bool
+    init() = 0;
+
+    virtual void
+    free() = 0;
+
+};
+
+struct OSObject_IVars;
+struct OSObject_LocalIVars;
+
+class OSObject : public OSMetaClassBase, public OSObjectInterface
+{
+    friend class OSObjectMetaClass;
+
+public:
+    union
+    {
+        OSObject_IVars * ivars;
+        OSObject_LocalIVars * lvars;
+    };
+
+    using super = OSMetaClassBase;
+
+    OSObject_Methods
+    OSObject_VirtualMethods
+
+};
+
+/* OSObject.iig:111- */
+#define DEFN(classname, name)                                       \
+name ## _Impl(classname ## _ ## name ## _Args)
+
+#define IMPL(classname, name)                                       \
+classname :: DEFN(classname, name)
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+#endif /* ! _IOKIT_UOSOBJECT_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.iig	2019-05-24 20:35:02.000000000 -0400
@@ -0,0 +1,115 @@
+#if !__IIG
+#endif
+
+#ifndef _IOKIT_UOSOBJECT_H
+#define _IOKIT_UOSOBJECT_H
+
+#include <stddef.h>
+#include <stdint.h>
+#include <DriverKit/IOReturn.h>
+#if DRIVERKIT_PRIVATE
+#include <mach/port.h>
+#endif
+#if !__IIG
+#include <string.h>
+#include <DriverKit/OSMetaClass.h>
+#endif
+class OSObject;
+typedef OSObject * OSObjectPtr;
+
+#if __IIG && !__IIG_ATTRIBUTES_DEFINED__
+
+#define __IIG_ATTRIBUTES_DEFINED__	1
+
+#define KERNEL       __attribute__((annotate("kernel")))
+#define NATIVE       __attribute__((annotate("native")))
+#define LOCAL        __attribute__((annotate("local")))
+#define LOCALONLY    __attribute__((annotate("localonly")))
+#define REMOTE       __attribute__((annotate("remote")))
+
+#define LOCALHOST    __attribute__((annotate("localhost")))
+
+#define INVOKEREPLY  __attribute__((annotate("invokereply")))
+#define REPLY        __attribute__((annotate("reply")))
+
+#define PORTMAKESEND __attribute__((annotate("MACH_MSG_TYPE_MAKE_SEND")))
+#define PORTCOPYSEND __attribute__((annotate("MACH_MSG_TYPE_COPY_SEND")))
+
+#define TARGET       __attribute__((annotate("target")))
+#define TYPE(p)      __attribute__((annotate("type=" # p)))
+
+//#define ARRAY(maxcount) __attribute__((annotate(# maxcount), annotate("array")))
+#define EXTENDS(cls) __attribute__((annotate("extends=" # cls)))
+
+//#define INTERFACE    __attribute__((annotate("interface")))
+//#define IMPLEMENTS(i)   void implements(i *);
+
+#define QUEUENAME(name) __attribute__((annotate("queuename=" # name)))
+
+#endif /* __IIG */
+
+class OSMetaClass;
+class IODispatchQueue;
+typedef char IODispatchQueueName[256];
+
+
+#if __IIG
+class OSMetaClassBase
+{
+	virtual const OSMetaClass *
+	getMetaClass() const LOCALONLY;
+
+    virtual void
+    retain() const LOCALONLY;
+
+    virtual void
+    release() const LOCALONLY;
+
+	virtual bool
+    isEqualTo(const OSMetaClassBase * anObject) const LOCALONLY;
+};
+#endif /* __IIG */
+
+
+/*!
+@iig implementation
+#include <DriverKit/IODispatchQueue.h>
+@iig end
+*/
+
+class OSObject : public OSMetaClassBase
+{
+public:
+
+	virtual bool
+	init() LOCALONLY;
+
+	virtual void
+	free() LOCALONLY;
+
+    virtual void
+    retain() const override;
+
+    virtual void
+    release() const override;
+
+	virtual kern_return_t
+	SetDispatchQueue(
+		const IODispatchQueueName name,
+		IODispatchQueue         * queue) KERNEL = 0;
+
+	virtual kern_return_t
+	CopyDispatchQueue(
+		const IODispatchQueueName name,
+		IODispatchQueue        ** queue) KERNEL = 0;
+};
+
+#define DEFN(classname, name)                                       \
+name ## _Impl(classname ## _ ## name ## _Args)
+
+#define IMPL(classname, name)                                       \
+classname :: DEFN(classname, name)
+
+/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
+
+#endif /* ! _IOKIT_UOSOBJECT_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h	2019-05-24 20:35:55.000000000 -0400
@@ -0,0 +1,120 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSSerialization.iig */
+
+/* OSSerialization.iig:1-10 */
+#ifndef _IOKIT_OSSERIALIZATION_H
+#define _IOKIT_OSSERIALIZATION_H
+
+#include <DriverKit/OSContainer.h>  /* .iig include */ 
+
+class OSSerialization;
+typedef OSSerialization * OSSerializationPtr;
+
+typedef void (^OSSerializationFreeBufferHandler)(const void * buffer, size_t length);
+
+/* class OSSerialization OSSerialization.iig:11-35 */
+
+
+#define OSSerialization_Methods \
+\
+public:\
+\
+    static OSSerializationPtr\
+    createFromObject(\
+        const OSObjectPtr object);\
+\
+    static OSSerializationPtr\
+    createFromBytes(\
+        const void * bytes,\
+        size_t length,\
+        OSSerializationFreeBufferHandler freeBuffer);\
+\
+    OSObjectPtr\
+    copyObject(\
+);\
+\
+    size_t\
+    getLength(\
+);\
+\
+    const void *\
+    getBytesPtr(\
+        size_t * length);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define OSSerialization_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSSerialization_VirtualMethods \
+\
+public:\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSSerializationMetaClass;
+extern OSClassLoadInformation OSSerialization_Class;
+
+class OSSerializationMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class OSSerializationInterface : public OSInterface
+{
+public:
+};
+
+struct OSSerialization_IVars;
+struct OSSerialization_LocalIVars;
+
+class OSSerialization : public OSContainer, public OSSerializationInterface
+{
+#if !KERNEL
+    friend class OSSerializationMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        OSSerialization_IVars * ivars;
+        OSSerialization_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSContainer;
+
+#if !KERNEL
+    OSSerialization_Methods
+    OSSerialization_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* OSSerialization.iig:37- */
+#endif /* ! _IOKIT_OSSERIALIZATION_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,38 @@
+#ifndef _IOKIT_OSSERIALIZATION_H
+#define _IOKIT_OSSERIALIZATION_H
+
+#include <DriverKit/OSContainer.iig>
+
+class OSSerialization;
+typedef OSSerialization * OSSerializationPtr;
+
+typedef void (^OSSerializationFreeBufferHandler)(const void * buffer, size_t length);
+
+class LOCALONLY OSSerialization : public OSContainer
+{
+public:
+
+	// OSObject
+
+	virtual void
+	free() override;
+
+	// OSSerialization
+
+	static OSSerializationPtr
+	createFromObject(const OSObjectPtr object);
+
+	static OSSerializationPtr
+	createFromBytes(const void * bytes, size_t length, OSSerializationFreeBufferHandler freeBuffer);
+
+	OSObjectPtr
+	copyObject();
+
+	size_t
+	getLength();
+
+	const void *
+	getBytesPtr(size_t * length);
+};
+
+#endif /* ! _IOKIT_OSSERIALIZATION_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h	2019-05-24 20:35:54.000000000 -0400
@@ -0,0 +1,140 @@
+/* iig(DriverKit-54.0.0.111.1) generated from OSString.iig */
+
+/* OSString.iig:1-11 */
+#ifndef _IOKIT_OSSTRING_H
+#define _IOKIT_OSSTRING_H
+
+#include <DriverKit/OSContainer.h>  /* .iig include */ 
+
+class OSString;
+typedef OSString * OSStringPtr;
+typedef OSString OSSymbol;
+
+class OSData;
+
+/* class OSString OSString.iig:12-52 */
+
+
+#define OSString_Methods \
+\
+public:\
+\
+    static OSStringPtr\
+    withCString(\
+        const char * cString);\
+\
+    static OSStringPtr\
+    withCStringNoCopy(\
+        const char * cString);\
+\
+    static OSStringPtr\
+    withCString(\
+        const char * cString,\
+        size_t length);\
+\
+    static OSStringPtr\
+    withString(\
+        const OSString * aString);\
+\
+    size_t\
+    getLength(\
+) const;\
+\
+    const char *\
+    getCStringNoCopy(\
+) const;\
+\
+    bool\
+    isEqualTo(\
+        const OSString * aString) const;\
+\
+    bool\
+    isEqualTo(\
+        const char * cString) const;\
+\
+    bool\
+    isEqualTo(\
+        const OSData * aDataObject) const;\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define OSString_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSString_VirtualMethods \
+\
+public:\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    isEqualTo(\
+        const OSMetaClassBase * anObject) const APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSStringMetaClass;
+extern OSClassLoadInformation OSString_Class;
+
+class OSStringMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class OSStringInterface : public OSInterface
+{
+public:
+};
+
+struct OSString_IVars;
+struct OSString_LocalIVars;
+
+class OSString : public OSContainer, public OSStringInterface
+{
+#if !KERNEL
+    friend class OSStringMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        OSString_IVars * ivars;
+        OSString_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSContainer;
+
+#if !KERNEL
+    OSString_Methods
+    OSString_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* OSString.iig:54- */
+#endif /* ! _IOKIT_OSSTRING_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.iig	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,55 @@
+#ifndef _IOKIT_OSSTRING_H
+#define _IOKIT_OSSTRING_H
+
+#include <DriverKit/OSContainer.iig>
+
+class OSString;
+typedef OSString * OSStringPtr;
+typedef OSString OSSymbol;
+
+class OSData;
+
+class LOCALONLY OSString : public OSContainer
+{
+public:
+
+	// OSObject
+
+	virtual void
+	free() override;
+
+	bool
+	isEqualTo(const OSMetaClassBase * anObject) const override;
+
+	// OSString
+
+	static OSStringPtr
+	withCString(const char * cString);
+
+	static OSStringPtr
+	withCStringNoCopy(const char * cString);
+
+	static OSStringPtr
+	withCString(const char * cString, size_t length);
+
+	static OSStringPtr
+	withString(const OSString * aString);
+
+	size_t
+	getLength() const;
+
+	const char *
+	getCStringNoCopy() const;
+
+	bool
+	isEqualTo(const OSString * aString) const;
+
+	bool
+	isEqualTo(const char * cString) const;
+
+	bool
+	isEqualTo(const OSData * aDataObject) const;
+
+};
+
+#endif /* ! _IOKIT_OSSTRING_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/stageFramework.sh /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/stageFramework.sh
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/stageFramework.sh	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/stageFramework.sh	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,32 @@
+SOURCE=$1
+PRODUCTS=$2
+SDK_NAME=$3
+#SDK_NAME=macosx.internal
+SDKROOT=$(xcrun --sdk ${SDK_NAME} --show-sdk-path)
+IIG=$(xcrun -sdk ${SDK_NAME} -find iig)
+
+FRAMEWORK_NAME=$(basename ${SOURCE})
+
+if [[ ${DRIVERKIT} == 1 ]]; then
+	DRIVERKITRUNTIMEROOT=${DRIVERKITROOT}/Runtime
+	SDKHEADERSROOT=${DRIVERKITRUNTIMEROOT}
+	DRIVERKITSDKHEADERSROOT=${DRIVERKITROOT}
+fi
+
+CFLAGS_sdk_include="-isysroot ${SDKROOT} -isystem ${SDKROOT}/${SDKHEADERSROOT}/System/Library/Frameworks/System.framework/PrivateHeaders -iframework ${SDKROOT}/${SDKHEADERSROOT}/System/Library/Frameworks -isystem ${SDKROOT}/${SDKHEADERSROOT}/usr/local/include -isystem ${SDKROOT}/${SDKHEADERSROOT}/usr/include"
+
+OTHER_IIG_FLAGS=${OTHER_IIG_FLAGS:-}
+OTHER_IIG_CFLAGS=${OTHER_IIG_CFLAGS:-${CFLAGS_sdk_include}}" -x c++ -std=gnu++1z -fno-exceptions -D__IIG=1 -DPLATFORM_DriverKit=1 ${DEPLOYMENT_TARGET_DEFINES}"
+
+FRAMEWORK=${PRODUCTS}/${FRAMEWORK_NAME}
+
+rm -rf ${FRAMEWORK}
+ditto ${SOURCE} ${FRAMEWORK}
+
+shopt -s nullglob
+FILES="${FRAMEWORK}/Headers/*.iig ${FRAMEWORK}/PrivateHeaders/*.iig"
+
+for DEF in ${FILES}; do
+	${IIG} --def ${DEF} --header ${DEF%.iig}.h --impl /dev/null ${OTHER_IIG_FLAGS} -- ${OTHER_IIG_CFLAGS};
+done
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/stageFrameworks.sh /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/stageFrameworks.sh
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/stageFrameworks.sh	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/stageFrameworks.sh	2019-05-24 19:17:27.000000000 -0400
@@ -0,0 +1,11 @@
+inputIdx=0
+while [[ $inputIdx -lt ${SCRIPT_INPUT_FILE_COUNT} ]]; do
+	tmp="SCRIPT_INPUT_FILE_$inputIdx"
+	FRAMEWORK=${!tmp}
+	if [[ -f ${FRAMEWORK}/Headers/stageFramework.sh ]]; then
+		. ${FRAMEWORK}/Headers/stageFramework.sh ${FRAMEWORK} ${BUILT_PRODUCTS_DIR} ${SDK_NAME}
+	else
+		. ${SDKROOT}/System/Library/Frameworks/DriverKit.framework/Headers/stageFramework.sh ${FRAMEWORK} ${BUILT_PRODUCTS_DIR} ${SDK_NAME}
+	fi
+	let inputIdx=inputIdx+1
+done

```