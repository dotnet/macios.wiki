#GameController.framework
https://github.com/xamarin/xamarin-macios/pull/4996

``` diff
diff -ruN /Applications/Xcode10.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h
--- /Applications/Xcode10.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2017-08-31 22:55:03.000000000 -0400
+++ /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2018-09-14 03:49:30.000000000 -0400
@@ -102,6 +102,12 @@
 @property (nonatomic, readonly) GCControllerButtonInput *leftTrigger;
 @property (nonatomic, readonly) GCControllerButtonInput *rightTrigger;
 
+/**
+ A thumbstick may also have a clickable component, which is treated as a non-analog button.
+ */
+@property (nonatomic, readonly, nullable) GCControllerButtonInput *leftThumbstickButton API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+@property (nonatomic, readonly, nullable) GCControllerButtonInput *rightThumbstickButton API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h
--- /Applications/Xcode10.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h	2017-08-31 22:55:03.000000000 -0400
+++ /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h	2018-09-13 14:31:35.000000000 -0400
@@ -47,6 +47,11 @@
     float buttonY;
     float leftShoulder;
     float rightShoulder;
+    
+    // Left and right thumbstick clickable values (0, 1)
+    BOOL leftThumbstickButton;
+    BOOL rightThumbstickButton;
+
 
     // Axes in the range [-1.0, 1.0]
     float leftThumbstickX;

```