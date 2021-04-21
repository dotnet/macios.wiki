#LocalAuthentication.framework
https://github.com/xamarin/xamarin-macios/pull/11248

``` diff
diff -ruN /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h /Applications/Xcode_12.5.0-RC.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h
--- /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h	2021-02-25 11:15:32.000000000 -0500
+++ /Applications/Xcode_12.5.0-RC.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h	2021-03-16 08:48:24.000000000 -0400
@@ -66,6 +66,11 @@
     /// Authentication could not start because there was no paired watch device nearby.
     LAErrorWatchNotAvailable API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios, watchos, tvos) = kLAErrorWatchNotAvailable,
     
+    /// Authentication could not start because this device supports biometry only via removable accessories and no accessory has been paired.
+    LAErrorBiometryNotPaired API_AVAILABLE(macos(11.2)) API_UNAVAILABLE(ios, watchos, tvos) = kLAErrorBiometryNotPaired,
+
+    /// Authentication could not start because this device supports biometry only via removable accessories and the paired accessory is not connected.
+    LAErrorBiometryDisconnected API_AVAILABLE(macos(11.2)) API_UNAVAILABLE(ios, watchos, tvos) = kLAErrorBiometryDisconnected,
 
 } API_AVAILABLE(macos(10.10), ios(8.0), watchos(3.0), tvos(10.0));
 
diff -ruN /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h /Applications/Xcode_12.5.0-RC.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h
--- /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2021-02-25 07:13:40.000000000 -0500
+++ /Applications/Xcode_12.5.0-RC.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2021-03-16 04:44:15.000000000 -0400
@@ -34,6 +34,8 @@
 #define kLAErrorBiometryNotAvailable                        kLAErrorTouchIDNotAvailable
 #define kLAErrorBiometryNotEnrolled                         kLAErrorTouchIDNotEnrolled
 #define kLAErrorBiometryLockout                             kLAErrorTouchIDLockout
+#define kLAErrorBiometryNotPaired                         -12
+#define kLAErrorBiometryDisconnected                      -13
 
 
 // Error domain

```