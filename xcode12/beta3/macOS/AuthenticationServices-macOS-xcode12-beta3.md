#AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/9231

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationController.h	2020-07-17 06:24:35.000000000 -0400
@@ -12,7 +12,7 @@
 @class ASAccountAuthenticationModificationController;
 @class ASAccountAuthenticationModificationRequest;
 
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @protocol ASAccountAuthenticationModificationControllerDelegate <NSObject>
 
 @optional
@@ -21,7 +21,7 @@
 
 @end
 
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @protocol ASAccountAuthenticationModificationControllerPresentationContextProviding <NSObject>
 @required
 
@@ -33,13 +33,19 @@
 
 @end
 
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationExtensionContext.h	2020-07-17 06:24:35.000000000 -0400
@@ -14,12 +14,35 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macCatalyst, macos, watchos, tvos)
+AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationReplacePasswordWithSignInWithAppleRequest.h	2020-07-17 06:24:35.000000000 -0400
@@ -11,13 +11,23 @@
 
 @class ASCredentialServiceIdentifier;
 
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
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
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationRequest.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationRequest.h	2020-07-17 06:24:35.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface ASAccountAuthenticationModificationRequest : NSObject
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h	2020-06-12 01:34:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationUpgradePasswordToStrongPasswordRequest.h	2020-07-17 06:24:36.000000000 -0400
@@ -11,13 +11,23 @@
 
 @class ASCredentialServiceIdentifier;
 
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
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
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAccountAuthenticationModificationViewController.h	2020-07-16 19:35:05.000000000 -0400
@@ -13,17 +13,78 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macCatalyst, macos, watchos, tvos)
+AS_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface ASAccountAuthenticationModificationViewController : ASViewController
 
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDCredential.h	2020-07-17 06:24:36.000000000 -0400
@@ -11,7 +11,7 @@
 
 /*! @enum ASUserDetectionStatus
  @constant ASUserDetectionStatusUnsupported Not supported on current platform, ignore the value
- @constant ASUserDetectionStatusUnknown We could not determine the value.  New users in the ecosystem will get this value as well, so you should not blacklist but instead treat these users as any new user through standard email sign up flows
+ @constant ASUserDetectionStatusUnknown We could not determine the value.  New users in the ecosystem will get this value as well, so you should not block these users, but instead treat them as any new user through standard email sign up flows
  @constant ASUserDetectionStatusLikelyReal A hint that we have high confidence that the user is real.
  */
 typedef NS_ENUM(NSInteger, ASUserDetectionStatus) {
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2020-07-01 15:12:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2020-07-17 06:24:35.000000000 -0400
@@ -10,15 +10,15 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * ASAuthorizationProviderAuthorizationOperation API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst, watchos, tvos) NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * ASAuthorizationProviderAuthorizationOperation API_AVAILABLE(ios(13.0), macCatalyst(14.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos) NS_TYPED_EXTENSIBLE_ENUM;
 
 /*! @abstract Operation which is invoked when the extension configuration is removed from the system.
 */
-AS_EXTERN ASAuthorizationProviderAuthorizationOperation const ASAuthorizationProviderAuthorizationOperationConfigurationRemoved API_AVAILABLE(ios(14.0), macos(10.16)) API_UNAVAILABLE(macCatalyst, watchos, tvos);
+AS_EXTERN ASAuthorizationProviderAuthorizationOperation const ASAuthorizationProviderAuthorizationOperationConfigurationRemoved API_AVAILABLE(ios(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 @class ASAuthorizationProviderExtensionAuthorizationRequest;
 
-AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst, watchos, tvos)
+AS_EXTERN API_AVAILABLE(ios(13.0), macCatalyst(14.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos)
 @protocol ASAuthorizationProviderExtensionAuthorizationRequestHandler <NSObject>
 
 /*! @abstract Called to begin the authorization. It’s called on the main thread.
@@ -33,7 +33,7 @@
 
 @end
 
-AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst, watchos, tvos)
+AS_EXTERN API_AVAILABLE(ios(13.0), macCatalyst(14.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos)
 @interface ASAuthorizationProviderExtensionAuthorizationRequest : NSObject
 
 /*! @abstract Call when authorization was not handled.
@@ -98,15 +98,15 @@
 
 /*! @abstract Indicates whether the calling application is managed.
  */
-@property (nonatomic, readonly, getter=isCallerManaged) BOOL callerManaged API_AVAILABLE(ios(14.0), macos(10.16)) API_UNAVAILABLE(macCatalyst, watchos, tvos);
+@property (nonatomic, readonly, getter=isCallerManaged) BOOL callerManaged API_AVAILABLE(ios(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @abstract Team identifier of the calling application.
  */
-@property (nonatomic, readonly) NSString *callerTeamIdentifier API_AVAILABLE(ios(14.0), macos(10.16)) API_UNAVAILABLE(macCatalyst, watchos, tvos);
+@property (nonatomic, readonly) NSString *callerTeamIdentifier API_AVAILABLE(ios(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @abstract Localized display name of the calling application.
  */
-@property (nonatomic, readonly) NSString *localizedCallerDisplayName API_AVAILABLE(ios(14.0), macos(10.16)) API_UNAVAILABLE(macCatalyst, watchos, tvos);
+@property (nonatomic, readonly) NSString *localizedCallerDisplayName API_AVAILABLE(ios(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h	2020-07-01 15:12:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h	2020-07-17 21:43:05.000000000 -0400
@@ -13,7 +13,7 @@
 @class ASCredentialIdentityStoreState;
 @class ASPasswordCredentialIdentity;
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
 NSErrorDomain const ASCredentialIdentityStoreErrorDomain;
 
 /*! @enum ASCredentialIdentityStoreErrorCode
@@ -25,9 +25,9 @@
     ASCredentialIdentityStoreErrorCodeInternalError = 0,
     ASCredentialIdentityStoreErrorCodeStoreDisabled = 1,
     ASCredentialIdentityStoreErrorCodeStoreBusy = 2,
-} API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos);
+} API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos);
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
 @interface ASCredentialIdentityStore : NSObject
 
 @property (class, nonatomic, readonly) ASCredentialIdentityStore *sharedStore;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStoreState.h	2020-07-17 06:24:35.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
 @interface ASCredentialIdentityStoreState : NSObject
 
 /*! @abstract Get the enabled state of the credential identity store.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderExtensionContext.h	2020-07-17 06:24:35.000000000 -0400
@@ -13,7 +13,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
 @interface ASCredentialProviderExtensionContext : NSExtensionContext
 
 /*! @abstract Complete the request by providing the user selected credential.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h	2020-07-01 15:12:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialProviderViewController.h	2020-07-16 19:36:37.000000000 -0400
@@ -13,7 +13,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
 @interface ASCredentialProviderViewController : ASViewController
 
 @property (nonatomic, readonly, strong) ASCredentialProviderExtensionContext *extensionContext;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialServiceIdentifier.h	2020-07-17 06:24:35.000000000 -0400
@@ -18,9 +18,9 @@
 typedef NS_ENUM(NSInteger, ASCredentialServiceIdentifierType) {
     ASCredentialServiceIdentifierTypeDomain,
     ASCredentialServiceIdentifierTypeURL,
-} API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos) NS_SWIFT_NAME(ASCredentialServiceIdentifier.IdentifierType);
+} API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos) NS_SWIFT_NAME(ASCredentialServiceIdentifier.IdentifierType);
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
 @interface ASCredentialServiceIdentifier : NSObject <NSCopying, NSSecureCoding>
 
 /*! @abstract Initializes an ASCredentialServiceIdentifier object.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h	2020-06-12 01:34:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASExtensionErrors.h	2020-07-17 06:24:35.000000000 -0400
@@ -8,7 +8,7 @@
 #import <AuthenticationServices/ASFoundation.h>
 #import <Foundation/Foundation.h>
 
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
 NSErrorDomain const ASExtensionErrorDomain;
 
 typedef NS_ERROR_ENUM(ASExtensionErrorDomain, ASExtensionErrorCode) {
@@ -16,7 +16,7 @@
     ASExtensionErrorCodeUserCanceled = 1,
     ASExtensionErrorCodeUserInteractionRequired = 100,
     ASExtensionErrorCodeCredentialIdentityNotFound = 101,
-} API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos);
+} API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos);
 
-AS_EXTERN API_AVAILABLE(ios(14.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(14.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
 NSErrorUserInfoKey const ASExtensionLocalizedFailureReasonErrorKey;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h	2020-06-12 01:34:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasswordCredentialIdentity.h	2020-07-17 06:24:36.000000000 -0400
@@ -16,7 +16,7 @@
  An ASPasswordCredentialIdentity is used to describe an identity that can use a service upon successful password based authentication.
  Use this class to save entries into ASCredentialIdentityStore.
  */
-AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) API_UNAVAILABLE(tvos, watchos)
+AS_EXTERN API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(tvos, watchos)
 @interface ASPasswordCredentialIdentity : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;

```