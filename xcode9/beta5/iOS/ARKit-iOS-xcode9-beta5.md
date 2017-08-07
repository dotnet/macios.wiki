#ARKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2017-07-14 19:46:37.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2017-07-28 04:10:40.000000000 -0400
@@ -22,13 +22,13 @@
 @property (nonatomic, readonly) NSUUID *identifier;
 
 /**
- The transformation matrix that defines the anchor's rotation, translation and scale in world coordinates.
+ The transformation matrix that defines the anchor’s rotation, translation and scale in world coordinates.
  */
 @property (nonatomic, readonly) matrix_float4x4 transform;
 
 /**
  Initializes a new anchor object.
- @param transform The transformation matrix that defines the anchor's rotation, translation and scale in world coordinates.
+ @param transform The transformation matrix that defines the anchor’s rotation, translation and scale in world coordinates.
  */
 - (instancetype)initWithTransform:(matrix_float4x4)transform;
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2017-07-14 19:46:37.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2017-07-28 04:10:40.000000000 -0400
@@ -13,7 +13,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- A value describing the camera's tracking state.
+ A value describing the camera’s tracking state.
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSInteger, ARTrackingState) {
@@ -28,7 +28,7 @@
 } NS_REFINED_FOR_SWIFT;
 
 /**
- A reason describing why the camera's tracking state is limited.
+ A reason describing why the camera’s tracking state is limited.
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSInteger, ARTrackingStateReason) {
@@ -43,7 +43,7 @@
     
     /** Tracking is limited due to a lack of features visible to the camera. */
     ARTrackingStateReasonInsufficientFeatures,
-} NS_SWIFT_NAME(ARCamera.TrackingStateReason);
+} NS_REFINED_FOR_SWIFT;
 
 
 /**
@@ -53,17 +53,17 @@
 @interface ARCamera : NSObject <NSCopying>
 
 /**
- The transformation matrix that defines the camera's rotation and translation in world coordinates.
+ The transformation matrix that defines the camera’s rotation and translation in world coordinates.
  */
 @property (nonatomic, readonly) matrix_float4x4 transform;
 
 /**
- The camera's orientation defined as Euler angles.
+ The camera’s orientation defined as Euler angles.
  
  @dicussion The order of components in this vector matches the axes of rotation:
-               1. Pitch (the x component) is the rotation about the node's x-axis (in radians)
-               2. Yaw   (the y component) is the rotation about the node's y-axis (in radians)
-               3. Roll  (the z component) is the rotation about the node's z-axis (in radians)
+               1. Pitch (the x component) is the rotation about the node’s x-axis (in radians)
+               2. Yaw   (the y component) is the rotation about the node’s y-axis (in radians)
+               3. Roll  (the z component) is the rotation about the node’s z-axis (in radians)
             ARKit applies these rotations in the reverse order of the components:
                1. first roll
                2. then yaw
@@ -77,7 +77,7 @@
 @property (nonatomic, readonly) ARTrackingState trackingState NS_REFINED_FOR_SWIFT;
 
 /**
- The reason for the camera's current tracking state.
+ The reason for the camera’s current tracking state.
  */
 @property (nonatomic, readonly) ARTrackingStateReason trackingStateReason NS_REFINED_FOR_SWIFT;
 
@@ -104,21 +104,31 @@
 @property (nonatomic, readonly) matrix_float4x4 projectionMatrix;
 
 /**
+ Project a 3D point in world coordinate system into 2D viewport space.
+ 
+ @param point 3D point in world coordinate system.
+ @param orientation Viewport orientation.
+ @param viewportSize Viewport (or image) size.
+ @return 2D point in viewport coordinate system with origin at top-left.
+ */
+- (CGPoint)projectPoint:(vector_float3)point orientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize;
+
+/**
  Creates a projection matrix for the camera given rendering parameters.
  
- @discussion The projection matrix returned provides an aspect fill and rotation for the provided viewport size and orientation.
- @param viewportSize Viewport size.
+ @discussion The projection matrix returned provides an aspect fill for the provided viewport size and orientation.
  @param orientation Viewport orientation.
+ @param viewportSize Viewport size.
  @param zNear Near depth limit.
  @param zFar Far depth limit.
  */
-- (matrix_float4x4)projectionMatrixWithViewportSize:(CGSize)viewportSize orientation:(UIInterfaceOrientation)orientation zNear:(CGFloat)zNear zFar:(CGFloat)zFar;
+- (matrix_float4x4)projectionMatrixForOrientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize zNear:(CGFloat)zNear zFar:(CGFloat)zFar;
 
 /**
  Creates a view matrix for the camera given an interface orientation.
  
  @discussion The view matrix can be used to transform geometry into camera space for a given orientation
- @param orientation The interface orientation that will be used to render the camera's view.
+ @param orientation The interface orientation that will be used to render the camera’s view.
  */
 - (matrix_float4x4)viewMatrixForOrientation:(UIInterfaceOrientation)orientation;
 
@@ -132,4 +142,10 @@
 
 @end
 
+@interface ARCamera (Deprecated)
+
+- (matrix_float4x4)projectionMatrixWithViewportSize:(CGSize)viewportSize orientation:(UIInterfaceOrientation)orientation zNear:(CGFloat)zNear zFar:(CGFloat)zFar API_DEPRECATED_WITH_REPLACEMENT("projectionMatrixForOrientation:viewportSize:zNear:zFar:", ios(11.0, 11.0));
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2017-07-28 04:10:40.000000000 -0400
@@ -0,0 +1,128 @@
+//
+//  ARConfiguration.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <AVFoundation/AVFoundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ Enum constants for indicating the world alignment.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSInteger, ARWorldAlignment) {
+    /** Aligns the world with gravity that is defined by vector (0, -1, 0). */
+    ARWorldAlignmentGravity,
+    
+    /** Aligns the world with gravity that is defined by the vector (0, -1, 0)
+     and heading (w.r.t. True North) that is given by the vector (0, 0, -1). */
+    ARWorldAlignmentGravityAndHeading,
+    
+    /** Aligns the world with the camera’s orientation. */
+    ARWorldAlignmentCamera
+} NS_SWIFT_NAME(ARConfiguration.WorldAlignment);
+
+
+/**
+ Option set indicating the type of planes to detect.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_OPTIONS(NSUInteger, ARPlaneDetection) {
+    /** No plane detection is run. */
+    ARPlaneDetectionNone        = 0,
+    
+    /** Plane detection determines horizontal planes in the scene. */
+    ARPlaneDetectionHorizontal  = (1 << 0),
+} NS_SWIFT_NAME(ARWorldTrackingConfiguration.PlaneDetection);
+
+
+/**
+ An object to describe and configure the Augmented Reality techniques to be used in an ARSession.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARConfiguration : NSObject <NSCopying>
+
+/**
+ Determines whether this device supports the ARConfiguration.
+ */
+@property(class, nonatomic, readonly) BOOL isSupported;
+
+/**
+ Determines how the coordinate system should be aligned with the world.
+ @discussion The default is ARWorldAlignmentGravity.
+ */
+@property (nonatomic, readwrite) ARWorldAlignment worldAlignment;
+
+/**
+ Enable or disable light estimation.
+ @discussion Enabled by default.
+ */
+@property (nonatomic, readwrite, getter=isLightEstimationEnabled) BOOL lightEstimationEnabled;
+
+/**
+ Determines whether to capture and provide audio data.
+ @discussion Disabled by default.
+ */
+@property (nonatomic, readwrite) BOOL providesAudioData;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+
+/**
+ A configuration for running world tracking.
+ 
+ @discussion World tracking provides 6 degrees of freedom tracking of the device.
+ By finding feature points in the scene, world tracking enables performing hit-tests against the frame.
+ Tracking can no longer be resumed once the session is paused.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARWorldTrackingConfiguration : ARConfiguration
+
+/**
+ Type of planes to detect in the scene.
+ @discussion If set, new planes will continue to be detected and updated over time. Detected planes will be added to the session as
+ ARPlaneAnchor objects. In the event that two planes are merged, the newer plane will be removed. Defaults to ARPlaneDetectionNone.
+ */
+@property (nonatomic, readwrite) ARPlaneDetection planeDetection;
+
+- (instancetype)init;
++ (instancetype)new;
+
+@end
+
+
+/**
+ A configuration for running orientation tracking.
+ 
+ @discussion Orientation tracking provides 3 degrees of freedom tracking of the device.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface AROrientationTrackingConfiguration : ARConfiguration
+
+- (instancetype)init;
++ (instancetype)new;
+
+@end
+
+#pragma mark - Deprecated
+
+API_DEPRECATED_WITH_REPLACEMENT("ARConfiguration", ios(11.0, 11.0))
+@interface ARSessionConfiguration : ARConfiguration
+
+- (instancetype)init;
++ (instancetype)new;
+
+@end
+
+API_DEPRECATED_WITH_REPLACEMENT("ARWorldTrackingConfiguration", ios(11.0, 11.0))
+@interface ARWorldTrackingSessionConfiguration : ARWorldTrackingConfiguration
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2017-07-14 19:46:37.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2017-07-28 04:10:40.000000000 -0400
@@ -14,7 +14,7 @@
 
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ERROR_ENUM(ARErrorDomain, ARErrorCode) {
-    /** Unsupported session configuration. */
+    /** Unsupported configuration. */
     ARErrorCodeUnsupportedConfiguration   = 100,
     
     /** A sensor required to run the session is not available. */
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2017-07-14 19:46:37.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2017-07-28 04:10:41.000000000 -0400
@@ -31,13 +31,13 @@
 @property (nonatomic, readonly) NSTimeInterval timestamp;
 
 /**
- The frame's captured image.
+ The frame’s captured image.
  */
 @property (nonatomic, readonly) CVPixelBufferRef capturedImage;
 
 /**
- The camera used to capture the frame's image.
- @discussion The camera provides the device's position and orientation as well as camera parameters.
+ The camera used to capture the frame’s image.
+ @discussion The camera provides the device’s position and orientation as well as camera parameters.
  */
 @property (nonatomic, copy, readonly) ARCamera *camera;
 
@@ -53,7 +53,7 @@
 @property (nonatomic, strong, nullable, readonly) ARLightEstimate *lightEstimate;
 
 /**
- Feature points in the scene with respect to the frame's origin.
+ Feature points in the scene with respect to the frame’s origin.
  @discussion The feature points are only provided for configurations using world tracking.
  */
 @property (nonatomic, strong, nullable, readonly) ARPointCloud *rawFeaturePoints;
@@ -61,7 +61,7 @@
 /**
  Searches the frame for objects corresponding to a point in the captured image.
  
- @discussion A 2D point in the captured image's coordinate space can refer to any point along a line segment
+ @discussion A 2D point in the captured image’s coordinate space can refer to any point along a line segment
  in the 3D coordinate space. Hit-testing is the process of finding objects in the world located along this line segment.
  @param point A point in the image-space coordinate system of the captured image.
  Values should range from (0,0) - upper left corner to (1,1) - lower right corner.
@@ -74,12 +74,12 @@
  Returns a display transform for the provided viewport size and orientation.
  
  @discussion The display transform can be used to convert normalized points in the image-space coordinate system
- of the captured image to normalized points in the view's coordinate space. The transform provides an aspect-fill
- and the correct rotation for presenting the captured image in the given size and orientation.
- @param viewportSize The size of the viewport.
+ of the captured image to normalized points in the view’s coordinate space. The transform provides the correct rotation
+ and aspect-fill for presenting the captured image in the given orientation and size.
  @param orientation The orientation of the viewport.
+ @param viewportSize The size of the viewport.
  */
-- (CGAffineTransform)displayTransformWithViewportSize:(CGSize)viewportSize orientation:(UIInterfaceOrientation)orientation;
+- (CGAffineTransform)displayTransformForOrientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize;
 
 @end
 
@@ -91,4 +91,10 @@
 
 @end
 
+@interface ARFrame (Deprecated)
+
+- (CGAffineTransform)displayTransformWithViewportSize:(CGSize)viewportSize orientation:(UIInterfaceOrientation)orientation API_DEPRECATED_WITH_REPLACEMENT("displayTransformForOrientation:viewportSize:", ios(11.0, 11.0));
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	2017-07-14 19:46:37.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	2017-07-28 04:10:41.000000000 -0400
@@ -25,7 +25,7 @@
     /** Result type from intersecting with an existing plane anchor. */
     ARHitTestResultTypeExistingPlane             = (1 << 3),
     
-    /** Result type from intersecting with an existing plane anchor, taking into account the plane's extent. */
+    /** Result type from intersecting with an existing plane anchor, taking into account the plane’s extent. */
     ARHitTestResultTypeExistingPlaneUsingExtent  = (1 << 4),
 } NS_SWIFT_NAME(ARHitTestResult.ResultType);
 
@@ -48,13 +48,13 @@
 @property (nonatomic, readonly) CGFloat distance;
 
 /**
- The transformation matrix that defines the intersection's rotation, translation and scale
+ The transformation matrix that defines the intersection’s rotation, translation and scale
  relative to the anchor or nearest feature point.
  */
 @property (nonatomic, readonly) matrix_float4x4 localTransform;
 
 /**
- The transformation matrix that defines the intersection's rotation, translation and scale
+ The transformation matrix that defines the intersection’s rotation, translation and scale
  relative to the world.
  */
 @property (nonatomic, readonly) matrix_float4x4 worldTransform;
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2017-07-14 19:46:37.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2017-07-28 04:10:41.000000000 -0400
@@ -12,7 +12,7 @@
 #import <ARKit/ARError.h>
 
 #import <ARKit/ARSession.h>
-#import <ARKit/ARSessionConfiguration.h>
+#import <ARKit/ARConfiguration.h>
 #import <ARKit/ARFrame.h>
 #import <ARKit/ARCamera.h>
 #import <ARKit/ARHitTestResult.h>
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h	2017-07-14 19:46:37.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h	2017-07-28 04:10:41.000000000 -0400
@@ -11,17 +11,22 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ARPointCloud : NSObject <NSCopying>
+@interface ARPointCloud : NSObject
 
 /**
  The number of points in the point cloud.
  */
-@property (nonatomic, readonly) NSUInteger count;
+@property (nonatomic, readonly) NSUInteger count NS_REFINED_FOR_SWIFT;
 
 /**
  The 3D points comprising the point cloud.
  */
-@property (nonatomic, readonly) const vector_float3 *points;
+@property (nonatomic, readonly) const vector_float3 *points NS_REFINED_FOR_SWIFT;
+
+/**
+ The 3D point identifiers comprising the point cloud.
+ */
+@property (nonatomic, readonly) const uint64_t *identifiers NS_REFINED_FOR_SWIFT;
 
 @end
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	2017-07-14 19:46:38.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	2017-07-28 04:10:41.000000000 -0400
@@ -38,7 +38,7 @@
 @property(nonatomic, strong) SCNScene *scene;
 
 /**
- Determines whether the view will update the scene's lighting.
+ Determines whether the view will update the scene’s lighting.
  
  @discussion When set, the view will automatically create and update lighting for 
  light estimates the session provides. Defaults to YES.
@@ -47,7 +47,7 @@
 
 /**
  Searches the scene hierarchy for an anchor associated with the provided node.
- @param node A node in the view's scene.
+ @param node A node in the view’s scene.
  */
 - (nullable ARAnchor *)anchorForNode:(SCNNode *)node;
 
@@ -60,9 +60,9 @@
 /**
  Searches the current frame for objects corresponding to a point in the view.
  
- @discussion A 2D point in the view's coordinate space can refer to any point along a line segment
+ @discussion A 2D point in the view’s coordinate space can refer to any point along a line segment
  in the 3D coordinate space. Hit-testing is the process of finding objects in the world located along this line segment.
- @param point A point in the view's coordinate system.
+ @param point A point in the view’s coordinate system.
  @param types The types of results to search for.
  @return An array of all hit-test results sorted from nearest to farthest.
  */
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h	2017-07-14 19:46:38.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h	2017-07-28 04:10:41.000000000 -0400
@@ -82,7 +82,7 @@
 @interface ARSKView : SKView
 
 /**
- Specifies the view's delegate.
+ Specifies the view’s delegate.
  */
 @property (nonatomic, weak, nullable) NSObject <ARSKViewDelegate> *delegate;
 
@@ -93,7 +93,7 @@
 
 /**
  Searches the scene hierarchy for an anchor associated with the provided node.
- @param node A node in the view's scene.
+ @param node A node in the view’s scene.
  */
 - (nullable ARAnchor *)anchorForNode:(SKNode *)node;
 
@@ -106,9 +106,9 @@
 /**
  Searches the current frame for objects corresponding to a point in the view.
  
- @discussion A 2D point in the view's coordinate space can refer to any point along a line segment
+ @discussion A 2D point in the view’s coordinate space can refer to any point along a line segment
  in the 3D coordinate space. Hit-testing is the process of finding objects in the world located along this line segment.
- @param point A point in the view's coordinate system.
+ @param point A point in the view’s coordinate system.
  @param types The types of results to search for.
  @return An array of all hit-test results sorted from nearest to farthest.
  */
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2017-07-14 19:46:38.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2017-07-28 04:10:41.000000000 -0400
@@ -6,7 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
-#import <ARKit/ARSessionConfiguration.h>
+#import <ARKit/ARConfiguration.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -55,25 +55,25 @@
 /**
  The configuration currently being used by the session.
  */
-@property (nonatomic, copy, nullable, readonly) ARSessionConfiguration *configuration;
+@property (nonatomic, copy, nullable, readonly) ARConfiguration *configuration;
 
 /**
  Runs the session with the provided configuration.
  @discussion Calling run on a session that has already started will
- transition immediately to using the new session configuration.
+ transition immediately to using the new configuration.
  @param configuration The configuration to use.
  */
-- (void)runWithConfiguration:(ARSessionConfiguration *)configuration NS_SWIFT_UNAVAILABLE("Use run(_:options:)");
+- (void)runWithConfiguration:(ARConfiguration *)configuration NS_SWIFT_UNAVAILABLE("Use run(_:options:)");
 
 /**
  Runs the session with the provided configuration and options.
  @discussion Calling run on a session that has already started will
- transition immediately to using the new session configuration. Options
+ transition immediately to using the new configuration. Options
  can be used to alter the default behavior when transitioning configurations.
  @param configuration The configuration to use.
  @param options The run options to use.
  */
-- (void)runWithConfiguration:(ARSessionConfiguration *)configuration options:(ARSessionRunOptions)options NS_SWIFT_NAME(run(_:options:));
+- (void)runWithConfiguration:(ARConfiguration *)configuration options:(ARSessionRunOptions)options NS_SWIFT_NAME(run(_:options:));
 
 /**
  Pauses the session.
@@ -117,7 +117,7 @@
 - (void)session:(ARSession *)session didFailWithError:(NSError *)error;
 
 /**
- This is called when the camera's tracking state has changed.
+ This is called when the camera’s tracking state has changed.
  
  @param session The session being run.
  @param camera The camera that changed tracking states.
@@ -146,6 +146,14 @@
  */
 - (void)sessionInterruptionEnded:(ARSession *)session;
 
+/**
+ This is called when the session outputs a new audio sample buffer.
+ 
+ @param session The session being run.
+ @param audioSampleBuffer The captured audio sample buffer.
+ */
+- (void)session:(ARSession *)session didOutputAudioSampleBuffer:(CMSampleBufferRef)audioSampleBuffer;
+
 @end
 
 #pragma mark - ARSessionDelegate
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h	2017-07-14 19:46:38.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,88 +0,0 @@
-//
-//  ARSessionConfiguration.h
-//  ARKit
-//
-//  Copyright © 2016-2017 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <AVFoundation/AVFoundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- Enum constants for indicating the world alignment.
- */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
-typedef NS_ENUM(NSInteger, ARWorldAlignment) {
-    /** Aligns the world with gravity that is defined by vector (0, -1, 0). */
-    ARWorldAlignmentGravity,
-    
-    /** Aligns the world with gravity that is defined by the vector (0, -1, 0)
-     and heading (w.r.t. True North) that is given by the vector (0, 0, -1). */
-    ARWorldAlignmentGravityAndHeading,
-    
-    /** Aligns the world with the camera's orientation. */
-    ARWorldAlignmentCamera
-} NS_SWIFT_NAME(ARSessionConfiguration.WorldAlignment);
-
-
-/**
- Option set indicating the type of planes to detect.
- */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
-typedef NS_OPTIONS(NSUInteger, ARPlaneDetection) {
-    /** No plane detection is run. */
-    ARPlaneDetectionNone        = 0,
-    
-    /** Plane detection determines horizontal planes in the scene. */
-    ARPlaneDetectionHorizontal  = (1 << 0),
-} NS_SWIFT_NAME(ARWorldTrackingSessionConfiguration.PlaneDetection);
-
-
-/**
- An object to describe and configure the Augmented Reality techniques to be used in an ARSession.
- */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ARSessionConfiguration : NSObject <NSCopying>
-
-/**
- Determines whether this device supports the ARSessionConfiguration.
- */
-@property(class, nonatomic, readonly) BOOL isSupported;
-
-/**
- Determines how the session's coordinate system should be aligned with the world.
- @discussion The default is ARWorldAlignmentGravity.
- */
-@property (nonatomic, readwrite) ARWorldAlignment worldAlignment;
-
-/**
- Enable or disable light estimation.
- @discussion Enabled by default.
- */
-@property (nonatomic, readwrite, getter=isLightEstimationEnabled) BOOL lightEstimationEnabled;
-
-@end
-
-
-/**
- A session configuration for world tracking.
- 
- @discussion World tracking provides 6 degrees of freedom tracking of the device.
- By finding feature points in the scene, world tracking enables performing hit-tests against the frame.
- Tracking can no longer be resumed once the session is paused.
- */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ARWorldTrackingSessionConfiguration : ARSessionConfiguration
-
-/**
- Type of planes to detect in the scene.
- @discussion If set, new planes will continue to be detected and updated over time. Detected planes will be added to the session as
- ARPlaneAnchor objects. In the event that two planes are merged, the newer plane will be removed. Defaults to ARPlaneDetectionNone.
- */
-@property (nonatomic, readwrite) ARPlaneDetection planeDetection;
-
-@end
-
-NS_ASSUME_NONNULL_END

```