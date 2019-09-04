#Vision.framework
https://github.com/xamarin/xamarin-macios/pull/6837
``` diff
diff -ruN /tmp/25765-3964/Vision.framework/Headers/VNFaceLandmarks.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h
--- /tmp/25765-3964/Vision.framework/Headers/VNFaceLandmarks.h	2019-07-17 15:22:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h	2019-07-12 11:20:05.000000000 -0400
@@ -77,18 +77,6 @@
 @property (readonly, nullable) NSArray<NSNumber*>* precisionEstimatesPerPoint API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 
-/*!
- @brief    Obtains the array of boolean occlusion flags per landmark point.
- 
- @discussion    Provides the NSArray object containing landmarks occlusion flags per landmark point.  This property is only
-                populated when VNDetectFaceLandmarksRequest object is configured with VNRequestFaceLandmarksConstellation76Points. It is
-                set to nil for other constellations
- 
- @return NSArray object of NSNumber(s) initialized to Boolean values.
- */
-@property (readonly, nullable) NSArray<NSNumber*>* occlusionFlagsPerPoint API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
-
-
 @end
 
 
diff -ruN /tmp/25765-3964/Vision.framework/Headers/VNObservation.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h
--- /tmp/25765-3964/Vision.framework/Headers/VNObservation.h	2019-07-17 15:22:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2019-07-06 06:11:07.000000000 -0400
@@ -86,6 +86,7 @@
 
 /*!
  @brief create a new VNFaceObservation with a normalized bounding box, roll and yaw
+ @discussion If you're creating your bounding box without using Vision, set the requestRevision to VNRequestRevisionUnspecified
  */
 + (instancetype)faceObservationWithRequestRevision:(NSUInteger)requestRevision boundingBox:(CGRect)boundingBox roll:(nullable NSNumber *)roll yaw:(nullable NSNumber *)yaw API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
 
diff -ruN /tmp/25765-3964/Vision.framework/Headers/VNRequestHandler.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h
--- /tmp/25765-3964/Vision.framework/Headers/VNRequestHandler.h	2019-07-17 15:22:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2019-07-12 11:17:46.000000000 -0400
@@ -14,7 +14,6 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreVideo/CVPixelBuffer.h>
-#import <CoreImage/CoreImage.h>
 #import <ImageIO/ImageIO.h>
 
 #import <Vision/VNDefines.h>
@@ -23,6 +22,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class CIImage;
 
 /*!
  @brief Options keys passed into the VNImageRequestHandler creations or requests that take an auxiliary image. These are options that either describe specific properties of an image like the VNImageOptionCameraIntrinsics or how an image needs to be handled like the VNImageOptionCIContext.
diff -ruN /tmp/25765-3964/Vision.framework/Headers/VNTargetedImageRequest.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h
--- /tmp/25765-3964/Vision.framework/Headers/VNTargetedImageRequest.h	2019-07-17 15:22:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2019-07-11 10:32:47.000000000 -0400
@@ -6,7 +6,6 @@
 //
 
 #import <CoreVideo/CVPixelBuffer.h>
-#import <CoreImage/CoreImage.h>
 
 #import <Vision/VNRequest.h>
 #import <Vision/VNRequestHandler.h>
@@ -14,6 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class CIImage;
+
 
 /*!
 	@brief A request that requires an initial image as a starting point for its work.
diff -ruN /tmp/25765-3964/Vision.framework/Headers/Vision.apinotes /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes
--- /tmp/25765-3964/Vision.framework/Headers/Vision.apinotes	2019-06-23 22:23:23.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2019-07-06 15:03:17.000000000 -0400
@@ -49,11 +49,6 @@
     SwiftName: __precisionEstimatesPerPoint
     SwiftPrivate: true
     Nullability: O
-  - Name: occlusionFlagsPerPoint
-    PropertyKind: Instance
-    SwiftName: __occlusionFlagsPerPoint
-    SwiftPrivate: true
-    Nullability: O
   Methods:
   - Selector: "pointsInImageOfSize:"
     MethodKind: Instance

```