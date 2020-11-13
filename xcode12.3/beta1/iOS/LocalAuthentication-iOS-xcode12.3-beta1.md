#LocalAuthentication.framework

``` diff
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h	2020-09-30 21:20:07.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h	2020-11-10 16:56:24.000000000 -0500
@@ -10,28 +10,28 @@
 
 typedef NS_ENUM(NSInteger, LAError)
 {
-    /// Authentication was not successful, because user failed to provide valid credentials.
+    /// Authentication was not successful because user failed to provide valid credentials.
     LAErrorAuthenticationFailed = kLAErrorAuthenticationFailed,
     
     /// Authentication was canceled by user (e.g. tapped Cancel button).
     LAErrorUserCancel = kLAErrorUserCancel,
     
-    /// Authentication was canceled, because the user tapped the fallback button (Enter Password).
+    /// Authentication was canceled because the user tapped the fallback button (Enter Password).
     LAErrorUserFallback = kLAErrorUserFallback,
     
     /// Authentication was canceled by system (e.g. another application went to foreground).
     LAErrorSystemCancel = kLAErrorSystemCancel,
     
-    /// Authentication could not start, because passcode is not set on the device.
+    /// Authentication could not start because passcode is not set on the device.
     LAErrorPasscodeNotSet = kLAErrorPasscodeNotSet,
 
-    /// Authentication could not start, because Touch ID is not available on the device.
+    /// Authentication could not start because Touch ID is not available on the device.
     LAErrorTouchIDNotAvailable NS_ENUM_DEPRECATED(10_10, 10_13, 8_0, 11_0, "use LAErrorBiometryNotAvailable") = kLAErrorTouchIDNotAvailable,
 
-    /// Authentication could not start, because Touch ID has no enrolled fingers.
+    /// Authentication could not start because Touch ID has no enrolled fingers.
     LAErrorTouchIDNotEnrolled NS_ENUM_DEPRECATED(10_10, 10_13, 8_0, 11_0, "use LAErrorBiometryNotEnrolled") = kLAErrorTouchIDNotEnrolled,
 
-    /// Authentication was not successful, because there were too many failed Touch ID attempts and
+    /// Authentication was not successful because there were too many failed Touch ID attempts and
     /// Touch ID is now locked. Passcode is required to unlock Touch ID, e.g. evaluating
     /// LAPolicyDeviceOwnerAuthenticationWithBiometrics will ask for passcode as a prerequisite.
     LAErrorTouchIDLockout NS_ENUM_DEPRECATED(10_11, 10_13, 9_0, 11_0, "use LAErrorBiometryLockout")
@@ -44,22 +44,22 @@
     /// LAContext passed to this call has been previously invalidated.
     LAErrorInvalidContext API_AVAILABLE(macos(10.11), ios(9.0)) = kLAErrorInvalidContext,
 
-    /// Authentication could not start, because biometry is not available on the device.
+    /// Authentication could not start because biometry is not available on the device.
     LAErrorBiometryNotAvailable API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = kLAErrorBiometryNotAvailable,
 
-    /// Authentication could not start, because biometry has no enrolled identities.
+    /// Authentication could not start because biometry has no enrolled identities.
     LAErrorBiometryNotEnrolled API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = kLAErrorBiometryNotEnrolled,
-
-    /// Authentication was not successful, because there were too many failed biometry attempts and
+    
+    /// Authentication was not successful because there were too many failed biometry attempts and
     /// biometry is now locked. Passcode is required to unlock biometry, e.g. evaluating
     /// LAPolicyDeviceOwnerAuthenticationWithBiometrics will ask for passcode as a prerequisite.
     LAErrorBiometryLockout API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = kLAErrorBiometryLockout,
     
-    /// Authentication failed, because it would require showing UI which has been forbidden
+    /// Authentication failed because it would require showing UI which has been forbidden
     /// by using interactionNotAllowed property.
     LAErrorNotInteractive API_AVAILABLE(macos(10.10), ios(8.0), watchos(3.0), tvos(10.0)) = kLAErrorNotInteractive,
     
-    /// Authentication could not start, because there was no paired watch device nearby.
+    /// Authentication could not start because there was no paired watch device nearby.
     LAErrorWatchNotAvailable API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios, watchos, tvos) = kLAErrorWatchNotAvailable,
 } API_AVAILABLE(macos(10.10), ios(8.0), watchos(3.0), tvos(10.0));
 
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2020-09-30 21:15:15.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2020-11-10 16:51:39.000000000 -0500
@@ -31,11 +31,11 @@
 #define kLAErrorInvalidContext                            -10
 #define kLAErrorWatchNotAvailable                         -11
 #define kLAErrorNotInteractive                          -1004
-
 #define kLAErrorBiometryNotAvailable                        kLAErrorTouchIDNotAvailable
 #define kLAErrorBiometryNotEnrolled                         kLAErrorTouchIDNotEnrolled
 #define kLAErrorBiometryLockout                             kLAErrorTouchIDLockout
 
+
 // Error domain
 #define kLAErrorDomain        "com.apple.LocalAuthentication"
 

```