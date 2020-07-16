# MediaSetup.framework
https://github.com/xamarin/xamarin-macios/pull/9087

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSConstants.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSConstants.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSConstants.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSConstants.h	2020-06-18 10:43:37.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  MSConstants.h
+//  MediaSetup
+//
+//  Created by Veena Rajan on 1/30/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+/// Darwin notification posted for service updates.
+extern NSString *const kMediaSetupServicesChanged;
+
+/// Developer Access Entitlement
+extern NSString *const kMediaSetupInterfaceEntitlementKey;
+extern NSString *const kMediaSetupTestingProfileDefaultsIdentifier;
+
+/// XPC connection constants
+extern NSString *const kMediaSetupMachServiceName;
+extern NSString *const kMediaSetupServiceEntitlement;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSErrors.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSErrors.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSErrors.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSErrors.h	2020-06-18 10:43:37.000000000 -0400
@@ -0,0 +1,53 @@
+//
+//  MSErrors.h
+//  MediaSetup
+//
+//  Created by Veena Rajan on 2/2/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+extern NSErrorDomain const MSErrorDomain;
+extern NSErrorDomain const MSServiceSetupErrorDomain;
+extern NSErrorDomain const MSCloudKitErrorDomain;
+
+extern NSErrorUserInfoKey const MSUserInfoErrorStringKey;
+
+typedef NS_ERROR_ENUM(MSErrorDomain, MSErrorCodes) {
+    MSError_ConnectionError = 0,
+    MSError_InvalidAttributeError,
+    MSError_InvalidServiceError,
+    MSError_InvalidHomeError,
+    MSError_InvalidHomeUserError,
+    MSError_ServiceMissingFromHome,
+    MSError_InvalidNowPlayingInfo,
+    MSError_MissingPublicDatabaseInfoForService,
+};
+
+typedef NS_ERROR_ENUM(MSServiceSetupErrorDomain, MSServiceSetupErrorCodes) {
+    MSServiceSetupError_ServiceName = 0,
+    MSServiceSetupError_AccountName,
+    MSServiceSetupError_ClientID,
+    MSServiceSetupError_ClientSecret,
+    MSServiceSetupError_IconImageURL,
+    MSServiceSetupError_ConfigURL,
+    MSServiceSetupError_SetUpContext,
+    MSServiceSetupError_AuthURL,
+    MSServiceSetupError_BundleIdentifier,
+    MSServiceSetupError_ServiceIdentifier
+};
+
+typedef NS_ERROR_ENUM(MSErrorDomain, MSCKErrorCodes) {
+    MSCKError_Unknown = 0,
+    MSCKError_UnknnownItem,
+    MSCKError_PartialFailureError,
+    MSCKError_ServerRecordChanged,
+    MSCKError_ManateeUnavailable,
+    MSCKError_ManateeIdentity,
+    MSCKError_ThrottledError,
+    MSCKError_ServerChangeTokenExpired,
+    MSCKError_InternalError,
+    MSCKError_PrivateUnsyncedKeychain
+};
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h	2020-06-18 10:43:37.000000000 -0400
@@ -0,0 +1,41 @@
+//
+//  MSServiceAccount.h
+//  MediaSetup
+//
+//  Created by Veena Rajan on 2/10/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0), tvos(14.0)) API_UNAVAILABLE(macosx, watchos)
+@interface MSServiceAccount : NSObject
+
+- (instancetype)initWithServiceName:(NSString *)serviceName accountName:(NSString *)accountName NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, copy, readonly) NSString *serviceName;
+@property (nonatomic, copy, readonly) NSString *accountName;
+
+/// clientID is used to create a HTTP Basic auth for a token request and should be unique for an account, though it can also be unique per registration.
+@property (nonatomic, copy, readwrite, nullable) NSString *clientID;
+
+/// clientSecret is used to create a HTTP Basic auth for a token request and is a freeform string that may be a hash, but not a plaintext password
+@property (nonatomic, copy, readwrite, nullable) NSString *clientSecret;
+
+/// configurationURL is a URL to the configuration endpoint of the CloudExtension instance servicing this account. The configuration is retrieved with the Oauth2 Bearer token.
+@property (nonatomic, copy, readwrite, nullable) NSURL *configurationURL;
+
+/// authorizationTokenURL is an OAuth 2.0 token service endpoint that can provide a Bearer token for retrieving configuration.
+@property (nonatomic, copy, readwrite, nullable) NSURL *authorizationTokenURL;
+
+/// authorizationScope is an optional OAuth 2.0 scope parameter provided when requesting a token.
+@property (nonatomic, copy, readwrite, nullable) NSString *authorizationScope;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupViewController.h	2020-06-18 10:43:37.000000000 -0400
@@ -0,0 +1,32 @@
+//
+//  MSSetupViewController.h
+//  MediaSetup
+//
+//  Created by Alex Sanciangco on 2/7/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MSServiceAccount;
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macosx, watchos, tvos)
+@interface MSSetupViewController : UIViewController
+
+/// The `serviceAccount` object associated with this view controller.
+@property (nonatomic, copy, readonly) MSServiceAccount *serviceAccount;
+
+///	Creates a view controller for setting up the service represented by the provided serviceAccount object.
+/// Clients should `present` this view controller modally from the hosting view controller.
+- (instancetype)initWithServiceAccount:(MSServiceAccount *_Nonnull)serviceAccount NS_DESIGNATED_INITIALIZER;
+
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;
+- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaService.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaService.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaService.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaService.h	2020-06-18 10:43:37.000000000 -0400
@@ -0,0 +1,41 @@
+//
+//  MediaService.h
+//  MediaSetup
+//
+//  Created by Veena Rajan on 1/28/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class MSServiceAccount;
+
+typedef NS_ENUM(NSUInteger, MSPropertyType) {
+    MSPropertyType_ListeningHistory = 0
+};
+
+@interface MediaService : NSObject <NSSecureCoding, NSCopying>
+
+- (instancetype _Null_unspecified)init NS_UNAVAILABLE;
+- (instancetype _Nullable)initWithServiceAccount:(MSServiceAccount *_Nonnull)serviceAccount
+								bundleIdentifier:(NSString *_Nonnull)bundleID
+										   error:(NSError *_Nullable *_Nullable)error NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, copy, readonly, nonnull) NSString *serviceName;
+@property (nonatomic, copy, readonly, nonnull) NSString *bundleIdentifier;
+
+/// email address or username
+@property (nonatomic, copy, readonly, nonnull) NSString *accountName;
+
+/// we do not support removing AppleMusic.
+@property (nonatomic, readonly, getter=isServiceRemovable) BOOL serviceRemovable;
+
+/*!
+ @see Check MediaServiceConfiguration for Methods
+ */
+@property (nonatomic, readonly) BOOL updateListeningHistoryEnabled;
+
+/// Local file URL of the Service Icon
+@property (nonatomic, strong, readonly, nonnull) NSURL *iconImageURL;
+
+@end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaServiceConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaServiceConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaServiceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaServiceConfiguration.h	2020-06-18 10:43:37.000000000 -0400
@@ -0,0 +1,107 @@
+//
+//  MediaServiceConfiguration.h
+//  MediaSetup
+//
+//  Created by Veena Rajan on 1/28/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class MediaService;
+@class HMHome;
+
+/**
+ Requires entitlement - com.apple.mediasetupd.client
+ lookup mach service name - com.apple.mediasetupd.server
+ */
+
+@protocol MediaServiceConnectionDelegate <NSObject>
+- (void)connectionInterrupted;
+- (void)connectionInvalidated;
+@end
+
+@protocol MediaServiceUpdatedDelegate <MediaServiceConnectionDelegate>
+@optional
+- (void)serviceSettingDidUpdate:(MediaService *)service homeUserID:(NSUUID *)homeUserID;
+- (void)userDidRemoveService:(MediaService *)service homeUserID:(NSUUID *)homeUserID;
+@end
+
+@interface MediaServiceConfiguration : NSObject
+
+/*!
+ @brief Initializing the service configuration on a specified queue.
+ @discussion The Queue has to non-null.
+ The result of passing NULL in this parameter is undefined.
+ */
+- (instancetype)initWithQueue:(dispatch_queue_t)queue;
+
+/*!
+ @brief Calling this defaults to using main queue
+ */
+
++ (MediaServiceConfiguration *)sharedInstance;
+
+/*!
+ @brief Dispatch queue to invoke the handlers on.
+ */
+@property (nonatomic, strong, readwrite) dispatch_queue_t queue;
+
+@property (nonatomic, weak) id <MediaServiceUpdatedDelegate> delegate;
+
+/*!
+ @brief Lists all the possible services enabled in that home
+ */
+- (void)getAvailableServices:(HMHome *)home completion:(void (^)(NSArray<MediaService *> *mediaServices, NSError *error))completion API_AVAILABLE(ios(14.0), tvos(14.0))API_UNAVAILABLE(macosx, watchos);
+
+/*!
+ @brief Update the value of the current default service
+ */
+- (void)updateDefaultMediaService:(MediaService *)mediaService forHome:(HMHome *)home completion:(void (^)(BOOL success, NSError *error))completion API_AVAILABLE(ios(14.0), tvos(14.0))API_UNAVAILABLE(macosx, watchos);
+
+/*!
+ @brief Remove the specified music service from Home
+ */
+- (void)removeServiceFromHome:(MediaService *)mediaService fromHome:(HMHome *)home completion:(void (^)(BOOL success, NSError *error))completion API_AVAILABLE(ios(14.0), tvos(14.0))API_UNAVAILABLE(macosx, watchos);
+
+/*!
+ @brief Returns the default service for user in particular home
+ */
+- (void)getDefaultMediaService:(HMHome *)home completion:(void (^)(MediaService *mediaService, NSError *error))completion API_AVAILABLE(ios(14.0))API_UNAVAILABLE(macosx, watchos, tvos);
+
+/*!
+ @brief Returns the default music service for all users in current home
+ @param completion - Dictionary of homeUserID to DefaultMusicService
+ */
+- (void)getDefaultMediaServiceForAllUsers:(void (^)(NSDictionary<NSString *, MediaService *> *defaultMediaService, NSError *error))completion API_AVAILABLE(tvos(14.0))API_UNAVAILABLE(ios, macosx, watchos);
+
+/*!
+ @brief Returns the resolved service and which user it belongs to
+ @param serviceBundleID bundleIdentifier of the service the user is requesting
+ @param sharedUserID sharedUserID of the user speaking
+ @param completion a completionHandler with the bundle identifier of the resolved service, and sharedUserID resolved user with an error if any
+ @discussion The sharedUserID will be nil if the resolved user is the same as the identified user.
+ We honor the user if they have specified a particular service name.
+ If we don't find the service in the services configured in the home, we return an error @c MSError_ServiceMissingFromHome.
+ If the user did not specify a service name in the request, we return the default service.
+ 
+ This resolution logic also checks for the validity of the user's Apple Music subscription. If they don't have a valid service we look for another service/user to play from.
+ 
+ The hierarchy user account checks : Speaker, Default Account User, Home Owner and any other member in the home.
+ */
+
+- (void)getResolvedServiceAndUser:(NSString *)serviceBundleID sharedUserID:(NSString *)sharedUserID completion:(void (^)(NSString *resolvedServiceBundleID, NSString *resolvedSharedUserID, NSError *error))completion API_AVAILABLE(tvos(14.0))API_UNAVAILABLE(ios, macosx, watchos);
+
+@end
+
+@interface MediaServiceConfiguration (MediaService)
+
+/*!
+ @brief Modify attributes on a service
+ @param options - A dictionary of the Property (enum value) that needs to be updated with bool value
+ @see MediaService.h for configurable options
+ */
+
+- (void)updateProperty:(MediaService *)mediaService forHome:(HMHome *)home withOptions:(NSDictionary<NSNumber *, NSNumber *> *)options completion:(void (^)(BOOL success, NSError *error))completion API_AVAILABLE(ios(14.0))API_UNAVAILABLE(macosx, watchos, tvos);
+
+@end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h	2020-06-18 10:43:37.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  MediaSetup.h
+//  MediaSetup
+//
+//  Created by Veena Rajan on 1/28/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+//! Project version number for MediaSetup.
+FOUNDATION_EXPORT double MediaSetupVersionNumber;
+
+//! Project version string for MediaSetup.
+FOUNDATION_EXPORT const unsigned char MediaSetupVersionString[];
+
+#import <MediaSetup/MSServiceAccount.h>
+#import <MediaSetup/MSSetupViewController.h>
+
+// TODO: Remove these once clients have adopted `MediaSetup_Private`.
+#import <MediaSetup/MSConstants.h>
+#import <MediaSetup/MSErrors.h>
+
+#import <MediaSetup/MediaService.h>
+#import <MediaSetup/MediaServiceConfiguration.h>
+// END TODO

```