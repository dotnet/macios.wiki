#GameKit.framework
https://github.com/xamarin/xamarin-macios/pull/9126

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAccessPoint.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAccessPoint.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAccessPoint.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAccessPoint.h	2020-06-18 10:47:28.000000000 -0400
@@ -0,0 +1,71 @@
+//
+//  GKAccessPoint.h
+//  GameCenterUI
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <TargetConditionals.h>
+
+#import <GameKit/GKGameCenterViewController.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// This is a class that puts up an access point widget for GameCenterViewController that floats over the game UI.  By default it appears in the top/leading corner (upper left on LTR systems) and shows just the local player avatar in a small circular dot.  If the user taps on this it will present the game center view controller.  If the user is not signed in it will show text offering to sign into GameCenter.
+
+#if TARGET_OS_OSX && !TARGET_OS_MACCATALYST
+@class NSWindow;
+#else
+@class UIWindow;
+#endif
+
+typedef NS_ENUM(NSInteger, GKAccessPointLocation) {
+    GKAccessPointLocationTopLeading,
+    GKAccessPointLocationTopTrailing,
+    GKAccessPointLocationBottomLeading,
+    GKAccessPointLocationBottomTrailing
+} NS_SWIFT_NAME(GKAccessPoint.Location);
+
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface GKAccessPoint : NSObject
+
+@property (nonatomic, class, readonly) GKAccessPoint *shared;
+
+/// set this true to enable access point in your app.  Setting this will cause the access point to appear after the notification banner is presented.  If it already was presented it will appear immediately
+@property (nonatomic, assign, getter=isActive) BOOL active;
+
+/// set this on tvOS to put the accessPoint into focused mode
+@property (nonatomic, assign, getter=isFocused) BOOL focused API_AVAILABLE(tvos(14.0)) API_UNAVAILABLE(macos, ios);
+
+@property (nonatomic, readonly, getter=isVisible) BOOL visible;     /// observable property that indicates when the access point is visible.
+@property (nonatomic, readonly) BOOL isPresentingGameCenter;        /// observable property that becomes true when user taps on the access point and it is showing Game Center UI.  Will become false when it is dismissed
+
+/// Set this property to true if you wish to show the highlights for most recent acheivement, current rank on default leaderboard, etc
+@property (nonatomic, assign) BOOL showHighlights;
+
+/// These properties control the placement of the widget
+@property (nonatomic, assign) GKAccessPointLocation location;       /// specifies the location on the screen that the developer wishes to place the access point
+
+/// observable property that contains the current frame needed to display the widget
+#if TARGET_OS_OSX && !TARGET_OS_MACCATALYST
+@property (nonatomic, readonly) NSRect frameInScreenCoordinates;
+#else
+@property (nonatomic, readonly) CGRect frameInScreenCoordinates;
+#endif
+
+/// the following is a platform specific window that you wish to have the access point in.  If not set then a best attempt will be made to choose the main window of the app.
+#if TARGET_OS_OSX && !TARGET_OS_MACCATALYST
+@property (nonatomic, weak, nullable) NSWindow *parentWindow;
+#else
+@property (nonatomic, weak, nullable) UIWindow *parentWindow;
+#endif
+
+/// this lets the developer trigger the access point as if the user had touched it.  This is useful for games that use controllers or the remote on AppleTV.  the argument lets you specify a specific state (default, profile, acheivements, leaderboards) for GameCenterViewController
+- (void)triggerAccessPointWithHandler:(void (^)(void))handler NS_SWIFT_NAME(trigger(handler:));
+- (void)triggerAccessPointWithState:(GKGameCenterViewControllerState)state handler:(void (^)(void))handler NS_SWIFT_NAME(trigger(state:handler:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievement.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievement.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievement.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievement.h	2020-06-18 10:47:28.000000000 -0400
@@ -10,55 +10,61 @@
 
 @class GKPlayer;
 
-
 NS_ASSUME_NONNULL_BEGIN
 // GKAchievement represents a game achievement that the player has started or completely achieved.
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_AVAILABLE(3_0)
 
 @interface GKAchievement : NSObject <NSCoding, NSSecureCoding>
 
-// Asynchronously load all achievements for the local player
+/// Asynchronously load all achievements for the local player
 + (void)loadAchievementsWithCompletionHandler:(void (^ __nullable)(NSArray<GKAchievement *> * __nullable achievements, NSError * __nullable error))completionHandler;
 
-// Reset the achievements progress for the local player. All the entries for the local player are removed from the server. Error will be nil on success.
-//Possible reasons for error:
-// 1. Local player not authenticated
-// 2. Communications failure
+/// Reset the achievements progress for the local player. All the entries for the local player are removed from the server. Error will be nil on success.
+///Possible reasons for error:
+/// 1. Local player not authenticated
+/// 2. Communications failure
 + (void)resetAchievementsWithCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler;
 
-// Designated initializer
+/// Designated initializer
 - (instancetype)initWithIdentifier:(nullable NSString *)identifier;
 
-// Initialize the achievement for a specific player. Use to submit participant achievements when ending a turn-based match.
+/// Initialize the achievement for a specific player. Use to submit participant achievements when ending a turn-based match.
 - (instancetype)initWithIdentifier:(nullable NSString *)identifier player:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
 
 
-// Report an array of achievements to the server. Percent complete is required. Points, completed state are set based on percentComplete. isHidden is set to NO anytime this method is invoked. Date is optional. Error will be nil on success.
-// Possible reasons for error:
-// 1. Local player not authenticated
-// 2. Communications failure
-// 3. Reported Achievement does not exist
+/// Report an array of achievements to the server. Percent complete is required. Points, completed state are set based on percentComplete. isHidden is set to NO anytime this method is invoked. Date is optional. Error will be nil on success.
+/// Possible reasons for error:
+/// 1. Local player not authenticated
+/// 2. Communications failure
+/// 3. Reported Achievement does not exist
 + (void)reportAchievements:(NSArray<GKAchievement *> *)achievements withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 6_0);
 
+/// Achievement identifier
+@property(copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
+/// Required, Percentage of achievement complete.
+@property(assign, NS_NONATOMIC_IOSONLY) double percentComplete;
+/// Set to NO until percentComplete = 100.
+@property(readonly, getter=isCompleted, NS_NONATOMIC_IOSONLY) BOOL completed;
+/// Date the achievement was last reported. Read-only. Created at initialization
+@property(copy, readonly, NS_NONATOMIC_IOSONLY) NSDate *lastReportedDate;
 
-@property(copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;                     // Achievement identifier
-@property(assign, NS_NONATOMIC_IOSONLY) double percentComplete;                 // Required, Percentage of achievement complete.
-@property(readonly, getter=isCompleted, NS_NONATOMIC_IOSONLY) BOOL completed;   // Set to NO until percentComplete = 100.
-@property(copy, readonly, NS_NONATOMIC_IOSONLY) NSDate *lastReportedDate;       // Date the achievement was last reported. Read-only. Created at initialization
-
-@property(assign, NS_NONATOMIC_IOSONLY) BOOL showsCompletionBanner NS_AVAILABLE(10_8, 5_0);             // A banner will be momentarily displayed after reporting a completed achievement
+/// A banner will be momentarily displayed after reporting a completed achievement
+@property(assign, NS_NONATOMIC_IOSONLY) BOOL showsCompletionBanner NS_AVAILABLE(10_8, 5_0);
 
-// The identifier of the player that earned the achievement.
-@property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY) GKPlayer *player NS_AVAILABLE(10_10, 8_0);
+/// The identifier of the player that earned the achievement.
+@property(readonly, strong, nullable, NS_NONATOMIC_IOSONLY) GKPlayer *player NS_AVAILABLE(10_10, 8_0);
 
 @end
 
 @interface GKAchievement (Deprecated)
-
 - (void)reportAchievementWithCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use +reportAchievements:withCompletionHandler:") __TVOS_UNAVAILABLE;
-- (instancetype)initWithIdentifier:(nullable NSString *)identifier forPlayer:(NSString *)playerID NS_DEPRECATED_IOS(7_0, 8_0, "use initWithIdentifier:player:") __TVOS_UNAVAILABLE;
 @property(assign, getter=isHidden, readonly, NS_NONATOMIC_IOSONLY) BOOL hidden NS_DEPRECATED(10_8, 10_10, 4_1, 6_0, "Use isHidden on the GKAchievementDescription class instead") __TVOS_UNAVAILABLE;
-@property(readonly, copy, NS_NONATOMIC_IOSONLY) NSString *playerID NS_DEPRECATED_IOS(7_0, 8_0, "use player") __TVOS_UNAVAILABLE;
+@end
 
+@interface GKAchievement (Obsoleted)
+/*** This method is obsolete. Calling this initialiser does nothing and will return nil ***/
+- (nullable instancetype)initWithIdentifier:(nullable NSString *)identifier forPlayer:(NSString *)playerID NS_DEPRECATED_IOS(7_0, 8_0, "This is never invoked and its implementation does nothing, use initWithIdentifier:player:") __TVOS_UNAVAILABLE;
+/*** This property is obsolete. ***/
+@property(readonly, copy, nullable, NS_NONATOMIC_IOSONLY)  NSString * playerID NS_DEPRECATED_IOS(7_0, 8_0, "This will return a null string, use player instead") __TVOS_UNAVAILABLE;
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementDescription.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementDescription.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementDescription.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementDescription.h	2020-06-18 10:47:28.000000000 -0400
@@ -10,21 +10,28 @@
 
 
 NS_ASSUME_NONNULL_BEGIN
-// GKAchievementDescription is a full description of the achievement as defined before app submission in iTunes Connect.
+/// GKAchievementDescription is a full description of the achievement as defined before app submission in App Store Connect.
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_AVAILABLE(3_0)
 @interface GKAchievementDescription : NSObject <NSCoding, NSSecureCoding>
 
-// Asynchronously load all achievement descriptions
+/// Asynchronously load all achievement descriptions
 + (void)loadAchievementDescriptionsWithCompletionHandler:(void(^ __nullable)(NSArray<GKAchievementDescription *> * __nullable descriptions,NSError * __nullable error))completionHandler;
 
 @property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
-@property(nonatomic, retain, nullable, readonly) NSString *groupIdentifier NS_AVAILABLE(10_8, 6_0);       // The group identifier for the achievement, if one exists.
-@property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *title;                 // The title of the achievement.
-@property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *achievedDescription;   // The description for an unachieved achievement.
-@property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *unachievedDescription; // The description for an achieved achievement.
-@property(assign, readonly, NS_NONATOMIC_IOSONLY) NSInteger maximumPoints;         // Maximum points available for completing this achievement.
-@property(getter = isHidden, assign, readonly, NS_NONATOMIC_IOSONLY) BOOL hidden;  // Whether or not the achievement should be listed or displayed if not yet unhidden by the game.
-@property(nonatomic, getter = isReplayable, assign, readonly) BOOL replayable  NS_AVAILABLE(10_8, 6_0);  // Whether or not the achievement will be reported by the game when the user earns it again. This allows the achievement to be used for challenges when the recipient has previously earned it.
+/// The group identifier for the achievement, if one exists.
+@property(nonatomic, retain, nullable, readonly) NSString *groupIdentifier NS_AVAILABLE(10_8, 6_0);
+/// The title of the achievement.
+@property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *title;
+/// The description for an unachieved achievement.
+@property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *achievedDescription;
+/// The description for an achieved achievement.
+@property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *unachievedDescription;
+/// Maximum points available for completing this achievement.
+@property(assign, readonly, NS_NONATOMIC_IOSONLY) NSInteger maximumPoints;
+/// Whether or not the achievement should be listed or displayed if not yet unhidden by the game.
+@property(getter = isHidden, assign, readonly, NS_NONATOMIC_IOSONLY) BOOL hidden;
+/// Whether or not the achievement will be reported by the game when the user earns it again. This allows the achievement to be used for challenges when the recipient has previously earned it.
+@property(nonatomic, getter = isReplayable, assign, readonly) BOOL replayable  NS_AVAILABLE(10_8, 6_0);
 @end
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementViewController.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementViewController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,31 +0,0 @@
-//
-//  GKAchievementViewController.h
-//  Game Center
-//
-//  Copyright 2010-2020 Apple Inc. All rights reserved.
-//
-
-#if TARGET_OS_IPHONE
-#import <UIKit/UIKit.h>
-#else
-#import <AppKit/AppKit.h>
-#endif
-#import <GameKit/GKGameCenterViewController.h>
-
-@protocol GKAchievementViewControllerDelegate;
-
-// View controller that provides the standard user interface for achievements. Present modally from the top view controller.
-NS_CLASS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use GKGameCenterViewController instead") __TVOS_UNAVAILABLE
-@interface GKAchievementViewController : GKGameCenterViewController
-@property (weak, NS_NONATOMIC_IOSONLY) id<GKAchievementViewControllerDelegate> achievementDelegate;
-@end
-
-// Optional delegate
-NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use GKGameCenterViewController instead") __TVOS_UNAVAILABLE
-@protocol GKAchievementViewControllerDelegate <NSObject>
-@required
-// The achievement view has finished
-- (void)achievementViewControllerDidFinish:(GKAchievementViewController *)viewController;
-@end
-
-
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKBasePlayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKBasePlayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKBasePlayer.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKBasePlayer.h	2020-06-18 10:47:28.000000000 -0400
@@ -13,7 +13,7 @@
 
 @property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY) NSString *playerID;
 
-// This player's full name as displayed in the Game Center in-game UI. Use this when you need to display the player's name. The display name may be very long, so be sure to use appropriate string truncation API when drawing.
+/// This player's name representation as displayed in the Game Center in-game UI. Use this when you need to display the player's name. The display name may be very long, so be sure to use appropriate string truncation API when drawing.
 @property(readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *displayName;
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallenge.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallenge.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallenge.h	2020-03-06 13:50:15.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallenge.h	2020-06-18 10:47:28.000000000 -0400
@@ -7,21 +7,14 @@
 
 #import <Foundation/Foundation.h>
 #import <GameKit/GKScore.h>
+#import <GameKit/GKLeaderboardEntry.h>
+#import <GameKit/GKLeaderboardScore.h>
 #import <GameKit/GKAchievement.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if TARGET_OS_IPHONE
-@class UIViewController;
-typedef void (^GKChallengeComposeCompletionBlock)(UIViewController *composeController, BOOL didIssueChallenge, NSArray<NSString *> * __nullable sentPlayerIDs);
-#else
-@class NSViewController;
-typedef void (^GKChallengeComposeCompletionBlock)(NSViewController *composeController, BOOL didIssueChallenge, NSArray<NSString *> * __nullable sentPlayerIDs);
-#endif
-
 @class GKPlayer;
 
-
 typedef NS_ENUM(NSInteger, GKChallengeState) {
     GKChallengeStateInvalid = 0,
     GKChallengeStatePending = 1, // The challenge has been issued, but neither completed nor declined
@@ -33,41 +26,110 @@
 NS_CLASS_AVAILABLE(10_8, 6_0) __WATCHOS_PROHIBITED
 @interface GKChallenge : NSObject <NSCoding, NSSecureCoding>
 
-// Query challenges for the current game issued to the local player -- equivalent GKChallenge objects are not guaranteed to be pointer equivalent across calls, but equal GKChallenge objects will have equal hashes
+/// Query challenges for the current game issued to the local player -- equivalent GKChallenge objects are not guaranteed to be pointer equivalent across calls, but equal GKChallenge objects will have equal hashes
 + (void)loadReceivedChallengesWithCompletionHandler:(void(^ __nullable)(NSArray<GKChallenge *> * __nullable challenges, NSError * __nullable error))completionHandler;
 
-// Any GKChallenge object to be declined must be in a state of GKChallengeStatePending in order to be successfully cancelled
+/// Any GKChallenge object to be declined must be in a state of GKChallengeStatePending in order to be successfully cancelled
 - (void)decline;
 
-@property (nonatomic, readonly, nullable, copy) NSString *issuingPlayerID NS_DEPRECATED(10_8, 10_10, 6_0, 8_0, "Use issuingPlayer instead") __TVOS_UNAVAILABLE;
-@property (nonatomic, readonly, nullable, copy) NSString *receivingPlayerID NS_DEPRECATED(10_8, 10_10, 6_0, 8_0, "Use receivingPlayer instead") __TVOS_UNAVAILABLE;
-@property (nonatomic, readonly, nullable, copy) GKPlayer *issuingPlayer NS_AVAILABLE(10_10, 8_0); // The GKPlayer who issued the challenge
-@property (nonatomic, readonly, nullable, copy) GKPlayer *receivingPlayer NS_AVAILABLE(10_10, 8_0); // The GKPlayer who has received the challenge
-@property (nonatomic, readonly, assign) GKChallengeState state; // Current state of the challenge
-@property (nonatomic, readonly, retain) NSDate *issueDate; // Date the challenge was issued
-@property (nonatomic, readonly, nullable, retain) NSDate *completionDate; // Date the challenge was completed or aborted
-@property (nonatomic, readonly, nullable, copy) NSString *message; // The message sent to receivers of this challenge
+/// The GKPlayer who issued the challenge
+@property (nonatomic, readonly, nullable, copy) GKPlayer *issuingPlayer NS_AVAILABLE(10_10, 8_0);
+/// The GKPlayer who has received the challenge
+@property (nonatomic, readonly, nullable, copy) GKPlayer *receivingPlayer NS_AVAILABLE(10_10, 8_0);
+/// Current state of the challenge
+@property (nonatomic, readonly, assign) GKChallengeState state;
+/// Date the challenge was issued
+@property (nonatomic, readonly, retain) NSDate *issueDate;
+/// Date the challenge was completed or aborted
+@property (nonatomic, readonly, nullable, retain) NSDate *completionDate;
+/// The message sent to receivers of this challenge
+@property (nonatomic, readonly, nullable, copy) NSString *message;
 
 
 @end
 
+@interface GKChallenge (Obsoleted)
+/*** This property is obsolete. ***/
+@property (nonatomic, readonly, nullable, copy) NSString *issuingPlayerID NS_DEPRECATED(10_8, 10_10, 6_0, 8_0, " This property is obsolete, Use issuingPlayer instead") __TVOS_UNAVAILABLE;
+/*** This property is obsolete. ***/
+@property (nonatomic, readonly, nullable, copy) NSString *receivingPlayerID NS_DEPRECATED(10_8, 10_10, 6_0, 8_0, " This property is obsolete, Use receivingPlayer instead") __TVOS_UNAVAILABLE;
+@end
+
 NS_CLASS_AVAILABLE(10_8, 6_0) __WATCHOS_PROHIBITED
 @interface GKScoreChallenge : GKChallenge
 
-@property (nonatomic, readonly, nullable, retain) GKScore *score; // The score to meet to satisfy this challenge
+/// The score to meet to satisfy this challenge
+@property (nonatomic, readonly, nullable, retain) GKScore *score;
 @end
 
 NS_CLASS_AVAILABLE(10_8, 6_0) __WATCHOS_PROHIBITED
 @interface GKAchievementChallenge : GKChallenge
 
-@property (nonatomic, readonly, nullable, retain) GKAchievement *achievement; // The achievement to achieve to satisfy this challenge
+/// The achievement to achieve to satisfy this challenge
+@property (nonatomic, readonly, nullable, retain) GKAchievement *achievement;
 @end
 
 
-// Use the following category methods to issue GKScoreChallenges and GKAchievementChallenges to an array of playerIDs. Players may not issue challenges to themselves nor to non-friends. Please see the GameKit reference documentation for further details on these methods.
+
+/// Use the following category methods to issue GKScoreChallenges and GKAchievementChallenges to an array of playerIDs. Players may not issue challenges to themselves nor to non-friends. Please see the GameKit reference documentation for further details on these methods.
 #if !TARGET_OS_WATCH
 @interface GKScore (GKChallenge)
 
+/// Use this alternative to reportScores:withCompletionHandler: to allow only certain specific challenges to be completed. Pass nil to avoid completing any challenges.
++ (void)reportScores:(NSArray<GKScore *> *)scores withEligibleChallenges:(NSArray<GKChallenge *> *)challenges withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_10, 10_16, 6_0, 14_0, "pass GKLeaderboardScore to reportLeaderboardScores:withEligibleChallenges:withCompletionHandler instead");
+
++ (void)reportLeaderboardScores:(NSArray<GKLeaderboardScore *> *)scores withEligibleChallenges:(NSArray<GKChallenge *> *)challenges withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_16, 14_0);
+
+@end
+
+@interface GKAchievement (GKChallenge)
+
+/// Given a list of players, return a subset of that list containing only players that are eligible to receive a challenge for the achievement.
+- (void)selectChallengeablePlayers:(NSArray<GKPlayer *> *)players withCompletionHandler:(void(^ __nullable)(NSArray<GKPlayer *> * __nullable challengeablePlayers, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 8_0);
+
+/// Use this alternative to reportAchievements:withCompletionHandler: to allow only certain specific challenges to be completed. Pass nil to avoid completing any challenges.
++ (void)reportAchievements:(NSArray<GKAchievement *> *)achievements withEligibleChallenges:(NSArray<GKChallenge *> *)challenges withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0);
+
+@end
+
+@interface GKScore (GKChallengeObsoleted)
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)issueChallengeToPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message NS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "This is never invoked and its implementation does nothing, pass GKPlayers to challengeComposeControllerWithMessage:players:completionHandler: and present the view controller instead") __TVOS_UNAVAILABLE;
+@end
+
+@interface GKAchievement (GKChallengeObsoleted)
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)issueChallengeToPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message NS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "This is never invoked and its implementation does nothing, pass GKPlayers to challengeComposeControllerWithMessage:players:completionHandler: and present the view controller instead") __TVOS_UNAVAILABLE;
+
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)selectChallengeablePlayerIDs:(nullable NSArray<NSString *> *)playerIDs withCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable challengeablePlayerIDs, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 6_0, 8_0, "This is never invoked and its implementation does nothing, pass GKPlayers to selectChallengeablePlayers:") __TVOS_UNAVAILABLE;
+@end
+#endif
+
+NS_ASSUME_NONNULL_END
+
+//
+//  GKChallenge+API+UI.h
+//  GameCenterUI
+//
+
+#import <GameKit/GKChallenge.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#if TARGET_OS_IPHONE
+@class UIViewController;
+typedef void (^GKChallengeComposeCompletionBlock)(UIViewController *composeController, BOOL didIssueChallenge, NSArray<NSString *> * __nullable sentPlayerIDs);
+#else
+@class NSViewController;
+typedef void (^GKChallengeComposeCompletionBlock)(NSViewController *composeController, BOOL didIssueChallenge, NSArray<NSString *> * __nullable sentPlayerIDs);
+#endif
+
+
+
+// Use the following category methods to issue GKScoreChallenges and GKAchievementChallenges to an array of playerIDs. Players may not issue challenges to themselves nor to non-friends. Please see the GameKit reference documentation for further details on these methods.
+@interface GKScore (GKChallengeUI)
+
 // Return a challenge compose view controller with pre-selected GKPlayers and a preformatted, player-editable message. Once this view controller is displayed, and the player sends or cancels sending the challenge, the completion handler will be called. This block contains the view controller, the reason why the handler was called, as well as which (if any) GKPlayers the challenge was sent to. Present modally from the top view controller. The completion handler should dismiss the view controller.
 #if TARGET_OS_IPHONE
 - (UIViewController *)challengeComposeControllerWithMessage:(nullable NSString *)message players:(nullable NSArray<GKPlayer *> *)players completionHandler:(nullable GKChallengeComposeCompletionBlock)completionHandler NS_AVAILABLE_IOS(8_0);
@@ -75,17 +137,22 @@
 - (NSViewController *)challengeComposeControllerWithMessage:(nullable NSString *)message players:(nullable NSArray<GKPlayer *> *)players completionHandler:(nullable GKChallengeComposeCompletionBlock)completionHandler NS_AVAILABLE_MAC(10_10);
 #endif
 
-// As of iOS 7.0, this will present a challenge dialogue to the player before the challenge is actually sent. Please use challengeComposeControllerWithPlayers:message:completion: instead.
-- (void)issueChallengeToPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message NS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "pass GKPlayers to challengeComposeControllerWithMessage:players:completionHandler: and present the view controller instead") __TVOS_UNAVAILABLE;
+@end
+
+@interface GKLeaderboardEntry (GKChallengeUI)
 
-// Use this alternative to reportScores:withCompletionHandler: to allow only certain specific challenges to be completed. Pass nil to avoid completing any challenges.
-+ (void)reportScores:(NSArray<GKScore *> *)scores withEligibleChallenges:(NSArray<GKChallenge *> *)challenges withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0);
+// Return a challenge compose view controller with pre-selected GKPlayers and a preformatted, player-editable message. Once this view controller is displayed, and the player sends or cancels sending the challenge, the completion handler will be called. This block contains the view controller, the reason why the handler was called, as well as which (if any) GKPlayers the challenge was sent to. Present modally from the top view controller. The completion handler should dismiss the view controller.
+#if TARGET_OS_IPHONE
+- (UIViewController *)challengeComposeControllerWithMessage:(nullable NSString *)message players:(nullable NSArray<GKPlayer *> *)players completionHandler:(nullable GKChallengeComposeCompletionBlock)completionHandler NS_AVAILABLE_IOS(8_0);
+#else
+- (NSViewController *)challengeComposeControllerWithMessage:(nullable NSString *)message players:(nullable NSArray<GKPlayer *> *)players completionHandler:(nullable GKChallengeComposeCompletionBlock)completionHandler NS_AVAILABLE_MAC(10_10);
+#endif
 
 @end
 
-@interface GKAchievement (GKChallenge)
+@interface GKAchievement (GKChallengeUI)
 
-// If an achievement has already been earned by the receiving player, and that achievement is not marked as replayable in iTunes connect, then the challenge will not be issued to the player. If an achievement is hidden, then it will not be issued.
+// If an achievement has already been earned by the receiving player, and that achievement is not marked as replayable in App Store connect, then the challenge will not be issued to the player. If an achievement is hidden, then it will not be issued.
 
 // Return a challenge compose view controller with pre-selected GKPlayers and a preformatted, player-editable message. Once this view controller is displayed, and the player sends or cancels sending the challenge, the completion handler will be called. This block contains the view controller, the reason why the handler was called, as well as which (if any) GKPlayers the challenge was sent to. Present modally from the top view controller. The completion handler should dismiss the view controller.
 #if TARGET_OS_IPHONE
@@ -94,38 +161,25 @@
 - (NSViewController *)challengeComposeControllerWithMessage:(nullable NSString *)message players:(NSArray<GKPlayer *> *)players completionHandler:(__nullable GKChallengeComposeCompletionBlock)completionHandler NS_AVAILABLE_MAC(10_10);
 #endif
 
-// As of iOS 7.0 and Mac OS X 10.10, this will present a challenge dialogue to the player before the challenge is actually sent. Please use challengeComposeControllerWithPlayers:message:completion: instead.
-- (void)issueChallengeToPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message NS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "pass GKPlayers to challengeComposeControllerWithMessage:players:completionHandler: and present the view controller instead") __TVOS_UNAVAILABLE;
-
-// Given a list of players, return a subset of that list containing only players that are eligible to receive a challenge for the achievement.
-- (void)selectChallengeablePlayers:(NSArray<GKPlayer *> *)players withCompletionHandler:(void(^ __nullable)(NSArray<GKPlayer *> * __nullable challengeablePlayers, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 8_0);
-
-// Use this alternative to reportAchievements:withCompletionHandler: to allow only certain specific challenges to be completed. Pass nil to avoid completing any challenges.
-+ (void)reportAchievements:(NSArray<GKAchievement *> *)achievements withEligibleChallenges:(NSArray<GKChallenge *> *)challenges withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0);
-
 @end
 
-@interface GKScore (GKChallengeDeprecated)
+@interface GKScore (GKChallengeObsoletedUI)
 
 #if TARGET_OS_IPHONE
-- (nullable UIViewController *)challengeComposeControllerWithPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message completionHandler:(__nullable GKChallengeComposeCompletionBlock)completionHandler NS_DEPRECATED_IOS(7_0, 8_0, "pass GKPlayers to challengeComposeControllerWithMessage:players:") __TVOS_UNAVAILABLE;
+/*** This method is obsolete. Calling this method does nothing and will return nil ***/
+- (nullable UIViewController *)challengeComposeControllerWithPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message completionHandler:(__nullable GKChallengeComposeCompletionBlock)completionHandler NS_DEPRECATED_IOS(7_0, 8_0, "This is never invoked and its implementation does nothing, pass GKPlayers to challengeComposeControllerWithMessage:players: instead") /*rb= GameKit.unavailableForTVOS*/;
 #endif
 
-// As of iOS 7.0, this will present a challenge dialogue to the player before the challenge is actually sent. Please use challengeComposeControllerWithPlayers:message:completion: instead.
-- (void)issueChallengeToPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message NS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "pass GKPlayers to challengeComposeControllerWithMessage:players:completionHandler: and present the view controller instead") __TVOS_UNAVAILABLE;
 @end
 
-@interface GKAchievement (GKChallengeDeprecated)
-
-- (void)selectChallengeablePlayerIDs:(nullable NSArray<NSString *> *)playerIDs withCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable challengeablePlayerIDs, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 6_0, 8_0, "pass GKPlayers to selectChallengeablePlayers:") __TVOS_UNAVAILABLE;
-
-// As of iOS 7.0 and Mac OS X 10.10, this will present a challenge dialogue to the player before the challenge is actually sent. Please use challengeComposeControllerWithPlayers:message:completion: instead.
-- (void)issueChallengeToPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message NS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "pass GKPlayers to challengeComposeControllerWithMessage:players:completionHandler: and present the view controller instead") __TVOS_UNAVAILABLE;
+@interface GKAchievement (GKChallengeObsoletedUI)
 
 #if TARGET_OS_IPHONE
-- (nullable UIViewController *)challengeComposeControllerWithPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message completionHandler:(nullable GKChallengeComposeCompletionBlock)completionHandler NS_DEPRECATED_IOS(7_0, 8_0, "pass GKPlayers to challengeComposeControllerWithMessage:players:") __TVOS_UNAVAILABLE;
+/*** This method is obsolete. Calling this method does nothing and will return nil ***/
+- (nullable UIViewController *)challengeComposeControllerWithPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message completionHandler:(nullable GKChallengeComposeCompletionBlock)completionHandler NS_DEPRECATED_IOS(7_0, 8_0, "This is never invoked and its implementation does nothing, pass GKPlayers to challengeComposeControllerWithMessage:players: instead") /*rb= GameKit.unavailableForTVOS*/;
 #endif
 
 @end
-#endif
+
 NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallengeEventHandler.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallengeEventHandler.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallengeEventHandler.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallengeEventHandler.h	2020-06-18 10:47:28.000000000 -0400
@@ -8,31 +8,31 @@
 #import <Foundation/Foundation.h>
 #import <GameKit/GKChallenge.h>
 
-// GKChallengeEventHandler's delegate must implement the following protocol to be notified of challenge-related events. All of these methods are called on the main thread.
+/// GKChallengeEventHandler's delegate must implement the following protocol to be notified of challenge-related events. All of these methods are called on the main thread.
 NS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "You should instead implement the GKChallengeListener protocol and register a listener with GKLocalPlayer.") __WATCHOS_PROHIBITED __TVOS_UNAVAILABLE
 @protocol GKChallengeEventHandlerDelegate <NSObject>
 
 @optional
 
-// Called when the user taps a challenge notification banner or the "Play Now" button for a challenge inside Game Center, causing the game to launch. Also called when the user taps a challenge banner inside the game.
+/// Called when the user taps a challenge notification banner or the "Play Now" button for a challenge inside Game Center, causing the game to launch. Also called when the user taps a challenge banner inside the game.
 - (void)localPlayerDidSelectChallenge:(GKChallenge *)challenge;
 
-// If the method returns YES, a challenge banner (like an achievement or welcome banner -- not a notification center banner) is displayed when a challenge is received in-game for the local player. If NO, then no banner is displayed, and localPlayerDidSelectChallenge: will not be called for that challenge. Default behavior for non-implementing apps is YES.
+/// If the method returns YES, a challenge banner (like an achievement or welcome banner -- not a notification center banner) is displayed when a challenge is received in-game for the local player. If NO, then no banner is displayed, and localPlayerDidSelectChallenge: will not be called for that challenge. Default behavior for non-implementing apps is YES.
 - (BOOL)shouldShowBannerForLocallyReceivedChallenge:(GKChallenge *)challenge;
 
-// Called when the local player has received a challenge, triggered by a push notification from the server. Received only while the game is running.
+/// Called when the local player has received a challenge, triggered by a push notification from the server. Received only while the game is running.
 - (void)localPlayerDidReceiveChallenge:(GKChallenge *)challenge;
 
-// If the method returns YES, a challenge banner (like an achievement or welcome banner -- not a notification center banner) is displayed. If NO, then no banner is displayed. Default behavior for non-implementing apps is YES.
+/// If the method returns YES, a challenge banner (like an achievement or welcome banner -- not a notification center banner) is displayed. If NO, then no banner is displayed. Default behavior for non-implementing apps is YES.
 - (BOOL)shouldShowBannerForLocallyCompletedChallenge:(GKChallenge *)challenge;
 
-// Called when the local player has completed one of their challenges, triggered by a push notification from the server. Received only while the game is running.
+/// Called when the local player has completed one of their challenges, triggered by a push notification from the server. Received only while the game is running.
 - (void)localPlayerDidCompleteChallenge:(GKChallenge *)challenge;
 
-// If the method returns YES, a challenge banner (like an achievement or welcome banner -- not a notification center banner) is displayed. If NO, then no banner is displayed. Default behavior for non-implementing apps is YES.
+/// If the method returns YES, a challenge banner (like an achievement or welcome banner -- not a notification center banner) is displayed. If NO, then no banner is displayed. Default behavior for non-implementing apps is YES.
 - (BOOL)shouldShowBannerForRemotelyCompletedChallenge:(GKChallenge *)challenge;
 
-// Called when a non-local player has completed a challenge issued by the local player. Triggered by a push notification from the server. Received when a challenge notification banner is tapped, or while the game is running. 
+/// Called when a non-local player has completed a challenge issued by the local player. Triggered by a push notification from the server. Received when a challenge notification banner is tapped, or while the game is running.
 - (void)remotePlayerDidCompleteChallenge:(GKChallenge *)challenge;
 
 @end
@@ -40,11 +40,11 @@
 #if !TARGET_OS_WATCH
 
 NS_CLASS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "You should instead implement the GKChallengeListener protocol and register a listener with GKLocalPlayer.") __TVOS_UNAVAILABLE
-// A singleton object responsible for dispatching challenge-related events to its delegate
+/// A singleton object responsible for dispatching challenge-related events to its delegate
 @interface GKChallengeEventHandler : NSObject
 
 + (GKChallengeEventHandler *) challengeEventHandler NS_DEPRECATED(10_8, 10_10, 6_0, 7_0);
 
-@property (nonatomic, assign) id<GKChallengeEventHandlerDelegate> delegate NS_DEPRECATED(10_8, 10_10, 6_0, 7_0); // It is not safe to read or write this property on anything other than the main thread
+@property (nonatomic, weak) id<GKChallengeEventHandlerDelegate> delegate NS_DEPRECATED(10_8, 10_10, 6_0, 7_0); /// It is not safe to read or write this property on anything other than the main thread
 @end
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKCloudPlayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKCloudPlayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKCloudPlayer.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKCloudPlayer.h	2020-06-18 10:47:28.000000000 -0400
@@ -17,7 +17,7 @@
 }
 #endif
 
-// Retrieve a player instance representing the active iCloud account for a given iCloud container. Returns nil and an error if the user is not signed in to iCloud or the container is invalid.
+/// Retrieve a player instance representing the active iCloud account for a given iCloud container. Returns nil and an error if the user is not signed in to iCloud or the container is invalid.
 + (void)getCurrentSignedInPlayerForContainer:(NSString * __nullable)containerName completionHandler:(void(^)(GKCloudPlayer *__nullable player, NSError * __nullable error))handler;
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h	2020-06-18 10:47:28.000000000 -0400
@@ -41,5 +41,8 @@
     GKErrorMatchNotConnected                    = 28,
     GKErrorGameSessionRequestInvalid            = 29,
     GKErrorRestrictedToAutomatch                = 30,
-    GKErrorAPINotAvailable                      = 31
+    GKErrorAPINotAvailable                      = 31,
+    GKErrorNotAuthorized                        = 32,
+    GKErrorConnectionTimeout                    = 33,
+    GKErrorAPIObsolete                          = 34,
 };
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKEventListener.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKEventListener.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKEventListener.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKEventListener.h	2020-06-18 10:47:28.000000000 -0400
@@ -13,26 +13,26 @@
 @protocol GKChallengeListener <NSObject>
 @optional
 
-// Called when a player starts the game with the intent of playing a challenge, or intends to play a challenge after selecting it within the in-game Game Center UI.
-// player: The player who selected the challenge
-// challenge: The challenge which was selected
+/// Called when a player starts the game with the intent of playing a challenge, or intends to play a challenge after selecting it within the in-game Game Center UI.
+/// player: The player who selected the challenge
+/// challenge: The challenge which was selected
 - (void)player:(GKPlayer *)player wantsToPlayChallenge:(GKChallenge *)challenge NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
-// Called when a player has received a challenge, triggered by a push notification from the server. Received only while the game is running.
-// player: The player who received the challenge
-// challenge: The challenge which was received
+/// Called when a player has received a challenge, triggered by a push notification from the server. Received only while the game is running.
+/// player: The player who received the challenge
+/// challenge: The challenge which was received
 - (void)player:(GKPlayer *)player didReceiveChallenge:(GKChallenge *)challenge NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
-// Called when a player has completed a challenge, triggered while the game is running, or when the user has tapped a challenge notification banner while outside of the game.
-// player: The player who completed the challenge
-// challenge: The challenge which the player completed
-// friendPlayer: The friend who sent the challenge originally
+/// Called when a player has completed a challenge, triggered while the game is running, or when the user has tapped a challenge notification banner while outside of the game.
+/// player: The player who completed the challenge
+/// challenge: The challenge which the player completed
+/// friendPlayer: The friend who sent the challenge originally
 - (void)player:(GKPlayer *)player didCompleteChallenge:(GKChallenge *)challenge issuedByFriend:(GKPlayer *)friendPlayer NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
-// Called when a player's friend has completed a challenge which the player sent to that friend. Triggered while the game is running, or when the user has tapped a challenge notification banner while outside of the game.
-// player: The player who sent the challenge originally
-// challenge: The challenge which the player created and sent
-// friendPlayer: The friend who completed the challenge
+/// Called when a player's friend has completed a challenge which the player sent to that friend. Triggered while the game is running, or when the user has tapped a challenge notification banner while outside of the game.
+/// player: The player who sent the challenge originally
+/// challenge: The challenge which the player created and sent
+/// friendPlayer: The friend who completed the challenge
 - (void)player:(GKPlayer *)player issuedChallengeWasCompleted:(GKChallenge *)challenge byFriend:(GKPlayer *)friendPlayer NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h	2020-06-18 10:47:28.000000000 -0400
@@ -5,6 +5,8 @@
 //  Copyright 2010-2020 Apple Inc. All rights reserved.
 //
 
+#import <TargetConditionals.h>
+
 #if TARGET_OS_IPHONE
 #import <UIKit/UIKit.h>
 #else
@@ -15,46 +17,41 @@
 @class GKPlayer;
 
 
-// Standard view controller for sending friend requests to other players. Present modally from the top view controller.
+/// Standard view controller for sending friend requests to other players. Present modally from the top view controller.
 #if TARGET_OS_IPHONE
 NS_ASSUME_NONNULL_BEGIN
 NS_CLASS_DEPRECATED(10_8, 10_12, 4_2, 10_0) __TVOS_UNAVAILABLE
 @interface GKFriendRequestComposeViewController : UINavigationController
 @end
 #else
-#import <GameCenterUICore/GKDialogController.h>
+#import <GameKit/GKDialogController.h>
 NS_ASSUME_NONNULL_BEGIN
 NS_CLASS_DEPRECATED(10_8, 10_12, 4_2, 10_0)
-@interface GKFriendRequestComposeViewController : NSViewController <GKViewController> {
-    id _remoteViewController;
-    id<GKFriendRequestComposeViewControllerDelegate> _composeViewDelegateWeak;
-    id _initialState;
-    BOOL _internalFlag;
-}
+@interface GKFriendRequestComposeViewController : NSViewController <GKViewController> 
 @end
 #endif
 
 @interface GKFriendRequestComposeViewController ()
-// Get the maximum number of recipients permitted
+/// Get the maximum number of recipients permitted
 + (NSUInteger)maxNumberOfRecipients;
 
-// Specify the message sent to the invitee. A default message will be used if you don't specify one.
+/// Specify the message sent to the invitee. A default message will be used if you don't specify one.
 - (void)setMessage:(nullable NSString *)message;
 
-// Add recipients to the request.
-// If you don't specify at least one recipient before presenting the view, the recipients field will be made firstResponder, to encourage the user to add some.
-// If you add more than maxNumberOfRecipients recipients, these methods will throw an exception.
+/// Add recipients to the request.
+/// If you don't specify at least one recipient before presenting the view, the recipients field will be made firstResponder, to encourage the user to add some.
+/// If you add more than maxNumberOfRecipients recipients, these methods will throw an exception.
 - (void)addRecipientPlayers:(NSArray<GKPlayer *> *)players NS_AVAILABLE(10_10, 8_0);
 - (void)addRecipientsWithPlayerIDs:(NSArray<NSString *> *)playerIDs NS_DEPRECATED(10_8, 10_10, 4_2, 8_0, "use addRecipientPlayers:") __TVOS_UNAVAILABLE;
 - (void)addRecipientsWithEmailAddresses:(NSArray<NSString *> *)emailAddresses;
 
-@property (nonatomic, assign, nullable) id<GKFriendRequestComposeViewControllerDelegate> composeViewDelegate NS_DEPRECATED(10_8, 10_12, 4_2, 10_0) __TVOS_UNAVAILABLE;
+@property (nonatomic, weak, nullable) id<GKFriendRequestComposeViewControllerDelegate> composeViewDelegate NS_DEPRECATED(10_8, 10_12, 4_2, 10_0) __TVOS_UNAVAILABLE;
 @end
 
-// Optional delegate
+/// Optional delegate
 NS_DEPRECATED(10_8, 10_12, 4_2, 10_0) __TVOS_UNAVAILABLE
 @protocol GKFriendRequestComposeViewControllerDelegate
-// The compose view has finished
+/// The compose view has finished
 - (void)friendRequestComposeViewControllerDidFinish:(GKFriendRequestComposeViewController *)viewController NS_DEPRECATED(10_8, 10_12, 4_2, 10_0) __TVOS_UNAVAILABLE;
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameCenterViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameCenterViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameCenterViewController.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameCenterViewController.h	2020-06-18 10:47:28.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <GameKit/GKLeaderboard.h>
+#import <GameKit/GKAchievement.h>
 
 @protocol GKGameCenterControllerDelegate;
 
@@ -14,46 +15,61 @@
     GKGameCenterViewControllerStateLeaderboards,
     GKGameCenterViewControllerStateAchievements,
     GKGameCenterViewControllerStateChallenges,
+    GKGameCenterViewControllerStateLocalPlayerProfile,
+    GKGameCenterViewControllerStateDashboard
 };
 
 #if TARGET_OS_IPHONE
 #import <UIKit/UIKit.h>
 #else
 #import <Cocoa/Cocoa.h>
-#import <GameCenterUICore/GKDialogController.h>
+#import <GameKit/GKDialogController.h>
 #endif
 
 NS_ASSUME_NONNULL_BEGIN
-// View controller that provides the standard user interface for leaderboards, achievements, and challenges. Present modally from the top view controller.
+/// View controller that provides the standard user interface for leaderboards, achievements, and challenges. Present modally from the top view controller.
 #if TARGET_OS_IPHONE
 NS_CLASS_AVAILABLE(10_9, 6_0)
 @interface GKGameCenterViewController : UINavigationController
 @end
 #else
 NS_CLASS_AVAILABLE(10_9, 6_0)
-@interface GKGameCenterViewController : NSViewController  <GKViewController> {
-	id _internal1, __weak _internal2, _internal3;
-    GKGameCenterViewControllerState _viewState;
-    NSString *_leaderboardIdentifier;
-    NSString *_leaderboardCategory;
-    GKLeaderboardTimeScope _leaderboardTimeScope;
-    BOOL _internalFlag;
-}
+@interface GKGameCenterViewController : NSViewController  <GKViewController>
 @end
 #endif
 
 @interface GKGameCenterViewController ()
+
 @property (weak, nullable, NS_NONATOMIC_IOSONLY) id<GKGameCenterControllerDelegate> gameCenterDelegate;
-@property (assign, NS_NONATOMIC_IOSONLY) GKGameCenterViewControllerState viewState __TVOS_UNAVAILABLE;
 
-@end
+/**
+ Use this to display content associated with the specified state. For example setting the state to GKGameCenterViewControllerStateLeaderboards will display a list of leaderboard sets or leaderboards (if no sets). Setting state to GKGameCenterViewControllerStateAchievements will display a list of achievements.
+ */
+- (instancetype)initWithState:(GKGameCenterViewControllerState)state API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+
+/**
+ Use this to display the scores for the specified leaderboardID, player scope and time scope. The time scope is only applicable to classic leaderboards. Recurring leaderboards will always be displayed initially with the results (scores) associated with the current instance of the leaderboard.
+ */
+- (instancetype)initWithLeaderboardID:(NSString *)leaderboardID playerScope:(GKLeaderboardPlayerScope)playerScope timeScope:(GKLeaderboardTimeScope)timeScope API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+
+/**
+ Use this to display the scores for the specified leaderboard and player scope. Both classic and recurring leaderboards can use this method to initialize the view with their scores.
+ */
+- (instancetype)initWithLeaderboard:(GKLeaderboard *)leaderboard playerScope:(GKLeaderboardPlayerScope)playerScope API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+
+/**
+ Use this to display the details associated with the specified achievementID
+ */
+- (instancetype)initWithAchievementID:(NSString *)achievementID API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
 
-@interface GKGameCenterViewController (Leaderboards)
+@end
 
-@property (nonatomic, assign) GKLeaderboardTimeScope leaderboardTimeScope NS_AVAILABLE(10_8, 4_1) __TVOS_UNAVAILABLE;
-@property (nonatomic, nullable, strong) NSString *leaderboardIdentifier NS_AVAILABLE(10_10, 7_0) __TVOS_UNAVAILABLE;
+@interface GKGameCenterViewController (Deprecated)
 
-@property (nonatomic, nullable, strong) NSString *leaderboardCategory    NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "GKGameCenterViewController's leaderboardCategory property is deprecated. Use leaderboardIdentifier instead.") __TVOS_UNAVAILABLE;
+@property (assign, NS_NONATOMIC_IOSONLY) GKGameCenterViewControllerState viewState API_DEPRECATED("Use -initWithState: instead", ios(6.0, 14.0), tvos(9.0, 14.0), macosx(10.9, 10.16)) __TVOS_UNAVAILABLE;
+@property (nonatomic, assign) GKLeaderboardTimeScope leaderboardTimeScope API_DEPRECATED("Use -initWithLeaderboard: instead", ios(4.1, 14.0), macosx(10.8, 10.16))  __TVOS_UNAVAILABLE;
+@property (nonatomic, nullable, strong) NSString *leaderboardIdentifier API_DEPRECATED("Use -initWithLeaderboard: instead", ios(7.0, 14.0), tvos(9.0, 14.0), macosx(10.10, 10.16)) __TVOS_UNAVAILABLE;
+@property (nonatomic, nullable, strong) NSString *leaderboardCategory    NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "GKGameCenterViewController's leaderboardCategory property is deprecated. Use -initWithLeaderboard: instead") __TVOS_UNAVAILABLE;
 
 @end
 
@@ -62,4 +78,5 @@
 - (void)gameCenterViewControllerDidFinish:(GKGameCenterViewController *)gameCenterViewController NS_AVAILABLE(10_9, 6_0);
 
 @end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboard.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboard.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboard.h	2020-03-06 13:50:16.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboard.h	2020-06-18 10:48:55.000000000 -0400
@@ -5,8 +5,12 @@
 //  Copyright 2010-2020 Apple Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <os/lock.h>
+#import <GameKit/GKPlayer.h>
+
+#if !TARGET_OS_TV
+#import <Contacts/Contacts.h>
+#endif
 
 typedef NS_ENUM(NSInteger, GKLeaderboardTimeScope) {
     GKLeaderboardTimeScopeToday = 0,
@@ -19,64 +23,156 @@
     GKLeaderboardPlayerScopeFriendsOnly
 };
 
-@class GKPlayer;
+API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0))
+typedef NS_ENUM(NSInteger, GKLeaderboardType)
+{
+    GKLeaderboardTypeClassic,
+    GKLeaderboardTypeRecurring,
+};
+
 @class GKScore;
 @class UIImage;
+@class GKLeaderboardEntry;
 
 NS_ASSUME_NONNULL_BEGIN
 
-// GKLeaderboard represents the set of high scores for the current game, always including the local player's best score.
+/// GKLeaderboard represents a single instance of a leaderboard for the current game.
+/// Leaderboards can be of the following types:
+///      1. Classic - Traditional, non-expiring leaderboards
+///      2. Recurring - Periodic timed leaderboards that follow a recurrence rule defined in App Store Connect.
+
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_AVAILABLE(3_0)
 @interface GKLeaderboard : NSObject
 
-@property(assign, NS_NONATOMIC_IOSONLY)            GKLeaderboardTimeScope      timeScope;
-@property(assign, NS_NONATOMIC_IOSONLY)            GKLeaderboardPlayerScope    playerScope;        // Filter on friends. Does not apply to leaderboard initialized with players.
+/// Localized title
+@property(readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *title;
 
-@property(copy, nullable, NS_NONATOMIC_IOSONLY)              NSString          *identifier NS_AVAILABLE(10_10, 7_0);         // leaderboardID. If nil, fetch the aggregate leaderboard.
- 
-@property(readonly, copy, nullable, NS_NONATOMIC_IOSONLY)    NSString          *title;             // Localized category title. Defaults to nil until loaded.
-@property(assign, NS_NONATOMIC_IOSONLY)            NSRange                     range;              // Leaderboards start at index 1 and the length should be less than 100. Does not apply to leaderboards initialized with players.  Exception will be thrown if developer tries to set an invalid range
+/// set when leaderboards have been designated a game group; set when loadLeaderboardsWithCompletionHandler has been called for leaderboards that support game groups
+@property(nonatomic, readonly, nullable, strong) NSString *groupIdentifier NS_AVAILABLE(10_9, 6_0);
+
+/// Leaderboard ID defined in App Store Connect that this instance is associated with
+@property (strong, readonly, nonatomic) NSString *baseLeaderboardID API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
 
-@property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY)  NSArray<GKScore *> *scores;            // Scores are not valid until loadScores: has completed.
-@property(readonly, assign, NS_NONATOMIC_IOSONLY)  NSUInteger                  maxRange;           // The maxRange which represents the size of the leaderboard is not valid until loadScores: has completed.
-@property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY)  GKScore           *localPlayerScore;  // The local player's score
-@property(readonly, getter=isLoading)              BOOL                        loading;            // true if the leaderboard is currently loading
-
-@property(nonatomic, readonly, nullable, retain)   NSString                    *groupIdentifier    NS_AVAILABLE(10_9, 6_0);       // set when leaderboards have been designated a game group; set when loadLeaderboardsWithCompletionHandler has been called for leaderboards that support game groups
-
-// Default is the range 1-10 with Global/AllTime scopes
-// if you want to change the scopes or range, set the properites before loading the scores.
-- (instancetype)init;
-
-// Specify an array of GKPlayers. For example, the players who are in a match together
-// Defaults to AllTime score, if you want to change the timeScope, set the property before loading the scores. Range and playerScope are not applicable. players may not be nil.
-- (instancetype)initWithPlayers:(NSArray<GKPlayer *> *)players NS_AVAILABLE(10_10, 8_0);
-
-// Load the scores for this leader board asynchronously.  Error will be nil on success.
-// Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
-- (void)loadScoresWithCompletionHandler:(void(^__nullable)(NSArray<GKScore *> * __nullable scores, NSError * __nullable error))completionHandler;
-
-// Loads the array of GKLeaderboard for your app
-// Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
-// 3. Leaderboard not present
-+ (void)loadLeaderboardsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboard *> * __nullable leaderboards, NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 6_0);
+/// Type of leaderboard
+@property (readonly, nonatomic) GKLeaderboardType type API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+/// Date and time this instance started accepting score submissions (only applicable to recurring leaderboards)
+@property (strong, readonly, nonatomic, nullable) NSDate *startDate API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+/// Date and time the next instance will start accepting score submissions (only applicable to recurring leaderboards)
+@property (strong, readonly, nonatomic, nullable) NSDate *nextStartDate API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+/// Duration from startDate during which this leaderboard instance accepts score submissions (only applicable to recurring leaderboards)
+@property (readonly, nonatomic) NSTimeInterval duration API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+/// Loads classic and recurring leaderboards associated with the supplied App Store Connect leaderboard IDs.
+/// If leaderboardIDs is nil, this loads all classic and recurring leaderboards for this game.
++ (void)loadLeaderboardsWithIDs:(NSArray<NSString *> * _Nullable)leaderboardIDs
+              completionHandler:(void(^)(NSArray<GKLeaderboard *> * _Nullable leaderboards, NSError * _Nullable error))completionHandler NS_SWIFT_NAME(loadLeaderboards(IDs:completionHandler:)) API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+/// Loads the occurrence preceding this occurrence for a recurring leaderboard in which the local player submitted a score. If no previous occurrence is found that the player submitted a score to, then the most recent previous occurrence is returned.
+- (void)loadPreviousOccurrenceWithCompletionHandler:(void(^)(GKLeaderboard * _Nullable leaderboard, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+/// Class method to submit a single score to multiple leaderboards
+///   score - earned by the player
+///   context - developer supplied metadata associated with the player's score
+///   player - the player for whom this score is being submitted
+///   leaderboardIDs - one or more leaderboard IDs defined in App Store Connect
++ (void)submitScore:(NSInteger)score
+            context:(NSUInteger)context
+             player:(GKPlayer *)player
+     leaderboardIDs:(NSArray<NSString *> *)leaderboardIDs
+  completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+/// Instance method to submit a single score to the leaderboard associated with this instance
+///   score - earned by the player
+///   context - developer supplied metadata associated with the player's score
+///   player - the player for whom this score is being submitted
+- (void)submitScore:(NSInteger)score
+            context:(NSUInteger)context
+             player:(GKPlayer *)player
+  completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+
+/// Loads leaderboard entries based on the supplied parameters.
+///   playerScope - Friends or Global
+///   timeScope - Today, Week, All Time (Only applicable to classic leaderboards)
+///   range - Range of ranked entries to return (minimum start index 1, maximum length 100)
+/// Upon completion, will return:
+///   localPlayerEntry - entry for the local player
+///   entries - requested entries matching supplied parameters
+///   totalPlayerCount - total player count matching specified scope
+- (void)loadEntriesForPlayerScope:(GKLeaderboardPlayerScope)playerScope
+                        timeScope:(GKLeaderboardTimeScope)timeScope
+                            range:(NSRange)range
+                completionHandler:(void(^)(GKLeaderboardEntry * _Nullable localPlayerEntry, NSArray<GKLeaderboardEntry *> * _Nullable entries, NSInteger totalPlayerCount, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+/// Loads leaderboard entries for specific players based on the supplied parameters.
+///   players - Array of players to load entries for
+///   timeScope - Today, Week, All Time (Only applicable to classic leaderboards)
+/// Upon completion, will return:
+///   localPlayerEntry - entry for the local player
+///   entries - requested entries matching supplied parameters
+- (void)loadEntriesForPlayers:(NSArray<GKPlayer *> *)players
+                    timeScope:(GKLeaderboardTimeScope)timeScope
+            completionHandler:(void(^)(GKLeaderboardEntry * _Nullable localPlayerEntry, NSArray<GKLeaderboardEntry *> * _Nullable entries, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
 
 @end
 
 @interface GKLeaderboard (Deprecated)
 
-@property(copy, nullable, NS_NONATOMIC_IOSONLY)              NSString                    *category NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use identifier instead") __TVOS_UNAVAILABLE;         // Deprecated. Use identifier instead.
+@property(copy, nullable, NS_NONATOMIC_IOSONLY) NSString *category NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use identifier instead") __TVOS_UNAVAILABLE; // Deprecated. Use identifier instead.
 
 - (nullable instancetype)initWithPlayerIDs:(nullable NSArray<NSString *> *)playerIDs NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "Use initWithPlayers: instead") __TVOS_UNAVAILABLE;
 
-+ (void)loadCategoriesWithCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable categories, NSArray<NSString *> * __nullable titles, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_9, 4_1, 6_0, "Use loadLeaderboardsWithCompletionHandler: instead") __TVOS_UNAVAILABLE;
++ (void)loadCategoriesWithCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable categories, NSArray<NSString *> * __nullable titles, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_9, 4_1, 6_0, "Use loadLeaderboardsWithIDs:completionHandler: instead") __TVOS_UNAVAILABLE;
 
 + (void)setDefaultLeaderboard:(nullable NSString *)leaderboardIdentifier withCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 5_0, 7_0,"Use setDefaultLeaderboardIdentifier:completionHandler: on GKLocalPlayer instead") __TVOS_UNAVAILABLE;
 
+@property(assign, NS_NONATOMIC_IOSONLY) GKLeaderboardTimeScope timeScope API_DEPRECATED("Use loadEntriesForPlayerScope:timeScope:range:completionHandler: instead.", ios(4.0, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0));
+
+/// Filter on friends. Does not apply to leaderboard initialized with players.
+@property(assign, NS_NONATOMIC_IOSONLY) GKLeaderboardPlayerScope playerScope API_DEPRECATED("Use loadEntriesForPlayerScope:timeScope:range:completionHandler: instead.", ios(4.0, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0));
+
+/// leaderboardID. If nil, fetch the aggregate leaderboard.
+@property(copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier API_DEPRECATED("Use loadEntriesForPlayerScope:timeScope:range:completionHandler: instead.", ios(7.0, 14.0), tvos(9.0, 14.0), macosx(10.10, 10.16), watchos(2.0, 7.0));
+
+/// Leaderboards start at index 1 and the length should be less than 100. Does not apply to leaderboards initialized with players.  Exception will be thrown if developer tries to set an invalid range.
+@property(assign, NS_NONATOMIC_IOSONLY) NSRange range API_DEPRECATED("Use loadEntriesForPlayerScope:timeScope:range:completionHandler: instead.", ios(4.0, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0));
+
+/// Scores are not valid until loadScores: has completed.
+@property(readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSArray<GKScore *> *scores API_DEPRECATED("Use loadEntriesForPlayerScope:timeScope:range:completionHandler: to obtain scores.", ios(4.0, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0));
+
+/// The maxRange which represents the size of the leaderboard is not valid until loadScores: has completed.
+@property(readonly, assign, NS_NONATOMIC_IOSONLY) NSUInteger maxRange API_DEPRECATED("Use loadEntriesForPlayerScope:timeScope:range:completionHandler: method to obtain the size of the leaderboard.", ios(4.0, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0));
+
+/// The local player's score
+@property(readonly, strong, nullable, NS_NONATOMIC_IOSONLY) GKScore *localPlayerScore API_DEPRECATED("Use loadEntriesForPlayerScope:timeScope:range:completionHandler: method to obtain scores.", ios(4.0, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0));
+
+/// This property is true if the leaderboard is currently loading
+@property(readonly, getter=isLoading) BOOL loading API_DEPRECATED("Use loadEntriesForPlayerScope:timeScope:range:completionHandler: method to obtain scores.", ios(4.1, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0));
+
+/// Default is the range 1-10 with Global/AllTime scopes.
+/// If you want to change the scopes or range, set the properites before loading the scores.
+- (instancetype)init API_DEPRECATED("Do not instantiate GKLeaderboard directly. Use class method loadLeaderboardsWithIDs:completionHandler: to get the leaderboards.", ios(4.0, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0));
+
+/// Specify an array of GKPlayers. For example, the players who are in a match together
+/// Defaults to AllTime score, if you want to change the timeScope, set the property before loading the scores. Range and playerScope are not applicable. players may not be nil.
+- (instancetype)initWithPlayers:(NSArray<GKPlayer *> *)players API_DEPRECATED("Use instance method loadEntriesForPlayers:timeScope:completionHandler: instead.", ios(8.0, 14.0), tvos(9.0, 14.0), macosx(10.10, 10.16), watchos(2.0, 7.0));
+
+/// Load the scores for this leader board asynchronously. Error will be nil on success.
+/// Possible reasons for error:
+/// 1. Communications problem
+/// 2. Unauthenticated player
+- (void)loadScoresWithCompletionHandler:(void(^__nullable)(NSArray<GKScore *> * __nullable scores, NSError * __nullable error))completionHandler API_DEPRECATED("Use loadEntriesForPlayerScope:timeScope:range:completionHandler:.", ios(4.0, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0));
+
+/// Loads the array of GKLeaderboard for your app
+/// Possible reasons for error:
+/// 1. Communications problem
+/// 2. Unauthenticated player
+/// 3. Leaderboard not present
++ (void)loadLeaderboardsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboard *> * __nullable leaderboards, NSError * __nullable error))completionHandler  API_DEPRECATED("Use class method loadLeaderboardsWithIDs:completionHandler:", ios(6.0, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(2.0, 7.0));
+
 @end
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardEntry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardEntry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardEntry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardEntry.h	2020-06-18 10:47:28.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  GKLeaderboardEntry.h
+//  Game Center
+//
+//  Copyright 2018-2020 Apple Inc. All rights reserved.
+//
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class GKPlayer;
+
+API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0))
+NS_SWIFT_NAME(GKLeaderboard.Entry)
+@interface GKLeaderboardEntry : NSObject
+
+@property (strong, readonly, nonatomic) GKPlayer *player;
+@property (readonly, nonatomic) NSInteger rank;
+@property (readonly, nonatomic) NSInteger score;
+@property (strong, readonly, nonatomic) NSString *formattedScore;
+@property (assign, readonly, nonatomic) NSUInteger context;
+@property (strong, readonly, nonatomic) NSDate *date;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardScore.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardScore.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardScore.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardScore.h	2020-06-18 10:47:28.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  GKLeaderboardScore.h
+//  GameCenterFoundation.framework
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+NS_ASSUME_NONNULL_BEGIN
+
+@class GKPlayer;
+
+API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0))
+@interface GKLeaderboardScore : NSObject
+
+@property (strong, nonatomic) GKPlayer *player;
+@property (assign, nonatomic) NSInteger value;
+@property (assign, nonatomic) NSUInteger context;
+@property (strong, nonatomic) NSString *leaderboardID;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardSet.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardSet.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardSet.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardSet.h	2020-06-18 10:47:29.000000000 -0400
@@ -5,7 +5,6 @@
 //  Copyright 2012-2020 Apple Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <GameKit/GKDefines.h>
 
 
@@ -13,27 +12,42 @@
 @class UIImage;
 
 NS_ASSUME_NONNULL_BEGIN
-// GKLeaderboardSet represents the sets that leaderboards can be broken out into. 
+/// GKLeaderboardSet represents the sets that leaderboards can be broken out into.
 NS_CLASS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0)
 @interface GKLeaderboardSet : NSObject <NSCoding, NSSecureCoding>
 
-@property(readonly, copy, NS_NONATOMIC_IOSONLY)    NSString                    *title;               // Localized set title.
+/// Localized set title.
+@property(readonly, copy, NS_NONATOMIC_IOSONLY) NSString *title;
 
-@property(nonatomic, readonly, nullable, retain)            NSString                    *groupIdentifier;       // set when leaderboardSets have been designated a game group; set when loadLeaderboardSetsWithCompletionHandler has been called for leaderboards that support game groups
-@property(copy, nullable, NS_NONATOMIC_IOSONLY)             NSString                    *identifier;          // leaderboard set.
+/// set when leaderboardSets have been designated a game group; set when loadLeaderboardSetsWithCompletionHandler has been called for leaderboards that support game groups
+@property(nonatomic, readonly, nullable, strong) NSString *groupIdentifier;
 
-// Loads array with all sets for game
-// Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
-// 3. Set not present
+/// leaderboard set.
+@property(copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
+
+
+/// Loads array with all sets for game
+/// Possible reasons for error:
+/// 1. Communications problem
+/// 2. Unauthenticated player
+/// 3. Set not present
 + (void)loadLeaderboardSetsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboardSet *> * __nullable leaderboardSets, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0);
 
-// Loads array with all leaderboards for the leaderboardSet
-// Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
-- (void)loadLeaderboardsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboard *> * __nullable leaderboards, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0);
+/// Loads array with all classic leaderboards and current instances of recurring leaderboards for this leaderboardSet
+/// Possible reasons for error:
+/// 1. Communications problem
+/// 2. Unauthenticated player
+- (void)loadLeaderboardsWithHandler:(void(^)(NSArray<GKLeaderboard *> * __nullable leaderboards, NSError * __nullable error))handler API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0), watchos(7.0));
+
+@end
+
+@interface GKLeaderboardSet (Deprecated)
+
+/// Loads array with all leaderboards for the leaderboardSet
+/// Possible reasons for error:
+/// 1. Communications problem
+/// 2. Unauthenticated player
+- (void)loadLeaderboardsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboard *> * __nullable leaderboards, NSError * __nullable error))completionHandler API_DEPRECATED("Use loadLeaderboardsWithHandler: instead.", ios(7.0, 14.0), tvos(9.0, 14.0), macosx(10.10, 10.16), watchos(3.0, 7.0));
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardViewController.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardViewController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,36 +0,0 @@
-//
-//  GKLeaderboardViewController.h
-//  Game Center
-//
-//  Copyright 2010-2020 Apple Inc. All rights reserved.
-//
-
-#import <GameKit/GKLeaderboard.h>
-#import <GameKit/GKGameCenterViewController.h>
-
-@protocol GKLeaderboardViewControllerDelegate;
-
-// View controller that provides the standard user interface for leaderboards.  Present modally from the top view controller.
-NS_CLASS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use GKGameCenterViewController instead") __TVOS_UNAVAILABLE
-@interface GKLeaderboardViewController : GKGameCenterViewController
-#if !TARGET_OS_IPHONE
-{
-    NSString *_category;
-    GKLeaderboardTimeScope _timeScope;
-}
-#endif
-@end
-
-@interface GKLeaderboardViewController ()
-@property (assign, NS_NONATOMIC_IOSONLY) GKLeaderboardTimeScope timeScope;
-@property (copy, NS_NONATOMIC_IOSONLY)   NSString *category;
-@property (weak, NS_NONATOMIC_IOSONLY) id <GKLeaderboardViewControllerDelegate> leaderboardDelegate;
-
-@end
-
-NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use GKGameCenterViewController instead") __TVOS_UNAVAILABLE
-@protocol GKLeaderboardViewControllerDelegate <NSObject>
-@required
-// The leaderboard view has finished
-- (void)leaderboardViewControllerDidFinish:(GKLeaderboardViewController *)viewController;
-@end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2020-03-06 13:50:15.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2020-06-18 10:47:28.000000000 -0400
@@ -19,79 +19,70 @@
 @class NSViewController;
 #endif
 
-typedef NS_ENUM(NSUInteger, GKAuthenticationType) {
-    GKAuthenticatingWithoutUI                = 0,
-    GKAuthenticatingWithGreenBuddyUI         = 1,    // need to accept T&C
-    GKAuthenticatingWithAuthKitInvocation    = 2,    // no account
-};
-
-
 NS_ASSUME_NONNULL_BEGIN
+
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_AVAILABLE(3_0)
 @interface GKLocalPlayer : GKPlayer
 
-// Obtain the primary GKLocalPlayer object.
-// The player is only available for offline play until logged in.
-// A temporary player is created if no account is set up.
+/** Obtain the primary GKLocalPlayer object.
+    The player is only available for offline play until logged in.
+    A temporary player is created if no account is set up.
+ */
 @property (class, readonly, nonnull) GKLocalPlayer *local API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
-// TODO: deprecate this <rdar://problem/42128153> Swiftification: Should update objective C APIs to match our changes in swift (GKLocalPlayere.localPlayer -> local, nullability, lightweight generics)
 @property (class, readonly, nonnull) GKLocalPlayer *localPlayer;
 
-@property(readonly, getter=isAuthenticated, NS_NONATOMIC_IOSONLY)  BOOL authenticated; // Authentication state
-@property(readonly, getter=isUnderage, NS_NONATOMIC_IOSONLY)       BOOL underage;      // Underage state
+/// Authentication state
+@property(readonly, getter=isAuthenticated, NS_NONATOMIC_IOSONLY)  BOOL authenticated;
+
 
-// A Boolean value that declares whether or not multiplayer gaming is restricted on this device.
+/// Indicates if a player is under age
+@property(readonly, getter=isUnderage, NS_NONATOMIC_IOSONLY)       BOOL underage;
+
+/// A Boolean value that declares whether or not multiplayer gaming is restricted on this device.
 @property(readonly, getter=isMultiplayerGamingRestricted, nonatomic) BOOL multiplayerGamingRestricted API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
-// The authenticate handler will be called whenever the authentication process finishes or needs to show UI. The handler may be called multiple times. Authentication will happen automatically when the handler is first set and whenever the app returns to the foreground.
-// If the authentication process needs to display UI the viewController property will be non-nil. Your application should present this view controller and continue to wait for another call of the authenticateHandler.  The view controller will be dismissed automatically.
-// Possible reasons for error:
-// 1. Communications problem
-// 2. User credentials invalid
-// 3. User cancelled
-#if TARGET_OS_WATCH
-@property(atomic, nullable, copy) void(^authenticateHandler)(NSError * __nullable error) __WATCHOS_AVAILABLE(3_0);
-#elif TARGET_OS_IPHONE
-@property(nonatomic, nullable, copy) void(^authenticateHandler)(UIViewController * __nullable viewController, NSError * __nullable error) NS_AVAILABLE_IOS(6_0);
-#else
-@property(atomic, nullable, copy) void(^authenticateHandler)(NSViewController * __nullable viewController, NSError * __nullable error) NS_AVAILABLE_MAC(10_9);
-#endif
+/// A Boolean value that declares whether personalized communication is restricted on this device. If it is restricted, the player will not be able to read or write personalized messages on game invites, challenges, or enable voice communication in multiplayer games.  Note: this value will always be true when isUnderage is true.
+@property(readonly, getter=isPersonalizedCommunicationRestricted, nonatomic) BOOL personalizedCommunicationRestricted API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
 
-// Asynchronously load the recent players list as an array of GKPlayer.  A recent player is someone that you have played a game with or is a legacy game center friend.  Calls completionHandler when finished. Error will be nil on success.
-// Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
+/** Asynchronously load the recent players list as an array of GKPlayer.  A recent player is someone that you have played a game with or is a legacy game center friend.  Calls completionHandler when finished. Error will be nil on success.
+    Possible reasons for error:
+    1. Communications problem
+    2. Unauthenticated player
+ */
 - (void)loadRecentPlayersWithCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable recentPlayers, NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 10_0) __WATCHOS_AVAILABLE(3_0);
-;
 
-// Asynchronously load the challengable friends list as an array of GKPlayer.  A challengable player is a friend player with friend level FL1 and FL2.  Calls completionHandler when finished. Error will be nil on success.
-// Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
+/** Asynchronously load the challengable friends list as an array of GKPlayer.  A challengable player is a friend player with friend level FL1 and FL2.  Calls completionHandler when finished. Error will be nil on success.
+   Possible reasons for error:
+   1. Communications problem
+   2. Unauthenticated player
+*/
 - (void)loadChallengableFriendsWithCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable challengableFriends, NSError * __nullable error))completionHandler;
 
 
-// Set the default leaderboard for the current game
-// Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
-// 3. Leaderboard not present
+/** Set the default leaderboard for the current game
+    Possible reasons for error:
+    1. Communications problem
+    2. Unauthenticated player
+    3. Leaderboard not present
+ */
 - (void)setDefaultLeaderboardIdentifier:(NSString *)leaderboardIdentifier completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 
-// Load the default leaderboard identifier for the local player
-// Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
-// 3. Leaderboard not present
+/** Load the default leaderboard identifier for the local player
+    Possible reasons for error:
+    1. Communications problem
+    2. Unauthenticated player
+    3. Leaderboard not present
+ */
 - (void)loadDefaultLeaderboardIdentifierWithCompletionHandler:(void(^__nullable)(NSString * __nullable leaderboardIdentifier, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 
-// Generates a signature allowing 3rd party server to authenticate the GKLocalPlayer
-//Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
+/**Generates a signature allowing 3rd party server to authenticate the GKLocalPlayer
+    Possible reasons for error:
+    1. Communications problem
+    2. Unauthenticated player
+ */
 - (void)fetchItemsForIdentityVerificationSignature:(void (^__nullable)(NSURL * __nullable publicKeyURL, NSData * __nullable signature, NSData * __nullable salt, uint64_t timestamp, NSError * __nullable error))completionHandler API_AVAILABLE(ios(13.5), macos(10.15.5), tvos(13.5), watchos(6.5));
 
 @end
@@ -109,7 +100,7 @@
 
 @interface GKLocalPlayer (GKLocalPlayerEvents)
 
-// A single listener may be registered once. Registering multiple times results in undefined behavior. The registered listener will receive callbacks for any selector it responds to.
+/// A single listener may be registered once. Registering multiple times results in undefined behavior. The registered listener will receive callbacks for any selector it responds to.
 - (void)registerListener:(id<GKLocalPlayerListener>)listener NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 - (void)unregisterListener:(id<GKLocalPlayerListener>)listener NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
@@ -118,25 +109,51 @@
 
 @end
 
-// Notification will be posted whenever authentication status changes.
+/// Notification will be posted whenever authentication status changes.
 GK_EXTERN NSNotificationName GKPlayerAuthenticationDidChangeNotificationName NS_AVAILABLE(10_8, 4_1);
 
 @interface GKLocalPlayer (Deprecated)
 
 - (void)setDefaultLeaderboardCategoryID:(nullable NSString *)categoryID completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 6_0, 7_0,"Use setDefaultLeaderboardIdentifier:completionHandler: instead") __TVOS_UNAVAILABLE;
 - (void)loadDefaultLeaderboardCategoryIDWithCompletionHandler:(void(^__nullable)(NSString * __nullable categoryID, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 6_0, 7_0,"Use loadDefaultLeaderboardIdentifierWithCompletionHandler: instead") __TVOS_UNAVAILABLE;
-- (void)loadFriendsWithCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable friendIDs, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use loadRecentPlayersWithCompletionHandler: instead") __TVOS_UNAVAILABLE;
 - (void)authenticateWithCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_8, 4_1, 6_0, "Set the authenticateHandler instead") __TVOS_UNAVAILABLE;
 
-@property(nonatomic, readonly, nullable, retain) NSArray<NSString *> *friends NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use loadFriendPlayersWithCompletionHandler: instead") __TVOS_UNAVAILABLE; // Array of player identifiers of friends for the local player. Not valid until loadFriendsWithCompletionHandler: has completed.
-
 - (void)loadFriendPlayersWithCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable friendPlayers, NSError * __nullable error))completionHandler NS_DEPRECATED(10_10, 10_11, 8_0, 10_0);
 
 
-// Generates a signature allowing 3rd party server to authenticate the GKLocalPlayer
-//Possible reasons for error:
-// 1. Communications problem
-// 2. Unauthenticated player
+/** Generates a signature allowing 3rd party server to authenticate the GKLocalPlayer
+    Possible reasons for error:
+    1. Communications problem
+    2. Unauthenticated player
+ */
 - (void)generateIdentityVerificationSignatureWithCompletionHandler:(void (^__nullable)(NSURL * __nullable publicKeyUrl, NSData * __nullable signature, NSData * __nullable salt, uint64_t timestamp, NSError * __nullable error))completionHandler  API_DEPRECATED("API deprecated. Use fetchItemsForIdentityVerificationSignature: and the teamPlayerID value to verify a user identity.", ios(7.0, 13.5), tvos(9.0, 13.5), macosx(10.10, 10.15.5), watchos(3.0,6.5));
 @end
 NS_ASSUME_NONNULL_END
+
+@interface GKLocalPlayer (Obsoleted)
+/** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)loadFriendsWithCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable friendIDs, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This is never invoked and its implementation does nothing, use loadRecentPlayersWithCompletionHandler: instead") __TVOS_UNAVAILABLE;
+
+/** This property is obsolete. ***/
+@property(nonatomic, readonly, nullable, retain) NSArray<NSString *> *friends NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, " This property is obsolete, Use loadFriendPlayersWithCompletionHandler: instead") __TVOS_UNAVAILABLE; // Array of player identifiers of friends for the local player. Not valid until loadFriendsWithCompletionHandler: has completed.
+@end
+
+
+#import <GameKit/GKLocalPlayer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface GKLocalPlayer (UI)
+
+#if TARGET_OS_WATCH
+@property(atomic, nullable, copy) void(^authenticateHandler)(NSError * __nullable error)  __WATCHOS_AVAILABLE(3_0);
+#elif TARGET_OS_IPHONE
+@property(nonatomic, nullable, copy) void(^authenticateHandler)(UIViewController * __nullable viewController, NSError * __nullable error) NS_AVAILABLE_IOS(6_0);
+#else
+@property(atomic, nullable, copy) void(^authenticateHandler)(NSViewController * __nullable viewController, NSError * __nullable error) NS_AVAILABLE_MAC(10_9);
+#endif
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatch.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatch.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatch.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatch.h	2020-06-18 10:48:55.000000000 -0400
@@ -15,46 +15,45 @@
 @protocol GKMatchDelegate;
 
 typedef NS_ENUM(NSInteger, GKMatchSendDataMode) {
-    GKMatchSendDataReliable,         // a.s.a.p. but requires fragmentation and reassembly for large messages, may stall if network congestion occurs
-    GKMatchSendDataUnreliable        // Preferred method. Best effort and immediate, but no guarantees of delivery or order; will not stall.
+    GKMatchSendDataReliable,         /// a.s.a.p. but requires fragmentation and reassembly for large messages, may stall if network congestion occurs
+    GKMatchSendDataUnreliable        /// Preferred method. Best effort and immediate, but no guarantees of delivery or order; will not stall.
 };
 
 typedef NS_ENUM(NSInteger, GKPlayerConnectionState) {
-    GKPlayerStateUnknown,       // initial player state
-    GKPlayerStateConnected,     // connected to the match
-    GKPlayerStateDisconnected   // disconnected from the match
+    GKPlayerStateUnknown,       /// initial player state
+    GKPlayerStateConnected,     /// connected to the match
+    GKPlayerStateDisconnected   /// disconnected from the match
 };
 
-
 NS_ASSUME_NONNULL_BEGIN
-// GKMatch represents an active networking sessions between players. It handles network communications and can report player connection status. All matches are created by a GKMatchmaker.
+/// GKMatch represents an active networking sessions between players. It handles network communications and can report player connection status. All matches are created by a GKMatchmaker.
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_PROHIBITED
 @interface GKMatch : NSObject
 
-@property(nonatomic, readonly) NSArray<GKPlayer *> *players NS_AVAILABLE(10_10, 8_0);    // GKPlayers in the match
-@property(nonatomic, nullable, assign) id<GKMatchDelegate> delegate;
+@property(nonatomic, readonly) NSArray<GKPlayer *> *players NS_AVAILABLE(10_10, 8_0);    /// all the GKPlayers in the match
+@property(nonatomic, nullable, weak) id<GKMatchDelegate> delegate;
 @property(nonatomic, readonly) NSUInteger expectedPlayerCount;
 
-// Asynchronously send data to one or more GKPlayers. Returns YES if delivery started, NO if unable to start sending and error will be set.
+/// Asynchronously send data to one or more GKPlayers. Returns YES if delivery started, NO if unable to start sending and error will be set.
 - (BOOL)sendData:(NSData *)data toPlayers:(NSArray<GKPlayer *> *)players dataMode:(GKMatchSendDataMode)mode error:(NSError * __nullable * __nullable)error NS_AVAILABLE(10_10, 8_0);
 
-// Asynchronously broadcasts data to all players. Returns YES if delivery started, NO if unable to start sending and error will be set.
+/// Asynchronously broadcasts data to all players. Returns YES if delivery started, NO if unable to start sending and error will be set.
 - (BOOL)sendDataToAllPlayers:(NSData *)data withDataMode:(GKMatchSendDataMode)mode error:(NSError * __nullable * __nullable)error;
 
-// Disconnect the match. This will show all other players in the match that the local player has disconnected. This should be called before releasing the match instance.
+/// Disconnect the match. This will show all other players in the match that the local player has disconnected. This should be called before releasing the match instance.
 - (void)disconnect;
 
-// Join a named voice chat channel
-// Will return nil if parental controls are turned on
+/// Join a named voice chat channel
+/// Will return nil if parental controls are turned on
 - (nullable GKVoiceChat *)voiceChatWithName:(NSString *)name;
 
-// Choose the best host from among the connected players using gathered estimates for bandwidth and packet loss. This is intended for applications that wish to implement a client-server model on top of the match. The returned player ID will be nil if the best host cannot currently be determined (e.g. players are still connecting).
+/// Choose the best host from among the connected players using gathered estimates for bandwidth and packet loss. This is intended for applications that wish to implement a client-server model on top of the match. The returned player ID will be nil if the best host cannot currently be determined (e.g. players are still connecting).
 - (void)chooseBestHostingPlayerWithCompletionHandler:(void(^)(GKPlayer * __nullable player))completionHandler NS_AVAILABLE(10_10, 8_0);
 
-// Auto-matching to recreate a previous peer-to-peer match that became disconnected. A new match with the same set of players will be returned by the completion handler. All players should perform this when the match has ended for auto-matching to succeed. Error will be nil on success.
-// Possible reasons for error:
-// 1. Communications failure
-// 2. Timeout
+/// Auto-matching to recreate a previous peer-to-peer match that became disconnected. A new match with the same set of players will be returned by the completion handler. All players should perform this when the match has ended for auto-matching to succeed. Error will be nil on success.
+/// Possible reasons for error:
+/// 1. Communications failure
+/// 2. Timeout
 - (void)rematchWithCompletionHandler:(void(^__nullable)(GKMatch * __nullable match, NSError * __nullable error))completionHandler NS_AVAILABLE(10_9, 6_0);
 
 @end
@@ -63,29 +62,34 @@
 @protocol GKMatchDelegate <NSObject>
 @optional
 
-// The match received data sent from the player.
+/// The match received data sent from the player.
 - (void)match:(GKMatch *)match didReceiveData:(NSData *)data fromRemotePlayer:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
 - (void)match:(GKMatch *)match didReceiveData:(NSData *)data forRecipient:(GKPlayer *)recipient fromRemotePlayer:(GKPlayer *)player NS_AVAILABLE(10_11, 9_0);
-- (void)match:(GKMatch *)match didReceiveData:(NSData *)data fromPlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use match:didReceiveData:fromRemotePlayer:") __TVOS_UNAVAILABLE;
 
-// The player state changed (eg. connected or disconnected)
+/// The player state changed (eg. connected or disconnected)
 - (void)match:(GKMatch *)match player:(GKPlayer *)player didChangeConnectionState:(GKPlayerConnectionState)state NS_AVAILABLE(10_8, 4_1);
-- (void)match:(GKMatch *)match player:(NSString *)playerID didChangeState:(GKPlayerConnectionState)state NS_DEPRECATED(10_8, 10_8, 4_1, 8_0, "use match:player:didChangeConnectionState:") __TVOS_UNAVAILABLE;
 
-// The match was unable to be established with any players due to an error.
+/// The match was unable to be established with any players due to an error.
 - (void)match:(GKMatch *)match didFailWithError:(nullable NSError *)error NS_AVAILABLE(10_8, 4_1);
 
-// This method is called when the match is interrupted; if it returns YES, a new invite will be sent to attempt reconnection. This is supported only for 1v1 games
+/// This method is called when the match is interrupted; if it returns YES, a new invite will be sent to attempt reconnection. This is supported only for 1v1 games
 - (BOOL)match:(GKMatch *)match shouldReinviteDisconnectedPlayer:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
-- (BOOL)match:(GKMatch *)match shouldReinvitePlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use shouldReinviteDisconnectedPlayer:") __TVOS_UNAVAILABLE;
 
+/*** These protocol methods are obsoleted. They will never be invoked and their implementation does nothing***/
+- (void)match:(GKMatch *)match didReceiveData:(NSData *)data fromPlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This is never invoked and its implementation does nothing, use match:didReceiveData:fromRemotePlayer:") __TVOS_UNAVAILABLE;
+- (void)match:(GKMatch *)match player:(NSString *)playerID didChangeState:(GKPlayerConnectionState)state NS_DEPRECATED(10_8, 10_8, 4_1, 8_0, "This is never invoked and its implementation does nothing, use match:player:didChangeConnectionState:") __TVOS_UNAVAILABLE;
+- (BOOL)match:(GKMatch *)match shouldReinvitePlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "This is never invoked and its implementation does nothing, use shouldReinviteDisconnectedPlayer:") __TVOS_UNAVAILABLE;
 @end
 
-@interface GKMatch (Deprecated)
+@interface GKMatch (Obsoleted)
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)chooseBestHostPlayerWithCompletionHandler:(void(^)(NSString * __nullable playerID))completionHandler NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "This is never invoked and its implementation does nothing, use chooseBestHostingPlayerWithCompletionHandler:") __TVOS_UNAVAILABLE;
+
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (BOOL)sendData:(NSData *)data toPlayers:(NSArray<NSString *> *)playerIDs withDataMode:(GKMatchSendDataMode)mode error:(NSError **)error NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This is never invoked and its implementation does nothing, use sendData:toPlayers:dataMode:error:") __TVOS_UNAVAILABLE;
 
-- (void)chooseBestHostPlayerWithCompletionHandler:(void(^)(NSString * __nullable playerID))completionHandler NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "use chooseBestHostingPlayerWithCompletionHandler:") __TVOS_UNAVAILABLE;
-- (BOOL)sendData:(NSData *)data toPlayers:(NSArray<NSString *> *)playerIDs withDataMode:(GKMatchSendDataMode)mode error:(NSError **)error NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use sendData:toPlayers:dataMode:error:") __TVOS_UNAVAILABLE;
-@property(nonatomic, readonly) NSArray<NSString *> *playerIDs NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use players") __TVOS_UNAVAILABLE;   // NSStrings of player identifiers in the match
+/*** This property is obsolete.  ***/
+@property(nonatomic, nullable, readonly) NSArray<NSString *> *playerIDs NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This is never invoked and its implementation does nothing, use players instead.") __TVOS_UNAVAILABLE;   // NSStrings of player identifiers in the match
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h	2020-06-18 10:47:28.000000000 -0400
@@ -11,7 +11,7 @@
 @class GKMatch;
 
 
-// Possible invitee responses
+/// Possible invitee responses
 typedef NS_ENUM(NSInteger, GKInviteRecipientResponse) {
     GKInviteRecipientResponseAccepted           = 0,
     GKInviteRecipientResponseDeclined           = 1,
@@ -32,29 +32,38 @@
 typedef GKInviteRecipientResponse GKInviteeResponse;
 
 NS_ASSUME_NONNULL_BEGIN
-// GKMatchRequest represents the parameters needed to create the match.
+/// GKMatchRequest represents the parameters needed to create the match.
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_AVAILABLE(3_0)
 @interface GKMatchRequest : NSObject
 
-@property(assign) NSUInteger minPlayers;     // Minimum number of players for the match
-@property(assign) NSUInteger maxPlayers;     // Maximum number of players for the match
-@property(assign) NSUInteger playerGroup;    // The player group identifier. Matchmaking will only take place between players in the same group.
-@property(assign) uint32_t playerAttributes; // optional mask that specifies the role that the local player would like to play in the game.  If this value is 0 (the default), this property is ignored. If the value is nonzero, then automatching uses the value as a mask that restricts the role the player can play in the group. Automatching with player attributes matches new players into the game so that the bitwise OR of the masks of all the players in the resulting match equals 0xFFFFFFFF.
-@property(retain, nullable) NSArray<GKPlayer *> *recipients NS_AVAILABLE(10_10, 8_0);  // Array of GKPlayers to invite, or nil if none. This array can also include local guest players.
-@property(retain, nullable) NSArray<NSString *> *playersToInvite NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use recipients") __TVOS_UNAVAILABLE; // Array of player IDs to invite, or nil if none
+/// Minimum number of players for the match
+@property(assign) NSUInteger minPlayers;
 
-// Message sent to invited players, may be modified if using GKMatchmakerViewController
+/// Maximum number of players for the match
+@property(assign) NSUInteger maxPlayers;
+
+/// The player group identifier. Matchmaking will only take place between players in the same group.
+@property(assign) NSUInteger playerGroup;
+
+/// optional mask that specifies the role that the local player would like to play in the game.  If this value is 0 (the default), this property is ignored. If the value is nonzero, then automatching uses the value as a mask that restricts the role the player can play in the group. Automatching with player attributes matches new players into the game so that the bitwise OR of the masks of all the players in the resulting match equals 0xFFFFFFFF.
+@property(assign) uint32_t playerAttributes;
+
+/// Array of GKPlayers to invite, or nil if none. This array can also include local guest players.
+@property(retain, nullable) NSArray<GKPlayer *> *recipients NS_AVAILABLE(10_10, 8_0);
+
+/// Message sent to invited players, may be modified if using GKMatchmakerViewController
+/// Will return nil if the player is underage or restricted.
 @property(copy, nullable)   NSString *inviteMessage NS_AVAILABLE(10_8, 6_0);
 
-// Default number of players to use during matchmaking.  If not set we default to maxPlayers
+/// Default number of players to use during matchmaking.  If not set we default to maxPlayers
 @property(assign) NSUInteger defaultNumberOfPlayers NS_AVAILABLE(10_8, 6_0);
 
-// Whether or not a match will be created only using auto-match.  If YES, then a player will not be able to
-// invite anyone (including contacts, friends, and nearby players) to the match, but rely on auto-matching to
-// find players for the match.  Default is NO.
+/// Whether or not a match will be created only using auto-match.  If YES, then a player will not be able to
+/// invite anyone (including contacts, friends, and nearby players) to the match, but rely on auto-matching to
+/// find players for the match.  Default is NO.
 @property(assign) BOOL restrictToAutomatch API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
-// An recipientResponseHandler can be set in order to receive responses from programmatically invited players.
+/// An recipientResponseHandler can be set in order to receive responses from programmatically invited players.
 @property(copy, nullable) void(^recipientResponseHandler)(GKPlayer *player, GKInviteRecipientResponse response) NS_AVAILABLE(10_10, 8_0);
 @property(copy, nullable) void(^inviteeResponseHandler)(NSString *playerID, GKInviteeResponse response) NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "use recipientResponseHandler") __TVOS_UNAVAILABLE;
 
@@ -64,99 +73,103 @@
     GKMatchTypeTurnBased
 };
 
-// To determine the maximum allowed players for each type of match supported.
+/// To determine the maximum allowed players for each type of match supported.
 + (NSUInteger)maxPlayersAllowedForMatchOfType:(GKMatchType)matchType NS_AVAILABLE(10_9, 6_0);
 
+@property(retain, nullable) NSArray<NSString *> *playersToInvite NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This property is obsolete, use recipients instead") __TVOS_UNAVAILABLE; // Array of player IDs to invite, or nil if none
 @end
 
 
-// GKInvite represents an accepted game invite, it is used to create a GKMatchmakerViewController
+/// GKInvite represents an accepted game invite, it is used to create a GKMatchmakerViewController
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_PROHIBITED
 @interface GKInvite : NSObject
 
 @property(readonly, retain, NS_NONATOMIC_IOSONLY) GKPlayer *sender NS_AVAILABLE(10_10, 8_0);
-@property(readonly, retain, NS_NONATOMIC_IOSONLY) NSString *inviter NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use sender") __TVOS_UNAVAILABLE;
 @property(readonly, getter=isHosted, NS_NONATOMIC_IOSONLY) BOOL hosted;
-@property(readonly, NS_NONATOMIC_IOSONLY) NSUInteger playerGroup NS_AVAILABLE(10_9, 6_0);      // player group from inviter's match request
-@property(readonly, NS_NONATOMIC_IOSONLY) uint32_t playerAttributes NS_AVAILABLE(10_9, 6_0);   // player attributes from inviter's match request
+/// player group from inviter's match request
+@property(readonly, NS_NONATOMIC_IOSONLY) NSUInteger playerGroup NS_AVAILABLE(10_9, 6_0);
+/// player attributes from inviter's match request
+@property(readonly, NS_NONATOMIC_IOSONLY) uint32_t playerAttributes NS_AVAILABLE(10_9, 6_0);
 
+/*** This property is obsolete. ***/
+@property(readonly, retain, NS_NONATOMIC_IOSONLY) NSString *inviter NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This property is obsolete, use sender instead") __TVOS_UNAVAILABLE;
 @end
 
-// GKInviteEventListener uses the GKLocalPlayerListener mechanism on GKLocalPlayer to listen to the two kinds of invite events that a game must respond to
+/// GKInviteEventListener uses the GKLocalPlayerListener mechanism on GKLocalPlayer to listen to the two kinds of invite events that a game must respond to
 @protocol GKInviteEventListener
 
 @optional
 
-// player:didAcceptInvite: gets called when another player accepts the invite from the local player
+/// player:didAcceptInvite: gets called when another player accepts the invite from the local player
 - (void)player:(GKPlayer *)player didAcceptInvite:(GKInvite *)invite NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
-// didRequestMatchWithRecipients: gets called when the player chooses to play with another player from Game Center and it launches the game to start matchmaking
+/// didRequestMatchWithRecipients: gets called when the player chooses to play with another player from Game Center and it launches the game to start matchmaking
 - (void)player:(GKPlayer *)player didRequestMatchWithRecipients:(NSArray<GKPlayer *> *)recipientPlayers NS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED;
-- (void)player:(GKPlayer *)player didRequestMatchWithPlayers:(NSArray<NSString *> *)playerIDsToInvite NS_DEPRECATED_IOS(7_0, 8_0, "use player:didRequestMatchWithRecipients:") __TVOS_UNAVAILABLE;
 
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)player:(GKPlayer *)player didRequestMatchWithPlayers:(NSArray<NSString *> *)playerIDsToInvite NS_DEPRECATED_IOS(7_0, 8_0, "This method is obsolete.  It will never be invoked its implementation does nothing, use player:didRequestMatchWithRecipients:") __TVOS_UNAVAILABLE;
 @end
 
 
-// GKMatchmaker is a singleton object to manage match creation from invites and auto-matching.
+/// GKMatchmaker is a singleton object to manage match creation from invites and auto-matching.
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_PROHIBITED
 @interface GKMatchmaker : NSObject
 
-// The shared matchmaker
+/// The shared matchmaker
 + (GKMatchmaker *)sharedMatchmaker;
 
-// Get a match for an accepted invite
-// Possible reasons for error:
-// 1. Communications failure
-// 2. Invite cancelled
+/// Get a match for an accepted invite
+/// Possible reasons for error:
+/// 1. Communications failure
+/// 2. Invite cancelled
 - (void)matchForInvite:(GKInvite *)invite completionHandler:(void(^__nullable)(GKMatch * __nullable match, NSError * __nullable error))completionHandler NS_AVAILABLE(10_9, 6_0);
 
-// Auto-matching or invites to find a peer-to-peer match for the specified request. Error will be nil on success:
-// Possible reasons for error:
-// 1. Communications failure
-// 2. Unauthenticated player
-// 3. Timeout
-// Note that the players property on the returned GKMatch instance will only contain connected players. It will initially be empty as players are connecting. Implement the GKMatchDelegate method match:player:didChangeConnectionState: to listen for updates to the GKMatch instance's players property.
-
+/// Auto-matching or invites to find a peer-to-peer match for the specified request. Error will be nil on success:
+/// Possible reasons for error:
+/// 1. Communications failure
+/// 2. Unauthenticated player
+/// 3. Timeout
+/// Note that the players property on the returned GKMatch instance will only contain connected players. It will initially be empty as players are connecting. Implement the GKMatchDelegate method match:player:didChangeConnectionState: to listen for updates to the GKMatch instance's players property.
 - (void)findMatchForRequest:(GKMatchRequest *)request withCompletionHandler:(void(^__nullable)(GKMatch * __nullable match, NSError * __nullable error))completionHandler;
 
-// Auto-matching or invites for host-client match request. This returns a list of player identifiers to be included in the match. Determination and communication with the host is not part of this API.
-// When inviting, no player identifiers will be returned. Player responses will be reported via the inviteeResponseHandler.
-// Possible reasons for error:
-// 1. Communications failure
-// 2. Unauthenticated player
-// 3. Timeout
+/// Auto-matching or invites for host-client match request. This returns a list of player identifiers to be included in the match. Determination and communication with the host is not part of this API.
+/// When inviting, no player identifiers will be returned. Player responses will be reported via the inviteeResponseHandler.
+/// Possible reasons for error:
+/// 1. Communications failure
+/// 2. Unauthenticated player
+/// 3. Timeout
 - (void)findPlayersForHostedRequest:(GKMatchRequest *)request withCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable players, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 8_0);
 
-// Auto-matching or invites to add additional players to a peer-to-peer match for the specified request. Error will be nil on success:
-// Possible reasons for error:
-// 1. Communications failure
-// 2. Timeout
+/// Auto-matching or invites to add additional players to a peer-to-peer match for the specified request. Error will be nil on success:
+/// Possible reasons for error:
+/// 1. Communications failure
+/// 2. Timeout
 - (void)addPlayersToMatch:(GKMatch *)match matchRequest:(GKMatchRequest *)matchRequest completionHandler:(void (^__nullable)(NSError * __nullable error))completionHandler;
 
-// Cancel matchmaking and any pending invites
+/// Cancel matchmaking and any pending invites
 - (void)cancel;
 
-// Cancel a pending invitation to a player
+/// Cancel a pending invitation to a player
 - (void)cancelPendingInviteToPlayer:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
 
-// Call this when finished with all programmatic P2P invites/matchmaking, for compatability with connected players using GKMatchmakerViewController.
+/// Call this when finished with all programmatic P2P invites/matchmaking, for compatability with connected players using GKMatchmakerViewController.
 - (void)finishMatchmakingForMatch:(GKMatch *)match NS_AVAILABLE(10_9, 6_0);
 
-// Query the server for recent activity in the specified player group. A larger value indicates that a given group has seen more recent activity. Error will be nil on success.
-// Possible reasons for error:
-// 1. Communications failure
+/// Query the server for recent activity in the specified player group. A larger value indicates that a given group has seen more recent activity. Error will be nil on success.
+/// Possible reasons for error:
+/// 1. Communications failure
 - (void)queryPlayerGroupActivity:(NSUInteger)playerGroup withCompletionHandler:(void(^__nullable)(NSInteger activity, NSError * __nullable error))completionHandler;
 
-// Query the server for recent activity for all the player groups of that game. Error will be nil on success.
-// Possible reasons for error:
-// 1. Communications failure
+/// Query the server for recent activity for all the player groups of that game. Error will be nil on success.
+/// Possible reasons for error:
+/// 1. Communications failure
 - (void)queryActivityWithCompletionHandler:(void(^__nullable)(NSInteger activity, NSError * __nullable error))completionHandler;
 
 
-// Start browsing for nearby players that can be invited to a match. The reachableHandler will be called for each player found with a compatible game. It may be called more than once for the same player if that player ever becomes unreachable (e.g. moves out of range). You should call stopBrowsingForNearbyPlayers when finished browsing.
+/// Start browsing for nearby players that can be invited to a match. The reachableHandler will be called for each player found with a compatible game. It may be called more than once for the same player if that player ever becomes unreachable (e.g. moves out of range). You should call stopBrowsingForNearbyPlayers when finished browsing.
 - (void)startBrowsingForNearbyPlayersWithHandler:(void(^__nullable)(GKPlayer *player, BOOL reachable))reachableHandler NS_AVAILABLE(10_10, 8_0);
 
-// Stop browsing for nearby players.
+/// Stop browsing for nearby players.
 - (void)stopBrowsingForNearbyPlayers  NS_AVAILABLE(10_9, 6_0);
 
 @end
@@ -164,10 +177,16 @@
 @interface GKMatchmaker (GKDeprecated)
 
 @property(nonatomic, nullable, copy) void(^inviteHandler)(GKInvite *acceptedInvite, NSArray * __nullable playerIDsToInvite) NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use registerListener on GKLocalPlayer to register an object that implements the GKInviteEventListenerProtocol instead") __TVOS_UNAVAILABLE;
+@end
+
+@interface GKMatchmaker (Obsoleted)
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)startBrowsingForNearbyPlayersWithReachableHandler:(void(^__nullable)(NSString *playerID, BOOL reachable))reachableHandler NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "This is never invoked and its implementation does nothing, Use startBrowsingForNearbyPlayersWithHandler: instead") __TVOS_UNAVAILABLE;
 
-- (void)startBrowsingForNearbyPlayersWithReachableHandler:(void(^__nullable)(NSString *playerID, BOOL reachable))reachableHandler NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "Use startBrowsingForNearbyPlayersWithHandler: instead") __TVOS_UNAVAILABLE;
-- (void)cancelInviteToPlayer:(NSString *)playerID NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "use cancelPendingInviteToPlayer:") __TVOS_UNAVAILABLE;
-- (void)findPlayersForHostedMatchRequest:(GKMatchRequest *)request withCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable playerIDs, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use findPlayersForHostedRequest:") __TVOS_UNAVAILABLE;
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)cancelInviteToPlayer:(NSString *)playerID NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "This is never invoked and its implementation does nothing, use cancelPendingInviteToPlayer:") __TVOS_UNAVAILABLE;
 
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)findPlayersForHostedMatchRequest:(GKMatchRequest *)request withCompletionHandler:(void(^__nullable)(NSArray<NSString *> * __nullable playerIDs, NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This is never invoked and its implementation does nothing, use findPlayersForHostedRequest:") __TVOS_UNAVAILABLE;
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmakerViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmakerViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmakerViewController.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmakerViewController.h	2020-06-18 10:48:54.000000000 -0400
@@ -9,7 +9,13 @@
 
 @protocol GKMatchmakerViewControllerDelegate;
 
-// View controller to invite friends, respond to invites, and perform auto-matching. Present modally from the top view controller.
+typedef NS_ENUM(NSInteger, GKMatchmakingMode) {
+    GKMatchmakingModeDefault = 0,
+    GKMatchmakingModeNearbyOnly = 1,
+    GKMatchmakingModeAutomatchOnly = 2
+};
+
+/// View controller to invite friends, respond to invites, and perform auto-matching. Present modally from the top view controller.
 #if TARGET_OS_IPHONE
 
 #import <Foundation/Foundation.h> // NS_ASSUME_NONNULL_BEGIN
@@ -20,68 +26,64 @@
 @interface GKMatchmakerViewController : UINavigationController
 
 #else
-#import <GameCenterUICore/GKDialogController.h>
+#import <GameKit/GKDialogController.h>
 NS_ASSUME_NONNULL_BEGIN
 NS_CLASS_AVAILABLE(10_8, 4_1)
-@interface GKMatchmakerViewController : NSViewController <GKViewController> {
-    id _remoteViewController;
-    id<GKMatchmakerViewControllerDelegate> _matchmakerDelegateWeak;
-    GKMatchRequest *_matchRequest;
-    GKInvite *_acceptedInvite;
-    GKMatch *_match;
-    BOOL _hosted;
-    BOOL _finished;
-    BOOL _internalFlag;
-    NSMutableArray *_hostedPlayers;
-}
-
+@interface GKMatchmakerViewController : NSViewController <GKViewController>
 #endif
-@property(nonatomic, nullable, assign) id<GKMatchmakerViewControllerDelegate>     matchmakerDelegate;
+@property(nonatomic, nullable, weak) id<GKMatchmakerViewControllerDelegate>     matchmakerDelegate;
 @property(nonatomic, readonly, strong) GKMatchRequest                   *matchRequest;
-@property(nonatomic, assign, getter=isHosted) BOOL                      hosted;  // set to YES to receive hosted (eg. not peer-to-peer) match results. Will cause the controller to return an array of players instead of a match.
+/// set to YES to receive hosted (eg. not peer-to-peer) match results. Will cause the controller to return an array of players instead of a match.
+@property(nonatomic, assign, getter=isHosted) BOOL                      hosted;// set to YES to receive hosted (eg. not peer-to-peer) match results. Will cause the controller to return an array of players instead of a match.
+/// this controls which mode of matchmaking to support in the UI (all, nearby only or automatch only).  Throws an exeption if you can not set to the desired mode (due to restrictions)
+@property(nonatomic, assign) GKMatchmakingMode                          matchmakingMode;
 
-// Initialize with a matchmaking request, allowing the user to send invites and/or start matchmaking
+/// Initialize with a matchmaking request, allowing the user to send invites and/or start matchmaking
 - (nullable id)initWithMatchRequest:(GKMatchRequest *)request;
 
-// Initialize with an accepted invite, allowing the user to see the status of other invited players and get notified when the game starts
+/// Initialize with an accepted invite, allowing the user to see the status of other invited players and get notified when the game starts
 - (nullable id)initWithInvite:(GKInvite *)invite;
 
-// Add additional players (not currently connected) to an existing peer-to-peer match.  
-// Apps should elect a single device to do this, otherwise conflicts could arise resulting in unexpected connection errors.
+/// Add additional players (not currently connected) to an existing peer-to-peer match.
+/// Apps should elect a single device to do this, otherwise conflicts could arise resulting in unexpected connection errors.
 - (void)addPlayersToMatch:(GKMatch *)match NS_AVAILABLE(10_8, 5_0);
 
-// Update the displayed connection status for a remote server-hosted player
-- (void)setHostedPlayer:(NSString *)playerID connected:(BOOL)connected NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use setHostedPlayer:didConnect:") __TVOS_UNAVAILABLE;
 - (void)setHostedPlayer:(GKPlayer *)player didConnect:(BOOL)connected NS_AVAILABLE(10_10, 8_0);
 
-#if TARGET_OS_IPHONE
-// Deprecated, use setHostedPlayer:connected: instead.
-- (void)setHostedPlayerReady:(NSString *)playerID NS_DEPRECATED(NA, NA, 4_1, 5_0) __TVOS_UNAVAILABLE;
-#endif
-
-// deprecated, set the message on the match request instead
+/// deprecated, set the message on the match request instead
 @property(nonatomic, nullable, copy) NSString *defaultInvitationMessage NS_DEPRECATED(10_8, 10_10, 5_0, 7_0) __TVOS_UNAVAILABLE; // default message to use when inviting friends. Can be edited by the user.
+@end
+
+@interface GKMatchmakerViewController (Obsoleted)
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)setHostedPlayer:(NSString *)playerID connected:(BOOL)connected NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "This is never invoked and its implementation does nothing, use setHostedPlayer:didConnect:") __TVOS_UNAVAILABLE;
 
+#if TARGET_OS_IPHONE
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)setHostedPlayerReady:(NSString *)playerID NS_DEPRECATED(NA, NA, 4_1, 5_0, "This is never invoked and its implementation does nothing, use setHostedPlayer:connected: instead") __TVOS_UNAVAILABLE;
+#endif
 @end
 
 @protocol GKMatchmakerViewControllerDelegate <NSObject>
 @required
-// The user has cancelled matchmaking
+/// The user has cancelled matchmaking
 - (void)matchmakerViewControllerWasCancelled:(GKMatchmakerViewController *)viewController NS_AVAILABLE(10_8, 4_1);
 
-// Matchmaking has failed with an error
+/// Matchmaking has failed with an error
 - (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFailWithError:(NSError *)error NS_AVAILABLE(10_8, 4_1);
 
 @optional
-// A peer-to-peer match has been found, the game should start
+/// A peer-to-peer match has been found, the game should start
 - (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFindMatch:(GKMatch *)match NS_AVAILABLE(10_8, 4_1);
 
-// Players have been found for a server-hosted game, the game should start
+/// Players have been found for a server-hosted game, the game should start
 - (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFindHostedPlayers:(NSArray<GKPlayer *> *)players NS_AVAILABLE(10_10, 8_0);
-- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFindPlayers:(NSArray<NSString *> *)playerIDs NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use matchmakerViewController:didFindHostedPlayers:") __TVOS_UNAVAILABLE;
 
-// An invited player has accepted a hosted invite.  Apps should connect through the hosting server and then update the player's connected state (using setConnected:forHostedPlayer:)
+/// An invited player has accepted a hosted invite.  Apps should connect through the hosting server and then update the player's connected state (using setConnected:forHostedPlayer:)
 - (void)matchmakerViewController:(GKMatchmakerViewController *)viewController hostedPlayerDidAccept:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
-- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didReceiveAcceptFromHostedPlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use matchmakerViewController:hostedPlayerDidAccept:") __TVOS_UNAVAILABLE;
+
+/*** These protocol methods are obsoleted. They will never be invoked and their implementation does nothing***/
+- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFindPlayers:(NSArray<NSString *> *)playerIDs NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "This is never invoked and its implementation does nothing, use matchmakerViewController:didFindHostedPlayers:") __TVOS_UNAVAILABLE;
+- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didReceiveAcceptFromHostedPlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "This is never invoked and its implementation does nothing, use matchmakerViewController:hostedPlayerDidAccept:") __TVOS_UNAVAILABLE;
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKNotificationBanner.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKNotificationBanner.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKNotificationBanner.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKNotificationBanner.h	2020-06-18 10:47:28.000000000 -0400
@@ -7,8 +7,8 @@
 
 #import <Foundation/Foundation.h>
 
-// Asynchronously shows a notification banner like the one used for Game Center’s “Welcome Back” message. 
-// If a banner is already being displayed, additional banners will be shown in sequence. Use this to notify the user of game events, high scores, completed achievements, etc.
+/// Asynchronously shows a notification banner like the one used for Game Center’s “Welcome Back” message.
+/// If a banner is already being displayed, additional banners will be shown in sequence. Use this to notify the user of game events, high scores, completed achievements, etc.
 
 NS_CLASS_AVAILABLE(10_8, 5_0)
 @interface GKNotificationBanner : NSObject
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h	2020-03-06 13:50:16.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h	2020-06-18 10:47:28.000000000 -0400
@@ -15,29 +15,33 @@
 @class GKLocalPlayer;
 @class UIImage;
 
+/// Deprecated methods that previously returned player IDs will return GKPlayerIDNoLongerAvailable instead.
+extern NSString * _Nonnull const GKPlayerIDNoLongerAvailable API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_AVAILABLE(3_0)
+
 @interface GKPlayer : GKBasePlayer
 
-// Load the Game Center players for the playerIDs provided. Error will be nil on success.
-// Possible reasons for error:
-// 1. Unauthenticated local player
-// 2. Communications failure
-// 3. Invalid player identifier
+/// Load the Game Center players for the playerIDs provided. Error will be nil on success.
+/// Possible reasons for error:
+/// 1. Unauthenticated local player
+/// 2. Communications failure
+/// 3. Invalid player identifier
 + (void)loadPlayersForIdentifiers:(nonnull NSArray<NSString *> *)identifiers withCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable players, NSError * __nullable error))completionHandler;
 
-//  This convenience method checks if the gamePlayerID and the teamPlayerID (scopedIDs) are persistent or unique for the instantiation of this app.
+///  This convenience method checks if the gamePlayerID and the teamPlayerID (scopedIDs) are persistent or unique for the instantiation of this app.
 - (BOOL)scopedIDsArePersistent API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
-//  This is the local player's unique and persistent ID that is scoped to this application. For non-local players, this ID is unique for this instantiation of this app.
+///  This is the local player's unique and persistent ID that is scoped to this application. For non-local players, this ID is unique for this instantiation of this app.
 @property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *gamePlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
 
-//  This is the local player's unique and persistent ID that is scoped to the Apple Store Connect Team identifier of this application. For non-local players, this ID is unique for this instantiation of this app.
+///  This is the local player's unique and persistent ID that is scoped to the Apple Store Connect Team identifier of this application. For non-local players, this ID is unique for this instantiation of this app.
 @property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *teamPlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
 
-// This is player's alias to be displayed. The display name may be very long, so be sure to use appropriate string truncation API when drawing.
+/// This is player's alias to be displayed. The display name may be very long, so be sure to use appropriate string truncation API when drawing.
 @property(readonly, nonnull, NS_NONATOMIC_IOSONLY)          NSString    *displayName NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
-// The alias property contains the player's nickname. When you need to display the name to the user, consider using displayName instead. The nickname is unique but not invariant: the player may change their nickname. The nickname may be very long, so be sure to use appropriate string truncation API when drawing.
+/// The alias property contains the player's nickname. When you need to display the name to the user, consider using displayName instead. The nickname is unique but not invariant: the player may change their nickname. The nickname may be very long, so be sure to use appropriate string truncation API when drawing.
 @property(readonly, copy, nonnull, NS_NONATOMIC_IOSONLY)    NSString    *alias;
 
 + (nonnull instancetype)anonymousGuestPlayerWithIdentifier:(nonnull NSString *)guestIdentifier NS_AVAILABLE(10_11, 9_0) __WATCHOS_PROHIBITED;
@@ -67,7 +71,7 @@
 @end
 
 
-// Notification will be posted whenever the player details changes. The object of the notification will be the player.
+/// Notification will be posted whenever the player details changes. The object of the notification will be the player.
 GK_EXTERN_WEAK NSNotificationName __nonnull GKPlayerDidChangeNotificationName;
 
 @interface GKPlayer (Deprecated)
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicConstants.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicConstants.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicConstants.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicConstants.h	2020-06-18 10:47:28.000000000 -0400
@@ -7,32 +7,32 @@
 
 #import <Foundation/Foundation.h>
 
-/* Delivery options for GKSession's -(BOOL)sendData... methods.
+/** Delivery options for GKSession's -(BOOL)sendData... methods.
 */
 typedef NS_ENUM(int, GKSendDataMode)
 {
-    GKSendDataReliable,        // a.s.a.p. but requires fragmentation and reassembly for large messages, may stall if network congestion occurs
-    GKSendDataUnreliable,    // best effort and immediate, but no guarantees of delivery or order; will not stall.
+    GKSendDataReliable,         /// a.s.a.p. but requires fragmentation and reassembly for large messages, may stall if network congestion occurs
+    GKSendDataUnreliable,       /// best effort and immediate, but no guarantees of delivery or order; will not stall.
 } NS_ENUM_DEPRECATED(10_8, 10_10, 3_0, 7_0);
 
 /* Specifies how GKSession behaves when it is made available.
 */
 typedef NS_ENUM(int, GKSessionMode)
 {
-    GKSessionModeServer,    // delegate will get -didReceiveConnectionRequestFromPeer callback when a client wants to connect
-    GKSessionModeClient,    // delegate will get -session:peer:didChangeState: callback with GKPeerStateAvailable, or GKPeerStateUnavailable for discovered servers
-    GKSessionModePeer,      // delegate will get -didReceiveConnectionRequestFromPeer when a peer wants to connect, and -session:peer:didChangeState: callback with GKPeerStateAvailable, or GKPeerStateUnavailable for discovered servers
+    GKSessionModeServer,    /// delegate will get -didReceiveConnectionRequestFromPeer callback when a client wants to connect
+    GKSessionModeClient,    /// delegate will get -session:peer:didChangeState: callback with GKPeerStateAvailable, or GKPeerStateUnavailable for discovered servers
+    GKSessionModePeer,      /// delegate will get -didReceiveConnectionRequestFromPeer when a peer wants to connect, and -session:peer:didChangeState: callback with GKPeerStateAvailable, or GKPeerStateUnavailable for discovered servers
 } NS_ENUM_DEPRECATED(10_8, 10_10, 3_0, 7_0);
 
-/* Specifies the type of peers to return in method -peersWithConnectionState:
+/** Specifies the type of peers to return in method -peersWithConnectionState:
 */
 typedef NS_ENUM(int, GKPeerConnectionState)
 {
-    GKPeerStateAvailable,    // not connected to session, but available for connectToPeer:withTimeout:
-    GKPeerStateUnavailable,  // no longer available
-    GKPeerStateConnected,    // connected to the session
-    GKPeerStateDisconnected, // disconnected from the session
-    GKPeerStateConnecting,   // waiting for accept, or deny response
+    GKPeerStateAvailable,    /// not connected to session, but available for connectToPeer:withTimeout:
+    GKPeerStateUnavailable,  /// no longer available
+    GKPeerStateConnected,    /// connected to the session
+    GKPeerStateDisconnected, /// disconnected from the session
+    GKPeerStateConnecting,   /// waiting for accept, or deny response
 } NS_ENUM_DEPRECATED(10_8, 10_10, 3_0, 7_0);
 
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicProtocols.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicProtocols.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicProtocols.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicProtocols.h	2020-06-18 10:47:28.000000000 -0400
@@ -5,6 +5,7 @@
  Copyright 2010 Apple Inc. All rights reserved.
 */
 
+#import <TargetConditionals.h>
 #import <Foundation/Foundation.h>
 #import <GameKit/GKPublicConstants.h>
 
@@ -13,7 +14,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/* Callbacks to the GKSession delegate.
+/** Callbacks to the GKSession delegate.
 */
 NS_DEPRECATED(10_8, 10_10, 3_0, 7_0, "Use MCSession in association with MCSessionDelegate from the MultipeerConnectivity framework instead") __TVOS_UNAVAILABLE
 @protocol GKSessionDelegate <NSObject>
@@ -27,24 +28,23 @@
 - (void)session:(GKSession *)session peer:(NSString *)peerID didChangeState:(GKPeerConnectionState)state;
 #pragma clang diagnostic pop
 
-/* Indicates a connection request was received from another peer. 
+/** Indicates a connection request was received from another peer.
  
 Accept by calling -acceptConnectionFromPeer:
 Deny by calling -denyConnectionFromPeer:
 */
 - (void)session:(GKSession *)session didReceiveConnectionRequestFromPeer:(NSString *)peerID;
 
-/* Indicates a connection error occurred with a peer, which includes connection request failures, or disconnects due to timeouts.
+/** Indicates a connection error occurred with a peer, which includes connection request failures, or disconnects due to timeouts.
 */
 - (void)session:(GKSession *)session connectionWithPeerFailed:(NSString *)peerID withError:(NSError *)error;
 
-/* Indicates an error occurred with the session such as failing to make available.
+/** Indicates an error occurred with the session such as failing to make available.
 */
 - (void)session:(GKSession *)session didFailWithError:(NSError *)error;
 
 @end
 
-
 @class GKVoiceChatService;
 
 //All clients will need to implement this protocol
@@ -53,15 +53,15 @@
 
 @required
 
-//this channel will only be used to setup voice chat, and not to send audio data. The only requirement is that messages are sent and received within a few (1-2) seconds time.
-- (void)voiceChatService:(GKVoiceChatService *)voiceChatService sendData:(NSData *)data toParticipantID:(NSString *)participantID; //must be sent within some reasonble period of time and should accept at least 512 bytes.
+///this channel will only be used to setup voice chat, and not to send audio data. The only requirement is that messages are sent and received within a few (1-2) seconds time.
+- (void)voiceChatService:(GKVoiceChatService *)voiceChatService sendData:(NSData *)data toParticipantID:(NSString *)participantID; ///must be sent within some reasonble period of time and should accept at least 512 bytes.
 
-- (NSString *)participantID; // voice chat client's participant ID
+- (NSString *)participantID; /// voice chat client's participant ID
 
 @optional
 
-//should be sent immediately with no delay on a UDP peer-to-peer connection.  
-// If this method is implemented, then the Voice Chat Service will not attempt to set up a peer-to-peer connection. And will rely on this one.  To transmit audio.
+///should be sent immediately with no delay on a UDP peer-to-peer connection.
+/// If this method is implemented, then the Voice Chat Service will not attempt to set up a peer-to-peer connection. And will rely on this one.  To transmit audio.
 - (void)voiceChatService:(GKVoiceChatService *)voiceChatService sendRealTimeData:(NSData *)data toParticipantID:(NSString *)participantID;
 
 - (void)voiceChatService:(GKVoiceChatService *)voiceChatService didStartWithParticipantID:(NSString *)participantID;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGame.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGame.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGame.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGame.h	2020-06-18 10:47:28.000000000 -0400
@@ -8,7 +8,7 @@
 #import <GameKit/GKLocalPlayer.h>
 #import <GameKit/GKSavedGameListener.h>
 
-// Class representing a saved game for the local player, or a version of a saved game when in conflict
+/// Class representing a saved game for the local player, or a version of a saved game when in conflict
 NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED __TVOS_UNAVAILABLE
 @interface GKSavedGame : NSObject <NSCopying>
 
@@ -18,7 +18,7 @@
 @property (atomic, nullable, readonly) NSString *deviceName NS_AVAILABLE(10_10, 8_0);
 @property (atomic, nullable, readonly) NSDate *modificationDate NS_AVAILABLE(10_10, 8_0);
 
-// Asynchronously load the data for this saved game. The completion handler is called with loaded data or an error.
+/// Asynchronously load the data for this saved game. The completion handler is called with loaded data or an error.
 - (void)loadDataWithCompletionHandler:(void(^__nullable)(NSData * __nullable data, NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0);
 
 @end
@@ -26,18 +26,18 @@
 #if !TARGET_OS_WATCH && !TARGET_OS_TV
 @interface GKLocalPlayer (GKSavedGame) <GKSavedGameListener>
 
-// Asynchronously fetch saved games. The handler is called with an array of GKSavedGame objects or an error.
-// If there is more than one saved game with the same name then a conflict exists. The application should determine the correct data to use and call resolveConflictingSavedGames:withData:completionHandler:. This may require data merging or asking the user.
+/// Asynchronously fetch saved games. The handler is called with an array of GKSavedGame objects or an error.
+/// If there is more than one saved game with the same name then a conflict exists. The application should determine the correct data to use and call resolveConflictingSavedGames:withData:completionHandler:. This may require data merging or asking the user.
 - (void)fetchSavedGamesWithCompletionHandler:(void(^__nullable)(NSArray<GKSavedGame *> * __nullable savedGames, NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0)  __TVOS_UNAVAILABLE;
 
-// Asynchronously save game data. If a saved game with that name already exists it is overwritten, otherwise a new one is created. The completion handler is called with the new / modified GKSavedGame or an error.
-// If the saved game was in conflict then the overwritten version will be the one with the same deviceName if present, otherwise the most recent overall.
+/// Asynchronously save game data. If a saved game with that name already exists it is overwritten, otherwise a new one is created. The completion handler is called with the new / modified GKSavedGame or an error.
+/// If the saved game was in conflict then the overwritten version will be the one with the same deviceName if present, otherwise the most recent overall.
 - (void)saveGameData:(NSData *)data withName:(NSString *)name completionHandler:(void(^__nullable)(GKSavedGame * __nullable savedGame, NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
-// Asynchronously delete saved games with the given name. The completion handler will indicate whether or not the deletion was successful.
+/// Asynchronously delete saved games with the given name. The completion handler will indicate whether or not the deletion was successful.
 - (void)deleteSavedGamesWithName:(NSString *)name completionHandler:(void(^__nullable)(NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
-// Asynchronously resolve a saved game conflict. This deletes all versions included in conflictingSavedGames and creates a new version with the given data. The completion handler is called with the newly created save and all other remaining versions or an error.
+/// Asynchronously resolve a saved game conflict. This deletes all versions included in conflictingSavedGames and creates a new version with the given data. The completion handler is called with the newly created save and all other remaining versions or an error.
 - (void)resolveConflictingSavedGames:(NSArray<GKSavedGame *> *)conflictingSavedGames withData:(NSData *)data completionHandler:(void(^__nullable)(NSArray<GKSavedGame *> * __nullable savedGames, NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGameListener.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGameListener.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGameListener.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGameListener.h	2020-06-18 10:47:29.000000000 -0400
@@ -17,10 +17,10 @@
 @protocol GKSavedGameListener <NSObject>
 @optional
 
-// Called when a player’s saved game data has been modified.
+/// Called when a player’s saved game data has been modified.
 - (void)player:(GKPlayer *)player didModifySavedGame:(GKSavedGame *)savedGame NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
-// Called when a conflict has arisen between different versions of the same saved game. This can happen when multiple devices write to the same saved game while one or more is offline. The application should determine the correct data to use, then call resolveConflictingSavedGames:withData:completionHandler:. This may require data merging or asking the user.
+/// Called when a conflict has arisen between different versions of the same saved game. This can happen when multiple devices write to the same saved game while one or more is offline. The application should determine the correct data to use, then call resolveConflictingSavedGames:withData:completionHandler:. This may require data merging or asking the user.
 - (void)player:(GKPlayer *)player hasConflictingSavedGames:(NSArray<GKSavedGame *> *)savedGames NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKScore.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKScore.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKScore.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKScore.h	2020-06-18 10:47:28.000000000 -0400
@@ -14,51 +14,65 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-// GKScore represents a score in the leaderboards.
-NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_AVAILABLE(3_0)
+/// GKScore represents a score in the leaderboards.
+API_DEPRECATED("Replaced by GKLeaderboardEntry", ios(4.1, 14.0), tvos(9.0, 14.0), macosx(10.8, 10.16), watchos(3.0, 7.0))
 @interface GKScore : NSObject <NSCoding, NSSecureCoding>
 
-// Initialize the score with the local player and current date.
+/// Initialize the score with the local player and current date.
 - (instancetype)initWithLeaderboardIdentifier:(NSString *)identifier;
 
-// Initialize the achievement for a specific player. Use to submit participant scores when ending a turn-based match.
+/// Initialize the achievement for a specific player. Use to submit participant scores when ending a turn-based match.
 - (instancetype)initWithLeaderboardIdentifier:(NSString *)identifier player:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3_0);
 
-@property(assign, NS_NONATOMIC_IOSONLY)                     int64_t     value;              // The score value as a 64bit integer.
-@property(readonly, copy, nullable, NS_NONATOMIC_IOSONLY)   NSString    *formattedValue;    // The score formatted as a string, localized with a label
+/// The score value as a 64bit integer.
+@property(assign, NS_NONATOMIC_IOSONLY)                     int64_t     value;
 
-// leaderboard identifier (required)
+/// The score formatted as a string, localized with a label
+@property(readonly, copy, nullable, NS_NONATOMIC_IOSONLY)   NSString    *formattedValue;
+
+/// leaderboard identifier (required)
 @property(copy, NS_NONATOMIC_IOSONLY)               NSString    *leaderboardIdentifier NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
-// optional additional context that allows a game to store and retrieve additional data associated with the store.  Default value of zero is returned if no value is set.
+/// optional additional context that allows a game to store and retrieve additional data associated with the store.  Default value of zero is returned if no value is set.
 @property(assign, NS_NONATOMIC_IOSONLY)                        uint64_t    context NS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0);
 
-@property(readonly, retain, NS_NONATOMIC_IOSONLY)   NSDate      *date;              // The date this score was recorded. A newly initialized, unsubmitted GKScore records the current date at init time.
-@property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY)   GKPlayer    *player NS_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3_0);          // The player that recorded the score.
-@property(readonly, assign, NS_NONATOMIC_IOSONLY)   NSInteger   rank;               // The rank of the player within the leaderboard, only valid when returned from GKLeaderboard
+/// The date this score was recorded. A newly initialized, unsubmitted GKScore records the current date at init time.
+@property(readonly, retain, NS_NONATOMIC_IOSONLY)   NSDate      *date;
+
+/// The player that recorded the score.
+@property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY)   GKPlayer    *player NS_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3_0);
+
 
-// Convenience property to make the leaderboard associated with this GKScore, the default leaderboard for this player. Default value is false.
-// If true, reporting that score will make the category this score belongs to, the default leaderboard for this user
+/// The rank of the player within the leaderboard, only valid when returned from GKLeaderboard
+@property(readonly, assign, NS_NONATOMIC_IOSONLY)   NSInteger   rank;
+
+/// Convenience property to make the leaderboard associated with this GKScore, the default leaderboard for this player. Default value is false.
+/// If true, reporting that score will make the category this score belongs to, the default leaderboard for this user
 @property(nonatomic, assign)                        BOOL        shouldSetDefaultLeaderboard     NS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0);
 
-// Report scores to the server. The value must be set, and date may be changed.
-// Possible reasons for error:
-// 1. Value not set
-// 2. Local player not authenticated
-// 3. Communications problem
+/// Report scores to the server. The value must be set, and date may be changed.
+/// Possible reasons for error:
+/// 1. Value not set
+/// 2. Local player not authenticated
+/// 3. Communications problem
 + (void)reportScores:(NSArray<GKScore *> *)scores withCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 @end
 
 @interface GKScore (Deprecated)
 
-- (instancetype)initWithLeaderboardIdentifier:(NSString *)identifier forPlayer:(NSString *)playerID NS_DEPRECATED_IOS(7_0, 8_0, "use initWithLeaderboardIdentifier:player:") __TVOS_UNAVAILABLE;
 - (void)reportScoreWithCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use +reportScores:withCompletionhandler: instead") __TVOS_UNAVAILABLE;
 - (instancetype)initWithCategory:(nullable NSString *)category NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use initWithLeaderboardIdentifier: instead") __TVOS_UNAVAILABLE;
 
-@property(readonly, retain, NS_NONATOMIC_IOSONLY)   NSString    *playerID NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use player") __TVOS_UNAVAILABLE;          // The identifier of the player that recorded the score.
 @property(copy, nullable, NS_NONATOMIC_IOSONLY) NSString *category NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use leaderboardIdentifier instead") __TVOS_UNAVAILABLE;
+@end
+
+@interface GKScore (Obsoleted)
+/*** This method is obsolete. Calling this initialiser does nothing and will return nil ***/
+- (nullable instancetype)initWithLeaderboardIdentifier:(NSString *)identifier forPlayer:(NSString *)playerID NS_DEPRECATED_IOS(7_0, 8_0, "This is never invoked and its implementation does nothing, use initWithLeaderboardIdentifier:player:") __TVOS_UNAVAILABLE;
 
+/*** This property is obsolete. ***/
+@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)   NSString    *playerID NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use player instead") __TVOS_UNAVAILABLE;          // The identifier of the player that recorded the score.
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSession.h	2020-03-06 13:50:16.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSession.h	2020-06-18 10:47:28.000000000 -0400
@@ -3,7 +3,9 @@
  GameKit
  
  Copyright 2010 Apple Inc. All rights reserved.
- 
+*/
+
+/**
  The Game Connectivity Kit (GCK) is a framework for handling connectivity and data transport in multiplayer network games.  
  
  With the GCK API, a developer can setup a game network, which consists of players connected to each other for a game.  The API supports setting up and connecting a client/server game, or a peer-to-peer game (any peer can be the game server).
@@ -15,7 +17,7 @@
 #import <GameKit/GKDefines.h>
 #import <GameKit/GKPublicProtocols.h>
 
-/* The GKSession handles networking between peers for a game, which includes establishing and maintaining connections over a game network, and network data transport.
+/** The GKSession handles networking between peers for a game, which includes establishing and maintaining connections over a game network, and network data transport.
  
  This a not a Game Center feature. To support Game Center and online play, see GKMatch.
 */
@@ -28,7 +30,7 @@
     id _session;
 }
 
-/* Creating a GKSession requires a unique identifier, sessionID, and mode.  All instances of the application must have the same sessionID in order to be able to join a game network.  Additionally, the GKSession requires a name, which is used to identify the specific instances of the application.
+/** Creating a GKSession requires a unique identifier, sessionID, and mode.  All instances of the application must have the same sessionID in order to be able to join a game network.  Additionally, the GKSession requires a name, which is used to identify the specific instances of the application.
 
 If sessionID = nil then the GKSession will use the app bundle identifier.
 If name = nil then GKSession will use the device name.
@@ -38,38 +40,38 @@
 - (id)initWithSessionID:(NSString *)sessionID displayName:(NSString *)name sessionMode:(GKSessionMode)mode NS_DEPRECATED(10_8, 10_10, 3_0, 7_0);
 #pragma clang diagnostic pop
 
-@property(assign) id<GKSessionDelegate> delegate NS_DEPRECATED(10_8, 10_10, 3_0, 7_0) __TVOS_UNAVAILABLE;
+@property(weak) id<GKSessionDelegate> delegate NS_DEPRECATED(10_8, 10_10, 3_0, 7_0) __TVOS_UNAVAILABLE;
 
 @property(readonly) NSString *sessionID;
 @property(readonly) NSString *displayName;
 @property(readonly) GKSessionMode sessionMode NS_DEPRECATED(10_8, 10_10, 3_0, 7_0);
 @property(readonly) NSString *peerID;            // session's peerID
 
-/* Toggle availability on the network based on session mode and search criteria.  Delegate will get a callback -session:didReceiveConnectionRequestFromPeer: when a peer attempts a connection.
+/** Toggle availability on the network based on session mode and search criteria.  Delegate will get a callback -session:didReceiveConnectionRequestFromPeer: when a peer attempts a connection.
 */
 @property(getter=isAvailable) BOOL available;
 
-/* The timeout for disconnecting a peer if it appears that the peer has lost connection to the game network 
+/** The timeout for disconnecting a peer if it appears that the peer has lost connection to the game network
 */
 @property(assign) NSTimeInterval disconnectTimeout; // default is 20 seconds
 
-/* Return the application chosen name of a specific peer
+/** Return the application chosen name of a specific peer
 */
 - (NSString *)displayNameForPeer:(NSString *)peerID;
 
-/* Asynchronous delivery of data to one or more peers.  Returns YES if delivery started, NO if unable to start sending, and error will be set.  Delivery will be reliable or unreliable as set by mode.
+/** Asynchronous delivery of data to one or more peers.  Returns YES if delivery started, NO if unable to start sending, and error will be set.  Delivery will be reliable or unreliable as set by mode.
 */
 - (BOOL)sendData:(NSData *) data toPeers:(NSArray *)peers withDataMode:(GKSendDataMode)mode error:(NSError **)error NS_DEPRECATED(10_8, 10_10, 3_0, 7_0);
 
-/* Asynchronous delivery to all peers.  Returns YES if delivery started, NO if unable to start sending, and error will be set.  Delivery will be reliable or unreliable as set by mode.
+/** Asynchronous delivery to all peers.  Returns YES if delivery started, NO if unable to start sending, and error will be set.  Delivery will be reliable or unreliable as set by mode.
 */
 - (BOOL)sendDataToAllPeers:(NSData *) data withDataMode:(GKSendDataMode)mode error:(NSError **)error NS_DEPRECATED(10_8, 10_10, 3_0, 7_0);    // errors: buffer full, data too big
 
-/* Set the handler to receive data sent from remote peers.
+/** Set the handler to receive data sent from remote peers.
 */
 - (void)setDataReceiveHandler:(id)handler withContext:(void *)context;  // SEL = -receiveData:fromPeer:inSession:context:
 
-/* Attempt connection to a remote peer.  Remote peer gets a callback to -session:didReceiveConnectionRequestFromPeer:.  
+/** Attempt connection to a remote peer.  Remote peer gets a callback to -session:didReceiveConnectionRequestFromPeer:.
 
 Success results in a call to delegate -session:peer:didChangeState: GKPeerStateConnected
 Failure results in a call to delegate -session:connectionWithPeerFailed:withError:
@@ -77,20 +79,20 @@
 - (void)connectToPeer:(NSString *)peerID withTimeout:(NSTimeInterval)timeout;
 - (void)cancelConnectToPeer:(NSString *)peerID;
 
-/* Methods to accept or deny a prior connection request from -session:didReceiveConnectionRequestFromPeer:
+/** Methods to accept or deny a prior connection request from -session:didReceiveConnectionRequestFromPeer:
 */
 - (BOOL)acceptConnectionFromPeer:(NSString *)peerID error:(NSError **)error;    // errors: cancelled, or timeout
 - (void)denyConnectionFromPeer:(NSString *)peerID;
 
-/* Disconnect a peer from the session (the peer gets disconnected from all connected peers).
+/** Disconnect a peer from the session (the peer gets disconnected from all connected peers).
 */
 - (void)disconnectPeerFromAllPeers:(NSString *)peerID;
 
-/* Disconnect local peer
+/** Disconnect local peer
 */
 - (void)disconnectFromAllPeers;
 
-/* Returns peers according to connection state
+/** Returns peers according to connection state
 */ 
 - (NSArray *)peersWithConnectionState:(GKPeerConnectionState)state NS_DEPRECATED(10_8, 10_10, 3_0, 7_0);
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h	2020-03-06 13:50:16.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h	2020-06-18 10:48:55.000000000 -0400
@@ -6,10 +6,11 @@
 //
 
 #import <GameKit/GKPlayer.h>
+#import <GameKit/GKLeaderboardScore.h>
 
 @class GKMatchRequest, GKTurnBasedMatch, GKTurnBasedExchange, GKTurnBasedExchangeReply, GKScore, GKAchievement;
 
-// Constants that describe the state of the overall match
+/// Constants that describe the state of the overall match
 typedef NS_ENUM(NSInteger, GKTurnBasedMatchStatus) {
     GKTurnBasedMatchStatusUnknown   = 0,
     GKTurnBasedMatchStatusOpen      = 1,
@@ -17,7 +18,7 @@
     GKTurnBasedMatchStatusMatching  = 3
 };
 
-// Constants that describe the state of individual participants in the match
+/// Constants that describe the state of individual participants in the match
 typedef NS_ENUM(NSInteger, GKTurnBasedParticipantStatus) {
     // Statuses that are set by GameKit
     GKTurnBasedParticipantStatusUnknown     = 0,
@@ -28,7 +29,7 @@
     GKTurnBasedParticipantStatusDone        = 5,    // a participant is done with this session
 };
 
-// Constants that describe the game result for a given participant who has reached the done state.  The developer is free to use these constants or add additional ones
+/// Constants that describe the game result for a given participant who has reached the done state.  The developer is free to use these constants or add additional ones
 typedef NS_ENUM(NSInteger, GKTurnBasedMatchOutcome) {
     GKTurnBasedMatchOutcomeNone         = 0,        // Participants who are not done with a match have this state
     GKTurnBasedMatchOutcomeQuit         = 1,        // Participant quit
@@ -45,59 +46,60 @@
     
 };
 
-// GKTurnBasedMatch represents an ongoing turn-based game among the matched group of participants
-// Existing matches can be shown and new matches created using GKTurnBasedMatchmakerViewController
-// A list of existing matches can be retrieved using +loadMatchesWithCompletionHandler:
-//
-// By default turn based events will badge your app.  To opt out of this add GKGameCenterBadgingDisabled  with a boolean value of YES to your info plist
-
+/// GKTurnBasedMatch represents an ongoing turn-based game among the matched group of participants
+/// Existing matches can be shown and new matches created using GKTurnBasedMatchmakerViewController
+/// A list of existing matches can be retrieved using +loadMatchesWithCompletionHandler:
+///
+/// By default turn based events will badge your app.  To opt out of this add GKGameCenterBadgingDisabled  with a boolean value of YES to your info plist
 
 NS_CLASS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0)
 @interface GKTurnBasedParticipant : NSObject
 
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY) GKPlayer            *player NS_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, nullable, strong, NS_NONATOMIC_IOSONLY) GKPlayer            *player NS_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3_0);
 @property(readonly, nullable, copy, NS_NONATOMIC_IOSONLY) NSDate                *lastTurnDate;
 @property(readonly, NS_NONATOMIC_IOSONLY)       GKTurnBasedParticipantStatus    status;
 @property(assign, NS_NONATOMIC_IOSONLY)         GKTurnBasedMatchOutcome         matchOutcome;
 @property(readonly, nullable, copy, NS_NONATOMIC_IOSONLY) NSDate                *timeoutDate NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
-// Deprecated
-@property(readonly, nullable, copy, NS_NONATOMIC_IOSONLY) NSString              *playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use player") __TVOS_UNAVAILABLE;
+@end
 
+@interface GKTurnBasedParticipant (Obsoleted)
+/*** This property is obsolete. ***/
+@property(readonly, nullable, copy, NS_NONATOMIC_IOSONLY) NSString              *playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use player") __TVOS_UNAVAILABLE;
 @end
 
 NS_ASSUME_NONNULL_BEGIN
 @protocol GKTurnBasedEventListener
 @optional
 
-// If Game Center initiates a match the developer should create a GKTurnBasedMatch from playersToInvite and present a GKTurnbasedMatchmakerViewController.
+/// If Game Center initiates a match the developer should create a GKTurnBasedMatch from playersToInvite and present a GKTurnbasedMatchmakerViewController.
 - (void)player:(GKPlayer *)player didRequestMatchWithOtherPlayers:(NSArray<GKPlayer *> *)playersToInvite NS_AVAILABLE(10_10, 8_0) API_UNAVAILABLE(watchos);
 
-// called when it becomes this player's turn.  It also gets called under the following conditions:
-//      the player's turn has a timeout and it is about to expire.
-//      the player accepts an invite from another player.
-// when the game is running it will additionally recieve turn events for the following:
-//      turn was passed to another player
-//      another player saved the match data
-// Because of this the app needs to be prepared to handle this even while the player is taking a turn in an existing match.  The boolean indicates whether this event launched or brought to forground the app.
+/// called when it becomes this player's turn.  It also gets called under the following conditions:
+///      the player's turn has a timeout and it is about to expire.
+///      the player accepts an invite from another player.
+/// when the game is running it will additionally recieve turn events for the following:
+///      turn was passed to another player
+///      another player saved the match data
+/// Because of this the app needs to be prepared to handle this even while the player is taking a turn in an existing match.  The boolean indicates whether this event launched or brought to forground the app.
 - (void)player:(GKPlayer *)player receivedTurnEventForMatch:(GKTurnBasedMatch *)match didBecomeActive:(BOOL)didBecomeActive NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
-// called when the match has ended.
+/// called when the match has ended.
 - (void)player:(GKPlayer *)player matchEnded:(GKTurnBasedMatch *)match;
 
-// this is called when a player receives an exchange request from another player.
+/// this is called when a player receives an exchange request from another player.
 - (void)player:(GKPlayer *)player receivedExchangeRequest:(GKTurnBasedExchange *)exchange forMatch:(GKTurnBasedMatch *)match NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
-// this is called when an exchange is canceled by the sender.
+/// this is called when an exchange is canceled by the sender.
 - (void)player:(GKPlayer *)player receivedExchangeCancellation:(GKTurnBasedExchange *)exchange forMatch:(GKTurnBasedMatch *)match NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
-// called when all players either respond or timeout responding to this request.  This is sent to both the turn holder and the initiator of the exchange
+/// called when all players either respond or timeout responding to this request.  This is sent to both the turn holder and the initiator of the exchange
 - (void)player:(GKPlayer *)player receivedExchangeReplies:(NSArray<GKTurnBasedExchangeReply *> *)replies forCompletedExchange:(GKTurnBasedExchange *)exchange forMatch:(GKTurnBasedMatch *)match NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
-// Called when a player chooses to quit a match and that player has the current turn.  The developer should call participantQuitInTurnWithOutcome:nextParticipants:turnTimeout:matchData:completionHandler: on the match passing in appropriate values.  They can also update matchOutcome for other players as appropriate.
+/// Called when a player chooses to quit a match and that player has the current turn.  The developer should call participantQuitInTurnWithOutcome:nextParticipants:turnTimeout:matchData:completionHandler: on the match passing in appropriate values.  They can also update matchOutcome for other players as appropriate.
 - (void)player:(GKPlayer *)player wantsToQuitMatch:(GKTurnBasedMatch *)match NS_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3_0);
 
-// Deprecated
+/// Deprecated
 - (void)player:(GKPlayer *)player didRequestMatchWithPlayers:(NSArray<NSString *> *)playerIDsToInvite NS_DEPRECATED_IOS(7_0, 8_0, "use didRequestMatchWithOtherPlayers") __TVOS_UNAVAILABLE;
 
 @end
@@ -107,21 +109,20 @@
 extern NSTimeInterval        GKTurnTimeoutDefault NS_AVAILABLE(10_9, 6_0) __WATCHOS_AVAILABLE(3_0);    // use a default timeout of one week
 extern NSTimeInterval        GKTurnTimeoutNone NS_AVAILABLE(10_9, 6_0) __WATCHOS_AVAILABLE(3_0);
 
-
 NS_CLASS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0)
 @interface GKTurnBasedMatch : NSObject
 
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSString                           *matchID;
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSDate                             *creationDate;
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedParticipant *>  *participants;          // array of GKTurnBasedParticipant objects
+@property(readonly, nullable, strong, NS_NONATOMIC_IOSONLY)  NSString                           *matchID;
+@property(readonly, nullable, strong, NS_NONATOMIC_IOSONLY)  NSDate                             *creationDate;
+@property(readonly, nullable, strong, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedParticipant *>  *participants;          // array of GKTurnBasedParticipant objects
 @property(readonly, NS_NONATOMIC_IOSONLY)                    GKTurnBasedMatchStatus             status;
 
 // This indicates the participant who has the current turn.  This is set by passing the next participant into endTurnWithNextParticipant:matchData:completionHandler:
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  GKTurnBasedParticipant  *currentParticipant;
+@property(readonly, nullable, strong, NS_NONATOMIC_IOSONLY)  GKTurnBasedParticipant  *currentParticipant;
 
 // Developer-defined data representing the current state of the game. This property is nil until loaded by loadMatchDataWithCompletionHandler:
 // The developer can submit updated matchData by passing it into endTurnWithNextParticipant:matchData:completionHandler: or endMatchInTurnWithMatchData:completionHandler:
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSData                  *matchData;
+@property(readonly, nullable, strong, NS_NONATOMIC_IOSONLY)  NSData                  *matchData;
 
 // If the developer wishes to display a message in GKTurnBasedMatchmakerViewController at the end of a turn or end of the match.  Only the current participant can set this.
 // Sets a localizable mesage that will be localized on the receiver side if the game is installed and on the sender side as a fallback.
@@ -141,13 +142,13 @@
 @property(readonly, NS_NONATOMIC_IOSONLY)          NSUInteger              matchDataMaximumSize NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 // exchanges that are in progress on this match.  Once an exchange has completed and has been resolved by merging it into the match data by the current turn holder then it will be removed from this list
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *exchanges NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, nullable, strong, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *exchanges NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // returns the exchanges that currently await a reply from the local player
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *activeExchanges NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, nullable, strong, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *activeExchanges NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // returns the exchanges that have been completed and need to be merged by the local participant.  This will be nil unless the local participant is the current turn holder for this match
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *completedExchanges NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, nullable, strong, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *completedExchanges NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // maximum data allowed for exchange data
 @property(readonly, NS_NONATOMIC_IOSONLY)          NSUInteger              exchangeDataMaximumSize NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
@@ -211,7 +212,9 @@
 - (void)endMatchInTurnWithMatchData:(NSData*)matchData completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler;
 
 // This will end the match and submit scores and achievements for all participants. Scores should be submitted for all involved players, and multiple scores may be submitted for each to different leaderboards. Earned achievements may also be submitted for any participants. You must set each participant’s matchOutcome before calling this method. All completed exchanges must be resolved or canceled before calling this.
-- (void)endMatchInTurnWithMatchData:(NSData*)matchData scores:(nullable NSArray<GKScore *> *)scores achievements:(nullable NSArray<GKAchievement *> *)achievements completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
+- (void)endMatchInTurnWithMatchData:(NSData*)matchData scores:(nullable NSArray<GKScore *> *)scores achievements:(nullable NSArray<GKAchievement *> *)achievements completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_10, 10_16, 6_0, 14_0, "pass GKLeaderboardScore to endMatchInTurnWithMatchData:scores:completionHandler instead");
+
+- (void)endMatchInTurnWithMatchData:(NSData*)matchData leaderboardScores:(NSArray<GKLeaderboardScore *> *)scores achievements:(NSArray *)achievements completionHandler:(void(^)(NSError *error))completionHandler NS_AVAILABLE(10_16, 14_0);
 
 // saves the matchData for the current turn without ending the turn.  If other players have the game running they will receive a handleTurnEventForMatch to indicate that the matchData has changed.  This is useful to initialize the game state for the first player when they take their turn or for updating the turn data due to the user taking an irreversible action within their turn.  All completed exchanges must be resolved or canceled before calling this. If you are using exchanges use saveMergedMatchData instead.  
 - (void)saveCurrentTurnWithMatchData:(NSData *)matchData completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
@@ -234,7 +237,7 @@
              localizableMessageKey:(NSString *)key
                          arguments:(NSArray<NSString *> *)arguments
                  completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
-                 
+
 // deprecated methods
 - (void)endTurnWithNextParticipant:(GKTurnBasedParticipant *)nextParticipant matchData:(NSData*)matchData completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_9, 5_0, 6_0, "Use endTurnWithNextParticipants:... instead") __TVOS_UNAVAILABLE;
 - (void)participantQuitInTurnWithOutcome:(GKTurnBasedMatchOutcome)matchOutcome nextParticipant:(GKTurnBasedParticipant *)nextParticipant matchData:(NSData*)matchData completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_9, 5_0, 6_0, "Use participantQuitInTurnWithOutcome:nextParticipants:turnTimeout:... instead") __TVOS_UNAVAILABLE;
@@ -312,7 +315,7 @@
 
 + (GKTurnBasedEventHandler *)sharedTurnBasedEventHandler NS_DEPRECATED(10_8, 10_10, 5_0, 7_0);
 
-@property (assign, NS_NONATOMIC_IOSONLY)         NSObject<GKTurnBasedEventHandlerDelegate>    *delegate NS_DEPRECATED(10_8, 10_10, 5_0, 7_0);
+@property (weak, NS_NONATOMIC_IOSONLY)         NSObject<GKTurnBasedEventHandlerDelegate>    *delegate NS_DEPRECATED(10_8, 10_10, 5_0, 7_0);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h	2020-06-18 10:47:28.000000000 -0400
@@ -11,7 +11,7 @@
 
 @protocol GKTurnBasedMatchmakerViewControllerDelegate;
 
-// View controller to manage turn-based matches, invite friends and perform auto-matching. Present modally from the top view controller.
+/// View controller to manage turn-based matches, invite friends and perform auto-matching. Present modally from the top view controller.
 #if TARGET_OS_IPHONE
 
 #import <Foundation/Foundation.h> // NS_ASSUME_NONNULL_BEGIN
@@ -22,23 +22,17 @@
 @interface GKTurnBasedMatchmakerViewController : UINavigationController
 @end
 #else
-#import <GameCenterUICore/GKDialogController.h>
+#import <GameKit/GKDialogController.h>
 NS_ASSUME_NONNULL_BEGIN
 NS_CLASS_AVAILABLE(10_8, 5_0)
-@interface GKTurnBasedMatchmakerViewController : NSViewController <GKViewController> {
-    id _remoteViewController;
-    id<GKTurnBasedMatchmakerViewControllerDelegate> __weak _turnBasedMatchmakerDelegate;
-    GKMatchRequest *_matchRequest;
-    BOOL _showExistingMatches;
-    BOOL _internalFlag;
-}
+@interface GKTurnBasedMatchmakerViewController : NSViewController <GKViewController>
 @end
 #endif
 
 @interface GKTurnBasedMatchmakerViewController ()
 
 @property (nonatomic, nullable, readwrite, weak) id<GKTurnBasedMatchmakerViewControllerDelegate> turnBasedMatchmakerDelegate;
-@property (nonatomic, readwrite, assign) BOOL showExistingMatches; // defaults to YES
+@property (nonatomic, readwrite, assign) BOOL showExistingMatches; /// defaults to YES
 
 - (id)initWithMatchRequest:(GKMatchRequest *)request;
 
@@ -47,10 +41,10 @@
 @protocol GKTurnBasedMatchmakerViewControllerDelegate <NSObject>
 @required
 
-// The user has cancelled
+/// The user has cancelled
 - (void)turnBasedMatchmakerViewControllerWasCancelled:(GKTurnBasedMatchmakerViewController *)viewController NS_AVAILABLE(10_8, 5_0);
 
-// Matchmaking has failed with an error
+/// Matchmaking has failed with an error
 - (void)turnBasedMatchmakerViewController:(GKTurnBasedMatchmakerViewController *)viewController didFailWithError:(NSError *)error NS_AVAILABLE(10_8, 5_0);
 
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChat.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChat.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChat.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChat.h	2020-06-18 10:47:28.000000000 -0400
@@ -19,12 +19,12 @@
 
 
 NS_ASSUME_NONNULL_BEGIN
-// GKVoiceChat represents an instance of a named voice communications channel
+/// GKVoiceChat represents an instance of a named voice communications channel
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_PROHIBITED
 @interface GKVoiceChat : NSObject
 
-- (void)start;  // start receiving audio from the chat
-- (void)stop;   // stop receiving audio from the chat
+- (void)start;  /// start receiving audio from the chat
+- (void)stop;   /// stop receiving audio from the chat
 
 - (void)setPlayer:(GKPlayer *)player muted:(BOOL)isMuted NS_AVAILABLE(10_10, 8_0);
 
@@ -41,11 +41,14 @@
 @end
 
 @interface GKVoiceChat (Deprecated)
-
-@property(readonly, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *playerIDs NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use players") __TVOS_UNAVAILABLE;
 @property(copy, NS_NONATOMIC_IOSONLY) void(^playerStateUpdateHandler)(NSString *playerID, GKVoiceChatPlayerState state) NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use setPlayerVoiceChatStateDidChangeHandler:") __TVOS_UNAVAILABLE;
+@end
 
-- (void)setMute:(BOOL)isMuted forPlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use setPlayer:muted:") __TVOS_UNAVAILABLE;
+@interface GKVoiceChat (Obsoleted)
+/*** This property is obsolete. ***/
+@property(readonly, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *playerIDs NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use players") __TVOS_UNAVAILABLE;
 
+/*** This method is obsolete. It will never be invoked and its implementation does nothing***/
+- (void)setMute:(BOOL)isMuted forPlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "This is never invoked and its implementation does nothing, use setPlayer:muted:") __TVOS_UNAVAILABLE;
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChatService.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChatService.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChatService.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChatService.h	2020-06-18 10:48:55.000000000 -0400
@@ -92,11 +92,12 @@
  
 */
 
+#import <TargetConditionals.h>
 #import <Foundation/Foundation.h>
 #import <GameKit/GKDefines.h>
 #import <GameKit/GKPublicProtocols.h>
 
-// This a not a Game Center feature. To support voice chat as part of Game Center online play, see GKVoiceChat.
+/// This a not a Game Center feature. To support voice chat as part of Game Center online play, see GKVoiceChat.
 @class GKVoiceChatService;
 
 // GKVoiceChatService provides voice chat capabilities depending on your networking situation.
@@ -150,3 +151,4 @@
 
 GK_EXTERN_WEAK    NSString *  const GKVoiceChatServiceErrorDomain;
 
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes	2020-04-22 02:42:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes	2020-06-18 01:23:58.000000000 -0400
@@ -110,6 +110,10 @@
   SwiftName: GKLeaderboard.TimeScope
 - Name: GKLeaderboardPlayerScope
   SwiftName: GKLeaderboard.PlayerScope
+- Name: GKLeaderboardState
+  SwiftName: GKLeaderboard.State
+- Name: GKLeaderboardType
+  SwiftName: GKLeaderboard.LeaderboardType
 - Name: GKMatchSendDataMode
   SwiftName: GKMatch.SendDataMode
 - Name: GKPhotoSize
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.h	2020-03-06 13:48:38.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.h	2020-06-18 10:47:28.000000000 -0400
@@ -23,9 +23,9 @@
 #import <ReplayKit/ReplayKit.h>
 
 #import <GameKit/GKDefines.h>
+#import <GameKit/GKAccessPoint.h>
 #import <GameKit/GKAchievement.h>
 #import <GameKit/GKAchievementDescription.h>
-#import <GameKit/GKAchievementViewController.h>
 #import <GameKit/GKBasePlayer.h>
 #import <GameKit/GKChallenge.h>
 #import <GameKit/GKChallengeEventHandler.h>
@@ -39,8 +39,9 @@
 #import <GameKit/GKGameSessionEventListener.h>
 #import <GameKit/GKGameSessionSharingViewController.h>
 #import <GameKit/GKLeaderboard.h>
+#import <GameKit/GKLeaderboardEntry.h>
+#import <GameKit/GKLeaderboardScore.h>
 #import <GameKit/GKLeaderboardSet.h>
-#import <GameKit/GKLeaderboardViewController.h>
 #import <GameKit/GKLocalPlayer.h>
 #import <GameKit/GKMatch.h>
 #import <GameKit/GKMatchmaker.h>

```