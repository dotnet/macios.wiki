#GameKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKCloudPlayer.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKCloudPlayer.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKCloudPlayer.h	2018-06-14 00:57:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKCloudPlayer.h	2018-06-29 12:41:19.000000000 -0400
@@ -8,7 +8,7 @@
 #import <GameKit/GKBasePlayer.h>
 NS_ASSUME_NONNULL_BEGIN
 
-API_DEPRECATED("GKGameSession is deprecated. Use GKPlayer for both real-time and turn-based matchmaking APIs.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_PROHIBITED(watchos)
+API_DEPRECATED("GKGameSession is deprecated. Use GKPlayer for both real-time and turn-based matchmaking APIs.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_UNAVAILABLE(watchos)
 @interface GKCloudPlayer : GKBasePlayer
 #if !__OBJC2__
 {
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSession.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSession.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSession.h	2018-06-14 08:49:31.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSession.h	2018-06-29 12:41:33.000000000 -0400
@@ -22,7 +22,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_DEPRECATED("For real-time matches, use GKMatchmakerViewController. For turn-based matches, use GKTurnBasedMatchmakerViewController.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_PROHIBITED(watchos)
+API_DEPRECATED("For real-time matches, use GKMatchmakerViewController. For turn-based matches, use GKTurnBasedMatchmakerViewController.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_UNAVAILABLE(watchos)
 @interface GKGameSession : NSObject
 #if !__OBJC2__
 {
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionError.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionError.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionError.h	2018-06-14 00:57:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionError.h	2018-06-29 12:41:19.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <Foundation/Foundation.h>
 
-extern NSString * __nonnull GKGameSessionErrorDomain API_DEPRECATED("GKGameSession is deprecated, use real-time and turn-based matchmaking APIs instead.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_PROHIBITED(watchos);
+extern NSString * __nonnull GKGameSessionErrorDomain API_DEPRECATED("GKGameSession is deprecated, use real-time and turn-based matchmaking APIs instead.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_UNAVAILABLE(watchos);
 
 typedef  NS_ENUM(NSInteger, GKGameSessionErrorCode) {
     GKGameSessionErrorUnknown = 1,
@@ -26,4 +26,4 @@
     GKGameSessionErrorNetworkFailure = 14,
     GKGameSessionErrorCloudDriveDisabled = 15,
     GKGameSessionErrorInvalidSession = 16,
-} API_DEPRECATED("GKGameSession is deprecated, use real-time and turn-based matchmaking APIs instead.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_PROHIBITED(watchos);
+} API_DEPRECATED("GKGameSession is deprecated, use real-time and turn-based matchmaking APIs instead.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_UNAVAILABLE(watchos);
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionEventListener.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionEventListener.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionEventListener.h	2018-06-14 00:57:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionEventListener.h	2018-06-29 12:41:19.000000000 -0400
@@ -8,7 +8,7 @@
 #import "GKGameSession.h"
 NS_ASSUME_NONNULL_BEGIN
 
-API_DEPRECATED("Use GKLocalPlayerListener for multiplayer event notifications.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_PROHIBITED(watchos)
+API_DEPRECATED("Use GKLocalPlayerListener for multiplayer event notifications.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_UNAVAILABLE(watchos)
 @protocol GKGameSessionEventListener <NSObject>
 @optional
 - (void)session:(GKGameSession *)session didAddPlayer:(GKCloudPlayer *)player;
@@ -21,8 +21,8 @@
 @end
 
 @interface GKGameSession (GKGameSessionEventListener)
-+ (void)addEventListener:(NSObject<GKGameSessionEventListener> *)listener NS_SWIFT_NAME(add(listener:)) API_DEPRECATED("Use GKLocalPlayer's registerListener: to register for GKLocalPlayerListener event notifications.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_PROHIBITED(watchos);
-+ (void)removeEventListener:(NSObject<GKGameSessionEventListener> *)listener NS_SWIFT_NAME(remove(listener:)) API_DEPRECATED("Use GKLocalPlayer's unregisterListener: or unregisterAllListeners to unregister from GKLocalPlayerListener event notifications.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_PROHIBITED(watchos);
++ (void)addEventListener:(NSObject<GKGameSessionEventListener> *)listener NS_SWIFT_NAME(add(listener:)) API_DEPRECATED("Use GKLocalPlayer's registerListener: to register for GKLocalPlayerListener event notifications.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_UNAVAILABLE(watchos);
++ (void)removeEventListener:(NSObject<GKGameSessionEventListener> *)listener NS_SWIFT_NAME(remove(listener:)) API_DEPRECATED("Use GKLocalPlayer's unregisterListener: or unregisterAllListeners to unregister from GKLocalPlayerListener event notifications.", ios(10.0, 12.0), tvos(10.0, 12.0), macosx(10.12, 10.14)) API_UNAVAILABLE(watchos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2018-06-14 00:57:14.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2018-06-29 12:41:19.000000000 -0400
@@ -33,7 +33,7 @@
 // Obtain the primary GKLocalPlayer object.
 // The player is only available for offline play until logged in.
 // A temporary player is created if no account is set up.
-+ (GKLocalPlayer *)localPlayer NS_SWIFT_NAME(localPlayer());
+@property (class, readonly, nonnull) GKLocalPlayer *localPlayer;
 
 @property(readonly, getter=isAuthenticated, NS_NONATOMIC_IOSONLY)  BOOL authenticated; // Authentication state
 @property(readonly, getter=isUnderage, NS_NONATOMIC_IOSONLY)       BOOL underage;      // Underage state
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h	2018-06-14 00:57:14.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKTurnBasedMatch.h	2018-06-29 12:41:19.000000000 -0400
@@ -71,7 +71,7 @@
 @optional
 
 // If Game Center initiates a match the developer should create a GKTurnBasedMatch from playersToInvite and present a GKTurnbasedMatchmakerViewController.
-- (void)player:(GKPlayer *)player didRequestMatchWithOtherPlayers:(NSArray<GKPlayer *> *)playersToInvite NS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED;
+- (void)player:(GKPlayer *)player didRequestMatchWithOtherPlayers:(NSArray<GKPlayer *> *)playersToInvite NS_AVAILABLE(10_10, 8_0) API_UNAVAILABLE(watchos);
 
 // called when it becomes this player's turn.  It also gets called under the following conditions:
 //      the player's turn has a timeout and it is about to expire.
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes	2018-06-13 00:13:32.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes	2018-06-25 02:15:43.000000000 -0400
@@ -1,11 +1,98 @@
 ---
-Name:            GameKit
+Name: GameKit
 Classes:
   - Name: GKLocalPlayer
+    Properties:
+    - Name: localPlayer
+      PropertyKind: Class
+      SwiftName: local
+  - Name: GKPlayer
+    Properties:
+    - Name: playerID
+      PropertyKind: Instance
+      Nullability: N
+    - Name: alias
+      PropertyKind: Instance
+      Nullability: N
+    - Name: displayName
+      PropertyKind: Instance
+      Nullability: N
+  - Name: GKAchievement
+    Properties:
+    - Name: identifier
+      PropertyKind: Instance
+      Nullability: N
+    - Name: player
+      PropertyKind: Instance
+      Nullability: N
     Methods:
-      - Selector:        'localPlayer'
-        MethodKind:      Class
-        SwiftName:       'localPlayer()'
+      - Selector: "initWithIdentifier:"
+        MethodKind: Instance
+        Parameters:
+        - Position: 0
+          Nullability: N
+      - Selector: "initWithIdentifier:player:"
+        MethodKind: Instance
+        Parameters:
+        - Position: 0
+          Nullability: N
+  - Name: GKAchievementDescription
+    Properties:
+    - Name: identifier
+      PropertyKind: Instance
+      Nullability: N
+    - Name: title
+      PropertyKind: Instance
+      Nullability: N
+    - Name: achievedDescription
+      PropertyKind: Instance
+      Nullability: N
+    - Name: unachievedDescription
+      PropertyKind: Instance
+      Nullability: N 
+  - Name: GKScore
+    Properties:
+    - Name: player
+      PropertyKind: Instance
+      Nullability: N
+  - Name: GKTurnBasedParticipant
+    Properties:
+    - Name: player
+      PropertyKind: Instance
+      Nullability: N
+  - Name: GKTurnBasedMatch
+    Properties:
+    - Name: matchID
+      PropertyKind: Instance
+      Nullability: N
+    - Name: participants
+      PropertyKind: Instance
+      Nullability: N
+    - Name: creationDate
+      PropertyKind: Instance
+      Nullability: N
+  - Name: GKTurnBasedExchange
+    Properties:
+    - Name: exchangeID
+      PropertyKind: Instance
+      Nullability: N
+    - Name: sender
+      PropertyKind: Instance
+      Nullability: N
+    - Name: recipients
+      PropertyKind: Instance
+      Nullability: N
+    - Name: sendDate
+      PropertyKind: Instance
+      Nullability: N
+  - Name: GKTurnBasedExchangeReply
+    Properties:
+    - Name: recipient
+      PropertyKind: Instance
+      Nullability: N
+    - Name: replyDate
+      PropertyKind: Instance
+      Nullability: N
 Tags:
 - Name: GKErrorCode
   NSErrorDomain: GKErrorDomain
@@ -15,6 +102,20 @@
   NSErrorDomain: GKSessionErrorDomain
 - Name: GKVoiceChatServiceError
   NSErrorDomain: GKVoiceChatServiceErrorDomain
+- Name: GKInviteRecipientResponse
+Enumerators:
+- Name: GKInviteeResponseAccepted
+  SwiftName: inviteeResponseAccepted
+- Name: GKInviteeResponseDeclined
+  SwiftName: inviteeResponseDeclined
+- Name: GKInviteeResponseFailed
+  SwiftName: inviteeResponseFailed
+- Name: GKInviteeResponseIncompatible
+  SwiftName: inviteeResponseIncompatible
+- Name: GKInviteeResponseUnableToConnect
+  SwiftName: inviteeResponseUnableToConnect
+- Name: GKInviteeResponseNoAnswer
+  SwiftName: inviteeResponseNoAnswer
 SwiftVersions:
 - Version: 3.0
   Tags:
@@ -28,5 +129,125 @@
       Parameters:
       - Position: 5
         Type: 'void(^ _Nullable)(GKTurnBasedExchange * _Nonnull, NSError * _Nonnull)'
-
-
+- Version: 4.0
+  Classes:
+  - Name: GKLocalPlayer
+    Properties:
+      - Name: localPlayer
+        PropertyKind: Class
+        SwiftImportAsAccessors: true
+        SwiftName: localPlayer
+    Methods:
+      - Selector: "loadRecentPlayersWithCompletionHandler:"
+        SwiftName: loadRecentPlayers(completionHandler:)
+        MethodKind: Instance
+        Parameters:
+        - Position: 0
+          Type: 'void(^ _Nullable)(NSArray<GKPlayer *> * _Nullable, NSError * _Nullable)'
+      - Selector: "loadFriendPlayersWithCompletionHandler:"
+        SwiftName: loadFriendPlayers(completionHandler:)
+        MethodKind: Instance
+        Parameters:
+        - Position: 0
+          Type: 'void(^ _Nullable)(NSArray<GKPlayer *> * _Nullable, NSError * _Nullable)'
+  - Name: GKPlayer
+    Properties:
+    - Name: playerID
+      PropertyKind: Instance
+      Nullability: O
+    - Name: alias
+      PropertyKind: Instance
+      Nullability: O
+    - Name: displayName
+      PropertyKind: Instance
+      Nullability: O
+  - Name: GKAchievement
+    Properties:
+    - Name: identifier
+      PropertyKind: Instance
+      Nullability: O
+    - Name: player
+      PropertyKind: Instance
+      Nullability: O
+    Methods:
+      - Selector: "initWithIdentifier:"
+        MethodKind: Instance
+        Parameters:
+        - Position: 0
+          Nullability: O
+      - Selector: "initWithIdentifier:player:"
+        MethodKind: Instance
+        Parameters:
+        - Position: 0
+          Nullability: O
+  - Name: GKAchievementDescription
+    Properties:
+    - Name: identifier
+      PropertyKind: Instance
+      Nullability: O
+    - Name: title
+      PropertyKind: Instance
+      Nullability: O
+    - Name: achievedDescription
+      PropertyKind: Instance
+      Nullability: O
+    - Name: unachievedDescription
+      PropertyKind: Instance
+      Nullability: O 
+  - Name: GKScore
+    Properties:
+    - Name: player
+      PropertyKind: Instance
+      Nullability: O
+  - Name: GKTurnBasedParticipant
+    Properties:
+    - Name: player
+      PropertyKind: Instance
+      Nullability: O
+  - Name: GKTurnBasedMatch
+    Properties:
+    - Name: matchID
+      PropertyKind: Instance
+      Nullability: O
+    - Name: participants
+      PropertyKind: Instance
+      Nullability: O
+    - Name: creationDate
+      PropertyKind: Instance
+      Nullability: O
+  - Name: GKTurnBasedExchange
+    Properties:
+    - Name: exchangeID
+      PropertyKind: Instance
+      Nullability: O
+    - Name: sender
+      PropertyKind: Instance
+      Nullability: O
+    - Name: recipients
+      PropertyKind: Instance
+      Nullability: O
+    - Name: sendDate
+      PropertyKind: Instance
+      Nullability: O
+  - Name: GKTurnBasedExchangeReply
+    Properties:
+    - Name: recipient
+      PropertyKind: Instance
+      Nullability: O
+    - Name: replyDate
+      PropertyKind: Instance
+      Nullability: O
+  Enumerators:
+  - Name: GKInviteRecipientResponseAccepted
+    SwiftName: inviteRecipientResponseAccepted
+  - Name: GKInviteRecipientResponseDeclined
+    SwiftName: inviteRecipientResponseDeclined
+  - Name: GKInviteRecipientResponseFailed
+    SwiftName: inviteRecipientResponseFailed
+  - Name: GKInviteRecipientResponseIncompatible
+    SwiftName: inviteRecipientResponseIncompatible
+  - Name: GKInviteRecipientResponseUnableToConnect
+    SwiftName: inviteRecipientResponseUnableToConnect
+  - Name: GKInviteRecipientResponseNoAnswer
+    SwiftName: inviteRecipientResponseNoAnswer
+  
\ No newline at end of file

```