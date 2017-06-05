#GameController.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h	2016-05-03 18:21:21.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h	2017-05-24 23:30:34.000000000 -0400
@@ -79,7 +79,7 @@
 @property (nonatomic, readonly, retain) GCControllerButtonInput *buttonX;
 
 /**
- The Micro profile can use the raw position values of the touchpad on the remote as D-pad values, or it can create a virtual dpad centered around the first conact point with the surface.
+ The Micro profile can use the raw position values of the touchpad on the remote as D-pad values, or it can create a virtual dpad centered around the first contact point with the surface.
  
  If NO; a smaller sliding window is created around the initial touch point and subsequent movement is relative to that center. Movement outside the window will slide the window with it to re-center it. This is great for surfaces where there is no clear sense of a middle and drift over time is an issue.
  
@@ -96,6 +96,7 @@
  */
 @property (nonatomic, assign) BOOL allowsRotation;
 
+
 @end
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2016-07-30 20:13:35.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2017-05-24 23:30:34.000000000 -0400
@@ -133,21 +133,31 @@
 @property (nonatomic, assign, readonly) GCAcceleration userAcceleration;
 
 /**
+ The controller generating the motion data has sensors that can accurately determine the current attitude and rotation rate. If this is enabled the motion data for attitude and rotation rate are usable for inputs.
+ */
+@property (nonatomic, assign, readonly) BOOL hasAttitudeAndRotationRate __TVOS_UNAVAILABLE;
+
+
+/**
  The current attitude of the controller.
  
- @note Remotes can not determine a stable attitude so the values will be (0,0,0,1) at all times.
+ @note Remotes without accurate attitude and rotation rate can not determine a stable attitude so the values will be (0,0,0,1) at all times.
+ @see hasAttitudeAndRotationRate
  @see GCMicroGamepad
  */
 @property (nonatomic, assign, readonly) GCQuaternion attitude __TVOS_UNAVAILABLE;
 
+
 /**
  The current rotation rate of the controller.
  
- @note Remotes can not determine a stable rotation rate so the values will be (0,0,0) at all times.
+ @note Remotes without accurate attitude and rotation rate can not determine a stable rotation rate so the values will be (0,0,0) at all times.
+ @see hasAttitudeAndRotationRate
  @see GCMicroGamepad
  */
 @property (nonatomic, assign, readonly) GCRotationRate rotationRate __TVOS_UNAVAILABLE;
 
+
 @end
 
 NS_ASSUME_NONNULL_END

```