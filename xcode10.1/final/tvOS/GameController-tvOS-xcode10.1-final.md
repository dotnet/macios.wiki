#GameController.framework

``` diff
diff -ruN /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h
--- /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2018-10-11 09:33:15.000000000 -0400
+++ /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2018-10-16 01:39:39.000000000 -0400
@@ -105,8 +105,8 @@
 /**
  A thumbstick may also have a clickable component, which is treated as a non-analog button.
  */
-@property (nonatomic, readonly, nullable) GCControllerButtonInput *leftThumbstickButton API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
-@property (nonatomic, readonly, nullable) GCControllerButtonInput *rightThumbstickButton API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+@property (nonatomic, readonly, nullable) GCControllerButtonInput *leftThumbstickButton API_AVAILABLE(macos(10.14.1), ios(12.1), tvos(12.1));
+@property (nonatomic, readonly, nullable) GCControllerButtonInput *rightThumbstickButton API_AVAILABLE(macos(10.14.1), ios(12.1), tvos(12.1));
 
 @end
 
diff -ruN /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h
--- /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h	2018-10-11 02:32:22.000000000 -0400
+++ /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h	2018-08-29 02:38:54.000000000 -0400
@@ -47,11 +47,6 @@
     float buttonY;
     float leftShoulder;
     float rightShoulder;
-    
-    // Left and right thumbstick clickable values (0, 1)
-    BOOL leftThumbstickButton;
-    BOOL rightThumbstickButton;
-
 
     // Axes in the range [-1.0, 1.0]
     float leftThumbstickX;

```