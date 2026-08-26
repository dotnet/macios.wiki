#AuthenticationServices.framework
https://github.com/dotnet/macios/pull/26438

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h	2026-07-16 04:06:24
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h	2026-08-06 02:59:35
@@ -240,6 +240,13 @@
 @property (nonatomic, nullable, copy) NSString *additionalAuthorizationScopes API_AVAILABLE(macos(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
+
+/*!
+ @abstract If true, the Platform SSO authorization scopes will be included in all requests.
+ */
+@property (nonatomic) BOOL includePlatformSSOAuthorizationScopes API_AVAILABLE(macos(27.0)) API_UNAVAILABLE(ios, watchos, tvos);
+
+
 /*!
  @abstract If true and there is a refresh token for the user in the SSO tokens, it will be included in the login request.
  */

```