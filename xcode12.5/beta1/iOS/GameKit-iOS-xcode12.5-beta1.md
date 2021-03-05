# GameKit.framework
https://github.com/xamarin/xamarin-macios/pull/10789

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h	2021-01-08 12:20:51.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h	2021-01-28 15:07:34.000000000 -0500
@@ -45,4 +45,8 @@
     GKErrorNotAuthorized                        = 32,
     GKErrorConnectionTimeout                    = 33,
     GKErrorAPIObsolete                          = 34,
+    
+    GKErrorFriendListDescriptionMissing         = 100,
+    GKErrorFriendListRestricted                 = 101,
+    GKErrorFriendListDenied                     = 102,
 };
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h	2021-01-08 12:25:46.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h	2021-01-28 15:14:17.000000000 -0500
@@ -7,7 +7,7 @@
 
 #import <TargetConditionals.h>
 
-#if TARGET_OS_IPHONE
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
 #import <UIKit/UIKit.h>
 #else
 #import <AppKit/AppKit.h>
@@ -18,7 +18,7 @@
 
 
 /// Standard view controller for sending friend requests to other players. Present modally from the top view controller.
-#if TARGET_OS_IPHONE
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
 NS_ASSUME_NONNULL_BEGIN
 
 NS_CLASS_DEPRECATED(10_8, 10_12, 4_2, 10_0) 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2021-01-08 12:25:47.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2021-01-28 15:10:40.000000000 -0500
@@ -136,12 +136,119 @@
 
 @interface GKLocalPlayer (Obsoleted)
 /** This method is obsolete. It will never be invoked and its implementation does nothing***/
-- (void)loadFriendsWithCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable friendIDs, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This is never invoked and its implementation does nothing, use loadRecentPlayersWithCompletionHandler: instead") ;
+- (void)loadFriendsWithCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable friendIDs, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This is never invoked and its implementation does nothing, use loadRecentPlayersWithCompletionHandler: instead")  NS_SWIFT_NAME(loadFriendsObsoleted(completionHandler:));;
 
 /** This property is obsolete. ***/
 @property(nonatomic, readonly, nullable, retain) NSArray<NSString *> *friends NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, " This property is obsolete, Use loadFriendPlayersWithCompletionHandler: instead") ; // Array of player identifiers of friends for the local player. Not valid until loadFriendsWithCompletionHandler: has completed.
 @end
 
+NS_ASSUME_NONNULL_BEGIN
+typedef NS_ENUM(NSInteger, GKFriendsAuthorizationStatus) {
+    // User has not yet made a choice with regards to this application.
+    // A call to loadFriendsListWithHandler: in this state will result
+    // into a prompt that might pause your application.
+    GKFriendsAuthorizationStatusNotDetermined = 0,
+
+    // This application is not authorized to use friend list data.  Due
+    // to active restrictions on friend list data, the user cannot change
+    // this status, and may not have personally denied authorization.
+    // If you have previously collected data for this player's friend list,
+    // You should delete the data collected on your end.
+    GKFriendsAuthorizationStatusRestricted,
+
+    // User has explicitly denied this application access to friend list data,
+    // or global friend list access are disabled in Settings.
+    GKFriendsAuthorizationStatusDenied,
+
+    // User has authorized this application to access friend list data.
+    // A call to loadFriends: will return the player's
+    // friend list via a completion block
+    GKFriendsAuthorizationStatusAuthorized,
+}API_AVAILABLE(ios(14.5), macos(11.3), tvos(14.5), watchos(7.3));
+
+@interface GKLocalPlayer (FriendsList)
+
+/*
+ *  loadFriendsAuthorizationStatus:
+ *
+ *  Discussion:
+ *      Calling this will asynchronously load the current friend list authorization status
+ *      of calling application.
+ *      There may be an server call involve so there could be some slight delay
+ *      in getting the authorization status via handler block.
+ *      Calls handler when finished. Error will be nil on success.
+ *
+ *      Possible reasons for error:
+ *          - Communication error with server.
+ *          - NSGKFriendListUsageDescription missing from your Info.plist
+ *          - User is not online
+ *          - Unauthenticated player
+ */
+- (void)loadFriendsAuthorizationStatus:(void(^)(GKFriendsAuthorizationStatus authorizationStatus, NSError * __nullable error))completionHandler API_AVAILABLE(ios(14.5), macos(11.3), tvos(14.5), watchos(7.3));
+
+/*
+ *  loadFriends:
+ *
+ *  Discussion:
+ *      Calling this method will asynchronously load the player Game Center's
+ *      friend list scoped to the calling application.
+ *      Calls handler when finished.
+ *
+ *      When -loadFriendsAuthorizationStatus == GKFriendsAuthorizationStatusNotDetermined or
+ *      GKFriendsAuthorizationStatusRemoved, calling this method will trigger a
+ *      prompt to request friend list authorization from the user.
+ *
+ *      When -loadFriendsAuthorizationStatus == GKFriendsAuthorizationStatusAuthorized,
+ *      This method will return an array of GKPlayers which have agreed to share their
+ *      friend list with the calling application based on the same bundleID.
+ *
+ *      The NSGKFriendListUsageDescription key must be specified in your
+ *      Info.plist; otherwise, GKErrorFriendListUsageDescriptionMissing will be returned,
+ *      as your app will be assumed not to support friend list.
+ 
+ *      Possible reasons for error:
+ *          - Communication error with server.
+ *          - AuthorizationStatus != GKFriendsAuthorizationStatusAuthorized
+ *          - NSGKFriendListUsageDescription missing from your Info.plist
+ *          - User is not online
+ *          - Unauthenticated player
+ */
+- (void)loadFriends:(void(^)(NSArray<GKPlayer *> * __nullable friends, NSError * __nullable error))completionHandler API_AVAILABLE(ios(14.5), macos(11.3), tvos(14.5), watchos(7.3));
+
+/*
+ *  loadFriendsWithIdentifiers:completionHandler:
+ *
+ *  Discussion:
+ *      Calling this method will asynchronously return a list of GKPlayers to the provided
+ *      scoped identifiers (gamePlayerID or teamPlayerID) that you can use to interact with
+ *      GameKit framework.
+ *      Calls handler when finished.
+ *
+ *      When -loadFriendsAuthorizationStatus == GKFriendsAuthorizationStatusNotDetermined or
+ *      GKFriendsAuthorizationStatusRemoved, calling this method will trigger a
+ *      prompt to request friend list authorization from the user.
+ *
+ *      This method accepts gamePlayerID or teamPlayerID, and if the identifier
+ *      is valid, we will return a GKPlayer object correspond to that identifier.
+ *
+ *      No GKPlayer object will be returned for invalid identifiers. If all supplied
+ *      identifiers are invalid, and empty array will be returned.
+ *
+ *      If a player's friend revoke the friend list authorization for your application,
+ *      we will no longer return the GKPlayer object and you should delete the data
+ *      you've collected for the player with gamePlayerID or teamPlayerID on your end.
+ *
+ *      Possible reasons for error:
+ *          - Communication error with server.
+ *          - AuthorizationStatus != GKFriendsAuthorizationStatusAuthorized
+ *          - NSGKFriendListUsageDescription missing from your Info.plist
+ *          - Unauthenticated player
+ *          - User is not online
+ */
+- (void)loadFriendsWithIdentifiers:(NSArray<NSString *> *)identifiers completionHandler:(void(^)(NSArray<GKPlayer *> * __nullable friends, NSError * __nullable error))completionHandler API_AVAILABLE(ios(14.5), macos(11.3), tvos(14.5), watchos(7.3)) NS_SWIFT_NAME(loadFriends(identifiedBy:completionHandler:));
+@end
+NS_ASSUME_NONNULL_END
+
 
 #import <GameKit/GKLocalPlayer.h>
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPeerPickerController.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPeerPickerController.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPeerPickerController.h	2021-01-08 12:23:43.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPeerPickerController.h	2021-01-28 15:14:17.000000000 -0500
@@ -63,10 +63,7 @@
  You must provide a delegate that conforms to the GKPeerPickerControllerDelegate protocol in order to use this class. After the user interface starts, this class notifies your delegate of the user’s actions.
  */
 NS_CLASS_DEPRECATED_IOS(3_0, 7_0, "Use MCBrowserViewController from the MultipeerConnectivity framework") 
-@interface GKPeerPickerController : NSObject {
-@private
-	id _picker;
-}
+@interface GKPeerPickerController : NSObject
 
 /* An integer bit mask that determines what connection types are supported by the application, and displays system-supplied UI as appropriate. 
  
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h	2021-01-08 12:23:45.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h	2021-01-28 15:14:18.000000000 -0500
@@ -22,20 +22,13 @@
 
 @interface GKPlayer : GKBasePlayer
 
-/// Load the Game Center players for the playerIDs provided. Error will be nil on success.
-/// Possible reasons for error:
-/// 1. Unauthenticated local player
-/// 2. Communications failure
-/// 3. Invalid player identifier
-+ (void)loadPlayersForIdentifiers:(nonnull NSArray<NSString *> *)identifiers withCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable players, NSError * __nullable error))completionHandler;
-
 ///  This convenience method checks if the gamePlayerID and the teamPlayerID (scopedIDs) are persistent or unique for the instantiation of this app.
 - (BOOL)scopedIDsArePersistent API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
-///  This is the local player's unique and persistent ID that is scoped to this application. For non-local players, this ID is unique for this instantiation of this app.
+///  This is the player's unique and persistent ID that is scoped to this application.
 @property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *gamePlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
 
-///  This is the local player's unique and persistent ID that is scoped to the Apple Store Connect Team identifier of this application. For non-local players, this ID is unique for this instantiation of this app.
+///  This is the player's unique and persistent ID that is scoped to the Apple Store Connect Team identifier of this application.
 @property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *teamPlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
 
 /// This is player's alias to be displayed. The display name may be very long, so be sure to use appropriate string truncation API when drawing.
@@ -80,4 +73,11 @@
 
 @property(readonly, NS_NONATOMIC_IOSONLY)          BOOL         isFriend NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use -[GKLocalPlayer loadFriendPlayers...]") ;    // True if this player is a friend of the local player
 @property(readonly, nonnull, retain, NS_NONATOMIC_IOSONLY)  NSString *playerID GK_API_DEPRECATED( "use the teamPlayerID property to identify a player",ios(4.1,13.0),tvos(9.0,13.0),macosx(10.8,10.15));
+
+/// Load the Game Center players for the playerIDs provided. Error will be nil on success.
+/// Possible reasons for error:
+/// 1. Unauthenticated local player
+/// 2. Communications failure
+/// 3. Invalid player identifier
++ (void)loadPlayersForIdentifiers:(nonnull NSArray<NSString *> *)identifiers withCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable players, NSError * __nullable error))completionHandler GK_API_DEPRECATED( "use GKLocalPlayer.loadFriendsWithIdentifiers to load a friend's GKPlayer object.",ios(4.1,14.5),tvos(9.0,14.5),macosx(10.8,11.3), watchos(3.0,7.4));
 @end
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChatService.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChatService.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChatService.h	2020-11-30 07:07:25.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChatService.h	2021-01-29 12:54:45.000000000 -0500
@@ -102,10 +102,7 @@
 
 // GKVoiceChatService provides voice chat capabilities depending on your networking situation.
 NS_CLASS_DEPRECATED_IOS(3_0, 7_0, "Use GKVoiceChat instead") 
-@interface GKVoiceChatService : NSObject {
-    @private
-    id _voiceChatService;
-}
+@interface GKVoiceChatService : NSObject
 
 + (GKVoiceChatService *)defaultVoiceChatService;
 

```