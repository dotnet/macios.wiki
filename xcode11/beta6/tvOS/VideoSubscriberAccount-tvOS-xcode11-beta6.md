#VideoSubscriberAccount.framework
https://github.com/xamarin/xamarin-macios/pull/6800

``` diff
diff -ruN /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountManager.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountManager.h
--- /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountManager.h	2019-08-19 19:27:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountManager.h	2019-08-06 21:06:30.000000000 -0400
@@ -32,18 +32,18 @@
     VSAccountAccessStatusDenied = 2, // The user has explicitly decided to not allow the app to access subscription information.
     VSAccountAccessStatusGranted = 3, // The user has currently decided to allow the app to access subscription information.
 }
-API_AVAILABLE(ios(10.0), tvos(10.0));
+API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 /// Options that may be provided when checking access status.
 typedef NSString * VSCheckAccessOption NS_STRING_ENUM
-API_AVAILABLE(ios(10.0), tvos(10.0));
+API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A boolean indicating whether the user may be prompted to grant access.
 VS_EXTERN VSCheckAccessOption const VSCheckAccessOptionPrompt
-API_AVAILABLE(ios(10.0), tvos(10.0));
+API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A VSAccountManager instance coordinates access to a subscriber's account.
-VS_EXPORT API_AVAILABLE(ios(10.0), tvos(10.0))
+VS_EXPORT API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst)
 @interface VSAccountManager : NSObject
 
 /// An object that can help the account manager by presenting and dismissing view controllers when needed, and deciding whether to allow authentication with the selected provider.
@@ -69,7 +69,7 @@
 
 
 /// A VSAccountManager instance coordinates access to a subscriber's account.
-API_AVAILABLE(ios(10.0), tvos(10.0))
+API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst)
 @protocol VSAccountManagerDelegate <NSObject>
 
 @required
diff -ruN /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountManagerResult.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountManagerResult.h
--- /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountManagerResult.h	2019-08-19 19:27:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountManagerResult.h	2019-08-06 21:06:27.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /// Represents an in-flight request to an account manger.
-VS_EXPORT API_AVAILABLE(ios(10.0), tvos(10.0))
+VS_EXPORT API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst)
 @interface VSAccountManagerResult : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountMetadata.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadata.h
--- /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountMetadata.h	2019-08-19 19:27:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadata.h	2019-08-06 21:06:27.000000000 -0400
@@ -16,7 +16,7 @@
 @class VSAccountProviderResponse;
 
 /// A collection of information about a subscriber's account.
-VS_EXPORT API_AVAILABLE(ios(10.0), tvos(10.0))
+VS_EXPORT API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst)
 @interface VSAccountMetadata : NSObject
 
 /// A value that uniquely identifies the account provider.
diff -ruN /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h
--- /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h	2019-08-19 19:27:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h	2019-08-06 21:06:27.000000000 -0400
@@ -17,7 +17,7 @@
 
 /// Specifies which information the app wants to obtain about the subscriber's account.
 /// You should only request the information you need to fulfill your contractual obligations.
-VS_EXPORT API_AVAILABLE(ios(10.0), tvos(10.0))
+VS_EXPORT API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst)
 @interface VSAccountMetadataRequest : NSObject
 
 /// Identifies who is making the request.
diff -ruN /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountProviderResponse.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountProviderResponse.h
--- /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSAccountProviderResponse.h	2019-08-19 19:27:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountProviderResponse.h	2019-08-06 21:06:27.000000000 -0400
@@ -16,15 +16,15 @@
 /// The authentication scheme for responses that use the SAML protocol.
 VS_EXTERN VSAccountProviderAuthenticationScheme const VSAccountProviderAuthenticationSchemeSAML
 NS_SWIFT_NAME(saml)
-API_AVAILABLE(ios(10.2), tvos(10.1));
+API_AVAILABLE(ios(10.2), tvos(10.1)) API_UNAVAILABLE(macCatalyst);
 
 /// The identifier for responses that use any authentication protocol.
 VS_EXTERN VSAccountProviderAuthenticationScheme const VSAccountProviderAuthenticationSchemeAPI
 NS_SWIFT_NAME(api)
-API_AVAILABLE(ios(13.0), tvos(13.0));
+API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A value object that encapsulates the response given by an account provider.
-VS_EXPORT API_AVAILABLE(ios(10.2), tvos(10.1))
+VS_EXPORT API_AVAILABLE(ios(10.2), tvos(10.1)) API_UNAVAILABLE(macCatalyst)
 @interface VSAccountProviderResponse : NSObject
 
 /// Identifies the protocol used in constructing this response.
diff -ruN /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSSubscription.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h
--- /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSSubscription.h	2019-08-19 19:27:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h	2019-08-06 21:06:27.000000000 -0400
@@ -22,19 +22,11 @@
     VSSubscriptionAccessLevelFreeWithAccount, /// The customer has access to content that is offered for free to users with a valid account.  This value corresponds content in your availability feed with the "account" offering type.
     VSSubscriptionAccessLevelPaid, /// The customer also has access to content that is offered as part of a paid subscription.  The value corresponds content in your availability feed with the "subscription" offering type.
 }
-#if TARGET_OS_IPHONE
-API_AVAILABLE(ios(11.0), tvos(11.0));
-#else
-;
-#endif // TARGET_OS_IPHONE
+API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A VSSubscription instance describes the extent to which a subscriber has
 /// access to content.
-#if TARGET_OS_IPHONE
-VS_EXPORT API_AVAILABLE(ios(11.0), tvos(11.0))
-#else
-VS_EXPORT
-#endif // #if TARGET_OS_IPHONE
+VS_EXPORT API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(macCatalyst)
 @interface VSSubscription : NSObject
 
 /// After this point in time, the subscription will be considered inactive.
@@ -69,12 +61,7 @@
 /// Identifies the billing group associated with the subscription.  May be used,
 /// for example, to restrict content availability based on the proximity of the
 /// billing address to a specific venue.
-@property (nonatomic, copy, nullable) NSString *billingIdentifier
-#if TARGET_OS_IPHONE
-API_AVAILABLE(ios(11.3), tvos(11.3));
-#else
-;
-#endif // TARGET_OS_IPHONE
+@property (nonatomic, copy, nullable) NSString *billingIdentifier API_AVAILABLE(ios(11.3), tvos(11.3));
 
 @end
 
diff -ruN /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSSubscriptionRegistrationCenter.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscriptionRegistrationCenter.h
--- /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VSSubscriptionRegistrationCenter.h	2019-08-19 19:27:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscriptionRegistrationCenter.h	2019-08-06 21:06:27.000000000 -0400
@@ -14,11 +14,7 @@
 @class VSSubscription;
 
 /// VSSubscriptionRegistrationCenter stores subscription information.
-#if TARGET_OS_IPHONE
-VS_EXPORT API_AVAILABLE(ios(11.0), tvos(11.0))
-#else
-VS_EXPORT
-#endif // #if TARGET_OS_IPHONE
+VS_EXPORT API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(macCatalyst)
 @interface VSSubscriptionRegistrationCenter : NSObject
 
 /// Use the default subscription registration center to tell the system about
diff -ruN /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h
--- /tmp/343-10916/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h	2019-08-19 19:27:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountErrors.h	2019-08-06 21:06:27.000000000 -0400
@@ -16,23 +16,23 @@
 
 /// The domain of all errors returned by VideoSubscriberAccount framework.
 VS_EXTERN NSErrorDomain const VSErrorDomain
-API_AVAILABLE(ios(10.0), tvos(10.0));
+API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A key that can be used to obtain the subscription provider's SAML response string from an error user info dictionary.
 VS_EXTERN NSString * const VSErrorInfoKeySAMLResponse
-API_AVAILABLE(ios(10.0), tvos(10.0));
+API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A key that can be used to obtain the subscription provider's SAML status code string from an error user info dictionary.
 VS_EXTERN NSString * const VSErrorInfoKeySAMLResponseStatus
-API_AVAILABLE(ios(10.0), tvos(10.0));
+API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 /// A key that can be used to obtain the account provider's response object from an error user info dictionary.
 VS_EXTERN NSString * const VSErrorInfoKeyAccountProviderResponse
-API_AVAILABLE(ios(10.2), tvos(10.1));
+API_AVAILABLE(ios(10.2), tvos(10.1)) API_UNAVAILABLE(macCatalyst);
 
 /// A key that can be used to obtain the identifier string of the user's unsupported subscription provider from an error user info dictionary.
 VS_EXTERN NSString * const VSErrorInfoKeyUnsupportedProviderIdentifier
-API_AVAILABLE(ios(10.3), tvos(10.3));
+API_AVAILABLE(ios(10.3), tvos(10.3)) API_UNAVAILABLE(macCatalyst);
 
 typedef NS_ENUM(NSInteger, VSErrorCode)
 {
@@ -44,6 +44,6 @@
     VSErrorCodeInvalidVerificationToken = 5, // The request's verification token was rejected by the user's subscription provider.
     VSErrorCodeRejected = 6 // For use by TV Provider applications only.
 }
-API_AVAILABLE(ios(10.0), tvos(10.0));
+API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(macCatalyst);
 
 NS_ASSUME_NONNULL_END

```