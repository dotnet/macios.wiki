#ARKit.framework

``` diff
diff -ruN /tmp/59035-583/ARKit.framework/Headers/ARBodyAnchor.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARBodyAnchor.h
--- /tmp/59035-583/ARKit.framework/Headers/ARBodyAnchor.h	2019-06-17 14:06:48.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARBodyAnchor.h	2019-06-14 04:57:33.000000000 -0400
@@ -21,7 +21,7 @@
 
 /**
  The tracked skeleton in 3D.
- @note The default height of this skeleton is defined to be 1.8 meters.
+ @note The default height of this skeleton, measured from foot to head in standing position, is defined to be 1.6 meters.
  */
 @property (nonatomic, strong, readonly) ARSkeleton3D *skeleton;
 
diff -ruN /tmp/59035-583/ARKit.framework/Headers/ARCoachingOverlayView.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h
--- /tmp/59035-583/ARKit.framework/Headers/ARCoachingOverlayView.h	2019-06-17 14:06:48.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h	2019-06-14 04:57:34.000000000 -0400
@@ -68,7 +68,6 @@
  @discussion When set to automatically activate, the view will transition to active when the session loses normal tracking for a set amount
  of time.
  When tracking resumes and other requirements (based on `goal`) are met, the view will deactivate.
-
  */
 @property (nonatomic, assign) BOOL activatesAutomatically;
 
diff -ruN /tmp/59035-583/ARKit.framework/Headers/ARSkeletonDefinition.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h
--- /tmp/59035-583/ARKit.framework/Headers/ARSkeletonDefinition.h	2019-06-17 14:06:48.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h	2019-06-14 04:57:34.000000000 -0400
@@ -33,7 +33,7 @@
 
 /**
  Default skeleton definition for bodies defined in 3D.
- @note The default height of this skeleton is defined to be 1.8 meters.
+ @note The default height of this skeleton, measured from foot to head in standing position, is defined to be 1.6 meters.
  @see ARSkeleton3D
  */
 @property (class, nonatomic, readonly) ARSkeletonDefinition *defaultBody3DSkeletonDefinition;

```