#AuthenticationServices.framework
https://github.com/dotnet/macios/pull/25822

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionRegistrationHandler.h /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionRegistrationHandler.h
--- /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionRegistrationHandler.h	2026-05-30 23:22:35
+++ /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionRegistrationHandler.h	2026-06-18 02:30:24
@@ -38,6 +38,8 @@
     ASAuthorizationProviderExtensionRequestOptionsUserKeyInvalid API_AVAILABLE(macos(14.4)) API_UNAVAILABLE(ios, watchos, tvos) = 1 << 5,
     // Registration is running as part of setup assistant.
     ASAuthorizationProviderExtensionRequestOptionsSetupAssistant API_AVAILABLE(macos(26.0)) API_UNAVAILABLE(ios, watchos, tvos) = 1 << 6,
+    // The device uses fallback for OpenID.
+    ASAuthorizationProviderExtensionRequestOptionsOpenIDFallback API_UNAVAILABLE(macos) API_UNAVAILABLE(ios, watchos, tvos) = 1 << 7,
 };
 
 typedef NS_ENUM(NSInteger, ASAuthorizationProviderExtensionRegistrationResult)

```