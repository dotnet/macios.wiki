#WatchKit.framework

``` diff
diff -ruN /tmp/27796-23240/WatchKit.framework/Headers/WKInterfaceSKScene.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h
--- /tmp/27796-23240/WatchKit.framework/Headers/WKInterfaceSKScene.h	2019-07-17 15:23:17.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h	2019-07-11 10:42:12.000000000 -0400
@@ -25,7 +25,7 @@
 
 /* Defines the desired rate for interface to render it's content.
  Actual rate maybe be limited by hardware or other software. */
-@property (nonatomic) NSInteger preferredFramesPerSecond API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic) NSInteger preferredFramesPerSecond NS_AVAILABLE(10_12, 10_0);
 
 /**
  Present an SKScene in the interface, replacing the current scene.
diff -ruN /tmp/27796-23240/WatchKit.framework/Headers/WKInterfaceVolumeControl.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h
--- /tmp/27796-23240/WatchKit.framework/Headers/WKInterfaceVolumeControl.h	2019-07-17 15:23:17.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h	2019-07-11 10:42:13.000000000 -0400
@@ -16,7 +16,12 @@
 WK_AVAILABLE_WATCHOS_ONLY(5.0)
 @interface WKInterfaceVolumeControl : WKInterfaceObject
 
-- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+typedef NS_ENUM(NSInteger, WKInterfaceVolumeControlOrigin) {
+    WKInterfaceVolumeControlOriginLocal,
+    WKInterfaceVolumeControlOriginCompanion,
+} NS_SWIFT_NAME(WKInterfaceVolumeControl.Origin) WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+- (instancetype)initWithOrigin:(WKInterfaceVolumeControlOrigin)origin WK_AVAILABLE_WATCHOS_ONLY(6.0);
 - (void)setTintColor:(nullable UIColor *)tintColor;
 
 // Make the volume control focused so Digital Crown input is directed to it

```