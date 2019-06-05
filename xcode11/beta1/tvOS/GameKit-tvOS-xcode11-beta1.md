#GameKit.framework

``` diff
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKAchievement.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievement.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKAchievement.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievement.h	2019-06-01 22:38:53.000000000 -0700
@@ -30,7 +30,7 @@
 - (instancetype)initWithIdentifier:(nullable NSString *)identifier;
 
 // Initialize the achievement for a specific player. Use to submit participant achievements when ending a turn-based match.
-- (instancetype)initWithIdentifier:(nullable NSString *)identifier player:(GKPlayer *)player API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (instancetype)initWithIdentifier:(nullable NSString *)identifier player:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
 
 
 // Report an array of achievements to the server. Percent complete is required. Points, completed state are set based on percentComplete. isHidden is set to NO anytime this method is invoked. Date is optional. Error will be nil on success.
@@ -38,7 +38,7 @@
 // 1. Local player not authenticated
 // 2. Communications failure
 // 3. Reported Achievement does not exist
-+ (void)reportAchievements:(NSArray<GKAchievement *> *)achievements withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8)));
++ (void)reportAchievements:(NSArray<GKAchievement *> *)achievements withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 6_0);
 
 
 @property(copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;                     // Achievement identifier
@@ -46,10 +46,10 @@
 @property(readonly, getter=isCompleted, NS_NONATOMIC_IOSONLY) BOOL completed;   // Set to NO until percentComplete = 100.
 @property(copy, readonly, NS_NONATOMIC_IOSONLY) NSDate *lastReportedDate;       // Date the achievement was last reported. Read-only. Created at initialization
 
-@property(assign, NS_NONATOMIC_IOSONLY) BOOL showsCompletionBanner API_AVAILABLE(mac(10.8), ios(mac(10.8)));             // A banner will be momentarily displayed after reporting a completed achievement
+@property(assign, NS_NONATOMIC_IOSONLY) BOOL showsCompletionBanner NS_AVAILABLE(10_8, 5_0);             // A banner will be momentarily displayed after reporting a completed achievement
 
 // The identifier of the player that earned the achievement.
-@property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY) GKPlayer *player API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+@property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY) GKPlayer *player NS_AVAILABLE(10_10, 8_0);
 
 @end
 
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKAchievementDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementDescription.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKAchievementDescription.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementDescription.h	2019-06-01 22:38:53.000000000 -0700
@@ -18,13 +18,13 @@
 + (void)loadAchievementDescriptionsWithCompletionHandler:(void(^ __nullable)(NSArray<GKAchievementDescription *> * __nullable descriptions,NSError * __nullable error))completionHandler;
 
 @property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
-@property(nonatomic, retain, nullable, readonly) NSString *groupIdentifier API_AVAILABLE(mac(10.8), ios(mac(10.8)));       // The group identifier for the achievement, if one exists.
+@property(nonatomic, retain, nullable, readonly) NSString *groupIdentifier NS_AVAILABLE(10_8, 6_0);       // The group identifier for the achievement, if one exists.
 @property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *title;                 // The title of the achievement.
 @property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *achievedDescription;   // The description for an unachieved achievement.
 @property(copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *unachievedDescription; // The description for an achieved achievement.
 @property(assign, readonly, NS_NONATOMIC_IOSONLY) NSInteger maximumPoints;         // Maximum points available for completing this achievement.
 @property(getter = isHidden, assign, readonly, NS_NONATOMIC_IOSONLY) BOOL hidden;  // Whether or not the achievement should be listed or displayed if not yet unhidden by the game.
-@property(nonatomic, getter = isReplayable, assign, readonly) BOOL replayable  API_AVAILABLE(mac(10.8), ios(mac(10.8)));  // Whether or not the achievement will be reported by the game when the user earns it again. This allows the achievement to be used for challenges when the recipient has previously earned it.
+@property(nonatomic, getter = isReplayable, assign, readonly) BOOL replayable  NS_AVAILABLE(10_8, 6_0);  // Whether or not the achievement will be reported by the game when the user earns it again. This allows the achievement to be used for challenges when the recipient has previously earned it.
 @end
 NS_ASSUME_NONNULL_END
 
@@ -34,6 +34,8 @@
 @class NSImage;
 #endif
 
+#import <GameKit/GKAchievementDescription.h>
+
 @interface GKAchievementDescription (UI)
 
 #if TARGET_OS_IPHONE
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKChallenge.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallenge.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKChallenge.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKChallenge.h	2019-06-01 22:40:52.000000000 -0700
@@ -41,8 +41,8 @@
 
 @property (nonatomic, readonly, nullable, copy) NSString *issuingPlayerID NS_DEPRECATED(10_8, 10_10, 6_0, 8_0, "Use issuingPlayer instead") __TVOS_UNAVAILABLE;
 @property (nonatomic, readonly, nullable, copy) NSString *receivingPlayerID NS_DEPRECATED(10_8, 10_10, 6_0, 8_0, "Use receivingPlayer instead") __TVOS_UNAVAILABLE;
-@property (nonatomic, readonly, nullable, copy) GKPlayer *issuingPlayer API_AVAILABLE(mac(10.10), ios(mac(10.10))); // The GKPlayer who issued the challenge
-@property (nonatomic, readonly, nullable, copy) GKPlayer *receivingPlayer API_AVAILABLE(mac(10.10), ios(mac(10.10))); // The GKPlayer who has received the challenge
+@property (nonatomic, readonly, nullable, copy) GKPlayer *issuingPlayer NS_AVAILABLE(10_10, 8_0); // The GKPlayer who issued the challenge
+@property (nonatomic, readonly, nullable, copy) GKPlayer *receivingPlayer NS_AVAILABLE(10_10, 8_0); // The GKPlayer who has received the challenge
 @property (nonatomic, readonly, assign) GKChallengeState state; // Current state of the challenge
 @property (nonatomic, readonly, retain) NSDate *issueDate; // Date the challenge was issued
 @property (nonatomic, readonly, nullable, retain) NSDate *completionDate; // Date the challenge was completed or aborted
@@ -79,7 +79,7 @@
 - (void)issueChallengeToPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message NS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "pass GKPlayers to challengeComposeControllerWithMessage:players:completionHandler: and present the view controller instead") __TVOS_UNAVAILABLE;
 
 // Use this alternative to reportScores:withCompletionHandler: to allow only certain specific challenges to be completed. Pass nil to avoid completing any challenges.
-+ (void)reportScores:(NSArray<GKScore *> *)scores withEligibleChallenges:(NSArray<GKChallenge *> *)challenges withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10)));
++ (void)reportScores:(NSArray<GKScore *> *)scores withEligibleChallenges:(NSArray<GKChallenge *> *)challenges withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0);
 
 @end
 
@@ -98,10 +98,10 @@
 - (void)issueChallengeToPlayers:(nullable NSArray<NSString *> *)playerIDs message:(nullable NSString *)message NS_DEPRECATED(10_8, 10_10, 6_0, 7_0, "pass GKPlayers to challengeComposeControllerWithMessage:players:completionHandler: and present the view controller instead") __TVOS_UNAVAILABLE;
 
 // Given a list of players, return a subset of that list containing only players that are eligible to receive a challenge for the achievement.
-- (void)selectChallengeablePlayers:(NSArray<GKPlayer *> *)players withCompletionHandler:(void(^ __nullable)(NSArray<GKPlayer *> * __nullable challengeablePlayers, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)selectChallengeablePlayers:(NSArray<GKPlayer *> *)players withCompletionHandler:(void(^ __nullable)(NSArray<GKPlayer *> * __nullable challengeablePlayers, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 8_0);
 
 // Use this alternative to reportAchievements:withCompletionHandler: to allow only certain specific challenges to be completed. Pass nil to avoid completing any challenges.
-+ (void)reportAchievements:(NSArray<GKAchievement *> *)achievements withEligibleChallenges:(NSArray<GKChallenge *> *)challenges withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10)));
++ (void)reportAchievements:(NSArray<GKAchievement *> *)achievements withEligibleChallenges:(NSArray<GKChallenge *> *)challenges withCompletionHandler:(void(^ __nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0);
 
 @end
 
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKDefines.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKDefines.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKDefines.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKDefines.h	2019-06-01 22:38:53.000000000 -0700
@@ -17,4 +17,20 @@
 #define GK_EXTERN_WEAK  GK_EXTERN __attribute__((weak_import))
 #endif
 
+#if !defined(__GK_HAS_COMPILER_ATTRIBUTE)
+# if defined(__has_attribute)
+#  define __GK_HAS_COMPILER_ATTRIBUTE(attribute) __has_attribute(attribute)
+# elif defined(__GNUC__) && __GNUC__ >= 4
+#  define __GK_HAS_COMPILER_ATTRIBUTE(attribute) (1)
+# else
+#  define __GK_HAS_COMPILER_ATTRIBUTE(attribute) (0)
+# endif
+#endif
 
+#if !defined(GK_API_DEPRECATED)
+# if __GK_HAS_COMPILER_ATTRIBUTE(deprecated) && !defined(GK_BUILDING_GK)
+#  define GK_API_DEPRECATED(...) API_DEPRECATED(__VA_ARGS__)
+# else
+#  define GK_API_DEPRECATED(...)
+# endif
+#endif
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKError.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h	2019-06-01 22:38:53.000000000 -0700
@@ -39,6 +39,30 @@
     GKErrorPlayerPhotoFailure                   = 26,
     GKErrorUbiquityContainerUnavailable         = 27,
     GKErrorMatchNotConnected                    = 28,
-    GKErrorGameSessionRequestInvalid            = 29
+    GKErrorGameSessionRequestInvalid            = 29,
+    GKErrorRestrictedToAutomatch                = 30
 };
 
+// FIXME: do we need to merge this into GKError?
+
+GK_EXTERN_WEAK NSString *__nonnull GKTournamentErrorDomain;
+
+typedef NS_ENUM(NSInteger, GKTournamentErrorCode) {
+    GKTournamentErrorUnknown                            = 1,
+    GKTournamentErrorInvalidTournament                  = 2,
+    GKTournamentErrorRegistrationNotOpen                = 3,
+    GKTournamentErrorPlayerNotRegistered                = 4,
+    GKTournamentErrorInvalidTournamentState             = 5,
+    GKTournamentErrorInvalidParticipantState            = 6,
+    GKTournamentErrorAlreadyRegistered                  = 7,
+    GKTournamentErrorDeviceConflict                     = 8,
+    GKTournamentErrorLocalPlayerCustomTournamentLimit   = 9,
+    GKTournamentErrorNotEnoughPlayers                   = 10,      // Tournament could not start because there aren't enough players
+    GKTournamentErrorCheatingDetected                   = 11,      // Cheating was detected in this tournament instance
+    GKTournamentErrorInvalidTryToken                    = 12,
+    GKTournamentErrorNetworkError                       = 13,      // Network error
+
+    // Below are temporary for the CloudKit prototype.
+    GKTournamentErrorNotSignedIntoICloud,
+    GKTournamentErrorCKServerRecordChanged,
+};
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKEventListener.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKEventListener.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKEventListener.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKEventListener.h	2019-06-01 22:38:53.000000000 -0700
@@ -16,24 +16,24 @@
 // Called when a player starts the game with the intent of playing a challenge, or intends to play a challenge after selecting it within the in-game Game Center UI.
 // player: The player who selected the challenge
 // challenge: The challenge which was selected
-- (void)player:(GKPlayer *)player wantsToPlayChallenge:(GKChallenge *)challenge API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_PROHIBITED;
+- (void)player:(GKPlayer *)player wantsToPlayChallenge:(GKChallenge *)challenge NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
 // Called when a player has received a challenge, triggered by a push notification from the server. Received only while the game is running.
 // player: The player who received the challenge
 // challenge: The challenge which was received
-- (void)player:(GKPlayer *)player didReceiveChallenge:(GKChallenge *)challenge API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_PROHIBITED;
+- (void)player:(GKPlayer *)player didReceiveChallenge:(GKChallenge *)challenge NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
 // Called when a player has completed a challenge, triggered while the game is running, or when the user has tapped a challenge notification banner while outside of the game.
 // player: The player who completed the challenge
 // challenge: The challenge which the player completed
 // friendPlayer: The friend who sent the challenge originally
-- (void)player:(GKPlayer *)player didCompleteChallenge:(GKChallenge *)challenge issuedByFriend:(GKPlayer *)friendPlayer API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_PROHIBITED;
+- (void)player:(GKPlayer *)player didCompleteChallenge:(GKChallenge *)challenge issuedByFriend:(GKPlayer *)friendPlayer NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
 // Called when a player's friend has completed a challenge which the player sent to that friend. Triggered while the game is running, or when the user has tapped a challenge notification banner while outside of the game.
 // player: The player who sent the challenge originally
 // challenge: The challenge which the player created and sent
 // friendPlayer: The friend who completed the challenge
-- (void)player:(GKPlayer *)player issuedChallengeWasCompleted:(GKChallenge *)challenge byFriend:(GKPlayer *)friendPlayer API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_PROHIBITED;
+- (void)player:(GKPlayer *)player issuedChallengeWasCompleted:(GKChallenge *)challenge byFriend:(GKPlayer *)friendPlayer NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKFriendRequestComposeViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKFriendRequestComposeViewController.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKFriendRequestComposeViewController.h	2019-06-01 22:38:53.000000000 -0700
@@ -22,7 +22,7 @@
 @interface GKFriendRequestComposeViewController : UINavigationController
 @end
 #else
-#import <GameKit/GKDialogController.h>
+#import <GameCenterUICore/GKDialogController.h>
 NS_ASSUME_NONNULL_BEGIN
 NS_CLASS_DEPRECATED(10_8, 10_12, 4_2, 10_0)
 @interface GKFriendRequestComposeViewController : NSViewController <GKViewController> {
@@ -44,7 +44,7 @@
 // Add recipients to the request.
 // If you don't specify at least one recipient before presenting the view, the recipients field will be made firstResponder, to encourage the user to add some.
 // If you add more than maxNumberOfRecipients recipients, these methods will throw an exception.
-- (void)addRecipientPlayers:(NSArray<GKPlayer *> *)players API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)addRecipientPlayers:(NSArray<GKPlayer *> *)players NS_AVAILABLE(10_10, 8_0);
 - (void)addRecipientsWithPlayerIDs:(NSArray<NSString *> *)playerIDs NS_DEPRECATED(10_8, 10_10, 4_2, 8_0, "use addRecipientPlayers:") __TVOS_UNAVAILABLE;
 - (void)addRecipientsWithEmailAddresses:(NSArray<NSString *> *)emailAddresses;
 
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKGameCenterViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameCenterViewController.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKGameCenterViewController.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameCenterViewController.h	2019-06-01 22:38:53.000000000 -0700
@@ -20,7 +20,7 @@
 #import <UIKit/UIKit.h>
 #else
 #import <Cocoa/Cocoa.h>
-#import <GameKit/GKDialogController.h>
+#import <GameCenterUICore/GKDialogController.h>
 #endif
 
 NS_ASSUME_NONNULL_BEGIN
@@ -32,7 +32,7 @@
 #else
 NS_CLASS_AVAILABLE(10_9, 6_0)
 @interface GKGameCenterViewController : NSViewController  <GKViewController> {
-	id _internal1,_internal2,_internal3;
+	id _internal1, __weak _internal2, _internal3;
     GKGameCenterViewControllerState _viewState;
     NSString *_leaderboardIdentifier;
     NSString *_leaderboardCategory;
@@ -43,24 +43,23 @@
 #endif
 
 @interface GKGameCenterViewController ()
-@property (assign, nullable, NS_NONATOMIC_IOSONLY)   id<GKGameCenterControllerDelegate>      gameCenterDelegate;
-@property (assign, NS_NONATOMIC_IOSONLY)   GKGameCenterViewControllerState         viewState __TVOS_UNAVAILABLE;
-
+@property (weak, nullable, NS_NONATOMIC_IOSONLY) id<GKGameCenterControllerDelegate> gameCenterDelegate;
+@property (assign, NS_NONATOMIC_IOSONLY) GKGameCenterViewControllerState viewState __TVOS_UNAVAILABLE;
 
 @end
 
 @interface GKGameCenterViewController (Leaderboards)
 
-@property (nonatomic, assign)   GKLeaderboardTimeScope leaderboardTimeScope API_AVAILABLE(mac(10.8), ios(mac(10.8))) __TVOS_UNAVAILABLE;
-@property (nonatomic, nullable, retain)   NSString *leaderboardIdentifier API_AVAILABLE(mac(10.10), ios(mac(10.10))) __TVOS_UNAVAILABLE;
+@property (nonatomic, assign) GKLeaderboardTimeScope leaderboardTimeScope NS_AVAILABLE(10_8, 4_1) __TVOS_UNAVAILABLE;
+@property (nonatomic, nullable, strong) NSString *leaderboardIdentifier NS_AVAILABLE(10_10, 7_0) __TVOS_UNAVAILABLE;
 
-@property (nonatomic, nullable, retain)   NSString *leaderboardCategory    NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "GKGameCenterViewController's leaderboardCategory property is deprecated. Use leaderboardIdentifier instead.") __TVOS_UNAVAILABLE;
+@property (nonatomic, nullable, strong) NSString *leaderboardCategory    NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "GKGameCenterViewController's leaderboardCategory property is deprecated. Use leaderboardIdentifier instead.") __TVOS_UNAVAILABLE;
 
 @end
 
 @protocol GKGameCenterControllerDelegate <NSObject>
 
-- (void)gameCenterViewControllerDidFinish:(GKGameCenterViewController *)gameCenterViewController API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)gameCenterViewControllerDidFinish:(GKGameCenterViewController *)gameCenterViewController NS_AVAILABLE(10_9, 6_0);
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKLeaderboard.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboard.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKLeaderboard.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboard.h	2019-06-01 22:38:53.000000000 -0700
@@ -32,7 +32,7 @@
 @property(assign, NS_NONATOMIC_IOSONLY)            GKLeaderboardTimeScope      timeScope;
 @property(assign, NS_NONATOMIC_IOSONLY)            GKLeaderboardPlayerScope    playerScope;        // Filter on friends. Does not apply to leaderboard initialized with players.
 
-@property(copy, nullable, NS_NONATOMIC_IOSONLY)              NSString          *identifier API_AVAILABLE(mac(10.10), ios(mac(10.10)));         // leaderboardID. If nil, fetch the aggregate leaderboard.
+@property(copy, nullable, NS_NONATOMIC_IOSONLY)              NSString          *identifier NS_AVAILABLE(10_10, 7_0);         // leaderboardID. If nil, fetch the aggregate leaderboard.
  
 @property(readonly, copy, nullable, NS_NONATOMIC_IOSONLY)    NSString          *title;             // Localized category title. Defaults to nil until loaded.
 @property(assign, NS_NONATOMIC_IOSONLY)            NSRange                     range;              // Leaderboards start at index 1 and the length should be less than 100. Does not apply to leaderboards initialized with players.  Exception will be thrown if developer tries to set an invalid range
@@ -42,7 +42,7 @@
 @property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY)  GKScore           *localPlayerScore;  // The local player's score
 @property(readonly, getter=isLoading)              BOOL                        loading;            // true if the leaderboard is currently loading
 
-@property(nonatomic, readonly, nullable, retain)   NSString                    *groupIdentifier    API_AVAILABLE(mac(10.9), ios(mac(10.9)));       // set when leaderboards have been designated a game group; set when loadLeaderboardsWithCompletionHandler has been called for leaderboards that support game groups
+@property(nonatomic, readonly, nullable, retain)   NSString                    *groupIdentifier    NS_AVAILABLE(10_9, 6_0);       // set when leaderboards have been designated a game group; set when loadLeaderboardsWithCompletionHandler has been called for leaderboards that support game groups
 
 // Default is the range 1-10 with Global/AllTime scopes
 // if you want to change the scopes or range, set the properites before loading the scores.
@@ -50,7 +50,7 @@
 
 // Specify an array of GKPlayers. For example, the players who are in a match together
 // Defaults to AllTime score, if you want to change the timeScope, set the property before loading the scores. Range and playerScope are not applicable. players may not be nil.
-- (instancetype)initWithPlayers:(NSArray<GKPlayer *> *)players API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (instancetype)initWithPlayers:(NSArray<GKPlayer *> *)players NS_AVAILABLE(10_10, 8_0);
 
 // Load the scores for this leader board asynchronously.  Error will be nil on success.
 // Possible reasons for error:
@@ -63,7 +63,7 @@
 // 1. Communications problem
 // 2. Unauthenticated player
 // 3. Leaderboard not present
-+ (void)loadLeaderboardsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboard *> * __nullable leaderboards, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8)));
++ (void)loadLeaderboardsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboard *> * __nullable leaderboards, NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 6_0);
 
 @end
 
@@ -85,9 +85,9 @@
  
  // Asynchronously load the image. Error will be nil on success.
 #if TARGET_OS_IPHONE
-- (void)loadImageWithCompletionHandler:(void(^__nullable)(UIImage * __nullable image, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8))) __TVOS_UNAVAILABLE;
+- (void)loadImageWithCompletionHandler:(void(^__nullable)(UIImage * __nullable image, NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 7_0) __TVOS_UNAVAILABLE;
 #else
-- (void)loadImageWithCompletionHandler:(void(^__nullable)(NSImage * __nullable image, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)loadImageWithCompletionHandler:(void(^__nullable)(NSImage * __nullable image, NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 7_0);
 #endif
 
 @end
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKLeaderboardSet.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardSet.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKLeaderboardSet.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardSet.h	2019-06-01 22:38:54.000000000 -0700
@@ -27,17 +27,18 @@
 // 1. Communications problem
 // 2. Unauthenticated player
 // 3. Set not present
-+ (void)loadLeaderboardSetsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboardSet *> * __nullable leaderboardSets, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10)));
++ (void)loadLeaderboardSetsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboardSet *> * __nullable leaderboardSets, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0);
 
 // Loads array with all leaderboards for the leaderboardSet
 // Possible reasons for error:
 // 1. Communications problem
 // 2. Unauthenticated player
-- (void)loadLeaderboardsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboard *> * __nullable leaderboards, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)loadLeaderboardsWithCompletionHandler:(void(^__nullable)(NSArray<GKLeaderboard *> * __nullable leaderboards, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0);
 
 @end
 NS_ASSUME_NONNULL_END
 
+#import <GameKit/GKLeaderboardSet.h>
 
 @interface GKLeaderboardSet (UI)
 
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKLocalPlayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKLocalPlayer.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2019-06-01 22:40:53.000000000 -0700
@@ -33,11 +33,17 @@
 // Obtain the primary GKLocalPlayer object.
 // The player is only available for offline play until logged in.
 // A temporary player is created if no account is set up.
+@property (class, readonly, nonnull) GKLocalPlayer *local;
+
+// TODO: deprecate this <rdar://problem/42128153> Swiftification: Should update objective C APIs to match our changes in swift (GKLocalPlayere.localPlayer -> local, nullability, lightweight generics)
 @property (class, readonly, nonnull) GKLocalPlayer *localPlayer;
 
 @property(readonly, getter=isAuthenticated, NS_NONATOMIC_IOSONLY)  BOOL authenticated; // Authentication state
 @property(readonly, getter=isUnderage, NS_NONATOMIC_IOSONLY)       BOOL underage;      // Underage state
 
+// A Boolean value that declares whether or not multiplayer gaming is restricted on this device.
+@property(readonly, getter=isMultiplayerGamingRestricted, nonatomic) BOOL multiplayerGamingRestricted API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+
 // The authenticate handler will be called whenever the authentication process finishes or needs to show UI. The handler may be called multiple times. Authentication will happen automatically when the handler is first set and whenever the app returns to the foreground.
 // If the authentication process needs to display UI the viewController property will be non-nil. Your application should present this view controller and continue to wait for another call of the authenticateHandler.  The view controller will be dismissed automatically.
 // Possible reasons for error:
@@ -56,14 +62,22 @@
 // Possible reasons for error:
 // 1. Communications problem
 // 2. Unauthenticated player
-- (void)loadRecentPlayersWithCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable recentPlayers, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.11), ios(mac(10.11))) __WATCHOS_AVAILABLE(3_0);
+- (void)loadRecentPlayersWithCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable recentPlayers, NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 10_0) __WATCHOS_AVAILABLE(3_0);
 ;
+
+// Asynchronously load the challengable friends list as an array of GKPlayer.  A challengable player is a friend player with friend level FL1 and FL2.  Calls completionHandler when finished. Error will be nil on success.
+// Possible reasons for error:
+// 1. Communications problem
+// 2. Unauthenticated player
+- (void)loadChallengableFriendsWithCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable challengableFriends, NSError * __nullable error))completionHandler;
+
+
 // Set the default leaderboard for the current game
 // Possible reasons for error:
 // 1. Communications problem
 // 2. Unauthenticated player
 // 3. Leaderboard not present
-- (void)setDefaultLeaderboardIdentifier:(NSString *)leaderboardIdentifier completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)setDefaultLeaderboardIdentifier:(NSString *)leaderboardIdentifier completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 
 // Load the default leaderboard identifier for the local player
@@ -71,20 +85,23 @@
 // 1. Communications problem
 // 2. Unauthenticated player
 // 3. Leaderboard not present
-- (void)loadDefaultLeaderboardIdentifierWithCompletionHandler:(void(^__nullable)(NSString * __nullable leaderboardIdentifier, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)loadDefaultLeaderboardIdentifierWithCompletionHandler:(void(^__nullable)(NSString * __nullable leaderboardIdentifier, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 
 // Generates a signature allowing 3rd party server to authenticate the GKLocalPlayer
 //Possible reasons for error:
 // 1. Communications problem
 // 2. Unauthenticated player
-- (void)generateIdentityVerificationSignatureWithCompletionHandler:(void (^__nullable)(NSURL * __nullable publicKeyUrl, NSData * __nullable signature, NSData * __nullable salt, uint64_t timestamp, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)generateIdentityVerificationSignatureWithCompletionHandler:(void (^__nullable)(NSURL * __nullable publicKeyUrl, NSData * __nullable signature, NSData * __nullable salt, uint64_t timestamp, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 @end
 
 #if TARGET_OS_WATCH
 @protocol GKLocalPlayerListener <GKChallengeListener, GKInviteEventListener, GKTurnBasedEventListener>
 @end
+#elif TARGET_OS_TV
+@protocol GKLocalPlayerListener <GKChallengeListener, GKInviteEventListener, GKTurnBasedEventListener>
+@end
 #else
 @protocol GKLocalPlayerListener <GKChallengeListener, GKInviteEventListener, GKTurnBasedEventListener, GKSavedGameListener>
 @end
@@ -93,16 +110,16 @@
 @interface GKLocalPlayer (GKLocalPlayerEvents)
 
 // A single listener may be registered once. Registering multiple times results in undefined behavior. The registered listener will receive callbacks for any selector it responds to.
-- (void)registerListener:(id<GKLocalPlayerListener>)listener API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)registerListener:(id<GKLocalPlayerListener>)listener NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
-- (void)unregisterListener:(id<GKLocalPlayerListener>)listener API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)unregisterListener:(id<GKLocalPlayerListener>)listener NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
-- (void)unregisterAllListeners API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)unregisterAllListeners NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 @end
 
 // Notification will be posted whenever authentication status changes.
-GK_EXTERN NSNotificationName GKPlayerAuthenticationDidChangeNotificationName API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+GK_EXTERN NSNotificationName GKPlayerAuthenticationDidChangeNotificationName NS_AVAILABLE(10_8, 4_1);
 
 @interface GKLocalPlayer (Deprecated)
 
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKMatch.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatch.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKMatch.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatch.h	2019-06-01 22:40:54.000000000 -0700
@@ -31,12 +31,12 @@
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_PROHIBITED
 @interface GKMatch : NSObject
 
-@property(nonatomic, readonly) NSArray<GKPlayer *> *players API_AVAILABLE(mac(10.10), ios(mac(10.10)));    // GKPlayers in the match
+@property(nonatomic, readonly) NSArray<GKPlayer *> *players NS_AVAILABLE(10_10, 8_0);    // GKPlayers in the match
 @property(nonatomic, nullable, assign) id<GKMatchDelegate> delegate;
 @property(nonatomic, readonly) NSUInteger expectedPlayerCount;
 
 // Asynchronously send data to one or more GKPlayers. Returns YES if delivery started, NO if unable to start sending and error will be set.
-- (BOOL)sendData:(NSData *)data toPlayers:(NSArray<GKPlayer *> *)players dataMode:(GKMatchSendDataMode)mode error:(NSError * __nullable * __nullable)error API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (BOOL)sendData:(NSData *)data toPlayers:(NSArray<GKPlayer *> *)players dataMode:(GKMatchSendDataMode)mode error:(NSError * __nullable * __nullable)error NS_AVAILABLE(10_10, 8_0);
 
 // Asynchronously broadcasts data to all players. Returns YES if delivery started, NO if unable to start sending and error will be set.
 - (BOOL)sendDataToAllPlayers:(NSData *)data withDataMode:(GKMatchSendDataMode)mode error:(NSError * __nullable * __nullable)error;
@@ -49,13 +49,13 @@
 - (nullable GKVoiceChat *)voiceChatWithName:(NSString *)name;
 
 // Choose the best host from among the connected players using gathered estimates for bandwidth and packet loss. This is intended for applications that wish to implement a client-server model on top of the match. The returned player ID will be nil if the best host cannot currently be determined (e.g. players are still connecting).
-- (void)chooseBestHostingPlayerWithCompletionHandler:(void(^)(GKPlayer * __nullable player))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)chooseBestHostingPlayerWithCompletionHandler:(void(^)(GKPlayer * __nullable player))completionHandler NS_AVAILABLE(10_10, 8_0);
 
 // Auto-matching to recreate a previous peer-to-peer match that became disconnected. A new match with the same set of players will be returned by the completion handler. All players should perform this when the match has ended for auto-matching to succeed. Error will be nil on success.
 // Possible reasons for error:
 // 1. Communications failure
 // 2. Timeout
-- (void)rematchWithCompletionHandler:(void(^__nullable)(GKMatch * __nullable match, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)rematchWithCompletionHandler:(void(^__nullable)(GKMatch * __nullable match, NSError * __nullable error))completionHandler NS_AVAILABLE(10_9, 6_0);
 
 @end
 
@@ -64,19 +64,19 @@
 @optional
 
 // The match received data sent from the player.
-- (void)match:(GKMatch *)match didReceiveData:(NSData *)data fromRemotePlayer:(GKPlayer *)player API_AVAILABLE(mac(10.10), ios(mac(10.10)));
-- (void)match:(GKMatch *)match didReceiveData:(NSData *)data forRecipient:(GKPlayer *)recipient fromRemotePlayer:(GKPlayer *)player API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+- (void)match:(GKMatch *)match didReceiveData:(NSData *)data fromRemotePlayer:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
+- (void)match:(GKMatch *)match didReceiveData:(NSData *)data forRecipient:(GKPlayer *)recipient fromRemotePlayer:(GKPlayer *)player NS_AVAILABLE(10_11, 9_0);
 - (void)match:(GKMatch *)match didReceiveData:(NSData *)data fromPlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use match:didReceiveData:fromRemotePlayer:") __TVOS_UNAVAILABLE;
 
 // The player state changed (eg. connected or disconnected)
-- (void)match:(GKMatch *)match player:(GKPlayer *)player didChangeConnectionState:(GKPlayerConnectionState)state API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)match:(GKMatch *)match player:(GKPlayer *)player didChangeConnectionState:(GKPlayerConnectionState)state NS_AVAILABLE(10_8, 4_1);
 - (void)match:(GKMatch *)match player:(NSString *)playerID didChangeState:(GKPlayerConnectionState)state NS_DEPRECATED(10_8, 10_8, 4_1, 8_0, "use match:player:didChangeConnectionState:") __TVOS_UNAVAILABLE;
 
 // The match was unable to be established with any players due to an error.
-- (void)match:(GKMatch *)match didFailWithError:(nullable NSError *)error API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)match:(GKMatch *)match didFailWithError:(nullable NSError *)error NS_AVAILABLE(10_8, 4_1);
 
 // This method is called when the match is interrupted; if it returns YES, a new invite will be sent to attempt reconnection. This is supported only for 1v1 games
-- (BOOL)match:(GKMatch *)match shouldReinviteDisconnectedPlayer:(GKPlayer *)player API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (BOOL)match:(GKMatch *)match shouldReinviteDisconnectedPlayer:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
 - (BOOL)match:(GKMatch *)match shouldReinvitePlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use shouldReinviteDisconnectedPlayer:") __TVOS_UNAVAILABLE;
 
 @end
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKMatchmaker.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKMatchmaker.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h	2019-06-01 22:38:53.000000000 -0700
@@ -9,6 +9,7 @@
 
 @class GKPlayer;
 @class GKMatch;
+@class GKTournament;
 
 
 // Possible invitee responses
@@ -40,17 +41,26 @@
 @property(assign) NSUInteger maxPlayers;     // Maximum number of players for the match
 @property(assign) NSUInteger playerGroup;    // The player group identifier. Matchmaking will only take place between players in the same group.
 @property(assign) uint32_t playerAttributes; // optional mask that specifies the role that the local player would like to play in the game.  If this value is 0 (the default), this property is ignored. If the value is nonzero, then automatching uses the value as a mask that restricts the role the player can play in the group. Automatching with player attributes matches new players into the game so that the bitwise OR of the masks of all the players in the resulting match equals 0xFFFFFFFF.
-@property(retain, nullable) NSArray<GKPlayer *> *recipients API_AVAILABLE(mac(10.10), ios(mac(10.10)));  // Array of GKPlayers to invite, or nil if none. This array can also include local guest players.
+@property(retain, nullable) NSArray<GKPlayer *> *recipients NS_AVAILABLE(10_10, 8_0);  // Array of GKPlayers to invite, or nil if none. This array can also include local guest players.
 @property(retain, nullable) NSArray<NSString *> *playersToInvite NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use recipients") __TVOS_UNAVAILABLE; // Array of player IDs to invite, or nil if none
 
 // Message sent to invited players, may be modified if using GKMatchmakerViewController
-@property(copy, nullable)   NSString *inviteMessage API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(copy, nullable)   NSString *inviteMessage NS_AVAILABLE(10_8, 6_0);
 
 // Default number of players to use during matchmaking.  If not set we default to maxPlayers
-@property(assign) NSUInteger defaultNumberOfPlayers API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(assign) NSUInteger defaultNumberOfPlayers NS_AVAILABLE(10_8, 6_0);
+
+// Whether or not a match will be created only using auto-match.  If YES, then a player will not be able to
+// invite anyone (including contacts, friends, and nearby players) to the match, but rely on auto-matching to
+// find players for the match.  Default is NO.
+@property(assign) BOOL restrictToAutomatch API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+
+// If supplied, then the match created from this request may only include players that are registered in this tournament.
+// If nil, then all players available for matchmaking will be considered for both tournament matches and non-tournament matches.
+@property (retain, nullable) GKTournament *tournamentForInvitePool API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 // An recipientResponseHandler can be set in order to receive responses from programmatically invited players.
-@property(copy, nullable) void(^recipientResponseHandler)(GKPlayer *player, GKInviteRecipientResponse response) API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+@property(copy, nullable) void(^recipientResponseHandler)(GKPlayer *player, GKInviteRecipientResponse response) NS_AVAILABLE(10_10, 8_0);
 @property(copy, nullable) void(^inviteeResponseHandler)(NSString *playerID, GKInviteeResponse response) NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "use recipientResponseHandler") __TVOS_UNAVAILABLE;
 
 typedef NS_ENUM(NSUInteger, GKMatchType) {
@@ -60,7 +70,7 @@
 };
 
 // To determine the maximum allowed players for each type of match supported.
-+ (NSUInteger)maxPlayersAllowedForMatchOfType:(GKMatchType)matchType API_AVAILABLE(mac(10.9), ios(mac(10.9)));
++ (NSUInteger)maxPlayersAllowedForMatchOfType:(GKMatchType)matchType NS_AVAILABLE(10_9, 6_0);
 
 @end
 
@@ -69,11 +79,11 @@
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_PROHIBITED
 @interface GKInvite : NSObject
 
-@property(readonly, retain, NS_NONATOMIC_IOSONLY) GKPlayer *sender API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+@property(readonly, retain, NS_NONATOMIC_IOSONLY) GKPlayer *sender NS_AVAILABLE(10_10, 8_0);
 @property(readonly, retain, NS_NONATOMIC_IOSONLY) NSString *inviter NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use sender") __TVOS_UNAVAILABLE;
 @property(readonly, getter=isHosted, NS_NONATOMIC_IOSONLY) BOOL hosted;
-@property(readonly, NS_NONATOMIC_IOSONLY) NSUInteger playerGroup API_AVAILABLE(mac(10.9), ios(mac(10.9)));      // player group from inviter's match request
-@property(readonly, NS_NONATOMIC_IOSONLY) uint32_t playerAttributes API_AVAILABLE(mac(10.9), ios(mac(10.9)));   // player attributes from inviter's match request
+@property(readonly, NS_NONATOMIC_IOSONLY) NSUInteger playerGroup NS_AVAILABLE(10_9, 6_0);      // player group from inviter's match request
+@property(readonly, NS_NONATOMIC_IOSONLY) uint32_t playerAttributes NS_AVAILABLE(10_9, 6_0);   // player attributes from inviter's match request
 
 @end
 
@@ -83,10 +93,10 @@
 @optional
 
 // player:didAcceptInvite: gets called when another player accepts the invite from the local player
-- (void)player:(GKPlayer *)player didAcceptInvite:(GKInvite *)invite API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_PROHIBITED;
+- (void)player:(GKPlayer *)player didAcceptInvite:(GKInvite *)invite NS_AVAILABLE(10_10, 7_0) __WATCHOS_PROHIBITED;
 
 // didRequestMatchWithRecipients: gets called when the player chooses to play with another player from Game Center and it launches the game to start matchmaking
-- (void)player:(GKPlayer *)player didRequestMatchWithRecipients:(NSArray<GKPlayer *> *)recipientPlayers API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_PROHIBITED;
+- (void)player:(GKPlayer *)player didRequestMatchWithRecipients:(NSArray<GKPlayer *> *)recipientPlayers NS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED;
 - (void)player:(GKPlayer *)player didRequestMatchWithPlayers:(NSArray<NSString *> *)playerIDsToInvite NS_DEPRECATED_IOS(7_0, 8_0, "use player:didRequestMatchWithRecipients:") __TVOS_UNAVAILABLE;
 
 @end
@@ -103,7 +113,7 @@
 // Possible reasons for error:
 // 1. Communications failure
 // 2. Invite cancelled
-- (void)matchForInvite:(GKInvite *)invite completionHandler:(void(^__nullable)(GKMatch * __nullable match, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)matchForInvite:(GKInvite *)invite completionHandler:(void(^__nullable)(GKMatch * __nullable match, NSError * __nullable error))completionHandler NS_AVAILABLE(10_9, 6_0);
 
 // Auto-matching or invites to find a peer-to-peer match for the specified request. Error will be nil on success:
 // Possible reasons for error:
@@ -120,7 +130,7 @@
 // 1. Communications failure
 // 2. Unauthenticated player
 // 3. Timeout
-- (void)findPlayersForHostedRequest:(GKMatchRequest *)request withCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable players, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)findPlayersForHostedRequest:(GKMatchRequest *)request withCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable players, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 8_0);
 
 // Auto-matching or invites to add additional players to a peer-to-peer match for the specified request. Error will be nil on success:
 // Possible reasons for error:
@@ -132,10 +142,10 @@
 - (void)cancel;
 
 // Cancel a pending invitation to a player
-- (void)cancelPendingInviteToPlayer:(GKPlayer *)player API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)cancelPendingInviteToPlayer:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
 
 // Call this when finished with all programmatic P2P invites/matchmaking, for compatability with connected players using GKMatchmakerViewController.
-- (void)finishMatchmakingForMatch:(GKMatch *)match API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)finishMatchmakingForMatch:(GKMatch *)match NS_AVAILABLE(10_9, 6_0);
 
 // Query the server for recent activity in the specified player group. A larger value indicates that a given group has seen more recent activity. Error will be nil on success.
 // Possible reasons for error:
@@ -149,10 +159,10 @@
 
 
 // Start browsing for nearby players that can be invited to a match. The reachableHandler will be called for each player found with a compatible game. It may be called more than once for the same player if that player ever becomes unreachable (e.g. moves out of range). You should call stopBrowsingForNearbyPlayers when finished browsing.
-- (void)startBrowsingForNearbyPlayersWithHandler:(void(^__nullable)(GKPlayer *player, BOOL reachable))reachableHandler API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)startBrowsingForNearbyPlayersWithHandler:(void(^__nullable)(GKPlayer *player, BOOL reachable))reachableHandler NS_AVAILABLE(10_10, 8_0);
 
 // Stop browsing for nearby players.
-- (void)stopBrowsingForNearbyPlayers  API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)stopBrowsingForNearbyPlayers  NS_AVAILABLE(10_9, 6_0);
 
 @end
 
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKMatchmakerViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmakerViewController.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKMatchmakerViewController.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmakerViewController.h	2019-06-01 22:38:53.000000000 -0700
@@ -20,7 +20,7 @@
 @interface GKMatchmakerViewController : UINavigationController
 
 #else
-#import <GameKit/GKDialogController.h>
+#import <GameCenterUICore/GKDialogController.h>
 NS_ASSUME_NONNULL_BEGIN
 NS_CLASS_AVAILABLE(10_8, 4_1)
 @interface GKMatchmakerViewController : NSViewController <GKViewController> {
@@ -37,7 +37,7 @@
 
 #endif
 @property(nonatomic, nullable, assign) id<GKMatchmakerViewControllerDelegate>     matchmakerDelegate;
-@property(nonatomic, readonly, retain) GKMatchRequest                   *matchRequest;
+@property(nonatomic, readonly, strong) GKMatchRequest                   *matchRequest;
 @property(nonatomic, assign, getter=isHosted) BOOL                      hosted;  // set to YES to receive hosted (eg. not peer-to-peer) match results. Will cause the controller to return an array of players instead of a match.
 
 // Initialize with a matchmaking request, allowing the user to send invites and/or start matchmaking
@@ -48,11 +48,11 @@
 
 // Add additional players (not currently connected) to an existing peer-to-peer match.  
 // Apps should elect a single device to do this, otherwise conflicts could arise resulting in unexpected connection errors.
-- (void)addPlayersToMatch:(GKMatch *)match API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)addPlayersToMatch:(GKMatch *)match NS_AVAILABLE(10_8, 5_0);
 
 // Update the displayed connection status for a remote server-hosted player
 - (void)setHostedPlayer:(NSString *)playerID connected:(BOOL)connected NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use setHostedPlayer:didConnect:") __TVOS_UNAVAILABLE;
-- (void)setHostedPlayer:(GKPlayer *)player didConnect:(BOOL)connected API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)setHostedPlayer:(GKPlayer *)player didConnect:(BOOL)connected NS_AVAILABLE(10_10, 8_0);
 
 #if TARGET_OS_IPHONE
 // Deprecated, use setHostedPlayer:connected: instead.
@@ -67,21 +67,21 @@
 @protocol GKMatchmakerViewControllerDelegate <NSObject>
 @required
 // The user has cancelled matchmaking
-- (void)matchmakerViewControllerWasCancelled:(GKMatchmakerViewController *)viewController API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)matchmakerViewControllerWasCancelled:(GKMatchmakerViewController *)viewController NS_AVAILABLE(10_8, 4_1);
 
 // Matchmaking has failed with an error
-- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFailWithError:(NSError *)error API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFailWithError:(NSError *)error NS_AVAILABLE(10_8, 4_1);
 
 @optional
 // A peer-to-peer match has been found, the game should start
-- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFindMatch:(GKMatch *)match API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFindMatch:(GKMatch *)match NS_AVAILABLE(10_8, 4_1);
 
 // Players have been found for a server-hosted game, the game should start
-- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFindHostedPlayers:(NSArray<GKPlayer *> *)players API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFindHostedPlayers:(NSArray<GKPlayer *> *)players NS_AVAILABLE(10_10, 8_0);
 - (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didFindPlayers:(NSArray<NSString *> *)playerIDs NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use matchmakerViewController:didFindHostedPlayers:") __TVOS_UNAVAILABLE;
 
 // An invited player has accepted a hosted invite.  Apps should connect through the hosting server and then update the player's connected state (using setConnected:forHostedPlayer:)
-- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController hostedPlayerDidAccept:(GKPlayer *)player API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)matchmakerViewController:(GKMatchmakerViewController *)viewController hostedPlayerDidAccept:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0);
 - (void)matchmakerViewController:(GKMatchmakerViewController *)viewController didReceiveAcceptFromHostedPlayer:(NSString *)playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use matchmakerViewController:hostedPlayerDidAccept:") __TVOS_UNAVAILABLE;
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKNotificationBanner.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKNotificationBanner.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKNotificationBanner.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKNotificationBanner.h	2019-06-01 22:38:53.000000000 -0700
@@ -13,8 +13,8 @@
 NS_CLASS_AVAILABLE(10_8, 5_0)
 @interface GKNotificationBanner : NSObject
 
-+ (void)showBannerWithTitle:(nullable NSString *)title message:(nullable NSString *)message completionHandler:(void(^__nullable)(void))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8)));
++ (void)showBannerWithTitle:(nullable NSString *)title message:(nullable NSString *)message completionHandler:(void(^__nullable)(void))completionHandler NS_AVAILABLE(10_8, 5_0);
 
-+ (void)showBannerWithTitle:(nullable NSString *)title message:(nullable NSString *)message duration:(NSTimeInterval)duration completionHandler:(void(^__nullable)(void))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8)));
++ (void)showBannerWithTitle:(nullable NSString *)title message:(nullable NSString *)message duration:(NSTimeInterval)duration completionHandler:(void(^__nullable)(void))completionHandler NS_AVAILABLE(10_8, 6_0);
 
 @end
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKPlayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKPlayer.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h	2019-06-01 22:38:53.000000000 -0700
@@ -25,19 +25,24 @@
 // 3. Invalid player identifier
 + (void)loadPlayersForIdentifiers:(nonnull NSArray<NSString *> *)identifiers withCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable players, NSError * __nullable error))completionHandler;
 
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSString    *playerID;
+//  This is the local player's unique and persistent ID that is scoped to this application. For non-local players, this ID is unique for this instantiation of this app.
+@property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *gamePlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
 
-// This player's full name as displayed in the Game Center in-game UI. Use this when you need to display the player's name. The display name may be very long, so be sure to use appropriate string truncation API when drawing.
-@property(readonly, nullable, NS_NONATOMIC_IOSONLY)          NSString    *displayName API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
+//  This is the local player's unique and persistent ID that is scoped to the Apple Store Connect Team identifier of this application. For non-local players, this ID is unique for this instantiation of this app.
+@property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *teamPlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
+
+// This is player's alias to be displayed. The display name may be very long, so be sure to use appropriate string truncation API when drawing.
+@property(readonly, nonnull, NS_NONATOMIC_IOSONLY)          NSString    *displayName NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 // The alias property contains the player's nickname. When you need to display the name to the user, consider using displayName instead. The nickname is unique but not invariant: the player may change their nickname. The nickname may be very long, so be sure to use appropriate string truncation API when drawing.
-@property(readonly, copy, nullable, NS_NONATOMIC_IOSONLY)    NSString    *alias;
+@property(readonly, copy, nonnull, NS_NONATOMIC_IOSONLY)    NSString    *alias;
 
-+ (nonnull instancetype)anonymousGuestPlayerWithIdentifier:(nonnull NSString *)guestIdentifier API_AVAILABLE(mac(10.11), ios(mac(10.11))) __WATCHOS_PROHIBITED;
-@property(readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *guestIdentifier API_AVAILABLE(mac(10.11), ios(mac(10.11))) __WATCHOS_PROHIBITED;
++ (nonnull instancetype)anonymousGuestPlayerWithIdentifier:(nonnull NSString *)guestIdentifier NS_AVAILABLE(10_11, 9_0) __WATCHOS_PROHIBITED;
+@property(readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *guestIdentifier NS_AVAILABLE(10_11, 9_0) __WATCHOS_PROHIBITED;
 
 @end
 
+#import <GameKit/GKPlayer.h>
 
 @interface GKPlayer (UI)
 
@@ -51,9 +56,9 @@
 // Possible reasons for error:
 // 1. Communications failure
 #if TARGET_OS_IPHONE
-- (void)loadPhotoForSize:(GKPhotoSize)size withCompletionHandler:(void(^__nullable)(UIImage * __nullable photo, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)loadPhotoForSize:(GKPhotoSize)size withCompletionHandler:(void(^__nullable)(UIImage * __nullable photo, NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 5_0);
 #else
-- (void)loadPhotoForSize:(GKPhotoSize)size withCompletionHandler:(void(^__nullable)(NSImage * __nullable photo, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)loadPhotoForSize:(GKPhotoSize)size withCompletionHandler:(void(^__nullable)(NSImage * __nullable photo, NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 5_0);
 #endif
 
 @end
@@ -65,5 +70,5 @@
 @interface GKPlayer (Deprecated)
 
 @property(readonly, NS_NONATOMIC_IOSONLY)          BOOL         isFriend NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use -[GKLocalPlayer loadFriendPlayers...]") __TVOS_UNAVAILABLE;    // True if this player is a friend of the local player
-
+@property(readonly, nonnull, retain, NS_NONATOMIC_IOSONLY)  NSString *playerID GK_API_DEPRECATED( "use the teamPlayerID property to identify a player",ios(4.1,13.0),tvos(9.0,13.0),macosx(10.8,10.15));
 @end
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKRemoteUIController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKRemoteUIController.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKRemoteUIController.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKRemoteUIController.h	2019-06-01 22:38:53.000000000 -0700
@@ -0,0 +1,57 @@
+//
+//  GKViewController.h
+//  GameCenterSettings
+//
+//  Created by Jeff Watkins on 2/6/13.
+//  Copyright (c) 2013 Apple. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+@class GKRemoteUIController;
+
+typedef void (^GKRemoteUIControllerCompletionHandler)(GKRemoteUIController *controller, NSError *error);
+
+extern NSString * const GKRemoteUIApplyThemeKey;
+extern NSString * const GKRemoteUILayoutStyleKey;
+extern NSString * const GKRemoteUIErrorDomain;
+
+extern NSString * const GKRemoteUIAuthTitle;
+extern NSString * const GKRemoteUIAuthOKURL;
+extern NSString * const GKRemoteUIAuthCancelURL;
+extern NSString * const GKRemoteUIAuthUserName;
+extern NSString * const GKRemoteUIAuthPassword;
+extern NSString * const GKRemoteUIAuthErrorMessage;
+
+typedef enum {
+    GKRemoteUILayoutStylePhone,
+    GKRemoteUILayoutStyleModalPad,
+    GKRemoteUILayoutStyleFullscreenPad
+} GKRemoteUILayoutStyle;
+
+typedef enum {
+    GKRemoteUIErrorTypeCancelledByServer = 0,
+    GKRemoteUIErrorTypeNoServerImplementation = 1,
+    GKRemoteUIErrorTypeNoData = 2,
+    GKRemoteUIErrorTypeNeedsAuth = 3,
+    GKRemoteUIErrorTypeCanceledByUser = 4
+} GKRemoteUIErrorType;
+
+@protocol GKRemoteUIAuxiliaryViewDelegate <NSObject>
+@optional
+- (void)auxiliaryView:(UIView *)auxiliaryView pressedButton:(NSString *)buttonName attributes:(NSDictionary *)attributes;
+- (void)auxiliaryView:(UIView *)auxiliaryView pressedLink:(NSString *)linkURLString attributes:(NSDictionary *)attributes;
+@end
+
+@interface GKRemoteUIController : NSObject <GKRemoteUIAuxiliaryViewDelegate>
+
+@property (nonatomic, copy) GKRemoteUIControllerCompletionHandler completionHandler;
+@property (nonatomic, readonly, strong) NSError *error;
+@property (nonatomic, readonly) BOOL loading;
+@property (nonatomic, assign) BOOL shouldApplyGameCenterTheme; /// Default is YES
+
++ (instancetype)remoteUIController;
+
+- (void)presentInParentNavigationController:(UINavigationController *)navigationController animated:(BOOL)animated;
+
+@end
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKSavedGame.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGame.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKSavedGame.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGame.h	2019-06-01 22:38:53.000000000 -0700
@@ -14,31 +14,31 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@property (atomic, nullable, readonly) NSString *name API_AVAILABLE(mac(10.10), ios(mac(10.10)));
-@property (atomic, nullable, readonly) NSString *deviceName API_AVAILABLE(mac(10.10), ios(mac(10.10)));
-@property (atomic, nullable, readonly) NSDate *modificationDate API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+@property (atomic, nullable, readonly) NSString *name NS_AVAILABLE(10_10, 8_0);
+@property (atomic, nullable, readonly) NSString *deviceName NS_AVAILABLE(10_10, 8_0);
+@property (atomic, nullable, readonly) NSDate *modificationDate NS_AVAILABLE(10_10, 8_0);
 
 // Asynchronously load the data for this saved game. The completion handler is called with loaded data or an error.
-- (void)loadDataWithCompletionHandler:(void(^__nullable)(NSData * __nullable data, NSError * __nullable error))handler API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)loadDataWithCompletionHandler:(void(^__nullable)(NSData * __nullable data, NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0);
 
 @end
 
-#if !TARGET_OS_WATCH
+#if !TARGET_OS_WATCH && !TARGET_OS_TV
 @interface GKLocalPlayer (GKSavedGame) <GKSavedGameListener>
 
 // Asynchronously fetch saved games. The handler is called with an array of GKSavedGame objects or an error.
 // If there is more than one saved game with the same name then a conflict exists. The application should determine the correct data to use and call resolveConflictingSavedGames:withData:completionHandler:. This may require data merging or asking the user.
-- (void)fetchSavedGamesWithCompletionHandler:(void(^__nullable)(NSArray<GKSavedGame *> * __nullable savedGames, NSError * __nullable error))handler API_AVAILABLE(mac(10.10), ios(mac(10.10)))  __TVOS_UNAVAILABLE;
+- (void)fetchSavedGamesWithCompletionHandler:(void(^__nullable)(NSArray<GKSavedGame *> * __nullable savedGames, NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0)  __TVOS_UNAVAILABLE;
 
 // Asynchronously save game data. If a saved game with that name already exists it is overwritten, otherwise a new one is created. The completion handler is called with the new / modified GKSavedGame or an error.
 // If the saved game was in conflict then the overwritten version will be the one with the same deviceName if present, otherwise the most recent overall.
-- (void)saveGameData:(NSData *)data withName:(NSString *)name completionHandler:(void(^__nullable)(GKSavedGame * __nullable savedGame, NSError * __nullable error))handler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __TVOS_UNAVAILABLE;
+- (void)saveGameData:(NSData *)data withName:(NSString *)name completionHandler:(void(^__nullable)(GKSavedGame * __nullable savedGame, NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
 // Asynchronously delete saved games with the given name. The completion handler will indicate whether or not the deletion was successful.
-- (void)deleteSavedGamesWithName:(NSString *)name completionHandler:(void(^__nullable)(NSError * __nullable error))handler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __TVOS_UNAVAILABLE;
+- (void)deleteSavedGamesWithName:(NSString *)name completionHandler:(void(^__nullable)(NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
 // Asynchronously resolve a saved game conflict. This deletes all versions included in conflictingSavedGames and creates a new version with the given data. The completion handler is called with the newly created save and all other remaining versions or an error.
-- (void)resolveConflictingSavedGames:(NSArray<GKSavedGame *> *)conflictingSavedGames withData:(NSData *)data completionHandler:(void(^__nullable)(NSArray<GKSavedGame *> * __nullable savedGames, NSError * __nullable error))handler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __TVOS_UNAVAILABLE;
+- (void)resolveConflictingSavedGames:(NSArray<GKSavedGame *> *)conflictingSavedGames withData:(NSData *)data completionHandler:(void(^__nullable)(NSArray<GKSavedGame *> * __nullable savedGames, NSError * __nullable error))handler NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
 @end
 #endif
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKSavedGameListener.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGameListener.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKSavedGameListener.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKSavedGameListener.h	2019-06-01 22:38:53.000000000 -0700
@@ -13,15 +13,15 @@
 @class GKSavedGame;
 
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED __TVOS_UNAVAILABLE
 @protocol GKSavedGameListener <NSObject>
 @optional
 
 // Called when a player’s saved game data has been modified.
-- (void)player:(GKPlayer *)player didModifySavedGame:(GKSavedGame *)savedGame API_AVAILABLE(mac(10.10), ios(mac(10.10))) __TVOS_UNAVAILABLE;
+- (void)player:(GKPlayer *)player didModifySavedGame:(GKSavedGame *)savedGame NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
 // Called when a conflict has arisen between different versions of the same saved game. This can happen when multiple devices write to the same saved game while one or more is offline. The application should determine the correct data to use, then call resolveConflictingSavedGames:withData:completionHandler:. This may require data merging or asking the user.
-- (void)player:(GKPlayer *)player hasConflictingSavedGames:(NSArray<GKSavedGame *> *)savedGames API_AVAILABLE(mac(10.10), ios(mac(10.10))) __TVOS_UNAVAILABLE;
+- (void)player:(GKPlayer *)player hasConflictingSavedGames:(NSArray<GKSavedGame *> *)savedGames NS_AVAILABLE(10_10, 8_0) __TVOS_UNAVAILABLE;
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKScore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKScore.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKScore.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKScore.h	2019-06-01 22:38:53.000000000 -0700
@@ -22,31 +22,31 @@
 - (instancetype)initWithLeaderboardIdentifier:(NSString *)identifier;
 
 // Initialize the achievement for a specific player. Use to submit participant scores when ending a turn-based match.
-- (instancetype)initWithLeaderboardIdentifier:(NSString *)identifier player:(GKPlayer *)player API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (instancetype)initWithLeaderboardIdentifier:(NSString *)identifier player:(GKPlayer *)player NS_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3_0);
 
 @property(assign, NS_NONATOMIC_IOSONLY)                     int64_t     value;              // The score value as a 64bit integer.
 @property(readonly, copy, nullable, NS_NONATOMIC_IOSONLY)   NSString    *formattedValue;    // The score formatted as a string, localized with a label
 
 // leaderboard identifier (required)
-@property(copy, NS_NONATOMIC_IOSONLY)               NSString    *leaderboardIdentifier API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+@property(copy, NS_NONATOMIC_IOSONLY)               NSString    *leaderboardIdentifier NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // optional additional context that allows a game to store and retrieve additional data associated with the store.  Default value of zero is returned if no value is set.
-@property(assign, NS_NONATOMIC_IOSONLY)                        uint64_t    context API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
+@property(assign, NS_NONATOMIC_IOSONLY)                        uint64_t    context NS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0);
 
 @property(readonly, retain, NS_NONATOMIC_IOSONLY)   NSDate      *date;              // The date this score was recorded. A newly initialized, unsubmitted GKScore records the current date at init time.
-@property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY)   GKPlayer    *player API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);          // The player that recorded the score.
+@property(readonly, retain, nullable, NS_NONATOMIC_IOSONLY)   GKPlayer    *player NS_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3_0);          // The player that recorded the score.
 @property(readonly, assign, NS_NONATOMIC_IOSONLY)   NSInteger   rank;               // The rank of the player within the leaderboard, only valid when returned from GKLeaderboard
 
 // Convenience property to make the leaderboard associated with this GKScore, the default leaderboard for this player. Default value is false.
 // If true, reporting that score will make the category this score belongs to, the default leaderboard for this user
-@property(nonatomic, assign)                        BOOL        shouldSetDefaultLeaderboard     API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
+@property(nonatomic, assign)                        BOOL        shouldSetDefaultLeaderboard     NS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0);
 
 // Report scores to the server. The value must be set, and date may be changed.
 // Possible reasons for error:
 // 1. Value not set
 // 2. Local player not authenticated
 // 3. Communications problem
-+ (void)reportScores:(NSArray<GKScore *> *)scores withCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
++ (void)reportScores:(NSArray<GKScore *> *)scores withCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 @end
 
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKTurnBasedMatch.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKTurnBasedMatch.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h	2019-06-01 22:40:53.000000000 -0700
@@ -55,11 +55,11 @@
 NS_CLASS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0)
 @interface GKTurnBasedParticipant : NSObject
 
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY) GKPlayer            *player API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY) GKPlayer            *player NS_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3_0);
 @property(readonly, nullable, copy, NS_NONATOMIC_IOSONLY) NSDate                *lastTurnDate;
 @property(readonly, NS_NONATOMIC_IOSONLY)       GKTurnBasedParticipantStatus    status;
 @property(assign, NS_NONATOMIC_IOSONLY)         GKTurnBasedMatchOutcome         matchOutcome;
-@property(readonly, nullable, copy, NS_NONATOMIC_IOSONLY) NSDate                *timeoutDate API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, nullable, copy, NS_NONATOMIC_IOSONLY) NSDate                *timeoutDate NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 // Deprecated
 @property(readonly, nullable, copy, NS_NONATOMIC_IOSONLY) NSString              *playerID NS_DEPRECATED(10_8, 10_10, 5_0, 8_0, "use player") __TVOS_UNAVAILABLE;
@@ -71,7 +71,7 @@
 @optional
 
 // If Game Center initiates a match the developer should create a GKTurnBasedMatch from playersToInvite and present a GKTurnbasedMatchmakerViewController.
-- (void)player:(GKPlayer *)player didRequestMatchWithOtherPlayers:(NSArray<GKPlayer *> *)playersToInvite API_AVAILABLE(mac(10.10), ios(mac(10.10))) API_UNAVAILABLE(watchos);
+- (void)player:(GKPlayer *)player didRequestMatchWithOtherPlayers:(NSArray<GKPlayer *> *)playersToInvite NS_AVAILABLE(10_10, 8_0) API_UNAVAILABLE(watchos);
 
 // called when it becomes this player's turn.  It also gets called under the following conditions:
 //      the player's turn has a timeout and it is about to expire.
@@ -80,22 +80,22 @@
 //      turn was passed to another player
 //      another player saved the match data
 // Because of this the app needs to be prepared to handle this even while the player is taking a turn in an existing match.  The boolean indicates whether this event launched or brought to forground the app.
-- (void)player:(GKPlayer *)player receivedTurnEventForMatch:(GKTurnBasedMatch *)match didBecomeActive:(BOOL)didBecomeActive API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)player:(GKPlayer *)player receivedTurnEventForMatch:(GKTurnBasedMatch *)match didBecomeActive:(BOOL)didBecomeActive NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // called when the match has ended.
 - (void)player:(GKPlayer *)player matchEnded:(GKTurnBasedMatch *)match;
 
 // this is called when a player receives an exchange request from another player.
-- (void)player:(GKPlayer *)player receivedExchangeRequest:(GKTurnBasedExchange *)exchange forMatch:(GKTurnBasedMatch *)match API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)player:(GKPlayer *)player receivedExchangeRequest:(GKTurnBasedExchange *)exchange forMatch:(GKTurnBasedMatch *)match NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // this is called when an exchange is canceled by the sender.
-- (void)player:(GKPlayer *)player receivedExchangeCancellation:(GKTurnBasedExchange *)exchange forMatch:(GKTurnBasedMatch *)match API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)player:(GKPlayer *)player receivedExchangeCancellation:(GKTurnBasedExchange *)exchange forMatch:(GKTurnBasedMatch *)match NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // called when all players either respond or timeout responding to this request.  This is sent to both the turn holder and the initiator of the exchange
-- (void)player:(GKPlayer *)player receivedExchangeReplies:(NSArray<GKTurnBasedExchangeReply *> *)replies forCompletedExchange:(GKTurnBasedExchange *)exchange forMatch:(GKTurnBasedMatch *)match API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)player:(GKPlayer *)player receivedExchangeReplies:(NSArray<GKTurnBasedExchangeReply *> *)replies forCompletedExchange:(GKTurnBasedExchange *)exchange forMatch:(GKTurnBasedMatch *)match NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // Called when a player chooses to quit a match and that player has the current turn.  The developer should call participantQuitInTurnWithOutcome:nextParticipants:turnTimeout:matchData:completionHandler: on the match passing in appropriate values.  They can also update matchOutcome for other players as appropriate.
-- (void)player:(GKPlayer *)player wantsToQuitMatch:(GKTurnBasedMatch *)match API_AVAILABLE(mac(10.11), ios(mac(10.11))) __WATCHOS_AVAILABLE(3_0);
+- (void)player:(GKPlayer *)player wantsToQuitMatch:(GKTurnBasedMatch *)match NS_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3_0);
 
 // Deprecated
 - (void)player:(GKPlayer *)player didRequestMatchWithPlayers:(NSArray<NSString *> *)playerIDsToInvite NS_DEPRECATED_IOS(7_0, 8_0, "use didRequestMatchWithOtherPlayers") __TVOS_UNAVAILABLE;
@@ -104,8 +104,8 @@
 
 // Turn timeout constants
 
-extern NSTimeInterval        GKTurnTimeoutDefault API_AVAILABLE(mac(10.9), ios(mac(10.9))) __WATCHOS_AVAILABLE(3_0);    // use a default timeout of one week
-extern NSTimeInterval        GKTurnTimeoutNone API_AVAILABLE(mac(10.9), ios(mac(10.9))) __WATCHOS_AVAILABLE(3_0);
+extern NSTimeInterval        GKTurnTimeoutDefault NS_AVAILABLE(10_9, 6_0) __WATCHOS_AVAILABLE(3_0);    // use a default timeout of one week
+extern NSTimeInterval        GKTurnTimeoutNone NS_AVAILABLE(10_9, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 
 NS_CLASS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0)
@@ -131,29 +131,29 @@
 // Notes: The localized message will be evaluated locally from these keys and sent across as well so that devices that do not have the game installed will see the message in the sender's localization
 //        The developer can access resulting string using the message property
 //        This is a similar concept to the way we handle localization for Push Notifications. See the "Local and Push Notification Programming Guide" for more details.
-- (void)setLocalizableMessageWithKey:(NSString*)key arguments:(nullable NSArray<NSString *> *)arguments API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)setLocalizableMessageWithKey:(NSString*)key arguments:(nullable NSArray<NSString *> *)arguments NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // returns the localizable message in the current locale. Setting this is equivalent to calling [self setLocalizableMessageWithKey:message arguments:nil]
 @property(readwrite, nullable, copy, NS_NONATOMIC_IOSONLY)   NSString                *message;
 
 
 // Returns the maximum size for the match data.
-@property(readonly, NS_NONATOMIC_IOSONLY)          NSUInteger              matchDataMaximumSize API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, NS_NONATOMIC_IOSONLY)          NSUInteger              matchDataMaximumSize NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 // exchanges that are in progress on this match.  Once an exchange has completed and has been resolved by merging it into the match data by the current turn holder then it will be removed from this list
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *exchanges API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *exchanges NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // returns the exchanges that currently await a reply from the local player
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *activeExchanges API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *activeExchanges NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // returns the exchanges that have been completed and need to be merged by the local participant.  This will be nil unless the local participant is the current turn holder for this match
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *completedExchanges API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSArray<GKTurnBasedExchange *>                 *completedExchanges NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // maximum data allowed for exchange data
-@property(readonly, NS_NONATOMIC_IOSONLY)          NSUInteger              exchangeDataMaximumSize API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, NS_NONATOMIC_IOSONLY)          NSUInteger              exchangeDataMaximumSize NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // limit of the number of exchanges that this player can have initiated at a given time
-@property(readonly, NS_NONATOMIC_IOSONLY)          NSUInteger              exchangeMaxInitiatedExchangesPerPlayer API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, NS_NONATOMIC_IOSONLY)          NSUInteger              exchangeMaxInitiatedExchangesPerPlayer NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // Attempt to find a turn-based match for the specified request. Error will be nil on success.
 // Possible reasons for error:
@@ -165,19 +165,19 @@
 + (void)loadMatchesWithCompletionHandler:(void(^__nullable)(NSArray<GKTurnBasedMatch *> * __nullable matches, NSError * __nullable error))completionHandler;
 
 // load a match based on a previously known match ID
-+ (void)loadMatchWithID:(NSString *)matchID withCompletionHandler:(void(^__nullable)(GKTurnBasedMatch * __nullable match, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
++ (void)loadMatchWithID:(NSString *)matchID withCompletionHandler:(void(^__nullable)(GKTurnBasedMatch * __nullable match, NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0);
 
 // Recreate a previously existing turn based match that ended. A new match with the same set of players will be returned by the completion handler. If multiple players do this then multiple new matches will be created. Error will be nil on success.
 // Possible reasons for error:
 // 1. Communications failure
 // 2. Unauthenticated player
-- (void)rematchWithCompletionHandler:(void(^__nullable)(GKTurnBasedMatch * __nullable match, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.9), ios(mac(10.9))) __WATCHOS_AVAILABLE(3_0);
+- (void)rematchWithCompletionHandler:(void(^__nullable)(GKTurnBasedMatch * __nullable match, NSError * __nullable error))completionHandler NS_AVAILABLE(10_9, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 // If the local participant has status invited then accept the invite, otherwise returns an error
-- (void)acceptInviteWithCompletionHandler:(void(^__nullable)(GKTurnBasedMatch * __nullable match, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
+- (void)acceptInviteWithCompletionHandler:(void(^__nullable)(GKTurnBasedMatch * __nullable match, NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0);
 
 // If the local participant has status invited then decline the invite, otherwise returns an error
-- (void)declineInviteWithCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
+- (void)declineInviteWithCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 5_0) __WATCHOS_AVAILABLE(3_0);
 
 // Remove a declined or completed match (one with a matchOutcome set) from the player's list of matches. If using the GKTurnBasedMatchmakerViewController UI, this will remove it from the finished sessions.  The developer should not do this without user input.
 - (void)removeWithCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler;
@@ -194,7 +194,7 @@
 - (void)endTurnWithNextParticipants:(NSArray<GKTurnBasedParticipant *> *)nextParticipants
                         turnTimeout:(NSTimeInterval)timeout
                           matchData:(NSData*)matchData
-                 completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.9), ios(mac(10.9))) __WATCHOS_AVAILABLE(3_0);
+                 completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_9, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 
 // Ends the current player's turn by quitting the match.  The caller must indicate the next player and pass in updated matchData (if used).  All completed exchanges must be resolved or canceled before calling this.
@@ -202,7 +202,7 @@
                         nextParticipants:(NSArray<GKTurnBasedParticipant *> *)nextParticipants
                              turnTimeout:(NSTimeInterval)timeout
                                matchData:(NSData*)matchData
-                       completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.9), ios(mac(10.9))) __WATCHOS_AVAILABLE(3_0);
+                       completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_9, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 // Abandon the match when it is not the current participant's turn.  In this there is no update to matchData and no need to set nextParticipant.
 - (void)participantQuitOutOfTurnWithOutcome:(GKTurnBasedMatchOutcome)matchOutcome withCompletionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler;
@@ -211,15 +211,15 @@
 - (void)endMatchInTurnWithMatchData:(NSData*)matchData completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler;
 
 // This will end the match and submit scores and achievements for all participants. Scores should be submitted for all involved players, and multiple scores may be submitted for each to different leaderboards. Earned achievements may also be submitted for any participants. You must set each participant’s matchOutcome before calling this method. All completed exchanges must be resolved or canceled before calling this.
-- (void)endMatchInTurnWithMatchData:(NSData*)matchData scores:(nullable NSArray<GKScore *> *)scores achievements:(nullable NSArray<GKAchievement *> *)achievements completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)endMatchInTurnWithMatchData:(NSData*)matchData scores:(nullable NSArray<GKScore *> *)scores achievements:(nullable NSArray<GKAchievement *> *)achievements completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // saves the matchData for the current turn without ending the turn.  If other players have the game running they will receive a handleTurnEventForMatch to indicate that the matchData has changed.  This is useful to initialize the game state for the first player when they take their turn or for updating the turn data due to the user taking an irreversible action within their turn.  All completed exchanges must be resolved or canceled before calling this. If you are using exchanges use saveMergedMatchData instead.  
-- (void)saveCurrentTurnWithMatchData:(NSData *)matchData completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_AVAILABLE(3_0);
+- (void)saveCurrentTurnWithMatchData:(NSData *)matchData completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 // saves the merged matchData for the current turn without ending the turn and mark the supplied exchanges as resolved meaning that the data has been merged into the match data. If other players have the game running they will receive a handleTurnEventForMatch to indicate that the matchData has changed.  It is required that all completed exchanges are resolved before ending a turn.  Otherwise calling endTurn, participantQuitInTurnWithOutCome or endMatchInTurn will return an error
 - (void)saveMergedMatchData:(NSData *)matchData
       withResolvedExchanges:(NSArray<GKTurnBasedExchange *> *)exchanges
-          completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+          completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // Send an exchange request to one or more participants.  Each recipient will receive a push notification using supplied localizable message.  If any of the participants have an inactive status (GKTurnBasedParticipantStatusDone) then this will return an error.  completionHandler gets passed the updated exchange with identifier, sender and recipients set
 - (void)sendExchangeToParticipants:(NSArray<GKTurnBasedParticipant *> *)participants
@@ -227,13 +227,13 @@
              localizableMessageKey:(NSString *)key
                          arguments:(NSArray<NSString *> *)arguments
                            timeout:(NSTimeInterval)timeout
-                 completionHandler:(void(^__nullable)(GKTurnBasedExchange * __nullable exchange, NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10)))  __WATCHOS_AVAILABLE(3_0);
+                 completionHandler:(void(^__nullable)(GKTurnBasedExchange * __nullable exchange, NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0)  __WATCHOS_AVAILABLE(3_0);
 
 // Send a reminder to one or more participants.  Each recipient will receive a push notification using supplied localizable message.  This allows a game to send reminders that a turn or exchange request needs action.  On the receiver side this will generate a turn event for the match.
 - (void)sendReminderToParticipants:(NSArray<GKTurnBasedParticipant *> *)participants
              localizableMessageKey:(NSString *)key
                          arguments:(NSArray<NSString *> *)arguments
-                 completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+                 completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
                  
 // deprecated methods
 - (void)endTurnWithNextParticipant:(GKTurnBasedParticipant *)nextParticipant matchData:(NSData*)matchData completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_DEPRECATED(10_8, 10_9, 5_0, 6_0, "Use endTurnWithNextParticipants:... instead") __TVOS_UNAVAILABLE;
@@ -255,8 +255,8 @@
 
 // Exchange timeout constants
 
-extern NSTimeInterval        GKExchangeTimeoutDefault API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);    // use a default timeout of one day
-extern NSTimeInterval        GKExchangeTimeoutNone API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+extern NSTimeInterval        GKExchangeTimeoutDefault NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);    // use a default timeout of one day
+extern NSTimeInterval        GKExchangeTimeoutNone NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 
 NS_CLASS_AVAILABLE(10_10,7_0) __WATCHOS_AVAILABLE(3_0)
@@ -275,10 +275,10 @@
 @property (readonly, nullable, NS_NONATOMIC_IOSONLY)     NSArray<GKTurnBasedExchangeReply *> *replies;            // Array of GKTurnBasedExchangeReply.
 
 // cancel an exchange. It is possible to cancel an exchange that is active or complete. Each recipient will receive a push notification using supplied localizable message. Returns an error if the exchange has already been canceled.
-- (void)cancelWithLocalizableMessageKey:(NSString *)key arguments:(NSArray<NSString *> *)arguments completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)cancelWithLocalizableMessageKey:(NSString *)key arguments:(NSArray<NSString *> *)arguments completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 // reply to an exchange. The sender will receive a push notification using supplied localizable message. Returns an error if the exchange has already been canceled.
-- (void)replyWithLocalizableMessageKey:(NSString *)key arguments:(NSArray<NSString *> *)arguments data:(NSData *)data completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0);
+- (void)replyWithLocalizableMessageKey:(NSString *)key arguments:(NSArray<NSString *> *)arguments data:(NSData *)data completionHandler:(void(^__nullable)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_10, 7_0) __WATCHOS_AVAILABLE(3_0);
 
 @end
 
@@ -289,7 +289,7 @@
 @property (readonly, nullable, NS_NONATOMIC_IOSONLY)          GKTurnBasedParticipant         *recipient;          // the recipient who this reply is from
 @property (readonly, nullable, NS_NONATOMIC_IOSONLY)          NSString                       *message;            // localized message for the push notification generated by the reply of this exchange
 @property (readonly, nullable, NS_NONATOMIC_IOSONLY)          NSData                         *data;               // data sent by the replying recipient
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY)          NSDate                         *replyDate API_AVAILABLE(mac(10.10), ios(mac(10.10))) __WATCHOS_AVAILABLE(3_0); // send date for the exchange.
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY)          NSDate                         *replyDate NS_AVAILABLE(10_10, 8_0) __WATCHOS_AVAILABLE(3_0); // send date for the exchange.
 @end
 
 // deprecated
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h	2019-06-01 22:38:53.000000000 -0700
@@ -22,12 +22,12 @@
 @interface GKTurnBasedMatchmakerViewController : UINavigationController
 @end
 #else
-#import <GameKit/GKDialogController.h>
+#import <GameCenterUICore/GKDialogController.h>
 NS_ASSUME_NONNULL_BEGIN
 NS_CLASS_AVAILABLE(10_8, 5_0)
 @interface GKTurnBasedMatchmakerViewController : NSViewController <GKViewController> {
     id _remoteViewController;
-    id<GKTurnBasedMatchmakerViewControllerDelegate> _turnBasedMatchmakerDelegateWeak;
+    id<GKTurnBasedMatchmakerViewControllerDelegate> __weak _turnBasedMatchmakerDelegate;
     GKMatchRequest *_matchRequest;
     BOOL _showExistingMatches;
     BOOL _internalFlag;
@@ -37,7 +37,7 @@
 
 @interface GKTurnBasedMatchmakerViewController ()
 
-@property (nonatomic, nullable, readwrite, assign) id<GKTurnBasedMatchmakerViewControllerDelegate> turnBasedMatchmakerDelegate;
+@property (nonatomic, nullable, readwrite, weak) id<GKTurnBasedMatchmakerViewControllerDelegate> turnBasedMatchmakerDelegate;
 @property (nonatomic, readwrite, assign) BOOL showExistingMatches; // defaults to YES
 
 - (id)initWithMatchRequest:(GKMatchRequest *)request;
@@ -48,10 +48,10 @@
 @required
 
 // The user has cancelled
-- (void)turnBasedMatchmakerViewControllerWasCancelled:(GKTurnBasedMatchmakerViewController *)viewController API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)turnBasedMatchmakerViewControllerWasCancelled:(GKTurnBasedMatchmakerViewController *)viewController NS_AVAILABLE(10_8, 5_0);
 
 // Matchmaking has failed with an error
-- (void)turnBasedMatchmakerViewController:(GKTurnBasedMatchmakerViewController *)viewController didFailWithError:(NSError *)error API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)turnBasedMatchmakerViewController:(GKTurnBasedMatchmakerViewController *)viewController didFailWithError:(NSError *)error NS_AVAILABLE(10_8, 5_0);
 
 
 @optional
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GKVoiceChat.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChat.h
--- /tmp/64254-22290/GameKit.framework/Headers/GKVoiceChat.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKVoiceChat.h	2019-06-01 22:38:53.000000000 -0700
@@ -26,15 +26,15 @@
 - (void)start;  // start receiving audio from the chat
 - (void)stop;   // stop receiving audio from the chat
 
-- (void)setPlayer:(GKPlayer *)player muted:(BOOL)isMuted API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (void)setPlayer:(GKPlayer *)player muted:(BOOL)isMuted NS_AVAILABLE(10_10, 8_0);
 
-@property(copy, NS_NONATOMIC_IOSONLY) void(^playerVoiceChatStateDidChangeHandler)(GKPlayer *player, GKVoiceChatPlayerState state) API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+@property(copy, NS_NONATOMIC_IOSONLY) void(^playerVoiceChatStateDidChangeHandler)(GKPlayer *player, GKVoiceChatPlayerState state) NS_AVAILABLE(10_10, 8_0);
 
 @property(readonly, copy, NS_NONATOMIC_IOSONLY) NSString *name;  // name the chat was created with
 @property(assign, getter=isActive, NS_NONATOMIC_IOSONLY)    BOOL active; // make this session active and route the microphone
 @property(assign, NS_NONATOMIC_IOSONLY) float volume; // default 1.0 (max is 1.0, min is 0.0)
 
-@property(readonly, NS_NONATOMIC_IOSONLY) NSArray<GKPlayer *> *players API_AVAILABLE(mac(10.10), ios(mac(10.10))); // array of GKPlayer *
+@property(readonly, NS_NONATOMIC_IOSONLY) NSArray<GKPlayer *> *players NS_AVAILABLE(10_10, 8_0); // array of GKPlayer *
 
 + (BOOL)isVoIPAllowed;
 
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GameKit.apinotes /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes
--- /tmp/64254-22290/GameKit.framework/Headers/GameKit.apinotes	2019-03-01 17:58:03.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes	2019-05-29 17:54:59.000000000 -0700
@@ -1,11 +1,6 @@
 ---
 Name: GameKit
 Classes:
-  - Name: GKLocalPlayer
-    Properties:
-    - Name: localPlayer
-      PropertyKind: Class
-      SwiftName: local
   - Name: GKPlayer
     Properties:
     - Name: playerID
diff -ruN /tmp/64254-22290/GameKit.framework/Headers/GameKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.h
--- /tmp/64254-22290/GameKit.framework/Headers/GameKit.h	2019-06-05 16:02:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.h	2019-06-01 22:38:53.000000000 -0700
@@ -49,6 +49,7 @@
 #import <GameKit/GKPlayer.h>
 #import <GameKit/GKPublicConstants.h>
 #import <GameKit/GKPublicProtocols.h>
+#import <GameKit/GKRemoteUIController.h>
 #import <GameKit/GKSavedGame.h>
 #import <GameKit/GKSavedGameListener.h>
 #import <GameKit/GKScore.h>

```