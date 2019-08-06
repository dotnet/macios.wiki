#AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/6718

``` diff
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDProvider.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDProvider.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDProvider.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDProvider.h	2019-07-25 17:53:08.000000000 -0400
@@ -21,6 +21,7 @@
     ASAuthorizationAppleIDProviderCredentialRevoked,
     ASAuthorizationAppleIDProviderCredentialAuthorized,
     ASAuthorizationAppleIDProviderCredentialNotFound,
+    ASAuthorizationAppleIDProviderCredentialTransferred,
 } NS_SWIFT_NAME(ASAuthorizationAppleIDProvider.CredentialState) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0), watchos(6.0));
 
 AS_EXTERN NSNotificationName const ASAuthorizationAppleIDProviderCredentialRevokedNotification API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0), watchos(6.0));
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASAuthorizationOpenIDRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationOpenIDRequest.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASAuthorizationOpenIDRequest.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationOpenIDRequest.h	2019-07-25 17:53:07.000000000 -0400
@@ -31,6 +31,11 @@
  */
 @property (nonatomic, copy, nullable) NSString *state;
 
+/*! @abstract Nonce to be passed to the identity provider.  This value can be verified with the identity token provided as a part of successful ASAuthorization response.
+ @note The nonce size may depend on the actual technology used and an error might be returned by the request execution.
+ */
+@property (nonatomic, copy, nullable) NSString *nonce;
+
 /*! @abstract Operation to be executed by the request. The ASAuthorizationOperationImplicit operation interpretation depends on the credential provider implementation.
  */
 @property (nonatomic, copy) ASAuthorizationOpenIDOperation requestedOperation;
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2019-07-25 17:56:58.000000000 -0400
@@ -10,11 +10,11 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * ASAuthorizationProviderAuthorizationOperation API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(uikitformac, watchos, tvos) NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * ASAuthorizationProviderAuthorizationOperation API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst, watchos, tvos) NS_TYPED_EXTENSIBLE_ENUM;
 
 @class ASAuthorizationProviderExtensionAuthorizationRequest;
 
-AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(uikitformac, watchos, tvos)
+AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst, watchos, tvos)
 @protocol ASAuthorizationProviderExtensionAuthorizationRequestHandler <NSObject>
 
 /*! @abstract Called to begin the authorization. It’s called on the main thread.
@@ -29,7 +29,7 @@
 
 @end
 
-AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(uikitformac, watchos, tvos)
+AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst, watchos, tvos)
 @interface ASAuthorizationProviderExtensionAuthorizationRequest : NSObject
 
 /*! @abstract Call when authorization was not handled.
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASAuthorizationSingleSignOnRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationSingleSignOnRequest.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASAuthorizationSingleSignOnRequest.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationSingleSignOnRequest.h	2019-07-25 17:56:59.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15), uikitformac(13.0)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15), macCatalyst(13.0)) API_UNAVAILABLE(tvos, watchos)
 @interface ASAuthorizationSingleSignOnRequest : ASAuthorizationOpenIDRequest
 
 /*! @abstract Parameters required by the specific Authorization Server which should be used by the selected Authorization Services extension for authorization.
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h	2019-07-25 17:40:16.000000000 -0400
@@ -13,7 +13,7 @@
 @class ASCredentialIdentityStoreState;
 @class ASPasswordCredentialIdentity;
 
-AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 NSErrorDomain const ASCredentialIdentityStoreErrorDomain;
 
 /*! @enum ASCredentialIdentityStoreErrorCode
@@ -25,9 +25,9 @@
     ASCredentialIdentityStoreErrorCodeInternalError = 0,
     ASCredentialIdentityStoreErrorCodeStoreDisabled = 1,
     ASCredentialIdentityStoreErrorCodeStoreBusy = 2,
-} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos);
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos);
 
-AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASCredentialIdentityStore : NSObject
 
 @property (class, nonatomic, readonly) ASCredentialIdentityStore *sharedStore;
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h	2019-07-25 17:56:58.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASCredentialIdentityStoreState : NSObject
 
 /*! @abstract Get the enabled state of the credential identity store.
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h	2019-07-25 17:56:58.000000000 -0400
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 NSErrorDomain const ASExtensionErrorDomain;
 
 typedef NS_ERROR_ENUM(ASExtensionErrorDomain, ASExtensionErrorCode) {
@@ -20,9 +20,9 @@
     ASExtensionErrorCodeUserCanceled = 1,
     ASExtensionErrorCodeUserInteractionRequired = 100,
     ASExtensionErrorCodeCredentialIdentityNotFound = 101,
-} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos);
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos);
 
-AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASCredentialProviderExtensionContext : NSExtensionContext
 
 /*! @abstract Complete the request by providing the user selected credential.
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h	2019-07-25 17:56:58.000000000 -0400
@@ -14,7 +14,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASCredentialProviderViewController : UIViewController
 
 @property (nonatomic, readonly, strong) ASCredentialProviderExtensionContext *extensionContext;
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h	2019-07-25 17:56:58.000000000 -0400
@@ -18,9 +18,9 @@
 typedef NS_ENUM(NSInteger, ASCredentialServiceIdentifierType) {
     ASCredentialServiceIdentifierTypeDomain,
     ASCredentialServiceIdentifierTypeURL,
-} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos) NS_SWIFT_NAME(ASCredentialServiceIdentifier.IdentifierType);
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos) NS_SWIFT_NAME(ASCredentialServiceIdentifier.IdentifierType);
 
-AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASCredentialServiceIdentifier : NSObject <NSCopying, NSSecureCoding>
 
 /*! @abstract Initializes an ASCredentialServiceIdentifier object.
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h	2019-07-25 17:56:59.000000000 -0400
@@ -16,7 +16,7 @@
  An ASPasswordCredentialIdentity is used to describe an identity that can use a service upon successful password based authentication.
  Use this class to save entries into ASCredentialIdentityStore.
  */
-AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASPasswordCredentialIdentity : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASWebAuthenticationSession.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSession.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASWebAuthenticationSession.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSession.h	2019-07-25 17:56:59.000000000 -0400
@@ -12,7 +12,7 @@
 
 @protocol ASWebAuthenticationPresentationContextProviding;
 
-AS_EXTERN API_AVAILABLE(ios(12.0), uikitformac(13.0), macos(10.15)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(13.0), macos(10.15)) API_UNAVAILABLE(tvos, watchos)
 NSErrorDomain const ASWebAuthenticationSessionErrorDomain;
 
 /*! @enum ASWebAuthenticationSessionErrorCode
@@ -29,7 +29,7 @@
     ASWebAuthenticationSessionErrorCodeCanceledLogin = 1,
     ASWebAuthenticationSessionErrorCodePresentationContextNotProvided API_AVAILABLE(ios(13.0), macos(10.15)) = 2,
     ASWebAuthenticationSessionErrorCodePresentationContextInvalid API_AVAILABLE(ios(13.0), macos(10.15)) = 3,
-} API_AVAILABLE(ios(12.0), uikitformac(13.0), macos(10.15)) API_UNAVAILABLE(tvos, watchos);
+} API_AVAILABLE(ios(12.0), macCatalyst(13.0), macos(10.15)) API_UNAVAILABLE(tvos, watchos);
 
 typedef void (^ASWebAuthenticationSessionCompletionHandler)(NSURL *_Nullable callbackURL, NSError *_Nullable error) NS_SWIFT_NAME(ASWebAuthenticationSession.CompletionHandler);
 
@@ -56,7 +56,7 @@
  The app can cancel the session by calling -[ASWebAuthenticationSession cancel]. This will also dismiss the view controller that
  is showing the web service's login page.
  */
-AS_EXTERN API_AVAILABLE(ios(12.0), uikitformac(13.0), macos(10.15)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(13.0), macos(10.15)) API_UNAVAILABLE(tvos, watchos)
 @interface ASWebAuthenticationSession : NSObject
 
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionRequest.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionRequest.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionRequest.h	2019-07-25 17:56:58.000000000 -0400
@@ -11,14 +11,14 @@
 
 @class ASWebAuthenticationSessionRequest;
 
-AS_EXTERN API_AVAILABLE(uikitformac(13.0), macos(10.15)) API_UNAVAILABLE(ios, tvos)
+AS_EXTERN API_AVAILABLE(macCatalyst(13.0), macos(10.15)) API_UNAVAILABLE(ios, tvos)
 @protocol ASWebAuthenticationSessionRequestDelegate <NSObject>
 @optional
 - (void)authenticationSessionRequest:(ASWebAuthenticationSessionRequest *)authenticationSessionRequest didCompleteWithCallbackURL:(NSURL *)callbackURL;
 - (void)authenticationSessionRequest:(ASWebAuthenticationSessionRequest *)authenticationSessionRequest didCancelWithError:(NSError *)error;
 @end
 
-AS_EXTERN API_AVAILABLE(uikitformac(13.0), macos(10.15)) API_UNAVAILABLE(ios, tvos)
+AS_EXTERN API_AVAILABLE(macCatalyst(13.0), macos(10.15)) API_UNAVAILABLE(ios, tvos)
 @interface ASWebAuthenticationSessionRequest : NSObject <NSSecureCoding, NSCopying>
 
 @property (readonly, nonatomic) NSUUID *UUID;
diff -ruN /tmp/22092-5719/AuthenticationServices.framework/Headers/AuthenticationServices.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h
--- /tmp/22092-5719/AuthenticationServices.framework/Headers/AuthenticationServices.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h	2019-07-25 17:56:59.000000000 -0400
@@ -34,7 +34,7 @@
 #import <AuthenticationServices/ASAuthorizationSingleSignOnRequest.h>
 #import <AuthenticationServices/ASAuthorizationProviderExtensionAuthorizationRequest.h>
 
-#if TARGET_OS_IOS && !(defined(TARGET_OS_UIKITFORMAC) && TARGET_OS_UIKITFORMAC)
+#if TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST)
 #import <AuthenticationServices/ASCredentialProviderViewController.h>
 #endif
 

```