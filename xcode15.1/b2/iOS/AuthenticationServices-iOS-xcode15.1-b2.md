#AuthenticationServices.framework

``` diff
diff -ruN /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyAssertionCredential.h /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyAssertionCredential.h
--- /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyAssertionCredential.h	2023-08-23 00:49:13
+++ /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyAssertionCredential.h	2023-10-17 03:31:17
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
diff -ruN /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyRegistrationCredential.h /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyRegistrationCredential.h
--- /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyRegistrationCredential.h	2023-08-23 00:49:13
+++ /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASPasskeyRegistrationCredential.h	2023-10-17 03:31:18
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