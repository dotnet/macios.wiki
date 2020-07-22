#HIDDriverKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDevice.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDDevice.iig */
+/* iig(DriverKit-106) generated from IOHIDDevice.iig */
 
 /* IOHIDDevice.iig:1-44 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceTypes.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDeviceTypes.h	2020-07-17 02:24:42.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDigitizerCollection.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDigitizerCollection.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDigitizerCollection.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDDigitizerCollection.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDDigitizerCollection.iig */
+/* iig(DriverKit-106) generated from IOHIDDigitizerCollection.iig */
 
 /* IOHIDDigitizerCollection.iig:1-44 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h	2020-06-07 23:28:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDElement.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDElement.iig */
+/* iig(DriverKit-106) generated from IOHIDElement.iig */
 
 /* IOHIDElement.iig:1-39 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h	2020-06-07 23:28:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDEventService.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDEventService.iig */
+/* iig(DriverKit-106) generated from IOHIDEventService.iig */
 
 /* IOHIDEventService.iig:1-47 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h	2020-06-07 23:51:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDInterface.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOHIDInterface.iig */
+/* iig(DriverKit-106) generated from IOHIDInterface.iig */
 
 /* IOHIDInterface.iig:1-46 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOHIDUsageTables.h	2020-07-17 06:25:28.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDDevice.h	2020-07-17 02:24:42.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserHIDDevice.iig */
+/* iig(DriverKit-106) generated from IOUserHIDDevice.iig */
 
 /* IOUserHIDDevice.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventDriver.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserHIDEventDriver.iig */
+/* iig(DriverKit-106) generated from IOUserHIDEventDriver.iig */
 
 /* IOUserHIDEventDriver.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserHIDEventService.h	2020-07-17 02:24:41.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserHIDEventService.iig */
+/* iig(DriverKit-106) generated from IOUserHIDEventService.iig */
 
 /* IOUserHIDEventService.iig:1-38 */
 /*
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h	2020-06-07 23:51:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/HIDDriverKit.framework/Headers/IOUserUSBHostHIDDevice.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserUSBHostHIDDevice.iig */
+/* iig(DriverKit-106) generated from IOUserUSBHostHIDDevice.iig */
 
 /* IOUserUSBHostHIDDevice.iig:1-41 */
 /*

```