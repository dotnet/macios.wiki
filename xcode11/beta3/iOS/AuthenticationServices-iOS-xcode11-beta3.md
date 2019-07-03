# AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/6482

``` diff
diff -ruN /tmp/92554-22398/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h
--- /tmp/92554-22398/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2019-07-02 15:15:58.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2019-06-28 09:42:34.000000000 -0400
@@ -51,7 +51,7 @@
 
 /*! @abstract Call when authorization succeeded with a HTTP response.
  */
-- (void)completeWithHTTPResponse:(NSHTTPURLResponse *)httpResponse httpBody:(NSData *)httpBody NS_SWIFT_NAME(complete(httpResponse:httpBody:));
+- (void)completeWithHTTPResponse:(NSHTTPURLResponse *)httpResponse httpBody:(nullable NSData *)httpBody NS_SWIFT_NAME(complete(httpResponse:httpBody:));
 
 /*! @abstract Call when authorization failed with an error.
  */
diff -ruN /tmp/92554-22398/AuthenticationServices.framework/Headers/AuthenticationServices.apinotes /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.apinotes
--- /tmp/92554-22398/AuthenticationServices.framework/Headers/AuthenticationServices.apinotes	2019-06-12 23:23:44.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.apinotes	2019-06-28 02:29:09.000000000 -0400
@@ -11,3 +11,6 @@
       - Selector: "replaceCredentialIdentitiesWithIdentities:completion:"
         MethodKind: Instance
         SwiftName: "replaceCredentialIdentities(with:completion:)"
+Globals:
+  - Name: ASAuthorizationAppleIDProviderCredentialRevokedNotification
+    SwiftName: ASAuthorizationAppleIDProvider.credentialRevokedNotification

```