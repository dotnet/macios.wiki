#ARKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2017-06-29 03:27:37.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2017-07-14 19:46:37.000000000 -0400
@@ -34,7 +34,6 @@
 
 @end
 
-
 @interface ARAnchor (Unavailable)
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2017-06-29 03:27:37.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2017-07-14 19:46:37.000000000 -0400
@@ -114,6 +114,14 @@
  */
 - (matrix_float4x4)projectionMatrixWithViewportSize:(CGSize)viewportSize orientation:(UIInterfaceOrientation)orientation zNear:(CGFloat)zNear zFar:(CGFloat)zFar;
 
+/**
+ Creates a view matrix for the camera given an interface orientation.
+ 
+ @discussion The view matrix can be used to transform geometry into camera space for a given orientation
+ @param orientation The interface orientation that will be used to render the camera's view.
+ */
+- (matrix_float4x4)viewMatrixForOrientation:(UIInterfaceOrientation)orientation;
+
 @end
 
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2017-06-29 03:27:37.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2017-07-14 19:46:37.000000000 -0400
@@ -50,13 +50,13 @@
  A light estimate representing the light in the scene.
  @discussion Returns nil if there is no light estimation.
  */
-@property (nonatomic, copy, nullable, readonly) ARLightEstimate *lightEstimate;
+@property (nonatomic, strong, nullable, readonly) ARLightEstimate *lightEstimate;
 
 /**
  Feature points in the scene with respect to the frame's origin.
  @discussion The feature points are only provided for configurations using world tracking.
  */
-@property (nonatomic, nullable, readonly) ARPointCloud *rawFeaturePoints;
+@property (nonatomic, strong, nullable, readonly) ARPointCloud *rawFeaturePoints;
 
 /**
  Searches the frame for objects corresponding to a point in the captured image.
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h	2017-06-29 03:27:37.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARLightEstimate.h	2017-07-14 19:46:37.000000000 -0400
@@ -14,7 +14,7 @@
  A light estimate representing the light in the scene.
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ARLightEstimate : NSObject <NSCopying>
+@interface ARLightEstimate : NSObject
 
 /**
  Ambient intensity of the lighting.
@@ -23,6 +23,13 @@
  */
 @property (nonatomic, readonly) CGFloat ambientIntensity;
 
+/**
+ The ambient color temperature of the lighting.
+
+ @discussion This specifies the ambient color temperature of the lighting in Kelvin (6500 corresponds to pure white).
+*/
+@property (nonatomic, readonly) CGFloat ambientColorTemperature;
+
 @end
 
 @interface ARLightEstimate (Unavailable)
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h	2017-06-29 03:27:37.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSessionConfiguration.h	2017-07-14 19:46:38.000000000 -0400
@@ -37,7 +37,6 @@
     
     /** Plane detection determines horizontal planes in the scene. */
     ARPlaneDetectionHorizontal  = (1 << 0),
-
 } NS_SWIFT_NAME(ARWorldTrackingSessionConfiguration.PlaneDetection);
 
 

```