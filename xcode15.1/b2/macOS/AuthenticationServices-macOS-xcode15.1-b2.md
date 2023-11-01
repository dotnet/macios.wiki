#AuthenticationServices.framework

``` diff
diff -ruN /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h
--- /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h	2023-08-19 01:00:50
+++ /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginConfiguration.h	2023-10-18 23:47:21
@@ -182,7 +182,7 @@
 /*!
  @abstract Additional authorization scopes.
  */
-@property (nonatomic, nullable, copy) NSString *additionalAuthorizationScopes;
+@property (nonatomic, nullable, copy) NSString *additionalAuthorizationScopes API_AVAILABLE(macos(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -199,7 +199,7 @@
 /*!
  @abstract The request parameter name for the JWT.  The default is "assertion".
  */
-@property (nonatomic, nullable, copy) NSString *customRequestJWTParameterName;
+@property (nonatomic, nullable, copy) NSString *customRequestJWTParameterName API_AVAILABLE(macos(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -227,17 +227,17 @@
 /*!
  @abstract The claim name for the user unique identifier in the id token. Defaults to "sub".
  */
-@property (nonatomic, nullable, copy) NSString *uniqueIdentifierClaimName;
+@property (nonatomic, nullable, copy) NSString *uniqueIdentifierClaimName API_AVAILABLE(macos(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
  @abstract The claim name for group membership request.
  */
-@property (nonatomic, nullable, copy) NSString *groupRequestClaimName;
+@property (nonatomic, nullable, copy) NSString *groupRequestClaimName API_AVAILABLE(macos(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
  @abstract The claim name for group responses in the id_token.
  */
-@property (nonatomic, nullable, copy) NSString *groupResponseClaimName;
+@property (nonatomic, nullable, copy) NSString *groupResponseClaimName API_AVAILABLE(macos(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
diff -ruN /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginManager.h /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginManager.h
--- /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginManager.h	2023-08-19 01:00:51
+++ /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionLoginManager.h	2023-10-18 23:47:22
@@ -109,10 +109,10 @@
 
 
 /// @abstract Creates new Encryption, and Signing keys for the device or user.  The old keys will be destroyed.
-- (void)resetDeviceKeys;
+- (void)resetDeviceKeys API_AVAILABLE(macos(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /// @abstract Creates new Encryption, Signing, and Secure Enclave keys for the user.  The old keys will be destroyed.
-- (void)resetUserSecureEnclaveKey;
+- (void)resetUserSecureEnclaveKey API_AVAILABLE(macos(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*! @abstract Asks authorization service to show extension view controller for registration. If the controller cannot be shown an error is returned.  This is only valid during registration.
diff -ruN /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionRegistrationHandler.h /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionRegistrationHandler.h
--- /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionRegistrationHandler.h	2023-08-19 01:00:50
+++ /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionRegistrationHandler.h	2023-10-18 23:47:21
@@ -75,7 +75,6 @@
  @param loginManager The login manager used to interface with Platform SSO.
  @param options The request options that apply to the request.
  @param completion The completion to call to continue device registration.
- @param result Return the result of the registration.
  */
 - (void)beginDeviceRegistrationUsingLoginManager:(ASAuthorizationProviderExtensionLoginManager *)loginManager options:(ASAuthorizationProviderExtensionRequestOptions)options completion:(void (^)(ASAuthorizationProviderExtensionRegistrationResult result))completion NS_SWIFT_NAME(beginDeviceRegistration(loginManager:options:completion:));
 
@@ -83,10 +82,9 @@
  @abstract This initiates user registration process for the user and the extension.
  @param loginManager The login manager used to interface with Platform SSO.
  @param userName The username for the user registration.
- @param method The authentication method to be used for the user.
+ @param authenticationMethod The authentication method to be used for the user.
  @param options The request options that apply to the request.
  @param completion The completion to call to continue user registration.
- @param result Return the result of the registration.
  */
 - (void)beginUserRegistrationUsingLoginManager:(ASAuthorizationProviderExtensionLoginManager *)loginManager userName:(nullable NSString *)userName authenticationMethod:(ASAuthorizationProviderExtensionAuthenticationMethod)authenticationMethod options:(ASAuthorizationProviderExtensionRequestOptions)options completion:(void (^)(ASAuthorizationProviderExtensionRegistrationResult result))completion NS_SWIFT_NAME(beginUserRegistration(loginManager:userName:method:options:completion:));
 
diff -ruN /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyAssertionCredential.h /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyAssertionCredential.h
--- /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyAssertionCredential.h	2023-08-19 01:00:51
+++ /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyAssertionCredential.h	2023-10-18 23:47:21
@@ -17,14 +17,14 @@
 @interface ASPasskeyAssertionCredential : NSObject <ASAuthorizationCredential>
 
 /*! @abstract Initializes an ASPasskeyCredential object.
- @param user the user.
+ @param userHandle The identifier for the account the passkey is associated with.
  @param relyingParty the relying party.
  @param signature the signature for the assertion challenge.
  */
 - (instancetype)initWithUserHandle:(NSData *)userHandle relyingParty:(NSString *)relyingParty signature:(NSData *)signature clientDataHash:(NSData *)clientDataHash authenticatorData:(NSData *)authenticatorData credentialID:(NSData *)credentialID;
 
 /*! @abstract Creates and initializes a new ASPasskeyCredential object.
- @param user the user.
+ @param userHandle The identifier for the account the passkey is associated with.
  @param relyingParty the relying party.
  @param signature the signature for the assertion challenge.
  */
diff -ruN /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyRegistrationCredential.h /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyRegistrationCredential.h
--- /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyRegistrationCredential.h	2023-08-19 01:00:51
+++ /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyRegistrationCredential.h	2023-10-18 23:47:22
@@ -19,7 +19,7 @@
 /*! @abstract Initializes an ASPasskeyRegistrationCredential object.
  @param relyingParty the relying party identifier associated with this passkey.
  @param clientDataHash the JSON encoded client data for this registration result.
- @param rawID the raw credential identifier of this passkey.
+ @param credentialID The unique identifier for this passkey.
  @param attestationObject the attestation object for this passkey registration result.
  */
 - (instancetype)initWithRelyingParty:(NSString *)relyingParty clientDataHash:(NSData *)clientDataHash credentialID:(NSData *)credentialID attestationObject:(NSData *)attestationObject;
@@ -27,7 +27,7 @@
 /*! @abstract Creates and initializes an ASPasskeyRegistrationCredential object.
  @param relyingParty the relying party identifier associated with this passkey.
  @param clientDataHash the JSON encoded client data for this registration result.
- @param rawID the raw credential identifier of this passkey.
+ @param credentialID The unique identifier for this passkey.
  @param attestationObject the attestation object for this passkey registration result.
  */
 + (instancetype)credentialWithRelyingParty:(NSString *)relyingParty clientDataHash:(NSData *)clientDataHash credentialID:(NSData *)credentialID attestationObject:(NSData *)attestationObject;

```