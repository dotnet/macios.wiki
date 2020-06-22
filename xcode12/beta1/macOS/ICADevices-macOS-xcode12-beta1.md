#ICADevices.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICAApplication.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICAApplication.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICAApplication.h	2020-03-05 00:37:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICAApplication.h	2020-06-06 08:30:45.000000000 -0400
@@ -25,6 +25,8 @@
 #include <AvailabilityMacros.h>
 #endif
 
+API_UNAVAILABLE_BEGIN(ios)
+
 //------------------------------------------------------------------------------------------------------------------------------
 
 #ifdef __cplusplus
@@ -1664,4 +1666,4 @@
 
 #endif /* __ICAAPPLICATION__ */
 
-//------------------------------------------------------------------------------------------------------------------------------
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICACamera.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICACamera.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICACamera.h	2020-03-05 00:37:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICACamera.h	2020-06-06 08:30:45.000000000 -0400
@@ -20,6 +20,8 @@
 #include <AvailabilityMacros.h>
 #endif
 
+API_UNAVAILABLE_BEGIN(ios)
+
 //------------------------------------------------------------------------------------------------------------------------------
 /*!
     @header ICACamera.h
@@ -292,4 +294,4 @@
 
 #endif /* __ICACAMERA__ */
 
-//------------------------------------------------------------------------------------------------------------------------------
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevice.h	2020-03-05 00:37:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevice.h	2020-06-06 08:30:45.000000000 -0400
@@ -24,6 +24,8 @@
 #include <AvailabilityMacros.h>
 #endif
 
+API_UNAVAILABLE_BEGIN(ios)
+
 //------------------------------------------------------------------------------------------------------------------------------
 
 #ifdef __cplusplus
@@ -158,4 +160,4 @@
 
 #endif /* __ICADEVICE__ */
 
-//------------------------------------------------------------------------------------------------------------------------------
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevices.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevices.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevices.h	2020-03-05 00:37:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevices.h	2020-06-06 08:30:45.000000000 -0400
@@ -16,6 +16,12 @@
 #import <ICADevices/ICAApplication.h>
 #import <CoreGraphics/CGColorSpace.h>
 
+#ifndef __AVAILABILITYMACROS__
+#include <AvailabilityMacros.h>
+#endif
+
+API_UNAVAILABLE_BEGIN(ios)
+
 //------------------------------------------------------------------------------------------------------------------------------
 
 #ifdef __cplusplus
@@ -62,4 +68,4 @@
 }
 #endif
 
-//------------------------------------------------------------------------------------------------------------------------------
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_CameraCalls.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_CameraCalls.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_CameraCalls.h	2020-03-05 00:37:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_CameraCalls.h	2020-06-06 08:30:45.000000000 -0400
@@ -16,6 +16,12 @@
 #include <IOBluetooth/Bluetooth.h>
 #include <ICADevices/ICADevice.h>
 
+#ifndef __AVAILABILITYMACROS__
+#include <AvailabilityMacros.h>
+#endif
+
+API_UNAVAILABLE_BEGIN(ios)
+
 //------------------------------------------------------------------------------------------------------------------------------
 
 #ifdef __cplusplus
@@ -236,4 +242,4 @@
 }
 #endif
 
-//------------------------------------------------------------------------------------------------------------------------------
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_ScannerCalls.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_ScannerCalls.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_ScannerCalls.h	2020-03-05 00:37:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_ScannerCalls.h	2020-06-06 08:30:45.000000000 -0400
@@ -16,6 +16,12 @@
 #include <IOBluetooth/Bluetooth.h>
 #include <ICADevices/ICADevice.h>
 
+#ifndef __AVAILABILITYMACROS__
+#include <AvailabilityMacros.h>
+#endif
+
+API_UNAVAILABLE_BEGIN(ios)
+
 //------------------------------------------------------------------------------------------------------------------------------
 
 #ifdef __cplusplus
@@ -328,4 +334,4 @@
 }
 #endif
 
-//------------------------------------------------------------------------------------------------------------------------------
+API_UNAVAILABLE_END

```