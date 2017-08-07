#SpriteKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h	2017-07-11 23:40:14.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h	2017-07-28 03:19:01.000000000 -0400
@@ -228,7 +228,7 @@
 - (BOOL)inParentHierarchy:(SKNode *)parent;
 
 - (void)runAction:(SKAction *)action;
-- (void)runAction:(SKAction *)action completion:(void (^)())block;
+- (void)runAction:(SKAction *)action completion:(void (^)(void))block;
 - (void)runAction:(SKAction *)action withKey:(NSString *)key;
 
 - (BOOL)hasActions;
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h	2017-07-18 00:31:06.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h	2017-07-28 06:06:55.000000000 -0400
@@ -1 +1 @@
-#define SK_VERSION 19017001
+#define SK_VERSION 19010000

```