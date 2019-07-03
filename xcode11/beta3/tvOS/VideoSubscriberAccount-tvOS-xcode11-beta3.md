# VideoSubscriberAccount.framework
https://github.com/xamarin/xamarin-macios/pull/6481

``` diff
diff -ruN /tmp/1499-6498/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h
--- /tmp/1499-6498/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h	2019-07-02 15:23:58.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h	2019-06-28 06:31:33.000000000 -0400
@@ -60,6 +60,10 @@
 @property (nonatomic, copy) NSArray<VSAccountProviderAuthenticationScheme> *supportedAuthenticationSchemes
 API_AVAILABLE(ios(10.2), tvos(10.1));
 
+/// A value that an account provider application may set to pass an existing authentication session.
+/// For use by TV Provider applications only.
+@property (nonatomic, copy, nullable) NSString *accountProviderAuthenticationToken API_AVAILABLE(ios(13.0), tvos(13.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/1499-6498/VideoSubscriberAccount.framework/Headers/VSAccountProviderResponse.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountProviderResponse.h
--- /tmp/1499-6498/VideoSubscriberAccount.framework/Headers/VSAccountProviderResponse.h	2019-07-02 15:23:58.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountProviderResponse.h	2019-06-28 06:31:33.000000000 -0400
@@ -18,6 +18,11 @@
 NS_SWIFT_NAME(saml)
 API_AVAILABLE(ios(10.2), tvos(10.1));
 
+/// The identifier for responses that use any authentication protocol.
+VS_EXTERN VSAccountProviderAuthenticationScheme const VSAccountProviderAuthenticationSchemeAPI
+NS_SWIFT_NAME(api)
+API_AVAILABLE(ios(13.0), tvos(13.0));
+
 /// A value object that encapsulates the response given by an account provider.
 VS_EXPORT API_AVAILABLE(ios(10.2), tvos(10.1))
 @interface VSAccountProviderResponse : NSObject
diff -ruN /tmp/1499-6498/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h
--- /tmp/1499-6498/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h	2019-07-02 15:23:58.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h	2019-06-28 06:31:33.000000000 -0400
@@ -40,8 +40,9 @@
     VSErrorCodeUnsupportedProvider = 1, // The system does not currently support the user's subscription provider.
     VSErrorCodeUserCancelled = 2, // The request was cancelled by the user.
     VSErrorCodeServiceTemporarilyUnavailable = 3, // The request failed, but a subsequent attempt might succeed.
-    VSErrorCodeProviderRejected = 4,// The user's subscription provider did not allow the request to proceed, e.g. because the subscription tier doesn't include the resource, or interactive reauthentication is required, but the request does not allow interruption.
-    VSErrorCodeInvalidVerificationToken = 5,// The request's verification token was rejected by the user's subscription provider.
+    VSErrorCodeProviderRejected = 4, // The user's subscription provider did not allow the request to proceed, e.g. because the subscription tier doesn't include the resource, or interactive reauthentication is required, but the request does not allow interruption.
+    VSErrorCodeInvalidVerificationToken = 5, // The request's verification token was rejected by the user's subscription provider.
+    VSErrorCodeRejected = 6 // For use by TV Provider applications only.
 }
 API_AVAILABLE(ios(10.0), tvos(10.0));
 

```