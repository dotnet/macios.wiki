#WatchKit.framework

``` diff
diff -ruN /tmp/11687-13727/WatchKit.framework/Headers/WKInterfaceSKScene.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h
--- /tmp/11687-13727/WatchKit.framework/Headers/WKInterfaceSKScene.h	2019-09-10 16:34:34.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h	2019-09-05 18:39:20.000000000 -0400
@@ -25,7 +25,7 @@
 
 /* Defines the desired rate for interface to render it's content.
  Actual rate maybe be limited by hardware or other software. */
-@property (nonatomic) NSInteger preferredFramesPerSecond API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic) NSInteger preferredFramesPerSecond NS_AVAILABLE(10_12, 10_0);
 
 /**
  Present an SKScene in the interface, replacing the current scene.

```