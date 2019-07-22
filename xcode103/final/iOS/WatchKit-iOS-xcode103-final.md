#WatchKit.framework

``` diff
diff -ruN /tmp/26336-25243/WatchKit.framework/Headers/WKInterfaceSKScene.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h
--- /tmp/26336-25243/WatchKit.framework/Headers/WKInterfaceSKScene.h	2019-07-22 14:16:30.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h	2019-07-11 10:28:37.000000000 -0500
@@ -23,7 +23,7 @@
 
 /* Defines the desired rate for interface to render it's content.
  Actual rate maybe be limited by hardware or other software. */
-@property (nonatomic) NSInteger preferredFramesPerSecond API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic) NSInteger preferredFramesPerSecond NS_AVAILABLE(10_12, 10_0);
 
 /**
  Present an SKScene in the interface, replacing the current scene.

```