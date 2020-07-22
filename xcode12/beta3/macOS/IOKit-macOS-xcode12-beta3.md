#IOKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h	2020-06-14 23:56:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h	2020-07-17 06:24:22.000000000 -0400
@@ -937,7 +937,7 @@
     @discussion This function parses paths to lookup registry entries. The path should begin with '<plane name>:' If there are characters remaining unparsed after an entry has been looked up, this is considered an invalid lookup. Paths are further documented in IORegistryEntry.h
     @param masterPort The master port obtained from IOMasterPort(). Pass kIOMasterPortDefault to look up the default master port.
     @param path A C-string path.
-    @result A handle to the IORegistryEntry witch was found with the path, to be released with IOObjectRelease by the caller, or MACH_PORT_NULL on failure. */
+    @result A handle to the IORegistryEntry which was found with the path, to be released with IOObjectRelease by the caller, or MACH_PORT_NULL on failure. */
 
 io_registry_entry_t
 IORegistryEntryFromPath(
@@ -950,7 +950,7 @@
     @discussion This function parses paths to lookup registry entries. The path should begin with '<plane name>:' If there are characters remaining unparsed after an entry has been looked up, this is considered an invalid lookup. Paths are further documented in IORegistryEntry.h
     @param masterPort The master port obtained from IOMasterPort(). Pass kIOMasterPortDefault to look up the default master port.
     @param path A CFString path.
-    @result A handle to the IORegistryEntry witch was found with the path, to be released with IOObjectRelease by the caller, or MACH_PORT_NULL on failure. */
+    @result A handle to the IORegistryEntry which was found with the path, to be released with IOObjectRelease by the caller, or MACH_PORT_NULL on failure. */
 
 io_registry_entry_t
 IORegistryEntryCopyFromPath(
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h	2020-06-13 21:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/IOTypes.h	2020-07-17 02:24:41.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDeviceTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDeviceTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDeviceTypes.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDeviceTypes.h	2020-07-17 02:24:42.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2020-07-17 06:25:28.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h	2020-06-14 23:56:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDLib.h	2020-07-17 06:24:22.000000000 -0400
@@ -47,7 +47,7 @@
 
 extern kern_return_t
 IOHIDSetCursorEnable( io_connect_t connect,
-	boolean_t enable ) __attribute__((availability(macos,deprecated=10.16)));
+	boolean_t enable ) __attribute__((availability(macos,deprecated=11.0)));
 
 enum {
     // Options for IOHIDPostEvent()
@@ -65,10 +65,10 @@
                 const NXEventData * eventData,
                 UInt32              eventDataVersion,
                 IOOptionBits        eventFlags,
-                IOOptionBits        options ) __attribute__((availability(macos,deprecated=10.16,message=HIDPostEventDeprecatedMsg)));
+                IOOptionBits        options ) __attribute__((availability(macos,deprecated=11.0,message=HIDPostEventDeprecatedMsg)));
 
 extern kern_return_t
-IOHIDSetMouseLocation( io_connect_t connect, int x, int y)  __attribute__((availability(macos,deprecated=10.16)));
+IOHIDSetMouseLocation( io_connect_t connect, int x, int y)  __attribute__((availability(macos,deprecated=11.0)));
 
 extern kern_return_t
 IOHIDGetButtonEventNum( io_connect_t connect,
@@ -87,7 +87,7 @@
 IOHIDSetMouseAcceleration( io_connect_t handle, double acceleration ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
 
 extern kern_return_t
-IOHIDGetMouseButtonMode( io_connect_t handle, int * mode ) __attribute__((availability(macos,deprecated=10.16)));
+IOHIDGetMouseButtonMode( io_connect_t handle, int * mode ) __attribute__((availability(macos,deprecated=11.0)));
 
 extern kern_return_t
 IOHIDSetMouseButtonMode( io_connect_t handle, int mode ) __attribute__((availability(macos,introduced=10.0,deprecated=10.12)));
@@ -129,16 +129,16 @@
 
 // Used by Window Server only
 extern kern_return_t
-IOHIDRegisterVirtualDisplay( io_connect_t handle, UInt32 *display_token ) __attribute__((availability(macos,introduced=10.0,deprecated=10.16)));
+IOHIDRegisterVirtualDisplay( io_connect_t handle, UInt32 *display_token ) __attribute__((availability(macos,introduced=10.0,deprecated=11.0)));
 
 extern kern_return_t
-IOHIDUnregisterVirtualDisplay( io_connect_t handle, UInt32 display_token ) __attribute__((availability(macos,introduced=10.0,deprecated=10.16)));
+IOHIDUnregisterVirtualDisplay( io_connect_t handle, UInt32 display_token ) __attribute__((availability(macos,introduced=10.0,deprecated=11.0)));
 
 extern kern_return_t
-IOHIDSetVirtualDisplayBounds( io_connect_t handle, UInt32 display_token, const IOGBounds * bounds ) __attribute__((availability(macos,introduced=10.0,deprecated=10.16)));
+IOHIDSetVirtualDisplayBounds( io_connect_t handle, UInt32 display_token, const IOGBounds * bounds ) __attribute__((availability(macos,introduced=10.0,deprecated=11.0)));
 
 extern kern_return_t
-IOHIDGetActivityState( io_connect_t handle, bool *hidActivityIdle ) __attribute__((availability(macos,deprecated=10.16)));
+IOHIDGetActivityState( io_connect_t handle, bool *hidActivityIdle ) __attribute__((availability(macos,deprecated=11.0)));
 
 /*
  * @typedef IOHIDRequestType
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/iokitmig.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/iokitmig.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/iokitmig.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/iokitmig.h	2020-07-17 02:24:41.000000000 -0400
@@ -0,0 +1 @@
+/* Deprecated, kept (for now) for compatibility */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_REQUEST_SENSE_Defs.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_REQUEST_SENSE_Defs.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_REQUEST_SENSE_Defs.h	2020-06-06 04:54:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_REQUEST_SENSE_Defs.h	2020-07-17 02:24:41.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSITask.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSITask.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSITask.h	2020-06-13 20:52:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSITask.h	2020-07-17 02:24:38.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageControllerCharacteristics.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageControllerCharacteristics.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageControllerCharacteristics.h	2020-06-06 05:06:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageControllerCharacteristics.h	2020-07-17 02:24:42.000000000 -0400
@@ -24,6 +24,7 @@
 #ifndef _IOKIT_IO_STORAGE_CONTROLLER_CHARACTERISTICS_H_
 #define _IOKIT_IO_STORAGE_CONTROLLER_CHARACTERISTICS_H_
 
+#include <TargetConditionals.h>
 
 /*
  *	Controller Characteristics - Characteristics defined for controllers.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h	2020-06-06 05:06:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageDeviceCharacteristics.h	2020-07-17 02:24:41.000000000 -0400
@@ -24,6 +24,8 @@
 #ifndef _IOKIT_IO_STORAGE_DEVICE_CHARACTERISTICS_H_
 #define _IOKIT_IO_STORAGE_DEVICE_CHARACTERISTICS_H_
 
+#include <TargetConditionals.h>
+
 #if TARGET_OS_DRIVERKIT
 #include <DriverKit/storage/IOStorageProtocolCharacteristics.h>
 #else
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageProtocolCharacteristics.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageProtocolCharacteristics.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageProtocolCharacteristics.h	2020-06-06 05:06:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOStorageProtocolCharacteristics.h	2020-07-17 02:24:42.000000000 -0400
@@ -24,6 +24,8 @@
 #ifndef _IOKIT_IO_STORAGE_PROTOCOL_CHARACTERISTICS_H_
 #define _IOKIT_IO_STORAGE_PROTOCOL_CHARACTERISTICS_H_
 
+#include <TargetConditionals.h>
+
 #if TARGET_OS_DRIVERKIT
 #include <DriverKit/storage/IOStorageControllerCharacteristics.h>
 #else
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h	2020-06-13 20:57:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/usb/IOUSBHostFamilyDefinitions.h	2020-07-17 02:24:42.000000000 -0400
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

```