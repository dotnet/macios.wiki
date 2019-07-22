#LocalAuthentication.framework

``` diff
diff -ruN /tmp/28951-8561/LocalAuthentication.framework/Headers/LAContext.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h
--- /tmp/28951-8561/LocalAuthentication.framework/Headers/LAContext.h	2019-07-22 14:17:01.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2019-06-24 00:18:42.000000000 -0500
@@ -29,7 +29,7 @@
     ///             either at login window or in the preference sheets or even in application by the means of
     ///             LAPolicyDeviceOwnerAuthentication. The system unlock is preferred user experience because
     ///             we generaly don't want users to enter their account password at application's request.
-    LAPolicyDeviceOwnerAuthenticationWithBiometrics API_AVAILABLE(macos(10.12_2), ios(8.0)) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0) = kLAPolicyDeviceOwnerAuthenticationWithBiometrics,
+    LAPolicyDeviceOwnerAuthenticationWithBiometrics NS_ENUM_AVAILABLE(10_12_2, 8_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0) = kLAPolicyDeviceOwnerAuthenticationWithBiometrics,
 
     /// Device owner is going to be authenticated by biometry or user password.
     ///
@@ -39,9 +39,9 @@
     ///             Touch ID authentication dialog behaves similarly as the one used by
     ///             LAPolicyDeviceOwnerAuthenticationWithBiometrics. However, the "Use Password.." button does
     ///             not end the authentication. Instead, it switches the authentication mechanism to user password.
-    LAPolicyDeviceOwnerAuthentication API_AVAILABLE(macos(10.11), ios(9.0)) = kLAPolicyDeviceOwnerAuthentication
+    LAPolicyDeviceOwnerAuthentication NS_ENUM_AVAILABLE(10_11, 9_0) = kLAPolicyDeviceOwnerAuthentication
 
-} API_AVAILABLE(macos(10.10), ios(8.0)) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0);
+} NS_ENUM_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0);
 
 /// The maximum value for LAContext touchIDAuthenticationAllowableReuseDuration property.
 extern const NSTimeInterval LATouchIDAuthenticationMaximumAllowableReuseDuration API_AVAILABLE(macos(10.12), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
@@ -134,7 +134,7 @@
 ///             used for policy evaluation and an attempt to do so will fail with LAErrorInvalidContext.
 ///
 ///             Invalidating a context that has been already invalidated has no effect.
-- (void)invalidate API_AVAILABLE(macos(10.11), ios(9.0));
+- (void)invalidate NS_AVAILABLE(10_11, 9_0);
 
 typedef NS_ENUM(NSInteger, LACredentialType)
 {
@@ -147,7 +147,7 @@
     ///             When entered from the LocalAuthentication user interface, the password is stored as
     ///             UTF-8 encoded string.
     LACredentialTypeApplicationPassword __TVOS_AVAILABLE(11.0) = kLACredentialTypeApplicationPassword,
-} API_AVAILABLE(macos(10.11), ios(9.0)) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0);
+} NS_ENUM_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0);
 
 /// Sets a credential to this context.
 ///
@@ -162,7 +162,7 @@
 /// @return YES if the credential was set successfully, NO otherwise.
 ///
 - (BOOL)setCredential:(nullable NSData *)credential
-                 type:(LACredentialType)type API_AVAILABLE(macos(10.11), ios(9.0)) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(11.0);
+                 type:(LACredentialType)type NS_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(11.0);
 
 /// Reveals if credential was set with this context.
 ///
@@ -170,7 +170,7 @@
 ///
 /// @return YES on success, NO otherwise.
 ///
-- (BOOL)isCredentialSet:(LACredentialType)type API_AVAILABLE(macos(10.11), ios(9.0)) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(11.0);
+- (BOOL)isCredentialSet:(LACredentialType)type NS_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(11.0);
 
 typedef NS_ENUM(NSInteger, LAAccessControlOperation)
 {
@@ -187,11 +187,11 @@
     LAAccessControlOperationUseKeySign,
     
     /// Access control will be used for data decryption using existing key.
-    LAAccessControlOperationUseKeyDecrypt API_AVAILABLE(macos(10.12), ios(10.0)),
+    LAAccessControlOperationUseKeyDecrypt NS_ENUM_AVAILABLE(10_12, 10_0),
 
     /// Access control will be used for key exchange.
-    LAAccessControlOperationUseKeyKeyExchange API_AVAILABLE(macos(10.12), ios(10.0)),
-} API_AVAILABLE(macos(10.11), ios(9.0)) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0);
+    LAAccessControlOperationUseKeyKeyExchange NS_ENUM_AVAILABLE(10_12, 10_0),
+} NS_ENUM_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0);
 
 /// Evaluates access control object for the specified operation.
 ///
@@ -239,7 +239,7 @@
                     operation:(LAAccessControlOperation)operation
               localizedReason:(NSString *)localizedReason
                         reply:(void(^)(BOOL success, NSError * __nullable error))reply
-                        API_AVAILABLE(macos(10.11), ios(9.0)) __WATCHOS_AVAILABLE(3.0) __TVOS_UNAVAILABLE;
+                        NS_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3.0) __TVOS_UNAVAILABLE;
 
 /// Fallback button title.
 /// @discussion Allows fallback button title customization. If set to empty string, the button will be hidden.
@@ -249,7 +249,7 @@
 /// Cancel button title.
 /// @discussion Allows cancel button title customization. A default title "Cancel" is used when
 ///             this property is left nil or is set to empty string.
-@property (nonatomic, nullable, copy) NSString *localizedCancelTitle API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, nullable, copy) NSString *localizedCancelTitle NS_AVAILABLE(10_12, 10_0);
 
 /// Allows setting the limit for the number of failures during biometric authentication.
 ///
@@ -273,7 +273,7 @@
 ///
 /// @warning Please note that the value returned by this property can change exceptionally between major OS versions even if
 ///          the state of biometry has not changed.
-@property (nonatomic, nullable, readonly) NSData *evaluatedPolicyDomainState API_AVAILABLE(macos(10.11), ios(9.0)) __WATCHOS_UNAVAILABLE __TVOS_UNAVAILABLE;
+@property (nonatomic, nullable, readonly) NSData *evaluatedPolicyDomainState NS_AVAILABLE(10_11, 9_0) __WATCHOS_UNAVAILABLE __TVOS_UNAVAILABLE;
 
 /// Time interval for accepting a successful Touch ID or Face ID device unlock (on the lock screen) from the past.
 ///
@@ -290,7 +290,7 @@
 ///             the accepted interval.
 ///
 /// @see LATouchIDAuthenticationMaximumAllowableReuseDuration
-@property (nonatomic) NSTimeInterval touchIDAuthenticationAllowableReuseDuration API_AVAILABLE(macos(10.12), ios(9.0)) __WATCHOS_UNAVAILABLE __TVOS_UNAVAILABLE;
+@property (nonatomic) NSTimeInterval touchIDAuthenticationAllowableReuseDuration NS_AVAILABLE(10_12, 9_0) __WATCHOS_UNAVAILABLE __TVOS_UNAVAILABLE;
 
 /// Allows setting the default localized authentication reason on context.
 ///
diff -ruN /tmp/28951-8561/LocalAuthentication.framework/Headers/LAError.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h
--- /tmp/28951-8561/LocalAuthentication.framework/Headers/LAError.h	2019-07-22 14:17:01.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAError.h	2019-06-24 00:18:42.000000000 -0500
@@ -39,26 +39,26 @@
 
     /// Authentication was canceled by application (e.g. invalidate was called while
     /// authentication was in progress).
-    LAErrorAppCancel API_AVAILABLE(macos(10.11), ios(9.0)) = kLAErrorAppCancel,
+    LAErrorAppCancel NS_ENUM_AVAILABLE(10_11, 9_0) = kLAErrorAppCancel,
 
     /// LAContext passed to this call has been previously invalidated.
-    LAErrorInvalidContext API_AVAILABLE(macos(10.11), ios(9.0)) = kLAErrorInvalidContext,
+    LAErrorInvalidContext NS_ENUM_AVAILABLE(10_11, 9_0) = kLAErrorInvalidContext,
 
     /// Authentication could not start, because biometry is not available on the device.
-    LAErrorBiometryNotAvailable API_AVAILABLE(macos(10.13), ios(11.0)) __WATCHOS_AVAILABLE(4.0) __TVOS_AVAILABLE(11.0) = kLAErrorBiometryNotAvailable,
+    LAErrorBiometryNotAvailable NS_ENUM_AVAILABLE(10_13, 11_0) __WATCHOS_AVAILABLE(4.0) __TVOS_AVAILABLE(11.0) = kLAErrorBiometryNotAvailable,
 
     /// Authentication could not start, because biometry has no enrolled identities.
-    LAErrorBiometryNotEnrolled API_AVAILABLE(macos(10.13), ios(11.0)) __WATCHOS_AVAILABLE(4.0) __TVOS_AVAILABLE(11.0) = kLAErrorBiometryNotEnrolled,
+    LAErrorBiometryNotEnrolled NS_ENUM_AVAILABLE(10_13, 11_0) __WATCHOS_AVAILABLE(4.0) __TVOS_AVAILABLE(11.0) = kLAErrorBiometryNotEnrolled,
 
     /// Authentication was not successful, because there were too many failed biometry attempts and
     /// biometry is now locked. Passcode is required to unlock biometry, e.g. evaluating
     /// LAPolicyDeviceOwnerAuthenticationWithBiometrics will ask for passcode as a prerequisite.
-    LAErrorBiometryLockout API_AVAILABLE(macos(10.13), ios(11.0)) __WATCHOS_AVAILABLE(4.0) __TVOS_AVAILABLE(11.0) = kLAErrorBiometryLockout,
+    LAErrorBiometryLockout NS_ENUM_AVAILABLE(10_13, 11_0) __WATCHOS_AVAILABLE(4.0) __TVOS_AVAILABLE(11.0) = kLAErrorBiometryLockout,
     
     /// Authentication failed, because it would require showing UI which has been forbidden
     /// by using interactionNotAllowed property.
     LAErrorNotInteractive API_AVAILABLE(macos(10.10), ios(8.0), watchos(3.0), tvos(10.0)) = kLAErrorNotInteractive,
-} API_AVAILABLE(macos(10.10), ios(8.0)) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0);
+} NS_ENUM_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3.0) __TVOS_AVAILABLE(10.0);
 
 /// LocalAuthentication error domain.
 extern NSString *const __nonnull LAErrorDomain

```