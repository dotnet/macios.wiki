#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/4209

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2018-05-31 01:40:18.000000000 -0700
@@ -13,7 +13,7 @@
 /**
  Object representing a physical location and orientation in 3D space.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARAnchor : NSObject <NSCopying, NSSecureCoding>
 
 /**
@@ -22,15 +22,28 @@
 @property (nonatomic, readonly) NSUUID *identifier;
 
 /**
+ An optional name used to associate with the anchor.
+ */
+@property (nonatomic, nullable, readonly) NSString *name API_AVAILABLE(ios(12.0));
+
+/**
  The transformation matrix that defines the anchor’s rotation, translation and scale in world coordinates.
  */
-@property (nonatomic, readonly) matrix_float4x4 transform;
+@property (nonatomic, readonly) simd_float4x4 transform;
 
 /**
  Initializes a new anchor object.
  @param transform The transformation matrix that defines the anchor’s rotation, translation and scale in world coordinates.
  */
-- (instancetype)initWithTransform:(matrix_float4x4)transform;
+- (instancetype)initWithTransform:(simd_float4x4)transform;
+
+/**
+ Initializes a new anchor object with the provided identifier and name.
+ @param name A name to associate with the anchor.
+ @param transform The transformation matrix that defines the anchor’s rotation, translation and scale in world coordinates.
+ */
+- (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform API_AVAILABLE(ios(12.0));
+
 
 /** Unavailable */
 - (instancetype)init NS_UNAVAILABLE;
@@ -42,7 +55,7 @@
 /**
  A real world object or location in the scene that is being tracked.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @protocol ARTrackable <NSObject>
 
 /**
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2018-04-27 20:28:37.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2018-05-31 01:40:54.000000000 -0700
@@ -15,7 +15,7 @@
 /**
  A value describing the camera’s tracking state.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 typedef NS_ENUM(NSInteger, ARTrackingState) {
     /** Tracking is not available. */
     ARTrackingStateNotAvailable,
@@ -30,7 +30,7 @@
 /**
  A reason describing why the camera’s tracking state is limited.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 typedef NS_ENUM(NSInteger, ARTrackingStateReason) {
     /** Tracking is not limited. */
     ARTrackingStateReasonNone,
@@ -52,13 +52,13 @@
 /**
  A model representing the camera and its parameters.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARCamera : NSObject <NSCopying>
 
 /**
  The transformation matrix that defines the camera’s rotation and translation in world coordinates.
  */
-@property (nonatomic, readonly) matrix_float4x4 transform;
+@property (nonatomic, readonly) simd_float4x4 transform;
 
 /**
  The camera’s orientation defined as Euler angles.
@@ -67,12 +67,12 @@
                1. Pitch (the x component) is the rotation about the node’s x-axis (in radians)
                2. Yaw   (the y component) is the rotation about the node’s y-axis (in radians)
                3. Roll  (the z component) is the rotation about the node’s z-axis (in radians)
-            ARKit applies these rotations in the reverse order of the components:
+            ARKit applies these rotations in the following order:
                1. first roll
-               2. then yaw
-               3. then pitch
+               2. then pitch
+               3. then yaw
  */
-@property (nonatomic, readonly) vector_float3 eulerAngles;
+@property (nonatomic, readonly) simd_float3 eulerAngles;
 
 /**
  The tracking state of the camera.
@@ -94,7 +94,7 @@
  px and py are the coordinates of the principal point in pixels.
  The origin is at the center of the upper-left pixel.
  */
-@property (nonatomic, readonly) matrix_float3x3 intrinsics;
+@property (nonatomic, readonly) simd_float3x3 intrinsics;
 
 /**
  The camera image resolution in pixels.
@@ -105,7 +105,19 @@
  The projection matrix of the camera.
  @discussion The projection matrix assumes no far clipping plane limit.
 */
-@property (nonatomic, readonly) matrix_float4x4 projectionMatrix;
+@property (nonatomic, readonly) simd_float4x4 projectionMatrix;
+
+/**
+ Creates a projection matrix for the camera given rendering parameters.
+ 
+ @discussion The projection matrix returned provides an aspect fill for the provided viewport size and orientation.
+ If zFar is set to 0, an infinite projection matrix will be returned.
+ @param orientation Viewport orientation.
+ @param viewportSize Viewport size.
+ @param zNear Near depth limit.
+ @param zFar Far depth limit.
+ */
+- (simd_float4x4)projectionMatrixForOrientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize zNear:(CGFloat)zNear zFar:(CGFloat)zFar;
 
 /**
  Project a 3D point in world coordinate system into 2D viewport space.
@@ -115,19 +127,20 @@
  @param viewportSize Viewport (or image) size.
  @return 2D point in viewport coordinate system with origin at top-left.
  */
-- (CGPoint)projectPoint:(vector_float3)point orientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize;
+- (CGPoint)projectPoint:(simd_float3)point orientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize;
 
 /**
- Creates a projection matrix for the camera given rendering parameters.
+ Unproject a 2D point from the viewport onto a plane in 3D world coordinates.
  
- @discussion The projection matrix returned provides an aspect fill for the provided viewport size and orientation.
-             If zFar is set to 0, an infinite projection matrix will be returned.
- @param orientation Viewport orientation.
- @param viewportSize Viewport size.
- @param zNear Near depth limit.
- @param zFar Far depth limit.
+ @discussion A 2D point in the viewport coordinate space can refer to any point along a line segment
+ in the 3D coordinate space. Unprojecting calculates the 3D position of the point along this line segment that intersects the provided plane.
+ @param point A point in the viewport coordinate system with origin at top-left.
+ @param planeTransform The transform used to define the coordinate system of the plane.
+ The coordinate system’s positive Y axis is assumed to be the normal of the plane.
+ @return 3D position in world coordinates or a NAN values if unprojection is not possible.
  */
-- (matrix_float4x4)projectionMatrixForOrientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize zNear:(CGFloat)zNear zFar:(CGFloat)zFar;
+- (simd_float3)unprojectPoint:(CGPoint)point ontoPlaneWithTransform:(simd_float4x4)planeTransform orientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize
+API_AVAILABLE(ios(12.0)) NS_REFINED_FOR_SWIFT;
 
 /**
  Creates a view matrix for the camera given an interface orientation.
@@ -135,7 +148,7 @@
  @discussion The view matrix can be used to transform geometry into camera space for a given orientation
  @param orientation The interface orientation that will be used to render the camera’s view.
  */
-- (matrix_float4x4)viewMatrixForOrientation:(UIInterfaceOrientation)orientation;
+- (simd_float4x4)viewMatrixForOrientation:(UIInterfaceOrientation)orientation;
 
 /** Unavailable */
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2018-05-31 01:40:54.000000000 -0700
@@ -12,11 +12,15 @@
 
 @class ARReferenceImage;
 @class ARVideoFormat;
+@class ARWorldMap;
+#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
+@class ARReferenceObject;
+#endif
 
 /**
  Enum constants for indicating the world alignment.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 typedef NS_ENUM(NSInteger, ARWorldAlignment) {
     /** Aligns the world with gravity that is defined by vector (0, -1, 0). */
     ARWorldAlignmentGravity,
@@ -31,9 +35,26 @@
 
 
 /**
+ Enum constants for indicating the mode of environment texturing to run.
+ */
+API_AVAILABLE(ios(12.0))
+typedef NS_ENUM(NSInteger, AREnvironmentTexturing) {
+    /** No texture information is gathered. */
+    AREnvironmentTexturingNone,
+    
+    /** Texture information is gathered for the environment.
+     Environment textures will be generated for AREnvironmentProbes added to the session. */
+    AREnvironmentTexturingManual,
+    
+    /** Texture information is gathered for the environment and probes automatically placed in the scene. */
+    AREnvironmentTexturingAutomatic
+} NS_SWIFT_NAME(ARWorldTrackingConfiguration.EnvironmentTexturing);
+
+
+/**
  Option set indicating the type of planes to detect.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 typedef NS_OPTIONS(NSUInteger, ARPlaneDetection) {
     /** No plane detection is run. */
     ARPlaneDetectionNone                              = 0,
@@ -49,7 +70,7 @@
 /**
  An object to describe and configure the Augmented Reality techniques to be used in an ARSession.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARConfiguration : NSObject <NSCopying>
 
 /**
@@ -61,30 +82,30 @@
  A list of supported video formats for this configuration and device.
  @discussion The first element in the list is the default format for session output.
  */
-@property (class, nonatomic, strong, readonly) NSArray<ARVideoFormat *> *supportedVideoFormats API_AVAILABLE(ios(11.3));
+@property (class, nonatomic, readonly) NSArray<ARVideoFormat *> *supportedVideoFormats API_AVAILABLE(ios(11.3));
 
 /**
  Video format of the session output.
  */
-@property (nonatomic, strong, readwrite) ARVideoFormat *videoFormat API_AVAILABLE(ios(11.3));
+@property (nonatomic, strong) ARVideoFormat *videoFormat API_AVAILABLE(ios(11.3));
 
 /**
  Determines how the coordinate system should be aligned with the world.
  @discussion The default is ARWorldAlignmentGravity.
  */
-@property (nonatomic, readwrite) ARWorldAlignment worldAlignment;
+@property (nonatomic, assign) ARWorldAlignment worldAlignment;
 
 /**
  Enable or disable light estimation.
  @discussion Enabled by default.
  */
-@property (nonatomic, readwrite, getter=isLightEstimationEnabled) BOOL lightEstimationEnabled;
+@property (nonatomic, assign, getter=isLightEstimationEnabled) BOOL lightEstimationEnabled;
 
 /**
  Determines whether to capture and provide audio data.
  @discussion Disabled by default.
  */
-@property (nonatomic, readwrite) BOOL providesAudioData;
+@property (nonatomic, assign) BOOL providesAudioData;
 
 /** Unavailable */
 - (instancetype)init NS_UNAVAILABLE;
@@ -100,47 +121,84 @@
  By finding feature points in the scene, world tracking enables performing hit-tests against the frame.
  Tracking can no longer be resumed once the session is paused.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARWorldTrackingConfiguration : ARConfiguration
 
 /**
  Enable or disable continuous auto focus.
  @discussion Enabled by default.
  */
-@property (nonatomic, readwrite, getter=isAutoFocusEnabled) BOOL autoFocusEnabled API_AVAILABLE(ios(11.3));
+@property (nonatomic, assign, getter=isAutoFocusEnabled) BOOL autoFocusEnabled API_AVAILABLE(ios(11.3));
+
+/**
+ The mode of environment texturing to run.
+ @discussion If set, texture information will be accumulated and updated. Adding an AREnvironmentProbeAnchor to the session
+ will get the current environment texture available from that probe's perspective which can be used for lighting
+ virtual objects in the scene. Defaults to AREnvironmentTexturingNone.
+ */
+@property (nonatomic, assign) AREnvironmentTexturing environmentTexturing API_AVAILABLE(ios(12.0));
 
 /**
  Type of planes to detect in the scene.
  @discussion If set, new planes will continue to be detected and updated over time. Detected planes will be added to the session as
  ARPlaneAnchor objects. In the event that two planes are merged, the newer plane will be removed. Defaults to ARPlaneDetectionNone.
  */
-@property (nonatomic, readwrite) ARPlaneDetection planeDetection;
+@property (nonatomic, assign) ARPlaneDetection planeDetection;
+
+/**
+ The initial map of the physical space that world tracking will localize to and track.
+ @discussion If set, the session will attempt to localize to the provided map with
+ a limited tracking state until localization is successful or run is called again
+ with a different (or no) initial map specified. Once localized, the map will be extended
+ and can again be saved using the `getCurrentWorldMap` method on the session.
+ */
+@property (nonatomic, strong, nullable) ARWorldMap *initialWorldMap API_AVAILABLE(ios(12.0));
 
 /**
  Images to detect in the scene.
  @discussion If set the session will attempt to detect the specified images. When an image is detected an ARImageAnchor will be added to the session.
  */
-@property (nonatomic, copy, nullable, readwrite) NSSet<ARReferenceImage *> *detectionImages API_AVAILABLE(ios(11.3));
+@property (nonatomic, copy, null_resettable) NSSet<ARReferenceImage *> *detectionImages API_AVAILABLE(ios(11.3));
+
+/**
+ Maximum number of images to track simultaneously.
+ @discussion Setting the maximum number of tracked images will limit the number of images that can be tracked in a given frame.
+ If more than the maximum is visible, only the images already being tracked will continue to track until tracking is lost or another image is removed.
+ Images will continue to be detected regardless of images tracked. Default value is zero.
+ */
+@property (nonatomic, assign) NSInteger maximumNumberOfTrackedImages API_AVAILABLE(ios(12.0));
+
+#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
+/**
+ Determines whether this device supports object detection.
+ */
+@property (class, nonatomic, readonly, getter=isObjectDetectionSupported) BOOL objectDetectionSupported API_AVAILABLE(ios(12.0));
+
+/**
+ Objects to detect in the scene.
+ @discussion If set the session will attempt to detect the specified objects. When an object is detected an ARObjectAnchor will be added to the session.
+ */
+@property (nonatomic, copy) NSSet<ARReferenceObject *> *detectionObjects API_AVAILABLE(ios(12.0));
 
+#endif
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
 
 @end
 
-
 /**
  A configuration for running orientation tracking.
  
  @discussion Orientation tracking provides 3 degrees of freedom tracking of the device.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface AROrientationTrackingConfiguration : ARConfiguration
 
 /**
  Enable or disable continuous auto focus.
  @discussion Enabled by default.
  */
-@property (nonatomic, readwrite, getter=isAutoFocusEnabled) BOOL autoFocusEnabled API_AVAILABLE(ios(11.3));
+@property (nonatomic, assign, getter=isAutoFocusEnabled) BOOL autoFocusEnabled API_AVAILABLE(ios(11.3));
 
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
@@ -155,7 +213,7 @@
  A detected face will be added to the session as an ARFaceAnchor object which contains information about head pose, mesh, eye pose, and blend shape
  coefficients. If light estimation is enabled the detected face will be treated as a light probe and used to estimate the direction of incoming light.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARFaceTrackingConfiguration : ARConfiguration
 
 - (instancetype)init;
@@ -163,4 +221,67 @@
 
 @end
 
+
+/**
+ A configuration for running image tracking.
+ 
+ @discussion Image tracking provides 6 degrees of freedom tracking of known images. Four images may be tracked simultaneously.
+ */
+API_AVAILABLE(ios(12.0))
+@interface ARImageTrackingConfiguration : ARConfiguration
+
+/**
+ Enable or disable continuous auto focus.
+ @discussion Enabled by default.
+ */
+@property (nonatomic, assign, getter=isAutoFocusEnabled) BOOL autoFocusEnabled;
+
+/**
+ Images to track in the scene.
+ */
+@property (nonatomic, copy) NSSet<ARReferenceImage *> *trackingImages;
+
+/**
+ Maximum number of images to track simultaneously.
+ @discussion Setting the maximum number of tracked images will limit the number of images that can be tracked in a given frame.
+ If more than the maximum is visible, only the images already being tracked will continue to track until tracking is lost or another image is removed.
+ Default value is one.
+ */
+@property (nonatomic, assign) NSInteger maximumNumberOfTrackedImages;
+
+- (instancetype)init;
++ (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
+
+@end
+
+#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
+/**
+ A configuration for scanning objects.
+ 
+ @discussion The object scanning configuration runs world tracking, capturing additional detail in order to create reference objects.
+ Running object scanning will consume additional power in order to provide more detailed features.
+ The createReferenceObject method can be called on the session to capture a scan of an object in the world.
+ */
+API_AVAILABLE(ios(12.0))
+@interface ARObjectScanningConfiguration : ARConfiguration
+
+/**
+ Enable or disable continuous auto focus.
+ @discussion Enabled by default.
+ */
+@property (nonatomic, assign, getter=isAutoFocusEnabled) BOOL autoFocusEnabled;
+
+/**
+ Type of planes to detect in the scene.
+ @discussion If set, new planes will continue to be detected and updated over time. Detected planes will be added to the session as
+ ARPlaneAnchor objects. In the event that two planes are merged, the newer plane will be removed. Defaults to ARPlaneDetectionNone.
+ */
+@property (nonatomic, assign) ARPlaneDetection planeDetection;
+
+- (instancetype)init;
++ (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
+
+@end
+
+#endif
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/AREnvironmentProbeAnchor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/AREnvironmentProbeAnchor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/AREnvironmentProbeAnchor.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/AREnvironmentProbeAnchor.h	2018-05-31 01:40:18.000000000 -0700
@@ -0,0 +1,52 @@
+//
+//  AREnvironmentProbeAnchor.h
+//  ARKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <ARKit/ARAnchor.h>
+
+@protocol MTLTexture;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ An object representing an environment probe in the world.
+ @discussion Environment probes are used to light virtual geometry by producing environment
+ textures from the probe's location in the world.
+ */
+API_AVAILABLE(ios(12.0))
+@interface AREnvironmentProbeAnchor : ARAnchor
+
+/**
+ The environment texture of the probe.
+ @discussion The texture is provided as a cube using MTLTextureTypeCube.
+ */
+@property (nonatomic, strong, nullable, readonly) id<MTLTexture> environmentTexture;
+
+/**
+ The extent of the probe in the anchor's coordinate space.
+ @discussion This is the size of the box that is assumed when projecting the environment texture for parallax correction.
+ The extent defaults to infinity for probes that do not need parallax correction.
+ */
+@property (nonatomic, readonly) simd_float3 extent;
+
+/**
+ Initializes a new environment probe anchor with the provided transform and extent.
+ @param transform The transformation matrix that defines the anchor’s rotation, translation and scale in world coordinates.
+ @param extent The extent of the probe in the anchor's coordinate space.
+ */
+- (instancetype)initWithTransform:(simd_float4x4)transform extent:(simd_float3)extent;
+
+/**
+ Initializes a new environment probe anchor with the provided name, transform, and extent.
+ @param name A name to associate with the anchor.
+ @param transform The transformation matrix that defines the anchor’s rotation, translation and scale in world coordinates.
+ @param extent The extent of the probe in the anchor's coordinate space.
+ */
+- (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform extent:(simd_float3)extent;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2018-05-31 01:40:18.000000000 -0700
@@ -9,28 +9,46 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 FOUNDATION_EXTERN NSString *const ARErrorDomain;
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 typedef NS_ERROR_ENUM(ARErrorDomain, ARErrorCode) {
     /** Unsupported configuration. */
-    ARErrorCodeUnsupportedConfiguration   = 100,
+    ARErrorCodeUnsupportedConfiguration                               = 100,
     
     /** A sensor required to run the session is not available. */
-    ARErrorCodeSensorUnavailable          = 101,
+    ARErrorCodeSensorUnavailable                                      = 101,
     
     /** A sensor failed to provide the required input. */
-    ARErrorCodeSensorFailed               = 102,
+    ARErrorCodeSensorFailed                                           = 102,
     
     /** App does not have permission to use the camera. The user may change this in settings. */
-    ARErrorCodeCameraUnauthorized         = 103,
+    ARErrorCodeCameraUnauthorized                                     = 103,
+    
+    /** App does not have permission to use the microphone. The user may change this in settings. */
+    ARErrorCodeMicrophoneUnauthorized                                 = 104,
     
     /** World tracking has encountered a fatal error. */
-    ARErrorCodeWorldTrackingFailed        = 200,
+    ARErrorCodeWorldTrackingFailed                                    = 200,
     
     /** Invalid reference image */
-    ARErrorCodeInvalidReferenceImage        API_AVAILABLE(ios(11.3)) = 300,
+    ARErrorCodeInvalidReferenceImage         API_AVAILABLE(ios(11.3)) = 300,
+
+    /** Invalid reference object. */
+    ARErrorCodeInvalidReferenceObject        API_AVAILABLE(ios(12.0)) = 301,
+    
+    /** Invalid world map. */
+    ARErrorCodeInvalidWorldMap               API_AVAILABLE(ios(12.0)) = 302,
+    
+    /** Invalid configuration. */
+    ARErrorCodeInvalidConfiguration          API_AVAILABLE(ios(12.0)) = 303,
+    
+    /** Insufficient features. */
+    ARErrorCodeInsufficientFeatures          API_AVAILABLE(ios(12.0)) = 400,
+    
+    /** Unable to read or write to file. */
+    ARErrorCodeFileIOFailed                  API_AVAILABLE(ios(12.0)) = 500,
 };
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h	2018-05-31 01:40:54.000000000 -0700
@@ -14,65 +14,66 @@
  Blend shape locations of a face geometry.
  @discussion Each location defines an area of the face that can be displaced with a provided coefficient.
  */
-typedef NSString *ARBlendShapeLocation NS_STRING_ENUM NS_SWIFT_NAME(ARFaceAnchor.BlendShapeLocation) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowDownLeft           API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowDownRight          API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowInnerUp            API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowOuterUpLeft        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowOuterUpRight       API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationCheekPuff              API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationCheekSquintLeft        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationCheekSquintRight       API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeBlinkLeft           API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeBlinkRight          API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookDownLeft        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookDownRight       API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookInLeft          API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookInRight         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookOutLeft         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookOutRight        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookUpLeft          API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookUpRight         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeSquintLeft          API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeSquintRight         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeWideLeft            API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeWideRight           API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationJawForward             API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationJawLeft                API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationJawOpen                API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationJawRight               API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthClose             API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthDimpleLeft        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthDimpleRight       API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthFrownLeft         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthFrownRight        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthFunnel            API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthLeft              API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthLowerDownLeft     API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthLowerDownRight    API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthPressLeft         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthPressRight        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthPucker            API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthRight             API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthRollLower         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthRollUpper         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthShrugLower        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthShrugUpper        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthSmileLeft         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthSmileRight        API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthStretchLeft       API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthStretchRight      API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthUpperUpLeft       API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthUpperUpRight      API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationNoseSneerLeft          API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationNoseSneerRight         API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+typedef NSString *ARBlendShapeLocation NS_STRING_ENUM NS_SWIFT_NAME(ARFaceAnchor.BlendShapeLocation) API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowDownLeft           API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowDownRight          API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowInnerUp            API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowOuterUpLeft        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowOuterUpRight       API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationCheekPuff              API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationCheekSquintLeft        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationCheekSquintRight       API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeBlinkLeft           API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeBlinkRight          API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookDownLeft        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookDownRight       API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookInLeft          API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookInRight         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookOutLeft         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookOutRight        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookUpLeft          API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeLookUpRight         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeSquintLeft          API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeSquintRight         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeWideLeft            API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationEyeWideRight           API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationJawForward             API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationJawLeft                API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationJawOpen                API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationJawRight               API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthClose             API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthDimpleLeft        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthDimpleRight       API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthFrownLeft         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthFrownRight        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthFunnel            API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthLeft              API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthLowerDownLeft     API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthLowerDownRight    API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthPressLeft         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthPressRight        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthPucker            API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthRight             API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthRollLower         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthRollUpper         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthShrugLower        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthShrugUpper        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthSmileLeft         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthSmileRight        API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthStretchLeft       API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthStretchRight      API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthUpperUpLeft       API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationMouthUpperUpRight      API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationNoseSneerLeft          API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationNoseSneerRight         API_AVAILABLE(ios(11.0));
+FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationTongueOut              API_AVAILABLE(ios(12.0));
 
 @class ARFaceGeometry;
 
 /**
  An anchor representing a face and its geometry.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARFaceAnchor : ARAnchor <ARTrackable>
 
 /**
@@ -81,13 +82,29 @@
 @property (nonatomic, readonly) ARFaceGeometry *geometry;
 
 /**
+ The left eye’s rotation and translation relative to the anchor’s origin.
+ */
+@property (nonatomic, readonly) simd_float4x4 leftEyeTransform API_AVAILABLE(ios(12.0));
+
+/**
+ The right eye’s rotation and translation relative to the anchor’s origin.
+ */
+@property (nonatomic, readonly) simd_float4x4 rightEyeTransform API_AVAILABLE(ios(12.0));
+
+/**
+ Look-at point relative to the anchor’s origin.
+ */
+@property (nonatomic, readonly) simd_float3 lookAtPoint API_AVAILABLE(ios(12.0));
+
+/**
  A dictionary of blend shape coefficients for each blend shape location.
  @discussion Blend shapes coefficients define the amount of displacement of a neutral shape at a specific location on the face.
  */
 @property (nonatomic, readonly) NSDictionary<ARBlendShapeLocation, NSNumber*> *blendShapes;
 
 /** Unavailable */
-- (instancetype)initWithTransform:(matrix_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform NS_UNAVAILABLE;
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h	2018-05-31 01:40:18.000000000 -0700
@@ -20,7 +20,7 @@
  @discussion The face geometry will have a constant number of triangles
  and vertices, updating only the vertex positions from frame to frame.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARFaceGeometry : NSObject<NSSecureCoding, NSCopying>
 
 /**
@@ -31,7 +31,7 @@
 /**
  The mesh vertices of the geometry.
  */
-@property (nonatomic, readonly) const vector_float3 *vertices NS_REFINED_FOR_SWIFT;
+@property (nonatomic, readonly) const simd_float3 *vertices NS_REFINED_FOR_SWIFT;
 
 /**
  The number of texture coordinates of the face geometry.
@@ -41,7 +41,7 @@
 /**
  The texture coordinates of the geometry.
  */
-@property (nonatomic, readonly) const vector_float2 *textureCoordinates NS_REFINED_FOR_SWIFT;
+@property (nonatomic, readonly) const simd_float2 *textureCoordinates NS_REFINED_FOR_SWIFT;
 
 /**
  The number of triangles of the face geometry.
@@ -72,7 +72,7 @@
 /**
  A SceneKit geometry representing a face.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARSCNFaceGeometry : SCNGeometry
 
 /**
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2018-05-31 01:40:18.000000000 -0700
@@ -20,10 +20,31 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
+ A value describing the world mapping status for the area visible in a given frame.
+ */
+API_AVAILABLE(ios(12.0))
+typedef NS_ENUM(NSInteger, ARWorldMappingStatus) {
+    /** World mapping is not available. */
+    ARWorldMappingStatusNotAvailable,
+    
+    /** World mapping is available but has limited features.
+     For the device's current position, the session’s world map is not recommended for relocalization. */
+    ARWorldMappingStatusLimited,
+    
+    /** World mapping is actively extending the map with the user's motion.
+     The world map will be relocalizable for previously visited areas but is still being updated for the current space. */
+    ARWorldMappingStatusExtending,
+    
+    /** World mapping has adequately mapped the visible area.
+     The map can be used to relocalize for the device's current position. */
+    ARWorldMappingStatusMapped
+} NS_SWIFT_NAME(ARFrame.WorldMappingStatus);
+
+/**
  An object encapsulating the state of everything being tracked for a given moment in time.
  @discussion The model provides a snapshot of all data needed to render a given frame.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARFrame : NSObject <NSCopying>
 
 /**
@@ -71,6 +92,13 @@
 @property (nonatomic, strong, nullable, readonly) ARPointCloud *rawFeaturePoints;
 
 /**
+ The status of world mapping for the area visible to the frame.
+ @discussion This can be used to identify the state of the world map for the visible area and if additional scanning
+ should be done before saving a world map.
+ */
+@property (nonatomic, readonly) ARWorldMappingStatus worldMappingStatus API_AVAILABLE(ios(12.0));
+
+/**
  Searches the frame for objects corresponding to a point in the captured image.
  
  @discussion A 2D point in the captured image’s coordinate space can refer to any point along a line segment
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	2018-05-31 01:40:18.000000000 -0700
@@ -14,7 +14,7 @@
 /**
  Option set of hit-test result types.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 typedef NS_OPTIONS(NSUInteger, ARHitTestResultType) {
     /** Result type from intersecting the nearest feature point. */
     ARHitTestResultTypeFeaturePoint                                        = (1 << 0),
@@ -40,7 +40,7 @@
 /**
  A result of an intersection found during a hit-test.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARHitTestResult : NSObject
 
 /**
@@ -57,13 +57,13 @@
  The transformation matrix that defines the intersection’s rotation, translation and scale
  relative to the anchor or nearest feature point.
  */
-@property (nonatomic, readonly) matrix_float4x4 localTransform;
+@property (nonatomic, readonly) simd_float4x4 localTransform;
 
 /**
  The transformation matrix that defines the intersection’s rotation, translation and scale
  relative to the world.
  */
-@property (nonatomic, readonly) matrix_float4x4 worldTransform;
+@property (nonatomic, readonly) simd_float4x4 worldTransform;
 
 /**
  The anchor that the hit-test intersected.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h	2018-05-31 01:40:18.000000000 -0700
@@ -14,8 +14,8 @@
 /**
  An anchor representing an image in the world.
  */
-API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ARImageAnchor : ARAnchor
+API_AVAILABLE(ios(11.3))
+@interface ARImageAnchor : ARAnchor <ARTrackable>
 
 /**
  Reference to the detected image.
@@ -23,7 +23,8 @@
 @property (nonatomic, strong, readonly) ARReferenceImage *referenceImage;
 
 /** Unavailable */
-- (instancetype)initWithTransform:(matrix_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform NS_UNAVAILABLE;
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2018-05-31 01:40:18.000000000 -0700
@@ -19,14 +19,22 @@
 #import <ARKit/ARLightEstimate.h>
 #import <ARKit/ARPointCloud.h>
 #import <ARKit/ARReferenceImage.h>
+#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
+#import <ARKit/ARReferenceObject.h>
+#endif
 #import <ARKit/ARVideoFormat.h>
+#import <ARKit/ARWorldMap.h>
 
 #import <ARKit/ARAnchor.h>
+#import <ARKit/AREnvironmentProbeAnchor.h>
 #import <ARKit/ARFaceAnchor.h>
 #import <ARKit/ARFaceGeometry.h>
 #import <ARKit/ARImageAnchor.h>
 #import <ARKit/ARPlaneAnchor.h>
 #import <ARKit/ARPlaneGeometry.h>
+#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
+#import <ARKit/ARObjectAnchor.h>
+#endif
 
 #import <ARKit/ARSCNView.h>
 #import <ARKit/ARSKView.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h	2018-05-31 01:40:18.000000000 -0700
@@ -14,7 +14,7 @@
 /**
  A light estimate representing the light in the scene.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARLightEstimate : NSObject
 
 /**
@@ -41,7 +41,7 @@
 /**
  A directional light estimate representing the light intensity and direction in the scene.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARDirectionalLightEstimate : ARLightEstimate
 
 /**
@@ -55,7 +55,7 @@
 /**
  The primary direction of light.
  */
-@property (nonatomic, readonly) vector_float3 primaryLightDirection;
+@property (nonatomic, readonly) simd_float3 primaryLightDirection;
 
 /**
  The intensity of light in the primary direction.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h	2018-05-31 01:40:18.000000000 -0700
@@ -0,0 +1,34 @@
+#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
+//
+//  ARObjectAnchor.h
+//  ARKit
+//
+//  Copyright © 2017-2018 Apple Inc. All rights reserved.
+//
+
+#import <ARKit/ARAnchor.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class ARReferenceObject;
+
+/**
+ An anchor representing an object in the world.
+ */
+API_AVAILABLE(ios(12.0))
+@interface ARObjectAnchor : ARAnchor
+
+/**
+ Reference to the detected object.
+ */
+@property (nonatomic, strong, readonly) ARReferenceObject *referenceObject;
+
+/** Unavailable */
+- (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	2018-05-31 01:40:18.000000000 -0700
@@ -15,7 +15,7 @@
 /**
  A value describing the alignment of a plane anchor.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 typedef NS_ENUM(NSInteger, ARPlaneAnchorAlignment) {
     /** A plane that is horizontal with respect to gravity. */
     ARPlaneAnchorAlignmentHorizontal,
@@ -24,12 +24,11 @@
     ARPlaneAnchorAlignmentVertical API_AVAILABLE(ios(11.3))
 } NS_SWIFT_NAME(ARPlaneAnchor.Alignment);
 
-
 /**
  An anchor representing a planar surface in the world.
  @discussion Planes are defined in the X and Z direction, where Y is the surface’s normal.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARPlaneAnchor : ARAnchor
 
 /**
@@ -40,12 +39,12 @@
 /**
  The center of the plane in the anchor’s coordinate space.
  */
-@property (nonatomic, readonly) vector_float3 center;
+@property (nonatomic, readonly) simd_float3 center;
 
 /**
  The extent of the plane in the anchor’s coordinate space.
  */
-@property (nonatomic, readonly) vector_float3 extent;
+@property (nonatomic, readonly) simd_float3 extent;
 
 /**
  Geometry of the plane in the anchor's coordinate space.
@@ -53,7 +52,8 @@
 @property (nonatomic, strong, readonly) ARPlaneGeometry *geometry API_AVAILABLE(ios(11.3));
 
 /** Unavailable */
-- (instancetype)initWithTransform:(matrix_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform NS_UNAVAILABLE;
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h	2018-05-31 01:40:18.000000000 -0700
@@ -29,7 +29,7 @@
 /**
  The mesh vertices of the geometry.
  */
-@property (nonatomic, readonly) const vector_float3 *vertices NS_REFINED_FOR_SWIFT;
+@property (nonatomic, readonly) const simd_float3 *vertices NS_REFINED_FOR_SWIFT;
 
 /**
  The number of texture coordinates of the geometry.
@@ -39,7 +39,7 @@
 /**
  The texture coordinates of the geometry.
  */
-@property (nonatomic, readonly) const vector_float2 *textureCoordinates NS_REFINED_FOR_SWIFT;
+@property (nonatomic, readonly) const simd_float2 *textureCoordinates NS_REFINED_FOR_SWIFT;
 
 /**
  The number of triangles of the geometry.
@@ -59,7 +59,7 @@
 /**
  The vertices of the geometry's outermost boundary.
  */
-@property (nonatomic, readonly) const vector_float3 *boundaryVertices NS_REFINED_FOR_SWIFT;
+@property (nonatomic, readonly) const simd_float3 *boundaryVertices NS_REFINED_FOR_SWIFT;
 
 /** Unavailable */
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPointCloud.h	2018-05-31 01:40:18.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARPointCloud : NSObject <NSSecureCoding>
 
 /**
@@ -21,7 +21,7 @@
 /**
  The 3D points comprising the point cloud.
  */
-@property (nonatomic, readonly) const vector_float3 *points NS_REFINED_FOR_SWIFT;
+@property (nonatomic, readonly) const simd_float3 *points NS_REFINED_FOR_SWIFT;
 
 /**
  The 3D point identifiers comprising the point cloud.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-05-31 01:40:18.000000000 -0700
@@ -17,7 +17,7 @@
 /**
  A reference image to be detected in the scene.
  */
-API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.3))
 @interface ARReferenceImage : NSObject<NSCopying>
 
 /**
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h	2018-05-31 01:40:18.000000000 -0700
@@ -0,0 +1,97 @@
+#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
+//
+//  ARReferenceObject.h
+//  ARKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKit.h>
+#import <simd/simd.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0))
+FOUNDATION_EXTERN NSString *const ARReferenceObjectArchiveExtension NS_SWIFT_NAME(ARReferenceObject.archiveExtension);
+
+@class ARPointCloud;
+
+/**
+ A reference object to track in the scene.
+ */
+API_AVAILABLE(ios(12.0))
+@interface ARReferenceObject : NSObject<NSCopying, NSSecureCoding>
+
+/**
+ An optional name used to identify the object.
+ */
+@property (nonatomic, copy, nullable) NSString *name;
+
+/**
+ The center of the object in the object’s local coordinate space.
+ */
+@property (nonatomic, readonly) simd_float3 center;
+
+/**
+ The extent of the object in the object’s local coordinate space.
+ */
+@property (nonatomic, readonly) simd_float3 extent;
+
+/**
+ The scale of the object’s local coordinate space.
+ @discussion Multiplying the extent by this scale will result in the physical extent of the object, measured in meters.
+ */
+@property (nonatomic, readonly) simd_float3 scale;
+
+/**
+ The feature points of the object.
+ */
+@property (nonatomic, strong, readonly) ARPointCloud *rawFeaturePoints;
+
+/**
+ Returns the set of ARReferenceObjects in the specified resource group and bundle.
+ 
+ @param name The name of the resource group.
+ @param bundle The bundle containing the image file or asset catalog. Specify nil to search the app’s main bundle.
+ @return The set of reference objects or nil on error.
+ */
++ (nullable NSSet<ARReferenceObject *> *)referenceObjectsInGroupNamed:(NSString *)name bundle:(nullable NSBundle *)bundle;
+
+/**
+ Initializes a new reference object with the contents of an archive at the specified URL.
+ @param url The URL from which to read data (.arobject archive).
+ @param error The error to populate if the object could not be initialized.
+ */
+- (nullable instancetype)initWithArchiveURL:(NSURL *)url error:(NSError **)error;
+
+/**
+ Exports the object as an archive at the given URL.
+ 
+ @discussion The URL path should use ARReferenceObjectArchiveExtension (.arobject) for the file extension.
+ If serialization across devices is desired, NSKeyedArchiver should be used instead.
+ @param url The URL at which to write the exported object.
+ @param previewImage An optional preview image to include in the archive.
+ @param error The error to populate if the write is not successful.
+ @return YES if the location is written successfully, otherwise NO.
+ */
+- (BOOL)exportObjectToURL:(NSURL *)url previewImage:(nullable UIImage *)previewImage error:(NSError **)error;
+
+/**
+ Returns a new reference object by applying the specified transform to the object's origin.
+ @discussion This can be used to change the reference object's origin with respect to the physical object. Providing
+ a transform local to the current object's coordinate space will return an object with the transform's position and orientation as the origin.
+ @param transform The rotation and translation to apply to the object's origin.
+ @return A reference object with updated origin.
+*/
+- (ARReferenceObject *)referenceObjectByApplyingTransform:(simd_float4x4)transform;
+
+/** Unavailable */
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	2018-05-31 01:40:54.000000000 -0700
@@ -19,7 +19,7 @@
  @discussion The view draws the camera background, provides and updates a camera,
  manages nodes for anchors, and updates lighting.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARSCNView : SCNView
 
 /**
@@ -35,7 +35,7 @@
 /**
  Specifies the scene of the view.
  */
-@property(nonatomic, strong) SCNScene *scene;
+@property (nonatomic, strong) SCNScene *scene;
 
 /**
  Determines whether the view will update the scene’s lighting.
@@ -43,7 +43,7 @@
  @discussion When set, the view will automatically create and update lighting for 
  light estimates the session provides. Defaults to YES.
  */
-@property(nonatomic) BOOL automaticallyUpdatesLighting;
+@property (nonatomic, assign) BOOL automaticallyUpdatesLighting;
 
 /**
  Searches the scene hierarchy for an anchor associated with the provided node.
@@ -68,13 +68,25 @@
  */
 - (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types;
 
+/**
+ Unproject a 2D point from the view onto a plane in 3D world coordinates.
+ 
+ @discussion A 2D point in the view’s coordinate space can refer to any point along a line segment
+ in the 3D coordinate space. Unprojecting gets the 3D position of the point along this line segment that intersects the provided plane.
+ @param point A point in the view’s coordinate system.
+ @param planeTransform The transform used to define the coordinate system of the plane.
+ The coordinate system’s positive Y axis is assumed to be the normal of the plane.
+ @return 3D position in world coordinates or a NAN values if unprojection is not possible.
+ */
+- (simd_float3)unprojectPoint:(CGPoint)point ontoPlaneWithTransform:(simd_float4x4)planeTransform API_AVAILABLE(ios(12.0)) NS_REFINED_FOR_SWIFT;
+
 @end
 
 
 #pragma mark - ARSCNViewDelegate
 
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @protocol ARSCNViewDelegate <SCNSceneRendererDelegate, ARSessionObserver>
 @optional
 
@@ -132,14 +144,14 @@
 /**
  Extended debug options for an ARSCNView
  */
-struct ARSCNDebugOptions {} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+struct ARSCNDebugOptions {} API_AVAILABLE(ios(11.0));
 
 /** Show the world origin in the scene. */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 FOUNDATION_EXTERN const SCNDebugOptions ARSCNDebugOptionShowWorldOrigin NS_SWIFT_NAME(ARSCNDebugOptions.showWorldOrigin);
 
 /** Show detected 3D feature points in the world. */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 FOUNDATION_EXTERN const SCNDebugOptions ARSCNDebugOptionShowFeaturePoints NS_SWIFT_NAME(ARSCNDebugOptions.showFeaturePoints);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h	2018-05-31 01:40:18.000000000 -0700
@@ -15,7 +15,7 @@
 
 #pragma mark ARSKViewDelegate
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @protocol ARSKViewDelegate <SKViewDelegate, ARSessionObserver>
 @optional
 
@@ -78,7 +78,7 @@
  
  @discussion The view draws the camera background, and projects and maps anchors to nodes.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARSKView : SKView
 
 /**
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2018-04-27 20:25:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2018-05-31 01:40:18.000000000 -0700
@@ -13,7 +13,9 @@
 @class ARAnchor;
 @class ARCamera;
 @class ARFrame;
+@class ARWorldMap;
 @protocol ARSessionDelegate;
+@protocol MTLTexture;
 
 /**
  Set of options for running the session.
@@ -21,7 +23,7 @@
  Providing no options will result in the default behavior of resuming tracking
  from the last known position and keeping all existing anchors.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 typedef NS_OPTIONS(NSUInteger, ARSessionRunOptions) {
     /** The session will reset tracking. */
     ARSessionRunOptionResetTracking           = (1 << 0),
@@ -33,13 +35,13 @@
 /**
  The ARSession class configures and runs different Augmented Reality techniques on a device.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @interface ARSession : NSObject
 
 /**
  A delegate for receiving ARSession updates.
  */
-@property (nonatomic, weak) id <ARSessionDelegate> delegate;
+@property (nonatomic, weak, nullable) id <ARSessionDelegate> delegate;
 
 /**
  The dispatch queue on which the delegate calls are performed.
@@ -102,15 +104,49 @@
  @param relativeTransform The rotation, translation and scale from the current world origin
  to the desired world origin.
  */
-- (void)setWorldOrigin:(matrix_float4x4)relativeTransform NS_SWIFT_NAME(setWorldOrigin(relativeTransform:)) API_AVAILABLE(ios(11.3));
+- (void)setWorldOrigin:(simd_float4x4)relativeTransform NS_SWIFT_NAME(setWorldOrigin(relativeTransform:)) API_AVAILABLE(ios(11.3));
 
+/**
+ Copies the current state of the world being tracked by the session.
+ @discussion A world map is only provided when running an ARWorldTrackingConfiguration.
+ @param completionHandler The completion handler to call when the get has completed. This handler is executed
+ on the session's delegate queue. The completion handler takes the following parameters:
+ worldMap - The current world map or nil if unavailable.
+ error - An error that indicates why the world map is unavailable, or nil if a world map was provided.
+ */
+- (void)getCurrentWorldMapWithCompletionHandler:(void (^)(ARWorldMap * _Nullable worldMap, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(12.0));
+
+#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
+/**
+ Creates a new reference object from scanned features within the provided bounds.
+ 
+ @discussion Reference objects can be stored and used to track 3D objects from previously scanned data.
+ Creation requires that an ARObjectScanningConfiguration is used so that sufficient features are scanned.
+ @param transform The transformation matrix that defines the rotation and translation of the bounds in
+ world coordinates. This will be used as the reference object's transform, defining its coordinate space.
+ @param center The center of the object's bounds in the transform's coordinate space. A zero vector will
+ define the object's origin centered within its extent.
+ @param extent The extent of the object's bounds in the transform's coordinate space. This defines the bounds'
+ size in each dimension.
+ @param completionHandler The completion handler to call when the creation has completed. This handler is executed
+ on the session's delegate queue. The completion handler takes the following parameters:
+ referenceObject - The reference object created or nil if unavailable.
+ error - An error that indicates why creation failed, or nil if a reference object was provided.
+ */
+- (void)createReferenceObjectWithTransform:(simd_float4x4)transform
+                                     center:(simd_float3)center
+                                     extent:(simd_float3)extent
+                          completionHandler:(void (^)(ARReferenceObject * _Nullable referenceObject, NSError * _Nullable error))completionHandler
+NS_SWIFT_NAME(createReferenceObject(transform:center:extent:completionHandler:)) API_AVAILABLE(ios(12.0));
+
+#endif
 @end
 
 
 #pragma mark - ARSessionObserver
 
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @protocol ARSessionObserver <NSObject>
 
 @optional
@@ -183,7 +219,7 @@
 #pragma mark - ARSessionDelegate
 
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0))
 @protocol ARSessionDelegate <ARSessionObserver>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARWorldMap.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARWorldMap.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARWorldMap.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARWorldMap.h	2018-05-31 01:40:18.000000000 -0700
@@ -0,0 +1,51 @@
+//
+//  ARWorldMap.h
+//  ARKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <simd/simd.h>
+
+@class ARAnchor;
+@class ARPointCloud;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ Object representing the mapping of a physical 3D space.
+ @discussion ARWorldMap supports archiving and unarchiving across devices
+ and versions with NSDecodingFailurePolicySetErrorAndReturn, providing an error
+ if the map format is not supported.
+ */
+API_AVAILABLE(ios(12.0))
+@interface ARWorldMap : NSObject <NSCopying, NSSecureCoding>
+
+/**
+ The position of the center of the mapped world in meters.
+ */
+@property (nonatomic, readonly) simd_float3 center;
+
+/**
+ The extent of the mapped world in meters.
+ */
+@property (nonatomic, readonly) simd_float3 extent;
+
+/**
+ A list of anchors in the map.
+ */
+@property (nonatomic, copy) NSArray<ARAnchor *> *anchors;
+
+/**
+ The feature points in the map.
+ */
+@property (nonatomic, strong, readonly) ARPointCloud *rawFeaturePoints;
+
+/** Unavailable */
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END

```