# MediaSetup.framework
https://github.com/xamarin/xamarin-macios/pull/9087

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSConstants.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSConstants.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSConstants.h	2020-06-18 10:43:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSConstants.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,20 +0,0 @@
-//
-//  MSConstants.h
-//  MediaSetup
-//
-//  Created by Veena Rajan on 1/30/20.
-//  Copyright © 2020 Apple. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-/// Darwin notification posted for service updates.
-extern NSString *const kMediaSetupServicesChanged;
-
-/// Developer Access Entitlement
-extern NSString *const kMediaSetupInterfaceEntitlementKey;
-extern NSString *const kMediaSetupTestingProfileDefaultsIdentifier;
-
-/// XPC connection constants
-extern NSString *const kMediaSetupMachServiceName;
-extern NSString *const kMediaSetupServiceEntitlement;
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSErrors.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSErrors.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSErrors.h	2020-06-18 10:43:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSErrors.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,53 +0,0 @@
-//
-//  MSErrors.h
-//  MediaSetup
-//
-//  Created by Veena Rajan on 2/2/20.
-//  Copyright © 2020 Apple. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-extern NSErrorDomain const MSErrorDomain;
-extern NSErrorDomain const MSServiceSetupErrorDomain;
-extern NSErrorDomain const MSCloudKitErrorDomain;
-
-extern NSErrorUserInfoKey const MSUserInfoErrorStringKey;
-
-typedef NS_ERROR_ENUM(MSErrorDomain, MSErrorCodes) {
-    MSError_ConnectionError = 0,
-    MSError_InvalidAttributeError,
-    MSError_InvalidServiceError,
-    MSError_InvalidHomeError,
-    MSError_InvalidHomeUserError,
-    MSError_ServiceMissingFromHome,
-    MSError_InvalidNowPlayingInfo,
-    MSError_MissingPublicDatabaseInfoForService,
-};
-
-typedef NS_ERROR_ENUM(MSServiceSetupErrorDomain, MSServiceSetupErrorCodes) {
-    MSServiceSetupError_ServiceName = 0,
-    MSServiceSetupError_AccountName,
-    MSServiceSetupError_ClientID,
-    MSServiceSetupError_ClientSecret,
-    MSServiceSetupError_IconImageURL,
-    MSServiceSetupError_ConfigURL,
-    MSServiceSetupError_SetUpContext,
-    MSServiceSetupError_AuthURL,
-    MSServiceSetupError_BundleIdentifier,
-    MSServiceSetupError_ServiceIdentifier
-};
-
-typedef NS_ERROR_ENUM(MSErrorDomain, MSCKErrorCodes) {
-    MSCKError_Unknown = 0,
-    MSCKError_UnknnownItem,
-    MSCKError_PartialFailureError,
-    MSCKError_ServerRecordChanged,
-    MSCKError_ManateeUnavailable,
-    MSCKError_ManateeIdentity,
-    MSCKError_ThrottledError,
-    MSCKError_ServerChangeTokenExpired,
-    MSCKError_InternalError,
-    MSCKError_PrivateUnsyncedKeychain
-};
-
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h	2020-06-18 10:43:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h	2020-07-01 15:14:29.000000000 -0400
@@ -2,7 +2,6 @@
 //  MSServiceAccount.h
 //  MediaSetup
 //
-//  Created by Veena Rajan on 2/10/20.
 //  Copyright © 2020 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupSession.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupSession.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupSession.h	2020-07-01 15:14:29.000000000 -0400
@@ -0,0 +1,43 @@
+//
+//  MSSetupSession.h
+//  MediaSetup
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MSServiceAccount;
+
+typedef UIWindow * MSPresentationAnchor;
+
+@protocol MSAuthenticationPresentationContext <NSObject>
+
+/// The anchor to present the interface in
+- (_Nullable MSPresentationAnchor) presentationAnchor;
+
+@end
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macosx, watchos, tvos)
+@interface MSSetupSession : NSObject
+
+- (instancetype _Null_unspecified)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/// Initialize a new setup session with the service account to add
+- (instancetype)initWithServiceAccount:(MSServiceAccount *)serviceAccount;
+
+/// Presents user with options to add service to home. Returns true if presented successfully, false otherwise
+- (BOOL) startWithError:(NSError * _Nullable * _Nullable)error;
+
+/// A context to provide the session with anchor for presentation. See MSAuthenticationPresentationContext protocol
+@property (nonatomic, weak) _Nullable id<MSAuthenticationPresentationContext> presentationContext;
+
+/// The account used to initialize the session
+@property (nonatomic, strong, readonly) MSServiceAccount * account;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupViewController.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupViewController.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupViewController.h	2020-06-18 10:43:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSSetupViewController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,32 +0,0 @@
-//
-//  MSSetupViewController.h
-//  MediaSetup
-//
-//  Created by Alex Sanciangco on 2/7/20.
-//  Copyright © 2020 Apple. All rights reserved.
-//
-
-#import <UIKit/UIKit.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class MSServiceAccount;
-
-API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macosx, watchos, tvos)
-@interface MSSetupViewController : UIViewController
-
-/// The `serviceAccount` object associated with this view controller.
-@property (nonatomic, copy, readonly) MSServiceAccount *serviceAccount;
-
-///	Creates a view controller for setting up the service represented by the provided serviceAccount object.
-/// Clients should `present` this view controller modally from the hosting view controller.
-- (instancetype)initWithServiceAccount:(MSServiceAccount *_Nonnull)serviceAccount NS_DESIGNATED_INITIALIZER;
-
-- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;
-- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaService.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaService.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaService.h	2020-06-18 10:43:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaService.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,41 +0,0 @@
-//
-//  MediaService.h
-//  MediaSetup
-//
-//  Created by Veena Rajan on 1/28/20.
-//  Copyright © 2020 Apple. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-@class MSServiceAccount;
-
-typedef NS_ENUM(NSUInteger, MSPropertyType) {
-    MSPropertyType_ListeningHistory = 0
-};
-
-@interface MediaService : NSObject <NSSecureCoding, NSCopying>
-
-- (instancetype _Null_unspecified)init NS_UNAVAILABLE;
-- (instancetype _Nullable)initWithServiceAccount:(MSServiceAccount *_Nonnull)serviceAccount
-								bundleIdentifier:(NSString *_Nonnull)bundleID
-										   error:(NSError *_Nullable *_Nullable)error NS_DESIGNATED_INITIALIZER;
-
-@property (nonatomic, copy, readonly, nonnull) NSString *serviceName;
-@property (nonatomic, copy, readonly, nonnull) NSString *bundleIdentifier;
-
-/// email address or username
-@property (nonatomic, copy, readonly, nonnull) NSString *accountName;
-
-/// we do not support removing AppleMusic.
-@property (nonatomic, readonly, getter=isServiceRemovable) BOOL serviceRemovable;
-
-/*!
- @see Check MediaServiceConfiguration for Methods
- */
-@property (nonatomic, readonly) BOOL updateListeningHistoryEnabled;
-
-/// Local file URL of the Service Icon
-@property (nonatomic, strong, readonly, nonnull) NSURL *iconImageURL;
-
-@end
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaServiceConfiguration.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaServiceConfiguration.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaServiceConfiguration.h	2020-06-18 10:43:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaServiceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,107 +0,0 @@
-//
-//  MediaServiceConfiguration.h
-//  MediaSetup
-//
-//  Created by Veena Rajan on 1/28/20.
-//  Copyright © 2020 Apple. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-@class MediaService;
-@class HMHome;
-
-/**
- Requires entitlement - com.apple.mediasetupd.client
- lookup mach service name - com.apple.mediasetupd.server
- */
-
-@protocol MediaServiceConnectionDelegate <NSObject>
-- (void)connectionInterrupted;
-- (void)connectionInvalidated;
-@end
-
-@protocol MediaServiceUpdatedDelegate <MediaServiceConnectionDelegate>
-@optional
-- (void)serviceSettingDidUpdate:(MediaService *)service homeUserID:(NSUUID *)homeUserID;
-- (void)userDidRemoveService:(MediaService *)service homeUserID:(NSUUID *)homeUserID;
-@end
-
-@interface MediaServiceConfiguration : NSObject
-
-/*!
- @brief Initializing the service configuration on a specified queue.
- @discussion The Queue has to non-null.
- The result of passing NULL in this parameter is undefined.
- */
-- (instancetype)initWithQueue:(dispatch_queue_t)queue;
-
-/*!
- @brief Calling this defaults to using main queue
- */
-
-+ (MediaServiceConfiguration *)sharedInstance;
-
-/*!
- @brief Dispatch queue to invoke the handlers on.
- */
-@property (nonatomic, strong, readwrite) dispatch_queue_t queue;
-
-@property (nonatomic, weak) id <MediaServiceUpdatedDelegate> delegate;
-
-/*!
- @brief Lists all the possible services enabled in that home
- */
-- (void)getAvailableServices:(HMHome *)home completion:(void (^)(NSArray<MediaService *> *mediaServices, NSError *error))completion API_AVAILABLE(ios(14.0), tvos(14.0))API_UNAVAILABLE(macosx, watchos);
-
-/*!
- @brief Update the value of the current default service
- */
-- (void)updateDefaultMediaService:(MediaService *)mediaService forHome:(HMHome *)home completion:(void (^)(BOOL success, NSError *error))completion API_AVAILABLE(ios(14.0), tvos(14.0))API_UNAVAILABLE(macosx, watchos);
-
-/*!
- @brief Remove the specified music service from Home
- */
-- (void)removeServiceFromHome:(MediaService *)mediaService fromHome:(HMHome *)home completion:(void (^)(BOOL success, NSError *error))completion API_AVAILABLE(ios(14.0), tvos(14.0))API_UNAVAILABLE(macosx, watchos);
-
-/*!
- @brief Returns the default service for user in particular home
- */
-- (void)getDefaultMediaService:(HMHome *)home completion:(void (^)(MediaService *mediaService, NSError *error))completion API_AVAILABLE(ios(14.0))API_UNAVAILABLE(macosx, watchos, tvos);
-
-/*!
- @brief Returns the default music service for all users in current home
- @param completion - Dictionary of homeUserID to DefaultMusicService
- */
-- (void)getDefaultMediaServiceForAllUsers:(void (^)(NSDictionary<NSString *, MediaService *> *defaultMediaService, NSError *error))completion API_AVAILABLE(tvos(14.0))API_UNAVAILABLE(ios, macosx, watchos);
-
-/*!
- @brief Returns the resolved service and which user it belongs to
- @param serviceBundleID bundleIdentifier of the service the user is requesting
- @param sharedUserID sharedUserID of the user speaking
- @param completion a completionHandler with the bundle identifier of the resolved service, and sharedUserID resolved user with an error if any
- @discussion The sharedUserID will be nil if the resolved user is the same as the identified user.
- We honor the user if they have specified a particular service name.
- If we don't find the service in the services configured in the home, we return an error @c MSError_ServiceMissingFromHome.
- If the user did not specify a service name in the request, we return the default service.
- 
- This resolution logic also checks for the validity of the user's Apple Music subscription. If they don't have a valid service we look for another service/user to play from.
- 
- The hierarchy user account checks : Speaker, Default Account User, Home Owner and any other member in the home.
- */
-
-- (void)getResolvedServiceAndUser:(NSString *)serviceBundleID sharedUserID:(NSString *)sharedUserID completion:(void (^)(NSString *resolvedServiceBundleID, NSString *resolvedSharedUserID, NSError *error))completion API_AVAILABLE(tvos(14.0))API_UNAVAILABLE(ios, macosx, watchos);
-
-@end
-
-@interface MediaServiceConfiguration (MediaService)
-
-/*!
- @brief Modify attributes on a service
- @param options - A dictionary of the Property (enum value) that needs to be updated with bool value
- @see MediaService.h for configurable options
- */
-
-- (void)updateProperty:(MediaService *)mediaService forHome:(HMHome *)home withOptions:(NSDictionary<NSNumber *, NSNumber *> *)options completion:(void (^)(BOOL success, NSError *error))completion API_AVAILABLE(ios(14.0))API_UNAVAILABLE(macosx, watchos, tvos);
-
-@end
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h	2020-06-18 10:43:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MediaSetup.h	2020-07-01 15:14:29.000000000 -0400
@@ -2,7 +2,6 @@
 //  MediaSetup.h
 //  MediaSetup
 //
-//  Created by Veena Rajan on 1/28/20.
 //  Copyright © 2020 Apple. All rights reserved.
 //
 
@@ -15,12 +14,4 @@
 FOUNDATION_EXPORT const unsigned char MediaSetupVersionString[];
 
 #import <MediaSetup/MSServiceAccount.h>
-#import <MediaSetup/MSSetupViewController.h>
-
-// TODO: Remove these once clients have adopted `MediaSetup_Private`.
-#import <MediaSetup/MSConstants.h>
-#import <MediaSetup/MSErrors.h>
-
-#import <MediaSetup/MediaService.h>
-#import <MediaSetup/MediaServiceConfiguration.h>
-// END TODO
+#import <MediaSetup/MSSetupSession.h>

```