#LocalAuthentication.framework
## Alex
``` diff
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2017-08-09 01:54:57.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2017-08-30 20:57:23.000000000 -0400
@@ -303,6 +303,26 @@
 @property (nonatomic) BOOL interactionNotAllowed;
 
 
+typedef NS_ENUM(NSInteger, LABiometryType)
+{
+    /// The device does not support biometry.
+    LABiometryNone,
+    
+    /// The device supports Touch ID.
+    LABiometryTypeTouchID,
+    
+    /// The device supports Face ID.
+    LABiometryTypeFaceID,
+} NS_ENUM_AVAILABLE(NA, 11_0) __WATCHOS_UNAVAILABLE __TVOS_UNAVAILABLE;
+
+
+/// Indicates the type of the biometry supported by the device.
+///
+/// @discussion  This property is set only when canEvaluatePolicy succeeds for a biometric policy.
+///              The default value is LABiometryNone.
+@property (nonatomic, readonly) LABiometryType biometryType NS_AVAILABLE(NA, 11_0) __WATCHOS_UNAVAILABLE __TVOS_UNAVAILABLE;
+
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h	2017-08-18 00:57:13.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h	2017-09-01 18:19:49.000000000 -0400
@@ -26,15 +26,16 @@
     LAErrorPasscodeNotSet = kLAErrorPasscodeNotSet,
 
     /// Authentication could not start, because Touch ID is not available on the device.
-    LAErrorTouchIDNotAvailable = kLAErrorTouchIDNotAvailable,
-    
+    LAErrorTouchIDNotAvailable NS_ENUM_DEPRECATED(10_10, 10_13, 8_0, 11_0, "use LAErrorBiometryNotAvailable") = kLAErrorTouchIDNotAvailable,
+
     /// Authentication could not start, because Touch ID has no enrolled fingers.
-    LAErrorTouchIDNotEnrolled = kLAErrorTouchIDNotEnrolled,
+    LAErrorTouchIDNotEnrolled NS_ENUM_DEPRECATED(10_10, 10_13, 8_0, 11_0, "use LAErrorBiometryNotEnrolled") = kLAErrorTouchIDNotEnrolled,
 
     /// Authentication was not successful, because there were too many failed Touch ID attempts and
     /// Touch ID is now locked. Passcode is required to unlock Touch ID, e.g. evaluating
     /// LAPolicyDeviceOwnerAuthenticationWithBiometrics will ask for passcode as a prerequisite.
-    LAErrorTouchIDLockout NS_ENUM_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0) = kLAErrorTouchIDLockout,
+    LAErrorTouchIDLockout NS_ENUM_DEPRECATED(10_11, 10_13, 9_0, 11_0, "use LAErrorBiometryLockout")
+        __WATCHOS_DEPRECATED(3.0, 4.0, "use LAErrorBiometryLockout") __TVOS_DEPRECATED(10.0, 11.0, "use LAErrorBiometryLockout") = kLAErrorTouchIDLockout,
 
     /// Authentication was canceled by application (e.g. invalidate was called while
     /// authentication was in progress).
@@ -43,6 +44,16 @@
     /// LAContext passed to this call has been previously invalidated.
     LAErrorInvalidContext NS_ENUM_AVAILABLE(10_11, 9_0) = kLAErrorInvalidContext,
 
+    /// Authentication could not start, because biometry is not available on the device.
+    LAErrorBiometryNotAvailable NS_ENUM_AVAILABLE(10_13, 11_0) __WATCHOS_AVAILABLE(4.0) __TVOS_AVAILABLE(11.0) = kLAErrorBiometryNotAvailable,
+
+    /// Authentication could not start, because biometry has no enrolled identities.
+    LAErrorBiometryNotEnrolled NS_ENUM_AVAILABLE(10_13, 11_0) __WATCHOS_AVAILABLE(4.0) __TVOS_AVAILABLE(11.0) = kLAErrorBiometryNotEnrolled,
+
+    /// Authentication was not successful, because there were too many failed biometry attempts and
+    /// biometry is now locked. Passcode is required to unlock biometry, e.g. evaluating
+    /// LAPolicyDeviceOwnerAuthenticationWithBiometrics will ask for passcode as a prerequisite.
+    LAErrorBiometryLockout NS_ENUM_AVAILABLE(10_13, 11_0) __WATCHOS_AVAILABLE(4.0) __TVOS_AVAILABLE(11.0) = kLAErrorBiometryLockout,
     
     /// Authentication failed, because it would require showing UI which has been forbidden
     /// by using interactionNotAllowed property.
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2017-08-18 00:57:13.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2017-09-01 18:19:49.000000000 -0400
@@ -32,6 +32,9 @@
 #define kLAErrorInvalidContext                            -10
 #define kLAErrorNotInteractive                          -1004
 
+#define kLAErrorBiometryNotAvailable                        kLAErrorTouchIDNotAvailable
+#define kLAErrorBiometryNotEnrolled                         kLAErrorTouchIDNotEnrolled
+#define kLAErrorBiometryLockout                             kLAErrorTouchIDLockout
 
 // Error domain
 #define kLAErrorDomain        "com.apple.LocalAuthentication"

```