#LocalAuthentication.framework

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2017-11-09 21:44:03.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2018-01-13 03:48:22.000000000 -0500
@@ -315,21 +315,21 @@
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