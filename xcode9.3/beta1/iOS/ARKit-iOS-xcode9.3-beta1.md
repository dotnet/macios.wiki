#ARKit.framework
## Vincent

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2017-08-12 00:35:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2018-01-12 03:15:26.000000000 -0500
@@ -14,7 +14,7 @@
  Object representing a physical location and orientation in 3D space.
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ARAnchor : NSObject <NSCopying>
+@interface ARAnchor : NSObject <NSCopying, NSSecureCoding>
 
 /**
  Unique identifier of the anchor.
@@ -38,6 +38,7 @@
 
 @end
 
+
 /**
  A real world object or location in the scene that is being tracked.
  */
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2017-08-12 00:35:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2018-01-12 02:41:41.000000000 -0500
@@ -43,6 +43,9 @@
     
     /** Tracking is limited due to a lack of features visible to the camera. */
     ARTrackingStateReasonInsufficientFeatures,
+    
+    /** Tracking is limited due to a relocalization in progress. */
+    ARTrackingStateReasonRelocalizing API_AVAILABLE(ios(11.3)),
 } NS_REFINED_FOR_SWIFT;
 
 
@@ -100,6 +103,7 @@
 
 /**
  The projection matrix of the camera.
+ @discussion The projection matrix assumes no far clipping plane limit.
 */
 @property (nonatomic, readonly) matrix_float4x4 projectionMatrix;
 
@@ -117,6 +121,7 @@
  Creates a projection matrix for the camera given rendering parameters.
  
  @discussion The projection matrix returned provides an aspect fill for the provided viewport size and orientation.
+             If zFar is set to 0, an infinite projection matrix will be returned.
  @param orientation Viewport orientation.
  @param viewportSize Viewport size.
  @param zNear Near depth limit.
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2017-08-12 00:07:31.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2018-01-12 03:15:26.000000000 -0500
@@ -10,6 +10,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class ARReferenceImage;
+@class ARVideoFormat;
+
 /**
  Enum constants for indicating the world alignment.
  */
@@ -33,10 +36,13 @@
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_OPTIONS(NSUInteger, ARPlaneDetection) {
     /** No plane detection is run. */
-    ARPlaneDetectionNone        = 0,
+    ARPlaneDetectionNone                              = 0,
     
     /** Plane detection determines horizontal planes in the scene. */
-    ARPlaneDetectionHorizontal  = (1 << 0),
+    ARPlaneDetectionHorizontal                        = (1 << 0),
+    
+    /** Plane detection determines vertical planes in the scene. */
+    ARPlaneDetectionVertical API_AVAILABLE(ios(11.3)) = (1 << 1)
 } NS_SWIFT_NAME(ARWorldTrackingConfiguration.PlaneDetection);
 
 
@@ -49,7 +55,18 @@
 /**
  Determines whether this device supports the ARConfiguration.
  */
-@property(class, nonatomic, readonly) BOOL isSupported;
+@property (class, nonatomic, readonly) BOOL isSupported;
+
+/**
+ A list of supported video formats for this configuration and device.
+ @discussion The first element in the list is the default format for session output.
+ */
+@property (class, nonatomic, strong, readonly) NSArray<ARVideoFormat *> *supportedVideoFormats API_AVAILABLE(ios(11.3));
+
+/**
+ Video format of the session output.
+ */
+@property (nonatomic, strong, readwrite) ARVideoFormat *videoFormat API_AVAILABLE(ios(11.3));
 
 /**
  Determines how the coordinate system should be aligned with the world.
@@ -87,12 +104,24 @@
 @interface ARWorldTrackingConfiguration : ARConfiguration
 
 /**
+ Enable or disable continuous auto focus.
+ @discussion Enabled by default.
+ */
+@property (nonatomic, readwrite, getter=isAutoFocusEnabled) BOOL autoFocusEnabled API_AVAILABLE(ios(11.3));
+
+/**
  Type of planes to detect in the scene.
  @discussion If set, new planes will continue to be detected and updated over time. Detected planes will be added to the session as
  ARPlaneAnchor objects. In the event that two planes are merged, the newer plane will be removed. Defaults to ARPlaneDetectionNone.
  */
 @property (nonatomic, readwrite) ARPlaneDetection planeDetection;
 
+/**
+ Images to detect in the scene.
+ @discussion If set the session will attempt to detect the specified images. When an image is detected an ARImageAnchor will be added to the session.
+ */
+@property (nonatomic, copy, nullable, readwrite) NSSet<ARReferenceImage *> *detectionImages API_AVAILABLE(ios(11.3));
+
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
 
@@ -107,11 +136,18 @@
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface AROrientationTrackingConfiguration : ARConfiguration
 
+/**
+ Enable or disable continuous auto focus.
+ @discussion Enabled by default.
+ */
+@property (nonatomic, readwrite, getter=isAutoFocusEnabled) BOOL autoFocusEnabled API_AVAILABLE(ios(11.3));
+
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
 
 @end
 
+
 /**
  A configuration for running face tracking.
  
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h	2017-08-12 00:07:32.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h	2018-01-12 02:41:41.000000000 -0500
@@ -92,4 +92,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h	2017-08-12 00:35:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h	2018-01-12 03:15:26.000000000 -0500
@@ -17,9 +17,11 @@
 
 /**
  An object representing the geometry of a face.
+ @discussion The face geometry will have a constant number of triangles
+ and vertices, updating only the vertex positions from frame to frame.
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ARFaceGeometry : NSObject<NSCopying>
+@interface ARFaceGeometry : NSObject<NSSecureCoding, NSCopying>
 
 /**
 The number of mesh vertices of the geometry.
@@ -74,16 +76,16 @@
 @interface ARSCNFaceGeometry : SCNGeometry
 
 /**
- Creates a new face geometry using a metal device.
+ Creates a new face geometry using a Metal device.
  
- @param device A metal device.
- @return A new face geometry
+ @param device A Metal device.
+ @return A new face geometry.
  */
 + (nullable instancetype)faceGeometryWithDevice:(id<MTLDevice>)device;
 
 
 /**
- Creates a new face geometry using a metal device.
+ Creates a new face geometry using a Metal device.
  
  @discussion By default the regions between the eye lids as well as the region
  between the lips are not covered by geometry. For using the face geometry as an
@@ -93,7 +95,7 @@
  @param fillMesh Whether to fill in additional geometry into the
  gaps between the eye lids as well as into the gap between the lips.
  
- @return A new face geometry
+ @return A new face geometry.
  */
 + (nullable instancetype)faceGeometryWithDevice:(id<MTLDevice>)device
                               fillMesh:(BOOL)fillMesh;
@@ -113,4 +115,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2017-08-12 00:35:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2018-01-12 03:15:26.000000000 -0500
@@ -38,10 +38,9 @@
 
 /**
  The frame’s captured depth data.
- 
  @discussion Depth data is only provided with face tracking on frames where depth data was captured.
  */
-@property (nonatomic, strong, readonly, nullable) AVDepthData *capturedDepthData;
+@property (nonatomic, strong, nullable, readonly) AVDepthData *capturedDepthData;
 
 /**
  A timestamp identifying the depth data.
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	2017-08-12 00:35:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	2018-01-12 03:15:26.000000000 -0500
@@ -17,16 +17,22 @@
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_OPTIONS(NSUInteger, ARHitTestResultType) {
     /** Result type from intersecting the nearest feature point. */
-    ARHitTestResultTypeFeaturePoint              = (1 << 0),
+    ARHitTestResultTypeFeaturePoint                                        = (1 << 0),
     
     /** Result type from intersecting a horizontal plane estimate, determined for the current frame. */
-    ARHitTestResultTypeEstimatedHorizontalPlane  = (1 << 1),
+    ARHitTestResultTypeEstimatedHorizontalPlane                            = (1 << 1),
+    
+    /** Result type from intersecting a vertical plane estimate, determined for the current frame. */
+    ARHitTestResultTypeEstimatedVerticalPlane API_AVAILABLE(ios(11.3))     = (1 << 2),
     
     /** Result type from intersecting with an existing plane anchor. */
-    ARHitTestResultTypeExistingPlane             = (1 << 3),
+    ARHitTestResultTypeExistingPlane                                       = (1 << 3),
     
     /** Result type from intersecting with an existing plane anchor, taking into account the plane’s extent. */
-    ARHitTestResultTypeExistingPlaneUsingExtent  = (1 << 4),
+    ARHitTestResultTypeExistingPlaneUsingExtent                            = (1 << 4),
+    
+    /** Result type from intersecting with an existing plane anchor, taking into account the plane’s geometry. */
+    ARHitTestResultTypeExistingPlaneUsingGeometry API_AVAILABLE(ios(11.3)) = (1 << 5),
 } NS_SWIFT_NAME(ARHitTestResult.ResultType);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h	2018-01-12 03:15:26.000000000 -0500
@@ -0,0 +1,30 @@
+//
+//  ARReferenceImage.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <ARKit/ARAnchor.h>
+
+@class ARReferenceImage;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ An anchor representing an image in the world.
+ */
+API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARImageAnchor : ARAnchor
+
+/**
+ Reference to the detected image.
+ */
+@property (nonatomic, strong, readonly) ARReferenceImage * referenceImage;
+
+/** Unavailable */
+- (instancetype)initWithTransform:(matrix_float4x4)transform NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2017-08-12 00:35:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2018-01-12 03:15:26.000000000 -0500
@@ -18,12 +18,15 @@
 #import <ARKit/ARHitTestResult.h>
 #import <ARKit/ARLightEstimate.h>
 #import <ARKit/ARPointCloud.h>
+#import <ARKit/ARReferenceImage.h>
+#import <ARKit/ARVideoFormat.h>
 
 #import <ARKit/ARAnchor.h>
-#import <ARKit/ARPlaneAnchor.h>
-
 #import <ARKit/ARFaceAnchor.h>
 #import <ARKit/ARFaceGeometry.h>
+#import <ARKit/ARImageAnchor.h>
+#import <ARKit/ARPlaneAnchor.h>
+#import <ARKit/ARPlaneGeometry.h>
 
 #import <ARKit/ARSCNView.h>
 #import <ARKit/ARSKView.h>
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h	2017-08-12 00:35:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h	2018-01-12 03:15:26.000000000 -0500
@@ -37,6 +37,7 @@
 
 @end
 
+
 /**
  A directional light estimate representing the light intensity and direction in the scene.
  */
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	2017-08-12 00:35:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	2018-01-12 03:15:26.000000000 -0500
@@ -10,16 +10,21 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class ARPlaneGeometry;
+
 /**
  A value describing the alignment of a plane anchor.
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSInteger, ARPlaneAnchorAlignment) {
     /** A plane that is horizontal with respect to gravity. */
-    ARPlaneAnchorAlignmentHorizontal
-
+    ARPlaneAnchorAlignmentHorizontal,
+    
+    /** A plane that is vertical with respect to gravity. */
+    ARPlaneAnchorAlignmentVertical API_AVAILABLE(ios(11.3))
 } NS_SWIFT_NAME(ARPlaneAnchor.Alignment);
 
+
 /**
  An anchor representing a planar surface in the world.
  @discussion Planes are defined in the X and Z direction, where Y is the surface’s normal.
@@ -42,6 +47,11 @@
  */
 @property (nonatomic, readonly) vector_float3 extent;
 
+/**
+ Geometry of the plane in the anchor's coordinate space.
+ */
+@property (nonatomic, strong, readonly) ARPlaneGeometry *geometry API_AVAILABLE(ios(11.3));
+
 /** Unavailable */
 - (instancetype)initWithTransform:(matrix_float4x4)transform NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h	2018-01-12 03:15:26.000000000 -0500
@@ -0,0 +1,94 @@
+//
+//  ARPlaneGeometry.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <SceneKit/SCNGeometry.h>
+#import <simd/simd.h>
+
+@protocol MTLDevice;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ Object representing the geometry of a plane.
+ @discussion The plane geometry will have a growing number of triangles
+ and vertices updated from frame to frame.
+ */
+API_AVAILABLE(ios(11.3))
+@interface ARPlaneGeometry : NSObject<NSSecureCoding>
+
+/**
+ The number of mesh vertices of the geometry.
+ */
+@property (nonatomic, readonly) NSUInteger vertexCount NS_REFINED_FOR_SWIFT;
+
+/**
+ The mesh vertices of the geometry.
+ */
+@property (nonatomic, readonly) const vector_float3 *vertices NS_REFINED_FOR_SWIFT;
+
+/**
+ The number of texture coordinates of the face geometry.
+ */
+@property (nonatomic, readonly) NSUInteger textureCoordinateCount NS_REFINED_FOR_SWIFT;
+
+/**
+ The texture coordinates of the geometry.
+ */
+@property (nonatomic, readonly) const vector_float2 *textureCoordinates NS_REFINED_FOR_SWIFT;
+
+/**
+ The number of triangles of the face geometry.
+ */
+@property (nonatomic, readonly) NSUInteger triangleCount;
+
+/**
+ The triangle indices of the geometry.
+ */
+@property (nonatomic, readonly) const int16_t *triangleIndices NS_REFINED_FOR_SWIFT;
+
+/**
+ The number of boundary vertices of the geometry.
+ */
+@property (nonatomic, readonly) NSUInteger boundaryVertexCount NS_REFINED_FOR_SWIFT;
+
+/**
+ The vertices of the geometry's outermost boundary.
+ */
+@property (nonatomic, readonly) const vector_float3 *boundaryVertices NS_REFINED_FOR_SWIFT;
+
+/** Unavailable */
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+
+/**
+ A SceneKit geometry representing a plane.
+ */
+API_AVAILABLE(ios(11.3))
+@interface ARSCNPlaneGeometry : SCNGeometry
+
+/**
+ Creates a new plane geometry using a Metal device.
+ 
+ @param device A Metal device.
+ @return A new plane geometry.
+ */
++ (nullable instancetype)planeGeometryWithDevice:(id<MTLDevice>)device;
+
+/**
+ Updates the geometry with the vertices of a plane geometry.
+ 
+ @param planeGeometry A plane geometry.
+ */
+- (void)updateFromPlaneGeometry:(ARPlaneGeometry *)planeGeometry;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h	2017-08-12 00:35:17.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h	2018-01-12 03:15:26.000000000 -0500
@@ -11,7 +11,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ARPointCloud : NSObject
+@interface ARPointCloud : NSObject <NSSecureCoding>
 
 /**
  The number of points in the point cloud.
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-01-12 03:15:26.000000000 -0500
@@ -0,0 +1,64 @@
+//
+//  ARReferenceImage.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <ImageIO/CGImageProperties.h>
+#import <CoreVideo/CVPixelBuffer.h>
+
+@class CIImage;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A reference image to be detected in the scene.
+ */
+API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface ARReferenceImage : NSObject<NSCopying, NSSecureCoding>
+
+/**
+ An optional name used to identify the image.
+ */
+@property (nonatomic, copy, nullable) NSString *name;
+
+/**
+ The physical size of the image in meters.
+ */
+@property (nonatomic, readonly) CGSize physicalSize;
+
+/**
+ Creates a new reference image.
+ 
+ @param image The reference image as CGImage.
+ @param orientation The image orientation.
+ @param physicalWidth The width in meters of the physical object.
+ @return Reference image or nil on error.
+ */
+- (instancetype)initWithCGImage:(CGImageRef)image orientation:(CGImagePropertyOrientation)orientation physicalWidth:(CGFloat)physicalWidth NS_SWIFT_NAME(init(_:orientation:physicalWidth:));
+
+/**
+ Creates a new reference image.
+ 
+ @param pixelBuffer The reference image as CVPixelBuffer.
+ @param physicalWidth The width in meters of the physical object.
+ @param orientation The image orientation.
+ @return Reference image or nil on error.
+ */
+- (instancetype)initWithPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(CGImagePropertyOrientation)orientation physicalWidth:(CGFloat)physicalWidth NS_SWIFT_NAME(init(_:orientation:physicalWidth:));
+
+/**
+ Returns the set of ARReferenceImages in the specified resource group and bundle.
+
+ @param name The name of the resource group.
+ @param bundle The bundle containing the image file or asset catalog. Specify nil to search the app’s main bundle.
+ @return The set of reference images or nil on error.
+ */
++ (nullable NSSet<ARReferenceImage *> *)referenceImagesInGroupNamed:(NSString *)name bundle:(nullable NSBundle *)bundle;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2017-08-12 00:07:32.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2018-01-12 03:15:26.000000000 -0500
@@ -96,6 +96,14 @@
  */
 - (void)removeAnchor:(ARAnchor *)anchor NS_SWIFT_NAME(remove(anchor:));
 
+/**
+ Sets the world origin of the session to be at the position and orientation
+ specified by the provided transform.
+ @param relativeTransform The rotation, translation and scale from the current world origin
+ to the desired world origin.
+ */
+- (void)setWorldOrigin:(matrix_float4x4)relativeTransform NS_SWIFT_NAME(setWorldOrigin(relativeTransform:)) API_AVAILABLE(ios(11.3));
+
 @end
 
 
@@ -141,12 +149,28 @@
  
  @discussion A session will continue running from the last known state once
  the interruption has ended. If the device has moved, anchors will be misaligned.
- To avoid this, some applications may want to reset tracking (see ARSessionRunOptions).
+ To avoid this, some applications may want to reset tracking (see ARSessionRunOptions)
+ or attempt to relocalize (see `-[ARSessionObserver sessionShouldAttemptRelocalization:]`).
  @param session The session that was interrupted.
  */
 - (void)sessionInterruptionEnded:(ARSession *)session;
 
 /**
+ This is called after a session resumes from a pause or interruption to determine
+ whether or not the session should attempt to relocalize.
+ 
+ @discussion To avoid misaligned anchors, apps may wish to attempt a relocalization after
+ a session pause or interruption. If YES is returned: the session will begin relocalizing
+ and tracking state will switch to limited with reason relocalizing. If successful, the
+ session's tracking state will return to normal. Because relocalization depends on
+ the user's location, it can run indefinitely. Apps that wish to give up on relocalization
+ may call run with `ARSessionRunOptionResetTracking` at any time.
+ @param session The session to relocalize.
+ @return Return YES to begin relocalizing.
+ */
+- (BOOL)sessionShouldAttemptRelocalization:(ARSession *)session API_AVAILABLE(ios(11.3));
+
+/**
  This is called when the session outputs a new audio sample buffer.
  
  @param session The session being run.
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARVideoFormat.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARVideoFormat.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARVideoFormat.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARVideoFormat.h	2018-01-12 03:15:26.000000000 -0500
@@ -0,0 +1,34 @@
+//
+//  ARVideoFormat.h
+//  ARKit
+//
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Availability.h>
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.3))
+NS_SWIFT_NAME(ARConfiguration.VideoFormat)
+@interface ARVideoFormat : NSObject <NSCopying>
+
+/**
+ Image resolution.
+ */
+@property (nonatomic, readonly) CGSize imageResolution;
+
+/**
+ Frame rate.
+ */
+@property (nonatomic, readonly) NSInteger framesPerSecond;
+
+/** Unavailable */
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END

```