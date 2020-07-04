#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/9002

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h	2020-05-02 22:38:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h	2020-06-18 10:42:20.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <UIKit/UIKit.h>
 
+
 NS_ASSUME_NONNULL_BEGIN
 
 @class ARSession;
@@ -129,3 +130,4 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-05-02 22:40:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-06-18 10:42:20.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <AVFoundation/AVFoundation.h>
+#import <CoreLocation/CoreLocation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -24,10 +25,17 @@
     ARFrameSemanticNone                                = 0,
     
     /**
-    Person segmentation.
-    @discussion A pixel in the image frame that gets classified as person will have an intensity value equal to 'ARSegmentationClassPerson'.
-    @see -[ARFrame segmentationBuffer]
-    @see ARSegmentationClass
+     Scene Depth.
+     @discussion Each capturedImage will have an associated captured depth data.
+     @see - [ARFrame sceneDepth]
+    */
+    ARFrameSemanticSceneDepth API_AVAILABLE(ios(14.0)) = (1 << 1),
+
+    /**
+     Person segmentation.
+     @discussion A pixel in the image frame that gets classified as person will have an intensity value equal to 'ARSegmentationClassPerson'.
+     @see -[ARFrame segmentationBuffer]
+     @see ARSegmentationClass
     */
     ARFrameSemanticPersonSegmentation                  = (1 << 0),
     
@@ -38,16 +46,15 @@
      @see -[ARFrame estimatedDepthData]
      @see -[ARFrame segmentationBuffer]
      */
-    ARFrameSemanticPersonSegmentationWithDepth       = (1 << 1) | (1 << 0),
+    ARFrameSemanticPersonSegmentationWithDepth         = (1 << 1) | (1 << 0),
     
     /**
      Body detection.
-
      @discussion Once activated an ARFrame will contain information about a detected body.
      @see -[ARFrame detectedBody]
      @see ARBody2D
      */
-    ARFrameSemanticBodyDetection                     = (1 << 2)
+    ARFrameSemanticBodyDetection                       = (1 << 2)
     
 } NS_SWIFT_NAME(ARConfiguration.FrameSemantics);
 
@@ -85,6 +92,7 @@
 } NS_SWIFT_NAME(ARWorldTrackingConfiguration.EnvironmentTexturing);
 
 
+
 /**
  Option set indicating the type of planes to detect.
  */
@@ -214,6 +222,7 @@
  */
 @property (nonatomic, assign) BOOL wantsHDREnvironmentTextures API_AVAILABLE(ios(13.0));
 
+
 /**
  Type of planes to detect in the scene.
  @discussion If set, new planes will continue to be detected and updated over time. Detected planes will be added to the session as
@@ -281,6 +290,8 @@
  @see ARFaceAnchor
  */
 @property (nonatomic, assign, getter=userFaceTrackingEnabled) BOOL userFaceTrackingEnabled API_AVAILABLE(ios(13.0));
+
+
 /**
  Indicates whether the scene reconstruction type is supported for the configuration on this device.
  */
@@ -293,6 +304,7 @@
  ARMeshAnchor objects.
  */
 @property (nonatomic, assign) ARSceneReconstruction sceneReconstruction API_AVAILABLE(ios(13.4));
+
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
 
@@ -496,6 +508,7 @@
  */
 @property (nonatomic, assign) NSInteger maximumNumberOfTrackedImages;
 
+
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
 
@@ -531,4 +544,92 @@
 @end
 
 
+
+/**
+ A configuration for running geographical world tracking.
+
+ @discussion It allows placing geo-referenced anchors (ARGeoAnchor) in the scene by running world tracking with location and compass.
+ */
+API_AVAILABLE(ios(14.0))
+@interface ARGeoTrackingConfiguration : ARConfiguration
+
+/** Unavailable */
+@property(nonatomic, assign) ARWorldAlignment worldAlignment NS_UNAVAILABLE;
+
+/**
+ The mode of environment texturing to run.
+ @discussion If set, texture information will be accumulated and updated. Adding an AREnvironmentProbeAnchor to the session
+ will get the current environment texture available from that probe's perspective which can be used for lighting
+ virtual objects in the scene. Defaults to AREnvironmentTexturingNone.
+ */
+@property (nonatomic, assign) AREnvironmentTexturing environmentTexturing;
+
+/**
+ Determines whether environment textures will be provided with high dynamic range. Enabled by default.
+ */
+@property (nonatomic, assign) BOOL wantsHDREnvironmentTextures;
+
+/**
+ Type of planes to detect in the scene.
+ @discussion If set, new planes will continue to be detected and updated over time. Detected planes will be added to the session as
+ ARPlaneAnchor objects. In the event that two planes are merged, the newer plane will be removed. Defaults to ARPlaneDetectionNone.
+ */
+@property (nonatomic, assign) ARPlaneDetection planeDetection;
+
+/**
+ Images to detect in the scene.
+ @discussion If set the session will attempt to detect the specified images. When an image is detected an ARImageAnchor will be added to the session.
+ */
+@property (nonatomic, copy, null_resettable) NSSet<ARReferenceImage *> *detectionImages;
+
+/**
+ Enables the estimation of a scale factor which may be used to correct the physical size of an image.
+ @discussion If set to true ARKit will attempt to use the computed camera positions in order to compute the scale by which the given physical size
+ differs from the estimated one. The information about the estimated scale can be found as the property estimatedScaleFactor on the ARImageAnchor.
+ @note When set to true the transform of a returned ARImageAnchor will use the estimated scale factor to correct the translation. Default value is NO.
+  */
+@property (nonatomic, assign) BOOL automaticImageScaleEstimationEnabled;
+
+/**
+ Maximum number of images to track simultaneously.
+ @discussion Setting the maximum number of tracked images will limit the number of images that can be tracked in a given frame.
+ If more than the maximum is visible, only the images already being tracked will continue to track until tracking is lost or another image is removed.
+ Images will continue to be detected regardless of images tracked. Default value is zero.
+ */
+@property (nonatomic, assign) NSInteger maximumNumberOfTrackedImages;
+
+/**
+ Objects to detect in the scene.
+ @discussion If set the session will attempt to detect the specified objects. When an object is detected an ARObjectAnchor will be added to the session.
+ */
+@property (nonatomic, copy) NSSet<ARReferenceObject *> *detectionObjects;
+
+
+/**
+ Determines the availability of geo tracking at the current location.
+
+ @discussion This method will attempt to acquire a location fix on a background thread, then check availability.
+
+ @param completionHandler Completion handler that is called when availability has been determined. This handler is executed on an arbitrary serial queue. It takes the following parameters:
+        isAvailable - True if geo tracking is available at the current location, otherwise false.
+        error - An error that indicates why geo tracking is not available at the current location.
+ */
++ (void)checkAvailabilityWithCompletionHandler:(void (^)(BOOL isAvailable, NSError * _Nullable error))completionHandler;
+
+/**
+Determines the availability of geo tracking at the given location.
+
+@param coordinate Location at which to check.
+@param completionHandler Completion handler that is called when availability has been determined. This handler is executed on an arbitrary serial queue. It takes the following parameters:
+       isAvailable - True if geo tracking is available at the given location, otherwise false.
+       error - An error that indicates why geo tracking is not available at the given location.
+*/
++ (void)checkAvailabilityAtCoordinate:(CLLocationCoordinate2D)coordinate completionHandler:(void (^)(BOOL isAvailable, NSError * _Nullable error))completionHandler;
+
+- (instancetype)init;
++ (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
+
+@end
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARDepthData.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARDepthData.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARDepthData.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARDepthData.h	2020-06-18 10:43:35.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  ARDepthData.h
+//  ARKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreVideo/CoreVideo.h>
+
+NS_ASSUME_NONNULL_BEGIN
+/**
+ Constants indicating the confidence level of per-pixel depth data.
+ */
+typedef NS_ENUM(NSInteger, ARConfidenceLevel) {
+    ARConfidenceLevelLow,
+    ARConfidenceLevelMedium,
+    ARConfidenceLevelHigh,
+} API_AVAILABLE(ios(14.0));
+
+/**
+ A container for depth data and its associated confidence.
+ */
+API_AVAILABLE(ios(14.0))
+@interface ARDepthData : NSObject
+
+/**
+ A pixel buffer that contains per-pixel depth data (in meters).
+ */
+@property (nonatomic, assign, readonly) CVPixelBufferRef depthMap;
+
+/**
+ A pixel buffer containing the confidence level for each depth value in the `depthMap`.
+ @see ARConfidenceLevel
+ */
+@property (nonatomic, assign, nullable, readonly) CVPixelBufferRef confidenceMap;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2020-05-02 22:40:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2020-06-18 10:43:35.000000000 -0400
@@ -29,9 +29,19 @@
     /** App does not have permission to use the microphone. The user may change this in settings. */
     ARErrorCodeMicrophoneUnauthorized                                 = 104,
     
+    /** App does not have permission to use the location data of the device. The user may change this in settings. */
+    ARErrorCodeLocationUnauthorized          API_AVAILABLE(ios(14.0)) = 105,
+    
     /** World tracking has encountered a fatal error. */
     ARErrorCodeWorldTrackingFailed                                    = 200,
-    
+
+    /** Geo tracking is not available at this location. */
+    ARErrorCodeGeoTrackingNotAvailableAtLocation  API_AVAILABLE(ios(14.0)) = 201,
+
+    /** Geo tracking has encountered a runtime error. */
+    ARErrorCodeGeoTrackingFailed             API_AVAILABLE(ios(14.0)) = 202,
+
+
     /** Invalid reference image */
     ARErrorCodeInvalidReferenceImage         API_AVAILABLE(ios(11.3)) = 300,
 
@@ -58,6 +68,9 @@
     
     /** Unable to read or write to file. */
     ARErrorCodeFileIOFailed                  API_AVAILABLE(ios(12.0)) = 500,
+
+    /** Generic request failure. */
+    ARErrorCodeRequestFailed                 API_AVAILABLE(ios(14.0)) = 501,
 };
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2020-05-02 22:38:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2020-06-18 10:42:20.000000000 -0400
@@ -12,12 +12,15 @@
 #import <ARKit/ARHitTestResult.h>
 #import <ARKit/ARRaycastQuery.h>
 
+#import <ARKit/ARGeoTrackingTypes.h>
+
 @class ARAnchor;
 @class ARCamera;
 @class ARLightEstimate;
 @class ARPointCloud;
 @class AVDepthData;
 @class ARBody2D;
+@class ARDepthData;
 
 @protocol MTLTexture;
 
@@ -165,6 +168,20 @@
  */
 @property (nonatomic, nullable, readonly) ARBody2D *detectedBody API_AVAILABLE(ios(13.0));
 
+
+/**
+ The status of geo tracking.
+ */
+@property (nonatomic, strong, nullable, readonly) ARGeoTrackingStatus *geoTrackingStatus API_AVAILABLE(ios(14.0));
+
+
+/**
+ Scene depth data.
+ @see ARFrameSemanticSceneDepth.
+ @see -[ARConfiguration setFrameSemantics:]
+ */
+@property (nonatomic, strong, nullable, readonly) ARDepthData *sceneDepth API_AVAILABLE(ios(14.0));
+
 /**
  Searches the frame for objects corresponding to a point in the captured image.
  
@@ -175,7 +192,7 @@
  @param types The types of results to search for.
  @return An array of all hit-test results sorted from nearest to farthest.
  */
-- (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types;
+- (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types API_DEPRECATED("Use [ARSession raycast:]", ios(11.0, 14.0));
 
 /**
  Creates a raycast query originating from the point on the captured image, aligned along the center of the field of view of the camera.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoAnchor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoAnchor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoAnchor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoAnchor.h	2020-06-18 10:43:35.000000000 -0400
@@ -0,0 +1,99 @@
+//
+//  ARGeoAnchor.h
+//  ARKit
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <ARKit/ARAnchor.h>
+#import <CoreLocation/CoreLocation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ Keeps track of where an ARGeoAnchor altitude value came from and informs the user about the expected accuracy.
+ */
+API_AVAILABLE(ios(14.0))
+typedef NS_ENUM(NSInteger, ARAltitudeSource) {
+    /** Altitude could not be determined (yet). */
+    ARAltitudeSourceUnknown,
+    
+    /** ARKit determined altitude based on a coarse digital elevation model. The provided value is too imprecise to be used at close range, but is sufficient to anchor far away content. */
+    ARAltitudeSourceCoarse,
+    
+    /** ARKit determined altitude based on a high resolution digital elevation model. */
+    ARAltitudeSourcePrecise,
+    
+    /** Altitude was provided by the user. */
+    ARAltitudeSourceUserDefined
+} NS_SWIFT_NAME(ARGeoAnchor.AltitudeSource);
+
+/**
+ An anchor representing a geographical location in the world.
+ @discussion The anchor's transform will be automatically updated by the session based on location and heading.
+ The session needs to be configured with ARGeoTrackingConfiguration.
+ */
+API_AVAILABLE(ios(14.0))
+@interface ARGeoAnchor : ARAnchor <ARTrackable>
+
+/**
+ The coordinate where this anchor will be placed.
+ 
+ @discussion The anchor's transform will be automatically updated by the session when ARGeoTrackingConfiguration is set.
+ */
+@property (nonatomic, readonly) CLLocationCoordinate2D coordinate;
+
+/**
+ The distance to mean sea level, in meters (negative values indicate it's below sea level).
+ 
+ @discussion Only valid when altitudeSource is not ARAltitudeSourceUnknown.
+ */
+@property (nonatomic, readonly, assign) CLLocationDistance altitude NS_REFINED_FOR_SWIFT;
+
+/**
+ The source of altitude information. If the user did not provide the altitude, ARKit populates this property to indicate the expected accuracy depending on the available altitude data.
+ */
+@property (nonatomic, readonly, assign) ARAltitudeSource altitudeSource;
+
+/**
+ Initializes a new ARGeoAnchor with the given coordinates.
+ 
+ @discussion ARKit will query the ground level altitude during runtime, and populate the altitude as soon as that information becomes available.
+ @param coordinate Coordinates.
+ */
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate;
+
+/**
+ Initializes a new ARGeoAnchor with the given coordinates and altitude.
+
+ @param coordinate Coordinates.
+ @param altitude Altitude in meters.
+ */
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate altitude:(CLLocationDistance)altitude;
+
+/**
+ Initializes a new named ARGeoAnchor with the given coordinates.
+
+ @discussion ARKit will query the ground level altitude during runtime, and populate the altitude as soon as that information becomes available.
+ @param name Name of the anchor.
+ @param coordinate Coordinates.
+ */
+- (instancetype)initWithName:(NSString *)name coordinate:(CLLocationCoordinate2D)coordinate;
+
+/**
+ Initializes a new named ARGeoAnchor with the given coordinates and altitude.
+
+ @param name Name of the anchor.
+ @param coordinate Coordinates.
+ @param altitude Altitude in meters.
+ */
+- (instancetype)initWithName:(NSString *)name coordinate:(CLLocationCoordinate2D)coordinate altitude:(CLLocationDistance)altitude;
+
+/** Unavailable */
+- (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoTrackingTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoTrackingTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoTrackingTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoTrackingTypes.h	2020-06-18 10:43:35.000000000 -0400
@@ -0,0 +1,106 @@
+
+//
+//  ARGeoTrackingTypes.h
+//  ARKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A value describing geo tracking state.
+ */
+API_AVAILABLE(ios(14.0))
+typedef NS_ENUM(NSInteger, ARGeoTrackingState) {
+    /** Geo tracking is not available. */
+    ARGeoTrackingStateNotAvailable,
+    
+    /** Geo tracking is being initialized. */
+    ARGeoTrackingStateInitializing,
+    
+    /** Geo tracking is attempting to localize against a Map. */
+    ARGeoTrackingStateLocalizing,
+    
+    /** Geo tracking is localized. */
+    ARGeoTrackingStateLocalized,
+} NS_SWIFT_NAME(ARGeoTrackingStatus.State);
+
+/**
+ A value describing geo tracking accuracy.
+ */
+API_AVAILABLE(ios(14.0))
+typedef NS_ENUM(NSInteger, ARGeoTrackingAccuracy) {
+    /** Geo tracking has not localized yet. Accuracy is indeterminate. */
+    ARGeoTrackingAccuracyUndetermined,
+
+    /** Localized with low accuracy. */
+    ARGeoTrackingAccuracyLow,
+    
+    /** Localized with medium accuracy. */
+    ARGeoTrackingAccuracyMedium,
+    
+    /** Localized with high accuracy. */
+    ARGeoTrackingAccuracyHigh
+} NS_SWIFT_NAME(ARGeoTrackingStatus.Accuracy);
+
+/**
+ Reasons for geo tracking failure states.
+ */
+API_AVAILABLE(ios(14.0))
+typedef NS_ENUM(NSInteger, ARGeoTrackingStateReason) {
+    /** No issues reported. */
+    ARGeoTrackingStateReasonNone,
+
+    /** Geo tracking is not available at the location. */
+    ARGeoTrackingStateReasonNotAvailableAtLocation,
+
+    /** Geo tracking needs location permissions from the user. */
+    ARGeoTrackingStateReasonNeedLocationPermissions,
+
+    /** World tracking pose is not valid yet. */
+    ARGeoTrackingStateReasonWorldTrackingUnstable,
+
+    /** Waiting for a location point that meets accuracy threshold before starting geo tracking. */
+    ARGeoTrackingStateReasonWaitingForLocation,
+
+    /** Geo tracking data hasn't been downloaded yet. */
+    ARGeoTrackingStateReasonGeoDataNotLoaded,
+
+    /** The device is pointed at an angle too far down to use geo tracking. */
+    ARGeoTrackingStateReasonDevicePointedTooLow,
+
+    /** Visual localization failed, but no errors were found in the input. */
+    ARGeoTrackingStateReasonVisualLocalizationFailed
+} NS_SWIFT_NAME(ARGeoTrackingStatus.StateReason);
+
+/**
+ Collection of fields to give information on geo tracking status.
+ */
+API_AVAILABLE(ios(14.0))
+@interface ARGeoTrackingStatus : NSObject <NSCopying, NSSecureCoding>
+
+/**
+ The state of geo tracking.
+ */
+@property (nonatomic, readonly) ARGeoTrackingState state;
+
+/**
+ The accuracy of geo tracking.
+*/
+@property (nonatomic, readonly) ARGeoTrackingAccuracy accuracy;
+
+/**
+ Reason for geo tracking state.
+ */
+@property (nonatomic, readonly) ARGeoTrackingStateReason stateReason;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	2020-05-02 22:41:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARHitTestResult.h	2020-06-18 10:43:35.000000000 -0400
@@ -14,7 +14,7 @@
 /**
  Option set of hit-test result types.
  */
-API_AVAILABLE(ios(11.0))
+API_DEPRECATED("Use raycasting", ios(11.0, 14.0))
 typedef NS_OPTIONS(NSUInteger, ARHitTestResultType) {
     /** Result type from intersecting the nearest feature point. */
     ARHitTestResultTypeFeaturePoint                                        = (1 << 0),
@@ -40,7 +40,7 @@
 /**
  A result of an intersection found during a hit-test.
  */
-API_AVAILABLE(ios(11.0))
+API_DEPRECATED("Use raycasting", ios(11.0, 14.0))
 @interface ARHitTestResult : NSObject
 
 /**
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2020-05-02 22:40:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2020-06-18 10:43:35.000000000 -0400
@@ -9,45 +9,8 @@
     @discussion ARKit lets you easily configure and use Augmented Reality techniques to track, detect, and render.
  */
 
-#import <ARKit/ARError.h>
-
-#import <ARKit/ARSession.h>
-#import <ARKit/ARConfiguration.h>
-#import <ARKit/ARFrame.h>
-#import <ARKit/ARCamera.h>
-#import <ARKit/ARHitTestResult.h>
-#import <ARKit/ARLightEstimate.h>
-#import <ARKit/ARPointCloud.h>
-#import <ARKit/ARReferenceImage.h>
-#import <ARKit/ARReferenceObject.h>
-#import <ARKit/ARVideoFormat.h>
-#import <ARKit/ARCollaborationData.h>
-#import <ARKit/ARWorldMap.h>
-#import <ARKit/ARRaycastQuery.h>
-#import <ARKit/ARTrackedRaycast.h>
-#import <ARKit/ARRaycastResult.h>
-
-#import <ARKit/ARAnchor.h>
-#import <ARKit/AREnvironmentProbeAnchor.h>
-#import <ARKit/ARFaceAnchor.h>
-#import <ARKit/ARFaceGeometry.h>
-#import <ARKit/ARImageAnchor.h>
-#import <ARKit/ARObjectAnchor.h>
-#import <ARKit/ARParticipantAnchor.h>
-#import <ARKit/ARPlaneAnchor.h>
-#import <ARKit/ARPlaneGeometry.h>
-#import <ARKit/ARMeshGeometry.h>
-#import <ARKit/ARMeshAnchor.h>
-
-#import <ARKit/ARSkeleton.h>
-#import <ARKit/ARSkeletonDefinition.h>
-#import <ARKit/ARBody2D.h>
-#import <ARKit/ARBodyAnchor.h>
+#import <ARKit/ARKitCore.h>
 
 #import <ARKit/ARCoachingOverlayView.h>
 #import <ARKit/ARSCNView.h>
 #import <ARKit/ARSKView.h>
-#import <ARKit/ARMatteGenerator.h>
-
-
-#import <ARKit/ARQuickLookPreviewItem.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKitCore.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKitCore.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKitCore.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKitCore.h	2020-06-18 10:43:35.000000000 -0400
@@ -0,0 +1,49 @@
+//
+//  ARKitCore.h
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <ARKit/ARError.h>
+
+#import <ARKit/ARCamera.h>
+#import <ARKit/ARCollaborationData.h>
+#import <ARKit/ARConfiguration.h>
+#import <ARKit/ARDepthData.h>
+#import <ARKit/ARFrame.h>
+#import <ARKit/ARHitTestResult.h>
+#import <ARKit/ARLightEstimate.h>
+#import <ARKit/ARPointCloud.h>
+#import <ARKit/ARRaycastQuery.h>
+#import <ARKit/ARRaycastResult.h>
+#import <ARKit/ARReferenceImage.h>
+#import <ARKit/ARReferenceObject.h>
+#import <ARKit/ARSession.h>
+#import <ARKit/ARTrackedRaycast.h>
+#import <ARKit/ARVideoFormat.h>
+#import <ARKit/ARWorldMap.h>
+
+#import <ARKit/ARAnchor.h>
+#import <ARKit/AREnvironmentProbeAnchor.h>
+#import <ARKit/ARFaceAnchor.h>
+#import <ARKit/ARFaceGeometry.h>
+#import <ARKit/ARImageAnchor.h>
+#import <ARKit/ARMeshAnchor.h>
+#import <ARKit/ARMeshGeometry.h>
+#import <ARKit/ARObjectAnchor.h>
+#import <ARKit/ARParticipantAnchor.h>
+#import <ARKit/ARPlaneAnchor.h>
+#import <ARKit/ARPlaneGeometry.h>
+#import <ARKit/ARGeoAnchor.h>
+#import <ARKit/ARGeoTrackingTypes.h>
+
+
+
+
+#import <ARKit/ARBody2D.h>
+#import <ARKit/ARBodyAnchor.h>
+#import <ARKit/ARMatteGenerator.h>
+#import <ARKit/ARSkeleton.h>
+#import <ARKit/ARSkeletonDefinition.h>
+
+#import <ARKit/ARQuickLookPreviewItem.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h	2020-05-02 22:41:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h	2020-06-18 10:43:35.000000000 -0400
@@ -11,6 +11,7 @@
 
 @class ARReferenceObject;
 
+
 /**
  An anchor representing an object in the world.
  */
@@ -22,6 +23,7 @@
  */
 @property (nonatomic, strong, readonly) ARReferenceObject *referenceObject;
 
+
 /** Unavailable */
 - (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
 - (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	2020-05-02 22:38:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	2020-06-18 10:42:20.000000000 -0400
@@ -84,7 +84,7 @@
  @param types The types of results to search for.
  @return An array of all hit-test results sorted from nearest to farthest.
  */
-- (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types;
+- (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types API_DEPRECATED("Use [ARSCNView raycastQueryFromPoint:allowingTarget:alignment]", ios(11.0, 14.0));
 
 /**
  Unproject a 2D point from the view onto a plane in 3D world coordinates.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h	2020-05-02 22:40:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSKView.h	2020-06-18 10:43:35.000000000 -0400
@@ -112,7 +112,7 @@
  @param types The types of results to search for.
  @return An array of all hit-test results sorted from nearest to farthest.
  */
-- (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types;
+- (NSArray<ARHitTestResult *> *)hitTest:(CGPoint)point types:(ARHitTestResultType)types API_DEPRECATED("Use raycasting", ios(11.0, 14.0));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2020-05-02 22:41:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2020-06-18 10:42:20.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <ARKit/ARConfiguration.h>
+#import <ARKit/ARGeoTrackingTypes.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -38,6 +39,7 @@
     
     /** The session will stop currently active tracked raycasts. */
     ARSessionRunOptionStopTrackedRaycasts     = (1 << 2),
+
     /** The session will reset scene reconstruction. */
     ARSessionRunOptionResetSceneReconstruction     = (1 << 3)
 } NS_SWIFT_NAME(ARSession.RunOptions);
@@ -66,7 +68,6 @@
  */
 @property (nonatomic, strong, nullable) dispatch_queue_t delegateQueue;
 
-
 /**
  The current frame of the session.
  */
@@ -78,7 +79,6 @@
 @property (nonatomic, copy, nullable, readonly) ARConfiguration *configuration;
 
 
-
 /**
  Runs the session with the provided configuration.
  @discussion Calling run on a session that has already started will
@@ -193,8 +193,26 @@
  */
 - (void)updateWithCollaborationData:(ARCollaborationData *)collaborationData API_AVAILABLE(ios(13.0));
 
+#pragma mark - Geo Tracking
+
+
+/**
+ Converts a position in world coordinate system into latitude, longitude and altitude.
+ 
+ @discussion This method requires the session to be running a geo tracking configuration which is in state ARGeoTrackingStateLocalized.
+ 
+ @param position Position in world coordinate system to be converted.
+ @param completionHandler Completion handler to be called with the result. This handler is executed on the session's delegate queue. It has the parameters:
+        coordinate - Location coordinates.
+        altitude - Altitude.
+        error - Error if conversion is not available.
+ */
+- (void)getGeoLocationForPoint:(simd_float3)position completionHandler:(void (^)(CLLocationCoordinate2D coordinate, CLLocationDistance altitude, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0));
+
+
 @end
 
+
 #pragma mark - ARSessionObserver
 
 
@@ -277,6 +295,16 @@
  */
 - (void)session:(ARSession *)session didOutputCollaborationData:(ARCollaborationData *)data API_AVAILABLE(ios(13.0));
 
+
+/**
+ This is called when geo tracking status changes.
+
+ @param session The session being run.
+ @param geoTrackingStatus Latest geo tracking status.
+ */
+- (void)session:(ARSession *)session didChangeGeoTrackingStatus:(ARGeoTrackingStatus*)geoTrackingStatus API_AVAILABLE(ios(14.0));
+
+
 @end
 
 #pragma mark - ARSessionDelegate
@@ -319,7 +347,6 @@
  */
 - (void)session:(ARSession *)session didRemoveAnchors:(NSArray<__kindof ARAnchor*>*)anchors;
 
-
 @end
 
 /**
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeleton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeleton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeleton.h	2020-05-02 22:41:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeleton.h	2020-06-18 10:43:35.000000000 -0400
@@ -7,6 +7,8 @@
 
 #import <ARKit/ARSkeletonDefinition.h>
 #import <simd/simd.h>
+#import <Foundation/Foundation.h>
+typedef NSString *VNRecognizedPointKey;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -110,4 +112,14 @@
 
 @end
 
+/**
+ Returns the landmark joint name that corresponds to a key point defined in Vision framework.
+ @see VNRecognizedPointKey, VNDetectHumanBodyPoseRequest
+ @discussion If an invalid key point is passed the returned point will be nil.
+ 
+ @param recognizedPointKey Recognized key point.
+ @return Joint name that could be mapped to a ARSkeleton2D. Nil if no mapping exists.
+ */
+FOUNDATION_EXTERN __nullable ARSkeletonJointName ARSkeletonJointNameForRecognizedPointKey(VNRecognizedPointKey recognizedPointKey) NS_SWIFT_NAME(ARSkeletonJointName.init(_:)) API_AVAILABLE(ios(14.0));
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h	2020-05-02 22:40:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h	2020-06-06 11:08:15.000000000 -0400
@@ -9,7 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString *ARSkeletonJointName NS_TYPED_ENUM NS_SWIFT_NAME(ARSkeleton.JointName)       API_AVAILABLE(ios(13.0));
+
+typedef NSString *ARSkeletonJointName NS_TYPED_ENUM NS_SWIFT_NAME(ARSkeleton.JointName)        API_AVAILABLE(ios(13.0));
 FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRoot                            API_AVAILABLE(ios(13.0));
 FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameHead                            API_AVAILABLE(ios(13.0));
 FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftHand                        API_AVAILABLE(ios(13.0));
@@ -18,6 +19,18 @@
 FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightFoot                       API_AVAILABLE(ios(13.0));
 FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftShoulder                    API_AVAILABLE(ios(13.0));
 FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightShoulder                   API_AVAILABLE(ios(13.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameNeck                            API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftForearm                     API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightForearm                    API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftUpLeg                       API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightUpLeg                      API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftLeg                         API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightLeg                        API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftEye                         API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightEye                        API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftEar                         API_AVAILABLE(ios(14.0));
+FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightEar                        API_AVAILABLE(ios(14.0));
+
 
 @class ARSkeleton2D;
 @class ARSkeleton3D;
@@ -44,6 +57,7 @@
  */
 @property (class, nonatomic, readonly) ARSkeletonDefinition *defaultBody2DSkeletonDefinition;
 
+
 /**
  The number of joints.
  */

```