#GameKit.framework
https://github.com/xamarin/xamarin-macios/pull/6851

``` diff
diff -ruN /tmp/33810-18733/GameKit.framework/Headers/GKPlayer.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h
--- /tmp/33810-18733/GameKit.framework/Headers/GKPlayer.h	2019-07-22 14:17:09.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPlayer.h	2019-07-08 19:11:35.000000000 -0500
@@ -27,14 +27,20 @@
 
 @property(readonly, nullable, retain, NS_NONATOMIC_IOSONLY)  NSString    *playerID;
 
+//  This is the local player's unique and persistent ID that is scoped to this app. For non-local player's, this ID is unique for this instantiation of this app.
+@property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *gamePlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
+
+//  This is the local player's unique and persistent ID that is scoped to this app. For non-local player's, this ID is unique for this instantiation of this app.
+@property(NS_NONATOMIC_IOSONLY, readonly, nonnull, retain) NSString *teamPlayerID API_AVAILABLE(ios(12.4), macos(10.14.6), tvos(12.4)) API_UNAVAILABLE(watchos);
+

```
