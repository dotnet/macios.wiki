#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/6608

``` diff
diff -ruN /tmp/17156-27388/ARKit.framework/Headers/ARBodyAnchor.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARBodyAnchor.h
--- /tmp/17156-27388/ARKit.framework/Headers/ARBodyAnchor.h	2019-07-17 15:20:22.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARBodyAnchor.h	2019-07-12 11:20:34.000000000 -0400
@@ -21,7 +21,7 @@
 
 /**
  The tracked skeleton in 3D.
- @note The default height of this skeleton, measured from foot to head in standing position, is defined to be 1.6 meters.
+ @note The default height of this skeleton, measured from lowest to highest joint in standing position, is defined to be 1.71 meters.
  */
 @property (nonatomic, strong, readonly) ARSkeleton3D *skeleton;
 
diff -ruN /tmp/17156-27388/ARKit.framework/Headers/ARCoachingOverlayView.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h
--- /tmp/17156-27388/ARKit.framework/Headers/ARCoachingOverlayView.h	2019-07-17 15:20:22.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h	2019-07-12 11:20:35.000000000 -0400
@@ -76,22 +76,7 @@
 
  @see -[ARCoachingOverlayView setActive:animated:]
  */
-@property (nonatomic, assign, getter=isActive) BOOL active;
-
-/**
- Transition the view to either an activated or deactivated state
-
- @discussion On activation the view will check the current session, and if relocalization is needed it will present a modified UI with
- relocalization coaching and a reset button.
-
- On deactivation the view will become hidden
- @param active Whether the view should activate, or deactivate
-
- @see -[ARCoachingOverlayView setActive:animated:]
- @see -[ARCoachingOverlayViewDelegate coachingOverlayViewDidTriggerReset:]
- */
-- (void)setActive:(BOOL)active
-API_DEPRECATED("Replace with setActive:animated:", ios(13.0, 13.0));
+@property (nonatomic, readonly) BOOL isActive;
 
 /**
  Transition the view to either an activated or deactivated state
diff -ruN /tmp/17156-27388/ARKit.framework/Headers/ARFrame.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /tmp/17156-27388/ARKit.framework/Headers/ARFrame.h	2019-07-17 15:20:22.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2019-07-12 11:20:34.000000000 -0400
@@ -74,6 +74,7 @@
  */
 @property (nonatomic, readonly) NSTimeInterval timestamp;
 
+
 /**
  The frame’s captured image.
  */
diff -ruN /tmp/17156-27388/ARKit.framework/Headers/ARKit.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h
--- /tmp/17156-27388/ARKit.framework/Headers/ARKit.h	2019-07-17 15:20:22.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2019-07-12 11:20:34.000000000 -0400
@@ -47,4 +47,5 @@
 #import <ARKit/ARSKView.h>
 #import <ARKit/ARMatteGenerator.h>
 
+
 #import <ARKit/ARQuickLookPreviewItem.h>
diff -ruN /tmp/17156-27388/ARKit.framework/Headers/ARSession.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /tmp/17156-27388/ARKit.framework/Headers/ARSession.h	2019-07-17 15:20:22.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2019-07-12 11:20:35.000000000 -0400
@@ -64,6 +64,7 @@
  */
 @property (nonatomic, strong, nullable) dispatch_queue_t delegateQueue;
 
+
 /**
  The current frame of the session.
  */
@@ -75,6 +76,7 @@
 @property (nonatomic, copy, nullable, readonly) ARConfiguration *configuration;
 
 
+
 /**
  Runs the session with the provided configuration.
  @discussion Calling run on a session that has already started will
@@ -118,10 +120,9 @@
 - (void)removeAnchor:(__kindof ARAnchor *)anchor NS_SWIFT_NAME(remove(anchor:));
 
 /**
- Sets the world origin of the session to be at the position and orientation
- specified by the provided transform.
- @param relativeTransform The rotation, translation and scale from the current world origin
- to the desired world origin.
+ Sets the world origin of the session to be at the position and orientation specified by the provided transform.
+ @param relativeTransform The rotation and translation from the current world origin to the desired world origin.
+ Any scale on the transform is ignored.
  */
 - (void)setWorldOrigin:(simd_float4x4)relativeTransform NS_SWIFT_NAME(setWorldOrigin(relativeTransform:)) API_AVAILABLE(ios(11.3));
 
@@ -316,6 +317,7 @@
  */
 - (void)session:(ARSession *)session didRemoveAnchors:(NSArray<__kindof ARAnchor*>*)anchors;
 
+
 @end
 
 /**
diff -ruN /tmp/17156-27388/ARKit.framework/Headers/ARSkeletonDefinition.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h
--- /tmp/17156-27388/ARKit.framework/Headers/ARSkeletonDefinition.h	2019-07-17 15:20:22.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h	2019-07-12 11:20:35.000000000 -0400
@@ -33,7 +33,7 @@
 
 /**
  Default skeleton definition for bodies defined in 3D.
- @note The default height of this skeleton, measured from foot to head in standing position, is defined to be 1.6 meters.
+ @note The default height of this skeleton, measured from lowest to highest joint in standing position, is defined to be 1.71 meters.
  @see ARSkeleton3D
  */
 @property (class, nonatomic, readonly) ARSkeletonDefinition *defaultBody3DSkeletonDefinition;
diff -ruN /tmp/17156-27388/ARKit.framework/Headers/ARTrackedRaycast.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARTrackedRaycast.h
--- /tmp/17156-27388/ARKit.framework/Headers/ARTrackedRaycast.h	2019-07-17 15:20:22.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARTrackedRaycast.h	2019-07-12 11:20:35.000000000 -0400
@@ -18,12 +18,6 @@
 @interface ARTrackedRaycast: NSObject
 
 /**
- Update the raycast query.
- @discussion If raycast of the new query fails, an empty result is sent to the update handler and the query's ray will be no longer tracked.
- */
-- (void)updateQuery:(ARRaycastQuery *)query;
-
-/**
  Stop raycasting.
  @discussion The raycast will be continuously tracked until stopped.
  Resetting session's tracking, changing its configuration or deallocation of ARTrackedRaycast object cause the raycast to stop.

```