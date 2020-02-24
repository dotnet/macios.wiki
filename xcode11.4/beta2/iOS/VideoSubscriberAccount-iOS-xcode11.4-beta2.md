#VideoSubscriberAccount.framework
https://github.com/xamarin/xamarin-macios/pull/7964

``` diff
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h	2020-02-03 05:20:30.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h	2020-02-13 14:30:51.000000000 -0500
@@ -19,19 +19,19 @@
 API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A key that can be used to obtain the subscription provider's SAML response string from an error user info dictionary.
-VS_EXTERN NSString * const VSErrorInfoKeySAMLResponse
+VS_EXTERN NSErrorUserInfoKey const VSErrorInfoKeySAMLResponse
 API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A key that can be used to obtain the subscription provider's SAML status code string from an error user info dictionary.
-VS_EXTERN NSString * const VSErrorInfoKeySAMLResponseStatus
+VS_EXTERN NSErrorUserInfoKey const VSErrorInfoKeySAMLResponseStatus
 API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A key that can be used to obtain the account provider's response object from an error user info dictionary.
-VS_EXTERN NSString * const VSErrorInfoKeyAccountProviderResponse
+VS_EXTERN NSErrorUserInfoKey const VSErrorInfoKeyAccountProviderResponse
 API_AVAILABLE(ios(10.2), tvos(10.1)) API_UNAVAILABLE(macCatalyst);
 
 /// A key that can be used to obtain the identifier string of the user's unsupported subscription provider from an error user info dictionary.
-VS_EXTERN NSString * const VSErrorInfoKeyUnsupportedProviderIdentifier
+VS_EXTERN NSErrorUserInfoKey const VSErrorInfoKeyUnsupportedProviderIdentifier
 API_AVAILABLE(ios(10.3), tvos(10.3)) API_UNAVAILABLE(macCatalyst);
 
 typedef NS_ENUM(NSInteger, VSErrorCode)
@@ -42,7 +42,8 @@
     VSErrorCodeServiceTemporarilyUnavailable = 3, // The request failed, but a subsequent attempt might succeed.
     VSErrorCodeProviderRejected = 4, // The user's subscription provider did not allow the request to proceed, e.g. because the subscription tier doesn't include the resource, or interactive reauthentication is required, but the request does not allow interruption.
     VSErrorCodeInvalidVerificationToken = 5, // The request's verification token was rejected by the user's subscription provider.
-    VSErrorCodeRejected = 6 // For use by TV Provider applications only.
+    VSErrorCodeRejected = 6, // For use by TV Provider applications only.
+    VSErrorCodeUnsupported = 7 // The TV Provider feature is not supported in the device's current region.
 }
 API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 

```