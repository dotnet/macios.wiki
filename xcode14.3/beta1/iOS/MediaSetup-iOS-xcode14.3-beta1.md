#MediaSetup.framework

``` diff
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h	2022-11-10 19:19:30
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h	2023-02-12 14:15:15
@@ -10,26 +10,53 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, macosx, watchos)
+/// Account details for accessing a streaming media service.
 @interface MSServiceAccount : NSObject
 
+/// Creates a new account.
+///
+/// - Parameters:
+///   - serviceName: The name of the streaming media service.
+///
+///   - accountName: The user’s display name in the streaming media service.
 - (instancetype)initWithServiceName:(NSString *)serviceName accountName:(NSString *)accountName NS_DESIGNATED_INITIALIZER;
 
+/// The localized name of the streaming media service.
 @property (nonatomic, copy, readonly) NSString *serviceName;
+
+/// The user’s display name, email address, or other identifier in a streaming media service.
 @property (nonatomic, copy, readonly) NSString *accountName;
 
-/// clientID is used to create a HTTP Basic auth for a token request and should be unique for an account, though it can also be unique per registration.
+/// A user identifier for the token request.
+///
+/// The Media Setup framework uses the ``MSServiceAccount/clientID`` to create a
+/// token request. You can choose the identifier format, but the identifier must
+/// be unique to the current account. You can provide a new identifier each time
+/// the user begins the home setup.
 @property (nonatomic, copy, readwrite, nullable) NSString *clientID;
 
-/// clientSecret is used to create a HTTP Basic auth for a token request and is a freeform string that may be a hash, but not a plaintext password
+/// A string that authenticates the user’s setup request.
+///
+/// The Media Setup framework uses the `clientSecret` to create a token request.
+/// Hashed passwords are acceptable, but plaintext passwords aren't.
 @property (nonatomic, copy, readwrite, nullable) NSString *clientSecret;
 
-/// configurationURL is a URL to the configuration endpoint of the CloudExtension instance servicing this account. The configuration is retrieved with the Oauth2 Bearer token.
+/// The path to access the configuration endpoint of your streaming media
+/// service for the home.
+///
+/// The device retrieves the configuration with the OAuth 2.0 Bearer token.
 @property (nonatomic, copy, readwrite, nullable) NSURL *configurationURL;
 
-/// authorizationTokenURL is an OAuth 2.0 token service endpoint that can provide a Bearer token for retrieving configuration.
+/// A URL that provides a token for the user’s HomePod speakers.
+///
+/// The authorization token URL is an OAuth 2.0 token service endpoint that provides a
+/// Bearer Token for retrieving configuration.
 @property (nonatomic, copy, readwrite, nullable) NSURL *authorizationTokenURL;
 
-/// authorizationScope is an optional OAuth 2.0 scope parameter provided when requesting a token.
+/// A list of permissions for the token request.
+///
+/// The authorization scope is an optional OAuth 2.0 scope parameter the system provides
+/// when requesting a token.
 @property (nonatomic, copy, readwrite, nullable) NSString *authorizationScope;
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupSession.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupSession.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupSession.h	2022-11-10 19:19:30
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupSession.h	2023-02-12 14:15:15
@@ -11,31 +11,65 @@
 
 @class MSServiceAccount;
 
+/// A window that presents a Media Setup configuration view.
 typedef UIWindow * MSPresentationAnchor;
 
+/// A protocol that provides media setup display information to the system.
 @protocol MSAuthenticationPresentationContext <NSObject>
 
-/// The anchor to present the interface in
+/// A window that presents the system’s HomePod configuration view to the user.
+///
+/// - Returns: The interface element in your app that the system uses to display
+/// HomePod configuration information.
 - (_Nullable MSPresentationAnchor) presentationAnchor;
 
 @end
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macosx, watchos, tvos)
+/// An object that manages the transfer of configuration information between
+/// your app, the system, your media service, and HomePod speakers.
+///
+/// An `MSSetupSession` object guides the user through connecting HomePod
+/// speakers in their home to your media service. When your iOS app calls
+/// ``MSSetupSession/startWithError:``, the session displays a setup view in the
+/// window you provide in
+/// ``MSAuthenticationPresentationContext/presentationAnchor``. The session
+/// embeds your app icon and the ``MSServiceAccount/serviceName`` you provide
+/// into this setup view.
+///
+/// ![A wireframe showing the setup view Media Setup displays to the user, with
+/// callouts indicating where your app’s icon and your media service’s name
+/// appear.](mssetupsession-1)
+///
+/// After the user confirms the setup by tapping the “Use in Home” button, the
+/// system requests an OAuth 2.0 token from your authentication service and shares
+/// the token with HomePod speakers in the user’s home.
 @interface MSSetupSession : NSObject
 
 - (instancetype _Null_unspecified)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
-/// Initialize a new setup session with the service account to add
+/// Creates a new session.
+///
+/// - Parameters:
+///     - serviceAccount: The streaming media service account to set up on a
+/// HomePod.
+///
+/// - Returns:
+///  Returns `true` if it successfully presents; otherwise, `false`.
+///
+/// This method presents user with options to add a service to the home.
 - (instancetype)initWithServiceAccount:(MSServiceAccount *)serviceAccount;
 
-/// Presents user with options to add service to home. Returns true if presented successfully, false otherwise
+/// Initiates the service configuration process.
+///
+/// This method sends the account details of the streaming media service to the user’s HomePod speakers.
 - (BOOL) startWithError:(NSError * _Nullable * _Nullable)error;
 
-/// A context to provide the session with anchor for presentation. See MSAuthenticationPresentationContext protocol
+/// A delegate that provides media setup display information to the system.
 @property (nonatomic, weak) _Nullable id<MSAuthenticationPresentationContext> presentationContext;
 
-/// The account used to initialize the session
+/// The streaming media service account for the session to configure.
 @property (nonatomic, strong, readonly) MSServiceAccount * account;
 
 @end
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h	2022-11-10 04:41:47
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h	2023-02-10 15:20:56
@@ -7,11 +7,13 @@
 
 #import <Foundation/Foundation.h>
 
-//! Project version number for MediaSetup.
+//! The version number of the Media Setup framework.
 FOUNDATION_EXPORT double MediaSetupVersionNumber;
+/// The version number of the Media Setup framework.
 
-//! Project version string for MediaSetup.
+//! The version of the Media Setup framework.
 FOUNDATION_EXPORT const unsigned char MediaSetupVersionString[];
+/// The version of the Media Setup framework.
 
 #import <MediaSetup/MSServiceAccount.h>
 #import <MediaSetup/MSSetupSession.h>

```