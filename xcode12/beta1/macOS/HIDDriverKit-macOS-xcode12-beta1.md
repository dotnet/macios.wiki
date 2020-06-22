#HIDDriverKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h	2020-02-29 02:14:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h	2020-06-07 23:51:58.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOHIDDevice.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOHIDDevice.iig */
 
 /* IOHIDDevice.iig:1-44 */
 /*
@@ -45,7 +45,7 @@
 
 class IOMemoryDescriptor;
 
-/* source class IOHIDDevice IOHIDDevice.iig:45-135 */
+/* source class IOHIDDevice IOHIDDevice.iig:45-133 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -76,7 +76,6 @@
     /*!
      * @function getReport
      * @abstract Get a report from the HID device.
-     * @discussion A completion parameter may be added in the future.
      * @param report A memory descriptor that describes the memory to store
      * the report read from the HID device.
      * @param reportType The report type.
@@ -84,7 +83,7 @@
      * other 24 bits are options to specify the request.
      * @param completionTimeout Specifies an amount of time (in ms) after which
      * the command will be aborted if the entire command has not been completed.
-     * @param action Action to call CompleteReport when request completes. If omitted then
+     * @param action OSAction to call CompleteReport when request completes. If omitted then
      * getReport() executes synchronously, blocking until the request is complete.
      * @result kIOReturnSuccess on success, or an error return otherwise.
      */
@@ -99,7 +98,6 @@
     /*!
      * @function setReport
      * @abstract Send a report to the HID device.
-     * @discussion A completion parameter may be added in the future.
      * @param report A memory descriptor that describes the report to send
      * to the HID device.
      * @param reportType The report type.
@@ -107,7 +105,7 @@
      * other 24 bits are options to specify the request.
      * @param completionTimeout Specifies an amount of time (in ms) after which
      * the command will be aborted if the entire command has not been completed.
-     * @param action Action to call CompleteReport when request completes. If omitted then
+     * @param action OSAction to call CompleteReport when request completes. If omitted then
      * setReport() executes synchronously, blocking until the request is complete.
      * @result kIOReturnSuccess on success, or an error return otherwise.
      */
@@ -146,7 +144,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOHIDDevice IOHIDDevice.iig:45-135 */
+/* generated class IOHIDDevice IOHIDDevice.iig:45-133 */
 
 #define IOHIDDevice__Start_ID            0xd844e4e02f7103bbULL
 #define IOHIDDevice__CompleteReport_ID            0xdc4ef5129e3a9d08ULL
@@ -277,6 +275,12 @@
     static kern_return_t\
     CompleteReport_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        CompleteReport_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    CompleteReport_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         CompleteReport_Handler func);\
 \
 
@@ -409,10 +413,97 @@
 #endif /* !KERNEL */
 
 
+#define OSAction_IOHIDDevice__CompleteReport_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction_IOHIDDevice__CompleteReport * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+
+
+#define OSAction_IOHIDDevice__CompleteReport_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSAction_IOHIDDevice__CompleteReport_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSAction_IOHIDDevice__CompleteReportMetaClass;
+extern const OSClassLoadInformation OSAction_IOHIDDevice__CompleteReport_Class;
+
+class OSAction_IOHIDDevice__CompleteReportMetaClass : public OSMetaClass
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
+class OSAction_IOHIDDevice__CompleteReportInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IOHIDDevice__CompleteReport_IVars;
+struct OSAction_IOHIDDevice__CompleteReport_LocalIVars;
+
+class OSAction_IOHIDDevice__CompleteReport : public OSAction, public OSAction_IOHIDDevice__CompleteReportInterface
+{
+#if KERNEL
+    OSDeclareDefaultStructorsWithDispatch(OSAction_IOHIDDevice__CompleteReport);
+#endif /* KERNEL */
+
+#if !KERNEL
+    friend class OSAction_IOHIDDevice__CompleteReportMetaClass;
+#endif /* !KERNEL */
+
+public:
+    union
+    {
+        OSAction_IOHIDDevice__CompleteReport_IVars * ivars;
+        OSAction_IOHIDDevice__CompleteReport_LocalIVars * lvars;
+    };
+#if !KERNEL
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction_IOHIDDevice__CompleteReport); };
+#endif /* KERNEL */
+
+    using super = OSAction;
+
+#if !KERNEL
+    OSAction_IOHIDDevice__CompleteReport_Methods
+#endif /* !KERNEL */
+
+    OSAction_IOHIDDevice__CompleteReport_VirtualMethods
+};
+
 #endif /* !__DOCUMENTATION__ */
 
 
-/* IOHIDDevice.iig:192- */
+/* IOHIDDevice.iig:190- */
 
 
 #endif /* ! _HIDDRIVERKIT_IOHIDDEVICE_H */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.iig	2020-02-29 02:12:58.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.iig	2020-06-07 23:28:04.000000000 -0400
@@ -68,7 +68,6 @@
     /*!
      * @function getReport
      * @abstract Get a report from the HID device.
-     * @discussion A completion parameter may be added in the future.
      * @param report A memory descriptor that describes the memory to store
      * the report read from the HID device.
      * @param reportType The report type.
@@ -76,7 +75,7 @@
      * other 24 bits are options to specify the request.
      * @param completionTimeout Specifies an amount of time (in ms) after which
      * the command will be aborted if the entire command has not been completed.
-     * @param action Action to call CompleteReport when request completes. If omitted then
+     * @param action OSAction to call CompleteReport when request completes. If omitted then
      * getReport() executes synchronously, blocking until the request is complete.
      * @result kIOReturnSuccess on success, or an error return otherwise.
      */
@@ -91,7 +90,6 @@
     /*!
      * @function setReport
      * @abstract Send a report to the HID device.
-     * @discussion A completion parameter may be added in the future.
      * @param report A memory descriptor that describes the report to send
      * to the HID device.
      * @param reportType The report type.
@@ -99,7 +97,7 @@
      * other 24 bits are options to specify the request.
      * @param completionTimeout Specifies an amount of time (in ms) after which
      * the command will be aborted if the entire command has not been completed.
-     * @param action Action to call CompleteReport when request completes. If omitted then
+     * @param action OSAction to call CompleteReport when request completes. If omitted then
      * setReport() executes synchronously, blocking until the request is complete.
      * @result kIOReturnSuccess on success, or an error return otherwise.
      */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDigitizerCollection.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDigitizerCollection.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDigitizerCollection.h	2020-02-29 02:14:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDigitizerCollection.h	2020-06-07 23:28:24.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOHIDDigitizerCollection.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOHIDDigitizerCollection.iig */
 
 /* IOHIDDigitizerCollection.iig:1-44 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h	2020-02-29 01:27:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h	2020-06-07 23:51:58.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOHIDElement.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOHIDElement.iig */
 
 /* IOHIDElement.iig:1-39 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h	2020-02-29 02:14:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h	2020-06-07 23:51:58.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOHIDEventService.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOHIDEventService.iig */
 
 /* IOHIDEventService.iig:1-47 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h	2020-02-29 02:14:55.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h	2020-06-07 23:28:24.000000000 -0400
@@ -1,6 +1,6 @@
-/* iig(DriverKit-73.100.4) generated from IOHIDInterface.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOHIDInterface.iig */
 
-/* IOHIDInterface.iig:1-52 */
+/* IOHIDInterface.iig:1-46 */
 /*
  * Copyright (c) 2018-2019 Apple Inc. All rights reserved.
  *
@@ -47,13 +47,7 @@
 
 class OSArray;
 
-typedef struct IOHIDElementValueHeader {
-    uint32_t cookie;
-    uint32_t value[0];
-} IOHIDElementValueHeader;
-
-
-/* source class IOHIDInterface IOHIDInterface.iig:53-291 */
+/* source class IOHIDInterface IOHIDInterface.iig:47-285 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -302,7 +296,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOHIDInterface IOHIDInterface.iig:53-291 */
+/* generated class IOHIDInterface IOHIDInterface.iig:47-285 */
 
 #define IOHIDInterface_GetElementValues_ID            0xc4a89d6fd6fd065cULL
 #define IOHIDInterface_SetElementValues_ID            0xf964ed7a299eb3a5ULL
@@ -462,6 +456,12 @@
     static kern_return_t\
     ReportAvailable_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        ReportAvailable_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    ReportAvailable_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         ReportAvailable_Handler func);\
 \
     typedef kern_return_t (*AddReportToPool_Handler)(OSMetaClassBase * target, IOHIDInterface_AddReportToPool_Args);\
@@ -641,6 +641,6 @@
 #endif /* !__DOCUMENTATION__ */
 
 
-/* IOHIDInterface.iig:308- */
+/* IOHIDInterface.iig:302- */
 
 #endif /* ! _HIDDRIVERKIT_IOHIDINTERFACE_H */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.iig	2020-02-29 01:27:14.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.iig	2020-06-07 23:28:04.000000000 -0400
@@ -44,12 +44,6 @@
 
 class OSArray;
 
-typedef struct IOHIDElementValueHeader {
-    uint32_t cookie;
-    uint32_t value[0];
-} IOHIDElementValueHeader;
-
-
 /*!
  *   @class IOHIDInterface
  *   @abstract Abstract interface to HID device functionality
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h	2020-03-05 01:28:05.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h	2020-06-13 21:04:51.000000000 -0400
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
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h	2020-02-29 01:27:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h	2020-06-07 23:51:58.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserHIDDevice.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserHIDDevice.iig */
 
 /* IOUserHIDDevice.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h	2020-02-29 02:14:57.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h	2020-06-07 23:28:24.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserHIDEventDriver.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserHIDEventDriver.iig */
 
 /* IOUserHIDEventDriver.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h	2020-02-29 02:14:57.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h	2020-06-07 23:28:24.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserHIDEventService.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserHIDEventService.iig */
 
 /* IOUserHIDEventService.iig:1-38 */
 /*
@@ -435,6 +435,93 @@
 #endif /* !KERNEL */
 
 
+#define OSAction_IOUserHIDEventService_ReportAvailable_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction_IOUserHIDEventService_ReportAvailable * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+
+
+#define OSAction_IOUserHIDEventService_ReportAvailable_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSAction_IOUserHIDEventService_ReportAvailable_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSAction_IOUserHIDEventService_ReportAvailableMetaClass;
+extern const OSClassLoadInformation OSAction_IOUserHIDEventService_ReportAvailable_Class;
+
+class OSAction_IOUserHIDEventService_ReportAvailableMetaClass : public OSMetaClass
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
+class OSAction_IOUserHIDEventService_ReportAvailableInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IOUserHIDEventService_ReportAvailable_IVars;
+struct OSAction_IOUserHIDEventService_ReportAvailable_LocalIVars;
+
+class OSAction_IOUserHIDEventService_ReportAvailable : public OSAction, public OSAction_IOUserHIDEventService_ReportAvailableInterface
+{
+#if KERNEL
+    OSDeclareDefaultStructorsWithDispatch(OSAction_IOUserHIDEventService_ReportAvailable);
+#endif /* KERNEL */
+
+#if !KERNEL
+    friend class OSAction_IOUserHIDEventService_ReportAvailableMetaClass;
+#endif /* !KERNEL */
+
+public:
+    union
+    {
+        OSAction_IOUserHIDEventService_ReportAvailable_IVars * ivars;
+        OSAction_IOUserHIDEventService_ReportAvailable_LocalIVars * lvars;
+    };
+#if !KERNEL
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction_IOUserHIDEventService_ReportAvailable); };
+#endif /* KERNEL */
+
+    using super = OSAction;
+
+#if !KERNEL
+    OSAction_IOUserHIDEventService_ReportAvailable_Methods
+#endif /* !KERNEL */
+
+    OSAction_IOUserHIDEventService_ReportAvailable_VirtualMethods
+};
+
 #endif /* !__DOCUMENTATION__ */
 
 /* IOUserHIDEventService.iig:246- */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h	2020-02-29 02:14:57.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h	2020-06-07 23:51:58.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserUSBHostHIDDevice.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserUSBHostHIDDevice.iig */
 
 /* IOUserUSBHostHIDDevice.iig:1-41 */
 /*
@@ -42,7 +42,7 @@
     USBIdlePolicyTypePipe,
 } USBIdlePolicyType;
 
-/* source class IOUserUSBHostHIDDevice IOUserUSBHostHIDDevice.iig:42-333 */
+/* source class IOUserUSBHostHIDDevice IOUserUSBHostHIDDevice.iig:42-340 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -142,7 +142,6 @@
     /*!
      @function getReport
      @abstract Get a report from the HID device.
-     @discussion A completion parameter may be added in the future.
      @param report A memory descriptor that describes the memory to store
      the report read from the HID device.
      @param reportType The report type.
@@ -150,7 +149,7 @@
      other 24 bits are options to specify the request.
      @param completionTimeout Specifies an amount of time (in ms) after which
      the command will be aborted if the entire command has not been completed.
-     @param completion Function to call when request completes. If omitted then
+     @param action OSAction to call CompleteReport when request completes. If omitted then
      getReport() executes synchronously, blocking until the request is complete.
      @result kIOReturnSuccess on success, or an error return otherwise.
      */
@@ -164,7 +163,6 @@
     /*!
      * @function setReport
      * @abstract Send a report to the HID device.
-     * @discussion A completion parameter may be added in the future.
      * @param report A memory descriptor that describes the report to send
      * to the HID device.
      * @param reportType The report type.
@@ -172,8 +170,7 @@
      * other 24 bits are options to specify the request.
      * @param completionTimeout Specifies an amount of time (in ms) after which
      * the command will be aborted if the entire command has not been completed.
-     * @param action Action to call CompleteReport when request completes. If omitted then
-     * setReport() executes synchronously, blocking until the request is complete.
+     * @param action OSAction to call CompleteReport when request completes.
      * @result kIOReturnSuccess on success, or an error return otherwise.
      */
     
@@ -233,6 +230,36 @@
                                       uint32_t      actualByteCount,
                                       uint64_t      completionTimestamp) TYPE(IOUSBHostPipe::CompleteAsyncIO);
 
+    /*!
+     * @function CompleteOutputReport
+     * @abstract Complete output report, when report is sent over output pipe
+     * @discussion Function call upon sent completion of output reports using Interrupt pipes.
+     * <code>action</code> reference carry <code>IOUSBHIDCompletion</code>
+     * associated with read request
+     * @param action completion action
+     * @param status completion status
+     * @param actualByteCount number of bytes read
+     */
+
+    virtual void CompleteOutputReport (OSAction      * action TARGET,
+                                       IOReturn      status,
+                                       uint32_t      actualByteCount,
+                                       uint64_t      completionTimestamp) TYPE(IOUSBHostPipe::CompleteAsyncIO);
+
+    /*!
+     * @function CompleteOutputRequest
+     * @abstract Complete output report, when report is senf over control pipe
+     * @discussion Function call upon sent completion of output reports using control pipe.
+     * <code>action</code> reference carry <code>IOUSBHIDCompletion</code>
+     * associated with read request
+     * @param action completion action
+     * @param status completion status
+     * @param bytesTransferred number of bytes read
+     */
+
+    virtual void CompleteOutputRequest (OSAction     *action TARGET,
+                                        IOReturn     status,
+                                        uint32_t     bytesTransferred) TYPE(IOUSBHostDevice::CompleteAsyncDeviceRequest);
     
     /*!
      * @function TimerOccurred
@@ -287,8 +314,6 @@
      * other 24 bits are options to specify the request.
      * @param completionTimeout Specifies an amount of time (in ms) after which
      * the command will be aborted if the entire command has not been completed.
-     * @param completion Function to call when request completes. If omitted then
-     * getReport() executes synchronously, blocking until the request is complete.
      * @result kIOReturnSuccess on success, or an error return otherwise.
      */
 
@@ -297,26 +322,8 @@
                              IOOptionBits            options,
                              uint32_t                completionTimeout,
                              uint32_t                * bytesTransferred) LOCALONLY;
-    
-    /*!
-     * @function setReport
-     * @abstract Syncronous send a report to the HID device.
-     * @param report A memory descriptor that describes the report to send
-     * to the HID device.
-     * @param reportType The report type.
-     * @param options The lower 8 bits will represent the Report ID.  The
-     * other 24 bits are options to specify the request.
-     * @param completionTimeout Specifies an amount of time (in ms) after which
-     * the command will be aborted if the entire command has not been completed.
-     * @result kIOReturnSuccess on success, or an error return otherwise.
-     */
 
-    kern_return_t setReport (IOMemoryDescriptor      * report,
-                             IOHIDReportType         reportType,
-                             IOOptionBits            options,
-                             uint32_t                completionTimeout) LOCALONLY;
-    
-    
+
     /*!
      * @function setProperty
      * @abstract Pass property from corresponding kernel object
@@ -344,9 +351,11 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserUSBHostHIDDevice IOUserUSBHostHIDDevice.iig:42-333 */
+/* generated class IOUserUSBHostHIDDevice IOUserUSBHostHIDDevice.iig:42-340 */
 
 #define IOUserUSBHostHIDDevice_CompleteInputReport_ID            0x40e1addf867de565ULL
+#define IOUserUSBHostHIDDevice_CompleteOutputReport_ID            0x49e4339f54eece76ULL
+#define IOUserUSBHostHIDDevice_CompleteOutputRequest_ID            0x65f257b8e6c0b76fULL
 #define IOUserUSBHostHIDDevice_TimerOccurred_ID            0x2a91ee629fd82a2dULL
 #define IOUserUSBHostHIDDevice_CompleteZLP_ID            0x6b7467ea496a70d2ULL
 
@@ -362,6 +371,17 @@
         uint32_t actualByteCount, \
         uint64_t completionTimestamp
 
+#define IOUserUSBHostHIDDevice_CompleteOutputReport_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint32_t actualByteCount, \
+        uint64_t completionTimestamp
+
+#define IOUserUSBHostHIDDevice_CompleteOutputRequest_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint32_t bytesTransferred
+
 #define IOUserUSBHostHIDDevice_TimerOccurred_Args \
         OSAction * action, \
         uint64_t time
@@ -386,6 +406,12 @@
     CreateActionCompleteInputReport(size_t referenceSize, OSAction ** action);\
 \
     kern_return_t\
+    CreateActionCompleteOutputReport(size_t referenceSize, OSAction ** action);\
+\
+    kern_return_t\
+    CreateActionCompleteOutputRequest(size_t referenceSize, OSAction ** action);\
+\
+    kern_return_t\
     CreateActionTimerOccurred(size_t referenceSize, OSAction ** action);\
 \
     kern_return_t\
@@ -397,13 +423,6 @@
         uint32_t * bytesTransferred);\
 \
     kern_return_t\
-    setReport(\
-        IOMemoryDescriptor * report,\
-        IOHIDReportType reportType,\
-        IOOptionBits options,\
-        uint32_t completionTimeout);\
-\
-    kern_return_t\
     initPipes(\
 );\
 \
@@ -435,6 +454,12 @@
     CompleteInputReport_Impl(IOUserUSBHostHIDDevice_CompleteInputReport_Args);\
 \
     void\
+    CompleteOutputReport_Impl(IOUserUSBHostHIDDevice_CompleteOutputReport_Args);\
+\
+    void\
+    CompleteOutputRequest_Impl(IOUserUSBHostHIDDevice_CompleteOutputRequest_Args);\
+\
+    void\
     TimerOccurred_Impl(IOUserUSBHostHIDDevice_TimerOccurred_Args);\
 \
     void\
@@ -603,8 +628,443 @@
 #endif /* !KERNEL */
 
 
+#define OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction_IOUserUSBHostHIDDevice_CompleteInputReport * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSAction_IOUserUSBHostHIDDevice_CompleteInputReportMetaClass;
+extern const OSClassLoadInformation OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_Class;
+
+class OSAction_IOUserUSBHostHIDDevice_CompleteInputReportMetaClass : public OSMetaClass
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
+class OSAction_IOUserUSBHostHIDDevice_CompleteInputReportInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_IVars;
+struct OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_LocalIVars;
+
+class OSAction_IOUserUSBHostHIDDevice_CompleteInputReport : public OSAction, public OSAction_IOUserUSBHostHIDDevice_CompleteInputReportInterface
+{
+#if KERNEL
+    OSDeclareDefaultStructorsWithDispatch(OSAction_IOUserUSBHostHIDDevice_CompleteInputReport);
+#endif /* KERNEL */
+
+#if !KERNEL
+    friend class OSAction_IOUserUSBHostHIDDevice_CompleteInputReportMetaClass;
+#endif /* !KERNEL */
+
+public:
+    union
+    {
+        OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_IVars * ivars;
+        OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_LocalIVars * lvars;
+    };
+#if !KERNEL
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction_IOUserUSBHostHIDDevice_CompleteInputReport); };
+#endif /* KERNEL */
+
+    using super = OSAction;
+
+#if !KERNEL
+    OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_Methods
+#endif /* !KERNEL */
+
+    OSAction_IOUserUSBHostHIDDevice_CompleteInputReport_VirtualMethods
+};
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSAction_IOUserUSBHostHIDDevice_CompleteOutputReportMetaClass;
+extern const OSClassLoadInformation OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_Class;
+
+class OSAction_IOUserUSBHostHIDDevice_CompleteOutputReportMetaClass : public OSMetaClass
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
+class OSAction_IOUserUSBHostHIDDevice_CompleteOutputReportInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_IVars;
+struct OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_LocalIVars;
+
+class OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport : public OSAction, public OSAction_IOUserUSBHostHIDDevice_CompleteOutputReportInterface
+{
+#if KERNEL
+    OSDeclareDefaultStructorsWithDispatch(OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport);
+#endif /* KERNEL */
+
+#if !KERNEL
+    friend class OSAction_IOUserUSBHostHIDDevice_CompleteOutputReportMetaClass;
+#endif /* !KERNEL */
+
+public:
+    union
+    {
+        OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_IVars * ivars;
+        OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_LocalIVars * lvars;
+    };
+#if !KERNEL
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport); };
+#endif /* KERNEL */
+
+    using super = OSAction;
+
+#if !KERNEL
+    OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_Methods
+#endif /* !KERNEL */
+
+    OSAction_IOUserUSBHostHIDDevice_CompleteOutputReport_VirtualMethods
+};
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSAction_IOUserUSBHostHIDDevice_CompleteOutputRequestMetaClass;
+extern const OSClassLoadInformation OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_Class;
+
+class OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequestMetaClass : public OSMetaClass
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
+class OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequestInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_IVars;
+struct OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_LocalIVars;
+
+class OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest : public OSAction, public OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequestInterface
+{
+#if KERNEL
+    OSDeclareDefaultStructorsWithDispatch(OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest);
+#endif /* KERNEL */
+
+#if !KERNEL
+    friend class OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequestMetaClass;
+#endif /* !KERNEL */
+
+public:
+    union
+    {
+        OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_IVars * ivars;
+        OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_LocalIVars * lvars;
+    };
+#if !KERNEL
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest); };
+#endif /* KERNEL */
+
+    using super = OSAction;
+
+#if !KERNEL
+    OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_Methods
+#endif /* !KERNEL */
+
+    OSAction_IOUserUSBHostHIDDevice_CompleteOutputRequest_VirtualMethods
+};
+
+#define OSAction_IOUserUSBHostHIDDevice_TimerOccurred_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction_IOUserUSBHostHIDDevice_TimerOccurred * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_TimerOccurred_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_TimerOccurred_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSAction_IOUserUSBHostHIDDevice_TimerOccurredMetaClass;
+extern const OSClassLoadInformation OSAction_IOUserUSBHostHIDDevice_TimerOccurred_Class;
+
+class OSAction_IOUserUSBHostHIDDevice_TimerOccurredMetaClass : public OSMetaClass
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
+class OSAction_IOUserUSBHostHIDDevice_TimerOccurredInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IOUserUSBHostHIDDevice_TimerOccurred_IVars;
+struct OSAction_IOUserUSBHostHIDDevice_TimerOccurred_LocalIVars;
+
+class OSAction_IOUserUSBHostHIDDevice_TimerOccurred : public OSAction, public OSAction_IOUserUSBHostHIDDevice_TimerOccurredInterface
+{
+#if KERNEL
+    OSDeclareDefaultStructorsWithDispatch(OSAction_IOUserUSBHostHIDDevice_TimerOccurred);
+#endif /* KERNEL */
+
+#if !KERNEL
+    friend class OSAction_IOUserUSBHostHIDDevice_TimerOccurredMetaClass;
+#endif /* !KERNEL */
+
+public:
+    union
+    {
+        OSAction_IOUserUSBHostHIDDevice_TimerOccurred_IVars * ivars;
+        OSAction_IOUserUSBHostHIDDevice_TimerOccurred_LocalIVars * lvars;
+    };
+#if !KERNEL
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction_IOUserUSBHostHIDDevice_TimerOccurred); };
+#endif /* KERNEL */
+
+    using super = OSAction;
+
+#if !KERNEL
+    OSAction_IOUserUSBHostHIDDevice_TimerOccurred_Methods
+#endif /* !KERNEL */
+
+    OSAction_IOUserUSBHostHIDDevice_TimerOccurred_VirtualMethods
+};
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteZLP_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction_IOUserUSBHostHIDDevice_CompleteZLP * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteZLP_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSAction_IOUserUSBHostHIDDevice_CompleteZLP_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSAction_IOUserUSBHostHIDDevice_CompleteZLPMetaClass;
+extern const OSClassLoadInformation OSAction_IOUserUSBHostHIDDevice_CompleteZLP_Class;
+
+class OSAction_IOUserUSBHostHIDDevice_CompleteZLPMetaClass : public OSMetaClass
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
+class OSAction_IOUserUSBHostHIDDevice_CompleteZLPInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IOUserUSBHostHIDDevice_CompleteZLP_IVars;
+struct OSAction_IOUserUSBHostHIDDevice_CompleteZLP_LocalIVars;
+
+class OSAction_IOUserUSBHostHIDDevice_CompleteZLP : public OSAction, public OSAction_IOUserUSBHostHIDDevice_CompleteZLPInterface
+{
+#if KERNEL
+    OSDeclareDefaultStructorsWithDispatch(OSAction_IOUserUSBHostHIDDevice_CompleteZLP);
+#endif /* KERNEL */
+
+#if !KERNEL
+    friend class OSAction_IOUserUSBHostHIDDevice_CompleteZLPMetaClass;
+#endif /* !KERNEL */
+
+public:
+    union
+    {
+        OSAction_IOUserUSBHostHIDDevice_CompleteZLP_IVars * ivars;
+        OSAction_IOUserUSBHostHIDDevice_CompleteZLP_LocalIVars * lvars;
+    };
+#if !KERNEL
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction_IOUserUSBHostHIDDevice_CompleteZLP); };
+#endif /* KERNEL */
+
+    using super = OSAction;
+
+#if !KERNEL
+    OSAction_IOUserUSBHostHIDDevice_CompleteZLP_Methods
+#endif /* !KERNEL */
+
+    OSAction_IOUserUSBHostHIDDevice_CompleteZLP_VirtualMethods
+};
+
 #endif /* !__DOCUMENTATION__ */
 
-/* IOUserUSBHostHIDDevice.iig:335- */
+/* IOUserUSBHostHIDDevice.iig:342- */
 
 #endif	// _HIDDRIVERKIT_IOUSERUSBHOSTHIDDEVICE_H
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.iig	2020-02-29 01:27:14.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.iig	2020-06-07 23:50:51.000000000 -0400
@@ -134,7 +134,6 @@
     /*!
      @function getReport
      @abstract Get a report from the HID device.
-     @discussion A completion parameter may be added in the future.
      @param report A memory descriptor that describes the memory to store
      the report read from the HID device.
      @param reportType The report type.
@@ -142,7 +141,7 @@
      other 24 bits are options to specify the request.
      @param completionTimeout Specifies an amount of time (in ms) after which
      the command will be aborted if the entire command has not been completed.
-     @param completion Function to call when request completes. If omitted then
+     @param action OSAction to call CompleteReport when request completes. If omitted then
      getReport() executes synchronously, blocking until the request is complete.
      @result kIOReturnSuccess on success, or an error return otherwise.
      */
@@ -156,7 +155,6 @@
     /*!
      * @function setReport
      * @abstract Send a report to the HID device.
-     * @discussion A completion parameter may be added in the future.
      * @param report A memory descriptor that describes the report to send
      * to the HID device.
      * @param reportType The report type.
@@ -164,8 +162,7 @@
      * other 24 bits are options to specify the request.
      * @param completionTimeout Specifies an amount of time (in ms) after which
      * the command will be aborted if the entire command has not been completed.
-     * @param action Action to call CompleteReport when request completes. If omitted then
-     * setReport() executes synchronously, blocking until the request is complete.
+     * @param action OSAction to call CompleteReport when request completes.
      * @result kIOReturnSuccess on success, or an error return otherwise.
      */
     
@@ -225,6 +222,36 @@
                                       uint32_t      actualByteCount,
                                       uint64_t      completionTimestamp) TYPE(IOUSBHostPipe::CompleteAsyncIO);
 
+    /*!
+     * @function CompleteOutputReport
+     * @abstract Complete output report, when report is sent over output pipe
+     * @discussion Function call upon sent completion of output reports using Interrupt pipes.
+     * <code>action</code> reference carry <code>IOUSBHIDCompletion</code>
+     * associated with read request
+     * @param action completion action
+     * @param status completion status
+     * @param actualByteCount number of bytes read
+     */
+
+    virtual void CompleteOutputReport (OSAction      * action TARGET,
+                                       IOReturn      status,
+                                       uint32_t      actualByteCount,
+                                       uint64_t      completionTimestamp) TYPE(IOUSBHostPipe::CompleteAsyncIO);
+
+    /*!
+     * @function CompleteOutputRequest
+     * @abstract Complete output report, when report is senf over control pipe
+     * @discussion Function call upon sent completion of output reports using control pipe.
+     * <code>action</code> reference carry <code>IOUSBHIDCompletion</code>
+     * associated with read request
+     * @param action completion action
+     * @param status completion status
+     * @param bytesTransferred number of bytes read
+     */
+
+    virtual void CompleteOutputRequest (OSAction     *action TARGET,
+                                        IOReturn     status,
+                                        uint32_t     bytesTransferred) TYPE(IOUSBHostDevice::CompleteAsyncDeviceRequest);
     
     /*!
      * @function TimerOccurred
@@ -279,8 +306,6 @@
      * other 24 bits are options to specify the request.
      * @param completionTimeout Specifies an amount of time (in ms) after which
      * the command will be aborted if the entire command has not been completed.
-     * @param completion Function to call when request completes. If omitted then
-     * getReport() executes synchronously, blocking until the request is complete.
      * @result kIOReturnSuccess on success, or an error return otherwise.
      */
 
@@ -289,26 +314,8 @@
                              IOOptionBits            options,
                              uint32_t                completionTimeout,
                              uint32_t                * bytesTransferred) LOCALONLY;
-    
-    /*!
-     * @function setReport
-     * @abstract Syncronous send a report to the HID device.
-     * @param report A memory descriptor that describes the report to send
-     * to the HID device.
-     * @param reportType The report type.
-     * @param options The lower 8 bits will represent the Report ID.  The
-     * other 24 bits are options to specify the request.
-     * @param completionTimeout Specifies an amount of time (in ms) after which
-     * the command will be aborted if the entire command has not been completed.
-     * @result kIOReturnSuccess on success, or an error return otherwise.
-     */
 
-    kern_return_t setReport (IOMemoryDescriptor      * report,
-                             IOHIDReportType         reportType,
-                             IOOptionBits            options,
-                             uint32_t                completionTimeout) LOCALONLY;
-    
-    
+
     /*!
      * @function setProperty
      * @abstract Pass property from corresponding kernel object

```