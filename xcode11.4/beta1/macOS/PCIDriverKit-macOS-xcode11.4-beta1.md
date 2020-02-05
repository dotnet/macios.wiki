#PCIDriverKit.framework

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.h	2020-01-25 21:11:28.000000000 -0500
@@ -0,0 +1,582 @@
+/* iig(DriverKit-73.100.3) generated from IOPCIDevice.iig */
+
+/* IOPCIDevice.iig:1-35 */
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
+#ifndef _IOKIT_UIOPCIDEVICE_H
+#define _IOKIT_UIOPCIDEVICE_H
+
+#include <DriverKit/IOTypes.h>
+#include <DriverKit/IOService.h>  /* .iig include */
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */
+
+/* source class IOPCIDevice IOPCIDevice.iig:36-260 */
+
+#if __DOCUMENTATION__
+#define KERNEL IIG_KERNEL
+
+/*!
+   @iig implementation
+   #if KERNEL
+   #include <IOKit/pci/IOPCIDevice.h>
+   #endif
+   @iig end
+ */
+
+class KERNEL IOPCIDevice : public IOService
+{
+public:
+
+#pragma mark IOService Overrides
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+#pragma mark Memory Accessors
+    /*!
+     * @brief       Reads a 32-bit value from the PCI device's configuration space.
+     * @discussion  This method reads a 32-bit configuration space register on the device and returns its value. This is a blocking call.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       readData An out parameter containing the 32-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    ConfigurationRead32(uint64_t offset, uint32_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads a 16-bit value from the PCI device's configuration space.
+     * @discussion  This method reads a 16-bit configuration space register on the device and returns its value. This is a blocking call.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       readData An out parameter containing the 16-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    ConfigurationRead16(uint64_t offset, uint16_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads an 8-bit value from the PCI device's configuration space.
+     * @discussion  This method reads a 8-bit configuration space register on the device and returns its value. This is a blocking call.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       readData An out parameter containing the 8-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    ConfigurationRead8(uint64_t offset, uint8_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 32-bit value to the PCI device's configuration space.
+     * @discussion  This method writes a 32-bit value to a configuration space register on the device.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       data A 32-bit value to be written in host byte order.
+     */
+    void
+    ConfigurationWrite32(uint64_t offset,
+                         uint32_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 16-bit value to the PCI device's configuration space.
+     * @discussion  This method writes a 16-bit value to a configuration space register on the device.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       data A 16-bit value to be written in host byte order.
+     */
+    void
+    ConfigurationWrite16(uint64_t offset,
+                         uint16_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes an 8-bit value to the PCI device's configuration space.
+     * @discussion  This method writes an 8-bit value to a configuration space register on the device.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       data An 8-bit value to be written in host byte order.
+     */
+    void
+    ConfigurationWrite8(uint64_t offset,
+                        uint8_t  data) LOCALONLY;
+
+    /*!
+     * @brief       Reads a 64-bit value from the PCI device's aperture at a given memory index.
+     * @discussion  This method reads a 64-bit register on the device and returns its value. This is a blocking call.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       readData An out parameter containing the 64-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    MemoryRead64(uint8_t   memoryIndex,
+                 uint64_t  offset,
+                 uint64_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads a 32-bit value from the PCI device's aperture at a given memory index.
+     * @discussion  This method reads a 32-bit register on the device and returns its value. This is a blocking call.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       readData An out parameter containing the 32-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    MemoryRead32(uint8_t   memoryIndex,
+                 uint64_t  offset,
+                 uint32_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads a 16-bit value from the PCI device's aperture at a given memory index.
+     * @discussion  This method reads a 16-bit register on the device and returns its value. This is a blocking call.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       readData An out parameter containing the 16-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    MemoryRead16(uint8_t   memoryIndex,
+                 uint64_t  offset,
+                 uint16_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads an 8-bit value from the PCI device's aperture at a given memory index.
+     * @discussion  This method reads an 8-bit register on the device and returns its value. This is a blocking call.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       readData An out parameter containing the 8-bit. -1 is written to readData on error.
+     */
+    void
+    MemoryRead8(uint8_t  memoryIndex,
+                uint64_t offset,
+                uint8_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 64-bit value to the PCI device's aperture at a given memory index.
+     * @discussion  This method writes a 64-bit register on the device and returns its value.
+     * @param       memoryIndex An index into the array of ranges assigned to the device
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       data A 64-bit value to be written in host byte order.
+     */
+    void
+    MemoryWrite64(uint8_t  memoryIndex,
+                  uint64_t offset,
+                  uint64_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 32-bit value to the PCI device's aperture at a given memory index.
+     * @discussion  This method writes a 32-bit register on the device and returns its value.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       data A 32-bit value to be written in host byte order.
+     */
+    void
+    MemoryWrite32(uint8_t  memoryIndex,
+                  uint64_t offset,
+                  uint32_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 16-bit value to the PCI device's aperture at a given memory index.
+     * @discussion  This method writes a 16-bit register on the device and returns its value.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       data A 16-bit value to be written in host byte order.
+     */
+    void
+    MemoryWrite16(uint8_t  memoryIndex,
+                  uint64_t offset,
+                  uint16_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes an 8-bit value to the PCI device's aperture at a given memory index.
+     * @discussion  This method writes an 8-bit register on the device and returns its value.
+     * @param       memoryIndex An index into the array of ranges assigned to the device
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       data An 8-bit value.
+     */
+    void
+    MemoryWrite8(uint8_t  memoryIndex,
+                 uint64_t offset,
+                 uint8_t  data) LOCALONLY;
+
+#pragma mark Configuration Space helpers
+
+    /*!
+     * @brief       Search configuration space for a PCI capability register.
+     * @discussion  This method searches the device's configuration space for a PCI capability register matching the passed capability ID, if the device supports PCI capabilities.
+     * @param       capabilityID A PCI capability ID. PCI Express devices may support extended capabilities in configuration space starting at offset 0x100.
+     *              To search this space, the ID passed should be the negated value of the PCI-SIG assigned ID for the extended capability.
+     * @param       searchOffset The offset into configuration space to start the next capability search.
+     * @param       foundCapabilityOffset An optional out parameter to return the offset into configuration space where the capability was found. The offset can be used
+     *              in the searchOffset parameter to find all capability blocks that may exist on the device with the same ID.
+     * @result      kIOReturnSuccess if the capabilityID is found.
+     */
+    virtual kern_return_t
+    FindPCICapability(uint32_t  capabilityID,
+                      uint64_t  searchOffset,
+                      uint64_t* foundCapabilityOffset);
+
+    /*!
+     * @brief       Accessor to return the PCI device's bus, device, and function number.
+     * @discussion  This method is an accessor to return the PCI device's  bus, device and function number.
+     * @param       returnBusNumber An optional out parameter to be filled with the device's bus number.
+     * @param       returnDeviceNumber An optional out parameter to be filled with the device's device number.
+     * @param       returnFunctionNumber An optional out parameter to be filled with the device's function number.
+     * @result      kIOReturnSuccess if there were no errors.
+     */
+    virtual kern_return_t
+    GetBusDeviceFunction(uint8_t* returnBusNumber,
+                         uint8_t* returnDeviceNumber,
+                         uint8_t* returnFunctionNumber);
+
+#pragma mark Power Management
+
+    /*!
+     * @brief       Determine whether or not the device supports PCI Bus Power Management.
+     * @discussion  This method will look at the device's capabilties registers and determine whether or not the device supports the PCI BUS Power Management Specification.
+     * @param       state Check for support of a specific state (e.g. kPCIPMCPMESupportFromD3Cold). If state is 0, then check for a property in the registry
+     *              which tells which state the hardware expects the device to go to during sleep.
+     * @result      kIOReturnSuccess if the specified state is supported.
+     */
+    virtual kern_return_t
+    HasPCIPowerManagement(uint64_t state);
+
+    /*!
+     * @brief       Enable PCI power management for sleep state
+     * @discussion  This method will enable PCI Bus Powermanagement when going to sleep mode.
+     * @param       state Enables PCI Power Management by placing the function in the given state (e.g. kPCIPMCSPowerStateD3). If state is 0xffffffff, then
+     *              the IOPCIDevice determines the desired state. If state is kPCIPMCSPowerStateD0 (0) then PCI Power Management is disabled.
+     * @result      kIOReturnSuccess if there were no errors.
+     */
+    virtual kern_return_t
+    EnablePCIPowerManagement(uint64_t state);
+
+};
+
+#undef KERNEL
+#else /* __DOCUMENTATION__ */
+
+/* generated class IOPCIDevice IOPCIDevice.iig:36-260 */
+
+#define IOPCIDevice__CopyDeviceMemoryWithIndex_ID            0x8fbfd4a80b3ed3f1ULL
+#define IOPCIDevice__MemoryAccess_ID            0x8d1327073fe3df0bULL
+#define IOPCIDevice_FindPCICapability_ID            0xa41ed348e89e5c78ULL
+#define IOPCIDevice_GetBusDeviceFunction_ID            0xee989f3b87e12497ULL
+#define IOPCIDevice_HasPCIPowerManagement_ID            0xbad854791f46fcc0ULL
+#define IOPCIDevice_EnablePCIPowerManagement_ID            0xfb030cc994f3e061ULL
+
+#define IOPCIDevice__CopyDeviceMemoryWithIndex_Args \
+        uint64_t memoryIndex, \
+        IOMemoryDescriptor ** returnMemory
+
+#define IOPCIDevice__MemoryAccess_Args \
+        uint64_t operation, \
+        uint64_t offset, \
+        uint64_t data, \
+        uint64_t * readData, \
+        IOOptionBits options
+
+#define IOPCIDevice_FindPCICapability_Args \
+        uint32_t capabilityID, \
+        uint64_t searchOffset, \
+        uint64_t * foundCapabilityOffset
+
+#define IOPCIDevice_GetBusDeviceFunction_Args \
+        uint8_t * returnBusNumber, \
+        uint8_t * returnDeviceNumber, \
+        uint8_t * returnFunctionNumber
+
+#define IOPCIDevice_HasPCIPowerManagement_Args \
+        uint64_t state
+
+#define IOPCIDevice_EnablePCIPowerManagement_Args \
+        uint64_t state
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
+    _CopyDeviceMemoryWithIndex(\
+        uint64_t memoryIndex,\
+        IOMemoryDescriptor ** returnMemory,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    _MemoryAccess(\
+        uint64_t operation,\
+        uint64_t offset,\
+        uint64_t data,\
+        uint64_t * readData,\
+        IOOptionBits options,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    ConfigurationRead32(\
+        uint64_t offset,\
+        uint32_t * readData);\
+\
+    void\
+    ConfigurationRead16(\
+        uint64_t offset,\
+        uint16_t * readData);\
+\
+    void\
+    ConfigurationRead8(\
+        uint64_t offset,\
+        uint8_t * readData);\
+\
+    void\
+    ConfigurationWrite32(\
+        uint64_t offset,\
+        uint32_t data);\
+\
+    void\
+    ConfigurationWrite16(\
+        uint64_t offset,\
+        uint16_t data);\
+\
+    void\
+    ConfigurationWrite8(\
+        uint64_t offset,\
+        uint8_t data);\
+\
+    void\
+    MemoryRead64(\
+        uint8_t memoryIndex,\
+        uint64_t offset,\
+        uint64_t * readData);\
+\
+    void\
+    MemoryRead32(\
+        uint8_t memoryIndex,\
+        uint64_t offset,\
+        uint32_t * readData);\
+\
+    void\
+    MemoryRead16(\
+        uint8_t memoryIndex,\
+        uint64_t offset,\
+        uint16_t * readData);\
+\
+    void\
+    MemoryRead8(\
+        uint8_t memoryIndex,\
+        uint64_t offset,\
+        uint8_t * readData);\
+\
+    void\
+    MemoryWrite64(\
+        uint8_t memoryIndex,\
+        uint64_t offset,\
+        uint64_t data);\
+\
+    void\
+    MemoryWrite32(\
+        uint8_t memoryIndex,\
+        uint64_t offset,\
+        uint32_t data);\
+\
+    void\
+    MemoryWrite16(\
+        uint8_t memoryIndex,\
+        uint64_t offset,\
+        uint16_t data);\
+\
+    void\
+    MemoryWrite8(\
+        uint8_t memoryIndex,\
+        uint64_t offset,\
+        uint8_t data);\
+\
+    kern_return_t\
+    FindPCICapability(\
+        uint32_t capabilityID,\
+        uint64_t searchOffset,\
+        uint64_t * foundCapabilityOffset,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetBusDeviceFunction(\
+        uint8_t * returnBusNumber,\
+        uint8_t * returnDeviceNumber,\
+        uint8_t * returnFunctionNumber,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    HasPCIPowerManagement(\
+        uint64_t state,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    EnablePCIPowerManagement(\
+        uint64_t state,\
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
+    typedef kern_return_t (*_CopyDeviceMemoryWithIndex_Handler)(OSMetaClassBase * target, IOPCIDevice__CopyDeviceMemoryWithIndex_Args);\
+    static kern_return_t\
+    _CopyDeviceMemoryWithIndex_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        _CopyDeviceMemoryWithIndex_Handler func);\
+\
+    typedef kern_return_t (*_MemoryAccess_Handler)(OSMetaClassBase * target, IOPCIDevice__MemoryAccess_Args);\
+    static kern_return_t\
+    _MemoryAccess_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        _MemoryAccess_Handler func);\
+\
+    typedef kern_return_t (*FindPCICapability_Handler)(OSMetaClassBase * target, IOPCIDevice_FindPCICapability_Args);\
+    static kern_return_t\
+    FindPCICapability_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        FindPCICapability_Handler func);\
+\
+    typedef kern_return_t (*GetBusDeviceFunction_Handler)(OSMetaClassBase * target, IOPCIDevice_GetBusDeviceFunction_Args);\
+    static kern_return_t\
+    GetBusDeviceFunction_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        GetBusDeviceFunction_Handler func);\
+\
+    typedef kern_return_t (*HasPCIPowerManagement_Handler)(OSMetaClassBase * target, IOPCIDevice_HasPCIPowerManagement_Args);\
+    static kern_return_t\
+    HasPCIPowerManagement_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        HasPCIPowerManagement_Handler func);\
+\
+    typedef kern_return_t (*EnablePCIPowerManagement_Handler)(OSMetaClassBase * target, IOPCIDevice_EnablePCIPowerManagement_Args);\
+    static kern_return_t\
+    EnablePCIPowerManagement_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        EnablePCIPowerManagement_Handler func);\
+\
+
+
+#define IOPCIDevice_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _CopyDeviceMemoryWithIndex_Impl(IOPCIDevice__CopyDeviceMemoryWithIndex_Args);\
+\
+    kern_return_t\
+    _MemoryAccess_Impl(IOPCIDevice__MemoryAccess_Args);\
+\
+    kern_return_t\
+    FindPCICapability_Impl(IOPCIDevice_FindPCICapability_Args);\
+\
+    kern_return_t\
+    GetBusDeviceFunction_Impl(IOPCIDevice_GetBusDeviceFunction_Args);\
+\
+    kern_return_t\
+    HasPCIPowerManagement_Impl(IOPCIDevice_HasPCIPowerManagement_Args);\
+\
+    kern_return_t\
+    EnablePCIPowerManagement_Impl(IOPCIDevice_EnablePCIPowerManagement_Args);\
+\
+
+
+#define IOPCIDevice_VirtualMethods \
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
+extern OSMetaClass          * gIOPCIDeviceMetaClass;
+extern const OSClassLoadInformation IOPCIDevice_Class;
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
+
+#endif /* !__DOCUMENTATION__ */
+
+/* IOPCIDevice.iig:262-264 */
+
+// TODO: hide this
+#pragma mark Private Class Extension
+/* IOPCIDevice.iig:280- */
+
+#endif /* ! _IOKIT_UIOPCIDEVICE_H */
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.iig /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.iig
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.iig	2020-01-25 21:10:57.000000000 -0500
@@ -0,0 +1,281 @@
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
+#ifndef _IOKIT_UIOPCIDEVICE_H
+#define _IOKIT_UIOPCIDEVICE_H
+
+#include <DriverKit/IOTypes.h>
+#include <DriverKit/IOService.iig>
+#include <DriverKit/IOMemoryDescriptor.iig>
+
+/*!
+   @iig implementation
+   #if KERNEL
+   #include <IOKit/pci/IOPCIDevice.h>
+   #endif
+   @iig end
+ */
+
+class KERNEL IOPCIDevice : public IOService
+{
+public:
+
+#pragma mark IOService Overrides
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+#pragma mark Memory Accessors
+    /*!
+     * @brief       Reads a 32-bit value from the PCI device's configuration space.
+     * @discussion  This method reads a 32-bit configuration space register on the device and returns its value. This is a blocking call.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       readData An out parameter containing the 32-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    ConfigurationRead32(uint64_t offset, uint32_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads a 16-bit value from the PCI device's configuration space.
+     * @discussion  This method reads a 16-bit configuration space register on the device and returns its value. This is a blocking call.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       readData An out parameter containing the 16-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    ConfigurationRead16(uint64_t offset, uint16_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads an 8-bit value from the PCI device's configuration space.
+     * @discussion  This method reads a 8-bit configuration space register on the device and returns its value. This is a blocking call.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       readData An out parameter containing the 8-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    ConfigurationRead8(uint64_t offset, uint8_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 32-bit value to the PCI device's configuration space.
+     * @discussion  This method writes a 32-bit value to a configuration space register on the device.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       data A 32-bit value to be written in host byte order.
+     */
+    void
+    ConfigurationWrite32(uint64_t offset,
+                         uint32_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 16-bit value to the PCI device's configuration space.
+     * @discussion  This method writes a 16-bit value to a configuration space register on the device.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       data A 16-bit value to be written in host byte order.
+     */
+    void
+    ConfigurationWrite16(uint64_t offset,
+                         uint16_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes an 8-bit value to the PCI device's configuration space.
+     * @discussion  This method writes an 8-bit value to a configuration space register on the device.
+     * @param       offset An offset into configuration space, of which bits 0-1 are ignored.
+     * @param       data An 8-bit value to be written in host byte order.
+     */
+    void
+    ConfigurationWrite8(uint64_t offset,
+                        uint8_t  data) LOCALONLY;
+
+    /*!
+     * @brief       Reads a 64-bit value from the PCI device's aperture at a given memory index.
+     * @discussion  This method reads a 64-bit register on the device and returns its value. This is a blocking call.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       readData An out parameter containing the 64-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    MemoryRead64(uint8_t   memoryIndex,
+                 uint64_t  offset,
+                 uint64_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads a 32-bit value from the PCI device's aperture at a given memory index.
+     * @discussion  This method reads a 32-bit register on the device and returns its value. This is a blocking call.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       readData An out parameter containing the 32-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    MemoryRead32(uint8_t   memoryIndex,
+                 uint64_t  offset,
+                 uint32_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads a 16-bit value from the PCI device's aperture at a given memory index.
+     * @discussion  This method reads a 16-bit register on the device and returns its value. This is a blocking call.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       readData An out parameter containing the 16-bit value in host byte order. -1 is written to readData on error.
+     */
+    void
+    MemoryRead16(uint8_t   memoryIndex,
+                 uint64_t  offset,
+                 uint16_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Reads an 8-bit value from the PCI device's aperture at a given memory index.
+     * @discussion  This method reads an 8-bit register on the device and returns its value. This is a blocking call.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       readData An out parameter containing the 8-bit. -1 is written to readData on error.
+     */
+    void
+    MemoryRead8(uint8_t  memoryIndex,
+                uint64_t offset,
+                uint8_t* readData) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 64-bit value to the PCI device's aperture at a given memory index.
+     * @discussion  This method writes a 64-bit register on the device and returns its value.
+     * @param       memoryIndex An index into the array of ranges assigned to the device
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       data A 64-bit value to be written in host byte order.
+     */
+    void
+    MemoryWrite64(uint8_t  memoryIndex,
+                  uint64_t offset,
+                  uint64_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 32-bit value to the PCI device's aperture at a given memory index.
+     * @discussion  This method writes a 32-bit register on the device and returns its value.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       data A 32-bit value to be written in host byte order.
+     */
+    void
+    MemoryWrite32(uint8_t  memoryIndex,
+                  uint64_t offset,
+                  uint32_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes a 16-bit value to the PCI device's aperture at a given memory index.
+     * @discussion  This method writes a 16-bit register on the device and returns its value.
+     * @param       memoryIndex An index into the array of ranges assigned to the device.
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       data A 16-bit value to be written in host byte order.
+     */
+    void
+    MemoryWrite16(uint8_t  memoryIndex,
+                  uint64_t offset,
+                  uint16_t data) LOCALONLY;
+
+    /*!
+     * @brief       Writes an 8-bit value to the PCI device's aperture at a given memory index.
+     * @discussion  This method writes an 8-bit register on the device and returns its value.
+     * @param       memoryIndex An index into the array of ranges assigned to the device
+     * @param       offset An offset into the device's memory specified by the index.
+     * @param       data An 8-bit value.
+     */
+    void
+    MemoryWrite8(uint8_t  memoryIndex,
+                 uint64_t offset,
+                 uint8_t  data) LOCALONLY;
+
+#pragma mark Configuration Space helpers
+
+    /*!
+     * @brief       Search configuration space for a PCI capability register.
+     * @discussion  This method searches the device's configuration space for a PCI capability register matching the passed capability ID, if the device supports PCI capabilities.
+     * @param       capabilityID A PCI capability ID. PCI Express devices may support extended capabilities in configuration space starting at offset 0x100.
+     *              To search this space, the ID passed should be the negated value of the PCI-SIG assigned ID for the extended capability.
+     * @param       searchOffset The offset into configuration space to start the next capability search.
+     * @param       foundCapabilityOffset An optional out parameter to return the offset into configuration space where the capability was found. The offset can be used
+     *              in the searchOffset parameter to find all capability blocks that may exist on the device with the same ID.
+     * @result      kIOReturnSuccess if the capabilityID is found.
+     */
+    virtual kern_return_t
+    FindPCICapability(uint32_t  capabilityID,
+                      uint64_t  searchOffset,
+                      uint64_t* foundCapabilityOffset);
+
+    /*!
+     * @brief       Accessor to return the PCI device's bus, device, and function number.
+     * @discussion  This method is an accessor to return the PCI device's  bus, device and function number.
+     * @param       returnBusNumber An optional out parameter to be filled with the device's bus number.
+     * @param       returnDeviceNumber An optional out parameter to be filled with the device's device number.
+     * @param       returnFunctionNumber An optional out parameter to be filled with the device's function number.
+     * @result      kIOReturnSuccess if there were no errors.
+     */
+    virtual kern_return_t
+    GetBusDeviceFunction(uint8_t* returnBusNumber,
+                         uint8_t* returnDeviceNumber,
+                         uint8_t* returnFunctionNumber);
+
+#pragma mark Power Management
+
+    /*!
+     * @brief       Determine whether or not the device supports PCI Bus Power Management.
+     * @discussion  This method will look at the device's capabilties registers and determine whether or not the device supports the PCI BUS Power Management Specification.
+     * @param       state Check for support of a specific state (e.g. kPCIPMCPMESupportFromD3Cold). If state is 0, then check for a property in the registry
+     *              which tells which state the hardware expects the device to go to during sleep.
+     * @result      kIOReturnSuccess if the specified state is supported.
+     */
+    virtual kern_return_t
+    HasPCIPowerManagement(uint64_t state);
+
+    /*!
+     * @brief       Enable PCI power management for sleep state
+     * @discussion  This method will enable PCI Bus Powermanagement when going to sleep mode.
+     * @param       state Enables PCI Power Management by placing the function in the given state (e.g. kPCIPMCSPowerStateD3). If state is 0xffffffff, then
+     *              the IOPCIDevice determines the desired state. If state is kPCIPMCSPowerStateD0 (0) then PCI Power Management is disabled.
+     * @result      kIOReturnSuccess if there were no errors.
+     */
+    virtual kern_return_t
+    EnablePCIPowerManagement(uint64_t state);
+
+};
+
+// TODO: hide this
+#pragma mark Private Class Extension
+class
+    EXTENDS (IOPCIDevice)IOPCIDevicePrivate
+{
+    virtual kern_return_t
+    _MemoryAccess(uint64_t     operation,
+                  uint64_t     offset,
+                  uint64_t     data,
+                  uint64_t*    readData,
+                  IOOptionBits options);
+
+    virtual kern_return_t
+    _CopyDeviceMemoryWithIndex(uint64_t             memoryIndex,
+                               IOMemoryDescriptor** returnMemory);
+
+};
+
+#endif /* ! _IOKIT_UIOPCIDEVICE_H */
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIFamilyDefinitions.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIFamilyDefinitions.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIFamilyDefinitions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIFamilyDefinitions.h	2020-01-28 02:13:52.000000000 -0500
@@ -0,0 +1,243 @@
+/*
+ * Copyright (c) 2018-2019 Apple Inc. All rights reserved.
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
+#ifndef IOPCIDefinitions_h
+#define IOPCIDefinitions_h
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
+// IOPCIDevice matching property names
+#define kIOPCIMatchKey                  "IOPCIMatch"
+#define kIOPCIPrimaryMatchKey           "IOPCIPrimaryMatch"
+#define kIOPCISecondaryMatchKey         "IOPCISecondaryMatch"
+#define kIOPCIClassMatchKey             "IOPCIClassMatch"
+
+// pci express capabilities
+#define kIOPCIExpressCapabilitiesKey     "IOPCIExpressCapabilities"
+// pci express link status
+#define kIOPCIExpressLinkStatusKey       "IOPCIExpressLinkStatus"
+// pci express link capabilities
+#define kIOPCIExpressLinkCapabilitiesKey "IOPCIExpressLinkCapabilities"
+// pci express slot status
+#define kIOPCIExpressSlotStatusKey       "IOPCIExpressSlotStatus"
+// pci express slot capabilities
+#define kIOPCIExpressSlotCapabilitiesKey "IOPCIExpressSlotCapabilities"
+
+#define kIOPCIDeviceMemoryArrayKey       "IODeviceMemory"
+
+/* Definitions of PCI Config Registers */
+enum
+{
+    kIOPCIConfigurationOffsetVendorID          = 0x00,
+    kIOPCIConfigurationOffsetDeviceID          = 0x02,
+    kIOPCIConfigurationOffsetCommand           = 0x04,
+    kIOPCIConfigurationOffsetStatus            = 0x06,
+    kIOPCIConfigurationOffsetRevisionID        = 0x08,
+    kIOPCIConfigurationOffsetClassCode         = 0x09,
+    kIOPCIConfigurationOffsetCacheLineSize     = 0x0C,
+    kIOPCIConfigurationOffsetLatencyTimer      = 0x0D,
+    kIOPCIConfigurationOffsetHeaderType        = 0x0E,
+    kIOPCIConfigurationOffsetBIST              = 0x0F,
+    kIOPCIConfigurationOffsetBaseAddress0      = 0x10,
+    kIOPCIConfigurationOffsetBaseAddress1      = 0x14,
+    kIOPCIConfigurationOffsetBaseAddress2      = 0x18,
+    kIOPCIConfigurationOffsetBaseAddress3      = 0x1C,
+    kIOPCIConfigurationOffsetBaseAddress4      = 0x20,
+    kIOPCIConfigurationOffsetBaseAddress5      = 0x24,
+    kIOPCIConfigurationOffsetCardBusCISPtr     = 0x28,
+    kIOPCIConfigurationOffsetSubSystemVendorID = 0x2C,
+    kIOPCIConfigurationOffsetSubSystemID       = 0x2E,
+    kIOPCIConfigurationOffsetExpansionROMBase  = 0x30,
+    kIOPCIConfigurationOffsetCapabilitiesPtr   = 0x34,
+    kIOPCIConfigurationOffsetInterruptLine     = 0x3C,
+    kIOPCIConfigurationOffsetInterruptPin      = 0x3D,
+    kIOPCIConfigurationOffsetMinimumGrant      = 0x3E,
+    kIOPCIConfigurationOffsetMaximumLatency    = 0x3F
+};
+
+/* Definitions of Capabilities PCI Config Register */
+enum
+{
+    kIOPCICapabilityIDOffset   = 0x00,
+    kIOPCINextCapabilityOffset = 0x01,
+
+    kIOPCICapabilityIDPowerManagement     = 0x01,
+    kIOPCICapabilityIDAGP                 = 0x02,
+    kIOPCICapabilityIDVitalProductData    = 0x03,
+    kIOPCICapabilityIDSlotID              = 0x04,
+    kIOPCICapabilityIDMSI                 = 0x05,
+    kIOPCICapabilityIDCPCIHotswap         = 0x06,
+    kIOPCICapabilityIDPCIX                = 0x07,
+    kIOPCICapabilityIDLDT                 = 0x08,
+    kIOPCICapabilityIDVendorSpecific      = 0x09,
+    kIOPCICapabilityIDDebugPort           = 0x0a,
+    kIOPCICapabilityIDCPCIResourceControl = 0x0b,
+    kIOPCICapabilityIDHotplug             = 0x0c,
+    kIOPCICapabilityIDAGP8                = 0x0e,
+    kIOPCICapabilityIDSecure              = 0x0f,
+    kIOPCICapabilityIDPCIExpress          = 0x10,
+    kIOPCICapabilityIDMSIX                = 0x11,
+    kIOPCICapabilityIDFPB                 = 0x15,
+
+    kIOPCIExpressCapabilityIDErrorReporting            = -0x01UL,
+    kIOPCIExpressCapabilityIDVirtualChannel            = -0x02UL,
+    kIOPCIExpressCapabilityIDDeviceSerialNumber        = -0x03UL,
+    kIOPCIExpressCapabilityIDPowerBudget               = -0x04UL,
+    kIOPCIExpressCapabilityIDAccessControlServices     = -0x0DUL,
+    kIOPCIExpressCapabilityIDLatencyTolerenceReporting = -0x18UL,
+    kIOPCIExpressCapabilityIDL1PMSubstates             = -0x1EUL,
+};
+
+/* Command register definitions */
+enum
+{
+    kIOPCICommandIOSpace          = 0x0001,
+    kIOPCICommandMemorySpace      = 0x0002,
+    kIOPCICommandBusMaster        = 0x0004,
+    kIOPCICommandSpecialCycles    = 0x0008,
+    kIOPCICommandMemWrInvalidate  = 0x0010,
+    kIOPCICommandPaletteSnoop     = 0x0020,
+    kIOPCICommandParityError      = 0x0040,
+    kIOPCICommandAddressStepping  = 0x0080,
+    kIOPCICommandSERR             = 0x0100,
+    kIOPCICommandFastBack2Back    = 0x0200,
+    kIOPCICommandInterruptDisable = 0x0400
+};
+
+/* Status register definitions */
+enum
+{
+    kIOPCIStatusInterrupt          = 0x0008,
+    kIOPCIStatusCapabilities       = 0x0010,
+    kIOPCIStatusPCI66              = 0x0020,
+    kIOPCIStatusUDF                = 0x0040,
+    kIOPCIStatusFastBack2Back      = 0x0080,
+    kIOPCIStatusDevSel0            = 0x0000,
+    kIOPCIStatusDevSel1            = 0x0200,
+    kIOPCIStatusDevSel2            = 0x0400,
+    kIOPCIStatusDevSel3            = 0x0600,
+    kIOPCIStatusTargetAbortCapable = 0x0800,
+    kIOPCIStatusTargetAbortActive  = 0x1000,
+    kIOPCIStatusMasterAbortActive  = 0x2000,
+    kIOPCIStatusSERRActive         = 0x4000,
+    kIOPCIStatusParityErrActive    = 0x8000
+};
+
+enum
+{
+    kPCI2PCIOffsetPrimaryBus          = 0x18,
+    kPCI2PCIOffsetSecondaryBus        = 0x19,
+    kPCI2PCIOffsetSubordinateBus      = 0x1a,
+    kPCI2PCIOffsetSecondaryLT         = 0x1b,
+    kPCI2PCIOffsetIORange             = 0x1c,
+    kPCI2PCIOffsetMemoryRange         = 0x20,
+    kPCI2PCIOffsetPrefetchMemoryRange = 0x24,
+    kPCI2PCIOffsetPrefetchUpperBase   = 0x28,
+    kPCI2PCIOffsetPrefetchUpperLimit  = 0x2c,
+    kPCI2PCIOffsetUpperIORange        = 0x30,
+    kPCI2PCIOffsetBridgeControl       = 0x3e
+};
+
+// constants which are part of the PCI Bus Power Management Spec.
+enum
+{
+    // capabilities bits in the 16 bit capabilities register
+    kPCIPMCPMESupportFromD3Cold = 0x8000,
+    kPCIPMCPMESupportFromD3Hot  = 0x4000,
+    kPCIPMCPMESupportFromD2     = 0x2000,
+    kPCIPMCPMESupportFromD1     = 0x1000,
+    kPCIPMCPMESupportFromD0     = 0x0800,
+    kPCIPMCD2Support            = 0x0400,
+    kPCIPMCD1Support            = 0x0200,
+
+    kPCIPMCD3Support = 0x0001
+};
+
+enum
+{
+    // bits in the power management control/status register
+    kPCIPMCSPMEStatus      = 0x8000,
+    kPCIPMCSPMEEnable      = 0x0100,
+    kPCIPMCSPowerStateMask = 0x0003,
+    kPCIPMCSPowerStateD3   = 0x0003,
+    kPCIPMCSPowerStateD2   = 0x0002,
+    kPCIPMCSPowerStateD1   = 0x0001,
+    kPCIPMCSPowerStateD0   = 0x0000,
+
+    kPCIPMCSDefaultEnableBits = (~(IOOptionBits)0),
+
+    kPCIPMCSPMEDisableInS3 = 0x00010000,
+    kPCIPMCSPMEWakeReason  = 0x00020000
+};
+
+// PCIe error bits
+enum
+{
+    kIOPCIUncorrectableErrorBitDataLinkProtocol     = 4,
+    kIOPCIUncorrectableErrorBitSurpriseDown         = 5,
+    kIOPCIUncorrectableErrorBitPoisonedTLP          = 12,
+    kIOPCIUncorrectableErrorBitFlowControlProtocol  = 13,
+    kIOPCIUncorrectableErrorBitCompletionTimeout    = 14,
+    kIOPCIUncorrectableErrorBitCompleterAbort       = 15,
+    kIOPCIUncorrectableErrorBitUnexpectedCompletion = 16,
+    kIOPCIUncorrectableErrorBitReceiverOverflow     = 17,
+    kIOPCIUncorrectableErrorBitMalformedTLP         = 18,
+    kIOPCIUncorrectableErrorBitECRC                 = 19,
+    kIOPCIUncorrectableErrorBitUnsupportedRequest   = 20,
+
+    kIOPCIUncorrectableErrorBitACSViolation          = 21,
+    kIOPCIUncorrectableErrorBitInternal              = 22,
+    kIOPCIUncorrectableErrorBitMCBlockedTLP          = 23,
+    kIOPCIUncorrectableErrorBitAtomicOpEgressBlocked = 24,
+    kIOPCIUncorrectableErrorBitTLPPrefixBlocked      = 25
+};
+
+enum
+{
+    kIOPCICorrectableErrorBitReceiver           = 0,
+    kIOPCICorrectableErrorBitBadTLP             = 6,
+    kIOPCICorrectableErrorBitBadDLLP            = 7,
+    kIOPCICorrectableErrorBitReplayNumRollover  = 8,
+    kIOPCICorrectableErrorBitReplayTimerTimeout = 12,
+    kIOPCICorrectableErrorBitAdvisoryNonFatal   = 13,
+    kIOPCICorrectableErrorBitCorrectedInternal  = 14,
+    kIOPCICorrectableErrorBitHeaderLogOverflow  = 15,
+};
+
+
+#endif /* IOPCIDefinitions_h */
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/PCIDriverKit.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/PCIDriverKit.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/PCIDriverKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/PCIDriverKit.h	2020-01-28 02:13:52.000000000 -0500
@@ -0,0 +1,35 @@
+/*
+ * Copyright (c) 2018-2019 Apple Inc. All rights reserved.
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
+#ifndef PCIDriverKit_h
+#define PCIDriverKit_h
+
+#include <PCIDriverKit/IOPCIFamilyDefinitions.h>
+#include <PCIDriverKit/IOPCIDevice.h>
+
+#endif /* PCIDriverKit_h */

```