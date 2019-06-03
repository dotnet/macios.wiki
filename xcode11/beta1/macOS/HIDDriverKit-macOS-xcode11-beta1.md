#HIDDriverKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/HIDDriverKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/HIDDriverKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/HIDDriverKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/HIDDriverKit.h	2019-05-22 17:08:42.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  HIDDriverKit.h
+//  HIDDriverKit
+//
+//  Created by yg on 12/5/18.
+//
+
+#import <DriverKit/DriverKit.h>
+
+//! Project version number for HIDDriverKit.
+extern double HIDDriverKitVersionNumber;
+
+//! Project version string for HIDDriverKit.
+extern const unsigned char HIDDriverKitVersionString[];
+
+// In this header, you should import all the public headers of your framework using statements like #import <HIDDriverKit/PublicHeader.h>
+
+#include <HIDDriverKit/IOHIDDeviceTypes.h>
+#include <HIDDriverKit/IOHIDDeviceKeys.h>
+#include <HIDDriverKit/IOHIDEventServiceTypes.h>
+#include <HIDDriverKit/IOHIDEventServiceKeys.h>
+#include <HIDDriverKit/IOHIDUsageTables.h>
+#include <HIDDriverKit/IOHIDDevice.h>
+#include <HIDDriverKit/IOHIDInterface.h>
+#include <HIDDriverKit/IOHIDEventService.h>
+#include <HIDDriverKit/IOUserHIDDevice.h>
+#include <HIDDriverKit/IOUserHIDEventService.h>
+#include <HIDDriverKit/IOUserHIDEventDriver.h>
+#include <HIDDriverKit/IOUserUSBHostHIDDevice.h>
+#include <HIDDriverKit/IOHIDElement.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h	2019-05-22 17:07:03.000000000 -0400
@@ -0,0 +1,268 @@
+/* iig(DriverKit-54.0.0.110.1) generated from IOHIDDevice.iig */
+
+/* IOHIDDevice.iig:1-16 */
+#if !__IIG
+#if KERNEL
+#include <IOKit/hid/IOHIDDevice.h>
+#endif
+#endif
+
+#ifndef _HIDDRIVERKIT_IOHIDDEVICE_H
+#define _HIDDRIVERKIT_IOHIDDEVICE_H
+
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <HIDDriverKit/IOHIDDeviceTypes.h>
+#include <DriverKit/IOTypes.h>
+
+class IOMemoryDescriptor;
+
+/* class IOHIDDevice IOHIDDevice.iig:17-106 */
+
+#define IOHIDDevice_KernelStart_ID            0xff0b791163823830ULL
+#define IOHIDDevice_KernelCompleteReport_ID            0xdb01a9b43a5e9a30ULL
+#define IOHIDDevice__ProcessReport_ID            0xd539b835ea14880fULL
+#define IOHIDDevice__SetProperty_ID            0xa6ee936a6065f6baULL
+#define IOHIDDevice_HandleReport_ID            0xc307c6b8732db3efULL
+#define IOHIDDevice_CompleteReport_ID            0xf2d80ecf6d8c6cb5ULL
+
+#define IOHIDDevice_KernelStart_Args \
+        IOService * provider
+
+#define IOHIDDevice_KernelCompleteReport_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint32_t actualByteCount
+
+#define IOHIDDevice__ProcessReport_Args \
+        HIDReportCommandType command, \
+        IOMemoryDescriptor * report, \
+        IOHIDReportType reportType, \
+        IOOptionBits options, \
+        uint32_t completionTimeout, \
+        OSAction * action
+
+#define IOHIDDevice__SetProperty_Args \
+        IOBufferMemoryDescriptor * serialization
+
+#define IOHIDDevice_HandleReport_Args \
+        uint64_t timestamp, \
+        IOMemoryDescriptor * report, \
+        uint32_t reportLength, \
+        IOHIDReportType reportType, \
+        IOOptionBits options
+
+#define IOHIDDevice_CompleteReport_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint32_t actualByteCount
+
+#define IOHIDDevice_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOHIDDevice * self, const IORPC rpc);\
+\
+    kern_return_t\
+    KernelStart(\
+        IOService * provider,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    KernelCompleteReport(\
+        OSAction * action,\
+        IOReturn status,\
+        uint32_t actualByteCount,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    _ProcessReport(\
+        HIDReportCommandType command,\
+        IOMemoryDescriptor * report,\
+        IOHIDReportType reportType,\
+        IOOptionBits options,\
+        uint32_t completionTimeout,\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    _SetProperty(\
+        IOBufferMemoryDescriptor * serialization,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    HandleReport(\
+        uint64_t timestamp,\
+        IOMemoryDescriptor * report,\
+        uint32_t reportLength,\
+        IOHIDReportType reportType,\
+        IOOptionBits options,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    CompleteReport(\
+        OSAction * action,\
+        IOReturn status,\
+        uint32_t actualByteCount,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    void\
+    _ProcessReport_Impl(IOHIDDevice__ProcessReport_Args);\
+\
+    void\
+    _SetProperty_Impl(IOHIDDevice__SetProperty_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    KernelStart_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDDevice::*func)(IOHIDDevice_KernelStart_Args));\
+\
+    kern_return_t\
+    KernelCompleteReport_Invoke(const IORPC rpc,\
+        void (IOHIDDevice::*func)(IOHIDDevice_KernelCompleteReport_Args));\
+\
+    kern_return_t\
+    _ProcessReport_Invoke(const IORPC rpc,\
+        void (IOHIDDevice::*func)(IOHIDDevice__ProcessReport_Args));\
+\
+    kern_return_t\
+    _SetProperty_Invoke(const IORPC rpc,\
+        void (IOHIDDevice::*func)(IOHIDDevice__SetProperty_Args));\
+\
+    kern_return_t\
+    HandleReport_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDDevice::*func)(IOHIDDevice_HandleReport_Args));\
+\
+    kern_return_t\
+    CompleteReport_Invoke(const IORPC rpc,\
+        void (IOHIDDevice::*func)(IOHIDDevice_CompleteReport_Args));\
+\
+
+
+#define IOHIDDevice_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    KernelStart_Impl(IOHIDDevice_KernelStart_Args);\
+\
+    void\
+    KernelCompleteReport_Impl(IOHIDDevice_KernelCompleteReport_Args);\
+\
+    kern_return_t\
+    HandleReport_Impl(IOHIDDevice_HandleReport_Args);\
+\
+
+
+#define IOHIDDevice_VirtualMethods \
+\
+public:\
+\
+    virtual kern_return_t\
+    getReport(\
+        IOMemoryDescriptor * report,\
+        IOHIDReportType reportType,\
+        IOOptionBits options,\
+        uint32_t completionTimeout,\
+        OSAction * action) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setReport(\
+        IOMemoryDescriptor * report,\
+        IOHIDReportType reportType,\
+        IOOptionBits options,\
+        uint32_t completionTimeout,\
+        OSAction * action) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    setProperty(\
+        OSObject * key,\
+        OSObject * value) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOHIDDeviceMetaClass;
+extern OSClassLoadInformation IOHIDDevice_Class;
+
+class IOHIDDeviceMetaClass : public OSMetaClass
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
+class IOHIDDeviceInterface : public OSInterface
+{
+public:
+    virtual kern_return_t
+    getReport(IOMemoryDescriptor * report,
+        IOHIDReportType reportType,
+        IOOptionBits options,
+        uint32_t completionTimeout,
+        OSAction * action) = 0;
+
+    virtual kern_return_t
+    setReport(IOMemoryDescriptor * report,
+        IOHIDReportType reportType,
+        IOOptionBits options,
+        uint32_t completionTimeout,
+        OSAction * action) = 0;
+
+    virtual void
+    setProperty(OSObject * key,
+        OSObject * value) = 0;
+
+};
+
+struct IOHIDDevice_IVars;
+struct IOHIDDevice_LocalIVars;
+
+class IOHIDDevice : public IOService, public IOHIDDeviceInterface
+{
+#if !KERNEL
+    friend class IOHIDDeviceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOHIDDevice_IVars * ivars;
+        IOHIDDevice_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOService;
+
+#if !KERNEL
+    IOHIDDevice_Methods
+    IOHIDDevice_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+
+/* IOHIDDevice.iig:157- */
+
+#endif /* ! _HIDDRIVERKIT_IOHIDDEVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.iig	2019-05-22 17:07:46.000000000 -0400
@@ -0,0 +1,159 @@
+#if !__IIG
+#if KERNEL
+#include <IOKit/hid/IOHIDDevice.h>
+#endif
+#endif
+
+#ifndef _HIDDRIVERKIT_IOHIDDEVICE_H
+#define _HIDDRIVERKIT_IOHIDDEVICE_H
+
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+#include <HIDDriverKit/IOHIDDeviceTypes.h>
+#include <DriverKit/IOTypes.h>
+
+class IOMemoryDescriptor;
+
+class KERNEL IOHIDDevice : public IOService
+{
+
+public:
+
+    /*!
+     * @function handleReport
+     * @abstract Handle an asynchronous report received from the HID device.
+     * @param report A memory descriptor that describes the report.
+     * @param reportType The type of report.
+     * @param options Options to specify the request. No options are
+     * currently defined, and the default value is 0.
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+
+    virtual kern_return_t HandleReport(uint64_t                  timestamp,
+                                       IOMemoryDescriptor        *report,
+                                       uint32_t                  reportLength,
+                                       IOHIDReportType           reportType = kIOHIDReportTypeInput,
+                                       IOOptionBits              options    = 0);
+
+
+    
+    /*!
+     * @function getReport
+     * @abstract Get a report from the HID device.
+     * @discussion A completion parameter may be added in the future.
+     * @param report A memory descriptor that describes the memory to store
+     * the report read from the HID device.
+     * @param reportType The report type.
+     * @param options The lower 8 bits will represent the Report ID.  The
+     * other 24 bits are options to specify the request.
+     * @param completionTimeout Specifies an amount of time (in ms) after which
+     * the command will be aborted if the entire command has not been completed.
+     * @param action Action to call CompleteReport when request completes. If omitted then
+     * getReport() executes synchronously, blocking until the request is complete.
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+    
+    virtual kern_return_t getReport(IOMemoryDescriptor      * report,
+                                    IOHIDReportType         reportType,
+                                    IOOptionBits            options,
+                                    uint32_t                completionTimeout,
+                                    OSAction                * action) LOCALONLY;
+    
+    
+    /*!
+     * @function setReport
+     * @abstract Send a report to the HID device.
+     * @discussion A completion parameter may be added in the future.
+     * @param report A memory descriptor that describes the report to send
+     * to the HID device.
+     * @param reportType The report type.
+     * @param options The lower 8 bits will represent the Report ID.  The
+     * other 24 bits are options to specify the request.
+     * @param completionTimeout Specifies an amount of time (in ms) after which
+     * the command will be aborted if the entire command has not been completed.
+     * @param action Action to call CompleteReport when request completes. If omitted then
+     * setReport() executes synchronously, blocking until the request is complete.
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+    
+    virtual kern_return_t setReport(IOMemoryDescriptor      * report,
+                                    IOHIDReportType         reportType,
+                                    IOOptionBits            options,
+                                    uint32_t                completionTimeout,
+                                    OSAction                * action) LOCALONLY;
+
+    
+protected:
+
+    /*!
+     * @brief       Complete async requests made with GetReport/SetReport
+     * @discussion  method should be called upon completion of GetReport/SetReport.
+     * @param       action   passed to GetReport/SetReport.
+     * @param       status   status of the completion.
+     * @param       actualByteCount   used buffer size of the buffer submitted with SetReport/GetReport.
+     * @return      none
+     */
+
+    virtual void  CompleteReport (OSAction            * action TARGET,
+                                  IOReturn            status,
+                                  uint32_t            actualByteCount) LOCAL = 0;
+
+    
+
+    virtual void setProperty (OSObject * key, OSObject * value) LOCALONLY;
+    
+public:
+  
+};
+
+class EXTENDS (IOHIDDevice) IOHIDDevicePrivate
+{
+    
+    virtual void _SetProperty (IOBufferMemoryDescriptor * serialization) LOCAL;
+    
+    /*!
+     * @brief      Process Get/Set repport requests fromn  kernel object
+     * @discussion  method called by kernel object to request processing GEt/Set report commands.
+     * @param       report      descriptor to store report data.
+     * @param       reportType  reprot type
+     * @param       options     options[0..7] contain report ID.
+     * @param       completionTimeout    completion timeout
+     * @param       action    asychronous handle
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+
+    virtual void  _ProcessReport (HIDReportCommandType       command,
+                                 IOMemoryDescriptor         * report,
+                                 IOHIDReportType            reportType,
+                                 IOOptionBits               options,
+                                 uint32_t                   completionTimeout,
+                                 OSAction                   * action TYPE (IOHIDDevice::CompleteReport)) LOCAL;
+    
+ 
+    /*!
+     * @brief       Complete async requests made with GetReport/SetReport
+     * @discussion  Method  represent kernel functionality associated with CompleteReport and should not be used directly
+     * @param       action  passed to GetReport/SetReport.
+     * @param       status  status of the completion.
+     * @param       actualByteCount   used buffer size of the buffer submitted with SetReport/GetReport.
+     * @return      none
+     */
+
+    virtual void KernelCompleteReport (OSAction             * action TYPE (IOHIDDevice::CompleteReport),
+                                       IOReturn             status,
+                                       uint32_t             actualByteCount);
+
+
+    /*!
+     * @brief       Start in kernel object that represent Device
+     * @discussion  Method  used to finalize initialization in kernel object once user space object initialization completed
+     * @param       provider   same object that passet to Start.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+
+    virtual kern_return_t KernelStart (IOService * provider);
+
+};
+
+
+#endif /* ! _HIDDRIVERKIT_IOHIDDEVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceKeys.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceKeys.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceKeys.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceKeys.h	2019-05-22 17:08:42.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceTypes.h	2019-05-24 21:06:06.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h	2019-05-22 17:08:42.000000000 -0400
@@ -0,0 +1,170 @@
+/* iig(DriverKit-54.0.0.110.1) generated from IOHIDElement.iig */
+
+/* IOHIDElement.iig:1-11 */
+#ifndef _HIDDRIVERKIT_IOHIDELEMENT_H
+#define _HIDDRIVERKIT_IOHIDELEMENT_H
+
+#include <DriverKit/OSContainer.h>  /* .iig include */ 
+#include <HIDDriverKit/IOHIDDeviceTypes.h>
+#include <DriverKit/IOTypes.h>
+
+class OSArray;
+class OSData;
+class IOHIDElement;
+
+/* class IOHIDElement IOHIDElement.iig:12-252 */
+
+
+#define IOHIDElement_Methods \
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
+#define IOHIDElement_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define IOHIDElement_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOHIDElementMetaClass;
+extern OSClassLoadInformation IOHIDElement_Class;
+
+class IOHIDElementMetaClass : public OSMetaClass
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
+class IOHIDElementInterface : public OSInterface
+{
+public:
+    virtual IOHIDElementCookie
+    getCookie() = 0;
+
+    virtual IOHIDElement *
+    getParentElement() = 0;
+
+    virtual OSArray *
+    getChildElements() = 0;
+
+    virtual IOHIDElementType
+    getType() = 0;
+
+    virtual IOHIDElementCollectionType
+    getCollectionType() = 0;
+
+    virtual uint32_t
+    getUsagePage() = 0;
+
+    virtual uint32_t
+    getUsage() = 0;
+
+    virtual uint32_t
+    getLogicalMin() = 0;
+
+    virtual uint32_t
+    getLogicalMax() = 0;
+
+    virtual uint32_t
+    getPhysicalMin() = 0;
+
+    virtual uint32_t
+    getPhysicalMax() = 0;
+
+    virtual uint32_t
+    getUnitExponent() = 0;
+
+    virtual uint32_t
+    getUnit() = 0;
+
+    virtual uint32_t
+    getReportSize() = 0;
+
+    virtual uint32_t
+    getReportCount() = 0;
+
+    virtual uint32_t
+    getReportID() = 0;
+
+    virtual uint32_t
+    getFlags() = 0;
+
+    virtual uint64_t
+    getTimeStamp() = 0;
+
+    virtual void
+    setValue(uint32_t value) = 0;
+
+    virtual void
+    setDataValue(OSData * value) = 0;
+
+    virtual uint32_t
+    getScaledValue(IOHIDValueScaleType type) = 0;
+
+    virtual IOFixed
+    getScaledFixedValue(IOHIDValueScaleType type) = 0;
+
+    virtual uint32_t
+    getValue(IOOptionBits options) = 0;
+
+    virtual OSData *
+    getDataValue(IOOptionBits options) = 0;
+
+    virtual IOReturn
+    commit(IOHIDElementCommitDirection direction) = 0;
+
+};
+
+struct IOHIDElement_IVars;
+struct IOHIDElement_LocalIVars;
+
+class IOHIDElement : public OSContainer, public IOHIDElementInterface
+{
+#if !KERNEL
+    friend class IOHIDElementMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOHIDElement_IVars * ivars;
+        IOHIDElement_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSContainer;
+
+#if !KERNEL
+    IOHIDElement_Methods
+    IOHIDElement_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOHIDElement.iig:254- */
+#endif /* _HIDDRIVERKIT_IOHIDELEMENT_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.iig	2019-05-22 17:06:49.000000000 -0400
@@ -0,0 +1,255 @@
+#ifndef _HIDDRIVERKIT_IOHIDELEMENT_H
+#define _HIDDRIVERKIT_IOHIDELEMENT_H
+
+#include <DriverKit/OSContainer.iig>
+#include <HIDDriverKit/IOHIDDeviceTypes.h>
+#include <DriverKit/IOTypes.h>
+
+class OSArray;
+class OSData;
+class IOHIDElement;
+
+class LOCALONLY IOHIDElement : public OSContainer
+{
+public:
+    /*!
+     * @function getCookie
+     *
+     * @result
+     * Returns the element cookie. The cookie is a unique identifier of the
+     * element.
+     */
+    virtual IOHIDElementCookie getCookie() = 0;
+    
+    /*!
+     * @function getParentElement
+     *
+     * @result
+     * Returns the parent element, if any.
+     */
+    virtual IOHIDElement *getParentElement() = 0;
+    
+    /*!
+     * @function getChildElements
+     *
+     * @result
+     * Returns an array of child elements, if any.
+     */
+    virtual OSArray *getChildElements() = 0;
+    
+    /*!
+     * @function getType
+     *
+     * @result
+     * Returns the element type. Types are defined by the IOHIDElementType
+     * enumerator in <IOKit/hid/IOHIDKeys.h>.
+     */
+    virtual IOHIDElementType getType() = 0;
+    
+    /*!
+     * @function getCollectionType
+     *
+     * @result
+     * Returns the element type. Types are defined by the
+     * IOHIDElementCollectionType enumerator in <IOKit/hid/IOHIDKeys.h>.
+     */
+    virtual IOHIDElementCollectionType getCollectionType() = 0;
+    
+    /*!
+     * @function getUsagePage
+     *
+     * @result
+     * Returns the element's usage page. Usage pages are defined in
+     * <IOKit/hid/IOHIDUsageTables.h>.
+     */
+    virtual uint32_t getUsagePage() = 0;
+    
+    /*!
+     * @function getUsage
+     *
+     * @result
+     * Returns the element's usage. Usages are defined in
+     * <IOKit/hid/IOHIDUsageTables.h>.
+     */
+    virtual uint32_t getUsage() = 0;
+    
+    /*!
+     * @function getLogicalMin
+     *
+     * @result
+     * Returns the element's logical minimum.
+     */
+    virtual uint32_t getLogicalMin() = 0;
+    
+    /*!
+     * @function getLogicalMax
+     *
+     * @result
+     * Returns the element's logical maximum.
+     */
+    virtual uint32_t getLogicalMax() = 0;
+    
+    /*!
+     * @function getPhysicalMin
+     *
+     * @result
+     * Returns the element's physical minimum.
+     */
+    virtual uint32_t getPhysicalMin() = 0;
+    
+    /*!
+     * @function getPhysicalMax
+     *
+     * @result
+     * Returns the element's physical maximum.
+     */
+    virtual uint32_t getPhysicalMax() = 0;
+    
+    /*!
+     * @function getUnitExponent
+     *
+     * @result
+     * Returns the element's unit exponent. The unit exponent value is defined
+     * in the USB HID spec.
+     */
+    virtual uint32_t getUnitExponent() = 0;
+    
+    /*!
+     * @function getUnit
+     *
+     * @result
+     * Returns the element's unit.  The unit value is defined in the USB HID
+     * spec.
+     */
+    virtual uint32_t getUnit() = 0;
+    
+    /*!
+     * @function getReportSize
+     *
+     * @result
+     * Returns the element's report size, in bits.
+     */
+    virtual uint32_t getReportSize() = 0;
+    
+    /*!
+     * @function getReportCount
+     *
+     * @result
+     * Returns the element's report count.
+     */
+    virtual uint32_t getReportCount() = 0;
+    
+    /*!
+     * @function getReportID
+     *
+     * @result
+     * Returns the element's report ID.
+     */
+    virtual uint32_t getReportID() = 0;
+    
+    /*!
+     * @function getFlags
+     *
+     * @result
+     * Returns the element's flags. Flags are defined in the IOHIDElementFlags
+     * enumerator in <IOKit/hid/IOHIDKeys.h>.
+     */
+    virtual uint32_t getFlags() = 0;
+    
+    /*!
+     * @function getTimeStamp
+     *
+     * @result
+     * Returns the element's timestamp.
+     */
+    virtual uint64_t getTimeStamp() = 0;
+    
+    /*!
+     * @function setValue
+     *
+     * @abstract
+     * Sets the value of the element. The value will not be propagated to the
+     * device until the commit() function is called.
+     *
+     * @param value
+     * The value to set.
+     */
+    virtual void setValue(uint32_t value) = 0;
+    
+    /*!
+     * @function setDataValue
+     *
+     * @abstract
+     * Sets the value of the element. The value will not be propagated to the
+     * device until the commit() function is called.
+     *
+     * @param value
+     * The value to set.
+     */
+    virtual void setDataValue(OSData *value) = 0;
+    
+    /*!
+     * @function getScaledValue
+     *
+     * @param type
+     * The scale type to use. Scale types are defined by the IOHIDValueScaleType
+     * enumerator in <IOKit/hid/IOHIDKeys.h>.
+     *
+     * @result
+     * Returns a scaled representation of the element value.
+     */
+    virtual uint32_t getScaledValue(IOHIDValueScaleType type) = 0;
+    
+    /*!
+     * @function getScaledFixedValue
+     *
+     * @param type
+     * The scale type to use. Scale types are defined by the IOHIDValueScaleType
+     * enumerator in <IOKit/hid/IOHIDKeys.h>.
+     *
+     * @result
+     * Returns a scaled, IOFixed representation of the element value.
+     */
+    virtual IOFixed getScaledFixedValue(IOHIDValueScaleType type) = 0;
+    
+    /*!
+     * @function getValue
+     *
+     * @param options
+     * Optional options to pass in. Options are defined in the IOHIDValueOptions
+     * enumerator in <IOKit/hid/IOHIDKeys.h>
+     *
+     * @result
+     * Returns the element value.
+     */
+    virtual uint32_t getValue(IOOptionBits options) = 0;
+    
+    /*!
+     * @function getDataValue
+     *
+     * @param options
+     * Optional options to pass in. Options are defined in the IOHIDValueOptions
+     * enumerator in <IOKit/hid/IOHIDKeys.h>
+     *
+     * @result
+     * Returns an OSData representation of the element value.
+     */
+    virtual OSData *getDataValue(IOOptionBits options) = 0;
+    
+    /*!
+     * @function commit
+     *
+     * @abstract
+     * Commits the element value to/from the device.
+     *
+     * @param direction
+     * The direction to commit the element. Directions are defined in the
+     * IOHIDElementCommitDirection enumerator in <IOKit/hid/IOHIDKeys.h>.
+     *
+     * @result
+     * Returns kIOReturnSuccess on success.
+     */
+    virtual IOReturn commit(IOHIDElementCommitDirection direction) = 0;
+};
+
+#endif /* _HIDDRIVERKIT_IOHIDELEMENT_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h	2019-05-22 17:07:03.000000000 -0400
@@ -0,0 +1,286 @@
+/* iig(DriverKit-54.0.0.110.1) generated from IOHIDEventService.iig */
+
+/* IOHIDEventService.iig:1-16 */
+#if !__IIG
+#if KERNEL
+#include <IOKit/hidevent/IOHIDEventService.h>
+#endif
+#endif
+
+#ifndef _HIDDRIVERKIT_IOHIDEVENTSERVICE_H
+#define _HIDDRIVERKIT_IOHIDEVENTSERVICE_H
+
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <DriverKit/IOTypes.h>
+
+class IOBufferMemoryDescriptor;
+class IOHIDEvent;
+
+/* class IOHIDEventService IOHIDEventService.iig:17-196 */
+
+#define IOHIDEventService_EventAvailable_ID            0xb6d3212b1068148aULL
+#define IOHIDEventService_SetEventMemory_ID            0xed62c58e8d2f64e7ULL
+#define IOHIDEventService_DispatchKeyboardEvent_ID            0xc68d55b208972672ULL
+#define IOHIDEventService_DispatchRelativePointerEvent_ID            0x93fd32cdf15513ddULL
+#define IOHIDEventService_DispatchAbsolutePointerEvent_ID            0xf67d76377eba22b4ULL
+#define IOHIDEventService_DispatchRelativeScrollWheelEvent_ID            0x994151fca1cd35a4ULL
+#define IOHIDEventService_KernelStart_ID            0xae2fd4b5293ad02aULL
+#define IOHIDEventService_SetLED_ID            0xfee475ac1384bab8ULL
+
+#define IOHIDEventService_EventAvailable_Args \
+        uint32_t length
+
+#define IOHIDEventService_SetEventMemory_Args \
+        IOBufferMemoryDescriptor * memory
+
+#define IOHIDEventService_DispatchKeyboardEvent_Args \
+        uint64_t timeStamp, \
+        uint32_t usagePage, \
+        uint32_t usage, \
+        uint32_t value, \
+        IOOptionBits options, \
+        bool repeat
+
+#define IOHIDEventService_DispatchRelativePointerEvent_Args \
+        uint64_t timeStamp, \
+        IOFixed dx, \
+        IOFixed dy, \
+        uint32_t buttonState, \
+        IOOptionBits options, \
+        bool accelerate
+
+#define IOHIDEventService_DispatchAbsolutePointerEvent_Args \
+        uint64_t timeStamp, \
+        IOFixed x, \
+        IOFixed y, \
+        uint32_t buttonState, \
+        IOOptionBits options, \
+        bool accelerate
+
+#define IOHIDEventService_DispatchRelativeScrollWheelEvent_Args \
+        uint64_t timeStamp, \
+        IOFixed dx, \
+        IOFixed dy, \
+        IOFixed dz, \
+        IOOptionBits options, \
+        bool accelerate
+
+#define IOHIDEventService_KernelStart_Args \
+        IOService * provider
+
+#define IOHIDEventService_SetLED_Args \
+        uint32_t usage, \
+        bool on
+
+#define IOHIDEventService_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOHIDEventService * self, const IORPC rpc);\
+\
+    kern_return_t\
+    EventAvailable(\
+        uint32_t length,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetEventMemory(\
+        IOBufferMemoryDescriptor * memory,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    DispatchKeyboardEvent(\
+        uint64_t timeStamp,\
+        uint32_t usagePage,\
+        uint32_t usage,\
+        uint32_t value,\
+        IOOptionBits options,\
+        bool repeat,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    DispatchRelativePointerEvent(\
+        uint64_t timeStamp,\
+        IOFixed dx,\
+        IOFixed dy,\
+        uint32_t buttonState,\
+        IOOptionBits options,\
+        bool accelerate,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    DispatchAbsolutePointerEvent(\
+        uint64_t timeStamp,\
+        IOFixed x,\
+        IOFixed y,\
+        uint32_t buttonState,\
+        IOOptionBits options,\
+        bool accelerate,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    DispatchRelativeScrollWheelEvent(\
+        uint64_t timeStamp,\
+        IOFixed dx,\
+        IOFixed dy,\
+        IOFixed dz,\
+        IOOptionBits options,\
+        bool accelerate,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    KernelStart(\
+        IOService * provider,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    SetLED(\
+        uint32_t usage,\
+        bool on,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    void\
+    SetLED_Impl(IOHIDEventService_SetLED_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    EventAvailable_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDEventService::*func)(IOHIDEventService_EventAvailable_Args));\
+\
+    kern_return_t\
+    SetEventMemory_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDEventService::*func)(IOHIDEventService_SetEventMemory_Args));\
+\
+    kern_return_t\
+    DispatchKeyboardEvent_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDEventService::*func)(IOHIDEventService_DispatchKeyboardEvent_Args));\
+\
+    kern_return_t\
+    DispatchRelativePointerEvent_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDEventService::*func)(IOHIDEventService_DispatchRelativePointerEvent_Args));\
+\
+    kern_return_t\
+    DispatchAbsolutePointerEvent_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDEventService::*func)(IOHIDEventService_DispatchAbsolutePointerEvent_Args));\
+\
+    kern_return_t\
+    DispatchRelativeScrollWheelEvent_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDEventService::*func)(IOHIDEventService_DispatchRelativeScrollWheelEvent_Args));\
+\
+    kern_return_t\
+    KernelStart_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDEventService::*func)(IOHIDEventService_KernelStart_Args));\
+\
+    kern_return_t\
+    SetLED_Invoke(const IORPC rpc,\
+        void (IOHIDEventService::*func)(IOHIDEventService_SetLED_Args));\
+\
+
+
+#define IOHIDEventService_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    EventAvailable_Impl(IOHIDEventService_EventAvailable_Args);\
+\
+    kern_return_t\
+    SetEventMemory_Impl(IOHIDEventService_SetEventMemory_Args);\
+\
+    kern_return_t\
+    DispatchKeyboardEvent_Impl(IOHIDEventService_DispatchKeyboardEvent_Args);\
+\
+    kern_return_t\
+    DispatchRelativePointerEvent_Impl(IOHIDEventService_DispatchRelativePointerEvent_Args);\
+\
+    kern_return_t\
+    DispatchAbsolutePointerEvent_Impl(IOHIDEventService_DispatchAbsolutePointerEvent_Args);\
+\
+    kern_return_t\
+    DispatchRelativeScrollWheelEvent_Impl(IOHIDEventService_DispatchRelativeScrollWheelEvent_Args);\
+\
+    kern_return_t\
+    KernelStart_Impl(IOHIDEventService_KernelStart_Args);\
+\
+
+
+#define IOHIDEventService_VirtualMethods \
+\
+public:\
+\
+    virtual void\
+    dispatchEvent(\
+        IOHIDEvent * event) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOHIDEventServiceMetaClass;
+extern OSClassLoadInformation IOHIDEventService_Class;
+
+class IOHIDEventServiceMetaClass : public OSMetaClass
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
+class IOHIDEventServiceInterface : public OSInterface
+{
+public:
+    virtual void
+    dispatchEvent(IOHIDEvent * event) = 0;
+
+};
+
+struct IOHIDEventService_IVars;
+struct IOHIDEventService_LocalIVars;
+
+class IOHIDEventService : public IOService, public IOHIDEventServiceInterface
+{
+#if !KERNEL
+    friend class IOHIDEventServiceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOHIDEventService_IVars * ivars;
+        IOHIDEventService_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOService;
+
+#if !KERNEL
+    IOHIDEventService_Methods
+    IOHIDEventService_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+
+/* IOHIDEventService.iig:205- */
+#endif /* ! _HIDDRIVERKIT_IOHIDEVENTSERVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.iig	2019-05-22 17:06:49.000000000 -0400
@@ -0,0 +1,206 @@
+#if !__IIG
+#if KERNEL
+#include <IOKit/hidevent/IOHIDEventService.h>
+#endif
+#endif
+
+#ifndef _HIDDRIVERKIT_IOHIDEVENTSERVICE_H
+#define _HIDDRIVERKIT_IOHIDEVENTSERVICE_H
+
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+#include <DriverKit/IOTypes.h>
+
+class IOBufferMemoryDescriptor;
+class IOHIDEvent;
+
+class KERNEL IOHIDEventService : public IOService
+{
+
+public:
+
+    /*!
+     * @function DispatchKeyboardEvent
+     *
+     * @abstract
+     * Dispatches a keyboard event with the provided usage page, usage, and
+     * value.
+     *
+     * @param timestamp
+     * The timestamp of the event.
+     *
+     * @param usagePage
+     * The usage page. Usage pages are defined in
+     * <IOKit/hid/IOHIDUsageTables.h>.
+     *
+     * @param usage
+     * The usage. Usages are defined in <IOKit/hid/IOHIDUsageTables.h>.
+     *
+     * @param value
+     * The value.
+     *
+     * @param options
+     * Optional option bits. Options are defined in the IOHIDKeyboardEventOptions
+     * enumerator in <IOKit/hid/IOHIDKeys.h>
+     *
+     * @param repeat
+     * Default behavior for keyboard events is to repeat keys if the key has been
+     * held down for a certain amount of time defined in system preferences. Pass
+     * in false to not apply key repeat logic to this event.
+     */
+    virtual kern_return_t DispatchKeyboardEvent(uint64_t timeStamp,
+                                                uint32_t usagePage,
+                                                uint32_t usage,
+                                                uint32_t value,
+                                                IOOptionBits options,
+                                                bool repeat = true);
+
+    /*!
+     * @function DispatchRelativePointerEvent
+     *
+     * @abstract
+     * Dispatches a relative pointer event.
+     *
+     * @param timestamp
+     * The timestamp of the event.
+     *
+     * @param dx
+     * The delta X value.
+     *
+     * @param dy
+     * The delta Y value.
+     *
+     * @param buttonState
+     * Current state of the buttons, if any.
+     *
+     * @param options
+     * Optional option bits.
+     *
+     * @param accelerate
+     * Pointer events are subject to an acceleration algorithm. Pass in false
+     * if you do not wish to have acceleration logic applied to the pointer event.
+     */
+    virtual kern_return_t DispatchRelativePointerEvent(uint64_t timeStamp,
+                                                       IOFixed dx,
+                                                       IOFixed dy,
+                                                       uint32_t buttonState,
+                                                       IOOptionBits options,
+                                                       bool accelerate = true);
+    
+    /*!
+     * @function DispatchAbsolutePointerEvent
+     *
+     * @abstract
+     * Dispatches an absolute pointer event.
+     *
+     * @param timeStamp
+     * The timestamp of the event.
+     *
+     * @param x
+     * An X value between 0 and 1.
+     *
+     * @param dy
+     * A Y value between 0 and 1.
+     *
+     * @param buttonState
+     * Current state of the buttons, if any.
+     *
+     * @param options
+     * Optional option bits.
+     *
+     * @param accelerate
+     * Pointer events are subject to an acceleration algorithm. Pass in false
+     * if you do not wish to have acceleration logic applied to the pointer event.
+     */
+    virtual kern_return_t DispatchAbsolutePointerEvent(uint64_t timeStamp,
+                                                       IOFixed x,
+                                                       IOFixed y,
+                                                       uint32_t buttonState,
+                                                       IOOptionBits options,
+                                                       bool accelerate = true);
+    
+    
+    /*!
+     * @function DispatchRelativeScrollWheelEvent
+     *
+     * @abstract
+     * Dispatches a relative scroll wheel event.
+     *
+     * @param timestamp
+     * The timestamp of the event.
+     *
+     * @param dx
+     * The delta X value.
+     *
+     * @param dy
+     * The delta Y value.
+     *
+     * @param dz
+     * The delta Z value.
+     *
+     * @param options
+     * Optional option bits.
+     *
+     * @param accelerate
+     * Scroll events are subject to an acceleration algorithm. Pass in false
+     * if you do not wish to have acceleration logic applied to the scroll event.
+     */
+    virtual kern_return_t DispatchRelativeScrollWheelEvent (uint64_t timeStamp,
+                                                            IOFixed dx,
+                                                            IOFixed dy,
+                                                            IOFixed dz,
+                                                            IOOptionBits options,
+                                                            bool accelerate = true);
+
+protected:
+    
+    /*!
+     * @function KernelStart
+     *
+     * @abstract
+     * Finalizes initialization of kernel object once user space object
+     * initialization is complete.
+     *
+     * @param provider
+     * The provider of the IOHIDEventService.
+     *
+     * @return
+     * Returns kIOReturnSuccess on success.
+     */
+    virtual kern_return_t KernelStart(IOService * provider);
+    
+    /*!
+     * @function SetLED
+     *
+     * @abstract
+     * Sets an LED on the service.
+     *
+     * @param usage
+     * The LED usage to set. LED usages can be found in
+     * <IOKit/hid/IOHIDUsageTables.h>.
+     *
+     * @param on
+     * Turn on or off the LED.
+     */
+    virtual void SetLED(uint32_t usage, bool on) LOCAL;
+    
+    /*!
+     * @function dispatchEvent
+     *
+     * @abstract
+     * Dispatches an event.
+     *
+     * @param event
+     * The IOHIDEvent to dispatch.
+     */
+    virtual void dispatchEvent(IOHIDEvent *event) LOCALONLY;
+};
+
+class EXTENDS (IOHIDEventService) IOHIDEventServicePrivate
+{
+    virtual kern_return_t SetEventMemory(IOBufferMemoryDescriptor *memory);
+    
+    virtual kern_return_t EventAvailable(uint32_t length);
+};
+
+#endif /* ! _HIDDRIVERKIT_IOHIDEVENTSERVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventServiceKeys.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventServiceKeys.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventServiceKeys.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventServiceKeys.h	2019-05-22 17:08:42.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventServiceTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventServiceTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventServiceTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventServiceTypes.h	2019-05-22 17:08:42.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h	2019-05-22 17:08:42.000000000 -0400
@@ -0,0 +1,342 @@
+/* iig(DriverKit-54.0.0.110.1) generated from IOHIDInterface.iig */
+
+/* IOHIDInterface.iig:1-23 */
+#if !__IIG
+#if KERNEL
+#include <IOKit/hid/IOHIDInterface.h>
+#endif
+#endif
+
+#ifndef _HIDDRIVERKIT_IOHIDINTERFACE_H
+#define _HIDDRIVERKIT_IOHIDINTERFACE_H
+
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */ 
+#include <DriverKit/IOBufferMemoryDescriptor.h>  /* .iig include */ 
+#include <HIDDriverKit/IOHIDDeviceTypes.h>
+#include <DriverKit/IOTypes.h>
+
+class OSArray;
+
+typedef struct IOHIDElementValueHeader {
+    uint32_t cookie;
+    uint32_t value[0];
+} IOHIDElementValueHeader;
+
+/* class IOHIDInterface IOHIDInterface.iig:24-237 */
+
+#define IOHIDInterface_GetElementValues_ID            0xc4a89d6fd6fd065cULL
+#define IOHIDInterface_SetElementValues_ID            0xf964ed7a299eb3a5ULL
+#define IOHIDInterface_GetSupportedCookies_ID            0xec13cf336ecceaccULL
+#define IOHIDInterface_ReportAvailable_ID            0xd46e690536704302ULL
+#define IOHIDInterface_AddReportToPool_ID            0xbe04e3d42572fd53ULL
+#define IOHIDInterface_Open_ID            0x9f3263b463025b4fULL
+#define IOHIDInterface_Close_ID            0x9bcf029fa80af1b5ULL
+#define IOHIDInterface_SetReport_ID            0xca9744a1af98f7dfULL
+#define IOHIDInterface_GetReport_ID            0xa8ccbd83dbbed4cdULL
+
+#define IOHIDInterface_GetElementValues_Args \
+        uint32_t count, \
+        IOMemoryDescriptor * elementValues
+
+#define IOHIDInterface_SetElementValues_Args \
+        uint32_t count, \
+        IOMemoryDescriptor * elementValues
+
+#define IOHIDInterface_GetSupportedCookies_Args \
+        IOBufferMemoryDescriptor ** cookies
+
+#define IOHIDInterface_ReportAvailable_Args \
+        uint64_t timestamp, \
+        uint32_t reportID, \
+        uint32_t reportLength, \
+        IOHIDReportType type, \
+        IOMemoryDescriptor * report, \
+        OSAction * action
+
+#define IOHIDInterface_AddReportToPool_Args \
+        IOBufferMemoryDescriptor * report
+
+#define IOHIDInterface_Open_Args \
+        IOOptionBits options, \
+        OSAction * action
+
+#define IOHIDInterface_Close_Args \
+        IOOptionBits options
+
+#define IOHIDInterface_SetReport_Args \
+        IOMemoryDescriptor * report, \
+        IOHIDReportType reportType, \
+        uint32_t reportID, \
+        IOOptionBits options
+
+#define IOHIDInterface_GetReport_Args \
+        IOMemoryDescriptor * report, \
+        IOHIDReportType reportType, \
+        uint32_t reportID, \
+        IOOptionBits options
+
+#define IOHIDInterface_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOHIDInterface * self, const IORPC rpc);\
+\
+    kern_return_t\
+    GetElementValues(\
+        uint32_t count,\
+        IOMemoryDescriptor * elementValues,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetElementValues(\
+        uint32_t count,\
+        IOMemoryDescriptor * elementValues,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetSupportedCookies(\
+        IOBufferMemoryDescriptor ** cookies,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    bool\
+    createElements(\
+);\
+\
+    void\
+    ReportAvailable(\
+        uint64_t timestamp,\
+        uint32_t reportID,\
+        uint32_t reportLength,\
+        IOHIDReportType type,\
+        IOMemoryDescriptor * report,\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    AddReportToPool(\
+        IOBufferMemoryDescriptor * report,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    Open(\
+        IOOptionBits options,\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    Close(\
+        IOOptionBits options,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetReport(\
+        IOMemoryDescriptor * report,\
+        IOHIDReportType reportType,\
+        uint32_t reportID,\
+        IOOptionBits options,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetReport(\
+        IOMemoryDescriptor * report,\
+        IOHIDReportType reportType,\
+        uint32_t reportID,\
+        IOOptionBits options,\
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
+    GetElementValues_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDInterface::*func)(IOHIDInterface_GetElementValues_Args));\
+\
+    kern_return_t\
+    SetElementValues_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDInterface::*func)(IOHIDInterface_SetElementValues_Args));\
+\
+    kern_return_t\
+    GetSupportedCookies_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDInterface::*func)(IOHIDInterface_GetSupportedCookies_Args));\
+\
+    kern_return_t\
+    ReportAvailable_Invoke(const IORPC rpc,\
+        void (IOHIDInterface::*func)(IOHIDInterface_ReportAvailable_Args));\
+\
+    kern_return_t\
+    AddReportToPool_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDInterface::*func)(IOHIDInterface_AddReportToPool_Args));\
+\
+    kern_return_t\
+    Open_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDInterface::*func)(IOHIDInterface_Open_Args));\
+\
+    kern_return_t\
+    Close_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDInterface::*func)(IOHIDInterface_Close_Args));\
+\
+    kern_return_t\
+    SetReport_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDInterface::*func)(IOHIDInterface_SetReport_Args));\
+\
+    kern_return_t\
+    GetReport_Invoke(const IORPC rpc,\
+        kern_return_t (IOHIDInterface::*func)(IOHIDInterface_GetReport_Args));\
+\
+
+
+#define IOHIDInterface_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    GetElementValues_Impl(IOHIDInterface_GetElementValues_Args);\
+\
+    kern_return_t\
+    SetElementValues_Impl(IOHIDInterface_SetElementValues_Args);\
+\
+    kern_return_t\
+    GetSupportedCookies_Impl(IOHIDInterface_GetSupportedCookies_Args);\
+\
+    kern_return_t\
+    AddReportToPool_Impl(IOHIDInterface_AddReportToPool_Args);\
+\
+    kern_return_t\
+    Open_Impl(IOHIDInterface_Open_Args);\
+\
+    kern_return_t\
+    Close_Impl(IOHIDInterface_Close_Args);\
+\
+    kern_return_t\
+    SetReport_Impl(IOHIDInterface_SetReport_Args);\
+\
+    kern_return_t\
+    GetReport_Impl(IOHIDInterface_GetReport_Args);\
+\
+
+
+#define IOHIDInterface_VirtualMethods \
+\
+public:\
+\
+    virtual kern_return_t\
+    getElementValues(\
+        OSArray * elements) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setElementValues(\
+        OSArray * elements) APPLE_KEXT_OVERRIDE;\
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
+    processReport(\
+        uint64_t timestamp,\
+        uint8_t * report,\
+        uint32_t reportLength,\
+        IOHIDReportType type,\
+        uint32_t reportID) APPLE_KEXT_OVERRIDE;\
+\
+    virtual OSArray *\
+    getElements(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    commitElements(\
+        OSArray * elements,\
+        IOHIDElementCommitDirection direction) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOHIDInterfaceMetaClass;
+extern OSClassLoadInformation IOHIDInterface_Class;
+
+class IOHIDInterfaceMetaClass : public OSMetaClass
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
+class IOHIDInterfaceInterface : public OSInterface
+{
+public:
+    virtual kern_return_t
+    getElementValues(OSArray * elements) = 0;
+
+    virtual kern_return_t
+    setElementValues(OSArray * elements) = 0;
+
+    virtual void
+    processReport(uint64_t timestamp,
+        uint8_t * report,
+        uint32_t reportLength,
+        IOHIDReportType type,
+        uint32_t reportID) = 0;
+
+    virtual OSArray *
+    getElements() = 0;
+
+    virtual kern_return_t
+    commitElements(OSArray * elements,
+        IOHIDElementCommitDirection direction) = 0;
+
+};
+
+struct IOHIDInterface_IVars;
+struct IOHIDInterface_LocalIVars;
+
+class IOHIDInterface : public IOService, public IOHIDInterfaceInterface
+{
+#if !KERNEL
+    friend class IOHIDInterfaceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOHIDInterface_IVars * ivars;
+        IOHIDInterface_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOService;
+
+#if !KERNEL
+    IOHIDInterface_Methods
+    IOHIDInterface_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+
+/* IOHIDInterface.iig:254- */
+#endif /* ! _HIDDRIVERKIT_IOHIDINTERFACE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.iig	2019-05-22 17:07:46.000000000 -0400
@@ -0,0 +1,255 @@
+#if !__IIG
+#if KERNEL
+#include <IOKit/hid/IOHIDInterface.h>
+#endif
+#endif
+
+#ifndef _HIDDRIVERKIT_IOHIDINTERFACE_H
+#define _HIDDRIVERKIT_IOHIDINTERFACE_H
+
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+#include <DriverKit/IOMemoryDescriptor.iig>
+#include <DriverKit/IOBufferMemoryDescriptor.iig>
+#include <HIDDriverKit/IOHIDDeviceTypes.h>
+#include <DriverKit/IOTypes.h>
+
+class OSArray;
+
+typedef struct IOHIDElementValueHeader {
+    uint32_t cookie;
+    uint32_t value[0];
+} IOHIDElementValueHeader;
+
+class KERNEL IOHIDInterface : public IOService
+{
+public:
+    /*!
+     * @function init
+     *
+     * @abstract
+     * Initializes IOHIDInterface object.
+     *
+     * @return
+     * true on success.
+     */
+    virtual bool init() override;
+    
+    /*!
+     * @function free
+     *
+     * @abstract
+     * frees the IOHIDInterface object.
+     */
+    virtual void free() override;
+    
+    /*!
+     * @function ReportAvailable
+     *
+     * @abstract
+     * Callback invoked when an input report is received from the device.
+     *
+     * @param timestamp
+     * The timestamp of the report.
+     *
+     * @param reportID
+     * The report ID.
+     *
+     * @param reportLength
+     * The length of the report.
+     *
+     * @param type
+     * The report type.
+     *
+     * @param report
+     * A memory descriptor that describes the report.
+     *
+     * @param action
+     * The OSAction object that will handle the asynchronous report callback.
+     */
+    virtual void ReportAvailable(uint64_t timestamp,
+                                 uint32_t reportID,
+                                 uint32_t reportLength,
+                                 IOHIDReportType type,
+                                 IOMemoryDescriptor *report,
+                                 OSAction *action TARGET) LOCAL = 0;
+    
+    /*!
+     * @function AddReportToPool
+     *
+     * @abstract
+     * Adds a memory descriptor to the report pool.
+     *
+     * @param report
+     * A memory descriptor large enough to hold input reports.
+     *
+     * @return
+     * Returns kIOReturnSuccess on success.
+     */
+    virtual kern_return_t AddReportToPool(IOBufferMemoryDescriptor *report);
+    
+    /*!
+     * @function Open
+     *
+     * @abstract
+     * Opens the interface in order to receive input reports.
+     *
+     * @param options
+     * Options to pass to the interface.
+     *
+     * @param action
+     * The OSAction object that will handle the asynchronous report callback.
+     *
+     * @return
+     * Returns kIOReturnSucess on sucess.
+     */
+    virtual kern_return_t Open(IOOptionBits options,
+                               OSAction *action TYPE(ReportAvailable));
+    
+    /*!
+     * @function Close
+     *
+     * @abstract
+     * Closes the IOHIDInterface, stopping invocation of report callbacks.
+     *
+     * @param options
+     * Options to pass to the interface.
+     *
+     * @return
+     * Returns kIOReturnSucess on sucess.
+     */
+    virtual kern_return_t Close(IOOptionBits options);
+    
+    /*!
+     * @function SetReport
+     *
+     * @abstract
+     * Send a report to the HID device.
+     *
+     * @param report
+     * A memory descriptor that describes the report to send
+     * to the HID device.
+     *
+     * @param reportType
+     * The report type.
+     *
+     * @param reportID
+     * the report ID.
+     *
+     * @param options
+     * The lower 8 bits will represent the Report ID. The other 24 bits are
+     * options to specify the request.
+     *
+     * @return
+     * Returns kIOReturnSucess on sucess.
+     */
+    virtual kern_return_t SetReport (IOMemoryDescriptor *        report,
+                                     IOHIDReportType             reportType,
+                                     uint32_t                    reportID            = 0,
+                                     IOOptionBits                options             = 0);
+    
+    /*!
+     * @function GetReport
+     *
+     * @abstract
+     * Get a report from the HID device.
+     *
+     * @param report
+     * A memory descriptor that describes the memory to store the report read
+     * from the HID device.
+     *
+     * @param reportType
+     * The report type.
+     *
+     * @param reportID
+     * The report ID.
+     *
+     * @param options
+     * The lower 8 bits will represent the Report ID. The other 24 bits are
+     * options to specify the request.
+     *
+     * @return
+     * Returns kIOReturnSucess on sucess.
+     */
+    virtual kern_return_t GetReport (IOMemoryDescriptor *        report,
+                                     IOHIDReportType             reportType,
+                                     uint32_t                    reportID            = 0,
+                                     IOOptionBits                options             = 0);
+    
+    /*!
+     * @function processReport
+     *
+     * @abstract
+     * Processes the report received from the HandleReportCallback function.
+     * Will update all element values (returned from the getElements function)
+     * from the new report data.
+     *
+     * @param timestamp
+     * The timestamp of the report.
+     *
+     * @param report
+     * Bytes that describes the report.
+     *
+     * @param reportLength
+     * The length of the report.
+     *
+     * @param type
+     * The report type.
+     *
+     * @param reportID
+     * The report ID.
+     */
+    virtual void processReport(uint64_t timestamp,
+                               uint8_t *report,
+                               uint32_t reportLength,
+                               IOHIDReportType type,
+                               uint32_t reportID) LOCALONLY;
+    
+    /*!
+     * @function getElements
+     *
+     * @abstract
+     * Returns an array of IOHIDElement objects. The element values will be
+     * updates on calls to the processReport() function.
+     *
+     * @return
+     * Returns an array of IOHIDElement objects.
+     */
+    virtual OSArray *getElements() LOCALONLY;
+    
+    /*!
+     * @function commitElements
+     *
+     * @abstract
+     * Commits an array of IOHIDElements to/from the device.
+     *
+     * @param elements
+     * An array of IOHIDElement objects. 
+     *
+     * @param direction
+     * The direction to commit the elements. Directions are defined in the
+     * IOHIDElementCommitDirection enumerator in <IOKit/hid/IOHIDKeys.h>.
+     *
+     * @result
+     * Returns kIOReturnSuccess on success.
+     */
+    virtual kern_return_t commitElements(OSArray *elements,
+                                         IOHIDElementCommitDirection direction) LOCALONLY;
+};
+
+class EXTENDS (IOHIDInterface) IOHIDInterfacePrivate
+{
+    bool createElements() LOCALONLY;
+    
+    virtual kern_return_t GetSupportedCookies(IOBufferMemoryDescriptor **cookies);
+    
+    virtual kern_return_t setElementValues(OSArray *elements) LOCALONLY;
+    
+    virtual kern_return_t getElementValues(OSArray *elements) LOCALONLY;
+    
+    virtual kern_return_t SetElementValues(uint32_t count, IOMemoryDescriptor *elementValues);
+    
+    virtual kern_return_t GetElementValues(uint32_t count, IOMemoryDescriptor *elementValues);
+};
+
+#endif /* ! _HIDDRIVERKIT_IOHIDINTERFACE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h	2019-05-22 17:08:42.000000000 -0400
@@ -0,0 +1,2585 @@
+/*
+ * @APPLE_LICENSE_HEADER_START@
+ * 
+ * Copyright (c) 1999-2003 Apple Computer, Inc.  All Rights Reserved.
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
+#ifndef _IOHIDUSAGETABLES_H
+#define _IOHIDUSAGETABLES_H
+
+/* ******************************************************************************************
+ * HID Usage Tables
+ *
+ * The following constants are from the USB 'HID Usage Tables' specification, revision 1.1rc3
+ * ****************************************************************************************** */
+
+
+/* Usage Pages */
+enum
+{
+    kHIDPage_Undefined              = 0x00,
+    kHIDPage_GenericDesktop         = 0x01,
+    kHIDPage_Simulation             = 0x02,
+    kHIDPage_VR                     = 0x03,
+    kHIDPage_Sport                  = 0x04,
+    kHIDPage_Game                   = 0x05,
+    kHIDPage_GenericDeviceControls  = 0x06,
+    kHIDPage_KeyboardOrKeypad       = 0x07,    /* USB Device Class Definition for Human Interface Devices (HID). Note: the usage type for all key codes is Selector (Sel). */
+    kHIDPage_LEDs                   = 0x08,
+    kHIDPage_Button                 = 0x09,
+    kHIDPage_Ordinal                = 0x0A,
+    kHIDPage_Telephony              = 0x0B,
+    kHIDPage_Consumer               = 0x0C,
+    kHIDPage_Digitizer              = 0x0D,
+    /* Reserved 0x0E */
+    kHIDPage_PID                    = 0x0F,    /* USB Physical Interface Device definitions for force feedback and related devices. */
+    kHIDPage_Unicode                = 0x10,
+    /* Reserved 0x11 - 0x13 */
+    kHIDPage_AlphanumericDisplay    = 0x14,
+    /* Reserved 0x15 - 0x1F */
+    kHIDPage_Sensor                 = 0x20,
+    /* Reserved 0x21 - 0x7f */
+    kHIDPage_Monitor                = 0x80,
+    kHIDPage_MonitorEnumerated      = 0x81,
+    kHIDPage_MonitorVirtual         = 0x82,
+    kHIDPage_MonitorReserved        = 0x83,
+    /* Power 0x84 - 0x87     USB Device Class Definition for Power Devices */
+    kHIDPage_PowerDevice            = 0x84,                 /* Power Device Page */
+    kHIDPage_BatterySystem          = 0x85,                 /* Battery System Page */
+    kHIDPage_PowerReserved          = 0x86,
+    kHIDPage_PowerReserved2         = 0x87,
+    /* Reserved 0x88 - 0x8B */
+    kHIDPage_BarCodeScanner         = 0x8C,    /* (Point of Sale) USB Device Class Definition for Bar Code Scanner Devices */
+    kHIDPage_WeighingDevice         = 0x8D,    /* (Point of Sale) USB Device Class Definition for Weighing Devices */
+    kHIDPage_Scale                  = 0x8D,    /* (Point of Sale) USB Device Class Definition for Scale Devices */
+    kHIDPage_MagneticStripeReader   = 0x8E,
+    /* ReservedPointofSalepages 0x8F */
+    kHIDPage_CameraControl          = 0x90,    /* USB Device Class Definition for Image Class Devices */
+    kHIDPage_Arcade                 = 0x91,    /* OAAF Definitions for arcade and coinop related Devices */
+    /* Reserved 0x92 - 0xFEFF */
+    /* VendorDefined 0xFF00 - 0xFFFF */
+    kHIDPage_VendorDefinedStart     = 0xFF00
+};
+
+/* Undefined Usage for all usage pages */
+enum
+{
+    kHIDUsage_Undefined    = 0x00
+};
+
+/* GenericDesktop Page (0x01) */
+enum
+{
+    kHIDUsage_GD_Pointer    = 0x01,    /* Physical Collection */
+    kHIDUsage_GD_Mouse    = 0x02,    /* Application Collection */
+    /* 0x03 Reserved */
+    kHIDUsage_GD_Joystick    = 0x04,    /* Application Collection */
+    kHIDUsage_GD_GamePad    = 0x05,    /* Application Collection */
+    kHIDUsage_GD_Keyboard    = 0x06,    /* Application Collection */
+    kHIDUsage_GD_Keypad    = 0x07,    /* Application Collection */
+    kHIDUsage_GD_MultiAxisController    = 0x08,    /* Application Collection */
+    kHIDUsage_GD_TabletPCSystemControls    = 0x09,    /* Application Collection */
+    kHIDUsage_GD_AssistiveControl    = 0x0A,    /* Application Collection */
+    kHIDUsage_GD_SpatialController    = 0x0F,    /* Application Collection */
+    kHIDUsage_GD_AssistiveControlCompatible    = 0x10,    /* Application Collection */
+    /* 0x0B - 0x2F Reserved */
+    kHIDUsage_GD_X    = 0x30,    /* Dynamic Value */
+    kHIDUsage_GD_Y    = 0x31,    /* Dynamic Value */
+    kHIDUsage_GD_Z    = 0x32,    /* Dynamic Value */
+    kHIDUsage_GD_Rx    = 0x33,    /* Dynamic Value */
+    kHIDUsage_GD_Ry    = 0x34,    /* Dynamic Value */
+    kHIDUsage_GD_Rz    = 0x35,    /* Dynamic Value */
+    kHIDUsage_GD_Slider    = 0x36,    /* Dynamic Value */
+    kHIDUsage_GD_Dial    = 0x37,    /* Dynamic Value */
+    kHIDUsage_GD_Wheel    = 0x38,    /* Dynamic Value */
+    kHIDUsage_GD_Hatswitch    = 0x39,    /* Dynamic Value */
+    kHIDUsage_GD_CountedBuffer    = 0x3A,    /* Logical Collection */
+    kHIDUsage_GD_ByteCount    = 0x3B,    /* Dynamic Value */
+    kHIDUsage_GD_MotionWakeup    = 0x3C,    /* One-Shot Control */
+    kHIDUsage_GD_Start    = 0x3D,    /* On/Off Control */
+    kHIDUsage_GD_Select    = 0x3E,    /* On/Off Control */
+    /* 0x3F Reserved */
+    kHIDUsage_GD_Vx    = 0x40,    /* Dynamic Value */
+    kHIDUsage_GD_Vy    = 0x41,    /* Dynamic Value */
+    kHIDUsage_GD_Vz    = 0x42,    /* Dynamic Value */
+    kHIDUsage_GD_Vbrx    = 0x43,    /* Dynamic Value */
+    kHIDUsage_GD_Vbry    = 0x44,    /* Dynamic Value */
+    kHIDUsage_GD_Vbrz    = 0x45,    /* Dynamic Value */
+    kHIDUsage_GD_Vno    = 0x46,    /* Dynamic Value */
+    /* 0x47 - 0x7F Reserved */
+    kHIDUsage_GD_SystemControl    = 0x80,    /* Application Collection */
+    kHIDUsage_GD_SystemPowerDown    = 0x81,    /* One-Shot Control */
+    kHIDUsage_GD_SystemSleep    = 0x82,    /* One-Shot Control */
+    kHIDUsage_GD_SystemWakeUp    = 0x83,    /* One-Shot Control */
+    kHIDUsage_GD_SystemContextMenu    = 0x84,    /* One-Shot Control */
+    kHIDUsage_GD_SystemMainMenu    = 0x85,    /* One-Shot Control */
+    kHIDUsage_GD_SystemAppMenu    = 0x86,    /* One-Shot Control */
+    kHIDUsage_GD_SystemMenuHelp    = 0x87,    /* One-Shot Control */
+    kHIDUsage_GD_SystemMenuExit    = 0x88,    /* One-Shot Control */
+    kHIDUsage_GD_SystemMenuSelect    = 0x89,    /* Selector */
+    kHIDUsage_GD_SystemMenu    = kHIDUsage_GD_SystemMenuSelect,    /* Selector */
+    kHIDUsage_GD_SystemMenuRight    = 0x8A,    /* Re-Trigger Control */
+    kHIDUsage_GD_SystemMenuLeft    = 0x8B,    /* Re-Trigger Control */
+    kHIDUsage_GD_SystemMenuUp    = 0x8C,    /* Re-Trigger Control */
+    kHIDUsage_GD_SystemMenuDown    = 0x8D,    /* Re-Trigger Control */
+    /* 0x8E - 0x8F Reserved */
+    kHIDUsage_GD_DPadUp    = 0x90,    /* On/Off Control */
+    kHIDUsage_GD_DPadDown    = 0x91,    /* On/Off Control */
+    kHIDUsage_GD_DPadRight    = 0x92,    /* On/Off Control */
+    kHIDUsage_GD_DPadLeft    = 0x93,    /* On/Off Control */
+    kHIDUsage_GD_IndexTrigger    = 0x94,    /* On/Off Control */
+    kHIDUsage_GD_PalmTrigger    = 0x95,    /* On/Off Control */
+    kHIDUsage_GD_Thumbstick    = 0x96,    /* On/Off Control */
+    /* 0x94 - 0xFFFF Reserved */
+    kHIDUsage_GD_Reserved = 0xFFFF
+};
+
+/* Simulation Page (0x02) */
+/* This section provides detailed descriptions of the usages employed by simulation devices. */
+enum
+{
+    kHIDUsage_Sim_FlightSimulationDevice    = 0x01,    /* Application Collection */
+    kHIDUsage_Sim_AutomobileSimulationDevice    = 0x02,    /* Application Collection */
+    kHIDUsage_Sim_TankSimulationDevice    = 0x03,    /* Application Collection */
+    kHIDUsage_Sim_SpaceshipSimulationDevice    = 0x04,    /* Application Collection */
+    kHIDUsage_Sim_SubmarineSimulationDevice    = 0x05,    /* Application Collection */
+    kHIDUsage_Sim_SailingSimulationDevice    = 0x06,    /* Application Collection */
+    kHIDUsage_Sim_MotorcycleSimulationDevice    = 0x07,    /* Application Collection */
+    kHIDUsage_Sim_SportsSimulationDevice    = 0x08,    /* Application Collection */
+    kHIDUsage_Sim_AirplaneSimulationDevice    = 0x09,    /* Application Collection */
+    kHIDUsage_Sim_HelicopterSimulationDevice    = 0x0A,    /* Application Collection */
+    kHIDUsage_Sim_MagicCarpetSimulationDevice    = 0x0B,    /* Application Collection */
+    kHIDUsage_Sim_BicycleSimulationDevice    = 0x0C,    /* Application Collection */
+    /* 0x0D - 0x1F Reserved */
+    kHIDUsage_Sim_FlightControlStick    = 0x20,    /* Application Collection */
+    kHIDUsage_Sim_FlightStick    = 0x21,    /* Application Collection */
+    kHIDUsage_Sim_CyclicControl    = 0x22,    /* Physical Collection */
+    kHIDUsage_Sim_CyclicTrim    = 0x23,    /* Physical Collection */
+    kHIDUsage_Sim_FlightYoke    = 0x24,    /* Application Collection */
+    kHIDUsage_Sim_TrackControl    = 0x25,    /* Physical Collection */
+    /* 0x26 - 0xAF Reserved */
+    kHIDUsage_Sim_Aileron    = 0xB0,    /* Dynamic Value */
+    kHIDUsage_Sim_AileronTrim    = 0xB1,    /* Dynamic Value */
+    kHIDUsage_Sim_AntiTorqueControl    = 0xB2,    /* Dynamic Value */
+    kHIDUsage_Sim_AutopilotEnable    = 0xB3,    /* On/Off Control */
+    kHIDUsage_Sim_ChaffRelease    = 0xB4,    /* One-Shot Control */
+    kHIDUsage_Sim_CollectiveControl    = 0xB5,    /* Dynamic Value */
+    kHIDUsage_Sim_DiveBrake    = 0xB6,    /* Dynamic Value */
+    kHIDUsage_Sim_ElectronicCountermeasures    = 0xB7,    /* On/Off Control */
+    kHIDUsage_Sim_Elevator    = 0xB8,    /* Dynamic Value */
+    kHIDUsage_Sim_ElevatorTrim    = 0xB9,    /* Dynamic Value */
+    kHIDUsage_Sim_Rudder    = 0xBA,    /* Dynamic Value */
+    kHIDUsage_Sim_Throttle    = 0xBB,    /* Dynamic Value */
+    kHIDUsage_Sim_FlightCommunications    = 0xBC,    /* On/Off Control */
+    kHIDUsage_Sim_FlareRelease    = 0xBD,    /* One-Shot Control */
+    kHIDUsage_Sim_LandingGear    = 0xBE,    /* On/Off Control */
+    kHIDUsage_Sim_ToeBrake    = 0xBF,    /* Dynamic Value */
+    kHIDUsage_Sim_Trigger    = 0xC0,    /* Momentary Control */
+    kHIDUsage_Sim_WeaponsArm    = 0xC1,    /* On/Off Control */
+    kHIDUsage_Sim_Weapons    = 0xC2,    /* Selector */
+    kHIDUsage_Sim_WingFlaps    = 0xC3,    /* Dynamic Value */
+    kHIDUsage_Sim_Accelerator    = 0xC4,    /* Dynamic Value */
+    kHIDUsage_Sim_Brake    = 0xC5,    /* Dynamic Value */
+    kHIDUsage_Sim_Clutch    = 0xC6,    /* Dynamic Value */
+    kHIDUsage_Sim_Shifter    = 0xC7,    /* Dynamic Value */
+    kHIDUsage_Sim_Steering    = 0xC8,    /* Dynamic Value */
+    kHIDUsage_Sim_TurretDirection    = 0xC9,    /* Dynamic Value */
+    kHIDUsage_Sim_BarrelElevation    = 0xCA,    /* Dynamic Value */
+    kHIDUsage_Sim_DivePlane    = 0xCB,    /* Dynamic Value */
+    kHIDUsage_Sim_Ballast    = 0xCC,    /* Dynamic Value */
+    kHIDUsage_Sim_BicycleCrank    = 0xCD,    /* Dynamic Value */
+    kHIDUsage_Sim_HandleBars    = 0xCE,    /* Dynamic Value */
+    kHIDUsage_Sim_FrontBrake    = 0xCF,    /* Dynamic Value */
+    kHIDUsage_Sim_RearBrake    = 0xD0,    /* Dynamic Value */
+    /* 0xD1 - 0xFFFF Reserved */
+    kHIDUsage_Sim_Reserved = 0xFFFF
+};
+
+/* VR Page (0x03) */
+/* Virtual Reality controls depend on designators to identify the individual controls. Most of the following are */
+/* usages are applied to the collections of entities that comprise the actual device. */
+enum
+{
+    kHIDUsage_VR_Belt    = 0x01,    /* Application Collection */
+    kHIDUsage_VR_BodySuit    = 0x02,    /* Application Collection */
+    kHIDUsage_VR_Flexor    = 0x03,    /* Physical Collection */
+    kHIDUsage_VR_Glove    = 0x04,    /* Application Collection */
+    kHIDUsage_VR_HeadTracker    = 0x05,    /* Physical Collection */
+    kHIDUsage_VR_HeadMountedDisplay    = 0x06,    /* Application Collection */
+    kHIDUsage_VR_HandTracker    = 0x07,    /* Application Collection */
+    kHIDUsage_VR_Oculometer    = 0x08,    /* Application Collection */
+    kHIDUsage_VR_Vest    = 0x09,    /* Application Collection */
+    kHIDUsage_VR_AnimatronicDevice    = 0x0A,    /* Application Collection */
+    /* 0x0B - 0x1F Reserved */
+    kHIDUsage_VR_StereoEnable    = 0x20,    /* On/Off Control */
+    kHIDUsage_VR_DisplayEnable    = 0x21,    /* On/Off Control */
+    /* 0x22 - 0xFFFF Reserved */
+    kHIDUsage_VR_Reserved = 0xFFFF
+};
+
+/* Sport Page (0x04) */
+enum
+{
+    kHIDUsage_Sprt_BaseballBat    = 0x01,    /* Application Collection */
+    kHIDUsage_Sprt_GolfClub    = 0x02,    /* Application Collection */
+    kHIDUsage_Sprt_RowingMachine    = 0x03,    /* Application Collection */
+    kHIDUsage_Sprt_Treadmill    = 0x04,    /* Application Collection */
+    /* 0x05 - 0x2F Reserved */
+    kHIDUsage_Sprt_Oar    = 0x30,    /* Dynamic Value */
+    kHIDUsage_Sprt_Slope    = 0x31,    /* Dynamic Value */
+    kHIDUsage_Sprt_Rate    = 0x32,    /* Dynamic Value */
+    kHIDUsage_Sprt_StickSpeed    = 0x33,    /* Dynamic Value */
+    kHIDUsage_Sprt_StickFaceAngle    = 0x34,    /* Dynamic Value */
+    kHIDUsage_Sprt_StickHeelOrToe    = 0x35,    /* Dynamic Value */
+    kHIDUsage_Sprt_StickFollowThrough    = 0x36,    /* Dynamic Value */
+    kHIDUsage_Sprt_StickTempo    = 0x37,    /* Dynamic Value */
+    kHIDUsage_Sprt_StickType    = 0x38,    /* Named Array */
+    kHIDUsage_Sprt_StickHeight    = 0x39,    /* Dynamic Value */
+    /* 0x3A - 0x4F Reserved */
+    kHIDUsage_Sprt_Putter    = 0x50,    /* Selector */
+    kHIDUsage_Sprt_1Iron    = 0x51,    /* Selector */
+    kHIDUsage_Sprt_2Iron    = 0x52,    /* Selector */
+    kHIDUsage_Sprt_3Iron    = 0x53,    /* Selector */
+    kHIDUsage_Sprt_4Iron    = 0x54,    /* Selector */
+    kHIDUsage_Sprt_5Iron    = 0x55,    /* Selector */
+    kHIDUsage_Sprt_6Iron    = 0x56,    /* Selector */
+    kHIDUsage_Sprt_7Iron    = 0x57,    /* Selector */
+    kHIDUsage_Sprt_8Iron    = 0x58,    /* Selector */
+    kHIDUsage_Sprt_9Iron    = 0x59,    /* Selector */
+    kHIDUsage_Sprt_10Iron    = 0x5A,    /* Selector */
+    kHIDUsage_Sprt_11Iron    = 0x5B,    /* Selector */
+    kHIDUsage_Sprt_SandWedge    = 0x5C,    /* Selector */
+    kHIDUsage_Sprt_LoftWedge    = 0x5D,    /* Selector */
+    kHIDUsage_Sprt_PowerWedge    = 0x5E,    /* Selector */
+    kHIDUsage_Sprt_1Wood    = 0x5F,    /* Selector */
+    kHIDUsage_Sprt_3Wood    = 0x60,    /* Selector */
+    kHIDUsage_Sprt_5Wood    = 0x61,    /* Selector */
+    kHIDUsage_Sprt_7Wood    = 0x62,    /* Selector */
+    kHIDUsage_Sprt_9Wood    = 0x63,    /* Selector */
+    /* 0x64 - 0xFFFF Reserved */
+    kHIDUsage_Sprt_Reserved = 0xFFFF
+};
+
+/* Game Page (0x05) */
+enum
+{
+    kHIDUsage_Game_3DGameController    = 0x01,    /* Application Collection */
+    kHIDUsage_Game_PinballDevice    = 0x02,    /* Application Collection */
+    kHIDUsage_Game_GunDevice    = 0x03,    /* Application Collection */
+    /* 0x04 - 0x1F Reserved */
+    kHIDUsage_Game_PointofView    = 0x20,    /* Physical Collection */
+    kHIDUsage_Game_TurnRightOrLeft    = 0x21,    /* Dynamic Value */
+    kHIDUsage_Game_PitchUpOrDown    = 0x22,    /* Dynamic Value */
+    kHIDUsage_Game_RollRightOrLeft    = 0x23,    /* Dynamic Value */
+    kHIDUsage_Game_MoveRightOrLeft    = 0x24,    /* Dynamic Value */
+    kHIDUsage_Game_MoveForwardOrBackward    = 0x25,    /* Dynamic Value */
+    kHIDUsage_Game_MoveUpOrDown    = 0x26,    /* Dynamic Value */
+    kHIDUsage_Game_LeanRightOrLeft    = 0x27,    /* Dynamic Value */
+    kHIDUsage_Game_LeanForwardOrBackward    = 0x28,    /* Dynamic Value */
+    kHIDUsage_Game_HeightOfPOV    = 0x29,    /* Dynamic Value */
+    kHIDUsage_Game_Flipper    = 0x2A,    /* Momentary Control */
+    kHIDUsage_Game_SecondaryFlipper    = 0x2B,    /* Momentary Control */
+    kHIDUsage_Game_Bump    = 0x2C,    /* Momentary Control */
+    kHIDUsage_Game_NewGame    = 0x2D,    /* One-Shot Control */
+    kHIDUsage_Game_ShootBall    = 0x2E,    /* One-Shot Control */
+    kHIDUsage_Game_Player    = 0x2F,    /* One-Shot Control */
+    kHIDUsage_Game_GunBolt    = 0x30,    /* On/Off Control */
+    kHIDUsage_Game_GunClip    = 0x31,    /* On/Off Control */
+    kHIDUsage_Game_Gun    = 0x32,    /* Selector */
+    kHIDUsage_Game_GunSingleShot    = 0x33,    /* Selector */
+    kHIDUsage_Game_GunBurst    = 0x34,    /* Selector */
+    kHIDUsage_Game_GunAutomatic    = 0x35,    /* Selector */
+    kHIDUsage_Game_GunSafety    = 0x36,    /* On/Off Control */
+    kHIDUsage_Game_GamepadFireOrJump    = 0x37,    /* Logical Collection */
+    kHIDUsage_Game_GamepadTrigger    = 0x39,    /* Logical Collection */
+    kHIDUsage_Game_GamepadFormFitting_Compatibility  = 0x39,    /* Static Flag */
+    kHIDUsage_Game_GamepadFormFitting                = 0x3A,    /* Static Flag */
+    /* 0x3A - 0xFFFF Reserved */
+    kHIDUsage_Game_Reserved = 0xFFFF
+};
+
+/* Generic Device Controls (0x0g) */
+enum
+{
+    kHIDUsage_GenDevControls_BackgroundControls     = 0x01, /* Application Collection */
+};
+
+/* KeyboardOrKeypad Page (0x07) */
+/* This section is the Usage Page for key codes to be used in implementing a USB keyboard. A Boot Keyboard (84-, 101- or 104-key) should at a minimum support all associated usage codes as indicated in the �Boot� */
+/* column below. */
+/* The usage type of all key codes is Selectors (Sel), except for the modifier keys Keyboard Left Control (0x224) to Keyboard Right GUI (0x231) which are Dynamic Flags (DV). */
+/* Note: A general note on Usages and languages: Due to the variation of keyboards from language to language, it is not feasible to specify exact key mappings for every language. Where this list is not specific for a key function in a language, the closest equivalent key position should be used, so that a keyboard may be modified for a different language by simply printing different keycaps. One example is the Y key on a North American keyboard. In Germany this is typically Z. Rather than changing the keyboard firmware to put the Z Usage into that place in the descriptor list, the vendor should use the Y Usage on both the North American and German keyboards. This continues to be the existing practice in the industry, in order to minimize the number of changes to the electronics to accommodate otherlanguages. */
+enum
+{
+    kHIDUsage_KeyboardErrorRollOver    = 0x01,    /* ErrorRollOver */
+    kHIDUsage_KeyboardPOSTFail    = 0x02,    /* POSTFail */
+    kHIDUsage_KeyboardErrorUndefined    = 0x03,    /* ErrorUndefined */
+    kHIDUsage_KeyboardA    = 0x04,    /* a or A */
+    kHIDUsage_KeyboardB    = 0x05,    /* b or B */
+    kHIDUsage_KeyboardC    = 0x06,    /* c or C */
+    kHIDUsage_KeyboardD    = 0x07,    /* d or D */
+    kHIDUsage_KeyboardE    = 0x08,    /* e or E */
+    kHIDUsage_KeyboardF    = 0x09,    /* f or F */
+    kHIDUsage_KeyboardG    = 0x0A,    /* g or G */
+    kHIDUsage_KeyboardH    = 0x0B,    /* h or H */
+    kHIDUsage_KeyboardI    = 0x0C,    /* i or I */
+    kHIDUsage_KeyboardJ    = 0x0D,    /* j or J */
+    kHIDUsage_KeyboardK    = 0x0E,    /* k or K */
+    kHIDUsage_KeyboardL    = 0x0F,    /* l or L */
+    kHIDUsage_KeyboardM    = 0x10,    /* m or M */
+    kHIDUsage_KeyboardN    = 0x11,    /* n or N */
+    kHIDUsage_KeyboardO    = 0x12,    /* o or O */
+    kHIDUsage_KeyboardP    = 0x13,    /* p or P */
+    kHIDUsage_KeyboardQ    = 0x14,    /* q or Q */
+    kHIDUsage_KeyboardR    = 0x15,    /* r or R */
+    kHIDUsage_KeyboardS    = 0x16,    /* s or S */
+    kHIDUsage_KeyboardT    = 0x17,    /* t or T */
+    kHIDUsage_KeyboardU    = 0x18,    /* u or U */
+    kHIDUsage_KeyboardV    = 0x19,    /* v or V */
+    kHIDUsage_KeyboardW    = 0x1A,    /* w or W */
+    kHIDUsage_KeyboardX    = 0x1B,    /* x or X */
+    kHIDUsage_KeyboardY    = 0x1C,    /* y or Y */
+    kHIDUsage_KeyboardZ    = 0x1D,    /* z or Z */
+    kHIDUsage_Keyboard1    = 0x1E,    /* 1 or ! */
+    kHIDUsage_Keyboard2    = 0x1F,    /* 2 or @ */
+    kHIDUsage_Keyboard3    = 0x20,    /* 3 or # */
+    kHIDUsage_Keyboard4    = 0x21,    /* 4 or $ */
+    kHIDUsage_Keyboard5    = 0x22,    /* 5 or % */
+    kHIDUsage_Keyboard6    = 0x23,    /* 6 or ^ */
+    kHIDUsage_Keyboard7    = 0x24,    /* 7 or & */
+    kHIDUsage_Keyboard8    = 0x25,    /* 8 or * */
+    kHIDUsage_Keyboard9    = 0x26,    /* 9 or ( */
+    kHIDUsage_Keyboard0    = 0x27,    /* 0 or ) */
+    kHIDUsage_KeyboardReturnOrEnter    = 0x28,    /* Return (Enter) */
+    kHIDUsage_KeyboardEscape    = 0x29,    /* Escape */
+    kHIDUsage_KeyboardDeleteOrBackspace    = 0x2A,    /* Delete (Backspace) */
+    kHIDUsage_KeyboardTab    = 0x2B,    /* Tab */
+    kHIDUsage_KeyboardSpacebar    = 0x2C,    /* Spacebar */
+    kHIDUsage_KeyboardHyphen    = 0x2D,    /* - or _ */
+    kHIDUsage_KeyboardEqualSign    = 0x2E,    /* = or + */
+    kHIDUsage_KeyboardOpenBracket    = 0x2F,    /* [ or { */
+    kHIDUsage_KeyboardCloseBracket    = 0x30,    /* ] or } */
+    kHIDUsage_KeyboardBackslash    = 0x31,    /* \ or | */
+    kHIDUsage_KeyboardNonUSPound    = 0x32,    /* Non-US # or _ */
+    kHIDUsage_KeyboardSemicolon    = 0x33,    /* ; or : */
+    kHIDUsage_KeyboardQuote    = 0x34,    /* ' or " */
+    kHIDUsage_KeyboardGraveAccentAndTilde    = 0x35,    /* Grave Accent and Tilde */
+    kHIDUsage_KeyboardComma    = 0x36,    /* , or < */
+    kHIDUsage_KeyboardPeriod    = 0x37,    /* . or > */
+    kHIDUsage_KeyboardSlash    = 0x38,    /* / or ? */
+    kHIDUsage_KeyboardCapsLock    = 0x39,    /* Caps Lock */
+    kHIDUsage_KeyboardF1    = 0x3A,    /* F1 */
+    kHIDUsage_KeyboardF2    = 0x3B,    /* F2 */
+    kHIDUsage_KeyboardF3    = 0x3C,    /* F3 */
+    kHIDUsage_KeyboardF4    = 0x3D,    /* F4 */
+    kHIDUsage_KeyboardF5    = 0x3E,    /* F5 */
+    kHIDUsage_KeyboardF6    = 0x3F,    /* F6 */
+    kHIDUsage_KeyboardF7    = 0x40,    /* F7 */
+    kHIDUsage_KeyboardF8    = 0x41,    /* F8 */
+    kHIDUsage_KeyboardF9    = 0x42,    /* F9 */
+    kHIDUsage_KeyboardF10    = 0x43,    /* F10 */
+    kHIDUsage_KeyboardF11    = 0x44,    /* F11 */
+    kHIDUsage_KeyboardF12    = 0x45,    /* F12 */
+    kHIDUsage_KeyboardPrintScreen    = 0x46,    /* Print Screen */
+    kHIDUsage_KeyboardScrollLock    = 0x47,    /* Scroll Lock */
+    kHIDUsage_KeyboardPause    = 0x48,    /* Pause */
+    kHIDUsage_KeyboardInsert    = 0x49,    /* Insert */
+    kHIDUsage_KeyboardHome    = 0x4A,    /* Home */
+    kHIDUsage_KeyboardPageUp    = 0x4B,    /* Page Up */
+    kHIDUsage_KeyboardDeleteForward    = 0x4C,    /* Delete Forward */
+    kHIDUsage_KeyboardEnd    = 0x4D,    /* End */
+    kHIDUsage_KeyboardPageDown    = 0x4E,    /* Page Down */
+    kHIDUsage_KeyboardRightArrow    = 0x4F,    /* Right Arrow */
+    kHIDUsage_KeyboardLeftArrow    = 0x50,    /* Left Arrow */
+    kHIDUsage_KeyboardDownArrow    = 0x51,    /* Down Arrow */
+    kHIDUsage_KeyboardUpArrow    = 0x52,    /* Up Arrow */
+    kHIDUsage_KeypadNumLock    = 0x53,    /* Keypad NumLock or Clear */
+    kHIDUsage_KeypadSlash    = 0x54,    /* Keypad / */
+    kHIDUsage_KeypadAsterisk    = 0x55,    /* Keypad * */
+    kHIDUsage_KeypadHyphen    = 0x56,    /* Keypad - */
+    kHIDUsage_KeypadPlus    = 0x57,    /* Keypad + */
+    kHIDUsage_KeypadEnter    = 0x58,    /* Keypad Enter */
+    kHIDUsage_Keypad1    = 0x59,    /* Keypad 1 or End */
+    kHIDUsage_Keypad2    = 0x5A,    /* Keypad 2 or Down Arrow */
+    kHIDUsage_Keypad3    = 0x5B,    /* Keypad 3 or Page Down */
+    kHIDUsage_Keypad4    = 0x5C,    /* Keypad 4 or Left Arrow */
+    kHIDUsage_Keypad5    = 0x5D,    /* Keypad 5 */
+    kHIDUsage_Keypad6    = 0x5E,    /* Keypad 6 or Right Arrow */
+    kHIDUsage_Keypad7    = 0x5F,    /* Keypad 7 or Home */
+    kHIDUsage_Keypad8    = 0x60,    /* Keypad 8 or Up Arrow */
+    kHIDUsage_Keypad9    = 0x61,    /* Keypad 9 or Page Up */
+    kHIDUsage_Keypad0    = 0x62,    /* Keypad 0 or Insert */
+    kHIDUsage_KeypadPeriod    = 0x63,    /* Keypad . or Delete */
+    kHIDUsage_KeyboardNonUSBackslash    = 0x64,    /* Non-US \ or | */
+    kHIDUsage_KeyboardApplication    = 0x65,    /* Application */
+    kHIDUsage_KeyboardPower    = 0x66,    /* Power */
+    kHIDUsage_KeypadEqualSign    = 0x67,    /* Keypad = */
+    kHIDUsage_KeyboardF13    = 0x68,    /* F13 */
+    kHIDUsage_KeyboardF14    = 0x69,    /* F14 */
+    kHIDUsage_KeyboardF15    = 0x6A,    /* F15 */
+    kHIDUsage_KeyboardF16    = 0x6B,    /* F16 */
+    kHIDUsage_KeyboardF17    = 0x6C,    /* F17 */
+    kHIDUsage_KeyboardF18    = 0x6D,    /* F18 */
+    kHIDUsage_KeyboardF19    = 0x6E,    /* F19 */
+    kHIDUsage_KeyboardF20    = 0x6F,    /* F20 */
+    kHIDUsage_KeyboardF21    = 0x70,    /* F21 */
+    kHIDUsage_KeyboardF22    = 0x71,    /* F22 */
+    kHIDUsage_KeyboardF23    = 0x72,    /* F23 */
+    kHIDUsage_KeyboardF24    = 0x73,    /* F24 */
+    kHIDUsage_KeyboardExecute    = 0x74,    /* Execute */
+    kHIDUsage_KeyboardHelp    = 0x75,    /* Help */
+    kHIDUsage_KeyboardMenu    = 0x76,    /* Menu */
+    kHIDUsage_KeyboardSelect    = 0x77,    /* Select */
+    kHIDUsage_KeyboardStop    = 0x78,    /* Stop */
+    kHIDUsage_KeyboardAgain    = 0x79,    /* Again */
+    kHIDUsage_KeyboardUndo    = 0x7A,    /* Undo */
+    kHIDUsage_KeyboardCut    = 0x7B,    /* Cut */
+    kHIDUsage_KeyboardCopy    = 0x7C,    /* Copy */
+    kHIDUsage_KeyboardPaste    = 0x7D,    /* Paste */
+    kHIDUsage_KeyboardFind    = 0x7E,    /* Find */
+    kHIDUsage_KeyboardMute    = 0x7F,    /* Mute */
+    kHIDUsage_KeyboardVolumeUp    = 0x80,    /* Volume Up */
+    kHIDUsage_KeyboardVolumeDown    = 0x81,    /* Volume Down */
+    kHIDUsage_KeyboardLockingCapsLock    = 0x82,    /* Locking Caps Lock */
+    kHIDUsage_KeyboardLockingNumLock    = 0x83,    /* Locking Num Lock */
+    kHIDUsage_KeyboardLockingScrollLock    = 0x84,    /* Locking Scroll Lock */
+    kHIDUsage_KeypadComma    = 0x85,    /* Keypad Comma */
+    kHIDUsage_KeypadEqualSignAS400    = 0x86,    /* Keypad Equal Sign for AS/400 */
+    kHIDUsage_KeyboardInternational1    = 0x87,    /* International1 */
+    kHIDUsage_KeyboardInternational2    = 0x88,    /* International2 */
+    kHIDUsage_KeyboardInternational3    = 0x89,    /* International3 */
+    kHIDUsage_KeyboardInternational4    = 0x8A,    /* International4 */
+    kHIDUsage_KeyboardInternational5    = 0x8B,    /* International5 */
+    kHIDUsage_KeyboardInternational6    = 0x8C,    /* International6 */
+    kHIDUsage_KeyboardInternational7    = 0x8D,    /* International7 */
+    kHIDUsage_KeyboardInternational8    = 0x8E,    /* International8 */
+    kHIDUsage_KeyboardInternational9    = 0x8F,    /* International9 */
+    kHIDUsage_KeyboardLANG1    = 0x90,    /* LANG1 */
+    kHIDUsage_KeyboardLANG2    = 0x91,    /* LANG2 */
+    kHIDUsage_KeyboardLANG3    = 0x92,    /* LANG3 */
+    kHIDUsage_KeyboardLANG4    = 0x93,    /* LANG4 */
+    kHIDUsage_KeyboardLANG5    = 0x94,    /* LANG5 */
+    kHIDUsage_KeyboardLANG6    = 0x95,    /* LANG6 */
+    kHIDUsage_KeyboardLANG7    = 0x96,    /* LANG7 */
+    kHIDUsage_KeyboardLANG8    = 0x97,    /* LANG8 */
+    kHIDUsage_KeyboardLANG9    = 0x98,    /* LANG9 */
+    kHIDUsage_KeyboardAlternateErase    = 0x99,    /* AlternateErase */
+    kHIDUsage_KeyboardSysReqOrAttention    = 0x9A,    /* SysReq/Attention */
+    kHIDUsage_KeyboardCancel    = 0x9B,    /* Cancel */
+    kHIDUsage_KeyboardClear    = 0x9C,    /* Clear */
+    kHIDUsage_KeyboardPrior    = 0x9D,    /* Prior */
+    kHIDUsage_KeyboardReturn    = 0x9E,    /* Return */
+    kHIDUsage_KeyboardSeparator    = 0x9F,    /* Separator */
+    kHIDUsage_KeyboardOut    = 0xA0,    /* Out */
+    kHIDUsage_KeyboardOper    = 0xA1,    /* Oper */
+    kHIDUsage_KeyboardClearOrAgain    = 0xA2,    /* Clear/Again */
+    kHIDUsage_KeyboardCrSelOrProps    = 0xA3,    /* CrSel/Props */
+    kHIDUsage_KeyboardExSel    = 0xA4,    /* ExSel */
+    /* 0xA5-0xDF Reserved */
+    kHIDUsage_KeyboardLeftControl    = 0xE0,    /* Left Control */
+    kHIDUsage_KeyboardLeftShift    = 0xE1,    /* Left Shift */
+    kHIDUsage_KeyboardLeftAlt    = 0xE2,    /* Left Alt */
+    kHIDUsage_KeyboardLeftGUI    = 0xE3,    /* Left GUI */
+    kHIDUsage_KeyboardRightControl    = 0xE4,    /* Right Control */
+    kHIDUsage_KeyboardRightShift    = 0xE5,    /* Right Shift */
+    kHIDUsage_KeyboardRightAlt    = 0xE6,    /* Right Alt */
+    kHIDUsage_KeyboardRightGUI    = 0xE7,    /* Right GUI */
+    /* 0xE8-0xFFFF Reserved */
+    kHIDUsage_Keyboard_Reserved = 0xFFFF
+};
+
+/* LEDs Page (0x08) */
+/* An LED or indicator is implemented as an On/Off Control (OOF) using the �Single button toggle� mode, where a value of 1 will turn on the indicator, and a value of 0 will turn it off. The exceptions are described below. */
+enum
+{
+    kHIDUsage_LED_NumLock    = 0x01,    /* On/Off Control */
+    kHIDUsage_LED_CapsLock    = 0x02,    /* On/Off Control */
+    kHIDUsage_LED_ScrollLock    = 0x03,    /* On/Off Control */
+    kHIDUsage_LED_Compose    = 0x04,    /* On/Off Control */
+    kHIDUsage_LED_Kana    = 0x05,    /* On/Off Control */
+    kHIDUsage_LED_Power    = 0x06,    /* On/Off Control */
+    kHIDUsage_LED_Shift    = 0x07,    /* On/Off Control */
+    kHIDUsage_LED_DoNotDisturb    = 0x08,    /* On/Off Control */
+    kHIDUsage_LED_Mute    = 0x09,    /* On/Off Control */
+    kHIDUsage_LED_ToneEnable    = 0x0A,    /* On/Off Control */
+    kHIDUsage_LED_HighCutFilter    = 0x0B,    /* On/Off Control */
+    kHIDUsage_LED_LowCutFilter    = 0x0C,    /* On/Off Control */
+    kHIDUsage_LED_EqualizerEnable    = 0x0D,    /* On/Off Control */
+    kHIDUsage_LED_SoundFieldOn    = 0x0E,    /* On/Off Control */
+    kHIDUsage_LED_SurroundOn    = 0x0F,    /* On/Off Control */
+    kHIDUsage_LED_Repeat    = 0x10,    /* On/Off Control */
+    kHIDUsage_LED_Stereo    = 0x11,    /* On/Off Control */
+    kHIDUsage_LED_SamplingRateDetect    = 0x12,    /* On/Off Control */
+    kHIDUsage_LED_Spinning    = 0x13,    /* On/Off Control */
+    kHIDUsage_LED_CAV    = 0x14,    /* On/Off Control */
+    kHIDUsage_LED_CLV    = 0x15,    /* On/Off Control */
+    kHIDUsage_LED_RecordingFormatDetect    = 0x16,    /* On/Off Control */
+    kHIDUsage_LED_OffHook    = 0x17,    /* On/Off Control */
+    kHIDUsage_LED_Ring    = 0x18,    /* On/Off Control */
+    kHIDUsage_LED_MessageWaiting    = 0x19,    /* On/Off Control */
+    kHIDUsage_LED_DataMode    = 0x1A,    /* On/Off Control */
+    kHIDUsage_LED_BatteryOperation    = 0x1B,    /* On/Off Control */
+    kHIDUsage_LED_BatteryOK    = 0x1C,    /* On/Off Control */
+    kHIDUsage_LED_BatteryLow    = 0x1D,    /* On/Off Control */
+    kHIDUsage_LED_Speaker    = 0x1E,    /* On/Off Control */
+    kHIDUsage_LED_HeadSet    = 0x1F,    /* On/Off Control */
+    kHIDUsage_LED_Hold    = 0x20,    /* On/Off Control */
+    kHIDUsage_LED_Microphone    = 0x21,    /* On/Off Control */
+    kHIDUsage_LED_Coverage    = 0x22,    /* On/Off Control */
+    kHIDUsage_LED_NightMode    = 0x23,    /* On/Off Control */
+    kHIDUsage_LED_SendCalls    = 0x24,    /* On/Off Control */
+    kHIDUsage_LED_CallPickup    = 0x25,    /* On/Off Control */
+    kHIDUsage_LED_Conference    = 0x26,    /* On/Off Control */
+    kHIDUsage_LED_StandBy    = 0x27,    /* On/Off Control */
+    kHIDUsage_LED_CameraOn    = 0x28,    /* On/Off Control */
+    kHIDUsage_LED_CameraOff    = 0x29,    /* On/Off Control */
+    kHIDUsage_LED_OnLine    = 0x2A,    /* On/Off Control */
+    kHIDUsage_LED_OffLine    = 0x2B,    /* On/Off Control */
+    kHIDUsage_LED_Busy    = 0x2C,    /* On/Off Control */
+    kHIDUsage_LED_Ready    = 0x2D,    /* On/Off Control */
+    kHIDUsage_LED_PaperOut    = 0x2E,    /* On/Off Control */
+    kHIDUsage_LED_PaperJam    = 0x2F,    /* On/Off Control */
+    kHIDUsage_LED_Remote    = 0x30,    /* On/Off Control */
+    kHIDUsage_LED_Forward    = 0x31,    /* On/Off Control */
+    kHIDUsage_LED_Reverse    = 0x32,    /* On/Off Control */
+    kHIDUsage_LED_Stop    = 0x33,    /* On/Off Control */
+    kHIDUsage_LED_Rewind    = 0x34,    /* On/Off Control */
+    kHIDUsage_LED_FastForward    = 0x35,    /* On/Off Control */
+    kHIDUsage_LED_Play    = 0x36,    /* On/Off Control */
+    kHIDUsage_LED_Pause    = 0x37,    /* On/Off Control */
+    kHIDUsage_LED_Record    = 0x38,    /* On/Off Control */
+    kHIDUsage_LED_Error    = 0x39,    /* On/Off Control */
+    kHIDUsage_LED_Usage    = 0x3A,    /* Selector */
+    kHIDUsage_LED_UsageInUseIndicator    = 0x3B,    /* Usage Switch */
+    kHIDUsage_LED_UsageMultiModeIndicator    = 0x3C,    /* Usage Modifier */
+    kHIDUsage_LED_IndicatorOn    = 0x3D,    /* Selector */
+    kHIDUsage_LED_IndicatorFlash    = 0x3E,    /* Selector */
+    kHIDUsage_LED_IndicatorSlowBlink    = 0x3F,    /* Selector */
+    kHIDUsage_LED_IndicatorFastBlink    = 0x40,    /* Selector */
+    kHIDUsage_LED_IndicatorOff    = 0x41,    /* Selector */
+    kHIDUsage_LED_FlashOnTime    = 0x42,    /* Dynamic Value */
+    kHIDUsage_LED_SlowBlinkOnTime    = 0x43,    /* Dynamic Value */
+    kHIDUsage_LED_SlowBlinkOffTime    = 0x44,    /* Dynamic Value */
+    kHIDUsage_LED_FastBlinkOnTime    = 0x45,    /* Dynamic Value */
+    kHIDUsage_LED_FastBlinkOffTime    = 0x46,    /* Dynamic Value */
+    kHIDUsage_LED_UsageIndicatorColor    = 0x47,    /* Usage Modifier */
+    kHIDUsage_LED_IndicatorRed    = 0x48,    /* Selector */
+    kHIDUsage_LED_IndicatorGreen    = 0x49,    /* Selector */
+    kHIDUsage_LED_IndicatorAmber    = 0x4A,    /* Selector */
+    kHIDUsage_LED_GenericIndicator    = 0x4B,    /* On/Off Control */
+    kHIDUsage_LED_SystemSuspend    = 0x4C,    /* On/Off Control */
+    kHIDUsage_LED_ExternalPowerConnected    = 0x4D,    /* On/Off Control */
+    kHIDUsage_LED_PlayerIndicator   = 0x4E, /* Collection Logical */
+    kHIDUsage_LED_Player1   = 0x4F,  /* Selector */
+    kHIDUsage_LED_Player2   = 0x50,  /* Selector */
+    kHIDUsage_LED_Player3   = 0x51,  /* Selector */
+    kHIDUsage_LED_Player4   = 0x52,  /* Selector */
+    kHIDUsage_LED_Player5   = 0x53,  /* Selector */
+    kHIDUsage_LED_Player6   = 0x54,  /* Selector */
+    kHIDUsage_LED_Player7   = 0x55,  /* Selector */
+    kHIDUsage_LED_Player8   = 0x56,  /* Selector */
+    /* 0x4E - 0xFFFF Reserved */
+    kHIDUsage_LED_Reserved = 0xFFFF
+};
+
+/* Button Page (0x09) */
+/* The Button page is the first place an application should look for user selection controls. System graphical user interfaces typically employ a pointer and a set of hierarchical selectors to select, move and otherwise manipulate their environment. For these purposes the following assignment of significance can be applied to the Button usages: */
+/* � Button 1, Primary Button. Used for object selecting, dragging, and double click activation. On MacOS, this is the only button. Microsoft operating systems call this a logical left button, because it */
+/* is not necessarily physically located on the left of the pointing device. */
+/* � Button 2, Secondary Button. Used by newer graphical user interfaces to browse object properties. Exposed by systems to applications that typically assign application-specific functionality. */
+/* � Button 3, Tertiary Button. Optional control. Exposed to applications, but seldom assigned functionality due to prevalence of two- and one-button devices. */
+/* � Buttons 4 -55. As the button number increases, its significance as a selector decreases. */
+/* In many ways the assignment of button numbers is similar to the assignment of Effort in Physical descriptors. Button 1 would be used to define the button a finger rests on when the hand is in the �at rest� position, that is, virtually no effort is required by the user to activate the button. Button values increment as the finger has to stretch to reach a control. See Section 6.2.3, �Physical Descriptors,� in the HID Specification for methods of further qualifying buttons. */
+enum
+{
+    kHIDUsage_Button_1    = 0x01,    /* (primary/trigger) */
+    kHIDUsage_Button_2    = 0x02,    /* (secondary) */
+    kHIDUsage_Button_3    = 0x03,    /* (tertiary) */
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
+    /* ... */
+    kHIDUsage_Button_65535    = 0xFFFF
+};
+
+/* Ordinal Page (0x0A) */
+/* The Ordinal page allows multiple instances of a control or sets of controls to be declared without requiring individual enumeration in the native usage page. For example, it is not necessary to declare usages of Pointer 1, Pointer 2, and so forth on the Generic Desktop page. When parsed, the ordinal instance number is, in essence, concatenated to the usages attached to the encompassing collection to create Pointer 1, Pointer 2, and so forth. */
+/* For an example, see Section A.5, �Multiple Instances of a Control,� in Appendix A, �Usage Examples.� By convention, an Ordinal collection is placed inside the collection for which it is declaring multiple instances. */
+/* Instances do not have to be identical. */
+enum
+{
+    /* 0x00 Reserved */
+    kHIDUsage_Ord_Instance1    = 0x01,    /* Usage Modifier */
+    kHIDUsage_Ord_Instance2    = 0x02,    /* Usage Modifier */
+    kHIDUsage_Ord_Instance3    = 0x03,    /* Usage Modifier */
+    kHIDUsage_Ord_Instance4    = 0x04,    /* Usage Modifier */
+    kHIDUsage_Ord_Instance65535    = 0xFFFF    /* Usage Modifier */
+};
+
+/* Telephony Page (0x0B) */
+/* This usage page defines the keytop and control usages for telephony devices. */
+/* Indicators on a phone are handled by wrapping them in LED: Usage In Use Indicator and LED: Usage Selected Indicator usages. For example, a message-indicator LED would be identified by a Telephony: Message usage declared as a Feature or Output in a LED: Usage In Use Indicator collection. */
+/* See Section 14, �Consumer Page (0x0C),� for audio volume and tone controls. */
+enum
+{
+    kHIDUsage_Tfon_Phone    = 0x01,    /* Application Collection */
+    kHIDUsage_Tfon_AnsweringMachine    = 0x02,    /* Application Collection */
+    kHIDUsage_Tfon_MessageControls    = 0x03,    /* Logical Collection */
+    kHIDUsage_Tfon_Handset    = 0x04,    /* Logical Collection */
+    kHIDUsage_Tfon_Headset    = 0x05,    /* Logical Collection */
+    kHIDUsage_Tfon_TelephonyKeyPad    = 0x06,    /* Named Array */
+    kHIDUsage_Tfon_ProgrammableButton    = 0x07,    /* Named Array */
+    /* 0x08 - 0x1F Reserved */
+    kHIDUsage_Tfon_HookSwitch    = 0x20,    /* On/Off Control */
+    kHIDUsage_Tfon_Flash    = 0x21,    /* Momentary Control */
+    kHIDUsage_Tfon_Feature    = 0x22,    /* One-Shot Control */
+    kHIDUsage_Tfon_Hold    = 0x23,    /* On/Off Control */
+    kHIDUsage_Tfon_Redial    = 0x24,    /* One-Shot Control */
+    kHIDUsage_Tfon_Transfer    = 0x25,    /* One-Shot Control */
+    kHIDUsage_Tfon_Drop    = 0x26,    /* One-Shot Control */
+    kHIDUsage_Tfon_Park    = 0x27,    /* On/Off Control */
+    kHIDUsage_Tfon_ForwardCalls    = 0x28,    /* On/Off Control */
+    kHIDUsage_Tfon_AlternateFunction    = 0x29,    /* Momentary Control */
+    kHIDUsage_Tfon_Line    = 0x2A,    /* One-Shot Control */
+    kHIDUsage_Tfon_SpeakerPhone    = 0x2B,    /* On/Off Control */
+    kHIDUsage_Tfon_Conference    = 0x2C,    /* On/Off Control */
+    kHIDUsage_Tfon_RingEnable    = 0x2D,    /* On/Off Control */
+    kHIDUsage_Tfon_Ring    = 0x2E,    /* Selector */
+    kHIDUsage_Tfon_PhoneMute    = 0x2F,    /* On/Off Control */
+    kHIDUsage_Tfon_CallerID    = 0x30,    /* Momentary Control */
+    /* 0x31 - 0x4F Reserved */
+    kHIDUsage_Tfon_SpeedDial    = 0x50,    /* One-Shot Control */
+    kHIDUsage_Tfon_StoreNumber    = 0x51,    /* One-Shot Control */
+    kHIDUsage_Tfon_RecallNumber    = 0x52,    /* One-Shot Control */
+    kHIDUsage_Tfon_PhoneDirectory    = 0x53,    /* On/Off Control */
+    /* 0x54 - 0x6F Reserved */
+    kHIDUsage_Tfon_VoiceMail    = 0x70,    /* On/Off Control */
+    kHIDUsage_Tfon_ScreenCalls    = 0x71,    /* On/Off Control */
+    kHIDUsage_Tfon_DoNotDisturb    = 0x72,    /* On/Off Control */
+    kHIDUsage_Tfon_Message    = 0x73,    /* One-Shot Control */
+    kHIDUsage_Tfon_AnswerOnOrOff    = 0x74,    /* On/Off Control */
+    /* 0x75 - 0x8F Reserved */
+    kHIDUsage_Tfon_InsideDialTone    = 0x90,    /* Momentary Control */
+    kHIDUsage_Tfon_OutsideDialTone    = 0x91,    /* Momentary Control */
+    kHIDUsage_Tfon_InsideRingTone    = 0x92,    /* Momentary Control */
+    kHIDUsage_Tfon_OutsideRingTone    = 0x93,    /* Momentary Control */
+    kHIDUsage_Tfon_PriorityRingTone    = 0x94,    /* Momentary Control */
+    kHIDUsage_Tfon_InsideRingback    = 0x95,    /* Momentary Control */
+    kHIDUsage_Tfon_PriorityRingback    = 0x96,    /* Momentary Control */
+    kHIDUsage_Tfon_LineBusyTone    = 0x97,    /* Momentary Control */
+    kHIDUsage_Tfon_ReorderTone    = 0x98,    /* Momentary Control */
+    kHIDUsage_Tfon_CallWaitingTone    = 0x99,    /* Momentary Control */
+    kHIDUsage_Tfon_ConfirmationTone1    = 0x9A,    /* Momentary Control */
+    kHIDUsage_Tfon_ConfirmationTone2    = 0x9B,    /* Momentary Control */
+    kHIDUsage_Tfon_TonesOff    = 0x9C,    /* On/Off Control */
+    kHIDUsage_Tfon_OutsideRingback    = 0x9D,    /* Momentary Control */
+    /* 0x9E - 0xAF Reserved */
+    kHIDUsage_Tfon_PhoneKey0    = 0xB0,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKey1    = 0xB1,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKey2    = 0xB2,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKey3    = 0xB3,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKey4    = 0xB4,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKey5    = 0xB5,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKey6    = 0xB6,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKey7    = 0xB7,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKey8    = 0xB8,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKey9    = 0xB9,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKeyStar    = 0xBA,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKeyPound    = 0xBB,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKeyA    = 0xBC,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKeyB    = 0xBD,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKeyC    = 0xBE,    /* Selector/One-Shot Control */
+    kHIDUsage_Tfon_PhoneKeyD    = 0xBF,    /* Selector/One-Shot Control */
+    /* 0xC0 - 0xFFFF Reserved */
+    kHIDUsage_TFon_Reserved = 0xFFFF
+};
+
+/* Consumer Page (0x0C) */
+/* All controls on the Consumer page are application-specific. That is, they affect a specific device, not the system as a whole. */
+enum
+{
+    kHIDUsage_Csmr_ConsumerControl    = 0x01,    /* Application Collection */
+    kHIDUsage_Csmr_NumericKeyPad    = 0x02,    /* Named Array */
+    kHIDUsage_Csmr_ProgrammableButtons    = 0x03,    /* Named Array */
+    kHIDUsage_Csmr_Microphone   = 0x04,    /* Application Collection */
+    kHIDUsage_Csmr_Headphone   = 0x05,    /* Application Collection */
+    kHIDUsage_Csmr_GraphicEqualizer   = 0x06,    /* Application Collection */
+    /* 0x07 - 0x1F Reserved */
+    kHIDUsage_Csmr_Plus10    = 0x20,    /* One-Shot Control */
+    kHIDUsage_Csmr_Plus100    = 0x21,    /* One-Shot Control */
+    kHIDUsage_Csmr_AMOrPM    = 0x22,    /* One-Shot Control */
+    /* 0x23 - 0x3F Reserved */
+    kHIDUsage_Csmr_Power    = 0x30,    /* On/Off Control */
+    kHIDUsage_Csmr_Reset    = 0x31,    /* One-Shot Control */
+    kHIDUsage_Csmr_Sleep    = 0x32,    /* One-Shot Control */
+    kHIDUsage_Csmr_SleepAfter    = 0x33,    /* One-Shot Control */
+    kHIDUsage_Csmr_SleepMode    = 0x34,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_Illumination    = 0x35,    /* On/Off Control */
+    kHIDUsage_Csmr_FunctionButtons    = 0x36,    /* Named Array */
+    /* 0x37 - 0x3F Reserved */
+    kHIDUsage_Csmr_Menu    = 0x40,    /* On/Off Control */
+    kHIDUsage_Csmr_MenuPick    = 0x41,    /* One-Shot Control */
+    kHIDUsage_Csmr_MenuUp    = 0x42,    /* One-Shot Control */
+    kHIDUsage_Csmr_MenuDown    = 0x43,    /* One-Shot Control */
+    kHIDUsage_Csmr_MenuLeft    = 0x44,    /* One-Shot Control */
+    kHIDUsage_Csmr_MenuRight    = 0x45,    /* One-Shot Control */
+    kHIDUsage_Csmr_MenuEscape    = 0x46,    /* One-Shot Control */
+    kHIDUsage_Csmr_MenuValueIncrease    = 0x47,    /* One-Shot Control */
+    kHIDUsage_Csmr_MenuValueDecrease    = 0x48,    /* One-Shot Control */
+    /* 0x49 - 0x5F Reserved */
+    kHIDUsage_Csmr_DataOnScreen    = 0x60,    /* On/Off Control */
+    kHIDUsage_Csmr_ClosedCaption    = 0x61,    /* On/Off Control */
+    kHIDUsage_Csmr_ClosedCaptionSelect    = 0x62,    /* Selector */
+    kHIDUsage_Csmr_VCROrTV    = 0x63,    /* On/Off Control */
+    kHIDUsage_Csmr_BroadcastMode    = 0x64,    /* One-Shot Control */
+    kHIDUsage_Csmr_Snapshot    = 0x65,    /* One-Shot Control */
+    kHIDUsage_Csmr_Still    = 0x66,    /* One-Shot Control */
+    kHIDUsage_Csmr_PictureInPictureToggle = 0x67, /* One-Shot Control */
+    kHIDUsage_Csmr_PictureInPictureSwap = 0x68, /* One-Shot Control */
+    kHIDUsage_Csmr_RedMenuButton = 0x69, /* Momentary Control */
+    kHIDUsage_Csmr_GreenMenuButton = 0x6A, /* Momentary Control */
+    kHIDUsage_Csmr_BlueMenuButton = 0x6B, /* Momentary Control */
+    kHIDUsage_Csmr_YellowMenuButton = 0x6C, /* Momentary Control */
+    kHIDUsage_Csmr_Aspect = 0x6D, /* One-shot Control */
+    kHIDUsage_Csmr_3DModeSelect = 0x6E, /* One-shot Control */
+    kHIDUsage_Csmr_DisplayBrightnessIncrement = 0x6F, /* Re-Trigger Control */
+    kHIDUsage_Csmr_DisplayBrightnessDecrement = 0x70, /* Re-Trigger Control */
+    kHIDUsage_Csmr_DisplayBrightness = 0x71, /* Logical Collection */
+    kHIDUsage_Csmr_DisplayBacklightToggle = 0x72, /* One Shot Control */
+    kHIDUsage_Csmr_DisplayBrightnessMinimum = 0x73, /* One Shot Control */
+    kHIDUsage_Csmr_DisplayBrightnessMaximum = 0x74, /* One Shot Control */
+    kHIDUsage_Csmr_DisplayBrightnessSetAutoBrightness = 0x75, /* On Off Control */
+    /* 0x76 - 0x7F Reserved */
+    kHIDUsage_Csmr_Selection    = 0x80,    /* Named Array */
+    kHIDUsage_Csmr_Assign    = 0x81,    /* Selector */
+    kHIDUsage_Csmr_ModeStep    = 0x82,    /* One-Shot Control */
+    kHIDUsage_Csmr_RecallLast    = 0x83,    /* One-Shot Control */
+    kHIDUsage_Csmr_EnterChannel    = 0x84,    /* One-Shot Control */
+    kHIDUsage_Csmr_OrderMovie    = 0x85,    /* One-Shot Control */
+    kHIDUsage_Csmr_Channel    = 0x86,    /* Linear Control */
+    kHIDUsage_Csmr_MediaSelection    = 0x87,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectComputer    = 0x88,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectTV    = 0x89,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectWWW    = 0x8A,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectDVD    = 0x8B,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectTelephone    = 0x8C,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectProgramGuide    = 0x8D,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectVideoPhone    = 0x8E,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectGames    = 0x8F,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectMessages    = 0x90,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectCD    = 0x91,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectVCR    = 0x92,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectTuner    = 0x93,    /* Selector */
+    kHIDUsage_Csmr_Quit    = 0x94,    /* One-Shot Control */
+    kHIDUsage_Csmr_Help    = 0x95,    /* On/Off Control */
+    kHIDUsage_Csmr_MediaSelectTape    = 0x96,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectCable    = 0x97,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectSatellite    = 0x98,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectSecurity    = 0x99,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectHome    = 0x9A,    /* Selector */
+    kHIDUsage_Csmr_MediaSelectCall    = 0x9B,    /* Selector */
+    kHIDUsage_Csmr_ChannelIncrement    = 0x9C,    /* One-Shot Control */
+    kHIDUsage_Csmr_ChannelDecrement    = 0x9D,    /* One-Shot Control */
+    kHIDUsage_Csmr_Media    = 0x9E,    /* Selector */
+    /* 0x9F Reserved */
+    kHIDUsage_Csmr_VCRPlus    = 0xA0,    /* One-Shot Control */
+    kHIDUsage_Csmr_Once    = 0xA1,    /* One-Shot Control */
+    kHIDUsage_Csmr_Daily    = 0xA2,    /* One-Shot Control */
+    kHIDUsage_Csmr_Weekly    = 0xA3,    /* One-Shot Control */
+    kHIDUsage_Csmr_Monthly    = 0xA4,    /* One-Shot Control */
+    /* 0xA5 - 0xAF Reserved */
+    kHIDUsage_Csmr_Play    = 0xB0,    /* On/Off Control */
+    kHIDUsage_Csmr_Pause    = 0xB1,    /* On/Off Control */
+    kHIDUsage_Csmr_Record    = 0xB2,    /* On/Off Control */
+    kHIDUsage_Csmr_FastForward    = 0xB3,    /* On/Off Control */
+    kHIDUsage_Csmr_Rewind    = 0xB4,    /* On/Off Control */
+    kHIDUsage_Csmr_ScanNextTrack    = 0xB5,    /* One-Shot Control */
+    kHIDUsage_Csmr_ScanPreviousTrack    = 0xB6,    /* One-Shot Control */
+    kHIDUsage_Csmr_Stop    = 0xB7,    /* One-Shot Control */
+    kHIDUsage_Csmr_Eject    = 0xB8,    /* One-Shot Control */
+    kHIDUsage_Csmr_RandomPlay    = 0xB9,    /* On/Off Control */
+    kHIDUsage_Csmr_SelectDisc    = 0xBA,    /* Named Array */
+    kHIDUsage_Csmr_EnterDisc    = 0xBB,    /* Momentary Control */
+    kHIDUsage_Csmr_Repeat    = 0xBC,    /* One-Shot Control */
+    kHIDUsage_Csmr_Tracking    = 0xBD,    /* Linear Control */
+    kHIDUsage_Csmr_TrackNormal    = 0xBE,    /* One-Shot Control */
+    kHIDUsage_Csmr_SlowTracking    = 0xBF,    /* Linear Control */
+    kHIDUsage_Csmr_FrameForward    = 0xC0,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_FrameBack    = 0xC1,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_Mark    = 0xC2,    /* One-Shot Control */
+    kHIDUsage_Csmr_ClearMark    = 0xC3,    /* One-Shot Control */
+    kHIDUsage_Csmr_RepeatFromMark    = 0xC4,    /* On/Off Control */
+    kHIDUsage_Csmr_ReturnToMark    = 0xC5,    /* One-Shot Control */
+    kHIDUsage_Csmr_SearchMarkForward    = 0xC6,    /* One-Shot Control */
+    kHIDUsage_Csmr_SearchMarkBackwards    = 0xC7,    /* One-Shot Control */
+    kHIDUsage_Csmr_CounterReset    = 0xC8,    /* One-Shot Control */
+    kHIDUsage_Csmr_ShowCounter    = 0xC9,    /* One-Shot Control */
+    kHIDUsage_Csmr_TrackingIncrement    = 0xCA,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_TrackingDecrement    = 0xCB,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_StopOrEject    = 0xCC,    /* One-Shot Control */
+    kHIDUsage_Csmr_PlayOrPause    = 0xCD,    /* One-Shot Control */
+    kHIDUsage_Csmr_PlayOrSkip    = 0xCE,    /* One-Shot Control */
+    kHIDUsage_Csmr_VoiceCommand    = 0xCF, /* One-Shot Control */
+    /* 0xCF - 0xDF Reserved */
+    kHIDUsage_Csmr_Volume    = 0xE0,    /* Linear Control */
+    kHIDUsage_Csmr_Balance    = 0xE1,    /* Linear Control */
+    kHIDUsage_Csmr_Mute    = 0xE2,    /* On/Off Control */
+    kHIDUsage_Csmr_Bass    = 0xE3,    /* Linear Control */
+    kHIDUsage_Csmr_Treble    = 0xE4,    /* Linear Control */
+    kHIDUsage_Csmr_BassBoost    = 0xE5,    /* On/Off Control */
+    kHIDUsage_Csmr_SurroundMode    = 0xE6,    /* One-Shot Control */
+    kHIDUsage_Csmr_Loudness    = 0xE7,    /* On/Off Control */
+    kHIDUsage_Csmr_MPX    = 0xE8,    /* On/Off Control */
+    kHIDUsage_Csmr_VolumeIncrement    = 0xE9,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_VolumeDecrement    = 0xEA,    /* Re-Trigger Control */
+    /* 0xEB - 0xEF Reserved */
+    kHIDUsage_Csmr_Speed    = 0xF0,    /* Selector */
+    kHIDUsage_Csmr_PlaybackSpeed    = 0xF1,    /* Named Array */
+    kHIDUsage_Csmr_StandardPlay    = 0xF2,    /* Selector */
+    kHIDUsage_Csmr_LongPlay    = 0xF3,    /* Selector */
+    kHIDUsage_Csmr_ExtendedPlay    = 0xF4,    /* Selector */
+    kHIDUsage_Csmr_Slow    = 0xF5,    /* One-Shot Control */
+    /* 0xF6 - 0xFF Reserved */
+    kHIDUsage_Csmr_FanEnable    = 0x100,    /* On/Off Control */
+    kHIDUsage_Csmr_FanSpeed    = 0x101,    /* Linear Control */
+    kHIDUsage_Csmr_LightEnable    = 0x102,    /* On/Off Control */
+    kHIDUsage_Csmr_LightIlluminationLevel    = 0x103,    /* Linear Control */
+    kHIDUsage_Csmr_ClimateControlEnable    = 0x104,    /* On/Off Control */
+    kHIDUsage_Csmr_RoomTemperature    = 0x105,    /* Linear Control */
+    kHIDUsage_Csmr_SecurityEnable    = 0x106,    /* On/Off Control */
+    kHIDUsage_Csmr_FireAlarm    = 0x107,    /* One-Shot Control */
+    kHIDUsage_Csmr_PoliceAlarm    = 0x108,    /* One-Shot Control */
+    kHIDUsage_Csmr_Proximity    = 0x109,    /* Linear Control */
+    kHIDUsage_Csmr_Motion    = 0x10A,    /* One-Shot Control */
+    kHIDUsage_Csmr_DuressAlarm    = 0x10B,    /* One-Shot Control */
+    kHIDUsage_Csmr_HoldupAlarm    = 0x10C,    /* One-Shot Control */
+    kHIDUsage_Csmr_MedicalAlarm    = 0x10D,    /* One-Shot Control */
+    /* 0x10E - 0x14F Reserved */
+    kHIDUsage_Csmr_BalanceRight    = 0x150,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_BalanceLeft    = 0x151,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_BassIncrement    = 0x152,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_BassDecrement    = 0x153,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_TrebleIncrement    = 0x154,    /* Re-Trigger Control */
+    kHIDUsage_Csmr_TrebleDecrement    = 0x155,    /* Re-Trigger Control */
+    /* 0x156 - 0x15F Reserved */
+    kHIDUsage_Csmr_SpeakerSystem    = 0x160,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelLeft    = 0x161,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelRight    = 0x162,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelCenter    = 0x163,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelFront    = 0x164,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelCenterFront    = 0x165,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelSide    = 0x166,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelSurround    = 0x167,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelLowFrequencyEnhancement    = 0x168,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelTop    = 0x169,    /* Logical Collection */
+    kHIDUsage_Csmr_ChannelUnknown    = 0x16A,    /* Logical Collection */
+    /* 0x16B - 0x16F Reserved */
+    kHIDUsage_Csmr_SubChannel    = 0x170,    /* Linear Control */
+    kHIDUsage_Csmr_SubChannelIncrement    = 0x171,    /* One-Shot Control */
+    kHIDUsage_Csmr_SubChannelDecrement    = 0x172,    /* One-Shot Control */
+    kHIDUsage_Csmr_AlternateAudioIncrement    = 0x173,    /* One-Shot Control */
+    kHIDUsage_Csmr_AlternateAudioDecrement    = 0x174,    /* One-Shot Control */
+    /* 0x175 - 0x17F Reserved */
+    kHIDUsage_Csmr_ApplicationLaunchButtons    = 0x180,    /* Named Array */
+    kHIDUsage_Csmr_ALLaunchButtonConfigurationTool    = 0x181,    /* Selector */
+    kHIDUsage_Csmr_ALProgrammableButtonConfiguration    = 0x182,    /* Selector */
+    kHIDUsage_Csmr_ALConsumerControlConfiguration    = 0x183,    /* Selector */
+    kHIDUsage_Csmr_ALWordProcessor    = 0x184,    /* Selector */
+    kHIDUsage_Csmr_ALTextEditor    = 0x185,    /* Selector */
+    kHIDUsage_Csmr_ALSpreadsheet    = 0x186,    /* Selector */
+    kHIDUsage_Csmr_ALGraphicsEditor    = 0x187,    /* Selector */
+    kHIDUsage_Csmr_ALPresentationApp    = 0x188,    /* Selector */
+    kHIDUsage_Csmr_ALDatabaseApp    = 0x189,    /* Selector */
+    kHIDUsage_Csmr_ALEmailReader    = 0x18A,    /* Selector */
+    kHIDUsage_Csmr_ALNewsreader    = 0x18B,    /* Selector */
+    kHIDUsage_Csmr_ALVoicemail    = 0x18C,    /* Selector */
+    kHIDUsage_Csmr_ALContactsOrAddressBook    = 0x18D,    /* Selector */
+    kHIDUsage_Csmr_ALCalendarOrSchedule    = 0x18E,    /* Selector */
+    kHIDUsage_Csmr_ALTaskOrProjectManager    = 0x18F,    /* Selector */
+    kHIDUsage_Csmr_ALLogOrJournalOrTimecard    = 0x190,    /* Selector */
+    kHIDUsage_Csmr_ALCheckbookOrFinance    = 0x191,    /* Selector */
+    kHIDUsage_Csmr_ALCalculator    = 0x192,    /* Selector */
+    kHIDUsage_Csmr_ALAOrVCaptureOrPlayback    = 0x193,    /* Selector */
+    kHIDUsage_Csmr_ALLocalMachineBrowser    = 0x194,    /* Selector */
+    kHIDUsage_Csmr_ALLANOrWANBrowser    = 0x195,    /* Selector */
+    kHIDUsage_Csmr_ALInternetBrowser    = 0x196,    /* Selector */
+    kHIDUsage_Csmr_ALRemoteNetworkingOrISPConnect    = 0x197,    /* Selector */
+    kHIDUsage_Csmr_ALNetworkConference    = 0x198,    /* Selector */
+    kHIDUsage_Csmr_ALNetworkChat    = 0x199,    /* Selector */
+    kHIDUsage_Csmr_ALTelephonyOrDialer    = 0x19A,    /* Selector */
+    kHIDUsage_Csmr_ALLogon    = 0x19B,    /* Selector */
+    kHIDUsage_Csmr_ALLogoff    = 0x19C,    /* Selector */
+    kHIDUsage_Csmr_ALLogonOrLogoff    = 0x19D,    /* Selector */
+    kHIDUsage_Csmr_ALTerminalLockOrScreensaver    = 0x19E,    /* Selector */
+    kHIDUsage_Csmr_ALControlPanel    = 0x19F,    /* Selector */
+    kHIDUsage_Csmr_ALCommandLineProcessorOrRun    = 0x1A0,    /* Selector */
+    kHIDUsage_Csmr_ALProcessOrTaskManager    = 0x1A1,    /* Selector */
+    kHIDUsage_Csmr_AL    = 0x1A2,    /* Selector */
+    kHIDUsage_Csmr_ALNextTaskOrApplication    = 0x1A3,    /* Selector */
+    kHIDUsage_Csmr_ALPreviousTaskOrApplication    = 0x1A4,    /* Selector */
+    kHIDUsage_Csmr_ALPreemptiveHaltTaskOrApplication    = 0x1A5,    /* Selector */
+    kHIDUsage_Csmr_ALIntegratedHelpCenter   = 0x1A6, /* Selector */
+    kHIDUsage_Csmr_ALDocuments   = 0x1A7, /* Selector */
+    kHIDUsage_Csmr_ALThesaurus   = 0x1A8, /* Selector */
+    kHIDUsage_Csmr_ALDictionary   = 0x1A9, /* Selector */
+    kHIDUsage_Csmr_ALDesktop   = 0x1AA, /* Selector */
+    kHIDUsage_Csmr_ALSpellCheck   = 0x1AB, /* Selector */
+    kHIDUsage_Csmr_ALGrammerCheck   = 0x1AC, /* Selector */
+    kHIDUsage_Csmr_ALWirelessStatus   = 0x1AD, /* Selector */
+    kHIDUsage_Csmr_ALKeyboardLayout   = 0x1AE, /* Selector */
+    kHIDUsage_Csmr_ALVirusProtection   = 0x1AF, /* Selector */
+    kHIDUsage_Csmr_ALEncryption   = 0x1B0, /* Selector */
+    kHIDUsage_Csmr_ALScreenSaver   = 0x1B1, /* Selector */
+    kHIDUsage_Csmr_ALAlarms   = 0x1B2, /* Selector */
+    kHIDUsage_Csmr_ALClock   = 0x1B3, /* Selector */
+    kHIDUsage_Csmr_ALFileBrowser   = 0x1B4, /* Selector */
+    kHIDUsage_Csmr_ALPowerStatus   = 0x1B5, /* Selector */
+    kHIDUsage_Csmr_ALImageBrowser   = 0x1B6, /* Selector */
+    kHIDUsage_Csmr_ALAudioBrowser   = 0x1B7, /* Selector */
+    kHIDUsage_Csmr_ALMovieBrowser   = 0x1B8, /* Selector */
+    kHIDUsage_Csmr_ALDigitalRightsManager   = 0x1B9, /* Selector */
+    kHIDUsage_Csmr_ALDigitalWallet   = 0x1BA, /* Selector */
+    /* 0x1BB Reserved */
+    kHIDUsage_Csmr_ALInstantMessaging   = 0x1BC, /* Selector */
+    kHIDUsage_Csmr_ALOEMFeatureBrowser  = 0x1BD, /* Selector */
+    kHIDUsage_Csmr_ALOEMHelp    = 0x1BE, /* Selector */
+    kHIDUsage_Csmr_ALOnlineCommunity    = 0x1BF, /* Selector */
+    kHIDUsage_Csmr_ALEntertainmentContentBrowser    = 0x1C0, /* Selector */
+    kHIDUsage_Csmr_ALOnlineShoppingBrowswer = 0x1C1, /* Selector */
+    kHIDUsage_Csmr_ALSmartCardInformationOrHelp = 0x1C2, /* Selector */
+    kHIDUsage_Csmr_ALMarketMonitorOrFinanceBrowser  = 0x1C3, /* Selector */
+    kHIDUsage_Csmr_ALCustomizedCorporateNewsBrowser = 0x1C4, /* Selector */
+    kHIDUsage_Csmr_ALOnlineActivityBrowswer= 0x1C5, /* Selector */
+    kHIDUsage_Csmr_ALResearchOrSearchBrowswer   = 0x1C6, /* Selector */
+    kHIDUsage_Csmr_ALAudioPlayer= 0x1C7, /* Selector */
+    kHIDUsage_Csmr_ALNavigation = 0x1C8, /* Selector */
+    /* 0x1C9 - 0x1FF Reserved */
+    kHIDUsage_Csmr_GenericGUIApplicationControls    = 0x200,    /* Named Array */
+    kHIDUsage_Csmr_ACNew    = 0x201,    /* Selector */
+    kHIDUsage_Csmr_ACOpen    = 0x202,    /* Selector */
+    kHIDUsage_Csmr_ACClose    = 0x203,    /* Selector */
+    kHIDUsage_Csmr_ACExit    = 0x204,    /* Selector */
+    kHIDUsage_Csmr_ACMaximize    = 0x205,    /* Selector */
+    kHIDUsage_Csmr_ACMinimize    = 0x206,    /* Selector */
+    kHIDUsage_Csmr_ACSave    = 0x207,    /* Selector */
+    kHIDUsage_Csmr_ACPrint    = 0x208,    /* Selector */
+    kHIDUsage_Csmr_ACProperties    = 0x209,    /* Selector */
+    kHIDUsage_Csmr_ACUndo    = 0x21A,    /* Selector */
+    kHIDUsage_Csmr_ACCopy    = 0x21B,    /* Selector */
+    kHIDUsage_Csmr_ACCut    = 0x21C,    /* Selector */
+    kHIDUsage_Csmr_ACPaste    = 0x21D,    /* Selector */
+    kHIDUsage_Csmr_AC    = 0x21E,    /* Selector */
+    kHIDUsage_Csmr_ACFind    = 0x21F,    /* Selector */
+    kHIDUsage_Csmr_ACFindandReplace    = 0x220,    /* Selector */
+    kHIDUsage_Csmr_ACSearch    = 0x221,    /* Selector */
+    kHIDUsage_Csmr_ACGoTo    = 0x222,    /* Selector */
+    kHIDUsage_Csmr_ACHome    = 0x223,    /* Selector */
+    kHIDUsage_Csmr_ACBack    = 0x224,    /* Selector */
+    kHIDUsage_Csmr_ACForward    = 0x225,    /* Selector */
+    kHIDUsage_Csmr_ACStop    = 0x226,    /* Selector */
+    kHIDUsage_Csmr_ACRefresh    = 0x227,    /* Selector */
+    kHIDUsage_Csmr_ACPreviousLink    = 0x228,    /* Selector */
+    kHIDUsage_Csmr_ACNextLink    = 0x229,    /* Selector */
+    kHIDUsage_Csmr_ACBookmarks    = 0x22A,    /* Selector */
+    kHIDUsage_Csmr_ACHistory    = 0x22B,    /* Selector */
+    kHIDUsage_Csmr_ACSubscriptions    = 0x22C,    /* Selector */
+    kHIDUsage_Csmr_ACZoomIn    = 0x22D,    /* Selector */
+    kHIDUsage_Csmr_ACZoomOut    = 0x22E,    /* Selector */
+    kHIDUsage_Csmr_ACZoom    = 0x22F,    /* Selector */
+    kHIDUsage_Csmr_ACFullScreenView    = 0x230,    /* Selector */
+    kHIDUsage_Csmr_ACNormalView    = 0x231,    /* Selector */
+    kHIDUsage_Csmr_ACViewToggle    = 0x232,    /* Selector */
+    kHIDUsage_Csmr_ACScrollUp    = 0x233,    /* Selector */
+    kHIDUsage_Csmr_ACScrollDown    = 0x234,    /* Selector */
+    kHIDUsage_Csmr_ACScroll    = 0x235,    /* Selector */
+    kHIDUsage_Csmr_ACPanLeft    = 0x236,    /* Selector */
+    kHIDUsage_Csmr_ACPanRight    = 0x237,    /* Selector */
+    kHIDUsage_Csmr_ACPan    = 0x238,    /* Selector */
+    kHIDUsage_Csmr_ACNewWindow    = 0x239,    /* Selector */
+    kHIDUsage_Csmr_ACTileHorizontally    = 0x23A,    /* Selector */
+    kHIDUsage_Csmr_ACTileVertically    = 0x23B,    /* Selector */
+    kHIDUsage_Csmr_ACFormat    = 0x23C,    /* Selector */
+    kHIDUsage_Csmr_ACEdit   = 0x23D,    /* Selector */
+    kHIDUsage_Csmr_ACBold   = 0x23E,    /* Selector */
+    kHIDUsage_Csmr_ACItalics    = 0x23F,    /* Selector */
+    kHIDUsage_Csmr_ACUnderline  = 0x240,    /* Selector */
+    kHIDUsage_Csmr_ACStrikethrough  = 0x241,    /* Selector */
+    kHIDUsage_Csmr_ACSubscript  = 0x242,    /* Selector */
+    kHIDUsage_Csmr_ACSuperscript    = 0x243,    /* Selector */
+    kHIDUsage_Csmr_ACAllCaps    = 0x244,    /* Selector */
+    kHIDUsage_Csmr_ACRotate = 0x245,    /* Selector */
+    kHIDUsage_Csmr_ACResize = 0x246,    /* Selector */
+    kHIDUsage_Csmr_ACFlipHorizontal = 0x247,    /* Selector */
+    kHIDUsage_Csmr_ACFlipVertical   = 0x248,    /* Selector */
+    kHIDUsage_Csmr_ACMirrorHorizontal   = 0x249,    /* Selector */
+    kHIDUsage_Csmr_ACMirrorVertical = 0x24A,    /* Selector */
+    kHIDUsage_Csmr_ACFontSelect = 0x24B,    /* Selector */
+    kHIDUsage_Csmr_ACFontColor  = 0x24C,    /* Selector */
+    kHIDUsage_Csmr_ACFontSize   = 0x24D,    /* Selector */
+    kHIDUsage_Csmr_ACJustifyLeft    = 0x24E,    /* Selector */
+    kHIDUsage_Csmr_ACJustifyCenterH = 0x24F,    /* Selector */
+    kHIDUsage_Csmr_ACJustifyRight   = 0x250,    /* Selector */
+    kHIDUsage_Csmr_ACJustifyBlockH  = 0x251,    /* Selector */
+    kHIDUsage_Csmr_ACJustifyTop     = 0x252,    /* Selector */
+    kHIDUsage_Csmr_ACJustifyCenterV = 0x253,    /* Selector */
+    kHIDUsage_Csmr_ACJustifyBottom  = 0x254,    /* Selector */
+    kHIDUsage_Csmr_ACJustifyBlockV  = 0x255,    /* Selector */
+    kHIDUsage_Csmr_ACIndentyDecrease    = 0x256,    /* Selector */
+    kHIDUsage_Csmr_ACIndentyIncrease    = 0x257,    /* Selector */
+    kHIDUsage_Csmr_ACNumberedList   = 0x258,    /* Selector */
+    kHIDUsage_Csmr_ACRestartNumbering   = 0x259,    /* Selector */
+    kHIDUsage_Csmr_ACBulletedList   = 0x25A,    /* Selector */
+    kHIDUsage_Csmr_ACPromote    = 0x25B,    /* Selector */
+    kHIDUsage_Csmr_ACDemote = 0x25C,    /* Selector */
+    kHIDUsage_Csmr_ACYes    = 0x25D,    /* Selector */
+    kHIDUsage_Csmr_ACNo = 0x25E,    /* Selector */
+    kHIDUsage_Csmr_ACCancel = 0x25F,    /* Selector */
+    kHIDUsage_Csmr_ACCatalog    = 0x260,    /* Selector */
+    kHIDUsage_Csmr_ACBuyOrCheckout  = 0x261,    /* Selector */
+    kHIDUsage_Csmr_ACAddToCart  = 0x262,    /* Selector */
+    kHIDUsage_Csmr_ACExpand = 0x263,    /* Selector */
+    kHIDUsage_Csmr_ACExpandAll  = 0x264,    /* Selector */
+    kHIDUsage_Csmr_ACCollapse   = 0x265,    /* Selector */
+    kHIDUsage_Csmr_ACCollapseAll    = 0x266,    /* Selector */
+    kHIDUsage_Csmr_ACPrintPreview   = 0x267,    /* Selector */
+    kHIDUsage_Csmr_ACPasteSpecial   = 0x268,    /* Selector */
+    kHIDUsage_Csmr_ACInsertMode = 0x269,    /* Selector */
+    kHIDUsage_Csmr_ACDelete = 0x26A,    /* Selector */
+    kHIDUsage_Csmr_ACLock   = 0x26B,    /* Selector */
+    kHIDUsage_Csmr_ACUnlock = 0x26C,    /* Selector */
+    kHIDUsage_Csmr_ACProtect    = 0x26D,    /* Selector */
+    kHIDUsage_Csmr_ACUnprotect  = 0x26E,    /* Selector */
+    kHIDUsage_Csmr_ACAttachComment  = 0x26F,    /* Selector */
+    kHIDUsage_Csmr_ACDetachComment  = 0x270,    /* Selector */
+    kHIDUsage_Csmr_ACViewComment    = 0x271,    /* Selector */
+    kHIDUsage_Csmr_ACSelectWord = 0x272,    /* Selector */
+    kHIDUsage_Csmr_ACSelectSentence = 0x273,    /* Selector */
+    kHIDUsage_Csmr_ACSelectParagraph    = 0x274,    /* Selector */
+    kHIDUsage_Csmr_ACSelectColumn   = 0x275,    /* Selector */
+    kHIDUsage_Csmr_ACSelectRow  = 0x276,    /* Selector */
+    kHIDUsage_Csmr_ACSelectTable    = 0x277,    /* Selector */
+    kHIDUsage_Csmr_ACSelectObject   = 0x278,    /* Selector */
+    kHIDUsage_Csmr_ACRedoOrRepeat   = 0x279,    /* Selector */
+    kHIDUsage_Csmr_ACSort   = 0x27A,    /* Selector */
+    kHIDUsage_Csmr_ACSortAscending  = 0x27B,    /* Selector */
+    kHIDUsage_Csmr_ACSortDescending = 0x27C,    /* Selector */
+    kHIDUsage_Csmr_ACFilter = 0x27D,    /* Selector */
+    kHIDUsage_Csmr_ACSetClock   = 0x27E,    /* Selector */
+    kHIDUsage_Csmr_ACViewClock  = 0x27F,    /* Selector */
+    kHIDUsage_Csmr_ACSelectTimeZone = 0x280,    /* Selector */
+    kHIDUsage_Csmr_ACEditTimeZones  = 0x281,    /* Selector */
+    kHIDUsage_Csmr_ACSetAlarm   = 0x282,    /* Selector */
+    kHIDUsage_Csmr_ACClearAlarm = 0x283,    /* Selector */
+    kHIDUsage_Csmr_ACSnoozeAlarm    = 0x284,    /* Selector */
+    kHIDUsage_Csmr_ACResetAlarm = 0x285,    /* Selector */
+    kHIDUsage_Csmr_ACSynchronize    = 0x286,    /* Selector */
+    kHIDUsage_Csmr_ACSendOrReceive  = 0x287,    /* Selector */
+    kHIDUsage_Csmr_ACSendTo = 0x288,    /* Selector */
+    kHIDUsage_Csmr_ACReply  = 0x289,    /* Selector */
+    kHIDUsage_Csmr_ACReplyAll   = 0x28A,    /* Selector */
+    kHIDUsage_Csmr_ACForwardMessage = 0x28B,    /* Selector */
+    kHIDUsage_Csmr_ACSend   = 0x28C,    /* Selector */
+    kHIDUsage_Csmr_ACAttachFile = 0x28D,    /* Selector */
+    kHIDUsage_Csmr_ACUpload = 0x28E,    /* Selector */
+    kHIDUsage_Csmr_ACDownload   = 0x28F,    /* Selector */
+    kHIDUsage_Csmr_ACSetBorders = 0x290,    /* Selector */
+    kHIDUsage_Csmr_ACInsertRow  = 0x291,    /* Selector */
+    kHIDUsage_Csmr_ACInsertColumn   = 0x292,    /* Selector */
+    kHIDUsage_Csmr_ACInsertFile = 0x293,    /* Selector */
+    kHIDUsage_Csmr_ACInsertPicture  = 0x294,    /* Selector */
+    kHIDUsage_Csmr_ACInsertObject   = 0x295,    /* Selector */
+    kHIDUsage_Csmr_ACInsertSymbol   = 0x296,    /* Selector */
+    kHIDUsage_Csmr_ACSaveAndClose   = 0x297,    /* Selector */
+    kHIDUsage_Csmr_ACRename = 0x298,    /* Selector */
+    kHIDUsage_Csmr_ACMerge  = 0x299,    /* Selector */
+    kHIDUsage_Csmr_ACSplit  = 0x29A,    /* Selector */
+    kHIDUsage_Csmr_ACDistributeH    = 0x29B,    /* Selector */
+    kHIDUsage_Csmr_ACDistributeV    = 0x29C,    /* Selector */
+    kHIDUsage_Csmr_ACKeyboardLayoutSelect   = 0x29D,    /* One-Shot Control */
+    kHIDUsage_Csmr_ACNavigationGuidance     = 0x29E,    /* Selector */
+    kHIDUsage_Csmr_ACDesktopShowAllWindows  = 0x29F,    /* Selector */
+    kHIDUsage_Csmr_ACDesktopShowAllApplications = 0x2A0,    /* Selector */
+    /* 0x2A1 - 0xFFFF Reserved */
+    kHIDUsage_Csmr_Reserved = 0xFFFF
+};
+
+/* Digitizer Page (0x0D) */
+/* This section provides detailed descriptions of the usages employed by Digitizer Devices. */
+enum
+{
+    kHIDUsage_Dig_Digitizer                         = 0x01,     /* Application Collection */
+    kHIDUsage_Dig_Pen                               = 0x02,     /* Application Collection */
+    kHIDUsage_Dig_LightPen                          = 0x03,     /* Application Collection */
+    kHIDUsage_Dig_TouchScreen                       = 0x04,     /* Application Collection */
+    kHIDUsage_Dig_TouchPad                          = 0x05,     /* Application Collection */
+    kHIDUsage_Dig_WhiteBoard                        = 0x06,     /* Application Collection */
+    kHIDUsage_Dig_CoordinateMeasuringMachine        = 0x07,     /* Application Collection */
+    kHIDUsage_Dig_3DDigitizer                       = 0x08,     /* Application Collection */
+    kHIDUsage_Dig_StereoPlotter                     = 0x09,     /* Application Collection */
+    kHIDUsage_Dig_ArticulatedArm                    = 0x0A,     /* Application Collection */
+    kHIDUsage_Dig_Armature                          = 0x0B,     /* Application Collection */
+    kHIDUsage_Dig_MultiplePointDigitizer            = 0x0C,     /* Application Collection */
+    kHIDUsage_Dig_FreeSpaceWand                     = 0x0D,     /* Application Collection */
+    kHIDUsage_Dig_DeviceConfiguration               = 0x0E,     /* Application Collection */
+    /* 0x0F - 0x1F Reserved */
+    kHIDUsage_Dig_Stylus                            = 0x20,     /* Logical Collection */
+    kHIDUsage_Dig_Puck                              = 0x21,     /* Logical Collection */
+    kHIDUsage_Dig_Finger                            = 0x22,     /* Logical Collection */
+    kHIDUsage_Dig_DeviceSettings                    = 0x23,     /* Logical Collection */
+    kHIDUsage_Dig_GestureCharacter                  = 0x24,     /* Logical Collection */
+    /* 0x25 - 0x2F Reserved */
+    kHIDUsage_Dig_TipPressure                       = 0x30,     /* Dynamic Value */
+    kHIDUsage_Dig_BarrelPressure                    = 0x31,     /* Dynamic Value */
+    kHIDUsage_Dig_InRange                           = 0x32,     /* Momentary Control */
+    kHIDUsage_Dig_Touch                             = 0x33,     /* Momentary Control */
+    kHIDUsage_Dig_Untouch                           = 0x34,     /* One-Shot Control */
+    kHIDUsage_Dig_Tap                               = 0x35,     /* One-Shot Control */
+    kHIDUsage_Dig_Quality                           = 0x36,     /* Dynamic Value */
+    kHIDUsage_Dig_DataValid                         = 0x37,     /* Momentary Control */
+    kHIDUsage_Dig_TransducerIndex                   = 0x38,     /* Dynamic Value */
+    kHIDUsage_Dig_TabletFunctionKeys                = 0x39,     /* Logical Collection */
+    kHIDUsage_Dig_ProgramChangeKeys                 = 0x3A,     /* Logical Collection */
+    kHIDUsage_Dig_BatteryStrength                   = 0x3B,     /* Dynamic Value */
+    kHIDUsage_Dig_Invert                            = 0x3C,     /* Momentary Control */
+    kHIDUsage_Dig_XTilt                             = 0x3D,     /* Dynamic Value */
+    kHIDUsage_Dig_YTilt                             = 0x3E,     /* Dynamic Value */
+    kHIDUsage_Dig_Azimuth                           = 0x3F,     /* Dynamic Value */
+    kHIDUsage_Dig_Altitude                          = 0x40,     /* Dynamic Value */
+    kHIDUsage_Dig_Twist                             = 0x41,     /* Dynamic Value */
+    kHIDUsage_Dig_TipSwitch                         = 0x42,     /* Momentary Control */
+    kHIDUsage_Dig_SecondaryTipSwitch                = 0x43,     /* Momentary Control */
+    kHIDUsage_Dig_BarrelSwitch                      = 0x44,     /* Momentary Control */
+    kHIDUsage_Dig_Eraser                            = 0x45,     /* Momentary Control */
+    kHIDUsage_Dig_TabletPick                        = 0x46,     /* Momentary Control */
+    kHIDUsage_Dig_TouchValid                        = 0x47,     /* Momentary Control */
+    kHIDUsage_Dig_Width                             = 0x48,     /* Dynamic Value */
+    kHIDUsage_Dig_Height                            = 0x49,     /* Dynamic Value */
+    /* 0x4A - 0x50 Reserved */
+    kHIDUsage_Dig_ContactIdentifier                 = 0x51,     /* Dynamic Value */
+    kHIDUsage_Dig_DeviceMode                        = 0x52,     /* Dynamic Value */
+    kHIDUsage_Dig_DeviceIdentifier                  = 0x53,     /* Dynamic Value */
+    kHIDUsage_Dig_ContactCount                      = 0x54,     /* Dynamic Value */
+    kHIDUsage_Dig_ContactCountMaximum               = 0x55,     /* Static Value */
+    
+    /* 0x56 - 0x5F Reserved */
+    kHIDUsage_Dig_GestureCharacterEnable            = 0x60,     /* Dynamic Flag */
+    kHIDUsage_Dig_GestureCharacterQuality           = 0x61,     /* Dynamic Value */
+    kHIDUsage_Dig_GestureCharacterDataLength        = 0x62,     /* Dynamic Value */
+    kHIDUsage_Dig_GestureCharacterData              = 0x63,     /* Buffered Bytes */
+    kHIDUsage_Dig_GestureCharacterEncoding          = 0x64,     /* Named Array */
+    kHIDUsage_Dig_GestureCharacterEncodingUTF8      = 0x65,     /* Selector */
+    kHIDUsage_Dig_GestureCharacterEncodingUTF16LE   = 0x66,     /* Selector */
+    kHIDUsage_Dig_GestureCharacterEncodingUTF16BE   = 0x67,     /* Selector */
+    kHIDUsage_Dig_GestureCharacterEncodingUTF32LE   = 0x68,     /* Selector */
+    kHIDUsage_Dig_GestureCharacterEncodingUTF32BE   = 0x69,     /* Selector */
+    
+    /* 0x70 - 0xFFFF Reserved */
+    kHIDUsage_Dig_Reserved                          = 0xFFFF
+};
+
+/* Physical Interface Device Page (0x0F) */
+/* This section provides detailed descriptions of the usages employed by Power Devices. */
+enum
+{
+    kHIDUsage_PID_PhysicalInterfaceDevice = 0x01,        /* CA - A collection of PID usages */
+    /* 0x02 - 0x1F Reserved */
+    kHIDUsage_PID_Normal = 0x20,                        /* DV - A force applied perpendicular to the surface of an object */
+    kHIDUsage_PID_SetEffectReport = 0x21,                /* XXX */
+    kHIDUsage_PID_EffectBlockIndex = 0x22,                /* XXX */
+    kHIDUsage_PID_ParamBlockOffset = 0x23,                /* XXX */
+    kHIDUsage_PID_ROM_Flag = 0x24,                        /* XXX */
+    kHIDUsage_PID_EffectType = 0x25,                    /* XXX */
+    kHIDUsage_PID_ET_ConstantForce = 0x26,                /* XXX */
+    kHIDUsage_PID_ET_Ramp = 0x27,                        /* XXX */
+    kHIDUsage_PID_ET_CustomForceData = 0x28,            /* XXX */
+    /* 0x29 - 0x2F Reserved */
+    kHIDUsage_PID_ET_Square = 0x30,                        /* XXX */
+    kHIDUsage_PID_ET_Sine = 0x31,                        /* XXX */
+    kHIDUsage_PID_ET_Triangle = 0x32,                    /* XXX */
+    kHIDUsage_PID_ET_SawtoothUp = 0x33,                    /* XXX */
+    kHIDUsage_PID_ET_SawtoothDown = 0x34,                /* XXX */
+    /* 0x35 - 0x3F Reserved */
+    kHIDUsage_PID_ET_Spring = 0x40,                        /* XXX */
+    kHIDUsage_PID_ET_Damper = 0x41,                        /* XXX */
+    kHIDUsage_PID_ET_Inertia = 0x42,                    /* XXX */
+    kHIDUsage_PID_ET_Friction = 0x43,                    /* XXX */
+    /* 0x44 - 0x4F Reserved */
+    kHIDUsage_PID_Duration = 0x50,                        /* XXX */
+    kHIDUsage_PID_SamplePeriod = 0x51,                    /* XXX */
+    kHIDUsage_PID_Gain = 0x52,                            /* XXX */
+    kHIDUsage_PID_TriggerButton = 0x53,                    /* XXX */
+    kHIDUsage_PID_TriggerRepeatInterval = 0x54,            /* XXX */
+    kHIDUsage_PID_AxesEnable = 0x55,                    /* XXX */
+    kHIDUsage_PID_DirectionEnable = 0x56,                /* XXX */
+    kHIDUsage_PID_Direction = 0x57,                        /* XXX */
+    kHIDUsage_PID_TypeSpecificBlockOffset = 0x58,        /* XXX */
+    kHIDUsage_PID_BlockType = 0x59,                        /* XXX */
+    kHIDUsage_PID_SetEnvelopeReport = 0x5A,                /* XXX */
+    kHIDUsage_PID_AttackLevel = 0x5B,                    /* XXX */
+    kHIDUsage_PID_AttackTime = 0x5C,                    /* XXX */
+    kHIDUsage_PID_FadeLevel = 0x5D,                        /* XXX */
+    kHIDUsage_PID_FadeTime = 0x5E,                        /* XXX */
+    kHIDUsage_PID_SetConditionReport = 0x5F,            /* XXX */
+    
+    kHIDUsage_PID_CP_Offset = 0x60,                        /* XXX */
+    kHIDUsage_PID_PositiveCoefficient = 0x61,            /* XXX */
+    kHIDUsage_PID_NegativeCoefficient = 0x62,            /* XXX */
+    kHIDUsage_PID_PositiveSaturation = 0x63,            /* XXX */
+    kHIDUsage_PID_NegativeSaturation = 0x64,            /* XXX */
+    kHIDUsage_PID_DeadBand = 0x65,                        /* XXX */
+    kHIDUsage_PID_DownloadForceSample = 0x66,            /* XXX */
+    kHIDUsage_PID_IsochCustomForceEnable = 0x67,        /* XXX */
+    kHIDUsage_PID_CustomForceDataReport = 0x68,            /* XXX */
+    kHIDUsage_PID_CustomForceData = 0x69,                /* XXX */
+    kHIDUsage_PID_CustomForceVendorDefinedData = 0x6A,    /* XXX */
+    kHIDUsage_PID_SetCustomForceReport = 0x6B,            /* XXX */
+    kHIDUsage_PID_CustomForceDataOffset = 0x6C,            /* XXX */
+    kHIDUsage_PID_SampleCount = 0x6D,                    /* XXX */
+    kHIDUsage_PID_SetPeriodicReport = 0x6E,                /* XXX */
+    kHIDUsage_PID_Offset = 0x6F,                        /* XXX */
+    
+    kHIDUsage_PID_Magnitude = 0x70,                        /* XXX */
+    kHIDUsage_PID_Phase = 0x71,                            /* XXX */
+    kHIDUsage_PID_Period = 0x72,                        /* XXX */
+    kHIDUsage_PID_SetConstantForceReport = 0x73,        /* XXX */
+    kHIDUsage_PID_SetRampForceReport = 0x74,            /* XXX */
+    kHIDUsage_PID_RampStart = 0x75,                        /* XXX */
+    kHIDUsage_PID_RampEnd = 0x76,                        /* XXX */
+    kHIDUsage_PID_EffectOperationReport = 0x77,            /* XXX */
+    kHIDUsage_PID_EffectOperation = 0x78,                /* XXX */
+    kHIDUsage_PID_OpEffectStart = 0x79,                    /* XXX */
+    kHIDUsage_PID_OpEffectStartSolo = 0x7A,                /* XXX */
+    kHIDUsage_PID_OpEffectStop = 0x7B,                    /* XXX */
+    kHIDUsage_PID_LoopCount = 0x7C,                        /* XXX */
+    kHIDUsage_PID_DeviceGainReport = 0x7D,                /* XXX */
+    kHIDUsage_PID_DeviceGain = 0x7E,                    /* XXX */
+    kHIDUsage_PID_PoolReport = 0x7F,                    /* XXX */
+    
+    kHIDUsage_PID_RAM_PoolSize = 0x80,                    /* XXX */
+    kHIDUsage_PID_ROM_PoolSize = 0x81,                    /* XXX */
+    kHIDUsage_PID_ROM_EffectBlockCount = 0x82,            /* XXX */
+    kHIDUsage_PID_SimultaneousEffectsMax = 0x83,        /* XXX */
+    kHIDUsage_PID_PoolAlignment = 0x84,                    /* XXX */
+    kHIDUsage_PID_PoolMoveReport = 0x85,                /* XXX */
+    kHIDUsage_PID_MoveSource = 0x86,                    /* XXX */
+    kHIDUsage_PID_MoveDestination = 0x87,                /* XXX */
+    kHIDUsage_PID_MoveLength = 0x88,                    /* XXX */
+    kHIDUsage_PID_BlockLoadReport = 0x89,                /* XXX */
+    /* 0x8A Reserved */
+    kHIDUsage_PID_BlockLoadStatus = 0x8B,                /* XXX */
+    kHIDUsage_PID_BlockLoadSuccess = 0x8C,                /* XXX */
+    kHIDUsage_PID_BlockLoadFull = 0x8D,                    /* XXX */
+    kHIDUsage_PID_BlockLoadError = 0x8E,                /* XXX */
+    kHIDUsage_PID_BlockHandle = 0x8F,                    /* XXX */
+    
+    kHIDUsage_PID_BlockFreeReport = 0x90,                /* XXX */
+    kHIDUsage_PID_TypeSpecificBlockHandle = 0x91,        /* XXX */
+    kHIDUsage_PID_StateReport = 0x92,                    /* XXX */
+    /* 0x93 Reserved */
+    kHIDUsage_PID_EffectPlaying = 0x94,                    /* XXX */
+    kHIDUsage_PID_DeviceControlReport = 0x95,            /* XXX */
+    kHIDUsage_PID_DeviceControl = 0x96,                    /* XXX */
+    kHIDUsage_PID_DC_EnableActuators = 0x97,            /* XXX */
+    kHIDUsage_PID_DC_DisableActuators = 0x98,            /* XXX */
+    kHIDUsage_PID_DC_StopAllEffects = 0x99,                /* XXX */
+    kHIDUsage_PID_DC_DeviceReset = 0x9A,                /* XXX */
+    kHIDUsage_PID_DC_DevicePause = 0x9B,                /* XXX */
+    kHIDUsage_PID_DC_DeviceContinue = 0x9C,                /* XXX */
+    /* 0x9d - 0x9E Reserved */
+    kHIDUsage_PID_DevicePaused = 0x9F,                    /* XXX */
+    
+    kHIDUsage_PID_ActuatorsEnabled = 0xA0,                /* XXX */
+    /* 0xA1 - 0xA3 Reserved */
+    kHIDUsage_PID_SafetySwitch = 0xA4,                    /* XXX */
+    kHIDUsage_PID_ActuatorOverrideSwitch = 0xA5,        /* XXX */
+    kHIDUsage_PID_ActuatorPower = 0xA6,                    /* XXX */
+    kHIDUsage_PID_StartDelay = 0xA7,                    /* XXX */
+    kHIDUsage_PID_ParameterBlockSize = 0xA8,            /* XXX */
+    kHIDUsage_PID_DeviceManagedPool = 0xA9,                /* XXX */
+    kHIDUsage_PID_SharedParameterBlocks = 0xAA,            /* XXX */
+    kHIDUsage_PID_CreateNewEffectReport = 0xAB,            /* XXX */
+    kHIDUsage_PID_RAM_PoolAvailable = 0xAC,                /* XXX */
+    /* 0xAD - 0xFFFF Reserved */
+    kHIDUsage_PID_Reserved = 0xFFFF
+};
+
+/* AlphanumericDisplay Page (0x14) */
+/* The Alphanumeric Display page is intended for use by simple alphanumeric displays that are used on consumer devices. */
+enum
+{
+    kHIDUsage_AD_AlphanumericDisplay    = 0x01,    /* Application Collection */
+    /* 0x02 - 0x1F Reserved */
+    kHIDUsage_AD_DisplayAttributesReport    = 0x20,    /* Logical Collection */
+    kHIDUsage_AD_ASCIICharacterSet    = 0x21,    /* Static Flag */
+    kHIDUsage_AD_DataReadBack    = 0x22,    /* Static Flag */
+    kHIDUsage_AD_FontReadBack    = 0x23,    /* Static Flag */
+    kHIDUsage_AD_DisplayControlReport    = 0x24,    /* Logical Collection */
+    kHIDUsage_AD_ClearDisplay    = 0x25,    /* Dynamic Flag */
+    kHIDUsage_AD_DisplayEnable    = 0x26,    /* Dynamic Flag */
+    kHIDUsage_AD_ScreenSaverDelay    = 0x27,    /* Static Value */
+    kHIDUsage_AD_ScreenSaverEnable    = 0x28,    /* Dynamic Flag */
+    kHIDUsage_AD_VerticalScroll    = 0x29,    /* Static Flag */
+    kHIDUsage_AD_HorizontalScroll    = 0x2A,    /* Static Flag */
+    kHIDUsage_AD_CharacterReport    = 0x2B,    /* Logical Collection */
+    kHIDUsage_AD_DisplayData    = 0x2C,    /* Dynamic Value */
+    kHIDUsage_AD_DisplayStatus    = 0x2D,    /* Logical Collection */
+    kHIDUsage_AD_StatNotReady    = 0x2E,    /* Selector */
+    kHIDUsage_AD_StatReady    = 0x2F,    /* Selector */
+    kHIDUsage_AD_ErrNotaloadablecharacter    = 0x30,    /* Selector */
+    kHIDUsage_AD_ErrFontdatacannotberead    = 0x31,    /* Selector */
+    kHIDUsage_AD_CursorPositionReport    = 0x32,    /* Logical Collection */
+    kHIDUsage_AD_Row    = 0x33,    /* Dynamic Value */
+    kHIDUsage_AD_Column    = 0x34,    /* Dynamic Value */
+    kHIDUsage_AD_Rows    = 0x35,    /* Static Value */
+    kHIDUsage_AD_Columns    = 0x36,    /* Static Value */
+    kHIDUsage_AD_CursorPixelPositioning    = 0x37,    /* Static Flag */
+    kHIDUsage_AD_CursorMode    = 0x38,    /* Dynamic Flag */
+    kHIDUsage_AD_CursorEnable    = 0x39,    /* Dynamic Flag */
+    kHIDUsage_AD_CursorBlink    = 0x3A,    /* Dynamic Flag */
+    kHIDUsage_AD_FontReport    = 0x3B,    /* Logical Collection */
+    kHIDUsage_AD_FontData    = 0x3C,    /* Buffered Byte */
+    kHIDUsage_AD_CharacterWidth    = 0x3D,    /* Static Value */
+    kHIDUsage_AD_CharacterHeight    = 0x3E,    /* Static Value */
+    kHIDUsage_AD_CharacterSpacingHorizontal    = 0x3F,    /* Static Value */
+    kHIDUsage_AD_CharacterSpacingVertical    = 0x40,    /* Static Value */
+    kHIDUsage_AD_UnicodeCharacterSet    = 0x41,    /* Static Flag */
+    /* 0x42 - 0xFFFF Reserved */
+    kHIDUsage_AD_Reserved = 0xFFFF
+};
+
+/* Sensor Page (0x20) */
+/* The Sensor page is intended for use by devices that capture biometric, electrical, environmental, light, location, mechanical, motion, orientation, scanner, etc events. */
+enum
+{
+    kHIDUsage_Snsr_Undefined                            = 0x00,
+    kHIDUsage_Snsr_Sensor                               = 0x01,     /* Application/Physical Collection */
+    /* 0x02 - 0x0F Reserved */
+    kHIDUsage_Snsr_Biometric                            = 0x10,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Biometric_HumanPresence              = 0x11,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Biometric_HumanProximity             = 0x12,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Biometric_HumanTouch                 = 0x13,     /* Application/Physical Collection */
+    /* 0x14 - 0x1F Reserved */
+    kHIDUsage_Snsr_Electrical                           = 0x20,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Electrical_Capacitance               = 0x21,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Electrical_Current                   = 0x22,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Electrical_Power                     = 0x23,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Electrical_Inductance                = 0x24,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Electrical_Resistance                = 0x25,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Electrical_Voltage                   = 0x26,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Electrical_Potentiometer             = 0x27,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Electrical_Frequency                 = 0x28,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Electrical_Period                    = 0x29,     /* Application/Physical Collection */
+    /* 0x2A - 0x2F Reserved */
+    kHIDUsage_Snsr_Environmental                        = 0x30,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Environmental_AtmosphericPressure    = 0x31,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Environmental_Humidity               = 0x32,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Environmental_Temperature            = 0x33,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Environmental_WindDirection          = 0x34,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Environmental_WindSpeed              = 0x35,     /* Application/Physical Collection */
+    /* 0x36 - 0x3F Reserved */
+    kHIDUsage_Snsr_Light                                = 0x40,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Light_AmbientLight                   = 0x41,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Light_ConsumerInfrared               = 0x42,     /* Application/Physical Collection */
+    /* 0x43 - 0x4F Reserved */
+    kHIDUsage_Snsr_Location                             = 0x50,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Location_Broadcast                   = 0x51,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Location_DeadReckoning               = 0x52,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Location_GPS                         = 0x53,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Location_Lookup                      = 0x54,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Location_Other                       = 0x55,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Location_Static                      = 0x56,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Location_Triangulation               = 0x57,     /* Application/Physical Collection */
+    /* 0x58 - 0x5F Reserved */
+    kHIDUsage_Snsr_Mechanical                           = 0x60,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Mechanical_BooleanSwitch             = 0x61,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Mechanical_BooleanSwitchArray        = 0x62,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Mechanical_MultivalueSwitch          = 0x63,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Mechanical_Force                     = 0x64,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Mechanical_Pressure                  = 0x65,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Mechanical_Strain                    = 0x66,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Mechanical_Weight                    = 0x67,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Mechanical_HapticVibrator            = 0x68,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Mechanical_HallEffectSwitch          = 0x69,     /* Application/Physical Collection */
+    /* 0x6A - 0x6F Reserved */
+    kHIDUsage_Snsr_Motion                               = 0x70,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_Accelerometer1D               = 0x71,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_Accelerometer2D               = 0x72,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_Accelerometer3D               = 0x73,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_Gyrometer1D                   = 0x74,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_Gyrometer2D                   = 0x75,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_Gyrometer3D                   = 0x76,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_MotionDetector                = 0x77,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_Speedometer                   = 0x78,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_Accelerometer                 = 0x79,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Motion_Gyrometer                     = 0x7A,     /* Application/Physical Collection */
+    /* 0x7B - 0x7F Reserved */
+    kHIDUsage_Snsr_Orientation                          = 0x80,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_Compass1D                = 0x81,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_Compass2D                = 0x82,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_Compass3D                = 0x83,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_Inclinometer1D           = 0x84,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_Inclinometer2D           = 0x85,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_Inclinometer3D           = 0x86,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_Distance1D               = 0x87,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_Distance2D               = 0x88,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_Distance3D               = 0x89,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_DeviceOrientation        = 0x8A,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_CompassD                 = 0x8B,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_InclinometerD            = 0x8C,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Orientation_DistanceD                = 0x8D,     /* Application/Physical Collection */
+    /* 0x8E - 0x8F Reserved */
+    kHIDUsage_Snsr_Scanner                              = 0x90,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Scanner_Barcode                      = 0x91,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Scanner_RFID                         = 0x92,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Scanner_NFC                          = 0x93,     /* Application/Physical Collection */
+    /* 0x94 - 0x9F Reserved */
+    kHIDUsage_Snsr_Time                                 = 0xA0,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Time_AlarmTimer                      = 0xA1,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Time_RealTimeClock                   = 0xA2,     /* Application/Physical Collection */
+    /* 0xA3 - 0xDF Reserved */
+    kHIDUsage_Snsr_Other                                = 0xE0,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Other_Custom                         = 0xE1,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Other_Generic                        = 0xE2,     /* Application/Physical Collection */
+    kHIDUsage_Snsr_Other_GenericEnumerator              = 0xE3,     /* Application/Physical Collection */
+    /* 0xE4 - 0xEF Reserved */
+    /* 0xF0 - 0xFF Vendor Reserved */
+    
+    /* Common Sensor Type Data Fields */
+
+    /* Usage Switches used in conjunction with other Data Usages. The value of the modifier is OR-ed in to the upper nibble of the 16bit Data Usage. */
+    kHIDUsage_Snsr_Modifier_None                                = 0x0,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_ChangeSensitivityAbsolute           = 0x1,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_Max                                 = 0x2,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_Min                                 = 0x3,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_Accuracy                            = 0x4,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_Resolution                          = 0x5,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_ThresholdHigh                       = 0x6,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_ThresholdLow                        = 0x7,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_CalibrationOffset                   = 0x8,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_CalibrationMultiplier               = 0x9,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_ReportInterval                      = 0xA,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_FrequencyMax                        = 0xB,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_PeriodMax                           = 0xC,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_ChangeSensitivityPercentRange       = 0xD,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_ChangeSensitivityPercentRelative    = 0xE,      /* Data Field Usage Switch */
+    kHIDUsage_Snsr_Modifier_VendorDefined                       = 0xF,      /* Data Field Usage Switch */
+
+    /* Event Usages */
+    kHIDUsage_Snsr_Event                                        = 0x0200,
+    kHIDUsage_Snsr_Event_SensorState                            = 0x0201,
+    kHIDUsage_Snsr_Event_SensorEvent                            = 0x0202,
+    /* 0x0203 - 0x02FF Event Reserved */
+    
+    kHIDUsage_Snsr_Event_SensorState_Undefined                  = 0x0800,
+    kHIDUsage_Snsr_Event_SensorState_Ready                      = 0x0801,
+    kHIDUsage_Snsr_Event_SensorState_NotAvailable               = 0x0802,
+    kHIDUsage_Snsr_Event_SensorState_NoData                     = 0x0803,
+    kHIDUsage_Snsr_Event_SensorState_Initializing               = 0x0804,
+    kHIDUsage_Snsr_Event_SensorState_AccessDenied               = 0x0805,
+    kHIDUsage_Snsr_Event_SensorState_Error                      = 0x0806,
+    /* 0x0807 - 0x080F Reserved */
+    
+    kHIDUsage_Snsr_Event_SensorEvent_Unknown                    = 0x0810,
+    kHIDUsage_Snsr_Event_SensorEvent_StateChanged               = 0x0811,
+    kHIDUsage_Snsr_Event_SensorEvent_PropertyChanged            = 0x0812,
+    kHIDUsage_Snsr_Event_SensorEvent_DataUpdated                = 0x0813,
+    kHIDUsage_Snsr_Event_SensorEvent_PollResponse               = 0x0814,
+    kHIDUsage_Snsr_Event_SensorEvent_ChangeSensitivity          = 0x0815,
+    kHIDUsage_Snsr_Event_SensorEvent_RangeMaxReached            = 0x0816,
+    kHIDUsage_Snsr_Event_SensorEvent_RangeMinReached            = 0x0817,
+    kHIDUsage_Snsr_Event_SensorEvent_HighThresholdCrossUp       = 0x0818,
+    kHIDUsage_Snsr_Event_SensorEvent_HighThresholdCrossDown     = 0x0819,
+    kHIDUsage_Snsr_Event_SensorEvent_LowThresholdCrossUp        = 0x081A,
+    kHIDUsage_Snsr_Event_SensorEvent_LowThresholdCrossDown      = 0x081B,
+    kHIDUsage_Snsr_Event_SensorEvent_ZeroThresholdCrossUp       = 0x081C,
+    kHIDUsage_Snsr_Event_SensorEvent_ZeroThresholdCrossDown     = 0x081D,
+    kHIDUsage_Snsr_Event_SensorEvent_PeriodExceeded             = 0x081E,
+    kHIDUsage_Snsr_Event_SensorEvent_FrequencyExceeded          = 0x081F,
+    kHIDUsage_Snsr_Event_SensorEvent_ComplexTrigger             = 0x0820,
+    /* 0x0821 - 0x082F Reserved */
+
+    /* Property Usages */
+    kHIDUsage_Snsr_Property                                     = 0x0300,
+    kHIDUsage_Snsr_Property_FriendlyName                        = 0x0301,
+    kHIDUsage_Snsr_Property_PersistentUniqueID                  = 0x0302,
+    kHIDUsage_Snsr_Property_SensorStatus                        = 0x0303,
+    kHIDUsage_Snsr_Property_MinimumReportInterval               = 0x0304,
+    kHIDUsage_Snsr_Property_Manufacturer                        = 0x0305,
+    kHIDUsage_Snsr_Property_Model                               = 0x0306,
+    kHIDUsage_Snsr_Property_SerialNumber                        = 0x0307,
+    kHIDUsage_Snsr_Property_Description                         = 0x0308,
+    kHIDUsage_Snsr_Property_ConnectionType                      = 0x0309,
+    kHIDUsage_Snsr_Property_DevicePath                          = 0x030A,
+    kHIDUsage_Snsr_Property_HardwareRevision                    = 0x030B,
+    kHIDUsage_Snsr_Property_FirmwareVersion                     = 0x030C,
+    kHIDUsage_Snsr_Property_ReleaseData                         = 0x030D,
+    kHIDUsage_Snsr_Property_ReportInterval                      = 0x030E,
+    kHIDUsage_Snsr_Property_ChangeSensitivityAbsolute           = 0x030F,
+    kHIDUsage_Snsr_Property_ChangeSensitivityPercentRange       = 0x0310,
+    kHIDUsage_Snsr_Property_ChangeSensitivityPercentRelative    = 0x0311,
+    kHIDUsage_Snsr_Property_Accuracy                            = 0x0312,
+    kHIDUsage_Snsr_Property_Resolution                          = 0x0313,
+    kHIDUsage_Snsr_Property_Maximum                             = 0x0314,
+    kHIDUsage_Snsr_Property_Minimum                             = 0x0315,
+    kHIDUsage_Snsr_Property_ReportingState                      = 0x0316,
+    kHIDUsage_Snsr_Property_SamplingRate                        = 0x0317,
+    kHIDUsage_Snsr_Property_ResponseCurve                       = 0x0318,
+    kHIDUsage_Snsr_Property_PowerState                          = 0x0319,
+    kHIDUsage_Snsr_Property_MaxFIFOEvents                       = 0x031A,
+    kHIDUsage_Snsr_Property_ReportLatency                       = 0x031B,
+
+    /* 0x031C - 0x03FF Reserved */
+    
+    kHIDUsage_Snsr_Property_ConnectionType_Integrated           = 0x0830,
+    kHIDUsage_Snsr_Property_ConnectionType_Attached             = 0x0831,
+    kHIDUsage_Snsr_Property_ConnectionType_External             = 0x0832,
+    /* 0x0833 - 0x083F Reserved */
+    kHIDUsage_Snsr_Property_ReportingState_NoEvents             = 0x0840,
+    kHIDUsage_Snsr_Property_ReportingState_AllEvents            = 0x0841,
+    kHIDUsage_Snsr_Property_ReportingState_ThresholdEvents      = 0x0842,
+    kHIDUsage_Snsr_Property_ReportingState_WakeNoEvents         = 0x0843,
+    kHIDUsage_Snsr_Property_ReportingState_WakeAllEvents        = 0x0844,
+    kHIDUsage_Snsr_Property_ReportingState_WakeThresholdEvents  = 0x0845,
+    /* 0x0846 - 0x084F Reserved */
+    kHIDUsage_Snsr_Property_PowerState_Undefined                = 0x0850,
+    kHIDUsage_Snsr_Property_PowerState_D0_FullPower             = 0x0851,
+    kHIDUsage_Snsr_Property_PowerState_D1_LowPower              = 0x0852,
+    kHIDUsage_Snsr_Property_PowerState_D2_Standby               = 0x0853,
+    kHIDUsage_Snsr_Property_PowerState_D3_Sleep                 = 0x0854,
+    kHIDUsage_Snsr_Property_PowerState_D4_PowerOff              = 0x0855,
+    /* 0x0855 - 0x085F Reserved */
+    kHIDUsage_Snsr_Light_Illuminance                            = 0x04D1,
+    
+    /* Specific Sensor Type Data Fields */
+    
+    /* Location Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Location                                = 0x0400,
+    kHIDUsage_Snsr_Data_Location_Reserved                       = 0x0401,
+    kHIDUsage_Snsr_Data_Location_AltitudeAntennaSeaLevel        = 0x0402,
+    kHIDUsage_Snsr_Data_Location_DifferentialReferenceStationID = 0x0403,
+    kHIDUsage_Snsr_Data_Location_AltitudeEllipsoidError         = 0x0404,
+    kHIDUsage_Snsr_Data_Location_AltitudeEllipsoid              = 0x0405,
+    kHIDUsage_Snsr_Data_Location_AltitudeSeaLevelError          = 0x0406,
+    kHIDUsage_Snsr_Data_Location_AltitudeSeaLevel               = 0x0407,
+    kHIDUsage_Snsr_Data_Location_DifferentialGPSDataAge         = 0x0408,
+    kHIDUsage_Snsr_Data_Location_ErrorRadius                    = 0x0409,
+    
+    kHIDUsage_Snsr_Data_Location_FixQuality                     = 0x040A,
+    kHIDUsage_Snsr_Data_Location_FixQualityNoFix                = 0x0870,
+    kHIDUsage_Snsr_Data_Location_FixQualityGPS                  = 0x0871,
+    kHIDUsage_Snsr_Data_Location_FixQualityDGPS                 = 0x0872,
+    
+    kHIDUsage_Snsr_Data_Location_FixType                        = 0x040B,
+    kHIDUsage_Snsr_Data_Location_FixTypeNoFix                   = 0x0880,
+    kHIDUsage_Snsr_Data_Location_FixTypeGPSSPSMode              = 0x0881,
+    kHIDUsage_Snsr_Data_Location_FixTypeDGPSSPSMode             = 0x0882,
+    kHIDUsage_Snsr_Data_Location_FixTypeGPSPPSMode              = 0x0883,
+    kHIDUsage_Snsr_Data_Location_FixTypeRealTimeKinematic       = 0x0884,
+    kHIDUsage_Snsr_Data_Location_FixTypeFloatRTK                = 0x0885,
+    kHIDUsage_Snsr_Data_Location_FixTypeEstimated               = 0x0886,
+    kHIDUsage_Snsr_Data_Location_FixTypeManualInputMode         = 0x0887,
+    kHIDUsage_Snsr_Data_Location_FixTypeSimulatorMode           = 0x0888,
+    
+    kHIDUsage_Snsr_Data_Location_GeoidalSeparation              = 0x040C,
+    
+    kHIDUsage_Snsr_Data_Location_GPSOperationMode               = 0x040D,
+    kHIDUsage_Snsr_Data_Location_GPSOperationModeManual         = 0x0890,
+    kHIDUsage_Snsr_Data_Location_GPSOperationModeAutomatic      = 0x0891,
+    
+    kHIDUsage_Snsr_Data_Location_GPSSelectionMode               = 0x040E,
+    kHIDUsage_Snsr_Data_Location_GPSSelectionModeAutonomous     = 0x08A0,
+    kHIDUsage_Snsr_Data_Location_GPSSelectionModeDGPS           = 0x08A1,
+    kHIDUsage_Snsr_Data_Location_GPSSelectionModeEstimated      = 0x08A2,
+    kHIDUsage_Snsr_Data_Location_GPSSelectionModeManualInput    = 0x08A3,
+    kHIDUsage_Snsr_Data_Location_GPSSelectionModeSimulator      = 0x08A4,
+    kHIDUsage_Snsr_Data_Location_GPSSelectionModeDataNotValid   = 0x08A5,
+    
+    kHIDUsage_Snsr_Data_Location_GPSStatus                      = 0x040F,
+    kHIDUsage_Snsr_Data_Location_GPSStatusDataValid             = 0x08B0,
+    kHIDUsage_Snsr_Data_Location_GPSStatusDataNotValid          = 0x08B1,
+    
+    kHIDUsage_Snsr_Data_Location_PositionDilutionOfPrecision    = 0x0410,
+    kHIDUsage_Snsr_Data_Location_HorizontalDilutionOfPrecision  = 0x0411,
+    kHIDUsage_Snsr_Data_Location_VerticalDilutionOfPrecision    = 0x0412,
+    kHIDUsage_Snsr_Data_Location_Latitude                       = 0x0413,
+    kHIDUsage_Snsr_Data_Location_Longitude                      = 0x0414,
+    kHIDUsage_Snsr_Data_Location_TrueHeading                    = 0x0415,
+    kHIDUsage_Snsr_Data_Location_MagneticHeading                = 0x0416,
+    kHIDUsage_Snsr_Data_Location_MagneticVariation              = 0x0417,
+    kHIDUsage_Snsr_Data_Location_Speed                          = 0x0418,
+    kHIDUsage_Snsr_Data_Location_SatellitesInView               = 0x0419,
+    kHIDUsage_Snsr_Data_Location_SatellitesInViewAzimuth        = 0x041A,
+    kHIDUsage_Snsr_Data_Location_SatellitesInViewElevation      = 0x041B,
+    kHIDUsage_Snsr_Data_Location_SatellitesInViewIDs            = 0x041C,
+    kHIDUsage_Snsr_Data_Location_SatellitesInViewPRNs           = 0x041D,
+    kHIDUsage_Snsr_Data_Location_SatellitesInViewSNRatios       = 0x041E,
+    kHIDUsage_Snsr_Data_Location_SatellitesUsedCount            = 0x041F,
+    kHIDUsage_Snsr_Data_Location_SatellitesUsedPRNs             = 0x0420,
+    kHIDUsage_Snsr_Data_Location_NMEASentence                   = 0x0421,
+    kHIDUsage_Snsr_Data_Location_AddressLine1                   = 0x0422,
+    kHIDUsage_Snsr_Data_Location_AddressLine2                   = 0x0423,
+    kHIDUsage_Snsr_Data_Location_City                           = 0x0424,
+    kHIDUsage_Snsr_Data_Location_StateOrProvince                = 0x0425,
+    kHIDUsage_Snsr_Data_Location_CountryOrRegion                = 0x0426,
+    kHIDUsage_Snsr_Data_Location_PostalCode                     = 0x0427,
+    /* 0x0428 - 0x0429 Reserved */
+    
+    /* Location Sensor Properties */
+    kHIDUsage_Snsr_Property_Location                            = 0x042A,
+    kHIDUsage_Snsr_Property_Location_DesiredAccuracy            = 0x042B,
+    kHIDUsage_Snsr_Property_Location_AccuracyDefault            = 0x0860,
+    kHIDUsage_Snsr_Property_Location_AccuracyHigh               = 0x0861,
+    kHIDUsage_Snsr_Property_Location_AccuracyMedium             = 0x0862,
+    kHIDUsage_Snsr_Property_Location_AccuracyLow                = 0x0863,
+    /* 0x042C - 0x042F Reserved */
+    
+    /* Environmental Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Environmental                           = 0x0430,
+    kHIDUsage_Snsr_Data_Environmental_AtmosphericPressure       = 0x0431,
+    kHIDUsage_Snsr_Data_Environmental_Reserved                  = 0x0432,
+    kHIDUsage_Snsr_Data_Environmental_RelativeHumidity          = 0x0433,
+    kHIDUsage_Snsr_Data_Environmental_Temperature               = 0x0434,
+    kHIDUsage_Snsr_Data_Environmental_WindDirection             = 0x0435,
+    kHIDUsage_Snsr_Data_Environmental_WindSpeed                 = 0x0436,
+    /* 0x0437 - 0x043F Reserved */
+    
+    /* Environmental Sensor Properties */
+    kHIDUsage_Snsr_Property_Environmental                       = 0x0440,
+    kHIDUsage_Snsr_Property_Environmental_ReferencePressure     = 0x0441,
+    /* 0x0442 - 0x044F Reserved */
+    
+    /* Motion Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Motion                                  = 0x0450,
+    kHIDUsage_Snsr_Data_Motion_State                            = 0x0451,
+    kHIDUsage_Snsr_Data_Motion_Acceleration                     = 0x0452,
+    kHIDUsage_Snsr_Data_Motion_AccelerationAxisX                = 0x0453,
+    kHIDUsage_Snsr_Data_Motion_AccelerationAxisY                = 0x0454,
+    kHIDUsage_Snsr_Data_Motion_AccelerationAxisZ                = 0x0455,
+    kHIDUsage_Snsr_Data_Motion_AngularVelocity                  = 0x0456,
+    kHIDUsage_Snsr_Data_Motion_AngularVelocityXAxis             = 0x0457,
+    kHIDUsage_Snsr_Data_Motion_AngularVelocityYAxis             = 0x0458,
+    kHIDUsage_Snsr_Data_Motion_AngularVelocityZAxis             = 0x0459,
+    kHIDUsage_Snsr_Data_Motion_AngularPosition                  = 0x045A,
+    kHIDUsage_Snsr_Data_Motion_AngularPositionXAxis             = 0x045B,
+    kHIDUsage_Snsr_Data_Motion_AngularPositionYAxis             = 0x045C,
+    kHIDUsage_Snsr_Data_Motion_AngularPositionZAxis             = 0x045D,
+    kHIDUsage_Snsr_Data_Motion_Speed                            = 0x045E,
+    kHIDUsage_Snsr_Data_Motion_Intensity                        = 0x045F,
+    /* 0x0460 - 0x046F Reserved */
+    
+    /* Orientation Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Orientation                                 = 0x0470,
+    kHIDUsage_Snsr_Data_Orientation_Heading                         = 0x0471,
+    kHIDUsage_Snsr_Data_Orientation_HeadingXAxis                    = 0x0472,
+    kHIDUsage_Snsr_Data_Orientation_HeadingYAxis                    = 0x0473,
+    kHIDUsage_Snsr_Data_Orientation_HeadingZAxis                    = 0x0474,
+    kHIDUsage_Snsr_Data_Orientation_HeadingCompensatedMagneticNorth = 0x0475,
+    kHIDUsage_Snsr_Data_Orientation_HeadingCompensatedTrueNorth     = 0x0476,
+    kHIDUsage_Snsr_Data_Orientation_HeadingMagneticNorth            = 0x0477,
+    kHIDUsage_Snsr_Data_Orientation_HeadingTrueNorth                = 0x0478,
+    kHIDUsage_Snsr_Data_Orientation_Distance                        = 0x0479,
+    kHIDUsage_Snsr_Data_Orientation_DistanceXAxis                   = 0x047A,
+    kHIDUsage_Snsr_Data_Orientation_DistanceYAxis                   = 0x047B,
+    kHIDUsage_Snsr_Data_Orientation_DistanceZAxis                   = 0x047C,
+    kHIDUsage_Snsr_Data_Orientation_DistanceOutOfRange              = 0x047D,
+    kHIDUsage_Snsr_Data_Orientation_Tilt                            = 0x047E,
+    kHIDUsage_Snsr_Data_Orientation_TiltXAxis                       = 0x047F,
+    kHIDUsage_Snsr_Data_Orientation_TiltYAxis                       = 0x0480,
+    kHIDUsage_Snsr_Data_Orientation_TiltZAxis                       = 0x0481,
+    kHIDUsage_Snsr_Data_Orientation_RotationMatrix                  = 0x0482,
+    kHIDUsage_Snsr_Data_Orientation_Quaternion                      = 0x0483,
+    kHIDUsage_Snsr_Data_Orientation_MagneticFlux                    = 0x0484,
+    kHIDUsage_Snsr_Data_Orientation_MagneticFluxXAxis               = 0x0485,
+    kHIDUsage_Snsr_Data_Orientation_MagneticFluxYAxis               = 0x0486,
+    kHIDUsage_Snsr_Data_Orientation_MagneticFluxZAxis               = 0x0487,
+    /* 0x0488 - 0x048F Reserved */
+    
+    /* Mechanical Sensor Data Field */
+    kHIDUsage_Snsr_Data_Mechanical                              = 0x0490,
+    kHIDUsage_Snsr_Data_Mechanical_BooleanSwitchState           = 0x0491,
+    kHIDUsage_Snsr_Data_Mechanical_BooleanSwitchArrayStates     = 0x0492,
+    kHIDUsage_Snsr_Data_Mechanical_MultivalueSwitchValue        = 0x0493,
+    kHIDUsage_Snsr_Data_Mechanical_Force                        = 0x0494,
+    kHIDUsage_Snsr_Data_Mechanical_AbsolutePressure             = 0x0495,
+    kHIDUsage_Snsr_Data_Mechanical_GaugePressure                = 0x0496,
+    kHIDUsage_Snsr_Data_Mechanical_Strain                       = 0x0497,
+    kHIDUsage_Snsr_Data_Mechanical_Weight                       = 0x0498,
+    /* 0x0499 - 0x49F Reserved */
+    
+    /* Mechanical Sensor Properties */
+    kHIDUsage_Snsr_Property_Mechanical                          = 0x04A0,
+    kHIDUsage_Snsr_Property_Mechanical_VibrationState           = 0x04A1,
+    kHIDUsage_Snsr_Property_Mechanical_ForwardVibrationSpeed    = 0x04A2,
+    kHIDUsage_Snsr_Property_Mechanical_BackwardVibrationSpeed   = 0x04A3,
+    /* 0x04A4 - 0x04AF Reserved */
+    
+    /* Biometric Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Biometric                               = 0x04B0,
+    kHIDUsage_Snsr_Data_Biometric_HumanPresence                 = 0x04B1,
+    kHIDUsage_Snsr_Data_Biometric_HumanProximityRange           = 0x04B2,
+    kHIDUsage_Snsr_Data_Biometric_HumanProximityOutOfRange      = 0x04B3,
+    kHIDUsage_Snsr_Data_Biometric_HumanTouchState               = 0x04B4,
+    /* 0x04B5 - 0x04CF Reserved */
+    
+    /* Light Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Light                                   = 0x04D0,
+    kHIDUsage_Snsr_Data_Light_Illuminance                       = 0x04D1,
+    kHIDUsage_Snsr_Data_Light_ColorTemperature                  = 0x04D2,
+    kHIDUsage_Snsr_Data_Light_Chromaticity                      = 0x04D3,
+    kHIDUsage_Snsr_Data_Light_ChromaticityX                     = 0x04D4,
+    kHIDUsage_Snsr_Data_Light_ChromaticityY                     = 0x04D5,
+    kHIDUsage_Snsr_Data_Light_ConsumerIRSentenceReceive         = 0x04D6,
+    /* 0x04D7 - 0x04DF Reserved */
+    
+    /* Light Sensor Properties */
+    kHIDUsage_Snsr_Property_Light                               = 0x04E0,
+    kHIDUsage_Snsr_Property_Light_ConsumerIRSentenceSend        = 0x04E1,
+    /* 0x04E2 - 0x04EF Reserved */
+    
+    /* Scanner Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Scanner                                 = 0x04F0,
+    kHIDUsage_Snsr_Data_Scanner_RFIDTag40Bit                    = 0x04F1,
+    kHIDUsage_Snsr_Data_Scanner_NFCSentenceReceive              = 0x04F2,
+    /* 0x04F3 - 0x04F7 Reserved */
+    
+    /* Scanner Sensor Properties */
+    kHIDUsage_Snsr_Property_Scanner                             = 0x04F8,
+    kHIDUsage_Snsr_Property_Scanner_NFCSentenceSend             = 0x0F49,
+    /* 0x04FA - 0x04FF Reserved */
+    
+    /* Electrical Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Electrical                              = 0x0500,
+    kHIDUsage_Snsr_Data_Electrical_Capacitance                  = 0x0501,
+    kHIDUsage_Snsr_Data_Electrical_Current                      = 0x0502,
+    kHIDUsage_Snsr_Data_Electrical_ElectricalPower              = 0x0503,
+    kHIDUsage_Snsr_Data_Electrical_Inductance                   = 0x0504,
+    kHIDUsage_Snsr_Data_Electrical_Resistance                   = 0x0505,
+    kHIDUsage_Snsr_Data_Electrical_Voltage                      = 0x0506,
+    kHIDUsage_Snsr_Data_Electrical_Frequency                    = 0x0507,
+    kHIDUsage_Snsr_Data_Electrical_Period                       = 0x0508,
+    kHIDUsage_Snsr_Data_Electrical_PercentOfRange               = 0x0509,
+    /* 0x050A - 0x051F Reserved */
+    
+    /* Time Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Time                                    = 0x0520,
+    kHIDUsage_Snsr_Data_Time_Year                               = 0x0521,
+    kHIDUsage_Snsr_Data_Time_Month                              = 0x0522,
+    kHIDUsage_Snsr_Data_Time_Day                                = 0x0523,
+    
+    kHIDUsage_Snsr_Data_Time_DayOfWeek                          = 0x0524,
+    kHIDUsage_Snsr_Data_Time_DayOfWeekSunday                    = 0x08C0,
+    kHIDUsage_Snsr_Data_Time_DayOfWeekMonday                    = 0x08C1,
+    kHIDUsage_Snsr_Data_Time_DayOfWeekTuesday                   = 0x08C2,
+    kHIDUsage_Snsr_Data_Time_DayOfWeekWednesday                 = 0x08C3,
+    kHIDUsage_Snsr_Data_Time_DayOfWeekThursday                  = 0x08C4,
+    kHIDUsage_Snsr_Data_Time_DayOfWeekFriday                    = 0x08C5,
+    kHIDUsage_Snsr_Data_Time_DayOfWeekSaturday                  = 0x08C6,
+    
+    kHIDUsage_Snsr_Data_Time_Hour                               = 0x0525,
+    kHIDUsage_Snsr_Data_Time_Minute                             = 0x0526,
+    kHIDUsage_Snsr_Data_Time_Second                             = 0x0527,
+    kHIDUsage_Snsr_Data_Time_Millisecond                        = 0x0528,
+    kHIDUsage_Snsr_Data_Time_Timestamp                          = 0x0529,
+    kHIDUsage_Snsr_Data_Time_JulianDayOfYear                    = 0x052A,
+    /* 0x052B - 0x052F Reserved */
+    
+    /* Time Sensor Properties */
+    kHIDUsage_Snsr_Property_Time                                = 0x0530,
+    kHIDUsage_Snsr_Property_Time_TimeZoneOffsetFromUTC          = 0x0531,
+    kHIDUsage_Snsr_Property_Time_TimeZoneName                   = 0x0532,
+    kHIDUsage_Snsr_Property_Time_DaylightSavingsTimeObserved    = 0x0533,
+    kHIDUsage_Snsr_Property_Time_TimeTrimAdjustment             = 0x0534,
+    kHIDUsage_Snsr_Property_Time_ArmAlarm                       = 0x0535,
+    /* 0x0536 - 0x053F Reserved */
+    
+    /* Custom Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Custom                                  = 0x0540,
+    kHIDUsage_Snsr_Data_Custom_Usage                            = 0x0541,
+    kHIDUsage_Snsr_Data_Custom_BooleanArray                     = 0x0542,
+    kHIDUsage_Snsr_Data_Custom_Value                            = 0x0543,
+    kHIDUsage_Snsr_Data_Custom_Value1                           = 0x0544,
+    kHIDUsage_Snsr_Data_Custom_Value2                           = 0x0545,
+    kHIDUsage_Snsr_Data_Custom_Value3                           = 0x0546,
+    kHIDUsage_Snsr_Data_Custom_Value4                           = 0x0547,
+    kHIDUsage_Snsr_Data_Custom_Value5                           = 0x0548,
+    kHIDUsage_Snsr_Data_Custom_Value6                           = 0x0549,
+    /* 0x054A - 0x055F Reserved */
+};
+
+/* Power Device Page (0x84) */
+/* This section provides detailed descriptions of the usages employed by Power Devices. */
+enum
+{
+    
+    kHIDUsage_PD_Undefined = 0x00,                /* Power Device Undefined Usage */
+    kHIDUsage_PD_iName = 0x01,                    /* CL- Power Device Name Index */
+    kHIDUsage_PD_PresentStatus = 0x02,            /* CL- Power Device Present Status */
+    kHIDUsage_PD_ChangedStatus = 0x03,            /* CA- Power Device Changed Status */
+    kHIDUsage_PD_UPS = 0x04,                    /* CA- Uninterruptible Power Supply */
+    kHIDUsage_PD_PowerSupply = 0x05,            /* CA- Power Supply */
+    kHIDUsage_PD_PeripheralDevice = 0x06,       /* CA- Perpheral Device */
+    /* Reserved 0x07 - 0x0F */
+    kHIDUsage_PD_BatterySystem = 0x10,            /* CP- Battery System power module */
+    kHIDUsage_PD_BatterySystemID = 0x11,        /* SV IF- Battery System ID */
+    kHIDUsage_PD_Battery = 0x12,                /* CP- Battery */
+    kHIDUsage_PD_BatteryID = 0x13,                /* SV IF- Battery ID */
+    kHIDUsage_PD_Charger = 0x14,                /* CP- Charger */
+    kHIDUsage_PD_ChargerID = 0x15,                /* SV IF- Charger ID */
+    kHIDUsage_PD_PowerConverter = 0x16,            /* CP- Power Converter power module */
+    kHIDUsage_PD_PowerConverterID = 0x17,        /* SV IF- Power Converter ID */
+    kHIDUsage_PD_OutletSystem = 0x18,            /* CP- Outlet System power module */
+    kHIDUsage_PD_OutletSystemID = 0x19,            /* SV IF-Outlet System ID */
+    kHIDUsage_PD_Input = 0x1A,                    /* CP- Power Device Input */
+    kHIDUsage_PD_InputID = 0x1B,                /* SV IF- Power Device Input ID */
+    kHIDUsage_PD_Output = 0x1C,                    /* CP- Power Device Output */
+    kHIDUsage_PD_OutputID = 0x1D,                /* SV IF- Power Device Output ID */
+    kHIDUsage_PD_Flow = 0x1E,                    /* CP- Power Device Flow */
+    kHIDUsage_PD_FlowID = 0x1F,                    /* Item IF- Power Device Flow ID */
+    kHIDUsage_PD_Outlet = 0x20,                    /* CP- Power Device Outlet */
+    kHIDUsage_PD_OutletID = 0x21,                /* SV IF- Power Device Outlet ID */
+    kHIDUsage_PD_Gang = 0x22,                    /* CL/CP- Power Device Gang */
+    kHIDUsage_PD_GangID = 0x23,                    /* SV IF- Power Device Gang ID */
+    kHIDUsage_PD_PowerSummary = 0x24,            /* CL/CP- Power Device Power Summary */
+    kHIDUsage_PD_PowerSummaryID = 0x25,            /* SV IF- Power Device Power Summary ID */
+    /* Reserved 0x26 - 0x2F */
+    kHIDUsage_PD_Voltage = 0x30,                /* DV IF- Power Device Voltage */
+    kHIDUsage_PD_Current = 0x31,                /* DV IF- Power Device Current */
+    kHIDUsage_PD_Frequency = 0x32,                /* DV IF- Power Device Frequency */
+    kHIDUsage_PD_ApparentPower = 0x33,            /* DV IF- Power Device Apparent Power */
+    kHIDUsage_PD_ActivePower = 0x34,            /* DV IF- Power Device RMS Power */
+    kHIDUsage_PD_PercentLoad = 0x35,            /* DV IF- Power Device Percent Load */
+    kHIDUsage_PD_Temperature = 0x36,            /* DV IF- Power Device Temperature */
+    kHIDUsage_PD_Humidity = 0x37,                /* DV IF- Power Device Humidity */
+    kHIDUsage_PD_BadCount = 0x38,                /* DV IF- Power Device Bad Condition Count */
+    /* Reserved 0x39 - 0x3F */
+    kHIDUsage_PD_ConfigVoltage = 0x40,            /* SV/DV F- Power Device Nominal Voltage */
+    kHIDUsage_PD_ConfigCurrent = 0x41,            /* SV/DV F- Power Device Nominal Current */
+    kHIDUsage_PD_ConfigFrequency = 0x42,        /* SV/DV F- Power Device Nominal Frequency */
+    kHIDUsage_PD_ConfigApparentPower = 0x43,    /* SV/DV F- Power Device Nominal Apparent Power */
+    kHIDUsage_PD_ConfigActivePower = 0x44,        /* SV/DV F- Power Device Nominal RMS Power */
+    kHIDUsage_PD_ConfigPercentLoad = 0x45,        /* SV/DV F- Power Device Nominal Percent Load */
+    kHIDUsage_PD_ConfigTemperature = 0x46,        /* SV/DV F- Power Device Nominal Temperature */
+    kHIDUsage_PD_ConfigHumidity = 0x47,            /* SV/DV F- Power Device Nominal Humidity */
+    /* Reserved 0x48 - 0x4F */
+    kHIDUsage_PD_SwitchOnControl = 0x50,        /* DV F- Power Device Switch On Control */
+    kHIDUsage_PD_SwitchOffControl = 0x51,        /* DV F- Power Device Switch Off Control */
+    kHIDUsage_PD_ToggleControl = 0x52,            /* DV F- Power Device Toogle Sequence Control */
+    kHIDUsage_PD_LowVoltageTransfer = 0x53,        /* DV F- Power Device Min Transfer Voltage */
+    kHIDUsage_PD_HighVoltageTransfer = 0x54,    /* DV F- Power Device Max Transfer Voltage */
+    kHIDUsage_PD_DelayBeforeReboot = 0x55,        /* DV F- Power Device Delay Before Reboot */
+    kHIDUsage_PD_DelayBeforeStartup = 0x56,        /* DV F- Power Device Delay Before Startup */
+    kHIDUsage_PD_DelayBeforeShutdown = 0x57,    /* DV F- Power Device Delay Before Shutdown */
+    kHIDUsage_PD_Test = 0x58,                    /* DV F- Power Device Test Request/Result */
+    kHIDUsage_PD_ModuleReset = 0x59,            /* DV F- Power Device Reset Request/Result */
+    kHIDUsage_PD_AudibleAlarmControl = 0x5A,    /* DV F- Power Device Audible Alarm Control */
+    /* Reserved 0x5B - 0x5F */
+    kHIDUsage_PD_Present = 0x60,                /* DV IOF- Power Device Present */
+    kHIDUsage_PD_Good = 0x61,                    /* DV IOF- Power Device Good */
+    kHIDUsage_PD_InternalFailure = 0x62,        /* DV IOF- Power Device Internal Failure */
+    kHIDUsage_PD_VoltageOutOfRange = 0x63,        /* DV IOF- Power Device Voltage Out Of Range */
+    kHIDUsage_PD_FrequencyOutOfRange = 0x64,    /* DV IOF- Power Device Frequency Out Of Range */
+    kHIDUsage_PD_Overload = 0x65,                /* DV IOF- Power Device Overload */
+    kHIDUsage_PD_OverCharged = 0x66,            /* DV IOF- Power Device Over Charged */
+    kHIDUsage_PD_OverTemperature = 0x67,        /* DV IOF- Power Device Over Temperature */
+    kHIDUsage_PD_ShutdownRequested = 0x68,        /* DV IOF- Power Device Shutdown Requested */
+    kHIDUsage_PD_ShutdownImminent = 0x69,        /* DV IOF- Power Device Shutdown Imminent */
+    /* Reserved 0x6A */
+    kHIDUsage_PD_SwitchOnOff = 0x6B,            /* DV IOF- Power Device On/Off Switch Status */
+    kHIDUsage_PD_Switchable = 0x6C,                /* DV IOF- Power Device Switchable */
+    kHIDUsage_PD_Used = 0x6D,                    /* DV IOF- Power Device Used */
+    kHIDUsage_PD_Boost = 0x6E,                    /* DV IOF- Power Device Boosted */
+    kHIDUsage_PD_Buck = 0x6F,                    /* DV IOF- Power Device Bucked */
+    kHIDUsage_PD_Initialized = 0x70,            /* DV IOF- Power Device Initialized */
+    kHIDUsage_PD_Tested = 0x71,                    /* DV IOF- Power Device Tested */
+    kHIDUsage_PD_AwaitingPower = 0x72,            /* DV IOF- Power Device Awaiting Power */
+    kHIDUsage_PD_CommunicationLost = 0x73,        /* DV IOF- Power Device Communication Lost */
+    /* Reserved 0x74 - 0xFC */
+    kHIDUsage_PD_iManufacturer = 0xFD,            /* SV F- Power Device Manufacturer String Index */
+    kHIDUsage_PD_iProduct = 0xFE,                /* SV F- Power Device Product String Index */
+    kHIDUsage_PD_iserialNumber = 0xFF            /* SV F- Power Device Serial Number String Index */
+};
+
+/* Battery System Page (x85) */
+/* This section provides detailed descriptions of the usages employed by Battery Systems. */    
+enum
+{
+    kHIDUsage_BS_Undefined = 0x00,                /* Battery System Undefined */
+    kHIDUsage_BS_SMBBatteryMode = 0x01,            /* CL - SMB Mode */
+    kHIDUsage_BS_SMBBatteryStatus = 0x02,        /* CL - SMB Status */
+    kHIDUsage_BS_SMBAlarmWarning = 0x03,        /* CL - SMB Alarm Warning */
+    kHIDUsage_BS_SMBChargerMode = 0x04,            /* CL - SMB Charger Mode */
+    kHIDUsage_BS_SMBChargerStatus = 0x05,        /* CL - SMB Charger Status */
+    kHIDUsage_BS_SMBChargerSpecInfo = 0x06,        /* CL - SMB Charger Extended Status */
+    kHIDUsage_BS_SMBSelectorState = 0x07,        /* CL - SMB Selector State */
+    kHIDUsage_BS_SMBSelectorPresets = 0x08,        /* CL - SMB Selector Presets */
+    kHIDUsage_BS_SMBSelectorInfo = 0x09,        /* CL - SMB Selector Info */
+    /* Reserved 0x0A - 0x0F */
+    kHIDUsage_BS_OptionalMfgFunction1 = 0x10,    /* DV F - Battery System Optional SMB Mfg Function 1 */
+    kHIDUsage_BS_OptionalMfgFunction2 = 0x11,    /* DV F - Battery System Optional SMB Mfg Function 2 */
+    kHIDUsage_BS_OptionalMfgFunction3 = 0x12,    /* DV F - Battery System Optional SMB Mfg Function 3 */
+    kHIDUsage_BS_OptionalMfgFunction4 = 0x13,    /* DV F - Battery System Optional SMB Mfg Function 4 */
+    kHIDUsage_BS_OptionalMfgFunction5 = 0x14,    /* DV F - Battery System Optional SMB Mfg Function 5 */
+    kHIDUsage_BS_ConnectionToSMBus = 0x15,        /* DF F - Battery System Connection To System Management Bus */
+    kHIDUsage_BS_OutputConnection = 0x16,        /* DF F - Battery System Output Connection Status */
+    kHIDUsage_BS_ChargerConnection = 0x17,        /* DF F - Battery System Charger Connection */
+    kHIDUsage_BS_BatteryInsertion = 0x18,        /* DF F - Battery System Battery Insertion */
+    kHIDUsage_BS_Usenext = 0x19,                /* DF F - Battery System Use Next */
+    kHIDUsage_BS_OKToUse = 0x1A,                /* DF F - Battery System OK To Use */
+    kHIDUsage_BS_BatterySupported = 0x1B,        /* DF F - Battery System Battery Supported */
+    kHIDUsage_BS_SelectorRevision = 0x1C,        /* DF F - Battery System Selector Revision */
+    kHIDUsage_BS_ChargingIndicator = 0x1D,        /* DF F - Battery System Charging Indicator */
+    /* Reserved 0x1E - 0x27 */
+    kHIDUsage_BS_ManufacturerAccess = 0x28,        /* DV F - Battery System Manufacturer Access */
+    kHIDUsage_BS_RemainingCapacityLimit = 0x29,    /* DV F - Battery System Remaining Capacity Limit */
+    kHIDUsage_BS_RemainingTimeLimit = 0x2A,        /* DV F - Battery System Remaining Time Limit */
+    kHIDUsage_BS_AtRate = 0x2B,                    /* DV F - Battery System At Rate... */
+    kHIDUsage_BS_CapacityMode = 0x2C,            /* DV F - Battery System Capacity Mode */
+    kHIDUsage_BS_BroadcastToCharger = 0x2D,        /* DV F - Battery System Broadcast To Charger */
+    kHIDUsage_BS_PrimaryBattery = 0x2E,            /* DV F - Battery System Primary Battery */
+    kHIDUsage_BS_ChargeController = 0x2F,        /* DV F - Battery System Charge Controller */
+    /* Reserved 0x30 - 0x3F */
+    kHIDUsage_BS_TerminateCharge = 0x40,        /* DF IOF - Battery System Terminate Charge */
+    kHIDUsage_BS_TerminateDischarge = 0x41,        /* DF IOF - Battery System Terminate Discharge */
+    kHIDUsage_BS_BelowRemainingCapacityLimit = 0x42, /* DF IOF - Battery System Below Remaining Capacity Limit */
+    kHIDUsage_BS_RemainingTimeLimitExpired = 0x43, /* DF IOF - Battery System Remaining Time Limit Expired */
+    kHIDUsage_BS_Charging = 0x44,                /* DF IOF - Battery System Charging */
+    kHIDUsage_BS_Discharging = 0x45,            /* DV IOF - Battery System Discharging */
+    kHIDUsage_BS_FullyCharged = 0x46,            /* DF IOF - Battery System Fully Charged */
+    kHIDUsage_BS_FullyDischarged = 0x47,        /* DV IOF - Battery System Fully Discharged */
+    kHIDUsage_BS_ConditioningFlag = 0x48,        /* DV IOF - Battery System Conditioning Flag */
+    kHIDUsage_BS_AtRateOK = 0x49,                /* DV IOF - Battery System At Rate OK */
+    kHIDUsage_BS_SMBErrorCode = 0x4A,            /* DF IOF - Battery System SMB Error Code */
+    kHIDUsage_BS_NeedReplacement = 0x4B,        /* DF IOF - Battery System Need Replacement */
+    /* Reserved 0x4C - 0x5F */
+    kHIDUsage_BS_AtRateTimeToFull = 0x60,        /* DV IF - Battery System At Rate Time To Full */
+    kHIDUsage_BS_AtRateTimeToEmpty = 0x61,        /* DV IF - Battery System At Rate Time To Empty */
+    kHIDUsage_BS_AverageCurrent = 0x62,            /* DV IF - Battery System Average Current */
+    kHIDUsage_BS_Maxerror = 0x63,                /* DV IF - Battery System Max Error */
+    kHIDUsage_BS_RelativeStateOfCharge = 0x64,    /* DV IF - Battery System Relative State Of Charge */
+    kHIDUsage_BS_AbsoluteStateOfCharge = 0x65,    /* DV IF - Battery System Absolute State Of Charge */
+    kHIDUsage_BS_RemainingCapacity = 0x66,        /* DV IF - Battery System Remaining Capacity */
+    kHIDUsage_BS_FullChargeCapacity = 0x67,        /* DV IF - Battery System Full Charge Capacity */
+    kHIDUsage_BS_RunTimeToEmpty = 0x68,            /* DV IF - Battery System Run Time To Empty */
+    kHIDUsage_BS_AverageTimeToEmpty = 0x69,        /* DV IF - Battery System Average Time To Empty */
+    kHIDUsage_BS_AverageTimeToFull = 0x6A,        /* DV IF - Battery System Average Time To Full */
+    kHIDUsage_BS_CycleCount = 0x6B,                /* DV IF - Battery System Cycle Count */
+    /* Reserved 0x6C - 0x7F */
+    kHIDUsage_BS_BattPackModelLevel = 0x80,        /* SV F - Battery System Batt Pack Model Level */
+    kHIDUsage_BS_InternalChargeController = 0x81, /* SF F - Battery System Internal Charge Controller */
+    kHIDUsage_BS_PrimaryBatterySupport = 0x82,    /* SF F - Battery System Primary Battery Support */
+    kHIDUsage_BS_DesignCapacity = 0x83,            /* SV F - Battery System Design Capacity */
+    kHIDUsage_BS_SpecificationInfo = 0x84,        /* SV F - Battery System Specification Info */
+    kHIDUsage_BS_ManufacturerDate = 0x85,        /* SV F - Battery System Manufacturer Date */
+    kHIDUsage_BS_SerialNumber = 0x86,            /* SV F - Battery System Serial Number */
+    kHIDUsage_BS_iManufacturerName = 0x87,        /* SV F - Battery System Manufacturer Name Index */
+    kHIDUsage_BS_iDevicename = 0x88,            /* SV F - Battery System Device Name Index */
+    kHIDUsage_BS_iDeviceChemistry = 0x89,        /* SV F - Battery System Device Chemistry Index */
+    kHIDUsage_BS_ManufacturerData = 0x8A,        /* SV F - Battery System Manufacturer Data */
+    kHIDUsage_BS_Rechargable = 0x8B,            /* SV F - Battery System Rechargable */
+    kHIDUsage_BS_WarningCapacityLimit = 0x8C,    /* SV F - Battery System Warning Capacity Limit */
+    kHIDUsage_BS_CapacityGranularity1 = 0x8D,    /* SV F - Battery System Capacity Granularity 1 */
+    kHIDUsage_BS_CapacityGranularity2 = 0x8E,    /* SV F - Battery System Capacity Granularity 2 */
+    kHIDUsage_BS_iOEMInformation = 0x8F,        /* SV F - Battery System OEM Information Index */
+    /* Reserved 0x90 - 0xBF */
+    kHIDUsage_BS_InhibitCharge = 0xC0,            /* DF IOF - Battery System Inhibit Charge */
+    kHIDUsage_BS_EnablePolling = 0xC1,            /* DF IOF - Battery System Enable Polling */
+    kHIDUsage_BS_ResetToZero = 0xC2,            /* DF IOF - Battery System Reset To Zero */
+    /* Reserved 0xC3 - 0xCF */
+    kHIDUsage_BS_ACPresent = 0xD0,                /* DF IOF - Battery System AC Present */
+    kHIDUsage_BS_BatteryPresent = 0xD1,            /* DF IOF - Battery System Battery Present */
+    kHIDUsage_BS_PowerFail = 0xD2,                /* DF IOF - Battery System Power Fail */
+    kHIDUsage_BS_AlarmInhibited = 0xD3,            /* DF IOF - Battery System Alarm Inhibited */
+    kHIDUsage_BS_ThermistorUnderRange = 0xD4,    /* DF IOF - Battery System Thermistor Under Range */
+    kHIDUsage_BS_ThermistorHot = 0xD5,            /* DF IOF - Battery System Thermistor Hot */
+    kHIDUsage_BS_ThermistorCold = 0xD6,            /* DF IOF - Battery System Thermistor Cold */
+    kHIDUsage_BS_ThermistorOverRange = 0xD7,    /* DF IOF - Battery System Thermistor Over Range */
+    kHIDUsage_BS_VoltageOutOfRange = 0xD8,        /* DF IOF - Battery System Voltage Out Of Range */
+    kHIDUsage_BS_CurrentOutOfRange = 0xD9,        /* DF IOF - Battery System Current Out Of Range */
+    kHIDUsage_BS_CurrentNotRegulated = 0xDA,    /* DF IOF - Battery System Current Not Regulated */
+    kHIDUsage_BS_VoltageNotRegulated = 0xDB,    /* DF IOF - Battery System Voltage Not Regulated */
+    kHIDUsage_BS_MasterMode = 0xDC,                /* DF IOF - Battery System Master Mode */
+    /* Reserved 0xDD - 0xEF */
+    kHIDUsage_BS_ChargerSelectorSupport = 0xF0,    /* SF F- Battery System Charger Support Selector */
+    kHIDUsage_BS_ChargerSpec = 0xF1,            /* SF F- Battery System Charger Specification */
+    kHIDUsage_BS_Level2 = 0xF2,                    /* SF F- Battery System Charger Level 2 */
+    kHIDUsage_BS_Level3 = 0xF3                    /* SF F- Battery System Charger Level 3 */
+    /* Reserved 0xF2 - 0xFF */
+};
+
+/* Bar Code Scanner Page (0x8C) */
+/* This section provides detailed descriptions of the usages employed by Bar Code Scanner Devices. */
+enum
+{
+    kHIDUsage_BCS_Undefined = 0x00,                     /* Bar Code Scanner Undefined Usage */
+    kHIDUsage_BCS_BadgeReader = 0x01,                   /* CA - Bar Code Badge Reader */
+    kHIDUsage_BCS_BarCodeScanner = 0x02,                /* CA -Bar Code Scanner */
+    kHIDUsage_BCS_DumbBarCodeScanner = 0x03,            /* CA -Dumb Bar Code Scanner  Usage */
+    kHIDUsage_BCS_CordlessScannerBase = 0x04,           /* CA -Cordless Base Usage */
+    kHIDUsage_BCS_BarCodeScannerCradle = 0x05,          /* CA -Bar Code Scanner Cradle Usage */
+    /* Reserved 0x06 - 0x0F */
+    kHIDUsage_BCS_AttributeReport = 0x10,               /* CL - Attribute Report */
+    kHIDUsage_BCS_SettingsReport = 0x11,                /* CL - Settings Report */
+    kHIDUsage_BCS_ScannedDataReport = 0x12,             /* CL - Scanned Data Report */
+    kHIDUsage_BCS_RawScannedDataReport = 0x13,          /* CL - Raw Scanned Data Report */
+    kHIDUsage_BCS_TriggerReport = 0x14,                 /* CL - Trigger Report */
+    kHIDUsage_BCS_StatusReport = 0x15,                  /* CL - Status Report */
+    kHIDUsage_BCS_UPC_EANControlReport = 0x16,          /* CL - UPC/EAN Control Report */
+    kHIDUsage_BCS_EAN2_3LabelControlReport = 0x17,      /* CL - EAN 2/3 Label Control Report */
+    kHIDUsage_BCS_Code39ControlReport = 0x18,           /* CL - Code 39 Control Report */
+    kHIDUsage_BCS_Interleaved2of5ControlReport = 0x19,  /* CL - Interleaved 2 of 5 Control Report */
+    kHIDUsage_BCS_Standard2of5ControlReport = 0x1A,     /* CL - Standard 2 of 5 Control Report */
+    kHIDUsage_BCS_MSIPlesseyControlReport = 0x1B,       /* CL - MSI Plessey Control Report */
+    kHIDUsage_BCS_CodabarControlReport = 0x1C,          /* CL - Codabar Control Report */
+    kHIDUsage_BCS_Code128ControlReport = 0x1D,          /* CL - Code 128 Control Report */
+    kHIDUsage_BCS_Misc1DControlReport = 0x1E,           /* CL - Misc 1D Control Report */
+    kHIDUsage_BCS_2DControlReport = 0x1F,               /* CL - 2D Control Report */
+    /* Reserved 0x20 - 0x2F */
+    kHIDUsage_BCS_Aiming_PointerMide = 0x30,            /* SF - Aiming Pointer Mode */
+    kHIDUsage_BCS_BarCodePresentSensor = 0x31,          /* SF - Bar Code Present Sensor */
+    kHIDUsage_BCS_Class1ALaser = 0x32,                  /* SF - Class 1A Laser */
+    kHIDUsage_BCS_Class2Laser = 0x33,                   /* SF - Class 2 Laser */
+    kHIDUsage_BCS_HeaterPresent = 0x34,                 /* SF - Heater Present */
+    kHIDUsage_BCS_ContactScanner = 0x35,                /* SF - Contact Scanner */
+    kHIDUsage_BCS_ElectronicArticleSurveillanceNotification = 0x36, /* SF - Electronic Article Surveillance Notification */
+    kHIDUsage_BCS_ConstantElectronicArticleSurveillance = 0x37, /* SF - Constant Electronic Article Surveillance */
+    kHIDUsage_BCS_ErrorIndication = 0x38,               /* SF - Error Indication */
+    kHIDUsage_BCS_FixedBeeper = 0x39,                   /* SF - Fixed Beeper */
+    kHIDUsage_BCS_GoodDecodeIndication = 0x3A,          /* SF - Good Decode Indication */
+    kHIDUsage_BCS_HandsFreeScanning = 0x3B,             /* SF - Hands Free Scanning */
+    kHIDUsage_BCS_IntrinsicallySafe = 0x3C,             /* SF - Intrinsically Safe */
+    kHIDUsage_BCS_KlasseEinsLaser = 0x3D,               /* SF - Klasse Eins Laser */
+    kHIDUsage_BCS_LongRangeScanner = 0x3E,              /* SF - Long Range Scanner */
+    kHIDUsage_BCS_MirrorSpeedControl = 0x3F,            /* SF - Mirror Speed Control */
+    kHIDUsage_BCS_NotOnFileIndication = 0x40,           /* SF - Not On File Indication */
+    kHIDUsage_BCS_ProgrammableBeeper = 0x41,            /* SF - Programmable Beeper */
+    kHIDUsage_BCS_Triggerless = 0x42,                   /* SF - Triggerless */
+    kHIDUsage_BCS_Wand = 0x43,                          /* SF - Wand */
+    kHIDUsage_BCS_WaterResistant = 0x44,                /* SF - Water Resistant */
+    kHIDUsage_BCS_MultiRangeScanner = 0x45,             /* SF - Multi-Range Scanner */
+    kHIDUsage_BCS_ProximitySensor = 0x46,               /* SF - Proximity Sensor */
+    /* Reserved 0x47 - 0x4C */
+    kHIDUsage_BCS_FragmentDecoding = 0x4D,              /* DF - Fragment Decoding */
+    kHIDUsage_BCS_ScannerReadConfidence = 0x4E,         /* DV - Scanner Read Confidence */
+    kHIDUsage_BCS_DataPrefix = 0x4F,                    /* NAry - Data Prefix  */
+    kHIDUsage_BCS_PrefixAIMI = 0x50,                    /* SEL - Prefix AIMI */
+    kHIDUsage_BCS_PrefixNone = 0x51,                    /* SEL - Prefix None */
+    kHIDUsage_BCS_PrefixProprietary = 0x52,             /* SEL - Prefix Proprietary */
+    /* Reserved 0x53 - 0x54 */
+    kHIDUsage_BCS_ActiveTime = 0x55,                    /* DV - Active Time */
+    kHIDUsage_BCS_AimingLaserPattern = 0x56,            /* DF - Aiming Laser Pattern */
+    kHIDUsage_BCS_BarCodePresent = 0x57,                /* OOC - Bar Code Present */
+    kHIDUsage_BCS_BeeperState = 0x58,                   /* OOC - Beeper State */
+    kHIDUsage_BCS_LaserOnTime = 0x59,                   /* DV - Laser On Time */
+    kHIDUsage_BCS_LaserState = 0x5A,                    /* OOC - Laser State */
+    kHIDUsage_BCS_LockoutTime = 0x5B,                   /* DV - Lockout Time */
+    kHIDUsage_BCS_MotorState = 0x5C,                    /* OOC - Motor State */
+    kHIDUsage_BCS_MotorTimeout = 0x5D,                  /* DV - Motor Timeout */
+    kHIDUsage_BCS_PowerOnResetScanner = 0x5E,           /* DF - Power On Reset Scanner */
+    kHIDUsage_BCS_PreventReadOfBarcodes = 0x5F,         /* DF - Prevent Read of Barcodes */
+    kHIDUsage_BCS_InitiateBarcodeRead = 0x60,           /* DF - Initiate Barcode Read */
+    kHIDUsage_BCS_TriggerState = 0x61,                  /* DF - Trigger State */
+    kHIDUsage_BCS_TriggerMode = 0x62,                   /* NAry - Trigger Mode */
+    kHIDUsage_BCS_TriggerModeBlinkingLaserOn = 0x63,    /* SEL - Trigger Mode Blinking Laser On */
+    kHIDUsage_BCS_TriggerModeContinuousLaserOn = 0x64,  /* SEL - Trigger Mode Continuous Laser On */
+    kHIDUsage_BCS_TriggerModeLaserOnWhilePulled = 0x65, /* SEL - Trigger Mode Laser on while Pulled */
+    kHIDUsage_BCS_TriggerModeLaserStaysOnAfterTriggerRelease = 0x66, /* SEL - Trigger Mode Laser stays on after Trigger Release */
+    /* Reserved 0x67 - 0x6C */
+    kHIDUsage_BCS_CommitParametersToNVM = 0x6D,         /* DF - Commit Parameters to NVM */
+    kHIDUsage_BCS_ParameterScanning = 0x6E,             /* DF - Parameter Scanning */
+    kHIDUsage_BCS_ParametersChanged = 0x6F,             /* OOC - Parameters Changed */
+    kHIDUsage_BCS_SetParameterDefaultValues = 0x70,     /* DF - Set parameter default values */
+    /* Reserved 0x71 - 0x74 */
+    kHIDUsage_BCS_ScannerInCradle = 0x75,               /* OOC - Scanner In Cradle */
+    kHIDUsage_BCS_ScannerInRange = 0x76,                /* OOC - Scanner In Range */
+    /* Reserved 0x77 - 0x79 */
+    kHIDUsage_BCS_AimDuration = 0x7A,                   /* DV - Aim Duration */
+    kHIDUsage_BCS_GoodReadLampDuration = 0x7B,          /* DV - Good Read Lamp Duration */
+    kHIDUsage_BCS_GoodReadLampIntensity = 0x7C,         /* DV - Good Read Lamp Intensity */
+    kHIDUsage_BCS_GoodReadLED = 0x7D,                   /* DF - Good Read LED */
+    kHIDUsage_BCS_GoodReadToneFrequency = 0x7E,         /* DV - Good Read Tone Frequency*/
+    kHIDUsage_BCS_GoodReadToneLength = 0x7F,            /* DV - Good Read Tone Length */
+    kHIDUsage_BCS_GoodReadToneVolume = 0x80,            /* DV - Good Read Tone Volume */
+    /* Reserved 0x81 */
+    kHIDUsage_BCS_NoReadMessage = 0x82,                 /* DF - No Read Message */
+    kHIDUsage_BCS_NotOnFileVolume = 0x83,               /* DV - Not on File Volume */
+    kHIDUsage_BCS_PowerupBeep = 0x84,                   /* DF - Powerup Beep */
+    kHIDUsage_BCS_SoundErrorBeep = 0x85,               /* DF - Sound Error Beep */
+    kHIDUsage_BCS_SoundGoodReadBeep = 0x86,             /* DF - Sound Good Read Beep */
+    kHIDUsage_BCS_SoundNotOnFileBeep = 0x87,            /* DF - Sound Not On File Beep */
+    kHIDUsage_BCS_GoodReadWhenToWrite = 0x88,           /* NArry - Good Read When to Write */
+    kHIDUsage_BCS_GRWTIAfterDecode = 0x89,              /* SEL - GRWTI After Decode */
+    kHIDUsage_BCS_GRWTIBeep_LampAfterTransmit = 0x8A,   /* SEL - GRWTI Beep/Lamp after transmit */
+    kHIDUsage_BCS_GRWTINoBeep_LampUseAtAll = 0x8B,      /* SEL - GRWTI No Beep/Lamp at all */
+    /* Reserved 0x8C - 0x90 */
+    kHIDUsage_BCS_BooklandEAN = 0x91,                   /* DF - Bookland EAN */
+    kHIDUsage_BCS_ConvertEAN8To13Type = 0x92,           /* DF - Convert EAN 8 to 13 Type */
+    kHIDUsage_BCS_ConvertUPCAToEAN_13 = 0x93,           /* DF - Convert UPC A to EAN-13 */
+    kHIDUsage_BCS_ConvertUPC_EToA = 0x94,               /* DF - Convert UPC-E to A */
+    kHIDUsage_BCS_EAN_13 = 0x95,                        /* DF - EAN-13 */
+    kHIDUsage_BCS_EAN_8 = 0x96,                         /* DF - EAN_8 */
+    kHIDUsage_BCS_EAN_99_128_Mandatory  = 0x97,         /* DF - EAN-99 128_Mandatory  */
+    kHIDUsage_BCS_EAN_99_P5_128_Optional = 0x98,        /* DF - EAN-99 P5/128_Optional */
+    /* Reserved 0x99 */
+    kHIDUsage_BCS_UPC_EAN = 0x9A,                       /* DF - UPC/EAN */
+    kHIDUsage_BCS_UPC_EANCouponCode = 0x9B,             /* DF - UPC/EAN Coupon Code */
+    kHIDUsage_BCS_UPC_EANPeriodicals = 0x9C,            /* DV - UPC/EAN Periodicals */
+    kHIDUsage_BCS_UPC_A = 0x9D,                         /* DF - UPC-A */
+    kHIDUsage_BCS_UPC_AWith128Mandatory = 0x9E,         /* DF - UPC-A with 128 Mandatory */
+    kHIDUsage_BCS_UPC_AWith128Optical = 0x9F,           /* DF - UPC-A with 128 Optical */
+    kHIDUsage_BCS_UPC_AWithP5Optional = 0xA0,           /* DF - UPC-A with P5 Optional */
+    kHIDUsage_BCS_UPC_E = 0xA1,                         /* DF - UPC-E */
+    kHIDUsage_BCS_UPC_E1 = 0xA2,                        /* DF - UPC-E1 */
+    /* Reserved 0xA3 - 0xA8 */
+    kHIDUsage_BCS_Periodical = 0xA9,                    /* NArry - Periodical */
+    kHIDUsage_BCS_PeriodicalAutoDiscriminatePlus2 = 0xAA,/* SEL - Periodical Auto-Discriminate + 2 */
+    kHIDUsage_BCS_PeriodicalOnlyDecodeWithPlus2 = 0xAB, /* SEL - Periodical Only Decode with + 2 */
+    kHIDUsage_BCS_PeriodicalIgnorePlus2 = 0xAC,         /* SEL - Periodical Ignore + 2 */
+    kHIDUsage_BCS_PeriodicalAutoDiscriminatePlus5 = 0xAD,/* SEL - Periodical Auto-Discriminate + 5 */
+    kHIDUsage_BCS_PeriodicalOnlyDecodeWithPlus5 = 0xAE, /* SEL - Periodical Only Decode with + 5 */
+    kHIDUsage_BCS_PeriodicalIgnorePlus5 = 0xAF,         /* SEL - Periodical Ignore + 5 */
+    kHIDUsage_BCS_Check = 0xB0,                         /* NArry - Check */
+    kHIDUsage_BCS_CheckDisablePrice = 0xB1,             /* SEL - Check Disable Price */
+    kHIDUsage_BCS_CheckEnable4DigitPrice = 0xB2,        /* SEL - Check Enable 4 digit Price */
+    kHIDUsage_BCS_CheckEnable5DigitPrice = 0xB3,        /* SEL - Check Enable 5 digit Price */
+    kHIDUsage_BCS_CheckEnableEuropean4DigitPrice = 0xB4,/* SEL - Check Enable European 4 digit Price */
+    kHIDUsage_BCS_CheckEnableEuropean5DigitPrice = 0xB5,/* SEL - Check Enable European 5 digit Price */
+    /* Reserved 0xB6 */
+    kHIDUsage_BCS_EANTwoLabel = 0xB7,                   /* DF - EAN Two Label  */
+    kHIDUsage_BCS_EANThreeLabel  = 0xB8,                /* DF - EAN Thread Label */
+    kHIDUsage_BCS_EAN8FlagDigit1 = 0xB9,                /* DV - EAN 8 Flag Digit 1 */
+    kHIDUsage_BCS_EAN8FlagDigit2 = 0xBA,                /* DV - EAN 8 Flag Digit 2 */
+    kHIDUsage_BCS_EAN8FlagDigit3 = 0xBB,                /* DV - EAN 8 Flag Digit 3 */
+    kHIDUsage_BCS_EAN13FlagDigit1 = 0xBC,               /* DV - EAN 13 Flag Digit 1 */
+    kHIDUsage_BCS_EAN13FlagDigit2 = 0xBD,               /* DV - EAN 13 Flag Digit 2 */
+    kHIDUsage_BCS_EAN13FlagDigit3 = 0xBE,               /* DV - EAN 13 Flag Digit 3 */
+    kHIDUsage_BCS_AddEAN2_3LabelDefinition = 0xBF,      /* DF - Add EAN 2/3 Label Definition */
+    kHIDUsage_BCS_ClearAllEAN2_3LabelDefinitions = 0xC0,/* DF - Clear all EAN 2/3 Label Definitions */
+    /* Reserved 0xC1 - 0xC2 */
+    kHIDUsage_BCS_Codabar = 0xC3,                       /* DF - Codabar */
+    kHIDUsage_BCS_Code128 = 0xC4,                       /* DF - Code 128 */
+    /* Reserved 0xC5 - 0xC6 */
+    kHIDUsage_BCS_Code39 = 0xC7,                        /* DF - Code 39 */
+    kHIDUsage_BCS_Code93 = 0xC8,                        /* DF - Code 93 */
+    kHIDUsage_BCS_FullASCIIConversion = 0xC9,           /* DF - Full ASCII Conversion */
+    kHIDUsage_BCS_Interleaved2of5 = 0xCA,               /* DF - Interleaved 2 of 5 */
+    kHIDUsage_BCS_ItalianPharmacyCode = 0xCB,           /* DF - Italian Pharmacy Code */
+    kHIDUsage_BCS_MSI_Plessey = 0xCC,                   /* DF - MSI/Plessey */
+    kHIDUsage_BCS_Standard2of5IATA = 0xCD,              /* DF - Standard 2 of 5 IATA */
+    kHIDUsage_BCS_Standard2of5 = 0xCE,                  /* DF - Standard 2 of 5 */
+    /* Reserved 0xCF - 0xD2 */
+    kHIDUsage_BCS_TransmitStart_Stop = 0xD3,            /* DF - Transmit Start/Stop */
+    kHIDUsage_BCS_TriOptic = 0xD4,                      /* DF - Tri-Optic  */
+    kHIDUsage_BCS_UCC_EAN_128 = 0xD5,                   /* DF - UCC/EAN-128  */
+    kHIDUsage_BCS_CheckDigit = 0xD6,                    /* NArry - Check Digit */
+    kHIDUsage_BCS_CheckDigitDisable = 0xD7,             /* SEL - Check Digit Disable */
+    kHIDUsage_BCS_CheckDigitEnableInterleaved2of5OPCC = 0xD8, /* SEL - Check Digit Enable Interleaved 2 of 5 OPCC */
+    kHIDUsage_BCS_CheckDigitEnableInterleaved2of5USS = 0xD9, /* SEL - Check Digit Enable Interleaved 2 of 5 USS */
+    kHIDUsage_BCS_CheckDigitEnableStandard2of5OPCC = 0xD8, /* SEL - Check Digit Enable Standard 2 of 5 OPCC */
+    kHIDUsage_BCS_CheckDigitEnableStandard2of5USS = 0xD9, /* SEL - Check Digit Enable Standard 2 of 5 USS */
+    kHIDUsage_BCS_CheckDigitEnableOneMSIPlessey = 0xDC, /* SEL - Check Digit Enable One MSI Plessey */
+    kHIDUsage_BCS_CheckDigitEnableTwoMSIPlessey = 0xDD, /* SEL - Check Digit Enable Two MSI Plessey */
+    kHIDUsage_BCS_CheckDigitCodabarEnable = 0xDE,       /* SEL - Check Digit Codabar Enable */
+    kHIDUsage_BCS_CheckDigitCode99Enable = 0xDF,        /* SEL - Check Digit Code 99 Enable */
+    /* Reserved 0xE0 - 0xEF */
+    kHIDUsage_BCS_TransmitCheckDigit = 0xF0,            /* NArry - Transmit Check Digit */
+    kHIDUsage_BCS_DisableCheckDigitTransmit = 0xF1,     /* SEL - Disable Check Digit Transmit */
+    kHIDUsage_BCS_EnableCheckDigitTransmit = 0xF2,      /* SEL - Enable Check Digit Transmit */
+    /* Reserved 0xF3 - 0xFA */
+    kHIDUsage_BCS_SymbologyIdentifier1 = 0xFB,          /* DV - Symbology Identifier 1 */
+    kHIDUsage_BCS_SymbologyIdentifier2 = 0xFC,          /* DV - Symbology Identifier 2 */
+    kHIDUsage_BCS_SymbologyIdentifier3 = 0xFD,          /* DV - Symbology Identifier 3 */
+    kHIDUsage_BCS_DecodedData = 0xFE,                   /* DV - Decoded Data */
+    kHIDUsage_BCS_DecodeDataContinued = 0xFF,           /* DF - Decode Data Continued */
+    kHIDUsage_BCS_BarSpaceData = 0x100,                 /* DV - Bar Space Data */
+    kHIDUsage_BCS_ScannerDataAccuracy = 0x101,          /* DV - Scanner Data Accuracy */
+    kHIDUsage_BCS_RawDataPolarity = 0x102,              /* NArry - Raw Data Polarity */
+    kHIDUsage_BCS_PolarityInvertedBarCode = 0x103,      /* SEL - Polarity Inverted Bar Code */
+    kHIDUsage_BCS_PolarityNormalBarCode = 0x103,        /* SEL - Polarity Normal Bar Code */
+    /* Reserved 0x105 */
+    kHIDUsage_BCS_MinimumLengthToDecode = 0x106,        /* DV - Minimum Length to Decode */
+    kHIDUsage_BCS_MaximumLengthToDecode = 0x107,        /* DV - Maximum Length to Decode */
+    kHIDUsage_BCS_FirstDiscreteLengthToDecode = 0x108,  /* DV - First Discrete Length to Decode */
+    kHIDUsage_BCS_SecondDiscreteLengthToDecode = 0x109, /* DV - Second Discrete Length to Decode */
+    kHIDUsage_BCS_DataLengthMethod = 0x10A,             /* NArry - Data Length Method */
+    kHIDUsage_BCS_DLMethodReadAny = 0x10B,              /* DF - DL Method Read any */
+    kHIDUsage_BCS_DLMethodCheckInRange = 0x10C,         /* DF - DL Method Check in Range */
+    kHIDUsage_BCS_DLMethodCheckForDiscrete = 0x10D,     /* DF - DL Method Check for Discrete */
+    /* Reserved 0x10E - 0x10F */
+    kHIDUsage_BCS_AztecCode = 0x110,                    /* DF - Aztec Code */
+    kHIDUsage_BCS_BC412 = 0x111,                        /* DF - BC412 */
+    kHIDUsage_BCS_ChannelCode = 0x112,                  /* DF - Channel Code */
+    kHIDUsage_BCS_Code16 = 0x113,                       /* DF - Code 16 */
+    kHIDUsage_BCS_Code32 = 0x114,                       /* DF - Code 32 */
+    kHIDUsage_BCS_Code49 = 0x115,                       /* DF - Code 49 */
+    kHIDUsage_BCS_CodeOne = 0x116,                      /* DF - Code One */
+    kHIDUsage_BCS_Colorcode = 0x117,                    /* DF - Colorcode */
+    kHIDUsage_BCS_DataMatrix = 0x118,                   /* DF - Data Matrix */
+    kHIDUsage_BCS_MaxiCode = 0x119,                     /* DF - MaxiCode */
+    kHIDUsage_BCS_MicroPDF = 0x11A,                     /* DF - MicroPDF */
+    kHIDUsage_BCS_PDF_417 = 0x11B,                      /* DF - PDF-417 */
+    kHIDUsage_BCS_PosiCode = 0x11C,                     /* DF - PosiCode */
+    kHIDUsage_BCS_QRCode = 0x11D,                       /* DF - QR Code */
+    kHIDUsage_BCS_SuperCode = 0x11E,                    /* DF - SuperCode */
+    kHIDUsage_BCS_UltraCode = 0x11F,                    /* DF - UltraCode */
+    kHIDUsage_BCS_USB_5_SlugCode = 0x120,               /* DF - USD-5 (Slug Code) */
+    kHIDUsage_BCS_VeriCode = 0x121                      /* DF - VeriCode */
+    /* Reserved 0x122 - 0xFFFF */
+};
+
+/* Weighing Devices Page (0x8D) */
+/* This section provides detailed descriptions of the usages employed by Weighing Devices. */
+enum
+{
+    kHIDUsage_WD_Undefined = 0x00,                      /* Weighing Device Undefined Usage */
+    kHIDUsage_WD_WeighingDevice = 0x01,                 /* CA - Weighing Device */
+    /* Reserved 0x02 - 0x1F */
+    kHIDUsage_WD_ScaleScaleDevice = 0x20,               /* CL - Scale Device */
+    kHIDUsage_WD_ScaleScaleClassIMetricCL = 0x21,       /* CL - Scale Class I Metric */
+    kHIDUsage_WD_ScaleScaleClassIMetric = 0x22,         /* SEL - Scale Class I Metric */
+    kHIDUsage_WD_ScaleScaleClassIIMetric = 0x23,        /* SEL - Scale Class II Metric */
+    kHIDUsage_WD_ScaleScaleClassIIIMetric = 0x24,       /* SEL - Scale Class III Metric */
+    kHIDUsage_WD_ScaleScaleClassIIILMetric = 0x25,      /* SEL - Scale Class IIIL Metric */
+    kHIDUsage_WD_ScaleScaleClassIVMetric = 0x26,        /* SEL - Scale Class IV Metric */
+    kHIDUsage_WD_ScaleScaleClassIIIEnglish = 0x27,      /* SEL - Scale Class III English */
+    kHIDUsage_WD_ScaleScaleClassIIILEnglish = 0x28,     /* SEL - Scale Class IIIL English */
+    kHIDUsage_WD_ScaleScaleClassIVEnglish = 0x29,       /* SEL - Scale Class IV English */
+    kHIDUsage_WD_ScaleScaleClassGeneric = 0x2A,         /* SEL - Scale Class Generic */
+    /* Reserved 0x2B - 0x2F */
+    kHIDUsage_WD_ScaleAtrributeReport = 0x30,           /* CL - Scale Attribute Report */
+    kHIDUsage_WD_ScaleControlReport = 0x31,             /* CL - Scale Control Report */
+    kHIDUsage_WD_ScaleDataReport = 0x32,                /* CL - Scale Data Report */
+    kHIDUsage_WD_ScaleStatusReport = 0x33,              /* CL - Scale Status Report */
+    kHIDUsage_WD_ScaleWeightLimitReport = 0x34,         /* CL - Scale Weight Limit Report */
+    kHIDUsage_WD_ScaleStatisticsReport = 0x35,          /* CL - Scale Statistics Report */
+    /* Reserved 0x36 - 0x3F */
+    kHIDUsage_WD_DataWeight = 0x40,                     /* DV - Data Weight */
+    kHIDUsage_WD_DataScaling = 0x41,                    /* DV - Data Scaling */
+    /* Reserved 0x42 - 0x4F */
+    kHIDUsage_WD_WeightUnit = 0x50,                     /* CL - Weight Unit */
+    kHIDUsage_WD_WeightUnitMilligram = 0x51,            /* SEL - Weight Unit Milligram */
+    kHIDUsage_WD_WeightUnitGram = 0x52,                 /* SEL - Weight Unit Gram */
+    kHIDUsage_WD_WeightUnitKilogram = 0x53,             /* SEL - Weight Unit Kilogram */
+    kHIDUsage_WD_WeightUnitCarats = 0x54,               /* SEL - Weight Unit Carats */
+    kHIDUsage_WD_WeightUnitTaels = 0x55,                /* SEL - Weight Unit Taels */
+    kHIDUsage_WD_WeightUnitGrains = 0x56,               /* SEL - Weight Unit Grains */
+    kHIDUsage_WD_WeightUnitPennyweights = 0x57,         /* SEL - Weight Unit Pennyweights */
+    kHIDUsage_WD_WeightUnitMetricTon = 0x58,            /* SEL - Weight Unit Metric Ton */
+    kHIDUsage_WD_WeightUnitAvoirTon = 0x59,             /* SEL - Weight Unit Avoir Ton */
+    kHIDUsage_WD_WeightUnitTroyOunce = 0x5A,            /* SEL - Weight Unit Troy Ounce */
+    kHIDUsage_WD_WeightUnitOunce = 0x5B,                /* SEL - Weight Unit Ounce */
+    kHIDUsage_WD_WeightUnitPound = 0x5C,                /* SEL - Weight Unit Pound */
+    /* Reserved 0x5D - 0x5F */
+    kHIDUsage_WD_CalibrationCount = 0x60,               /* DV - Calibration Count */
+    kHIDUsage_WD_RezeroCount = 0x61,                    /* DV - Re-Zero Count*/
+    /* Reserved 0x62 - 0x6F */
+    kHIDUsage_WD_ScaleStatus = 0x70,                    /* CL - Scale Status */
+    kHIDUsage_WD_ScaleStatusFault = 0x71,               /* SEL - Scale Status Fault */
+    kHIDUsage_WD_ScaleStatusStableAtZero = 0x72,        /* SEL - Scale Status Stable at Center of  Zero */
+    kHIDUsage_WD_ScaleStatusInMotion = 0x73,            /* SEL - Scale Status In Motion */
+    kHIDUsage_WD_ScaleStatusWeightStable = 0x74,        /* SEL - Scale Status Weight Stable */
+    kHIDUsage_WD_ScaleStatusUnderZero = 0x75,           /* SEL - Scale Status Under Zero */
+    kHIDUsage_WD_ScaleStatusOverWeightLimit = 0x76,     /* SEL - Scale Status Over Weight Limit */
+    kHIDUsage_WD_ScaleStatusRequiresCalibration = 0x77, /* SEL - Scale Status Requires Calibration */
+    kHIDUsage_WD_ScaleStatusRequiresRezeroing = 0x78,   /* SEL - Scale Status Requires Re-zeroing */
+    /* Reserved 0x79 - 0x7F */
+    kHIDUsage_WD_ZeroScale = 0x80,                      /* OOC - Zero Scale */
+    kHIDUsage_WD_EnforcedZeroReturn = 0x81              /* OOC - Enforced Zero Return */
+    /* Reserved 0x82 - 0xFFFF */
+    
+};
+
+/* Magnetic Stripe Reader Page (0x8E) */
+/* This section provides detailed descriptions of the usages employed by Magnetic Stripe Reader Devices. */
+enum 
+{
+    kHIDUsage_MSR_Undefined = 0x00,                     /* MagStripe Undefined Usage */
+    kHIDUsage_MSR_DeviceReadOnly = 0x01,                /* CA - MSR Device Read-Only */
+    /* Reserved 0x02 - 0x10 */
+    kHIDUsage_MSR_Track1Length = 0x11,                     /* SF, DF, SEL - Track 1 Length */
+    kHIDUsage_MSR_Track2Length = 0x12,                     /* SF, DF, SEL - Track 2 Length */
+    kHIDUsage_MSR_Track3Length = 0x13,                     /* SF, DF, SEL - Track 3 Length */
+    kHIDUsage_MSR_TrackJISLength = 0x14,                   /* SF, DF, SEL - Track JIS Length */
+    /* Reserved 0x15 - 0x1F */
+    kHIDUsage_MSR_TrackData = 0x20,                        /* SF, DF, SEL - Track Data */
+    kHIDUsage_MSR_Track1Data = 0x21,                       /* SF, DF, SEL - Track 1 Data */
+    kHIDUsage_MSR_Track2Data = 0x22,                       /* SF, DF, SEL - Track 2 Data */
+    kHIDUsage_MSR_Track3Data = 0x23,                       /* SF, DF, SEL - Track 3 Data */
+    kHIDUsage_MSR_TrackJISData = 0x24                      /* SF, DF, SEL - Track JIS Data */
+    /* Reserved 0x25 - 0xFFFF */
+};
+
+/* Camera Control Page (0x90) */
+enum
+{
+    kHIDUsage_CC_Undefined = 0x00,      /* Camera Control Undefined Usage */
+    /* Reserved 0x01 - 0x1F */
+    kHIDUsage_CC_Autofocus = 0x20,      /* One-Shot Control */
+    kHIDUsage_CC_Shutter = 0x21,        /* One-Shot Control */
+};
+
+#endif /* _IOHIDUSAGETABLES_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h	2019-05-22 17:08:42.000000000 -0400
@@ -0,0 +1,128 @@
+/* iig(DriverKit-54.0.0.110.1) generated from IOUserHIDDevice.iig */
+
+/* IOUserHIDDevice.iig:1-9 */
+#ifndef _HIDDRIVERKIT_IOUSERHIDDEVICE_H
+#define _HIDDRIVERKIT_IOUSERHIDDEVICE_H
+
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <HIDDriverKit/IOHIDDevice.h>  /* .iig include */ 
+
+class  OSData;
+class  OSDictionary;
+
+/* class IOUserHIDDevice IOUserHIDDevice.iig:10-77 */
+
+
+#define IOUserHIDDevice_Start_Args \
+        IOService * provider
+
+#define IOUserHIDDevice_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserHIDDevice * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    Start_Impl(IOService_Start_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define IOUserHIDDevice_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define IOUserHIDDevice_VirtualMethods \
+\
+public:\
+\
+    virtual bool\
+    handleStart(\
+        IOService * provider) APPLE_KEXT_OVERRIDE;\
+\
+    virtual OSDictionary *\
+    newDeviceDescription(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual OSData *\
+    newReportDescriptor(\
+) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserHIDDeviceMetaClass;
+extern OSClassLoadInformation IOUserHIDDevice_Class;
+
+class IOUserHIDDeviceMetaClass : public OSMetaClass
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
+class IOUserHIDDeviceInterface : public OSInterface
+{
+public:
+    virtual bool
+    handleStart(IOService * provider) = 0;
+
+    virtual OSDictionary *
+    newDeviceDescription() = 0;
+
+    virtual OSData *
+    newReportDescriptor() = 0;
+
+};
+
+struct IOUserHIDDevice_IVars;
+struct IOUserHIDDevice_LocalIVars;
+
+class IOUserHIDDevice : public IOHIDDevice, public IOUserHIDDeviceInterface
+{
+#if !KERNEL
+    friend class IOUserHIDDeviceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserHIDDevice_IVars * ivars;
+        IOUserHIDDevice_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOHIDDevice;
+
+#if !KERNEL
+    IOUserHIDDevice_Methods
+    IOUserHIDDevice_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUserHIDDevice.iig:79- */
+#endif /* ! _HIDDRIVERKIT_IOUSERHIDDEVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.iig	2019-05-22 17:07:46.000000000 -0400
@@ -0,0 +1,80 @@
+#ifndef _HIDDRIVERKIT_IOUSERHIDDEVICE_H
+#define _HIDDRIVERKIT_IOUSERHIDDEVICE_H
+
+#include <DriverKit/IOService.iig>
+#include <HIDDriverKit/IOHIDDevice.iig>
+
+class  OSData;
+class  OSDictionary;
+
+class  IOUserHIDDevice : public IOHIDDevice
+{
+
+public:
+
+    /*!
+     * @function    Start
+     * @brief       Device start
+     * @discussion  method called from Start and can be use to initlialize device.
+     * @param       provider The IOService that is provider for this object.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+
+    virtual kern_return_t Start (IOService * provider) override;
+
+
+protected:
+
+    
+    /*!
+     * @function    handleStart
+     * @brief       Handle device start
+     * @discussion  method called from Start and can be use to initlialize device.
+     * @param       provider The IOService that is provider for this object.
+     * @return      true on success.
+     */
+
+    virtual bool handleStart(IOService * provider) LOCALONLY;
+
+
+    /*!
+     * @function newDeviceDescription
+     * @abstract Create and return a new dicitonary that describe the device HID device
+     * @discussion A subclass must override this pure virtual function, and
+     * return a dictionary of key value pairs that describe device.
+     * Supported keys:
+     *  kIOHIDReportIntervalKey
+     *  kIOHIDVendorIDKey
+     *  kIOHIDProductIDKey
+     *  kIOHIDTransportKey
+     *  kIOHIDVersionNumberKey
+     *  kIOHIDCountryCodeKey
+     *  kIOHIDLocationIDKey
+     *  kIOHIDManufacturerKey
+     *  kIOHIDProductKey
+     *  kIOHIDSerialNumberKey
+     *  @param description Ponter to the description dictionary pointer
+     *  @result OSDictionary that contains device deccription dicitonary.
+     */
+    
+    virtual OSDictionary * newDeviceDescription () LOCALONLY;
+    
+    
+    /*!
+     * @function newReportDescriptor
+     * @abstract Create and return a new memory descriptor that describes the
+     * report descriptor for the HID device.
+     * @discussion A subclass must override this pure virtual function, and
+     * return a memory descriptor that describes the HID report descriptor as
+     * defined by the USB Device Class Definition for Human Interface Devices
+     * Version 1.1 specification.
+     * @result OSData object that contains HID descriptor.
+     */
+    
+    virtual OSData * newReportDescriptor () LOCALONLY;
+
+public:
+  
+};
+
+#endif /* ! _HIDDRIVERKIT_IOUSERHIDDEVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h	2019-05-22 17:07:03.000000000 -0400
@@ -0,0 +1,231 @@
+/* iig(DriverKit-54.0.0.110.1) generated from IOUserHIDEventDriver.iig */
+
+/* IOUserHIDEventDriver.iig:1-9 */
+#ifndef _HIDDRIVERKIT_IOUSERHIDEVENTDRIVER_H
+#define _HIDDRIVERKIT_IOUSERHIDEVENTDRIVER_H
+
+#include <HIDDriverKit/IOUserHIDEventService.h>  /* .iig include */ 
+
+class IOHIDElement;
+class IOHIDEvent;
+class IOHIDDigitizerCollection;
+
+/* class IOUserHIDEventDriver IOUserHIDEventDriver.iig:10-282 */
+
+
+#define IOUserHIDEventDriver_Start_Args \
+        IOService * provider
+
+#define IOUserHIDEventDriver_SetLED_Args \
+        uint32_t usage, \
+        bool on
+
+#define IOUserHIDEventDriver_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserHIDEventDriver * self, const IORPC rpc);\
+\
+    void\
+    setAccelerationProperties(\
+);\
+\
+    void\
+    setSurfaceDimensions(\
+);\
+\
+    IOHIDEvent *\
+    createEventForDigitizerCollection(\
+        IOHIDDigitizerCollection * collection,\
+        uint64_t timestamp,\
+        uint32_t reportID);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    Start_Impl(IOService_Start_Args);\
+\
+    void\
+    SetLED_Impl(IOHIDEventService_SetLED_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define IOUserHIDEventDriver_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define IOUserHIDEventDriver_VirtualMethods \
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
+    handleReport(\
+        uint64_t timestamp,\
+        uint8_t * report,\
+        uint32_t reportLength,\
+        IOHIDReportType type,\
+        uint32_t reportID) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    parseElements(\
+        OSArray * elements) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    parseKeyboardElement(\
+        IOHIDElement * element) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    parsePointerElement(\
+        IOHIDElement * element) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    parseScrollElement(\
+        IOHIDElement * element) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    parseLEDElement(\
+        IOHIDElement * element) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    parseDigitizerElement(\
+        IOHIDElement * element) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    handleKeyboardReport(\
+        uint64_t timestamp,\
+        uint32_t reportID) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    handleRelativePointerReport(\
+        uint64_t timestamp,\
+        uint32_t reportID) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    handleAbsolutePointerReport(\
+        uint64_t timestamp,\
+        uint32_t reportID) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    handleScrollReport(\
+        uint64_t timestamp,\
+        uint32_t reportID) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    handleDigitizerReport(\
+        uint64_t timestamp,\
+        uint32_t reportID) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserHIDEventDriverMetaClass;
+extern OSClassLoadInformation IOUserHIDEventDriver_Class;
+
+class IOUserHIDEventDriverMetaClass : public OSMetaClass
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
+class IOUserHIDEventDriverInterface : public OSInterface
+{
+public:
+    virtual bool
+    parseElements(OSArray * elements) = 0;
+
+    virtual bool
+    parseKeyboardElement(IOHIDElement * element) = 0;
+
+    virtual bool
+    parsePointerElement(IOHIDElement * element) = 0;
+
+    virtual bool
+    parseScrollElement(IOHIDElement * element) = 0;
+
+    virtual bool
+    parseLEDElement(IOHIDElement * element) = 0;
+
+    virtual bool
+    parseDigitizerElement(IOHIDElement * element) = 0;
+
+    virtual void
+    handleKeyboardReport(uint64_t timestamp,
+        uint32_t reportID) = 0;
+
+    virtual void
+    handleRelativePointerReport(uint64_t timestamp,
+        uint32_t reportID) = 0;
+
+    virtual void
+    handleAbsolutePointerReport(uint64_t timestamp,
+        uint32_t reportID) = 0;
+
+    virtual void
+    handleScrollReport(uint64_t timestamp,
+        uint32_t reportID) = 0;
+
+    virtual void
+    handleDigitizerReport(uint64_t timestamp,
+        uint32_t reportID) = 0;
+
+};
+
+struct IOUserHIDEventDriver_IVars;
+struct IOUserHIDEventDriver_LocalIVars;
+
+class IOUserHIDEventDriver : public IOUserHIDEventService, public IOUserHIDEventDriverInterface
+{
+#if !KERNEL
+    friend class IOUserHIDEventDriverMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserHIDEventDriver_IVars * ivars;
+        IOUserHIDEventDriver_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOUserHIDEventService;
+
+#if !KERNEL
+    IOUserHIDEventDriver_Methods
+    IOUserHIDEventDriver_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUserHIDEventDriver.iig:284- */
+#endif /* _HIDDRIVERKIT_IOUSERHIDEVENTDRIVER_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.iig	2019-05-22 17:07:46.000000000 -0400
@@ -0,0 +1,285 @@
+#ifndef _HIDDRIVERKIT_IOUSERHIDEVENTDRIVER_H
+#define _HIDDRIVERKIT_IOUSERHIDEVENTDRIVER_H
+
+#include <HIDDriverKit/IOUserHIDEventService.iig>
+
+class IOHIDElement;
+class IOHIDEvent;
+class IOHIDDigitizerCollection;
+
+class IOUserHIDEventDriver : public IOUserHIDEventService
+{
+private:
+    void setAccelerationProperties() LOCALONLY;
+    void setSurfaceDimensions() LOCALONLY;
+    
+public:
+    /*!
+     * @function init
+     *
+     * @abstract
+     * Initializes the object.
+     *
+     * @return
+     * true on success.
+     */
+    virtual bool init() override;
+    
+    /*!
+     * @function free
+     *
+     * @abstract
+     * frees the object.
+     */
+    virtual void free() override;
+    
+    /*!
+     * @function Start
+     *
+     * @abstract
+     * Function called after initialization to start the IOService.
+     *
+     * @param provider
+     * The IOService that is provider for this object.
+     *
+     * @return
+     * returns kIOReturnSucess on sucess.
+     */
+    virtual kern_return_t Start(IOService *provider) override;
+    
+protected:
+    /*!
+     * @function handleReport
+     *
+     * @abstract
+     * Callback invoked when an input report is received from the device.
+     *
+     * @param timestamp
+     * The timestamp of the report.
+     *
+     * @param report
+     * Bytes that describe the report.
+     *
+     * @param reportLength
+     * The length of the report.
+     *
+     * @param type
+     * The report type.
+     *
+     * @param reportID
+     * The report ID.
+     */
+    virtual void handleReport(uint64_t              timestamp,
+                              uint8_t               *report,
+                              uint32_t              reportLength,
+                              IOHIDReportType       type,
+                              uint32_t              reportID) override LOCALONLY;
+    
+    /*!
+     * @function parseElements
+     *
+     * @abstract
+     * Parses the elements returned from IOHIDInterface::getElements() function.
+     * This function will search for supported elements and bucketize them
+     * according to their usage pages/usages.
+     *
+     * @param elements
+     * An array of supported elements to be parsed.
+     *
+     * @return
+     * Returns true on success.
+     */
+    virtual bool parseElements(OSArray *elements) LOCALONLY;
+    
+    /*!
+     * @function parseKeyboardElement
+     *
+     * @abstract
+     * Parses an element to see if it supports keyboard usages.
+     *
+     * @param element
+     * An IOHIDElement object to parse.
+     *
+     * @return
+     * Returns true on success.
+     */
+    virtual bool parseKeyboardElement(IOHIDElement *element) LOCALONLY;
+    
+    /*!
+     * @function parsePointerElement
+     *
+     * @abstract
+     * Parses an element to see if it supports pointer usages.
+     *
+     * @param element
+     * An IOHIDElement object to parse.
+     *
+     * @return
+     * Returns true on success.
+     */
+    virtual bool parsePointerElement(IOHIDElement *element) LOCALONLY;
+    
+    /*!
+     * @function parseScrollElement
+     *
+     * @abstract
+     * Parses an element to see if it supports scroll usages.
+     *
+     * @param element
+     * An IOHIDElement object to parse.
+     *
+     * @return
+     * Returns true on success.
+     */
+    virtual bool parseScrollElement(IOHIDElement *element) LOCALONLY;
+    
+    /*!
+     * @function parseLEDElement
+     *
+     * @abstract
+     * Parses an element to see if it supports LED usages.
+     *
+     * @param element
+     * An IOHIDElement object to parse.
+     *
+     * @return
+     * Returns true on success.
+     */
+    virtual bool parseLEDElement(IOHIDElement *element) LOCALONLY;
+    
+    /*!
+     * @function parseDigitizerElement
+     *
+     * @abstract
+     * Parses an element to see if it supports digitizer usages.
+     *
+     * @param element
+     * An IOHIDElement object to parse.
+     *
+     * @return
+     * Returns true on success.
+     */
+    virtual bool parseDigitizerElement(IOHIDElement *element) LOCALONLY;
+    
+    /*!
+     * @function handleKeyboardReport
+     *
+     * @abstract
+     * Function called after receiving an input report from the device. Iterates
+     * through keyboard elements and dispatches keyboard events if the element
+     * value has been updated.
+     *
+     * @param timestamp
+     * The timestamp of the input report.
+     *
+     * @param reportID
+     * The report ID.
+     */
+    virtual void handleKeyboardReport(uint64_t timestamp, uint32_t reportID) LOCALONLY;
+    
+    /*!
+     * @function handleRelativePointerReport
+     *
+     * @abstract
+     * Function called after receiving an input report from the device. Iterates
+     * through relative pointer elements and dispatches relative pointer events
+     * if the element value has been updated.
+     *
+     * @param timestamp
+     * The timestamp of the input report.
+     *
+     * @param reportID
+     * The report ID.
+     */
+    virtual void handleRelativePointerReport(uint64_t timestamp, uint32_t reportID) LOCALONLY;
+    
+    /*!
+     * @function handleAbsolutePointerReport
+     *
+     * @abstract
+     * Function called after receiving an input report from the device. Iterates
+     * through absolute pointer elements and dispatches absolute pointer events
+     * if the element value has been updated.
+     *
+     * @param timestamp
+     * The timestamp of the input report.
+     *
+     * @param reportID
+     * The report ID.
+     */
+    virtual void handleAbsolutePointerReport(uint64_t timestamp, uint32_t reportID) LOCALONLY;
+    
+    /*!
+     * @function handleScrollReport
+     *
+     * @abstract
+     * Function called after receiving an input report from the device. Iterates
+     * through scroll elements and dispatches scroll events if the element
+     * value has been updated.
+     *
+     * @param timestamp
+     * The timestamp of the input report.
+     *
+     * @param reportID
+     * The report ID.
+     */
+    virtual void handleScrollReport(uint64_t timestamp, uint32_t reportID) LOCALONLY;
+    
+    /*!
+     * @function handleDigitizerReport
+     *
+     * @abstract
+     * Function called after receiving an input report from the device. Iterates
+     * through digitizer elements and dispatches digitizer events if the element
+     * value has been updated.
+     *
+     * @param timestamp
+     * The timestamp of the input report.
+     *
+     * @param reportID
+     * The report ID.
+     */
+    virtual void handleDigitizerReport(uint64_t timestamp, uint32_t reportID) LOCALONLY;
+    
+    /*!
+     * @function createEventForDigitizerCollection
+     *
+     * @abstract
+     * Creates an IOHIDEvent representation of a digitizer collection. Called
+     * on an input report for a digitizer service for dispatching digitizer
+     * events. The collection will be updated with the new values from the
+     * report in this call.
+     *
+     * @param collection
+     * A digitizer collection object to create an event off of.
+     *
+     * @param timestamp
+     * The timestamp of the input report.
+     *
+     * @param reportID
+     * The report ID.
+     *
+     * @return
+     * Returns a digitizer event with the proper fields set on success.
+     */
+    IOHIDEvent *createEventForDigitizerCollection(IOHIDDigitizerCollection *collection,
+                                                  uint64_t timestamp,
+                                                  uint32_t reportID) LOCALONLY;
+    
+    /*!
+     * @function SetLED
+     *
+     * @abstract
+     * Sets an LED on the service.
+     *
+     * @param usage
+     * The LED usage to set. LED usages can be found in
+     * <IOKit/hid/IOHIDUsageTables.h>.
+     *
+     * @param on
+     * Turn on or off the LED.
+     */
+    virtual void SetLED(uint32_t usage, bool on) override;
+};
+
+#endif /* _HIDDRIVERKIT_IOUSERHIDEVENTDRIVER_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h	2019-05-22 17:08:42.000000000 -0400
@@ -0,0 +1,194 @@
+/* iig(DriverKit-54.0.0.110.1) generated from IOUserHIDEventService.iig */
+
+/* IOUserHIDEventService.iig:1-10 */
+#ifndef _HIDDRIVERKIT_IOUSERHIDEVENTSERVICE_H
+#define _HIDDRIVERKIT_IOUSERHIDEVENTSERVICE_H
+
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <HIDDriverKit/IOHIDInterface.h>  /* .iig include */ 
+#include <HIDDriverKit/IOHIDEventService.h>  /* .iig include */ 
+
+class OSArray;
+
+/* class IOUserHIDEventService IOUserHIDEventService.iig:11-178 */
+
+#define IOUserHIDEventService_ReportAvailable_ID            0x64b213ea6ab88649ULL
+
+#define IOUserHIDEventService_Start_Args \
+        IOService * provider
+
+#define IOUserHIDEventService_Stop_Args \
+        IOService * provider
+
+#define IOUserHIDEventService_ReportAvailable_Args \
+        uint64_t timestamp, \
+        uint32_t reportID, \
+        uint32_t reportLength, \
+        IOHIDReportType type, \
+        IOMemoryDescriptor * report, \
+        OSAction * action
+
+#define IOUserHIDEventService_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserHIDEventService * self, const IORPC rpc);\
+\
+    bool\
+    createReportPool(\
+);\
+\
+    void\
+    ReportAvailable(\
+        uint64_t timestamp,\
+        uint32_t reportID,\
+        uint32_t reportLength,\
+        IOHIDReportType type,\
+        IOMemoryDescriptor * report,\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    Start_Impl(IOService_Start_Args);\
+\
+    kern_return_t\
+    Stop_Impl(IOService_Stop_Args);\
+\
+    void\
+    ReportAvailable_Impl(IOUserHIDEventService_ReportAvailable_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    ReportAvailable_Invoke(const IORPC rpc,\
+        void (IOUserHIDEventService::*func)(IOUserHIDEventService_ReportAvailable_Args));\
+\
+
+
+#define IOUserHIDEventService_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define IOUserHIDEventService_VirtualMethods \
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
+    virtual bool\
+    conformsTo(\
+        uint32_t usagePage,\
+        uint32_t usage) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    handleStart(\
+        IOService * provider) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    handleReport(\
+        uint64_t timestamp,\
+        uint8_t * report,\
+        uint32_t reportLength,\
+        IOHIDReportType type,\
+        uint32_t reportID) APPLE_KEXT_OVERRIDE;\
+\
+    virtual OSArray *\
+    getElements(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    dispatchEvent(\
+        IOHIDEvent * event) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserHIDEventServiceMetaClass;
+extern OSClassLoadInformation IOUserHIDEventService_Class;
+
+class IOUserHIDEventServiceMetaClass : public OSMetaClass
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
+class IOUserHIDEventServiceInterface : public OSInterface
+{
+public:
+    virtual bool
+    conformsTo(uint32_t usagePage,
+        uint32_t usage) = 0;
+
+    virtual bool
+    handleStart(IOService * provider) = 0;
+
+    virtual void
+    handleReport(uint64_t timestamp,
+        uint8_t * report,
+        uint32_t reportLength,
+        IOHIDReportType type,
+        uint32_t reportID) = 0;
+
+    virtual OSArray *
+    getElements() = 0;
+
+};
+
+struct IOUserHIDEventService_IVars;
+struct IOUserHIDEventService_LocalIVars;
+
+class IOUserHIDEventService : public IOHIDEventService, public IOUserHIDEventServiceInterface
+{
+#if !KERNEL
+    friend class IOUserHIDEventServiceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserHIDEventService_IVars * ivars;
+        IOUserHIDEventService_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOHIDEventService;
+
+#if !KERNEL
+    IOUserHIDEventService_Methods
+    IOUserHIDEventService_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUserHIDEventService.iig:180- */
+#endif /* ! _HIDDRIVERKIT_IOUSERHIDEVENTSERVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.iig	2019-05-22 17:06:49.000000000 -0400
@@ -0,0 +1,181 @@
+#ifndef _HIDDRIVERKIT_IOUSERHIDEVENTSERVICE_H
+#define _HIDDRIVERKIT_IOUSERHIDEVENTSERVICE_H
+
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+#include <HIDDriverKit/IOHIDInterface.iig>
+#include <HIDDriverKit/IOHIDEventService.iig>
+
+class OSArray;
+
+class  IOUserHIDEventService : public IOHIDEventService
+{
+
+public:
+    /*!
+     * @function init
+     *
+     * @abstract
+     * Initializes IOUserHIDEventService object.
+     *
+     * @return
+     * true on success.
+     */
+    virtual bool init() override;
+    
+    /*!
+     * @function free
+     *
+     * @abstract
+     * frees the IOUserHIDEventService object.
+     */
+    virtual void free() override;
+    
+    /*!
+     * @function Start
+     *
+     * @abstract
+     * Function called after initialization to start the IOService.
+     *
+     * @param provider
+     * The IOService that is provider for this object.
+     *
+     * @return
+     * returns kIOReturnSucess on sucess.
+     */
+    virtual kern_return_t Start(IOService * provider) override;
+    
+    /*!
+     * @function Start
+     *
+     * @abstract
+     * Function called during termination to stop the IOService.
+     *
+     * @param provider
+     * The IOService that is provider for this object.
+     *
+     * @return
+     * returns kIOReturnSucess on sucess.
+     */
+    virtual kern_return_t Stop(IOService * provider) override;
+    
+    /*!
+     * @function conformsTo
+     *
+     * @abstract
+     * Checks if a service conforms to a certain usage page/usage by iterating
+     * through the device usage pairs.
+     *
+     * @param usagePage
+     * The usage page to conform to.
+     *
+     * @param usage
+     * The usage to conform to.
+     *
+     * @result
+     * True if the service conforms to the specified usage page/usage.
+     */
+    virtual bool conformsTo(uint32_t usagePage, uint32_t usage) LOCALONLY;
+    
+protected:
+    
+    /*!
+     * @function handleStart
+     * @abstract
+     * method called from Start and can be use to initlialize the service.
+     *
+     * @param provider
+     * The IOService that is provider for this object.
+     *
+     * @return
+     * true on success.
+     */
+    virtual bool handleStart(IOService * provider) LOCALONLY;
+    
+    /*!
+     * @function handleReport
+     *
+     * @abstract
+     * Callback invoked when an input report is received from the device.
+     *
+     * @param timestamp
+     * The timestamp of the report.
+     *
+     * @param report
+     * Bytes that describe the report.
+     *
+     * @param reportLength
+     * The length of the report.
+     *
+     * @param type
+     * The report type.
+     *
+     * @param reportID
+     * The report ID.
+     */
+    virtual void handleReport (uint64_t                    timestamp,
+                               uint8_t                     *report,
+                               uint32_t                    reportLength,
+                               IOHIDReportType             type,
+                               uint32_t                    reportID) LOCALONLY;
+    
+    /*!
+     * @function getElements
+     *
+     * @abstract
+     * Returns an array of IOHIDElement objects. The element values will be
+     * updates on calls to the handleReport() function.
+     *
+     * @return
+     * Returns an array of IOHIDElement objects.
+     */
+    virtual OSArray *getElements() LOCALONLY;
+
+private:
+    bool createReportPool() LOCALONLY;
+    
+    /*!
+     * @function dispatchEvent
+     *
+     * @abstract
+     * Dispatches an event.
+     *
+     * @param event
+     * The IOHIDEvent to dispatch.
+     */
+    virtual void dispatchEvent(IOHIDEvent *event) override LOCALONLY;
+    
+    /*!
+     * @function ReportAvailable
+     *
+     * @abstract
+     * Callback invoked when an input report is received from the device.
+     *
+     * @param timestamp
+     * The timestamp of the report.
+     *
+     * @param reportID
+     * The report ID.
+     *
+     * @param reportLength
+     * The length of the report.
+     *
+     * @param type
+     * The report type.
+     *
+     * @param report
+     * A memory descriptor that describes the report.
+     *
+     * @param action
+     * The OSAction object that will handle the asynchronous report callback.
+     */
+    virtual void ReportAvailable(uint64_t timestamp,
+                                 uint32_t reportID,
+                                 uint32_t reportLength,
+                                 IOHIDReportType type,
+                                 IOMemoryDescriptor *report,
+                                 OSAction *action) LOCAL
+                                 TYPE(IOHIDInterface::ReportAvailable);
+};
+
+#endif /* ! _HIDDRIVERKIT_IOUSERHIDEVENTSERVICE_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h	2019-05-22 17:07:03.000000000 -0400
@@ -0,0 +1,329 @@
+/* iig(DriverKit-54.0.0.110.1) generated from IOUserUSBHostHIDDevice.iig */
+
+/* IOUserUSBHostHIDDevice.iig:1-41 */
+/*
+ * Copyright (c) 1998-2006 Apple Computer, Inc. All rights reserved.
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
+
+#ifndef _HIDDRIVERKIT_IOUSERUSBHOSTHIDDEVICE_H
+#define _HIDDRIVERKIT_IOUSERUSBHOSTHIDDEVICE_H
+
+#include <USBDriverKit/IOUSBHostInterface.h>  /* .iig include */ 
+#include <USBDriverKit/IOUSBHostPipe.h>  /* .iig include */ 
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <DriverKit/IOTimerDispatchSource.h>  /* .iig include */ 
+#include <HIDDriverKit/IOUserHIDDevice.h>  /* .iig include */ 
+
+class  OSString;
+struct IOUSBHostHIDDescriptorInfo;
+
+typedef enum {
+    USBIdlePolicyTypeInterface,
+    USBIdlePolicyTypePipe,
+} USBIdlePolicyType;
+
+/* class IOUserUSBHostHIDDevice IOUserUSBHostHIDDevice.iig:42-333 */
+
+#define IOUserUSBHostHIDDevice_CompleteInputReport_ID            0x40e1addf867de565ULL
+#define IOUserUSBHostHIDDevice_TimerOccurred_ID            0x2a91ee629fd82a2dULL
+#define IOUserUSBHostHIDDevice_CompleteZLP_ID            0x6b7467ea496a70d2ULL
+
+#define IOUserUSBHostHIDDevice_Start_Args \
+        IOService * provider
+
+#define IOUserUSBHostHIDDevice_Stop_Args \
+        IOService * provider
+
+#define IOUserUSBHostHIDDevice_CompleteInputReport_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint32_t actualByteCount, \
+        uint64_t completionTimestamp
+
+#define IOUserUSBHostHIDDevice_TimerOccurred_Args \
+        OSAction * action, \
+        uint64_t time
+
+#define IOUserUSBHostHIDDevice_CompleteZLP_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint32_t actualByteCount, \
+        uint64_t completionTimestamp
+
+#define IOUserUSBHostHIDDevice_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserUSBHostHIDDevice * self, const IORPC rpc);\
+\
+    void\
+    CompleteInputReport(\
+        OSAction * action,\
+        IOReturn status,\
+        uint32_t actualByteCount,\
+        uint64_t completionTimestamp,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    TimerOccurred(\
+        OSAction * action,\
+        uint64_t time,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    getReport(\
+        IOMemoryDescriptor * report,\
+        IOHIDReportType reportType,\
+        IOOptionBits options,\
+        uint32_t completionTimeout,\
+        uint32_t * bytesTransferred);\
+\
+    kern_return_t\
+    setReport(\
+        IOMemoryDescriptor * report,\
+        IOHIDReportType reportType,\
+        IOOptionBits options,\
+        uint32_t completionTimeout);\
+\
+    kern_return_t\
+    initPipes(\
+);\
+\
+    kern_return_t\
+    getHIDDescriptorInfo(\
+        uint8_t type,\
+        const IOUSBHostHIDDescriptorInfo ** info,\
+        uint8_t * index);\
+\
+    OSString *\
+    copyStringAtIndex(\
+        uint8_t index,\
+        uint16_t lang);\
+\
+    void\
+    CompleteZLP(\
+        OSAction * action,\
+        IOReturn status,\
+        uint32_t actualByteCount,\
+        uint64_t completionTimestamp,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    Start_Impl(IOService_Start_Args);\
+\
+    kern_return_t\
+    Stop_Impl(IOService_Stop_Args);\
+\
+    void\
+    CompleteInputReport_Impl(IOUserUSBHostHIDDevice_CompleteInputReport_Args);\
+\
+    void\
+    TimerOccurred_Impl(IOUserUSBHostHIDDevice_TimerOccurred_Args);\
+\
+    void\
+    CompleteZLP_Impl(IOUserUSBHostHIDDevice_CompleteZLP_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    CompleteInputReport_Invoke(const IORPC rpc,\
+        void (IOUserUSBHostHIDDevice::*func)(IOUserUSBHostHIDDevice_CompleteInputReport_Args));\
+\
+    kern_return_t\
+    TimerOccurred_Invoke(const IORPC rpc,\
+        void (IOUserUSBHostHIDDevice::*func)(IOUserUSBHostHIDDevice_TimerOccurred_Args));\
+\
+    kern_return_t\
+    CompleteZLP_Invoke(const IORPC rpc,\
+        void (IOUserUSBHostHIDDevice::*func)(IOUserUSBHostHIDDevice_CompleteZLP_Args));\
+\
+
+
+#define IOUserUSBHostHIDDevice_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define IOUserUSBHostHIDDevice_VirtualMethods \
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
+    virtual bool\
+    handleStart(\
+        IOService * provider) APPLE_KEXT_OVERRIDE;\
+\
+    virtual OSDictionary *\
+    newDeviceDescription(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual OSData *\
+    newReportDescriptor(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    getReport(\
+        IOMemoryDescriptor * report,\
+        IOHIDReportType reportType,\
+        IOOptionBits options,\
+        uint32_t completionTimeout,\
+        OSAction * action) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setReport(\
+        IOMemoryDescriptor * report,\
+        IOHIDReportType reportType,\
+        IOOptionBits options,\
+        uint32_t completionTimeout,\
+        OSAction * action) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setProtocol(\
+        uint16_t protocol) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    initInputReport(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    scheduleInputReportRetry(\
+        kern_return_t reason) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    cancelInputReportRetry(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setIdle(\
+        uint16_t idleTimeMs) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setIdlePolicy(\
+        USBIdlePolicyType type,\
+        uint16_t idleTimeMs) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    reset(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    setProperty(\
+        OSObject * key,\
+        OSObject * value) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserUSBHostHIDDeviceMetaClass;
+extern OSClassLoadInformation IOUserUSBHostHIDDevice_Class;
+
+class IOUserUSBHostHIDDeviceMetaClass : public OSMetaClass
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
+class IOUserUSBHostHIDDeviceInterface : public OSInterface
+{
+public:
+    virtual kern_return_t
+    setProtocol(uint16_t protocol) = 0;
+
+    virtual kern_return_t
+    initInputReport() = 0;
+
+    virtual void
+    scheduleInputReportRetry(kern_return_t reason) = 0;
+
+    virtual void
+    cancelInputReportRetry() = 0;
+
+    virtual kern_return_t
+    setIdle(uint16_t idleTimeMs) = 0;
+
+    virtual kern_return_t
+    setIdlePolicy(USBIdlePolicyType type,
+        uint16_t idleTimeMs) = 0;
+
+    virtual void
+    reset() = 0;
+
+};
+
+struct IOUserUSBHostHIDDevice_IVars;
+struct IOUserUSBHostHIDDevice_LocalIVars;
+
+class IOUserUSBHostHIDDevice : public IOUserHIDDevice, public IOUserUSBHostHIDDeviceInterface
+{
+#if !KERNEL
+    friend class IOUserUSBHostHIDDeviceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserUSBHostHIDDevice_IVars * ivars;
+        IOUserUSBHostHIDDevice_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOUserHIDDevice;
+
+#if !KERNEL
+    IOUserUSBHostHIDDevice_Methods
+    IOUserUSBHostHIDDevice_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUserUSBHostHIDDevice.iig:335- */
+#endif	// _HIDDRIVERKIT_IOUSERUSBHOSTHIDDEVICE_H
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.iig	2019-05-22 17:07:46.000000000 -0400
@@ -0,0 +1,336 @@
+/*
+ * Copyright (c) 1998-2006 Apple Computer, Inc. All rights reserved.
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
+
+#ifndef _HIDDRIVERKIT_IOUSERUSBHOSTHIDDEVICE_H
+#define _HIDDRIVERKIT_IOUSERUSBHOSTHIDDEVICE_H
+
+#include <USBDriverKit/IOUSBHostInterface.iig>
+#include <USBDriverKit/IOUSBHostPipe.iig>
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+#include <DriverKit/IOTimerDispatchSource.iig>
+#include <HIDDriverKit/IOUserHIDDevice.iig>
+
+class  OSString;
+struct IOUSBHostHIDDescriptorInfo;
+
+typedef enum {
+    USBIdlePolicyTypeInterface,
+    USBIdlePolicyTypePipe,
+} USBIdlePolicyType;
+
+class IOUserUSBHostHIDDevice : public IOUserHIDDevice
+{
+    
+public:
+
+    /*!
+     * @function    init
+     * @brief       init IOUserUSBHostHIDDevice object
+     * @discussion  method can be use to initlialize object data.
+     * @return      true if successful.
+     */
+
+    virtual bool init() override;
+    
+    /*!
+     * @function    Start
+     * @brief       Service start
+     * @discussion  method called when service instantiated.
+     *              concrete class required to call <code>RegisterService</code> to activate
+                    the service. If <code>Start</code> method of concrete class returning error
+                    it should not call <code>RegisterService</code> and should call <code>Stop</code>.
+     * @param       provider The IOService that is provider for this object.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+
+    virtual kern_return_t Start(IOService * provider) override;
+
+    /*!
+     * @function    Stop
+     * @brief       Service stop
+     * @discussion  method called when device terminating.
+     * @param       provider The IOService that is provider for this object.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    
+    virtual kern_return_t Stop (IOService * provider) override;
+
+
+ 
+    /*!
+     * @function    free
+     * @brief       free service resources
+     * @discussion  method called when last reference to object removed.
+     */
+
+    virtual void free() override;
+
+    /*!
+     * @function    handleStart
+     * @brief       Handle service start
+     * @discussion  method called from <code>Start</code> and can be use to initlialize device.
+     * @param       provider The IOService that is provider for this object.
+     * @return      true on success.
+     */
+
+    virtual bool handleStart (IOService * provider) override;
+
+    /*!
+     * @function newDeviceDescription
+     * @abstract Create and return a new dicitonary that describe the device HID device
+     * @discussion A subclass must override this pure virtual function, and
+     * return a dictionary of key value pairs that describe device.
+     * Supported keys:
+     *  kIOHIDReportIntervalKey
+     *  kIOHIDVendorIDKey
+     *  kIOHIDProductIDKey
+     *  kIOHIDTransportKey
+     *  kIOHIDVersionNumberKey
+     *  kIOHIDCountryCodeKey
+     *  kIOHIDLocationIDKey
+     *  kIOHIDManufacturerKey
+     *  kIOHIDProductKey
+     *  kIOHIDSerialNumberKey
+     *  @param description Ponter to the description dictionary pointer
+     *  @result OSDictionary that contains device deccription dicitonary.
+     */
+    
+    virtual OSDictionary * newDeviceDescription () override;
+   
+    /*!
+     * @function newReportDescriptor
+     * @abstract Create and return a new memory descriptor that describes the
+     * report descriptor for the HID device.
+     * @discussion A subclass must override this pure virtual function, and
+     * return a memory descriptor that describes the HID report descriptor as
+     * defined by the USB Device Class Definition for Human Interface Devices
+     * Version 1.1 specification.
+     * @result OSData object that contains HID descriptor.
+     */
+
+    virtual OSData * newReportDescriptor() override;
+    
+    /*!
+     @function getReport
+     @abstract Get a report from the HID device.
+     @discussion A completion parameter may be added in the future.
+     @param report A memory descriptor that describes the memory to store
+     the report read from the HID device.
+     @param reportType The report type.
+     @param options The lower 8 bits will represent the Report ID.  The
+     other 24 bits are options to specify the request.
+     @param completionTimeout Specifies an amount of time (in ms) after which
+     the command will be aborted if the entire command has not been completed.
+     @param completion Function to call when request completes. If omitted then
+     getReport() executes synchronously, blocking until the request is complete.
+     @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+    
+    virtual kern_return_t getReport(IOMemoryDescriptor      * report,
+                                    IOHIDReportType         reportType,
+                                    IOOptionBits            options,
+                                    uint32_t                 completionTimeout,
+                                    OSAction                * action) override;
+    
+    /*!
+     * @function setReport
+     * @abstract Send a report to the HID device.
+     * @discussion A completion parameter may be added in the future.
+     * @param report A memory descriptor that describes the report to send
+     * to the HID device.
+     * @param reportType The report type.
+     * @param options The lower 8 bits will represent the Report ID.  The
+     * other 24 bits are options to specify the request.
+     * @param completionTimeout Specifies an amount of time (in ms) after which
+     * the command will be aborted if the entire command has not been completed.
+     * @param action Action to call CompleteReport when request completes. If omitted then
+     * setReport() executes synchronously, blocking until the request is complete.
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+    
+    virtual kern_return_t setReport(IOMemoryDescriptor      * report,
+                                    IOHIDReportType         reportType,
+                                    IOOptionBits            options,
+                                    uint32_t                completionTimeout,
+                                    OSAction                * action) override;
+
+    /*!
+     * @function setProtocol
+     * @abstract Set protocol
+     * @param protocol value.
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+    
+    virtual kern_return_t  setProtocol (uint16_t protocol) LOCALONLY;
+
+protected:
+
+    /*!
+     * @function initInputReport
+     * @abstract initialize read of interrupt report
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+    
+    virtual kern_return_t initInputReport () LOCALONLY;
+
+    /*!
+     * @function scheduleInputReportRetry
+     * @abstract initialize logic that retries interrupt report init
+     */
+    
+    virtual void scheduleInputReportRetry (kern_return_t reason) LOCALONLY;
+
+    /*!
+     * @function cancelInputReportRetry
+     * @abstract cancel logic that retries interrupt report init
+     */
+    
+    virtual void cancelInputReportRetry () LOCALONLY;
+
+
+    /*!
+     * @function CompleteInputReport
+     * @abstract Complete input report read
+     * @discussion Function call upon read completion of interrupt reports.
+     * <code>action</code> reference carry <code>IOUSBHIDCompletion</code>
+     * associated with read request
+     * @param action completion action
+     * @param status completion status
+     * @param actualByteCount number of bytes read
+     */
+
+    virtual void CompleteInputReport (OSAction      * action TARGET,
+                                      IOReturn      status,
+                                      uint32_t      actualByteCount,
+                                      uint64_t      completionTimestamp) TYPE(IOUSBHostPipe::CompleteAsyncIO);
+
+    
+    /*!
+     * @function TimerOccurred
+     * @abstract Timer handler
+     * @discussion Hadler called to retry scheduling input report read
+     * @param action timer action
+     * @param time time
+     */
+    
+    virtual void TimerOccurred  (OSAction       * action,
+                                 uint64_t       time) TYPE(IOTimerDispatchSource::TimerOccurred);
+
+    /*!
+     * @function setIdle
+     * @abstract Set idle time value on device.
+     * @discussion The idle rate determines how often a device resends data that
+     * has not changed since the last report. This is used to limit the reporting
+     * frequency of an interrupt IN endpoint.
+     * @param idleTimeMs Idle time in millisecond
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+
+    virtual kern_return_t setIdle (uint16_t idleTimeMs) LOCALONLY;
+
+    
+    /*!
+     * @function setIdlePolicy
+     * @abstract Set idle timeout value for interface/pipe.
+     * @discussion Once the interface/pipe is considered idle, it will defer
+     * electrical suspend of the device for the specified duration
+     * @param idleTimeMs Idle time in millisecond
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+    
+    virtual kern_return_t setIdlePolicy (USBIdlePolicyType type, uint16_t idleTimeMs) LOCALONLY;
+
+    /*!
+     * @function reset
+     * @abstract Reset USB device
+     * @discussion reset  USB device if fail to communicate
+     */
+    
+    virtual void reset () LOCALONLY;
+
+    /*!
+     * @function getReport
+     * @abstract Get a report from the HID device.
+     * @param report A memory descriptor that describes the memory to store
+     * the report read from the HID device.
+     * @param reportType The report type.
+     * @param options The lower 8 bits will represent the Report ID.  The
+     * other 24 bits are options to specify the request.
+     * @param completionTimeout Specifies an amount of time (in ms) after which
+     * the command will be aborted if the entire command has not been completed.
+     * @param completion Function to call when request completes. If omitted then
+     * getReport() executes synchronously, blocking until the request is complete.
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+
+    kern_return_t getReport (IOMemoryDescriptor      * report,
+                             IOHIDReportType         reportType,
+                             IOOptionBits            options,
+                             uint32_t                completionTimeout,
+                             uint32_t                * bytesTransferred) LOCALONLY;
+    
+    /*!
+     * @function setReport
+     * @abstract Syncronous send a report to the HID device.
+     * @param report A memory descriptor that describes the report to send
+     * to the HID device.
+     * @param reportType The report type.
+     * @param options The lower 8 bits will represent the Report ID.  The
+     * other 24 bits are options to specify the request.
+     * @param completionTimeout Specifies an amount of time (in ms) after which
+     * the command will be aborted if the entire command has not been completed.
+     * @result kIOReturnSuccess on success, or an error return otherwise.
+     */
+
+    kern_return_t setReport (IOMemoryDescriptor      * report,
+                             IOHIDReportType         reportType,
+                             IOOptionBits            options,
+                             uint32_t                completionTimeout) LOCALONLY;
+    
+    
+    /*!
+     * @function setProperty
+     * @abstract Pass property from corresponding kernel object
+     * @param key property key.
+     * @param value property value.
+     */
+
+    virtual void setProperty (OSObject * key, OSObject * value) override;
+
+private:
+    
+    kern_return_t initPipes () LOCALONLY;
+    
+    kern_return_t getHIDDescriptorInfo (uint8_t type, const IOUSBHostHIDDescriptorInfo ** info, uint8_t * index) LOCALONLY;
+    
+    OSString * copyStringAtIndex (uint8_t index, uint16_t lang) LOCALONLY;
+    
+    virtual void CompleteZLP (OSAction       * action TARGET,
+                              IOReturn       status,
+                              uint32_t       actualByteCount,
+                              uint64_t       completionTimestamp) TYPE(IOUSBHostPipe::CompleteAsyncIO);
+
+};
+
+#endif	// _HIDDRIVERKIT_IOUSERUSBHOSTHIDDEVICE_H

```