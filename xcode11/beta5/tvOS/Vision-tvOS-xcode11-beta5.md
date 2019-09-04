#Vision.framework
https://github.com/xamarin/xamarin-macios/pull/6837
``` diff
diff -ruN /tmp/22092-5719/Vision.framework/Headers/VNCoreMLRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h
--- /tmp/22092-5719/Vision.framework/Headers/VNCoreMLRequest.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h	2019-07-25 17:52:46.000000000 -0400
@@ -42,7 +42,7 @@
 /*!
  @brief An optional object conforming to the MLFeatureProvider protocol that is used by the model during the predict call to support inputs that are not supplied by Vision. Vision will provide the image for the inputImageFeatureName from the the VNRequestHandler. A feature provider is necessary for models that have more than one input and require those parameters to be set. Models that only have one image input will not use the feature provider as that input will be set by Vision.
  */
-@property (readwrite, nonatomic, nullable) id<MLFeatureProvider> featureProvider API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
+@property (readwrite, nonatomic, nullable, strong) id<MLFeatureProvider> featureProvider API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 @end
 
diff -ruN /tmp/22092-5719/Vision.framework/Headers/VNDeprecated.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h
--- /tmp/22092-5719/Vision.framework/Headers/VNDeprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h	2019-07-25 17:52:45.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  VNDetectAnimalRectanglesRequest.h
+//  Vision
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Vision/VNDefines.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+typedef NSString *VNAnimalDetector NS_STRING_ENUM;
+
+VN_EXPORT VNAnimalDetector const VNAnimalDetectorDog API_DEPRECATED_WITH_REPLACEMENT("Use VNRecognizeAnimalsRequest with VNAnimalIdentifierDog instead", macos(10.15, 10.15), ios(13.0, 13.0), tvos(13.0, 13.0));
+VN_EXPORT VNAnimalDetector const VNAnimalDetectorCat API_DEPRECATED_WITH_REPLACEMENT("Use VNRecognizeAnimalsRequest with VNAnimalIdentifierCat instead", macos(10.15, 10.15), ios(13.0, 13.0), tvos(13.0, 13.0));
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/Vision.framework/Headers/VNDetectAnimalRectanglesRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectAnimalRectanglesRequest.h
--- /tmp/22092-5719/Vision.framework/Headers/VNDetectAnimalRectanglesRequest.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectAnimalRectanglesRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,43 +0,0 @@
-//
-//  VNDetectAnimalRectanglesRequest.h
-//  Vision
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <Vision/VNRequest.h>
-#import <Vision/VNDefines.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-typedef NSString *VNAnimalDetector NS_STRING_ENUM;
-
-VN_EXPORT VNAnimalDetector const VNAnimalDetectorDog API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
-VN_EXPORT VNAnimalDetector const VNAnimalDetectorCat API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
-
-
-/*!
-	@brief A request that will detect various animals in an image. The list of animals supported by detection algorithm can be queried by +(NSArray *)knownAnimalDetectorsForRevision
-
-	@details This request will generate VNRecognizedObjectObservation objects with defined a boundingBox, label and confidence level.
-*/
-API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
-@interface VNDetectAnimalRectanglesRequest : VNImageBasedRequest
-
-/*!
- @brief This class method returns a list of all animals supported by detection algorithm
- 
- @details This request will generate a collection of names for supported animals by current detector.
- */
-+ (NSArray<VNAnimalDetector> *)knownAnimalDetectorsForRevision:(NSUInteger)requestRevision;
-
-@end
-
-
-API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
-static const NSUInteger VNDetectAnimalRectanglesRequestRevision1 = 1;
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/Vision.framework/Headers/VNDetectFaceRectanglesRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceRectanglesRequest.h
--- /tmp/22092-5719/Vision.framework/Headers/VNDetectFaceRectanglesRequest.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceRectanglesRequest.h	2019-07-25 17:52:45.000000000 -0400
@@ -14,7 +14,7 @@
 /*!
 	@brief A request that will detect faces in an image.
 
-	@details This request will generate VNFaceObservation objects with defined a boundingBox.
+	@details This request will generate VNFaceObservation objects with a defined boundingBox.
 */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNDetectFaceRectanglesRequest : VNImageBasedRequest
diff -ruN /tmp/22092-5719/Vision.framework/Headers/VNDetectHumanRectanglesRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanRectanglesRequest.h
--- /tmp/22092-5719/Vision.framework/Headers/VNDetectHumanRectanglesRequest.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanRectanglesRequest.h	2019-07-25 17:52:46.000000000 -0400
@@ -14,7 +14,7 @@
 /*!
  @brief A request that will detect human Torsos in an image.
  
- @details This request will generate VNDetectedObjectObservation objects with defined a boundingBox and confidence score.
+ @details This request will generate VNDetectedObjectObservation objects with a defined boundingBox and confidence score.
  */
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
 @interface VNDetectHumanRectanglesRequest : VNImageBasedRequest
diff -ruN /tmp/22092-5719/Vision.framework/Headers/VNRecognizeAnimalsRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeAnimalsRequest.h
--- /tmp/22092-5719/Vision.framework/Headers/VNRecognizeAnimalsRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeAnimalsRequest.h	2019-07-25 17:52:45.000000000 -0400
@@ -0,0 +1,43 @@
+//
+//  VNRecognizeAnimalsRequest.h
+//  Vision
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Vision/VNRequest.h>
+#import <Vision/VNDefines.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+typedef NSString *VNAnimalIdentifier NS_STRING_ENUM;
+
+VN_EXPORT VNAnimalIdentifier const VNAnimalIdentifierDog API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
+VN_EXPORT VNAnimalIdentifier const VNAnimalIdentifierCat API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
+
+
+/*!
+	@brief A request that will recognize various animals in an image. The list of animals supported by the recognition algorithm can be queried by +(NSArray *)knownAnimalIdentifiersForRevision
+
+	@details This request will generate VNRecognizedObjectObservation objects with a defined boundingBox, label and confidence level.
+*/
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
+@interface VNRecognizeAnimalsRequest : VNImageBasedRequest
+
+/*!
+ @brief This class method returns a list of all animals supported by the recognition algorithm
+ 
+ @details This request will generate a collection of names for supported animals by current recognition algorithm.
+ */
++ (nullable NSArray<VNAnimalIdentifier> *)knownAnimalIdentifiersForRevision:(NSUInteger)requestRevision error:(NSError **)error;
+
+@end
+
+
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
+static const NSUInteger VNRecognizeAnimalsRequestRevision1 = 1;
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/Vision.framework/Headers/VNRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h
--- /tmp/22092-5719/Vision.framework/Headers/VNRequest.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h	2019-07-25 17:44:49.000000000 -0400
@@ -145,7 +145,7 @@
  
  @discussion The progessHandler is optional allowing clients of the request to report progress to the user and/or display or process partial results when they become available. Note that the progressHandler can be called on a different dispatch queue than what the request was initiated from.
  */
-@property (readwrite, nonatomic, assign) VNRequestProgressHandler progressHandler;
+@property (readwrite, nonatomic, copy) VNRequestProgressHandler progressHandler;
 
 
 /*!
diff -ruN /tmp/22092-5719/Vision.framework/Headers/Vision.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h
--- /tmp/22092-5719/Vision.framework/Headers/Vision.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h	2019-07-25 17:52:45.000000000 -0400
@@ -35,7 +35,8 @@
 #import <Vision/VNTrackObjectRequest.h>
 #import <Vision/VNTrackRectangleRequest.h>
 #import <Vision/VNDetectHumanRectanglesRequest.h>
-#import <Vision/VNDetectAnimalRectanglesRequest.h>
+#import <Vision/VNRecognizeAnimalsRequest.h>
+#import <Vision/VNDeprecated.h>
 
 
 /* The version of the Vision framework */

```