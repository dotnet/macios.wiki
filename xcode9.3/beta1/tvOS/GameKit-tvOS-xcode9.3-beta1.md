#GameKit.framework
## Alex PR3318

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionEventListenerPrivate.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionEventListenerPrivate.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionEventListenerPrivate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKGameSessionEventListenerPrivate.h	2018-01-13 03:53:09.000000000 -0500
@@ -0,0 +1,19 @@
+//
+//  GKGameSessionEventListener.h
+//  GameCenterFoundation
+//
+//  Created by Johnny Trenh on 3/17/16.
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import "GKGameSession.h"
+
+@interface GKGameSession (GKGameSessionEventListenerPrivate)
++ (void)postSession:(GKGameSession *)session didAddPlayer:(GKCloudPlayer *)player;
++ (void)postSession:(GKGameSession *)session didRemovePlayer:(GKCloudPlayer *)player;
++ (void)postSession:(GKGameSession *)session player:(GKCloudPlayer *)player didChangeConnectionState:(GKConnectionState)newState;
++ (void)postSession:(GKGameSession *)session player:(GKCloudPlayer *)player didSaveData:(NSData *)data;
++ (void)postSession:(GKGameSession *)session didReceiveData:(NSData *)data fromPlayer:(GKCloudPlayer *)player;
++ (void)postSession:(GKGameSession *)session didReceiveMessage:(NSString *)message withData:(NSData *)data fromPlayer:(GKCloudPlayer *)player;
+
+@end
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2017-08-31 22:54:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLocalPlayer.h	2018-01-13 03:53:09.000000000 -0500
@@ -19,6 +19,12 @@
 @class NSViewController;
 #endif
 
+typedef NS_ENUM(NSUInteger, GKAuthenticationType) {
+    GKAuthenticatingWithoutUI                = 0,
+    GKAuthenticatingWithGreenBuddyUI         = 1,    // need to accept T&C
+    GKAuthenticatingWithAuthKitInvocation    = 2,    // no account
+};
+
 
 NS_ASSUME_NONNULL_BEGIN
 NS_CLASS_AVAILABLE(10_8, 4_1) __WATCHOS_AVAILABLE(3_0)

```