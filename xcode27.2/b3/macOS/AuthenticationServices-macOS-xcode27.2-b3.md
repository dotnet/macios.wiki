#AuthenticationServices.framework
https://github.com/dotnet/macios/pull/26947

``` diff
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h	2026-08-27 00:08:10
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h	2026-10-08 04:56:59
@@ -208,6 +208,13 @@
  */
 @property (nonatomic, copy) NSArray<NSURLQueryItem *> *customNonceRequestValues;
 
+
+/*!
+ @abstract The expiration time for a server nonce.
+ */
+@property (nonatomic, copy) NSNumber *serverNonceExpirationTime API_AVAILABLE(macos(27.2)) API_UNAVAILABLE(ios, watchos, tvos);
+
+
 #pragma mark - Embedded Assertions
 
 /*!

```