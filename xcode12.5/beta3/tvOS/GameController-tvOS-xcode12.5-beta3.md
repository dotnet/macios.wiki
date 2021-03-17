# GameController.framework
https://github.com/xamarin/xamarin-macios/pull/10893

``` diff
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2021-02-15 03:54:30.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2021-02-25 11:16:05.000000000 -0500
@@ -122,6 +122,17 @@
  */
 @property (class, atomic, strong, readonly, nullable) GCController *current API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
+/**
+ Whether the current application should monitor and respond to game controller events when it is not the frontmost application.
+ 
+ @example If shouldMonitorBackgroundEvents is NO, and the application is not the frontmost application, any inputs from a game controller will
+ not be forwarded to the application. Once the application becomes the frontmost application, game controller events will be forwarded.
+ 
+ @note Starting with macOS Big Sur 11.3, shouldMonitorBackgroundEvents will be NO by default. For applications built prior to macOS Big Sur 11.3,
+ (or running on devices with an earlier version of macOS), shouldMonitorBackgroundEvents will be YES by default. On iOS and tvOS, this property is ignored.
+ */
+@property (class, nonatomic, readwrite) BOOL shouldMonitorBackgroundEvents API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5));
+
 
 /**
  A controller may be form fitting or otherwise closely attached to the device. This closeness to other inputs on the device
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDirectionalGamepad.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDirectionalGamepad.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDirectionalGamepad.h	2021-02-15 02:35:17.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDirectionalGamepad.h	2021-02-25 02:57:16.000000000 -0500
@@ -10,6 +10,19 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+
+/**
+ The primary directional input surface for the directional gamepad
+ 
+ @note Equivalent to microgamepad.dpad
+*/
+GAMECONTROLLER_EXTERN NSString *const GCInputDirectionalDpad API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5));
+
+/**
+ An optional secondary directional input surface for the directional gamepad. This input is guaranteed to be an 8-way digital dpad with physical Up, Down, Left, Right butttons.
+*/
+GAMECONTROLLER_EXTERN NSString *const GCInputDirectionalCardinalDpad API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5));
+
 /**
  Directional Gamepad profile.
  
@@ -29,6 +42,8 @@
  supported Game Controller capabilities.
  
  @see GCMicroGamepad
+ 
+ @note If you want to use the additional functionality of GCDirectionalGamepad, you should set GCSupportsMultipleMicroGamepads to YES and handle microgamepad connections separately.
  */
 API_AVAILABLE(macos(11.1), ios(14.3), tvos(14.3))
 @interface GCDirectionalGamepad : GCMicroGamepad

```