#LocalAuthentication.framework

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2017-11-10 00:06:48.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2018-01-13 04:06:36.000000000 -0500
@@ -121,9 +121,12 @@
 ///                        the authentication dialog subtitle for Touch ID or passcode. The name of the
 ///                        calling application will be displayed in title, so it should not be duplicated here.
 ///
-///                        This parameter is ignored by Face ID authentication. Therefore, you should
-///                        make sure that users are already aware of the need and reason for Face ID
-///                        authentication before they have triggered the policy evaluation.
+///                        This parameter is mostly ignored by Face ID authentication. Face ID will show
+///                        generic instructions unless a customized fallback title is provided in
+///                        localizedFallbackTitle property. For that case, it will show the authentication
+///                        reason so that the instructions can be made consistent with the custom button
+///                        title. Therefore, you should make sure that users are already aware of the need
+///                        and reason for Face ID authentication before they have triggered the policy evaluation.
 ///
 /// @warning localizedReason parameter is mandatory and the call will throw NSInvalidArgumentException if
 ///          nil or empty string is specified.
@@ -242,9 +245,12 @@
 ///                        the authentication dialog subtitle for Touch ID or passcode. The name of the
 ///                        calling application will be displayed in title, so it should not be duplicated here.
 ///
-///                        This parameter is ignored by Face ID authentication. Therefore, you should
-///                        make sure that users are already aware of the need and reason for Face ID
-///                        authentication before they have triggered the policy evaluation.
+///                        This parameter is mostly ignored by Face ID authentication. Face ID will show
+///                        generic instructions unless a customized fallback title is provided in
+///                        localizedFallbackTitle property. For that case, it will show the authentication
+///                        reason so that the instructions can be made consistent with the custom button
+///                        title. Therefore, you should make sure that users are already aware of the need
+///                        and reason for Face ID authentication before they have triggered the policy evaluation.
 ///
 /// @param reply Reply block that is executed when access control evaluation finishes.
 ///              success Reply parameter that is YES if the access control has been evaluated successfully or
@@ -340,21 +346,21 @@
 {
     /// The device does not support biometry.
     LABiometryTypeNone API_AVAILABLE(macos(10.13.2), ios(11.2)),
-    LABiometryNone API_DEPRECATED_WITH_REPLACEMENT("LABiometryTypeNone", macos(10.13, 10.13.2), ios(11.0, 11.2)) = LABiometryTypeNone,
+    LABiometryNone API_DEPRECATED_WITH_REPLACEMENT("LABiometryTypeNone", macos(10.13, 10.13.2), ios(11.0.1, 11.2)) = LABiometryTypeNone,
     
     /// The device supports Touch ID.
     LABiometryTypeTouchID,
     
     /// The device supports Face ID.
     LABiometryTypeFaceID API_UNAVAILABLE(macos),
-} API_AVAILABLE(macos(10.13.2), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+} API_AVAILABLE(macos(10.13.2), ios(11.0.1)) API_UNAVAILABLE(watchos, tvos);
 
 
 /// Indicates the type of the biometry supported by the device.
 ///
-/// @discussion  This property is set only when canEvaluatePolicy succeeds for a biometric policy.
+/// @discussion  This property is set when canEvaluatePolicy has been called for a biometric policy.
 ///              The default value is LABiometryTypeNone.
-@property (nonatomic, readonly) LABiometryType biometryType API_AVAILABLE(macos(10.13.2), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, readonly) LABiometryType biometryType API_AVAILABLE(macos(10.13.2), ios(11.0.1)) API_UNAVAILABLE(watchos, tvos);
 
 
 @end

```