#ARKit.framework
## Vincent
## [PR 2187](https://github.com/xamarin/xamarin-macios/pull/2187)

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,45 @@
+//
+//  ARAnchor.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <simd/simd.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ Object representing a physical location and orientation in 3D space.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARAnchor : NSObject <NSCopying>
+
+/**
+ Unique identifier of the anchor.
+ */
+@property (nonatomic, readonly) NSUUID *identifier;
+
+/**
+ The transformation matrix that defines the anchor's rotation, translation and scale in world coordinates.
+ */
+@property (nonatomic, readonly) matrix_float4x4 transform;
+
+/**
+ Initializes a new anchor object.
+ @param transform The transformation matrix that defines the anchor's rotation, translation and scale in world coordinates.
+ */
+- (instancetype)initWithTransform:(matrix_float4x4)transform;
+
+@end
+
+
+@interface ARAnchor (Unavailable)
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,125 @@
+//
+//  ARCamera.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <UIKit/UIApplication.h>
+#import <simd/simd.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A value describing the camera's tracking state.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSInteger, ARTrackingState) {
+    
+    /** Tracking is not available. */
+    ARTrackingStateNotAvailable,
+    
+    /** Tracking is limited. See tracking reason for details. */
+    ARTrackingStateLimited,
+    
+    /** Tracking is Normal. */
+    ARTrackingStateNormal,
+} NS_REFINED_FOR_SWIFT;
+
+/**
+ A reason describing why the camera's tracking state is limited.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSInteger, ARTrackingStateReason) {
+    /** Tracking is not limited. */
+    ARTrackingStateReasonNone,
+    
+    /** Tracking is limited due to a excessive motion of the camera. */
+    ARTrackingStateReasonExcessiveMotion,
+    
+    /** Tracking is limited due to a lack of features visible to the camera. */
+    ARTrackingStateReasonInsufficientFeatures,
+} NS_REFINED_FOR_SWIFT;
+
+
+/**
+ A model representing the camera and its parameters.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARCamera : NSObject <NSCopying>
+
+/**
+ The transformation matrix that defines the camera's rotation and translation in world coordinates.
+ */
+@property (nonatomic, readonly) matrix_float4x4 transform;
+
+/**
+ The camera's orientation defined as Euler angles.
+ 
+ @dicussion The order of components in this vector matches the axes of rotation:
+               1. Pitch (the x component) is the rotation about the node's x-axis (in radians)
+               2. Yaw   (the y component) is the rotation about the node's y-axis (in radians)
+               3. Roll  (the z component) is the rotation about the node's z-axis (in radians)
+            ARKit applies these rotations in the reverse order of the components:
+               1. first roll
+               2. then yaw
+               3. then pitch
+ */
+@property (nonatomic, readonly) vector_float3 eulerAngles;
+
+/**
+ The tracking state of the camera.
+ */
+@property (nonatomic, readonly) ARTrackingState trackingState NS_REFINED_FOR_SWIFT;
+
+/**
+ The reason for the camera's current tracking state.
+ */
+@property (nonatomic, readonly) ARTrackingStateReason trackingStateReason NS_REFINED_FOR_SWIFT;
+
+/**
+ The camera intrinsics.
+ @discussion The matrix has the following contents:
+ fx 0   px
+ 0  fy  py
+ 0  0   1
+ fx and fy are the focal length in pixels.
+ px and py are the coordinates of the principal point in pixels.
+ The origin is at the center of the upper-left pixel.
+ */
+@property (nonatomic, readonly) matrix_float3x3 intrinsics;
+
+/**
+ The camera image resolution in pixels.
+ */
+@property (nonatomic, readonly) CGSize imageResolution;
+
+/**
+ The projection matrix of the camera.
+*/
+@property (nonatomic, readonly) matrix_float4x4 projectionMatrix;
+
+/**
+ Creates a projection matrix for the camera given rendering parameters.
+ 
+ @discussion The projection matrix returned provides an aspect fill and rotation for the provided viewport size and orientation.
+ @param viewportSize Viewport size.
+ @param orientation Viewport orientation.
+ @param zNear Near depth limit.
+ @param zFar Far depth limit.
+ */
+- (matrix_float4x4)projectionMatrixWithViewportSize:(CGSize)viewportSize orientation:(UIInterfaceOrientation)orientation zNear:(CGFloat)zNear zFar:(CGFloat)zFar;
+
+@end
+
+
+@interface ARCamera (Unavailable)
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  ARError.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+FOUNDATION_EXTERN NSString *const ARErrorDomain;
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ERROR_ENUM(ARErrorDomain, ARErrorCode) {
+    /** Unsupported session configuration. */
+    ARErrorCodeUnsupportedConfiguration   = 100,
+    
+    /** A sensor required to run the session is not available. */
+    ARErrorCodeSensorUnavailable          = 101,
+    
+    /** A sensor failed to provide the required input. */
+    ARErrorCodeSensorFailed               = 102,
+    
+    /** World tracking has encountered a fatal error. */
+    ARErrorCodeWorldTrackingFailed        = 200,
+};
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,94 @@
+//
+//  ARFrame.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreVideo/CoreVideo.h>
+#import <UIKit/UIApplication.h>
+#import <simd/simd.h>
+#import <ARKit/ARHitTestResult.h>
+
+@class ARAnchor;
+@class ARCamera;
+@class ARLightEstimate;
+@class ARPointCloud;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ An object encapsulating the state of everything being tracked for a given moment in time.
+ @discussion The model provides a snapshot of all data needed to render a given frame.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARFrame : NSObject <NSCopying>
+
+/**
+ A timestamp identifying the frame.
+ */
+@property (nonatomic, readonly) NSTimeInterval timestamp;
+
+/**
+ The frame's captured image.
+ */
+@property (nonatomic, readonly) CVPixelBufferRef capturedImage;
+
+/**
+ The camera used to capture the frame's image.
+ @discussion The camera provides the device's position and orientation as well as camera parameters.
+ */
+@property (nonatomic, copy, readonly) ARCamera *camera;
+
+/**
+ A list of anchors in the scene.
+ */
+@property (nonatomic, copy, readonly) NSArray<ARAnchor *> *anchors;
+
+/**
+ A light estimate representing the light in the scene.
+ @discussion Returns nil if there is no light estimation.
+ */
+@property (nonatomic, copy, nullable, readonly) ARLightEstimate *lightEstimate;
+
+/**
+ Feature points in the scene with respect to the frame's origin.
+ @discussion The feature points are only provided for configurations using world tracking.
+ */
+@property (nonatomic, nullable, readonly) ARPointCloud *rawFeaturePoints;
+
+/**
+ Searches the frame for objects corresponding to a point in the captured image.
+ 
+ @discussion A 2D point in the captured image's coordinate space can refer to any point along a line segment
+ in the 3D coordinate space. Hit-testing is the process of finding objects in the world located along this line segment.
+ @param point A point in the image-space coordinate system of the captured image.
+ Values should range from (0,0) - upper left corner to (1,1) - lower right corner.
+ @param types The types of results to search for.
+ @return An array of all hit-test results sorted from nearest to farthest.
+ */
+- (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types;
+
+/**
+ Returns a display transform for the provided viewport size and orientation.
+ 
+ @discussion The display transform can be used to convert normalized points in the image-space coordinate system
+ of the captured image to normalized points in the view's coordinate space. The transform provides an aspect-fill
+ and the correct rotation for presenting the captured image in the given size and orientation.
+ @param viewportSize The size of the viewport.
+ @param orientation The orientation of the viewport.
+ */
+- (CGAffineTransform)displayTransformWithViewportSize:(CGSize)viewportSize orientation:(UIInterfaceOrientation)orientation;
+
+@end
+
+
+@interface ARFrame (Unavailable)
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,79 @@
+//
+//  ARHitTestResult.h
+//  ARKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CGGeometry.h>
+#import <simd/simd.h>
+
+@class ARAnchor;
+
+/**
+ Option set of hit-test result types.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_OPTIONS(NSUInteger, ARHitTestResultType) {
+    /** Result type from intersecting the nearest feature point. */
+    ARHitTestResultTypeFeaturePoint              = (1 << 0),
+    
+    /** Result type from intersecting a horizontal plane estimate, determined for the current frame. */
+    ARHitTestResultTypeEstimatedHorizontalPlane  = (1 << 1),
+    
+    /** Result type from intersecting with an existing plane anchor. */
+    ARHitTestResultTypeExistingPlane             = (1 << 3),
+    
+    /** Result type from intersecting with an existing plane anchor, taking into account the plane's extent. */
+    ARHitTestResultTypeExistingPlaneUsingExtent  = (1 << 4),
+} NS_SWIFT_NAME(ARHitTestResult.ResultType);
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A result of an intersection found during a hit-test.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARHitTestResult : NSObject
+
+/**
+ The type of the hit-test result.
+ */
+@property (nonatomic, readonly) ARHitTestResultType type;
+
+/**
+ The distance from the camera to the intersection in meters.
+ */
+@property (nonatomic, readonly) CGFloat distance;
+
+/**
+ The transformation matrix that defines the intersection's rotation, translation and scale
+ relative to the anchor or nearest feature point.
+ */
+@property (nonatomic, readonly) matrix_float4x4 localTransform;
+
+/**
+ The transformation matrix that defines the intersection's rotation, translation and scale
+ relative to the world.
+ */
+@property (nonatomic, readonly) matrix_float4x4 worldTransform;
+
+/**
+ The anchor that the hit-test intersected.
+ 
+ @discussion An anchor will only be provided for existing plane result types.
+ */
+@property (nonatomic, strong, nullable, readonly) ARAnchor *anchor;
+
+@end
+
+
+@interface ARHitTestResult (Unavailable)
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  ARKit.h
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+/** @framework ARKit
+    @abstract A high-level Augmented Reality framework.
+    @discussion ARKit lets you easily configure and use Augmented Reality techniques to track, detect, and render.
+ */
+
+#import <ARKit/ARError.h>
+
+#import <ARKit/ARSession.h>
+#import <ARKit/ARSessionConfiguration.h>
+#import <ARKit/ARFrame.h>
+#import <ARKit/ARCamera.h>
+#import <ARKit/ARHitTestResult.h>
+#import <ARKit/ARLightEstimate.h>
+#import <ARKit/ARPointCloud.h>
+
+#import <ARKit/ARAnchor.h>
+#import <ARKit/ARPlaneAnchor.h>
+
+#import <ARKit/ARSCNView.h>
+#import <ARKit/ARSKView.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  ARLightEstimate.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A light estimate representing the light in the scene.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARLightEstimate : NSObject <NSCopying>
+
+/**
+ Ambient intensity of the lighting.
+ 
+ @discussion In a well lit environment, this value is close to 1000. It typically ranges from 0 (very dark) to around 2000 (very bright).
+ */
+@property (nonatomic, readonly) CGFloat ambientIntensity;
+
+@end
+
+@interface ARLightEstimate (Unavailable)
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,54 @@
+//
+//  ARPlaneAnchor.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <ARKit/ARAnchor.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A value describing the alignment of a plane anchor.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSInteger, ARPlaneAnchorAlignment) {
+    /** A plane that is horizontal with respect to gravity. */
+    ARPlaneAnchorAlignmentHorizontal
+
+} NS_SWIFT_NAME(ARPlaneAnchor.Alignment);
+
+/**
+ An anchor representing a planar surface in the world.
+ @discussion Planes are defined in the X and Z direction, where Y is the surface’s normal.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARPlaneAnchor : ARAnchor
+
+/**
+ The alignment of the plane.
+ */
+@property (nonatomic, readonly) ARPlaneAnchorAlignment alignment;
+
+/**
+ The center of the plane in the anchor’s coordinate space.
+ */
+@property (nonatomic, readonly) vector_float3 center;
+
+/**
+ The extent of the plane in the anchor’s coordinate space.
+ */
+@property (nonatomic, readonly) vector_float3 extent;
+
+@end
+
+
+@interface ARPlaneAnchor (Unavailable)
+
+- (instancetype)initWithTransform:(matrix_float4x4)transform NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,36 @@
+//
+//  ARPointCloud.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <simd/simd.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARPointCloud : NSObject <NSCopying>
+
+/**
+ The number of points in the point cloud.
+ */
+@property (nonatomic, readonly) NSUInteger count;
+
+/**
+ The 3D points comprising the point cloud.
+ */
+@property (nonatomic, readonly) const vector_float3 *points;
+
+@end
+
+
+@interface ARPointCloud (Unavailable)
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	2017-05-26 01:31:44.000000000 -0400
@@ -0,0 +1,145 @@
+//
+//  ARSCNView.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <SceneKit/SceneKit.h>
+#import <ARKit/ARSession.h>
+#import <ARKit/ARHitTestResult.h>
+
+@protocol ARSCNViewDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A view that integrates ARSession rendering into SceneKit.
+ 
+ @discussion The view draws the camera background, provides and updates a camera,
+ manages nodes for anchors, and updates lighting.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARSCNView : SCNView
+
+/**
+ Specifies the renderer delegate.
+ */
+@property (nonatomic, weak, nullable) id<ARSCNViewDelegate> delegate;
+
+/**
+ The session that the view uses to update the scene.
+ */
+@property (nonatomic, strong) ARSession *session;
+
+/**
+ Specifies the scene of the view.
+ */
+@property(nonatomic, strong) SCNScene *scene;
+
+/**
+ Determines whether the view will update the scene's lighting.
+ 
+ @discussion When set, the view will automatically create and update lighting for 
+ light estimates the session provides. Defaults to YES.
+ */
+@property(nonatomic) BOOL automaticallyUpdatesLighting;
+
+/**
+ Searches the scene hierarchy for an anchor associated with the provided node.
+ @param node A node in the view's scene.
+ */
+- (nullable ARAnchor *)anchorForNode:(SCNNode *)node;
+
+/**
+ Returns the node that has been mapped to a specific anchor.
+ @param anchor An anchor with an existing node mapping.
+ */
+- (nullable SCNNode *)nodeForAnchor:(ARAnchor *)anchor;
+
+/**
+ Searches the current frame for objects corresponding to a point in the view.
+ 
+ @discussion A 2D point in the view's coordinate space can refer to any point along a line segment
+ in the 3D coordinate space. Hit-testing is the process of finding objects in the world located along this line segment.
+ @param point A point in the view's coordinate system.
+ @param types The types of results to search for.
+ @return An array of all hit-test results sorted from nearest to farthest.
+ */
+- (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types;
+
+@end
+
+
+#pragma mark - ARSCNViewDelegate
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol ARSCNViewDelegate <SCNSceneRendererDelegate, ARSessionObserver>
+@optional
+
+/**
+ Implement this to provide a custom node for the given anchor.
+ 
+ @discussion This node will automatically be added to the scene graph.
+ If this method is not implemented, a node will be automatically created.
+ If nil is returned the anchor will be ignored.
+ @param renderer The renderer that will render the scene.
+ @param anchor The added anchor.
+ @return Node that will be mapped to the anchor or nil.
+ */
+- (nullable SCNNode *)renderer:(id <SCNSceneRenderer>)renderer nodeForAnchor:(ARAnchor *)anchor;
+
+/**
+ Called when a new node has been mapped to the given anchor.
+ 
+ @param renderer The renderer that will render the scene.
+ @param node The node that maps to the anchor.
+ @param anchor The added anchor.
+ */
+- (void)renderer:(id <SCNSceneRenderer>)renderer didAddNode:(SCNNode *)node forAnchor:(ARAnchor *)anchor;
+
+/**
+ Called when a node will be updated with data from the given anchor.
+ 
+ @param renderer The renderer that will render the scene.
+ @param node The node that will be updated.
+ @param anchor The anchor that was updated.
+ */
+- (void)renderer:(id <SCNSceneRenderer>)renderer willUpdateNode:(SCNNode *)node forAnchor:(ARAnchor *)anchor;
+
+/**
+ Called when a node has been updated with data from the given anchor.
+ 
+ @param renderer The renderer that will render the scene.
+ @param node The node that was updated.
+ @param anchor The anchor that was updated.
+ */
+- (void)renderer:(id <SCNSceneRenderer>)renderer didUpdateNode:(SCNNode *)node forAnchor:(ARAnchor *)anchor;
+
+/**
+ Called when a mapped node has been removed from the scene graph for the given anchor.
+ 
+ @param renderer The renderer that will render the scene.
+ @param node The node that was removed.
+ @param anchor The anchor that was removed.
+ */
+- (void)renderer:(id <SCNSceneRenderer>)renderer didRemoveNode:(SCNNode *)node forAnchor:(ARAnchor *)anchor;
+
+@end
+
+
+/**
+ Extended debug options for an ARSCNView
+ */
+struct ARSCNDebugOptions {} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/** Show the world origin in the scene. */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+FOUNDATION_EXTERN const SCNDebugOptions ARSCNDebugOptionShowWorldOrigin NS_SWIFT_NAME(ARSCNDebugOptions.showWorldOrigin);
+
+/** Show detected 3D feature points in the world. */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+FOUNDATION_EXTERN const SCNDebugOptions ARSCNDebugOptionShowFeaturePoints NS_SWIFT_NAME(ARSCNDebugOptions.showFeaturePoints);
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,119 @@
+//
+//  ARSKView.h
+//  ARKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <SpriteKit/SpriteKit.h>
+#import <ARKit/ARSession.h>
+#import <ARKit/ARHitTestResult.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class ARSKView;
+
+#pragma mark ARSKViewDelegate
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol ARSKViewDelegate <SKViewDelegate, ARSessionObserver>
+@optional
+
+/**
+ Implement this to provide a custom node for the given anchor.
+ 
+ @discussion This node will automatically be added to the scene graph.
+ If this method is not implemented, a node will be automatically created.
+ If nil is returned the anchor will be ignored.
+ @param view The view that will render the scene.
+ @param anchor The added anchor.
+ @return Node that will be mapped to the anchor or nil.
+ */
+- (nullable SKNode *)view:(ARSKView *)view nodeForAnchor:(ARAnchor *)anchor;
+
+/**
+ Called when a new node has been mapped to the given anchor.
+ 
+ @param view The view that will render the scene.
+ @param node The node that maps to the anchor.
+ @param anchor The added anchor.
+ */
+- (void)view:(ARSKView *)view didAddNode:(SKNode *)node forAnchor:(ARAnchor *)anchor;
+
+/**
+ Called when a node will be updated with data from the given anchor.
+ 
+ @param view The view that will render the scene.
+ @param node The node that will be updated.
+ @param anchor The anchor that was updated.
+ */
+- (void)view:(ARSKView *)view willUpdateNode:(SKNode *)node forAnchor:(ARAnchor *)anchor;
+
+/**
+ Called when a node has been updated with data from the given anchor.
+ 
+ @param view The view that will render the scene.
+ @param node The node that was updated.
+ @param anchor The anchor that was updated.
+ */
+- (void)view:(ARSKView *)view didUpdateNode:(SKNode *)node forAnchor:(ARAnchor *)anchor;
+
+/**
+ Called when a mapped node has been removed from the scene graph for the given anchor.
+ 
+ @param view The view that will render the scene.
+ @param node The node that was removed.
+ @param anchor The anchor that was removed.
+ */
+- (void)view:(ARSKView *)view didRemoveNode:(SKNode *)node forAnchor:(ARAnchor *)anchor;
+
+@end
+
+
+#pragma mark ARSKView
+
+
+/**
+ A view that integrates ARSession rendering into SpriteKit.
+ 
+ @discussion The view draws the camera background, and projects and maps anchors to nodes.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARSKView : SKView
+
+/**
+ Specifies the view's delegate.
+ */
+@property (nonatomic, weak, nullable) NSObject <ARSKViewDelegate> *delegate;
+
+/**
+ The session that the view uses to update the view.
+ */
+@property (nonatomic, strong) ARSession *session;
+
+/**
+ Searches the scene hierarchy for an anchor associated with the provided node.
+ @param node A node in the view's scene.
+ */
+- (nullable ARAnchor *)anchorForNode:(SKNode *)node;
+
+/**
+ Returns the node that has been mapped to a specific anchor.
+ @param anchor An anchor with an existing node mapping.
+ */
+- (nullable SKNode *)nodeForAnchor:(ARAnchor *)anchor;
+
+/**
+ Searches the current frame for objects corresponding to a point in the view.
+ 
+ @discussion A 2D point in the view's coordinate space can refer to any point along a line segment
+ in the 3D coordinate space. Hit-testing is the process of finding objects in the world located along this line segment.
+ @param point A point in the view's coordinate system.
+ @param types The types of results to search for.
+ @return An array of all hit-test results sorted from nearest to farthest.
+ */
+- (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2017-05-26 01:31:44.000000000 -0400
@@ -0,0 +1,193 @@
+//
+//  ARSession.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <ARKit/ARSessionConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class ARAnchor;
+@class ARCamera;
+@class ARFrame;
+@protocol ARSessionDelegate;
+
+/**
+ Set of options for running the session.
+ @discussion These options alter the behavior of calling run on a session.
+ Providing no options will result in the default behavior of resuming tracking
+ from the last known position and keeping all existing anchors.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_OPTIONS(NSUInteger, ARSessionRunOptions) {
+    /** The session will reset tracking. */
+    ARSessionRunOptionResetTracking           = (1 << 0),
+    
+    /** The session will remove existing anchors. */
+    ARSessionRunOptionRemoveExistingAnchors   = (1 << 1)
+} NS_SWIFT_NAME(ARSession.RunOptions);
+
+/**
+ The ARSession class configures and runs different Augmented Reality techniques on a device.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARSession : NSObject
+
+/**
+ A delegate for receiving ARSession updates.
+ */
+@property (nonatomic, weak) id <ARSessionDelegate> delegate;
+
+/**
+ The dispatch queue on which the delegate calls are performed.
+ @discussion If not provided or nil, delegate calls will be performed on the main queue.
+ */
+@property (nonatomic, strong, nullable) dispatch_queue_t delegateQueue;
+
+/**
+ The current frame of the session.
+ */
+@property (nonatomic, copy, nullable, readonly) ARFrame *currentFrame;
+
+/**
+ The configuration currently being used by the session.
+ */
+@property (nonatomic, copy, nullable, readonly) ARSessionConfiguration *configuration;
+
+/**
+ Runs the session with the provided configuration.
+ @discussion Calling run on a session that has already started will
+ transition immediately to using the new session configuration.
+ @param configuration The configuration to use.
+ */
+- (void)runWithConfiguration:(ARSessionConfiguration *)configuration NS_SWIFT_UNAVAILABLE("Use run(_:options:)");
+
+/**
+ Runs the session with the provided configuration and options.
+ @discussion Calling run on a session that has already started will
+ transition immediately to using the new session configuration. Options
+ can be used to alter the default behavior when transitioning configurations.
+ @param configuration The configuration to use.
+ @param options The run options to use.
+ */
+- (void)runWithConfiguration:(ARSessionConfiguration *)configuration options:(ARSessionRunOptions)options NS_SWIFT_NAME(run(_:options:));
+
+/**
+ Pauses the session.
+ @discussion Once paused, no more updates will be received from the
+ session until run is called again.
+ */
+- (void)pause;
+
+/**
+ Adds an anchor to the session.
+ @discussion The anchor will be added in the next frame update.
+ @param anchor The anchor to add.
+ */
+- (void)addAnchor:(ARAnchor *)anchor NS_SWIFT_NAME(add(anchor:));
+
+/**
+ Removes an anchor from the session.
+ @discussion The anchor will be removed from subsequent frame updates.
+ @param anchor The anchor to remove.
+ */
+- (void)removeAnchor:(ARAnchor *)anchor NS_SWIFT_NAME(remove(anchor:));
+
+@end
+
+
+#pragma mark - ARSessionObserver
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol ARSessionObserver <NSObject>
+
+@optional
+
+/**
+ This is called when a session fails.
+ 
+ @discussion On failure the session will be paused.
+ @param session The session that failed.
+ @param error The error being reported (see ARError.h).
+ */
+- (void)session:(ARSession *)session didFailWithError:(NSError *)error;
+
+/**
+ This is called when the camera's tracking state has changed.
+ 
+ @param session The session being run.
+ @param camera The camera that changed tracking states.
+ */
+- (void)session:(ARSession *)session cameraDidChangeTrackingState:(ARCamera *)camera;
+
+/**
+ This is called when a session is interrupted.
+ 
+ @discussion A session will be interrupted and no longer able to track when
+ it fails to receive required sensor data. This happens when video capture is interrupted,
+ for example when the application is sent to the background or when there are
+ multiple foreground applications (see AVCaptureSessionInterruptionReason).
+ No additional frame updates will be delivered until the interruption has ended.
+ @param session The session that was interrupted.
+ */
+- (void)sessionWasInterrupted:(ARSession *)session;
+
+/**
+ This is called when a session interruption has ended.
+ 
+ @discussion A session will continue running from the last known state once
+ the interruption has ended. If the device has moved, anchors will be misaligned.
+ To avoid this, some applications may want to reset tracking (see ARSessionRunOptions).
+ @param session The session that was interrupted.
+ */
+- (void)sessionInterruptionEnded:(ARSession *)session;
+
+@end
+
+#pragma mark - ARSessionDelegate
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol ARSessionDelegate <ARSessionObserver>
+
+@optional
+
+/**
+ This is called when a new frame has been updated.
+ 
+ @param session The session being run.
+ @param frame The frame that has been updated.
+ */
+- (void)session:(ARSession *)session didUpdateFrame:(ARFrame *)frame;
+
+/**
+ This is called when new anchors are added to the session.
+ 
+ @param session The session being run.
+ @param anchors An array of added anchors.
+ */
+- (void)session:(ARSession *)session didAddAnchors:(NSArray<ARAnchor*>*)anchors;
+
+/**
+ This is called when anchors are updated.
+ 
+ @param session The session being run.
+ @param anchors An array of updated anchors.
+ */
+- (void)session:(ARSession *)session didUpdateAnchors:(NSArray<ARAnchor*>*)anchors;
+
+/**
+ This is called when anchors are removed from the session.
+ 
+ @param session The session being run.
+ @param anchors An array of removed anchors.
+ */
+- (void)session:(ARSession *)session didRemoveAnchors:(NSArray<ARAnchor*>*)anchors;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h	2017-05-26 01:38:24.000000000 -0400
@@ -0,0 +1,89 @@
+//
+//  ARSessionConfiguration.h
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
+    /** Aligns the world with the camera's orientation. */
+    ARWorldAlignmentCamera
+} NS_SWIFT_NAME(ARSessionConfiguration.WorldAlignment);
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
+
+} NS_SWIFT_NAME(ARWorldTrackingSessionConfiguration.PlaneDetection);
+
+
+/**
+ An object to describe and configure the Augmented Reality techniques to be used in an ARSession.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARSessionConfiguration : NSObject <NSCopying>
+
+/**
+ Determines whether this device supports the ARSessionConfiguration.
+ */
+@property(class, nonatomic, readonly) BOOL isSupported;
+
+/**
+ Determines how the session's coordinate system should be aligned with the world.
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
+@end
+
+
+/**
+ A session configuration for world tracking.
+ 
+ @discussion World tracking provides 6 degrees of freedom tracking of the device.
+ By finding feature points in the scene, world tracking enables performing hit-tests against the frame.
+ Tracking can no longer be resumed once the session is paused.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARWorldTrackingSessionConfiguration : ARSessionConfiguration
+
+/**
+ Type of planes to detect in the scene.
+ @discussion If set, new planes will continue to be detected and updated over time. Detected planes will be added to the session as
+ ARPlaneAnchor objects. In the event that two planes are merged, the newer plane will be removed. Defaults to ARPlaneDetectionNone.
+ */
+@property (nonatomic, readwrite) ARPlaneDetection planeDetection;
+
+@end
+
+NS_ASSUME_NONNULL_END

```