# GameKit.framework
https://github.com/xamarin/xamarin-macios/pull/6773

``` diff
diff -ruN /tmp/70810-24984/GameKit.framework/Headers/GKDialogController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKDialogController.h
--- /tmp/70810-24984/GameKit.framework/Headers/GKDialogController.h	2019-06-05 16:45:14.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKDialogController.h	2019-05-29 22:11:23.000000000 -0700
@@ -14,7 +17,7 @@
 
 @interface GKDialogController : NSResponder
 
-@property (assign, nullable) IBOutlet NSWindow *parentWindow;
+@property (weak, nullable) IBOutlet NSWindow *parentWindow;
 
 - (BOOL)presentViewController:(NSViewController<GKViewController>  *)viewController;
 - (IBAction)dismiss:(id)sender;
diff -ruN /tmp/70810-24984/GameKit.framework/Headers/GKError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h
--- /tmp/70810-24984/GameKit.framework/Headers/GKError.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h	2019-05-29 22:11:23.000000000 -0700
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
diff -ruN /tmp/70810-24984/GameKit.framework/Headers/GKGameCenterViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameCenterViewController.h
--- /tmp/70810-24984/GameKit.framework/Headers/GKGameCenterViewController.h	2019-06-05 16:45:14.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameCenterViewController.h	2019-05-29 22:11:23.000000000 -0700
@@ -43,24 +43,23 @@
 #endif
 
 @interface GKGameCenterViewController ()
-@property (assign, nullable, NS_NONATOMIC_IOSONLY)   id<GKGameCenterControllerDelegate>      gameCenterDelegate;
-@property (assign, NS_NONATOMIC_IOSONLY)   GKGameCenterViewControllerState         viewState ;
-
+@property (weak, nullable, NS_NONATOMIC_IOSONLY) id<GKGameCenterControllerDelegate> gameCenterDelegate;
+@property (assign, NS_NONATOMIC_IOSONLY) GKGameCenterViewControllerState viewState ;
 
 @end
 
 @interface GKGameCenterViewController (Leaderboards)
 
-@property (nonatomic, assign)   GKLeaderboardTimeScope leaderboardTimeScope API_AVAILABLE(macos(10.8), ios(4.1)) ;
-@property (nonatomic, nullable, retain)   NSString *leaderboardIdentifier API_AVAILABLE(macos(10.10), ios(7.0)) ;
+@property (nonatomic, assign) GKLeaderboardTimeScope leaderboardTimeScope NS_AVAILABLE(10_8, 4_1) ;
+@property (nonatomic, nullable, strong) NSString *leaderboardIdentifier NS_AVAILABLE(10_10, 7_0) ;
 
-@property (nonatomic, nullable, retain)   NSString *leaderboardCategory    NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "GKGameCenterViewController's leaderboardCategory property is deprecated. Use leaderboardIdentifier instead.") ;
+@property (nonatomic, nullable, strong) NSString *leaderboardCategory    NS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "GKGameCenterViewController's leaderboardCategory property is deprecated. Use leaderboardIdentifier instead.") ;
 
 @end
 
 @protocol GKGameCenterControllerDelegate <NSObject>
 
-- (void)gameCenterViewControllerDidFinish:(GKGameCenterViewController *)gameCenterViewController API_AVAILABLE(macos(10.9), ios(6.0));
+- (void)gameCenterViewControllerDidFinish:(GKGameCenterViewController *)gameCenterViewController NS_AVAILABLE(10_9, 6_0);
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/GameKit.framework/Headers/GKLocalPlayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h
--- /tmp/70810-24984/GameKit.framework/Headers/GKLocalPlayer.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2019-06-01 13:41:02.000000000 -0700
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
-- (void)loadRecentPlayersWithCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable recentPlayers, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(10.0)) __WATCHOS_AVAILABLE(3_0);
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
diff -ruN /tmp/70810-24984/GameKit.framework/Headers/GKMatchmaker.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h
--- /tmp/70810-24984/GameKit.framework/Headers/GKMatchmaker.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h	2019-05-31 01:00:22.000000000 -0700
@@ -40,17 +41,26 @@
 @property(assign) NSUInteger maxPlayers;     // Maximum number of players for the match
 @property(assign) NSUInteger playerGroup;    // The player group identifier. Matchmaking will only take place between players in the same group.
 @property(assign) uint32_t playerAttributes; // optional mask that specifies the role that the local player would like to play in the game.  If this value is 0 (the default), this property is ignored. If the value is nonzero, then automatching uses the value as a mask that restricts the role the player can play in the group. Automatching with player attributes matches new players into the game so that the bitwise OR of the masks of all the players in the resulting match equals 0xFFFFFFFF.
-@property(retain, nullable) NSArray<GKPlayer *> *recipients API_AVAILABLE(macos(10.10), ios(8.0));  // Array of GKPlayers to invite, or nil if none. This array can also include local guest players.
+@property(retain, nullable) NSArray<GKPlayer *> *recipients NS_AVAILABLE(10_10, 8_0);  // Array of GKPlayers to invite, or nil if none. This array can also include local guest players.
 @property(retain, nullable) NSArray<NSString *> *playersToInvite NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use recipients") ; // Array of player IDs to invite, or nil if none
 
 // Message sent to invited players, may be modified if using GKMatchmakerViewController
-@property(copy, nullable)   NSString *inviteMessage API_AVAILABLE(macos(10.8), ios(6.0));
+@property(copy, nullable)   NSString *inviteMessage NS_AVAILABLE(10_8, 6_0);
 
 // Default number of players to use during matchmaking.  If not set we default to maxPlayers
-@property(assign) NSUInteger defaultNumberOfPlayers API_AVAILABLE(macos(10.8), ios(6.0));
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
-@property(copy, nullable) void(^recipientResponseHandler)(GKPlayer *player, GKInviteRecipientResponse response) API_AVAILABLE(macos(10.10), ios(8.0));
+@property(copy, nullable) void(^recipientResponseHandler)(GKPlayer *player, GKInviteRecipientResponse response) NS_AVAILABLE(10_10, 8_0);
 @property(copy, nullable) void(^inviteeResponseHandler)(NSString *playerID, GKInviteeResponse response) NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "use recipientResponseHandler") ;
 
 typedef NS_ENUM(NSUInteger, GKMatchType) {
diff -ruN /tmp/70810-24984/GameKit.framework/Headers/GKMatchmakerViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmakerViewController.h
--- /tmp/70810-24984/GameKit.framework/Headers/GKMatchmakerViewController.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmakerViewController.h	2019-05-29 22:11:23.000000000 -0700
@@ -37,7 +37,7 @@
 
 #endif
 @property(nonatomic, nullable, assign) id<GKMatchmakerViewControllerDelegate>     matchmakerDelegate;
-@property(nonatomic, readonly, retain) GKMatchRequest                   *matchRequest;
+@property(nonatomic, readonly, strong) GKMatchRequest                   *matchRequest;
 @property(nonatomic, assign, getter=isHosted) BOOL                      hosted;  // set to YES to receive hosted (eg. not peer-to-peer) match results. Will cause the controller to return an array of players instead of a match.
 
 // Initialize with a matchmaking request, allowing the user to send invites and/or start matchmaking
diff -ruN /tmp/70810-24984/GameKit.framework/Headers/GKPlayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h
--- /tmp/70810-24984/GameKit.framework/Headers/GKPlayer.h	2019-06-05 16:45:14.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h	2019-05-29 22:11:23.000000000 -0700
@@ -25,19 +25,24 @@
 // 3. Invalid player identifier
 + (void)loadPlayersForIdentifiers:(nonnull NSArray<NSString *> *)identifiers withCompletionHandler:(void(^__nullable)(NSArray<GKPlayer *> * __nullable players, NSError * __nullable error))completionHandler;
 
-@property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSString    *playerID;
+//  This is the local player's unique and persistent ID that is scoped to this application. For non-local players, this ID is unique for this instantiation of this app.
+@property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *gamePlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
 
-// This player's full name as displayed in the Game Center in-game UI. Use this when you need to display the player's name. The display name may be very long, so be sure to use appropriate string truncation API when drawing.
-@property(readonly, nullable, NS_NONATOMIC_IOSONLY)          NSString    *displayName API_AVAILABLE(macos(10.8), ios(6.0)) __WATCHOS_AVAILABLE(3_0);
+//  This is the local player's unique and persistent ID that is scoped to the Apple Store Connect Team identifier of this application. For non-local players, this ID is unique for this instantiation of this app.
+@property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *teamPlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
+
+// This is player's alias to be displayed. The display name may be very long, so be sure to use appropriate string truncation API when drawing.
+@property(readonly, nonnull, NS_NONATOMIC_IOSONLY)          NSString    *displayName NS_AVAILABLE(10_8, 6_0) __WATCHOS_AVAILABLE(3_0);
 
 // The alias property contains the player's nickname. When you need to display the name to the user, consider using displayName instead. The nickname is unique but not invariant: the player may change their nickname. The nickname may be very long, so be sure to use appropriate string truncation API when drawing.
-@property(readonly, copy, nullable, NS_NONATOMIC_IOSONLY)    NSString    *alias;
+@property(readonly, copy, nonnull, NS_NONATOMIC_IOSONLY)    NSString    *alias;
 
@@ -65,5 +70,5 @@
 @interface GKPlayer (Deprecated)
 
 @property(readonly, NS_NONATOMIC_IOSONLY)          BOOL         isFriend NS_DEPRECATED(10_8, 10_10, 4_1, 8_0, "use -[GKLocalPlayer loadFriendPlayers...]") ;    // True if this player is a friend of the local player
-
+@property(readonly, nonnull, retain, NS_NONATOMIC_IOSONLY)  NSString *playerID GK_API_DEPRECATED( "use the teamPlayerID property to identify a player",ios(4.1,13.0),tvos(9.0,13.0),macosx(10.8,10.15));
 @end
diff -ruN /tmp/70810-24984/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h
--- /tmp/70810-24984/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatchmakerViewController.h	2019-05-29 22:11:23.000000000 -0700
@@ -37,7 +37,7 @@
 
 @interface GKTurnBasedMatchmakerViewController ()
 
-@property (nonatomic, nullable, readwrite, assign) id<GKTurnBasedMatchmakerViewControllerDelegate> turnBasedMatchmakerDelegate;
+@property (nonatomic, nullable, readwrite, weak) id<GKTurnBasedMatchmakerViewControllerDelegate> turnBasedMatchmakerDelegate;
 @property (nonatomic, readwrite, assign) BOOL showExistingMatches; // defaults to YES
 
 - (id)initWithMatchRequest:(GKMatchRequest *)request;

```