#AuthenticationServices.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,53 +0,0 @@
-//
-//  ASAccountAuthenticationModificationController.h
-//  AuthenticationServices Framework
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <AuthenticationServices/ASFoundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class ASAccountAuthenticationModificationController;
-@class ASAccountAuthenticationModificationRequest;
-
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
-@protocol ASAccountAuthenticationModificationControllerDelegate <NSObject>
-
-@optional
-- (void)accountAuthenticationModificationController:(ASAccountAuthenticationModificationController *)controller didSuccessfullyCompleteRequest:(ASAccountAuthenticationModificationRequest *)request withUserInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(accountAuthenticationModificationController(_:didSuccessfullyComplete:userInfo:));
-- (void)accountAuthenticationModificationController:(ASAccountAuthenticationModificationController *)controller didFailRequest:(ASAccountAuthenticationModificationRequest *)request withError:(NSError *)error NS_SWIFT_NAME(accountAuthenticationModificationController(_:didFail:error:));
-
-@end
-
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
-@protocol ASAccountAuthenticationModificationControllerPresentationContextProviding <NSObject>
-@required
-
-#if !TARGET_OS_WATCH
-/*! @abstract Return a view anchor that is most appropriate for authorization UI to be presented over.
- */
-- (ASPresentationAnchor)presentationAnchorForAccountAuthenticationModificationController:(ASAccountAuthenticationModificationController *)controller;
-#endif
-
-@end
-
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
-@interface ASAccountAuthenticationModificationController : NSObject
-
-/*! @abstract This delegate will be notified upon completion of the upgrade to report success or failure.
-*/
-@property (nonatomic, weak, nullable) id <ASAccountAuthenticationModificationControllerDelegate> delegate;
-
-/*! @abstract This will be used to provide a presentation context to display authorization UI.
-*/
-@property (nonatomic, weak, nullable) id <ASAccountAuthenticationModificationControllerPresentationContextProviding> presentationContextProvider;
-
-/*! @abstract Perform an upgrade request, one at a time. Any requests initiated with a request already in progress will fail immediately.
-*/
-- (void)performRequest:(ASAccountAuthenticationModificationRequest *)request;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,50 +0,0 @@
-//
-//  ASAccountAuthenticationModificationExtensionContext.h
-//  AuthenticationServices Framework
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <AuthenticationServices/ASExtensionErrors.h>
-#import <AuthenticationServices/ASFoundation.h>
-#import <Foundation/Foundation.h>
-
-@class ASAuthorizationAppleIDCredential;
-@class ASPasswordCredential;
-
-NS_ASSUME_NONNULL_BEGIN
-
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ASAccountAuthenticationModificationExtensionContext : NSExtensionContext
-
-/*! @abstract Retrieves a Sign in with Apple credential from the system.
- @param state Can be specified to enhance security. State is returned in the ASAuthorizationAppleIDCredential.
- @param nonce Can be specified to enhance security. The returned identityToken on the ASAuthorizationAppleIDCredential can be exchanged with the server for the nonce.
- @discussion Calling this method will cause the system Sign in with Apple upgrade sheet
- to appear. If extension UI is showing when this method is called, the extension UI will be
- dismissed before the sheet is presented.
-*/
-- (void)getSignInWithAppleUpgradeAuthorizationWithState:(nullable NSString *)state nonce:(nullable NSString *)nonce completionHandler:(void(^)(ASAuthorizationAppleIDCredential * _Nullable authorization, NSError * _Nullable error))completionHandler NS_SWIFT_NAME(getSignInWithAppleUpgradeAuthorization(state:nonce:completionHandler:));
-
-/*! @abstract Confirms successful completion of a Sign in with Apple upgrade.
- @param userInfo For upgrades invoked within the extension's containing app, any
- information the extension wants to pass back to the app.
- @discussion Once a Sign in with Apple upgrade is completed, the system will delete
- the password-based credential from the Keychain, if it is saved there.
-*/
-- (void)completeUpgradeToSignInWithAppleWithUserInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(completeUpgradeToSignInWithApple(userInfo:));
-
-/*! @abstract Confirms successful completion of a strong password upgrade.
- @param updatedCredential contains the account username and new password.
- @param userInfo For upgrades invoked within the extension's containing app, any
- information the extension wants to pass back to the app.
-*/
-- (void)completeChangePasswordRequestWithUpdatedCredential:(ASPasswordCredential *)updatedCredential userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(completeChangePasswordRequest(updatedCredential:userInfo:));
-
-/*! @abstract Used to either ask for user interaction in a request or to fail a request.
-*/
-- (void)cancelRequestWithError:(NSError *)error;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,34 +0,0 @@
-//
-//  ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h
-//  AuthenticationServices Framework
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <AuthenticationServices/ASAccountAuthenticationModificationRequest.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class ASCredentialServiceIdentifier;
-
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
-@interface ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest : ASAccountAuthenticationModificationRequest
-
-/*! @abstract Creates a request for a Sign in with Apple upgrade invoked within the extension's containing app.
- @param user The username for the account to upgrade.
- @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
- @param userInfo A dictionary the app can use to pass information to the extension, most likely to help with authorizing the upgrade.
- @discussion In this flow, when the extension is invoked from within the containing app, the extension
- will receive an empty password for the credential to upgrade. It should check that it is authorized to perform
- the upgrade. The authorization check should ideally be done with information in userInfo, but may involve
- communicating with a backend server or using a shared data container between the app and extension.
-*/
-- (instancetype)initWithUser:(NSString *)user serviceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier userInfo:(nullable NSDictionary *)userInfo;
-
-@property (nonatomic, readonly) NSString *user;
-@property (nonatomic, readonly) ASCredentialServiceIdentifier *serviceIdentifier;
-@property (nonatomic, nullable, readonly) NSDictionary *userInfo;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationRequest.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,16 +0,0 @@
-//
-//  ASAccountAuthenticationModificationRequest.h
-//  AuthenticationServices Framework
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <AuthenticationServices/ASFoundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
-@interface ASAccountAuthenticationModificationRequest : NSObject
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h	2020-08-13 13:18:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,34 +0,0 @@
-//
-//  ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h
-//  AuthenticationServices Framework
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <AuthenticationServices/ASAccountAuthenticationModificationRequest.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class ASCredentialServiceIdentifier;
-
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
-@interface ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest : ASAccountAuthenticationModificationRequest
-
-/*! @abstract Creates a request for a strong password upgrade invoked within the extension's containing app.
- @param user The username for the account to upgrade.
- @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
- @param userInfo A dictionary the app can use to pass information to the extension, most likely to help with authorizing the upgrade.
- @discussion In this flow, when the extension is invoked from within the containing app, the extension
- will receive an empty password for the credential to upgrade. It should check that it is authorized to perform
- the upgrade. The authorization check should ideally be done with information in userInfo, but may involve
- communicating with a backend server or using a shared data container between the app and extension.
-*/
-- (instancetype)initWithUser:(NSString *)user serviceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier userInfo:(nullable NSDictionary *)userInfo;
-
-@property (nonatomic, readonly) NSString *user;
-@property (nonatomic, readonly) ASCredentialServiceIdentifier *serviceIdentifier;
-@property (nonatomic, nullable, readonly) NSDictionary *userInfo;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,92 +0,0 @@
-//
-//  ASAccountAuthenticationModificationViewController.h
-//  AuthenticationServices Framework
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <AuthenticationServices/ASAccountAuthenticationModificationExtensionContext.h>
-#import <AuthenticationServices/ASCredentialServiceIdentifier.h>
-#import <AuthenticationServices/ASFoundation.h>
-#import <AuthenticationServices/ASPasswordCredential.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ASAccountAuthenticationModificationViewController : ASViewController
-
-@property (nonatomic, readonly, strong) ASAccountAuthenticationModificationExtensionContext *extensionContext;
-
-/*! @abstract This method will be called when a user initiates a Sign in with Apple upgrade request.
- @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
- @param existingCredential The current password-based credential of the account for the upgrade.
- @param userInfo For upgrades invoked within the extension's containing app, any
- information the app wants to pass to the extension, most likely to help authorize the upgrade.
- @discussion This method will be called to begin a Sign in with Apple upgrade request and will not
- present any extension UI. If extension UI needs to be shown, this initial request should be canceled
- with the ASExtensionErrorCodeUserCanceled error code. The existingCredential parameter will have
- an empty password for in-app upgrades. The extension should check if a user is already logged in by
- checking a data container shared with its containing app.
-*/
-- (void)convertAccountToSignInWithAppleWithoutUserInteractionForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(convertAccountToSignInWithAppleWithoutUserInteraction(for:existingCredential:userInfo:));
-
-/*! @abstract This method will be called when a Sign in with Apple upgrade request requires user interaction.
- @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
- @param existingCredential The current password-based credential of the account for the upgrade.
- @param userInfo For upgrades invoked within the extension's containing app, any
- information the app wants to pass to the extension, most likely to help authorize the upgrade.
- @discussion This method will be called when the initial request is canceled with the
- ASExtensionErrorCodeUserCanceled error code. The implementation of this method should do any
- work necessary to prepare to present the extension UI. Once it finishes, the system will present the
- extension UI. The existingCredential parameter will have an empty password for in-app upgrades. The
- extension should check if a user is already logged in by checking state in a data container shared
- with its containing app.
-*/
-- (void)prepareInterfaceToConvertAccountToSignInWithAppleForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(prepareInterfaceToConvertAccountToSignInWithApple(for:existingCredential:userInfo:));
-
-/*! @abstract This method will be called when a user initiates a strong password upgrade request.
- @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
- @param existingCredential The current password-based credential of the account for the upgrade.
- @param newPassword A strong password generated by the system to be used for the upgrade.
- @param userInfo For upgrades invoked within the extension's containing app, any
- information the app wants to pass to the extension, most likely to help authorize the upgrade.
- @discussion Password rules for generating the newPassword parameter can be specified
- with the ASAccountAuthenticationModificationSupportsUpgradeToSignInWithApple key in the
- extension's Info.plist. This method will be called to begin a strong password upgrade request and
- will not present any extension UI. If extension UI needs to be shown, this initial request should be
- canceled with the ASExtensionErrorCodeUserCanceled error code. The existingCredential parameter
- will have an empty password for in-app upgrades. The extension should check if a user is already
- logged in by checking a data container shared with its containing app.
-*/
-- (void)changePasswordWithoutUserInteractionForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential newPassword:(NSString *)newPassword userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(changePasswordWithoutUserInteraction(for:existingCredential:newPassword:userInfo:));
-
-/*! @abstract This method will be called when a strong password upgrade request requires user interaction.
- @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
- @param existingCredential The current password-based credential of the account for the upgrade.
- @param newPassword A strong password generated by the system to be used for the upgrade.
- @param userInfo For upgrades invoked within the extension's containing app, any
- information the app wants to pass to the extension, most likely to help authorize the upgrade.
- @discussion This method will be called when the initial request is canceled with the
- ASExtensionErrorCodeUserCanceled error code. The implementation of this method should do
- any work necessary to prepare to present the extension UI. Once it finishes, the system will present
- the extension UI. Password rules for generating the newPassword parameter can be specified
- with the ASAccountAuthenticationModificationSupportsUpgradeToSignInWithApple key in the
- extension's Info.plist. The existingCredential parameter will have an empty password for in-app upgrades.
- The extension should check if a user is already logged in by checking state in a data container shared
- with its containing app.
-*/
-- (void)prepareInterfaceToChangePasswordForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential newPassword:(NSString *)newPassword userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(prepareInterfaceToChangePassword(for:existingCredential:newPassword:userInfo:));
-
-/*! @abstract This method will be called when the user taps the system-provided "Cancel" button shown above extension UI.
- @discussion Extension UI will be dismissed as soon as this method is called. The default
- implementation simply cancels the request with the ASExtensionErrorCodeUserCanceled error code.
- Override this method to do any cleanup work before the request is canceled. The implementation of this
- method should still cancel the request with the ASExtensionErrorCodeUserCanceled error code once the
- cleanup work is completed. If the request is not canceled in 10 seconds, the system will cancel the request.
-*/
-- (void)cancelRequest;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h	2020-08-13 13:18:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h	2020-08-10 13:41:18.000000000 -0400
@@ -11,7 +11,7 @@
 
 /*! @enum ASUserDetectionStatus
  @constant ASUserDetectionStatusUnsupported Not supported on current platform, ignore the value
- @constant ASUserDetectionStatusUnknown We could not determine the value.  New users in the ecosystem will get this value as well, so you should not block these users, but instead treat them as any new user through standard email sign up flows
+ @constant ASUserDetectionStatusUnknown We could not determine the value.  New users in the ecosystem will get this value as well, so you should not blacklist but instead treat these users as any new user through standard email sign up flows
  @constant ASUserDetectionStatusLikelyReal A hint that we have high confidence that the user is real.
  */
 typedef NS_ENUM(NSInteger, ASUserDetectionStatus) {
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2020-08-21 13:21:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2020-08-10 13:41:17.000000000 -0400
@@ -10,15 +10,11 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * ASAuthorizationProviderAuthorizationOperation API_AVAILABLE(ios(13.0), macCatalyst(14.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos) NS_TYPED_EXTENSIBLE_ENUM;
-
-/*! @abstract Operation which is invoked when the extension configuration is removed from the system.
-*/
-AS_EXTERN ASAuthorizationProviderAuthorizationOperation const ASAuthorizationProviderAuthorizationOperationConfigurationRemoved API_AVAILABLE(ios(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
+typedef NSString * ASAuthorizationProviderAuthorizationOperation API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst, watchos, tvos) NS_TYPED_EXTENSIBLE_ENUM;
 
 @class ASAuthorizationProviderExtensionAuthorizationRequest;
 
-AS_EXTERN API_AVAILABLE(ios(13.0), macCatalyst(14.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos)
+AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst, watchos, tvos)
 @protocol ASAuthorizationProviderExtensionAuthorizationRequestHandler <NSObject>
 
 /*! @abstract Called to begin the authorization. It’s called on the main thread.
@@ -33,7 +29,7 @@
 
 @end
 
-AS_EXTERN API_AVAILABLE(ios(13.0), macCatalyst(14.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos)
+AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst, watchos, tvos)
 @interface ASAuthorizationProviderExtensionAuthorizationRequest : NSObject
 
 /*! @abstract Call when authorization was not handled.
@@ -96,18 +92,6 @@
  */
 @property (nonatomic, readonly) NSDictionary *authorizationOptions;
 
-/*! @abstract Indicates whether the calling application is managed.
- */
-@property (nonatomic, readonly, getter=isCallerManaged) BOOL callerManaged API_AVAILABLE(ios(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
-
-/*! @abstract Team identifier of the calling application.
- */
-@property (nonatomic, readonly) NSString *callerTeamIdentifier API_AVAILABLE(ios(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
-
-/*! @abstract Localized display name of the calling application.
- */
-@property (nonatomic, readonly) NSString *localizedCallerDisplayName API_AVAILABLE(ios(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h	2020-08-21 13:21:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h	2020-08-10 13:41:17.000000000 -0400
@@ -13,7 +13,7 @@
 @class ASCredentialIdentityStoreState;
 @class ASPasswordCredentialIdentity;
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 NSErrorDomain const ASCredentialIdentityStoreErrorDomain;
 
 /*! @enum ASCredentialIdentityStoreErrorCode
@@ -25,9 +25,9 @@
     ASCredentialIdentityStoreErrorCodeInternalError = 0,
     ASCredentialIdentityStoreErrorCodeStoreDisabled = 1,
     ASCredentialIdentityStoreErrorCodeStoreBusy = 2,
-} API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos);
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos);
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASCredentialIdentityStore : NSObject
 
 @property (class, nonatomic, readonly) ASCredentialIdentityStore *sharedStore;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h	2020-08-10 13:41:18.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASCredentialIdentityStoreState : NSObject
 
 /*! @abstract Get the enabled state of the credential identity store.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h	2020-08-10 13:41:17.000000000 -0400
@@ -13,7 +13,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASCredentialProviderExtensionContext : NSExtensionContext
 
 /*! @abstract Complete the request by providing the user selected credential.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h	2020-08-21 13:05:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,70 +0,0 @@
-//
-//  ASCredentialProviderViewController.h
-//  AuthenticationServices Framework
-//
-//  Copyright © 2018 Apple Inc. All rights reserved.
-//
-
-#import <AuthenticationServices/ASCredentialProviderExtensionContext.h>
-#import <AuthenticationServices/ASCredentialServiceIdentifier.h>
-#import <AuthenticationServices/ASFoundation.h>
-#import <AuthenticationServices/ASPasswordCredentialIdentity.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
-@interface ASCredentialProviderViewController : ASViewController
-
-@property (nonatomic, readonly, strong) ASCredentialProviderExtensionContext *extensionContext;
-
-/*! @abstract Prepare the view controller to show a list of credentials.
- @param serviceIdentifiers the array of service identifiers.
- @discussion This method is called by the system to prepare the extension's view controller to present the list of credentials.
- A service identifier array is passed which can be used to filter or prioritize the credentials that closely match each service.
- The service identifier array could have zero or more items. If there are more than one item in the array, items with lower indexes
- represent more specific identifiers for which a credential is being requested. For example, the array could contain identifiers
- [m.example.com, example.com] with the first item representing the more specifc service that requires a credential.
- If the array of service identifiers is empty, it is expected that the credential list should still show credentials that the user can pick from.
- */
-- (void)prepareCredentialListForServiceIdentifiers:(NSArray<ASCredentialServiceIdentifier *> *)serviceIdentifiers;
-
-/*! @abstract Attempt to provide the user-requested credential without any user interaction.
- @param credentialIdentity the credential identity for which a credential should be provided.
- @discussion After the user selects a credential identity, the system may ask your extension to provide the credential without showing any
- user interface if possible to enhance the user experience. If your extension can accomplish this (for example, the user’s passwords database is
- still unlocked from a recent interaction), call -[ASCredentialProviderExtensionContext completeRequestWithSelectedCredential:completionHandler:]
- to provide the credential.
- If an error occurs, call -[ASCredentialProviderExtensionContext cancelRequestWithError:] and pass an error with domain
- ASExtensionErrorDomain and an appropriate error code from ASExtensionErrorCode.  For example, if your extension requires user interaction
- because the passwords database needs to be unlocked, pass an error with code ASExtensionErrorCodeUserInteractionRequired.
- @note When this method is called, your extension's view controller is not present on the screen. Do not attempt or expect to show any user
- interface in this method.
- */
-- (void)provideCredentialWithoutUserInteractionForIdentity:(ASPasswordCredentialIdentity *)credentialIdentity;
-
-/*! @abstract Prepare the view controller to show user interface for providing the user-requested credential.
- @param credentialIdentity the credential identity for which a credential should be provided.
- @discussion The system calls this method when your extension cannot provide the requested credential without user interaction.
- Set up the view controller for any user interaction required to provide the requested credential only. The user interaction should
- be limited in nature to operations required for providing the requested credential. An example is showing an authentication UI to
- unlock the user's passwords database.
- Call -[ASCredentialProviderExtensionContext completeRequestWithSelectedCredential:completionHandler:] to provide the credential.
- If an error occurs, call -[ASCredentialProviderExtensionContext cancelRequestWithError:] and pass an error with domain
- ASExtensionErrorDomain and an appropriate error code from ASExtensionErrorCode. For example, if the credential identity cannot
- be found in the database, pass an error with code ASExtensionErrorCodeCredentialIdentityNotFound.
- */
-- (void)prepareInterfaceToProvideCredentialForIdentity:(ASPasswordCredentialIdentity *)credentialIdentity;
-
-/*! @abstract Prepare the view controller to show user interface when the user enables your extension.
- @discussion The system calls this method after your extension is enabled by the user in Settings. You can
- use this method to give the user a chance to configure the extension or to provide credential identities
- to the system. After the configuration is done, call -[ASCredentialProviderExtensionContext completeExtensionConfigurationRequest].
- @note This method only gets called if your extension supports this functionality by specifying
- "ASCredentialProviderExtensionShowsConfigurationUI": YES in its extension attributes.
- */
-- (void)prepareInterfaceForExtensionConfiguration;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h	2020-08-10 13:41:17.000000000 -0400
@@ -18,9 +18,9 @@
 typedef NS_ENUM(NSInteger, ASCredentialServiceIdentifierType) {
     ASCredentialServiceIdentifierTypeDomain,
     ASCredentialServiceIdentifierTypeURL,
-} API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos) NS_SWIFT_NAME(ASCredentialServiceIdentifier.IdentifierType);
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos) NS_SWIFT_NAME(ASCredentialServiceIdentifier.IdentifierType);
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASCredentialServiceIdentifier : NSObject <NSCopying, NSSecureCoding>
 
 /*! @abstract Initializes an ASCredentialServiceIdentifier object.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h	2020-08-10 13:41:18.000000000 -0400
@@ -8,7 +8,7 @@
 #import <AuthenticationServices/ASFoundation.h>
 #import <Foundation/Foundation.h>
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 NSErrorDomain const ASExtensionErrorDomain;
 
 typedef NS_ERROR_ENUM(ASExtensionErrorDomain, ASExtensionErrorCode) {
@@ -16,8 +16,4 @@
     ASExtensionErrorCodeUserCanceled = 1,
     ASExtensionErrorCodeUserInteractionRequired = 100,
     ASExtensionErrorCodeCredentialIdentityNotFound = 101,
-} API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos);
-
-/*! @abstract A key that specifies an error string to be shown to the user when an extension request fails.
-*/
-AS_EXTERN NSErrorUserInfoKey const ASExtensionLocalizedFailureReasonErrorKey API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos);
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos);
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASFoundation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASFoundation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASFoundation.h	2020-08-13 09:32:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASFoundation.h	2020-06-24 02:22:18.000000000 -0400
@@ -16,11 +16,7 @@
 #if __has_include(<UIKit/UIWindow.h>)
 typedef UIWindow * ASPresentationAnchor;
 #endif
-#if __has_include(<UIKit/UIViewController.h>)
-typedef UIViewController ASViewController;
-#endif
 #elif __has_include(<AppKit/AppKit.h>)
 #import <AppKit/AppKit.h>
 typedef NSWindow * ASPresentationAnchor;
-typedef NSViewController ASViewController;
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h	2020-08-13 13:18:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h	2020-08-10 13:41:18.000000000 -0400
@@ -16,7 +16,7 @@
  An ASPasswordCredentialIdentity is used to describe an identity that can use a service upon successful password based authentication.
  Use this class to save entries into ASCredentialIdentityStore.
  */
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface ASPasswordCredentialIdentity : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h	2020-08-13 13:18:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h	2020-08-10 13:41:18.000000000 -0400
@@ -5,7 +5,8 @@
 //  Copyright © 2019 Apple Inc. All rights reserved.
 //
 
-#import <AuthenticationServices/ASWebAuthenticationSessionWebBrowserSessionHandling.h>
+#import "ASWebAuthenticationSessionWebBrowserSessionHandling.h"
+#import "ASFoundation.h"
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h	2020-08-13 09:32:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h	2020-08-10 13:41:18.000000000 -0400
@@ -36,14 +36,10 @@
 
 #import <AuthenticationServices/ASExtensionErrors.h>
 
-#if !TARGET_OS_WATCH
+#if TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST)
 #import <AuthenticationServices/ASCredentialProviderViewController.h>
+#endif
 
-#import <AuthenticationServices/ASAccountAuthenticationModificationController.h>
-#import <AuthenticationServices/ASAccountAuthenticationModificationExtensionContext.h>
-#import <AuthenticationServices/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h>
-#import <AuthenticationServices/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h>
-#import <AuthenticationServices/ASAccountAuthenticationModificationViewController.h>
-
+#if !TARGET_OS_WATCH
 #import <AuthenticationServices/ASAuthorizationAppleIDButton.h>
-#endif // !TARGET_OS_WATCH
+#endif

```