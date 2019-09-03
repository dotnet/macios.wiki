# WatchKit.framework
https://github.com/xamarin/xamarin-macios/pull/6882

``` diff
diff -ruN /tmp/3537-13420/WatchKit.framework/Headers/WKExtendedRuntimeSession.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h
--- /tmp/3537-13420/WatchKit.framework/Headers/WKExtendedRuntimeSession.h	2019-07-02 15:25:37.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h	2019-06-28 06:38:08.000000000 -0400
@@ -115,6 +115,20 @@
  */
 - (void)invalidate;
 
+/**
+ * @method notifyUserWithHaptic:repeatHandler:
+ * @param  type Haptic type to play
+ * @param  repeatHandler an optional block that returns a valid time interval for when to play the next haptic. This value must be > 0.0 and <= 60.0. This block also optionally allows the app to change the haptic type that is played by modifying outHapticType. If repeatHandler is NULL, a system default value is used for the repeat interval.
+ * @discussion
+ * Use this method to start playing a repeating haptic to alert the user. If the app is not active, this will result in a system alert UI. The haptic will repeat at the interval specified by the block in the repeatHandler parameter or at a default interval if repeatHandler is not specified. The haptic will continue playing until one of the following happens:
+ *     1) the user taps the stop button in the system alarm alert, ending the session
+ *     2) the session is invalidated by the app while the app is in an active UI state
+ *
+ * This method can only be called on a WKExtendedRuntimeSession that was scheduled with startAtDate: and currently has a state of WKExtendedRuntimeSessionStateRunning. If it is called outside that time, it will be ignored.
+ */
+- (void)notifyUserWithHaptic:(WKHapticType)type repeatHandler:(NSTimeInterval (^ _Nullable)(WKHapticType *outHapticType))repeatHandler
+NS_SWIFT_NAME(notifyUser(hapticType:repeatHandler:));
+
 @end
 
 WK_AVAILABLE_WATCHOS_ONLY(6.0)
diff -ruN /tmp/3537-13420/WatchKit.framework/Headers/WKInterfaceSKScene.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h
--- /tmp/3537-13420/WatchKit.framework/Headers/WKInterfaceSKScene.h	2019-07-02 15:25:37.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h	2019-06-28 06:38:08.000000000 -0400
@@ -25,7 +25,7 @@
 
 /* Defines the desired rate for interface to render it's content.
  Actual rate maybe be limited by hardware or other software. */
-@property (nonatomic) NSInteger preferredFramesPerSecond API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic) NSInteger preferredFramesPerSecond NS_AVAILABLE(10_12, 10_0);
 
 /**
  Present an SKScene in the interface, replacing the current scene.

```