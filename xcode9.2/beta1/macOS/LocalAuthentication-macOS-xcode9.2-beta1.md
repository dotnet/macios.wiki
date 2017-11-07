# LocalAuthentication.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2017-08-25 01:16:28.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2017-10-26 02:06:07.000000000 -0400
@@ -12,36 +12,33 @@
 
 typedef NS_ENUM(NSInteger, LAPolicy)
 {
-    /// Device owner was authenticated using a biometric method (Touch ID).
+    /// Device owner is going to be authenticated using a biometric method (Touch ID).
     ///
-    /// @discussion Touch ID authentication is required. If Touch ID is not available or not enrolled,
-    ///             policy evaluation will fail. If Touch ID is locked out, passcode is required as
-    ///             the first step to unlock the Touch ID.
+    /// @discussion Biometric authentication is required. If Touch ID is not available, not enrolled
+    ///             or locked out, then the evaluation of this policy will fail with LAErrorBiometryNotAvailable,
+    ///             LAErrorBiometryNotEnrolled or LAErrorBiometryLockout.
     ///
     ///             Touch ID authentication dialog contains a cancel button with default title "Cancel"
-    ///             which can be customized using localizedCancelTitle property and a fallback button with
-    ///             default title "Enter Password" which can be customized using localizedFallbackTitle
-    ///             property. Fallback button is initially hidden and shows up after first unsuccessful
-    ///             Touch ID attempt. Tapping cancel button or fallback button causes evaluatePolicy call
-    ///             to fail, returning a distinct error code.
+    ///             which can be customized using localizedCancelTitle property, and a fallback button with
+    ///             default title "Use Password..." which can be customized using localizedFallbackTitle
+    ///             property. Clicking either button causes evaluatePolicy call to fail, returning a distinct
+    ///             error code: LAErrorUserCancel or LAErrorUserFallback.
     ///
     ///             Biometric authentication will get locked after 5 unsuccessful attempts. After that,
-    ///             users have to unlock it by entering passcode.
+    ///             users have to unlock it by entering their account password. The password can be entered
+    ///             either at login window or in the preference sheets or even in application by the means of
+    ///             LAPolicyDeviceOwnerAuthentication. The system unlock is preferred user experience because
+    ///             we generaly don't want users to enter their account password at application's request.
     LAPolicyDeviceOwnerAuthenticationWithBiometrics NS_ENUM_AVAILABLE(10_12_2, 8_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0) = kLAPolicyDeviceOwnerAuthenticationWithBiometrics,
 
-    /// Device owner was authenticated by Touch ID or device passcode.
+    /// Device owner is going to be authenticated by biometry or user password.
     ///
-    /// @discussion Touch ID or passcode authentication is required. If Touch ID is available, enrolled and
-    ///             not locked out, user is asked for it first, otherwise they are asked to enter device
-    ///             passcode. If passcode is not enabled, policy evaluation will fail.
+    /// @discussion Touch ID or user password authentication is required. If Touch ID is not available,
+    ///             not enrolled or locked out, then the user is asked for password right away.
     ///
     ///             Touch ID authentication dialog behaves similarly as the one used by
-    ///             LAPolicyDeviceOwnerAuthenticationWithBiometrics. However, instead of "Enter Password"
-    ///             button there is "Enter Passcode" button which, when tapped, switches the authentication
-    ///             method and allows users to enter device passcode.
-    ///
-    ///             Passcode authentication will get locked after 6 unsuccessful attempts with progressively
-    ///             increased backoff delay.
+    ///             LAPolicyDeviceOwnerAuthenticationWithBiometrics. However, the "Use Password.." button does
+    ///             not end the authentication. Instead, it switches the authentication mechanism to user password.
     LAPolicyDeviceOwnerAuthentication NS_ENUM_AVAILABLE(10_11, 9_0) = kLAPolicyDeviceOwnerAuthentication
 
 } NS_ENUM_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0);
@@ -60,8 +57,9 @@
 /// Determines if a particular policy can be evaluated.
 ///
 /// @discussion Policies can have certain requirements which, when not satisfied, would always cause
-///             the policy evaluation to fail. Examples can be a passcode set or a fingerprint
-///             enrolled with Touch ID. This method allows easy checking for such conditions.
+///             the policy evaluation to fail - e.g. a passcode set, a fingerprint
+///             enrolled with Touch ID or a face set up with Face ID. This method allows easy checking
+///             for such conditions.
 ///
 ///             Applications should consume the returned value immediately and avoid relying on it
 ///             for an extensive period of time. At least, it is guaranteed to stay valid until the
@@ -236,6 +234,7 @@
 ///
 /// @warning localizedReason parameter is mandatory and the call will throw NSInvalidArgumentException if
 ///          nil or empty string is specified.
+///
 - (void)evaluateAccessControl:(SecAccessControlRef)accessControl
                     operation:(LAAccessControlOperation)operation
               localizedReason:(NSString *)localizedReason
@@ -243,8 +242,8 @@
                         NS_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3.0) __TVOS_UNAVAILABLE;
 
 /// Fallback button title.
-/// @discussion Allows fallback button title customization. A default title "Enter Password" is used when
-///             this property is left nil. If set to empty string, the button will be hidden.
+/// @discussion Allows fallback button title customization. If set to empty string, the button will be hidden.
+///             A default title "Use Password..." is used when this property is left nil.
 @property (nonatomic, nullable, copy) NSString *localizedFallbackTitle;
 
 /// Cancel button title.
@@ -264,27 +263,28 @@
 
 /// Contains policy domain state.
 ///
-/// @discussion  This property is set only when evaluatePolicy is called and succesful Touch ID authentication
+/// @discussion  This property is set only when evaluatePolicy is called and succesful Touch ID or Face ID authentication
 ///              was performed, or when canEvaluatePolicy succeeds for a biometric policy.
 ///              It stays nil for all other cases.
-///              If finger database was modified (fingers were removed or added), evaluatedPolicyDomainState
+///              If biometric database was modified (fingers or faces were removed or added), evaluatedPolicyDomainState
 ///              data will change. Nature of such database changes cannot be determined
 ///              but comparing data of evaluatedPolicyDomainState after different evaluatePolicy
 ///              will reveal the fact database was changed between calls.
-/// @warning Please note that the value returned by this property can also change between OS versions even if
-///          there was no change of the enrolled fingerprints.
+///
+/// @warning Please note that the value returned by this property can change exceptionally between major OS versions even if
+///          the state of biometry has not changed.
 @property (nonatomic, nullable, readonly) NSData *evaluatedPolicyDomainState NS_AVAILABLE(10_11, 9_0) __WATCHOS_UNAVAILABLE __TVOS_UNAVAILABLE;
 
-/// Time interval for accepting a successful Touch ID device unlock (on the lock screen) from the past.
+/// Time interval for accepting a successful Touch ID or Face ID device unlock (on the lock screen) from the past.
 ///
 /// @discussion This property can be set with a time interval in seconds. If the device was successfully unlocked by
-///             Touch ID within this time interval, then Touch ID authentication on this context will succeed
-///             automatically and the reply block will be called without prompting user for Touch ID.
+///             biometry within this time interval, then biometric authentication on this context will succeed
+///             automatically and the reply block will be called without prompting user for Touch ID or Face ID.
 ///
-///             The default value is 0, meaning that no previous TouchID unlock can be reused.
+///             The default value is 0, meaning that no previous biometric unlock can be reused.
 ///
-///             This property is meant only for reusing Touch ID matches from the device lock screen.
-///             It does not allow reusing previous Touch ID matches in application or between applications.
+///             This property is meant only for reusing biometric matches from the device lock screen.
+///             It does not allow reusing previous biometric matches in application or between applications.
 ///
 ///             The maximum supported interval is 5 minutes and setting the value beyond 5 minutes does not increase
 ///             the accepted interval.
@@ -308,7 +308,28 @@
 ///
 ///             If this property is used with a LocalAuthentication evaluation, it will eventually fail with
 ///             LAErrorNotInteractive instead of displaying the authentication UI.
-@property (nonatomic) BOOL interactionNotAllowed;
+@property (nonatomic) BOOL interactionNotAllowed API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+
+typedef NS_ENUM(NSInteger, LABiometryType)
+{
+    /// The device does not support biometry.
+    LABiometryTypeNone API_AVAILABLE(macos(10.13.2), ios(11.2)),
+    LABiometryNone API_DEPRECATED_WITH_REPLACEMENT("LABiometryTypeNone", macos(10.13, 10.13.2), ios(11.0, 11.2)) = LABiometryTypeNone,
+    
+    /// The device supports Touch ID.
+    LABiometryTypeTouchID,
+    
+    /// The device supports Face ID.
+    LABiometryTypeFaceID API_UNAVAILABLE(macos),
+} API_AVAILABLE(macos(10.13.2), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+
+/// Indicates the type of the biometry supported by the device.
+///
+/// @discussion  This property is set only when canEvaluatePolicy succeeds for a biometric policy.
+///              The default value is LABiometryTypeNone.
+@property (nonatomic, readonly) LABiometryType biometryType API_AVAILABLE(macos(10.13.2), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 
 @end

```