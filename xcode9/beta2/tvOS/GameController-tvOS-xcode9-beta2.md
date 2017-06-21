#GameController.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2017-05-24 23:30:34.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2017-06-13 00:21:56.000000000 -0400
@@ -137,7 +137,6 @@
  */
 @property (nonatomic, assign, readonly) BOOL hasAttitudeAndRotationRate __TVOS_UNAVAILABLE;
 
-
 /**
  The current attitude of the controller.
  
@@ -147,7 +146,6 @@
  */
 @property (nonatomic, assign, readonly) GCQuaternion attitude __TVOS_UNAVAILABLE;
 
-
 /**
  The current rotation rate of the controller.
  
@@ -157,7 +155,6 @@
  */
 @property (nonatomic, assign, readonly) GCRotationRate rotationRate __TVOS_UNAVAILABLE;
 
-
 @end
 
 NS_ASSUME_NONNULL_END

```