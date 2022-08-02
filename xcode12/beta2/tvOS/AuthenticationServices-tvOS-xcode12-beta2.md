# AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/9099

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h	2020-06-18 10:47:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h	2020-07-01 15:09:03.000000000 -0400
@@ -36,10 +36,16 @@
 AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos)
 @interface ASAccountAuthenticationModificationController : NSObject
 
+/*! @abstract This delegate will be notified upon completion of the upgrade to report success or failure.
+*/
 @property (nonatomic, weak, nullable) id <ASAccountAuthenticationModificationControllerDelegate> delegate;
 
+/*! @abstract This will be used to provide a presentation context to display authorization UI.
+*/
 @property (nonatomic, weak, nullable) id <ASAccountAuthenticationModificationControllerPresentationContextProviding> presentationContextProvider;
 
+/*! @abstract Perform an upgrade request, one at a time. Any requests initiated with a request already in progress will fail immediately.
+*/
 - (void)performRequest:(ASAccountAuthenticationModificationRequest *)request;
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h	2020-06-18 10:47:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h	2020-07-01 15:09:03.000000000 -0400
@@ -17,9 +17,32 @@
 AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macCatalyst, macos, watchos, tvos)
 @interface ASAccountAuthenticationModificationExtensionContext : NSExtensionContext
 
+/*! @abstract Retrieves a Sign in with Apple credential from the system.
+ @param state Can be specified to enhance security. State is returned in the ASAuthorizationAppleIDCredential.
+ @param nonce Can be specified to enhance security. The returned identityToken on the ASAuthorizationAppleIDCredential can be exchanged with the server for the nonce.
+ @discussion Calling this method will cause the system Sign in with Apple upgrade sheet
+ to appear. If extension UI is showing when this method is called, the extension UI will be
+ dismissed before the sheet is presented.
+*/
 - (void)getSignInWithAppleUpgradeAuthorizationWithState:(nullable NSString *)state nonce:(nullable NSString *)nonce completionHandler:(void(^)(ASAuthorizationAppleIDCredential * _Nullable authorization, NSError * _Nullable error))completionHandler NS_SWIFT_NAME(getSignInWithAppleUpgradeAuthorization(state:nonce:completionHandler:));
+
+/*! @abstract Confirms successful completion of a Sign in with Apple upgrade.
+ @param userInfo For upgrades invoked within the extension's containing app, any
+ information the extension wants to pass back to the app.
+ @discussion Once a Sign in with Apple upgrade is completed, the system will delete
+ the password-based credential from the Keychain, if it is saved there.
+*/
 - (void)completeUpgradeToSignInWithAppleWithUserInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(completeUpgradeToSignInWithApple(userInfo:));
+
+/*! @abstract Confirms successful completion of a strong password upgrade.
+ @param updatedCredential contains the account username and new password.
+ @param userInfo For upgrades invoked within the extension's containing app, any
+ information the extension wants to pass back to the app.
+*/
 - (void)completeChangePasswordRequestWithUpdatedCredential:(ASPasswordCredential *)updatedCredential userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(completeChangePasswordRequest(updatedCredential:userInfo:));
+
+/*! @abstract Used to either ask for user interaction in a request or to fail a request.
+*/
 - (void)cancelRequestWithError:(NSError *)error;
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h	2020-06-18 10:47:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h	2020-07-01 15:09:03.000000000 -0400
@@ -14,10 +14,20 @@
 AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos)
 @interface ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest : ASAccountAuthenticationModificationRequest
 
-- (instancetype)initWithUser:(NSString *)user serviceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier;
+/*! @abstract Creates a request for a Sign in with Apple upgrade invoked within the extension's containing app.
+ @param user The username for the account to upgrade.
+ @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
+ @param userInfo A dictionary the app can use to pass information to the extension, most likely to help with authorizing the upgrade.
+ @discussion In this flow, when the extension is invoked from within the containing app, the extension
+ will receive an empty password for the credential to upgrade. It should check that it is authorized to perform
+ the upgrade. The authorization check should ideally be done with information in userInfo, but may involve
+ communicating with a backend server or using a shared data container between the app and extension.
+*/
+- (instancetype)initWithUser:(NSString *)user serviceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier userInfo:(nullable NSDictionary *)userInfo;
 
 @property (nonatomic, readonly) NSString *user;
 @property (nonatomic, readonly) ASCredentialServiceIdentifier *serviceIdentifier;
+@property (nonatomic, nullable, readonly) NSDictionary *userInfo;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h	2020-06-18 10:47:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h	2020-07-01 15:09:04.000000000 -0400
@@ -14,10 +14,20 @@
 AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos)
 @interface ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest : ASAccountAuthenticationModificationRequest
 
-- (instancetype)initWithUser:(NSString *)user serviceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier;
+/*! @abstract Creates a request for a strong password upgrade invoked within the extension's containing app.
+ @param user The username for the account to upgrade.
+ @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
+ @param userInfo A dictionary the app can use to pass information to the extension, most likely to help with authorizing the upgrade.
+ @discussion In this flow, when the extension is invoked from within the containing app, the extension
+ will receive an empty password for the credential to upgrade. It should check that it is authorized to perform
+ the upgrade. The authorization check should ideally be done with information in userInfo, but may involve
+ communicating with a backend server or using a shared data container between the app and extension.
+*/
+- (instancetype)initWithUser:(NSString *)user serviceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier userInfo:(nullable NSDictionary *)userInfo;
 
 @property (nonatomic, readonly) NSString *user;
 @property (nonatomic, readonly) ASCredentialServiceIdentifier *serviceIdentifier;
+@property (nonatomic, nullable, readonly) NSDictionary *userInfo;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h	2020-06-18 10:47:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h	2020-07-01 15:14:27.000000000 -0400
@@ -18,12 +18,73 @@
 
 @property (nonatomic, readonly, strong) ASAccountAuthenticationModificationExtensionContext *extensionContext;
 
-- (void)convertAccountToSignInWithAppleWithoutUserInteractionForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential NS_SWIFT_NAME(convertAccountToSignInWithAppleWithoutUserInteraction(for:existingCredential:));
-- (void)prepareInterfaceToConvertAccountToSignInWithAppleForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential NS_SWIFT_NAME(prepareInterfaceToConvertAccountToSignInWithApple(for:existingCredential:));
-
-- (void)changePasswordWithoutUserInteractionForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential newPassword:(NSString *)newPassword NS_SWIFT_NAME(changePasswordWithoutUserInteraction(for:existingCredential:newPassword:));
-- (void)prepareInterfaceToChangePasswordForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential newPassword:(NSString *)newPassword NS_SWIFT_NAME(prepareInterfaceToChangePassword(for:existingCredential:newPassword:));
-
+/*! @abstract This method will be called when a user initiates a Sign in with Apple upgrade request.
+ @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
+ @param existingCredential The current password-based credential of the account for the upgrade.
+ @param userInfo For upgrades invoked within the extension's containing app, any
+ information the app wants to pass to the extension, most likely to help authorize the upgrade.
+ @discussion This method will be called to begin a Sign in with Apple upgrade request and will not
+ present any extension UI. If extension UI needs to be shown, this initial request should be canceled
+ with the ASExtensionErrorCodeUserCanceled error code. The existingCredential parameter will have
+ an empty password for in-app upgrades. The extension should check if a user is already logged in by
+ checking a data container shared with its containing app.
+*/
+- (void)convertAccountToSignInWithAppleWithoutUserInteractionForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(convertAccountToSignInWithAppleWithoutUserInteraction(for:existingCredential:userInfo:));
+
+/*! @abstract This method will be called when a Sign in with Apple upgrade request requires user interaction.
+ @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
+ @param existingCredential The current password-based credential of the account for the upgrade.
+ @param userInfo For upgrades invoked within the extension's containing app, any
+ information the app wants to pass to the extension, most likely to help authorize the upgrade.
+ @discussion This method will be called when the initial request is canceled with the
+ ASExtensionErrorCodeUserCanceled error code. The implementation of this method should do any
+ work necessary to prepare to present the extension UI. Once it finishes, the system will present the
+ extension UI. The existingCredential parameter will have an empty password for in-app upgrades. The
+ extension should check if a user is already logged in by checking state in a data container shared
+ with its containing app.
+*/
+- (void)prepareInterfaceToConvertAccountToSignInWithAppleForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(prepareInterfaceToConvertAccountToSignInWithApple(for:existingCredential:userInfo:));
+
+/*! @abstract This method will be called when a user initiates a strong password upgrade request.
+ @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
+ @param existingCredential The current password-based credential of the account for the upgrade.
+ @param newPassword A strong password generated by the system to be used for the upgrade.
+ @param userInfo For upgrades invoked within the extension's containing app, any
+ information the app wants to pass to the extension, most likely to help authorize the upgrade.
+ @discussion Password rules for generating the newPassword parameter can be specified
+ with the ASAccountAuthenticationModificationSupportsUpgradeToSignInWithApple key in the
+ extension's Info.plist. This method will be called to begin a strong password upgrade request and
+ will not present any extension UI. If extension UI needs to be shown, this initial request should be
+ canceled with the ASExtensionErrorCodeUserCanceled error code. The existingCredential parameter
+ will have an empty password for in-app upgrades. The extension should check if a user is already
+ logged in by checking a data container shared with its containing app.
+*/
+- (void)changePasswordWithoutUserInteractionForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential newPassword:(NSString *)newPassword userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(changePasswordWithoutUserInteraction(for:existingCredential:newPassword:userInfo:));
+
+/*! @abstract This method will be called when a strong password upgrade request requires user interaction.
+ @param serviceIdentifier The service identifier of the credential the user wishes to upgrade.
+ @param existingCredential The current password-based credential of the account for the upgrade.
+ @param newPassword A strong password generated by the system to be used for the upgrade.
+ @param userInfo For upgrades invoked within the extension's containing app, any
+ information the app wants to pass to the extension, most likely to help authorize the upgrade.
+ @discussion This method will be called when the initial request is canceled with the
+ ASExtensionErrorCodeUserCanceled error code. The implementation of this method should do
+ any work necessary to prepare to present the extension UI. Once it finishes, the system will present
+ the extension UI. Password rules for generating the newPassword parameter can be specified
+ with the ASAccountAuthenticationModificationSupportsUpgradeToSignInWithApple key in the
+ extension's Info.plist. The existingCredential parameter will have an empty password for in-app upgrades.
+ The extension should check if a user is already logged in by checking state in a data container shared
+ with its containing app.
+*/
+- (void)prepareInterfaceToChangePasswordForServiceIdentifier:(ASCredentialServiceIdentifier *)serviceIdentifier existingCredential:(ASPasswordCredential *)existingCredential newPassword:(NSString *)newPassword userInfo:(nullable NSDictionary *)userInfo NS_SWIFT_NAME(prepareInterfaceToChangePassword(for:existingCredential:newPassword:userInfo:));
+
+/*! @abstract This method will be called when the user taps the system-provided "Cancel" button shown above extension UI.
+ @discussion Extension UI will be dismissed as soon as this method is called. The default
+ implementation simply cancels the request with the ASExtensionErrorCodeUserCanceled error code.
+ Override this method to do any cleanup work before the request is canceled. The implementation of this
+ method should still cancel the request with the ASExtensionErrorCodeUserCanceled error code once the
+ cleanup work is completed. If the request is not canceled in 10 seconds, the system will cancel the request.
+*/
 - (void)cancelRequest;
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h	2020-06-18 10:47:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h	2020-07-01 15:09:03.000000000 -0400
@@ -11,7 +11,7 @@
 
 /*! @enum ASUserDetectionStatus
  @constant ASUserDetectionStatusUnsupported Not supported on current platform, ignore the value
- @constant ASUserDetectionStatusUnknown We could not determine the value.  New users in the ecosystem will get this value as well, so you should not blacklist but instead treat these users as any new user through standard email sign up flows
+ @constant ASUserDetectionStatusUnknown We could not determine the value.  New users in the ecosystem will get this value as well, so you should not block these users, but instead treat them as any new user through standard email sign up flows
  @constant ASUserDetectionStatusLikelyReal A hint that we have high confidence that the user is real.
  */
 typedef NS_ENUM(NSInteger, ASUserDetectionStatus) {

```