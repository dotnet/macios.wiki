# GameKit.framework
https://github.com/xamarin/xamarin-macios/pull/6773

``` diff
diff -ruN /tmp/16603-10181/GameKit.framework/Headers/GKError.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h
--- /tmp/16603-10181/GameKit.framework/Headers/GKError.h	2019-07-29 14:46:44.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKError.h	2019-07-23 04:36:24.000000000 -0400
@@ -40,29 +40,6 @@
     GKErrorUbiquityContainerUnavailable         = 27,
     GKErrorMatchNotConnected                    = 28,
     GKErrorGameSessionRequestInvalid            = 29,
-    GKErrorRestrictedToAutomatch                = 30
-};
-
-// FIXME: do we need to merge this into GKError?
-
-GK_EXTERN_WEAK NSString *__nonnull GKTournamentErrorDomain;
-
-typedef NS_ENUM(NSInteger, GKTournamentErrorCode) {
-    GKTournamentErrorUnknown                            = 1,
-    GKTournamentErrorInvalidTournament                  = 2,
-    GKTournamentErrorRegistrationNotOpen                = 3,
-    GKTournamentErrorPlayerNotRegistered                = 4,
-    GKTournamentErrorInvalidTournamentState             = 5,
-    GKTournamentErrorInvalidParticipantState            = 6,
-    GKTournamentErrorAlreadyRegistered                  = 7,
-    GKTournamentErrorDeviceConflict                     = 8,
-    GKTournamentErrorLocalPlayerCustomTournamentLimit   = 9,
-    GKTournamentErrorNotEnoughPlayers                   = 10,      // Tournament could not start because there aren't enough players
-    GKTournamentErrorCheatingDetected                   = 11,      // Cheating was detected in this tournament instance
-    GKTournamentErrorInvalidTryToken                    = 12,
-    GKTournamentErrorNetworkError                       = 13,      // Network error
-
-    // Below are temporary for the CloudKit prototype.
-    GKTournamentErrorNotSignedIntoICloud,
-    GKTournamentErrorCKServerRecordChanged,
+    GKErrorRestrictedToAutomatch                = 30,
+    GKErrorAPINotAvailable                      = 31
 };
diff -ruN /tmp/16603-10181/GameKit.framework/Headers/GKLocalPlayer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h
--- /tmp/16603-10181/GameKit.framework/Headers/GKLocalPlayer.h	2019-07-29 14:46:44.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2019-07-23 04:36:24.000000000 -0400
@@ -33,7 +33,7 @@
 // Obtain the primary GKLocalPlayer object.
 // The player is only available for offline play until logged in.
 // A temporary player is created if no account is set up.
-@property (class, readonly, nonnull) GKLocalPlayer *local;
+@property (class, readonly, nonnull) GKLocalPlayer *local API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 // TODO: deprecate this <rdar://problem/42128153> Swiftification: Should update objective C APIs to match our changes in swift (GKLocalPlayere.localPlayer -> local, nullability, lightweight generics)
 @property (class, readonly, nonnull) GKLocalPlayer *localPlayer;
diff -ruN /tmp/16603-10181/GameKit.framework/Headers/GKMatchmaker.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h
--- /tmp/16603-10181/GameKit.framework/Headers/GKMatchmaker.h	2019-07-29 14:46:44.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKMatchmaker.h	2019-07-23 04:36:24.000000000 -0400
@@ -41,26 +40,22 @@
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
 
 // Whether or not a match will be created only using auto-match.  If YES, then a player will not be able to
 // invite anyone (including contacts, friends, and nearby players) to the match, but rely on auto-matching to
 // find players for the match.  Default is NO.
 @property(assign) BOOL restrictToAutomatch API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
-// If supplied, then the match created from this request may only include players that are registered in this tournament.
-// If nil, then all players available for matchmaking will be considered for both tournament matches and non-tournament matches.
-@property (retain, nullable) GKTournament *tournamentForInvitePool API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
-
 // An recipientResponseHandler can be set in order to receive responses from programmatically invited players.
-@property(copy, nullable) void(^recipientResponseHandler)(GKPlayer *player, GKInviteRecipientResponse response) API_AVAILABLE(macos(10.10), ios(8.0));
+@property(copy, nullable) void(^recipientResponseHandler)(GKPlayer *player, GKInviteRecipientResponse response) NS_AVAILABLE(10_10, 8_0);
 @property(copy, nullable) void(^inviteeResponseHandler)(NSString *playerID, GKInviteeResponse response) NS_DEPRECATED(10_9, 10_10, 6_0, 8_0, "use recipientResponseHandler") ;
 
 typedef NS_ENUM(NSUInteger, GKMatchType) {

```