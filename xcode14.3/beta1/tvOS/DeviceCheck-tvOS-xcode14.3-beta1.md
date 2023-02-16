#DeviceCheck.framework

``` diff
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCAppAttestService.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCAppAttestService.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCAppAttestService.h	2022-10-06 13:20:27
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCAppAttestService.h	2023-02-12 14:12:42
@@ -10,53 +10,198 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-DC_EXPORT
+_DC_EXPORT
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(15.0), watchos(9.0))
+/// A service that you use to validate the instance of your app running on a
+/// device.
+///
+/// Use the ``DeviceCheck/DCAppAttestService/sharedService`` instance of the
+/// ``DeviceCheck/DCAppAttestService`` class to assert the legitimacy of a
+/// particular instance of your app to your server. After ensuring service
+/// availability by reading the ``DeviceCheck/DCAppAttestService/supported``
+/// property, you use the service to:
+///
+/// - Create a cryptographic key in the Secure Enclave by calling the
+/// ``DeviceCheck/DCAppAttestService/generateKeyWithCompletionHandler:`` method.
+/// - Ask Apple to certify the key by calling the
+/// ``DeviceCheck/DCAppAttestService/attestKey:clientDataHash:completionHandler:``
+/// method. - Prepare an assertion of your app’s integrity to accompany any or
+/// all server requests using the
+/// ``DeviceCheck/DCAppAttestService/generateAssertion:clientDataHash:completionHandler:``
+/// method.
+///
+/// For more information about how to support App Attest in your app, see
+/// <doc:establishing-your-app-s-integrity>. For information about the
+/// complementary procedures you implement on your server, see
+/// <doc:validating-apps-that-connect-to-your-server>.
+///
+/// - Note: To use the App Attest service, your app must have an app ID that you
+/// register on the [Apple Developer](https://developer.apple.com/account/)
+/// website.
 @interface DCAppAttestService : NSObject
 
-/**
- * The shared service instance
- */
+/// The shared App Attest service that you use to validate your app.
+///
+/// Use the shared instance of the service to generate and to certify a
+/// cryptographic key, and then to assert your app’s validity using that key.
 @property (class, readonly) DCAppAttestService *sharedService;
 
-/**
- * Check if this API is supported on the current device for this application instance
- */
+/// A Boolean value that indicates whether a particular device provides the App
+/// Attest service.
+///
+/// Not all device types support the App Attest service, so check for support
+/// before using the service.
+///
+/// If you read ``DeviceCheck/DCAppAttestService/supported`` from an app running
+/// on a Mac device, the value is
+/// <doc://com.apple.documentation/documentation/objectivec/no>. This includes
+/// Mac Catalyst apps, and iOS or iPadOS apps running on Apple silicon.
+///
+/// If you read ``DeviceCheck/DCAppAttestService/supported`` from within an app
+/// extension, the value might be
+/// <doc://com.apple.documentation/documentation/objectivec/yes> or
+/// <doc://com.apple.documentation/documentation/objectivec/no>, depending on
+/// the extension type. However, most extensions don’t support App Attest. The
+/// ``DeviceCheck/DCAppAttestService/generateKeyWithCompletionHandler:`` method
+/// fails when you call it from an app extension, regardless of the value of
+/// ``DeviceCheck/DCAppAttestService/supported``.
+///
+/// The only app extensions that support App Attest are watchOS extensions in
+/// watchOS 9 or later. For these extensions, you can use the results from
+/// ``DeviceCheck/DCAppAttestService/supported`` to indicate whether your
+/// WatchKit extension bypasses attestation.
 @property (getter=isSupported, readonly) BOOL supported;
 
-/**
- * Generate a new unattested key.  This call generates a new
- * key every time.  the key identifier keyId is returned.
- *
- * @param completionHandler
- *        The key identifier (KeyId) for the newly generated unattested key upon success, or an error
- */
+/// Creates a new cryptographic key for use with the App Attest service.
+///
+/// > Concurrency Note: You can call this method from synchronous code using a completion handler,
+/// > as shown on this page, or you can call it as an asynchronous method that has the
+/// > following declaration:
+/// >
+/// > ```swift
+/// > func generateKey() async throws -> String
+/// > ```
+/// >
+/// >
+/// > For example:
+/// >
+/// > ```swift
+/// > let keyIdentifier = try await generateKey()
+/// > ```
+/// >
+/// >
+/// > For information about concurrency and asynchronous code in Swift, see <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
+/// 
+/// Call this method to request the creation of a secure, unattested key pair on
+/// a device for a specific user. On success, the method provides your app with
+/// an identifier that represents the key pair stored in the Secure Enclave.
+/// Because there’s no way to use or retrieve the key without the identifier,
+/// you’ll want to either record it in your app or on your server right away. If
+/// key generation fails, the closure provides a ``DeviceCheck/DCError-swift.struct`` that
+/// indicates the reason for the failure.
+///
+/// Create a unique key for each user account on a device. Otherwise it’s hard
+/// to detect an attack that uses a single compromised device to serve multiple
+/// remote users running a compromised version of your app. For more
+/// information, see <doc:assessing-fraud-risk>.
+///
+/// After you get the identifier, you call the
+/// ``DeviceCheck/DCAppAttestService/attestKey:clientDataHash:completionHandler:``
+/// method with the key identifier to ask Apple to attest to the validity of the
+/// associated key. Later, you call the
+/// ``DeviceCheck/DCAppAttestService/generateAssertion:clientDataHash:completionHandler:``
+/// method with the key identifier to answer a challenge from your server, and
+/// establish the legitimacy of this instance of your app.
+///
+/// - Parameters:
+///   - completionHandler: A closure that the method calls upon completion with
+/// the following parameters:
+///   - keyId:  An identifier that you use to refer to the key. The framework securely
+/// stores the key in the Secure Enclave.
+///   - error:  A ``DeviceCheck/DCError-swift.struct`` instance that indicates the
+/// reason for failure, or `nil` on success.
 - (void)generateKeyWithCompletionHandler:(void (^)(NSString * _Nullable keyId, NSError * _Nullable error))completionHandler;
 
-/**
- * Attest the key by keyId.  The same key may be attested more than once, provided that the key has
- * not been used for generating assertions.
- *
- * @param keyId
- *        The key identifier to be attested
- * @param clientDataHash
- *        An arbitrary byte (up to 32 bytes) to be supplied by caller.  It will be used to compute a nonce to be embedded into the certificate that certifies the key.
- * @param completionHandler
- *        The completion callback, returning the attestationObject upon success, or an error
- */
+/// Asks Apple to attest to the validity of a generated cryptographic key.
+///
+/// This method asks Apple to attest to the validity of a key that you
+/// previously generated with a call to the
+/// ``DeviceCheck/DCAppAttestService/generateKeyWithCompletionHandler:`` method.
+/// Provide the method with both the key identifier and a computed hash of a
+/// data block that includes a one-time challenge from your server to prevent
+/// replay attacks. For example, you can use CryptoKit to create a
+/// <doc://com.apple.documentation/documentation/cryptokit/sha256> hash of
+/// challenge data:
+///
+/// ```swift
+/// import CryptoKit let hash = Data(SHA256.hash(data: challenge)) // A
+/// challenge from your server.
+/// ```
+/// The attest method calls its completion handler to return an attestation
+/// object to you, which you must send to your server for verification. A
+/// compromised version of your app could falsify the verification result, thus
+/// circumventing App Attest.
+///
+/// If you successfully verify the attestation object on your server, as
+/// described in <doc:validating-apps-that-connect-to-your-server>, then you can
+/// associate the key identifier with the user on the device for future
+/// reference. You’ll need the identifier to generate assertions with calls to
+/// ``DeviceCheck/DCAppAttestService/generateAssertion:clientDataHash:completionHandler:``.
+/// If your server fails to verify the attestation object, discard the key
+/// identifier.
+///
+/// If the method’s completion handler returns the
+/// ``DeviceCheck/DCError-swift.struct/serverUnavailable`` error — typically due to network
+/// connectivity issues — it means that the framework failed to reach the App
+/// Attest service to complete the attestation. In this case, retry attestation
+/// again using the same key and client data hash later to avoid unnecessarily
+/// generating new keys. Retrying with the same inputs helps to preserve the
+/// risk metric for a given device.
+///
+/// - Parameters:
+///   - keyId: The identifier you received when generating a cryptographic key by
+/// calling the
+/// ``DeviceCheck/DCAppAttestService/generateKeyWithCompletionHandler:`` method.
+///   - clientDataHash: A SHA256 hash of a unique, single-use data block that
+/// embeds a challenge from your server.
+///   - completionHandler: A closure that the method calls upon completion with
+/// the following parameters:
+///   - attestationObject: A statement from Apple about the validity of the key
+/// associated with `keyId`. Send this to your server for processing. - term
+///   - error: A ``DeviceCheck/DCError-swift.struct`` instance that indicates the reason for
+/// failure, or `nil` on success.
 - (void)attestKey:(NSString *)keyId clientDataHash:(NSData *)clientDataHash completionHandler:(void (^)(NSData * _Nullable attestationObject, NSError * _Nullable error))completionHandler;
 
-/**
- * Attest the key by keyId.  The same key may be attested more than once, provided that the key has
- * not been used for generating assertions.
- *
- * @param keyId
- *        The key identifier to the key to generate assertions with
- * @param clientDataHash
- *        An arbitrary byte (up to 32 bytes) to be supplied by caller.  It will be used to compute a nonce to be embedded into the certificate that certifies the key.
- * @param completionHandler
- *        The completion callback, returning the assertionObject upon success, or an error
- */
+/// Creates a block of data that demonstrates the legitimacy of an instance of
+/// your app running on a device.
+///
+/// After generating a key with the
+/// ``DeviceCheck/DCAppAttestService/generateKeyWithCompletionHandler:`` method
+/// and validating it with the
+/// ``DeviceCheck/DCAppAttestService/attestKey:clientDataHash:completionHandler:``
+/// method, you can use the key at critical moments in your app’s life cycle —
+/// like when a user tries to access premium content — to reaffirm the
+/// legitimacy of a given instance of your app. Do this by using the
+/// ``DeviceCheck/DCAppAttestService/generateAssertion:clientDataHash:completionHandler:``
+/// method to sign server requests with your attested key.
+///
+/// You provide the key identifier and a hash of the request that includes a
+/// challenge from your server to prevent replay attacks, where an attacker
+/// reuses captured network traffic to pose as someone else. The method returns
+/// an assertion object in its completion handler that you send to your server
+/// for verification, as described in <doc:establishing-your-app-s-integrity>.
+///
+/// - Parameters:
+///   - keyId: The identifier you received when generating a cryptographic key by
+/// calling the
+/// ``DeviceCheck/DCAppAttestService/generateKeyWithCompletionHandler:`` method.
+///   - clientDataHash: A SHA256 hash of a unique, single-use data block that
+/// represents the client data to be signed with the attested private key.
+///   - completionHandler: A closure that the method calls upon completion with
+/// the following parameters:
+///   - assertionObject: A data structure that you send to your server for processing.
+///   - error : A ``DeviceCheck/DCError-swift.struct`` instance that indicates the reason
+/// for failure, or `nil` on success.
 - (void)generateAssertion:(NSString *)keyId clientDataHash:(NSData *)clientDataHash completionHandler:(void (^)(NSData * _Nullable assertionObject, NSError * _Nullable error))completionHandler;
 
 @end
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h	2022-10-06 13:20:27
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h	2023-02-11 22:21:02
@@ -9,24 +9,85 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-DC_EXPORT
+_DC_EXPORT
 API_AVAILABLE(ios(11.0), macos(10.15), tvos(11.0), watchos(9.0))
+/// A representation of a device that provides a unique, authenticated token.
+///
+/// Use the shared instance of the ``DeviceCheck/DCDevice`` class to generate a
+/// token that identifies a device. Call the
+/// ``DeviceCheck/DCDevice/generateTokenWithCompletionHandler:`` method to get
+/// the token, and then send it to your server:
+///
+/// ```swift
+/// if DCDevice.current.isSupported { // Always test for availability.
+///     DCDevice.current.generateToken { token, error in
+///         guard error == nil else { /* Handle the error. */ }
+///
+///         // Send the token to your server.
+///     }
+/// }
+/// ```
+///
+/// On your server, combine the token with an authentication key that you obtain
+/// from Apple, and use the result to request access to two per-device binary
+/// digits (bits). After authenticating the device, Apple passes the current
+/// values of the bits, along with the date they were last modified, to your
+/// server. Your server applies its business logic to this information and
+/// communicates the results to your app. For more information about server-side
+/// procedures, see <doc:accessing-and-modifying-per-device-data>.
+///
+/// - Note: To use the ``DeviceCheck/DCDevice`` class, your app must have an app
+/// ID that you register on the [Apple
+/// Developer](https://developer.apple.com/account/) website.
+///
+/// Apple records the bits for you, and reports the bits back to you, but you’re
+/// responsible for keeping track of what the bits mean. You’re also responsible
+/// for determining when to reset the bits for a given device; for example, when
+/// a user sells the device to someone else.
 @interface DCDevice : NSObject
 
-/**
- The current device. 
- */
+/// A representation of the device for which you want to query the two bits of
+/// data.
 @property (class, readonly) DCDevice *currentDevice;
 
-/**
- Check if this API is supported on the current device.
- */
+/// A Boolean value that indicates whether the device supports the DeviceCheck
+/// API.
 @property (getter=isSupported, readonly) BOOL supported;
 
-/**
- Generate a new device token that can be used to get/set the persistent bits for this device.
- This call generates a new value every time.
- */
+/// Generates a token that identifies the current device.
+///
+/// > Concurrency Note: You can call this method from synchronous code using a completion handler,
+/// > as shown on this page, or you can call it as an asynchronous method that has the
+/// > following declaration:
+/// >
+/// >  ```swift
+/// > func generateToken() async throws -> Data
+/// > ```
+/// >
+/// >
+/// >  For example:
+/// >
+/// >  ```swift
+/// > let token = try await generateToken()
+/// > ```
+/// >
+/// >
+/// >  For information about concurrency and asynchronous code in Swift, see <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
+///
+/// Your server uses the generated token in its requests to get or set the
+/// persistent bits for the current device. You should treat the token you
+/// receive in the completion block as single-use. Although the token remains
+/// valid long enough for your server to retry a specific request if necessary,
+/// you should not use a token multiple times. Instead, use this method to
+/// generate a new token.
+///
+/// - Note: The app you use to generate the token must be associated with your
+/// developer account; otherwise, the generation request fails.
+///
+/// - Parameters:
+///   - completion: A completion block that includes the following parameters:
+///   - token: An ephemeral token that identifies the current device.
+///   - error: The error that occurred, if any.
 - (void)generateTokenWithCompletionHandler:(void(^)(NSData * _Nullable token, NSError * _Nullable error))completion;
 
 @end
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h	2022-10-06 13:20:27
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h	2023-02-11 22:21:02
@@ -9,14 +9,42 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+    /// The error domain for errors associated with DeviceCheck APIs.
 extern NSErrorDomain const DCErrorDomain API_AVAILABLE(ios(11.0), macos(10.15), tvos(11.0), watchos(9.0));
+   /// DeviceCheck error codes.
 
 typedef NS_ERROR_ENUM(DCErrorDomain, DCError) {
+    /// A failure has occurred, such as the failure to generate a token.
     DCErrorUnknownSystemFailure,
+    /// DeviceCheck is unavailable on this device.
     DCErrorFeatureUnsupported,
+    /// An error code that indicates when your app provides data that isn’t
+    /// formatted correctly.
     DCErrorInvalidInput,
+    /// An error caused by a failed attempt to use the App Attest key.
+    ///
+    /// You receive this error if something goes wrong with generating,
+    /// retrieving, or using an App Attest cryptographic key, when:
+    ///
+    /// - You call
+    /// ``DeviceCheck/DCAppAttestService/attestKey:clientDataHash:completionHandler:``
+    /// for a key that’s already been attested.
+    /// - You call
+    /// ``DeviceCheck/DCAppAttestService/generateAssertion:clientDataHash:completionHandler:``
+    /// with an unattested key.
+    /// - The App Attest service rejects the key.
     DCErrorInvalidKey,
+    /// An error that indicates a failed attempt to contact the App Attest service
+    /// during an attestation.
+    ///
+    /// You receive this error when you call
+    /// ``DeviceCheck/DCAppAttestService/attestKey:clientDataHash:completionHandler:``
+    /// and the framework isn’t able to complete the attestation. If you receive
+    /// this error, try the attestation again later using the same key and the same
+    /// value for the `clientDataHash` parameter. Retrying with the same inputs
+    /// helps to preserve the risk metric for a given device.
     DCErrorServerUnavailable,
+
 } API_AVAILABLE(ios(11.0), macos(10.15), tvos(11.0), watchos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DeviceCheck.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DeviceCheck.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DeviceCheck.h	2022-09-30 03:47:40
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DeviceCheck.h	2023-02-10 08:47:36
@@ -5,7 +5,7 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
-#define DC_EXPORT __attribute__((visibility("default")))
+#define _DC_EXPORT __attribute__((visibility("default")))
 
 #import <Foundation/Foundation.h>
 #import <DeviceCheck/DCDevice.h>

```