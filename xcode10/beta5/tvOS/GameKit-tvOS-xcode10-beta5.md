#GameKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes	2018-07-09 03:26:59.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GameKit.apinotes	2018-07-26 02:26:34.000000000 -0400
@@ -103,6 +103,22 @@
 - Name: GKVoiceChatServiceError
   NSErrorDomain: GKVoiceChatServiceErrorDomain
 - Name: GKInviteRecipientResponse
+- Name: GKLeaderboardTimeScope
+  SwiftName: GKLeaderboard.TimeScope
+- Name: GKLeaderboardPlayerScope
+  SwiftName: GKLeaderboard.PlayerScope
+- Name: GKMatchSendDataMode
+  SwiftName: GKMatch.SendDataMode
+- Name: GKPhotoSize
+  SwiftName: GKPlayer.PhotoSize
+- Name: GKTurnBasedMatchStatus
+  SwiftName: GKTurnBasedMatch.Status
+- Name: GKTurnBasedParticipantStatus
+  SwiftName: GKTurnBasedParticipant.Status
+- Name: GKTurnBasedMatchOutcome
+  SwiftName: GKTurnBasedMatch.Outcome
+- Name: GKVoiceChatPlayerState
+  SwiftName: GKVoiceChat.PlayerState
 Enumerators:
 - Name: GKInviteeResponseAccepted
   SwiftName: inviteeResponseAccepted
@@ -116,6 +132,12 @@
   SwiftName: inviteeResponseUnableToConnect
 - Name: GKInviteeResponseNoAnswer
   SwiftName: inviteeResponseNoAnswer
+- Name: GKPlayerStateUnknown
+  SwiftName: unknown
+- Name: GKPlayerStateConnected
+  SwiftName: connected
+- Name: GKPlayerStateDisconnected
+  SwiftName: disconnected
 SwiftVersions:
 - Version: 3.0
   Tags:
@@ -130,6 +152,24 @@
       - Position: 5
         Type: 'void(^ _Nullable)(GKTurnBasedExchange * _Nonnull, NSError * _Nonnull)'
 - Version: 4.0
+  Tags:
+  - Name: GKLeaderboardTimeScope
+    SwiftName: GKLeaderboardTimeScope
+  - Name: GKLeaderboardPlayerScope
+    SwiftName: GKLeaderboardPlayerScope
+  - Name: GKMatchSendDataMode
+    SwiftName: GKMatchSendDataMode
+  - Name: GKPhotoSize
+    SwiftName: GKPhotoSize
+    EnumKind: none
+  - Name: GKTurnBasedMatchStatus
+    SwiftName: GKTurnBasedMatchStatus
+  - Name: GKTurnBasedParticipantStatus
+    SwiftName: GKTurnBasedParticipantStatus
+  - Name: GKTurnBasedMatchOutcome
+    SwiftName: GKTurnBasedMatchOutcome
+  - Name: GKVoiceChatPlayerState
+    SwiftName: GKVoiceChatPlayerState
   Classes:
   - Name: GKLocalPlayer
     Properties:
@@ -250,4 +290,11 @@
     SwiftName: inviteRecipientResponseUnableToConnect
   - Name: GKInviteRecipientResponseNoAnswer
     SwiftName: inviteRecipientResponseNoAnswer
+  - Name: GKPlayerStateUnknown
+    SwiftName: GKPlayerConnectionState.stateUnknown
+  - Name: GKPlayerStateConnected
+    SwiftName: GKPlayerConnectionState.stateConnected
+  - Name: GKPlayerStateDisconnected
+    SwiftName: GKPlayerConnectionState.stateDisconnected
+
   
\ No newline at end of file

```