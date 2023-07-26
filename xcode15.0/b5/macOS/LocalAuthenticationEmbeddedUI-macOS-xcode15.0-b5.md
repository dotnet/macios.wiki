#LocalAuthenticationEmbeddedUI.framework

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthenticationEmbeddedUI.framework/Headers/LAAuthenticationView.h /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthenticationEmbeddedUI.framework/Headers/LAAuthenticationView.h
--- /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthenticationEmbeddedUI.framework/Headers/LAAuthenticationView.h	2023-06-26 02:55:56
+++ /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthenticationEmbeddedUI.framework/Headers/LAAuthenticationView.h	2023-07-14 05:32:25
@@ -26,19 +26,31 @@
 
 /// @brief Creates a new view and pairs it with the specified authentication context.
 /// @discussion The authentication is controlled using the provided authentication
-/// context. When 'evaluatePolicy' or 'evaluateAccessControl' is called on this
+/// context. When `evaluatePolicy` or `evaluateAccessControl` is called on this
 /// context, the UI will be presented using this view rather than using the standard
 /// authentication alert.
+/// Since the view is designed for authentication with Touch ID or Watch
+/// the only supported policies for calling `evaluatePolicy` on the context are
+/// - `LAPolicyDeviceOwnerAuthenticationWithBiometrics`
+/// - `LAPolicyDeviceOwnerAuthenticationWithWatch`
+/// - `LAPolicyDeviceOwnerAuthenticationWitchBiometricsOrWatch`
+/// - `LAPolicyDeviceOwnerAuthentication` (This one is supported just for convenience. If neither biometric nor watch authentication is available, the evaluation of the policy fails)
 /// @param context  @c LAContext instance to control the authentication.
 - (instancetype)initWithContext:(LAContext *)context
 API_AVAILABLE(macos(12.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /// @brief Creates a new view and pairs it with the specified authentication context.
 /// @discussion The authentication is controlled using the provided authentication
-/// context. When 'evaluatePolicy' or 'evaluateAccessControl' is called on this
+/// context. When `evaluatePolicy` or `evaluateAccessControl` is called on this
 /// context, the UI will be presented using this view rather than using the standard
 /// authentication alert.
-/// @param context @c LAContext instance to control the authentication.
+/// Since the view is designed for authentication with Touch ID or Watch
+/// the only supported policies for calling `evaluatePolicy` on the context are
+/// - `LAPolicyDeviceOwnerAuthenticationWithBiometrics`
+/// - `LAPolicyDeviceOwnerAuthenticationWithWatch`
+/// - `LAPolicyDeviceOwnerAuthenticationWitchBiometricsOrWatch`
+/// - `LAPolicyDeviceOwnerAuthentication` (This one is supported just for convenience. If neither biometric nor watch authentication is available, the evaluation of the policy fails)
+/// @param context  @c LAContext instance to control the authentication.
 /// @param controlSize Preferred size of @c LAAuthenticationView provided using @c NSControlSize
 - (instancetype)initWithContext:(LAContext *)context controlSize:(NSControlSize)controlSize
 API_AVAILABLE(macos(12.0)) API_UNAVAILABLE(ios, watchos, tvos);

```