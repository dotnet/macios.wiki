#AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/9302

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h	2020-07-17 06:24:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h	2020-07-30 08:15:55.000000000 -0400
@@ -18,5 +18,6 @@
     ASExtensionErrorCodeCredentialIdentityNotFound = 101,
 } API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos);
 
-AS_EXTERN API_AVAILABLE(ios(14.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
-NSErrorUserInfoKey const ASExtensionLocalizedFailureReasonErrorKey;
+/*! @abstract A key that specifies an error string to be shown to the user when an extension request fails.
+*/
+AS_EXTERN NSErrorUserInfoKey const ASExtensionLocalizedFailureReasonErrorKey API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos);

```