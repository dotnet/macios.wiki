#Vision.framework
https://github.com/xamarin/xamarin-macios/pull/9523

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h	2020-03-06 13:48:13.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,20 +0,0 @@
-//
-//  VNDetectAnimalRectanglesRequest.h
-//  Vision
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <Vision/VNDefines.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-typedef NSString *VNAnimalDetector NS_STRING_ENUM;
-
-VN_EXPORT VNAnimalDetector const VNAnimalDetectorDog API_DEPRECATED_WITH_REPLACEMENT("Use VNRecognizeAnimalsRequest with VNAnimalIdentifierDog instead", macos(10.15, 10.15), ios(13.0, 13.0), tvos(13.0, 13.0));
-VN_EXPORT VNAnimalDetector const VNAnimalDetectorCat API_DEPRECATED_WITH_REPLACEMENT("Use VNRecognizeAnimalsRequest with VNAnimalIdentifierCat instead", macos(10.15, 10.15), ios(13.0, 13.0), tvos(13.0, 13.0));
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h	2020-06-18 10:47:14.000000000 -0400
@@ -0,0 +1,47 @@
+//
+//  VNDetectContoursRequest.h
+//  Vision
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Vision/VNRequest.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+/*!
+ @brief A request that will detect the countours for the edges in an image.
+
+ @discussion This request will produce a VNContoursObservation which describes the contours.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNDetectContoursRequest : VNImageBasedRequest
+
+/*!
+ @brief The amount to adjust the image's contrast by. Valid values are from [0.0 ... +3.0].
+        A value of +1.0 means that the contrast is not adjusted. The default value is +2.0.
+ @discussion Countour detection works best with high contrast images. The default value of 2 doubles the image's contrast to aid in detection. If the image already has a high contrast then this value should be set to 1.
+*/
+@property (readwrite, nonatomic) float contrastAdjustment;
+
+/*!
+ @brief Identifies to the request if detecting a dark object on a light background, or vice versa, to aid in detection. The default value is YES.
+ */
+@property (readwrite, nonatomic) BOOL detectDarkOnLight;
+
+/*!
+ @brief The limit on the maximum dimension of the image to be used for contour detection. Valid range of values is [64 ... NSUIntegerMax]. The default value is 512.
+ @discussion As the contour request is compute intensive, the input image is scaled down maintaining aspect ratio (if needed), such that its maximum dimension is the value of this property. The image never gets scaled up, so specifying the maximum value ensures that the image gets processed in its original size and not downscaled.
+ */
+@property (readwrite, nonatomic) NSUInteger maximumImageDimension;
+
+@end
+
+
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+static const NSUInteger VNDetectContourRequestRevision1 = 1;
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h	2020-03-06 13:48:14.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h	2020-06-18 10:47:15.000000000 -0400
@@ -27,5 +27,7 @@
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
 static const NSUInteger VNDetectFaceCaptureQualityRequestRevision1 = 1;
 
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+static const NSUInteger VNDetectFaceCaptureQualityRequestRevision2 = 2;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h	2020-06-18 10:47:14.000000000 -0400
@@ -0,0 +1,76 @@
+//
+//  VNDetectHumanBodyPoseRequest.h
+//  Vision
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Vision/VNRequest.h>
+#import <Vision/VNDetectedPoint.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNose API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEye API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEye API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEar API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEar API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftShoulder API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightShoulder API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNeck API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftElbow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightElbow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftWrist API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightWrist API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftHip API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightHip API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRoot API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftKnee API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightKnee API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftAnkle API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightAnkle API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyFace API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // This will be nose, eyes, and ears
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyTorso API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // This will be shoulders, neck and hips
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftArm API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // This will be shoulders, elbows, and wrists
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightArm API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // Same as above
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftLeg API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // This will be ankles, knees, and hips
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightLeg API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // Same as above
+
+
+/*!
+ @brief Classifies body pose and returns results in -bodyLandmarks property of VNRecognizedPointsObservation.
+ The -bodyLandmarks property is a collection of key-value pairs that maps a hand region name to it's normalized coordinate location in an image and gives it a confidence score in a range [0, 1].
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNDetectHumanBodyPoseRequest : VNImageBasedRequest
+
++ (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error;
+
++ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedRecognizedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error;
+
+
++ (nullable NSArray<VNRecognizedPointKey>*) supportedIdentifiedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointKeysForRevision:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+
++ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedIdentifiedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointGroupKeysForRevision:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+@end
+
+
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+static const NSUInteger VNDetectHumanBodyPoseRequestRevision1 = 1;
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2020-06-18 10:48:40.000000000 -0400
@@ -0,0 +1,86 @@
+//
+//  VNDetectHumanHandPoseRequest.h
+//  Vision
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+
+#import <Vision/VNRequest.h>
+#import <Vision/VNDetectedPoint.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyWrist API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/*!Finger Joints Anatomy Keys
+ *  Finger Joints Anatomy Keys follow definitions from: https://handcare.assh.org/Anatomy/Joints
+*/
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbCMC API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbMP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexMCP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexPIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexDIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleMCP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddlePIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleDIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingMCP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingPIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingDIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleMCP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittlePIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleDIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyThumb API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyMiddleFinger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyIndexFinger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyRingFinger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyLittleFinger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+
+/*!
+ @brief Classifies hand pose and returns results in -handLandmarks property of VNRecognizedPointsObservation.
+ The -handLandmarks property is a collection of key-value pairs that maps a hand region name to it's normalized coordinate location in an image and gives it a confidence score in a range [0, 1].
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNDetectHumanHandPoseRequest : VNImageBasedRequest
+
++ (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error;
+
++ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedRecognizedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error;
+
+
++ (nullable NSArray<VNRecognizedPointKey>*) supportedIdentifiedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointKeysForRevision:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+
++ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedIdentifiedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointGroupKeysForRevision:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+/*!
+	@brief Defines an upper bounds to the maximum number of hands that will be processed for key points in an image.
+
+	@discussion	The complexity in key points determination is scalable by the number of hands to be processed.  All hands detected in an image will be ordered by relative size, with only the N largest ones having key points determined.  The default value for this property is 2.
+*/
+@property (readwrite, assign) NSUInteger maximumHandCount;
+
+@end
+
+
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+static const NSUInteger VNDetectHumanHandPoseRequestRevision1 = 1;
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h	2020-06-18 10:47:14.000000000 -0400
@@ -0,0 +1,58 @@
+//
+//  VNDetectTrajectoriesRequest.h
+//  Vision
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Vision/VNStatefulRequest.h>
+
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+    @brief A request that detects trajectories of shapes (even small ones) that follow a parabolic path in a sequence of images.
+    
+    @discussion This request detects objects moving and (once their path follows the constraint of a parabola), a VNTrajectoryObservation will be returned with the detected points and the equation describing the parabola. 
+*/
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNDetectTrajectoriesRequest : VNStatefulRequest
+
+
+- (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing completionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_UNAVAILABLE;
+
+/*!
+     @brief Create a new video based request
+     
+     @param frameAnalysisSpacing      The reciprocal of maximum rate at which buffers will be processed. The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of the time stamps of the samplebuffers being processed. This property is for instance useful to throttle the processing on slower devices. If this is set to kCMTimeZero then no frames get skipped in the analysis.
+     @param trajectoryLength		The number of points required to analyze a parabola that indicates a trajectory. Must be at least 5.
+     @param maximumImageDimension	The limit on the maximum dimension of the image to be used for trajectory detection. This can be used to reduce the computational cost by doing the analysis on a lower-resolution image, if the object that forms the trajectory is large. The default value is 800. A value bigger than 800 will be ignored.
+     @param completionHandler		The block to be invoked after the request has completed its processing. The completion handler gets executed on the same dispatch queue as the request being executed.
+ 
+ */
+
+- (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing
+                              trajectoryLength:(NSUInteger)trajectoryLength
+                             completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+
+
+/*!
+ @brief Specifies the minimum size measured as the radius of the bounding circle of the object to be tracked. This can be used to filter out noise and small objects. The default is zero, which means no filtering is applied. Changing the minimumSize from frame to frame can produce eratic trajectories as objects will either disappear or being added to the tracking base on this filtering. The size is specified in normalized coordinates.
+ */
+@property (readwrite, nonatomic, assign) float minimumObjectSize;
+
+/*!
+ @brief Specifies the maximum size measured as the radius of the bounding circle of the object to be tracked. This can be used to filter out unwanted trajectories from larger objects moving through the scene. The default is one, which means no filtering is applied. Changing the maximum from frame to frame can produce eratic trajectories as objects will either disappear or being added to the tracking base on this filtering. The size is specified in normalized coordinates.
+ */
+@property (readwrite, nonatomic, assign) float maximumObjectSize;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
+
+
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+static const NSUInteger VNDetectTrajectoriesRequestRevision1 = 1;
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h	2020-06-18 10:47:15.000000000 -0400
@@ -0,0 +1,52 @@
+//
+//  VNDetectedPoint.h
+//  Vision
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Vision/VNGeometry.h>
+#import <Vision/VNTypes.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+typedef NSString * VNRecognizedPointKey NS_STRING_ENUM;
+typedef NSString * VNRecognizedPointGroupKey NS_STRING_ENUM;
+
+
+/*!
+ @class VNDetectedPoint
+ @brief VNPoint is a tuple of a single normalized point in an image and a confidence. It should be noted that VNPoint is not intended as an overall replacement of CGPoint or NSPoint or vec2 but is used by observations that detect points of interest.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNDetectedPoint : VNPoint
+
+- (instancetype) init NS_UNAVAILABLE;
+
+/*!
+@brief Confidence in likelyhood of VNPoint being accurate, in range of [0.0, 1.0]
+*/
+@property (readonly, nonatomic) VNConfidence confidence;
+
+@end
+
+
+/*!
+ @class VNRecognizedPoint
+ @brief An extension of VNPoint that gives the point a label. It should be noted that VNPoint is not intended as an overall replacement of CGPoint or NSPoint or vec2 but is used by observations that detect labeled points of interest.
+        The observation that takes advantage of this class is VNRecognizedPointsObservation.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNRecognizedPoint : VNDetectedPoint
+
+/*!
+@brief A  label for a VNPoint
+*/
+@property (readonly, nonatomic, copy) NSString* identifier;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h	2020-03-06 13:48:13.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h	2020-06-18 10:47:14.000000000 -0400
@@ -30,5 +30,6 @@
     VNErrorInvalidArgument,
     VNErrorInvalidModel,
     VNErrorUnsupportedRevision API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0)),
-    VNErrorDataUnavailable  API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
+    VNErrorDataUnavailable  API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)),
+    VNErrorTimeStampNotFound  API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
 };
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h	2020-06-18 10:47:14.000000000 -0400
@@ -0,0 +1,56 @@
+//
+//  VNGenerateOpticalFlowRequest.h
+//  Vision
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Vision/VNTargetedImageRequest.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+/*!
+ @brief  The level options to favor speed or accuracy.
+ */
+typedef NS_ENUM(NSUInteger, VNOpticalFlowGenerateLevel)
+{
+    VNOpticalFlowGenerateLevelLow = 0,
+    VNOpticalFlowGenerateLevelMedium,
+    VNOpticalFlowGenerateLevelHigh,
+    VNOpticalFlowGenerateLevelVeryHigh,
+};
+
+
+/*!
+ @brief VNGenerateOpticalFlowRequest will determine directional change vectors for each pixel in the targeted image to transform it into the image processed
+        by the request handler, reporting this result with a single VNPixelBufferObservation.
+
+ @discussion	Because this request works at the pixel level, both images must have the same dimensions in order for the request to be successfully performed.
+				Setting a region of interest will isolate where the change determination is performed; however, the resultant observation will still be reported
+				with a full resolution VNPixelBufferObservation.
+                Optical flow requests are very resource intensive, so it is recommended that only one request at a time be created and that the handler
+                where the request was issued be released immediately after generating optical flows.
+*/
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNGenerateOpticalFlowRequest : VNTargetedImageRequest
+
+/*!
+ @brief The level used to compute the optical flow. Default is VNOpticalFlowGenerateLevelMedium.
+ */
+@property(readwrite, nonatomic) VNOpticalFlowGenerateLevel generateLevel;
+
+/*!
+ @brief Pixel format type of the output buffer. Valid values are kCVPixelFormatType_TwoComponent32Float and kCVPixelFormatType_TwoComponent16Half.
+        Default is kCVPixelFormatType_TwoComponent32Float.
+ */
+@property(readwrite, nonatomic) OSType outputPixelFormat;
+
+@end
+
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+static const NSUInteger VNGenerateOpticalFlowRequestRevision1 = 1;
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h	2020-06-11 23:34:12.000000000 -0400
@@ -0,0 +1,289 @@
+//
+//  VNGeometry.h
+//  Vision
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <simd/simd.h>
+
+#import <Vision/VNDefines.h>
+#import <Vision/VNRequestRevisionProviding.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+@class VNVector;
+
+/*!
+ @class VNPoint
+ @brief VNPoint represents a single, two-dimensional point in an image. Once cretaed, VNPoint objects are immutable.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNPoint : NSObject<NSCopying, NSSecureCoding>
+
+/*!
+@brief Returns a VNPoint object that represents the Origin  [0.0; 0.0]
+*/
+@property (class, strong, readonly) VNPoint *zeroPoint;
+
+/*!
+@brief Returns a VNPoint object that is shifted by X and Y offsets of the vector
+*/
++ (VNPoint*)pointByApplyingVector:(VNVector*)vector toPoint:(VNPoint*)point;
+
+
+/*!
+@brief Returns calculated distance between two VNPoint objects
+*/
++ (double)distanceBetweenPoint:(VNPoint*)point1 point:(VNPoint*)point2;
+
+
+/*!
+@brief Initializes a VNPoint object from X and Y coordinates
+*/
+- (instancetype)initWithX:(double)x y:(double)y NS_DESIGNATED_INITIALIZER;
+
+/*!
+@brief Initializes a VNPoint object from CGPoint
+*/
+- (instancetype)initWithLocation:(CGPoint)location;
+
+
+/*!
+@brief Returns X and Y coordinate of the point, as CGPoint type, with respect to the Origin of the coordinate system the point is defined in
+*/
+@property (readonly) CGPoint location;
+
+/*!
+@brief Returns X coordinate of the point with respect to the Origin of the coordinate system the point is defined in
+*/
+@property (readonly) double x;
+
+/*!
+@brief Returns Y coordinate of the point with respect to the Origin of the coordinate system the point is defined in
+*/
+@property (readonly) double y;
+
+@end
+
+
+
+
+
+/*!
+@class VNVector
+@brief VNVector is a two-dimensional vector represented its X and Y axis projections. Once cretaed, VNVector objects are immutable.
+*/
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNVector : NSObject<NSCopying, NSSecureCoding>
+
+/*!
+@brief Returns a VNVector object with zero length. Theta for zeroVector is not defined (NaN)
+*/
+@property (class, strong, readonly) VNVector *zeroVector;
+
+/*!
+@brief Returns a vector that is normalized by preserving direction, such as |v|, or vector length = 1.0
+*/
++ (VNVector*)unitVectorForVector:(VNVector*)vector;
+
+/*!
+@brief Returns a vector that whose X and Y projections multiplied by a scalar value
+*/
++ (VNVector*)vectorByMultiplyingVector:(VNVector*)vector byScalar:(double)scalar;
+
+/*!
+@brief Adds two vectors v1 and v2 and returns a resulting vector v, such as v = v1 + v2
+*/
++ (VNVector *)vectorByAddingVector:(VNVector *)v1 toVector:(VNVector *)v2;
+
+/*!
+@brief Substructs vector v1 from v2 and returns a resulting vector v, such as v = v2 - v1
+*/
++ (VNVector *)vectorBySubtractingVector:(VNVector *)v1 fromVector:(VNVector *)v2;
+
+/*!
+@brief Caclulates a dot product (aka 'scalar product' or 'inner product') of two vectors v1 and v2 and returns dot product value
+*/
++ (double)dotProductOfVector:(VNVector *)v1 vector:(VNVector *)v2;
+
+
+/*!
+@brief Initializes a vector in Cartesian Coordinate space, using its X and Y axis projections
+*/
+- (instancetype)initWithXComponent:(double)x yComponent:(double)y NS_DESIGNATED_INITIALIZER;
+
+/*!
+@brief Initializes a vector in polar coordinate space, using R and Theta (radians), where R is the length of the vector and
+       Theta is the ange that the vector forms with the positive direction of X axis
+*/
+- (instancetype)initWithR:(double)r theta:(double)theta;
+
+/*!
+@brief Initializes a vector in Cartesian Coordinate space, using two VNPoints - the head and the tail of the vector
+*/
+- (instancetype)initWithVectorHead:(VNPoint*)head tail:(VNPoint*)tail;
+
+
+/*!
+@brief Signed projection on X-axis, or X component of the vector. Sign determines direction the vector is facing in X direction
+*/
+@property (readonly) double x;
+/*!
+@brief Signed projection on Y-axis, or Y component of the vector. Sign determines direction the vector is facing in Y direction
+*/
+@property (readonly) double y;
+
+/*!
+@brief Radius, or absolute value, or length of the vector
+*/
+@property (readonly) double r;
+
+/*!
+@brief Angle between vector direction and positive direction of X axis
+*/
+@property (readonly) double theta;
+
+/*!
+@brief Returns a length, or absolute value, of the vector
+*/
+@property (readonly) double length;
+
+/*!
+@brief Returns a length ^ 2 of a vector
+*/
+@property (readonly) double squaredLength;
+
+@end
+
+
+
+
+
+/*!
+@class VNCircle
+@brief VNCircle is two-dimensional circle represented by the center point 'center' and its radius 'radius'. Once cretaed, VNCircle objects are immutable.
+*/
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNCircle : NSObject<NSCopying, NSSecureCoding>
+
+/*!
+@brief Returns a VNCircle object with center at the Origin [0.0; 0.0] and zero radius
+*/
+@property (class, strong, readonly) VNCircle *zeroCircle;
+
+
+/*!
+@brief Initializes VNCircle object with given circle center and circle radius
+*/
+- (instancetype)initWithCenter:(VNPoint*)center radius:(double)radius NS_DESIGNATED_INITIALIZER;
+
+/*!
+@brief Initializes VNCircle object with given circle center and circle diameter
+*/
+- (instancetype)initWithCenter:(VNPoint*)center diameter:(double)diameter;
+
+
+/*!
+@brief Returns YES if the point is inside the circle, including the boundary
+*/
+- (BOOL)containsPoint:(VNPoint*)point;
+
+/*!
+@brief Returns YES if the point is within the ring bound by two circles [radius - delta; radius + delta]
+*/
+- (BOOL)containsPoint:(VNPoint*)point inCircumferentialRingOfWidth:(double)ringWidth;
+
+
+/*!
+@brief Returns circle center
+*/
+@property (strong, readonly) VNPoint *center;
+
+/*!
+@brief Returns circle radius
+*/
+@property (readonly) double radius;
+
+/*!
+@brief Returns circle diameter
+*/
+@property (readonly) double diameter;
+
+
+@end
+
+
+/*!
+ @brief The VNContour class is used for iterating over a the the contours returned in VNContoursObservation.
+ @discussion This class is non-serializable. Serialization is done on the observation. The indexPath can be used to retrieve this specific contour from the observation after deserialization.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNContour : NSObject<NSCopying, VNRequestRevisionProviding>
+
+- (instancetype) init NS_UNAVAILABLE;
+
+/*!
+ @brief The NSIndexPath of this contour.
+ */
+@property (readonly) NSIndexPath * indexPath;
+
+/*!
+ @brief The total number of child contours detected.
+ */
+@property (readonly) NSUInteger childContourCount;
+
+/*!
+ @brief An array of the child contours (i.e. contours that are enclosed by this  contour).
+ */
+@property (readonly) NSArray<VNContour *> * childContours;
+
+/*!
+ @brief Returns a VNContour object that is a child of this VNContour at the specified index.
+ @param childContourIndex The index into the childContours array.
+ @param error The error returned if the index is out of range.
+ @return The VNContour object at the spefiied index path.
+ */
+- (nullable VNContour *) childContourAtIndex:(NSUInteger)childContourIndex error:(NSError **)error;
+
+/*!
+ @brief The number of points for the contour.
+ */
+@property (readonly) NSUInteger pointCount;
+
+/*!
+ @brief The array of  points in normalized coordinates for the contour.
+ @discussion Provides the address of a buffer containing the array of CGPoints.  This buffer is owned by the target object and is guaranteed to exist as long as this VNContour instance exists.
+*/
+@property (readonly) simd_float2 const * normalizedPoints NS_RETURNS_INNER_POINTER;
+
+/*!
+ @brief The contour represented as a CGPath in normalized coordinates.
+ @details The path is owned by this object and therefore will be alive as long as the the observation is alive.
+ */
+@property (readonly) CGPathRef normalizedPath CF_RETURNS_NOT_RETAINED;
+
+/*!
+ @brief The aspect ratio of the contour from the original image aspect ration expressed as width/height
+ */
+@property (readonly) float aspectRatio;
+
+
+/*!
+ @brief Simplifies the contour to a polygon using a Ramer Douglas Peucker Algorithm
+ @discussion See https://en.wikipedia.org/wiki/Ramer–Douglas–Peucker_algorithm
+ @param epsilon Points that have a perpendicular distance to the line segment they are on that greather than epsilon are kept, others are eliminated.
+ @param error The error returned if a simplified contour cannot be created.
+ @return The VNContour object with a simplified polygon consisting of a subset of the points that defined the original VNContour.
+ */
+- (nullable VNContour *) polygonApproximationWithEpsilon:(float)epsilon 
+												   error:(NSError **)error;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h	2020-06-18 10:43:21.000000000 -0400
@@ -0,0 +1,95 @@
+//
+//  VNGeometryUtils.h
+//  Vision
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <simd/simd.h>
+
+#import <Vision/VNDefines.h>
+#import <Vision/VNTypes.h>
+#import <Vision/VNGeometry.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+@class VNContour;
+
+ 
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNGeometryUtils : NSObject
+
+/*!
+    @discussion    Calculates a bounding circle that includes a collection of points or a VNContour object. Note that because this is based on a geometric shape the aspect ratio is important when using normalized points.
+				   This takes the aspect ratio of the contour into account when using a VNContour as an input. 
+				   boundingCircleForPoints and boundingCircleForSIMDPoints assume that the aspect ratio is correctly applied to the points.
+
+    @param    contour          A contour around which to find the bounding circle.
+    
+    @param    points            A collection of points around which to find the bounding circle.
+
+    @param    pointCount   Number of points in points
+
+    @param    contour          VNContour object whose bounding circle needs to be calculated
+
+    @param    error              An output parameter, populated only in case of algorithmic failure
+
+    @return the VNCircle object describing the bounding circle or nil, if the algorithm failed. The latter case is accompanied by populating an 'error' output parameter
+*/
++ (nullable VNCircle*)boundingCircleForContour:(VNContour*)contour
+                                         error:(NSError**)error;
++ (nullable VNCircle*)boundingCircleForPoints:(NSArray<VNPoint*>*)points
+                                        error:(NSError**)error;
++ (nullable VNCircle*)boundingCircleForSIMDPoints:(simd_float2 const *)points
+                                       pointCount:(NSUInteger)pointCount
+                                            error:(NSError**)error;
+
+
+/*!
+    @discussion    Calculates a closed contour area using Green's theorem. The contour is represented by a set of points in VNContour object,
+                   It's important to note that a random set of points, or a contour with self-crossing edges will likely produce undefined results
+				   Note that because this is based on a geometric shape the aspect ratio is important when using normalized points.
+				   This takes the aspect ratio of the contour into account when using a VNContour as an input. 
+
+    @param    area                   Output parameter to be populated with calculated contour area
+
+    @param    contour             A VNContour object whose area is being calculated
+    
+    @param    orientedArea  If true, returns signed area - positive for CCW oriented contours and negative for CW oriented contours.
+                           If false, returned area is always positive.
+
+    @param    error                 An output parameter, populated only in case of algorithmic failure
+
+    @return Area calculation status, YES indicates success, NO - failure. The failure case is accompanied by populating an 'error' output parameter
+*/
++ (BOOL)calculateArea:(double*)area
+           forContour:(VNContour*)contour
+         orientedArea:(BOOL)orientedArea
+                error:(NSError**)error;
+
+
+/*!
+    @discussion    Calculates perimeter, or a sum of all arc-lengths (edges), of a closed contour. The contour is represented by a set of points in VNContour object.
+				   Note that because this is based on a geometric shape the aspect ratio is important when using normalized points.
+				   This takes the aspect ratio of the contour into account when using a VNContour as an input.
+
+    @param    perimeter      Output parameter to be populated with calculated contour perimeter
+
+    @param    contour          A VNContour object whose perimeter is being calculated
+
+    @param    error              An output parameter, populated only in case of algorithmic failure
+
+    @return Perimeter calculation status, YES indicates success, NO - failure. The failure case is accompanied by populating an 'error' output parameter
+*/
++ (BOOL)calculatePerimeter:(double*)perimeter
+                forContour:(VNContour*)contour
+                     error:(NSError**)error;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2020-03-06 13:48:13.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2020-06-18 10:47:14.000000000 -0400
@@ -8,9 +8,12 @@
 #import <Foundation/Foundation.h>
 #import <CoreVideo/CVPixelBuffer.h>
 #import <CoreML/CoreML.h>
+#import <CoreMedia/CoreMedia.h>
 #import <simd/simd.h>
 
 #import <Vision/VNTypes.h>
+#import <Vision/VNGeometry.h>
+#import <Vision/VNDetectedPoint.h>
 #import <Vision/VNRequestRevisionProviding.h>
 
 
@@ -27,7 +30,6 @@
 @class VNFaceLandmarks2D;
 
 
-
 /*!
  @class VNObservation
  @brief VNObservation describes the results of performing a VNRequest. The result has a confidence score. The different types of requests will create different subclasses of VNObservation to return their results in properties of those subclasses.
@@ -47,6 +49,12 @@
  */
 @property (readonly, nonatomic, assign) VNConfidence confidence;
 
+/*!
+ * @brief The duration of the observation reporting when first detected and how long it is valid.
+ * @discussion The duration of the observation when used with a sequence of buffers. If a request does not support a timeRange or the timeRange is not known, the start time and duration will be set to 0.
+ */
+@property (readonly, nonatomic, assign) CMTimeRange timeRange API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
 @end
 
 
@@ -85,8 +93,10 @@
 @interface VNFaceObservation: VNDetectedObjectObservation
 
 /*!
- @brief create a new VNFaceObservation with a normalized bounding box, roll and yaw
- @discussion If you're creating your bounding box without using Vision, set the requestRevision to VNRequestRevisionUnspecified
+ @brief Create a new VNFaceObservation with a normalized bounding box, roll and yaw.
+ @param requestRevision The revision of the VNDetectFaceRectanglesRequest that provided the bounding box.  If this observation is being created with data that did not originate from a Vision request, this parameter should be VNRequestRevisionUnspecified.
+ @param roll The roll angle of the face, reported in radians.  A positive angle corresponds to counterclockwise direction, range [-Pi, Pi). If no roll information is avilable, this parameter should be nil.
+ @param yaw The yaw angle of the face, reported in radians.  A positive angle corresponds to counterclockwise direction, range [-Pi/2, Pi/2). If no yaw information is avilable, this parameter should be nil.
  */
 + (instancetype)faceObservationWithRequestRevision:(NSUInteger)requestRevision boundingBox:(CGRect)boundingBox roll:(nullable NSNumber *)roll yaw:(nullable NSNumber *)yaw API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
 
@@ -220,7 +230,7 @@
  @brief The resulting image from a request like VNCoreMLRequest where the model produces an image as an output.
  
  */
-@property (readonly, nonatomic) CVPixelBufferRef pixelBuffer;
+@property (readonly, nonatomic) CVPixelBufferRef pixelBuffer CF_RETURNS_NOT_RETAINED;
 
 /*!
  @brief The name used in the model description of the CoreML model that produced this observation allowing to correlate the observation back to the output of the model. This can be nil if the observation is not the result of a VNCoreMLRequest operation.
@@ -252,6 +262,35 @@
 
 
 /*!
+ @class VNTrajectoryObservation
+ @superclass VNObservation
+ @brief The VNTrajectoryObservation describes a detected trajectory with the points on the trajectory and the equation describing the trajectory. The observation also reprorts the duration describing when the trajectory was first detected (which will be in the past).
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNTrajectoryObservation : VNObservation
+
+/*!
+@brief The centroids of the contour being detected along the trajectory.
+@details These are the unprocessed centroid points of the detected contour that is tracked on the trajectory. The points may be slightly off the ideal trajectory as these are the measured points that fall within the allowed tolerance. The maximum number or past points is limited by the maximum trajectory length set in the request.
+*/
+@property (readonly, nonatomic, copy) NSArray<VNPoint *> *detectedPoints;
+/*!
+@brief The centroids of  the calculated trajectory from the detected points.
+@details These are the calculated centroid points along the ideal trajectory described by the parabolic equation. The equation and the projected points of the detected trajectory get refined over time. The maximum number of cached points is limited by the maximum points needed to describe the trajectory together with the parabolic equation.
+*/
+@property (readonly, nonatomic, copy) NSArray<VNPoint *> *projectedPoints;
+/*!
+@brief The coefficients of the parabolic equation (y = a*x^2 + b*x + c).
+@details This equation describes the parabola on which the detected contour is traveling. The equation and the projected points get refined over time of the detected trajectory.
+*/
+@property (readonly, nonatomic) simd_float3 equationCoefficients;
+
+
+
+@end
+
+
+/*!
  @class VNTextObservation
  @superclass VNDetectedObjectObservation
  @brief VNTextObservation Describes a text area detected by the VNRequestNameDetectTextRectangles request.
@@ -435,4 +474,113 @@
 @end
 
 
+#pragma mark - VNContoursObservation
+
+@class VNContour;
+
+/*!
+ @brief An observation that provides all the detected contours in an image
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNContoursObservation : VNObservation
+
+/*!
+ @brief The total number of contours detected.
+ @details This value can be used to determine the number of indices available for calling contourAtIndex.
+ */
+@property (readonly) NSUInteger contourCount;
+
+/*!
+ @brief Returns the VNContour object at the specified index, irrespective of hierarchy.
+ @param contourIndex The index of the contour to request. Valid values are in the range of 0 to the value of the contourCount property minus 1, [0 ... contourCount-1].
+ @param error The error returned if the index path is out of range.
+ @return The detected VNContour at the specified index without regard to hierarchy.
+ */
+- (nullable VNContour *) contourAtIndex:(NSUInteger)contourIndex error:(NSError **)error;
+
+/*!
+ @brief An array of the top level contours (i.e. contours that are not enclosed inside another contour),.
+ @details This array constitutes the top of the contour hierarchy. Each contour object can be further iterated to determine its children.
+ @see VNContour for more information.
+ */
+@property (readonly) NSArray<VNContour *> * topLevelContours;
+
+/*!
+ @brief Returns the VNContour object at the specified index path.
+ @details Use the indexPath property from a VNContour instance to pass to this method.
+ @param indexPath The index path is the heirarchical path to the contour.
+ @param error The error returned if the index path is out of range.
+ @return The VNContour object at the specified index path.
+*/
+- (nullable VNContour *) contourAtIndexPath:(NSIndexPath *)indexPath error:(NSError **)error;
+
+/*!
+ @brief All the contours represented as a CGPath in normalized coordinates.
+ @details The path is owned by the observation and therefore will be alive as long as the the observation is alive.
+ */
+@property (readonly) CGPathRef normalizedPath CF_RETURNS_NOT_RETAINED;
+
+@end
+
+
+#pragma mark ---- VNRecognizedPointsObservation ----
+
+/*!
+ @class VNRecognizedPointsObservation
+ @superclass VNObservation
+ @brief VNRecognizedPointsObservation is a request result detailing points in an image.
+ @discussion Is the result of requests that detect points of interest like VNDetectHumanBodyPoseRequest or VNDetectHumanHandPoseRequest.
+ 
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNRecognizedPointsObservation : VNObservation
+
+VN_EXPORT VNRecognizedPointGroupKey const VNRecognizedPointGroupKeyAll;
+
+
+- (instancetype) init NS_UNAVAILABLE;
+
+
+/*!
+ @brief The availableGroupKeys property retruns all of the point group labels usable with the observation
+ */
+@property (readonly) NSArray<VNRecognizedPointGroupKey>* availableGroupKeys;
+
+
+/*!
+@brief    Obtains the grouping of normalized recognized points.
+ 
+@discussion A dictionary that maps a landmark region key name to the corresponding VNIdentifiedPoint, which represents the normalized landmark point and its confidence.
+
+@return the dictionary of key-region points.
+*/
+- (nullable NSDictionary<VNRecognizedPointKey, VNRecognizedPoint*>*) recognizedPointsForGroupKey:(VNRecognizedPointGroupKey)groupKey error:(NSError**)error;
+
+
+
+/*!
+@brief    Returns the grouping of normalized point coordinates and confidences in an MLMultiArray format.
+ 
+@discussion A MLMultiArray that contains the raw data output of the returned points in the form (x coordinate, y coordinate, confidence) in the format expected by CreateML action recognition models.
+            The datatype of the elements in the array is double and the dimensions are [1, 3, # of possible points].  If a point expected is not found, the MLMultiArray will be populated with 0s
+
+@return the MLMultiArray representation of key-region points.
+*/
+- (nullable MLMultiArray*) keypointsMultiArrayAndReturnError:(NSError**)error;
+
+
+@end
+
+
+
+API_DEPRECATED_WITH_REPLACEMENT("Use VNRecognizedPointsObservation instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0))
+@interface VNIdentifiedPointsObservation : VNRecognizedPointsObservation
+
+- (nullable NSDictionary<VNRecognizedPointKey, VNRecognizedPoint*>*) identifiedPointsForGroupKey:(VNRecognizedPointGroupKey)groupKey error:(NSError**)error
+				API_DEPRECATED_WITH_REPLACEMENT("Use -[VNRecognizedPointsObservation recognizedPointsForGroupKey:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+@end
+
+
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h	2020-03-06 13:48:13.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h	2020-06-18 10:47:14.000000000 -0400
@@ -67,5 +67,8 @@
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
 static const NSUInteger VNRecognizeTextRequestRevision1 = 1;
 
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+static const NSUInteger VNRecognizeTextRequestRevision2 = 2;
+
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2020-05-02 22:40:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2020-06-18 10:48:40.000000000 -0400
@@ -15,6 +15,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreVideo/CVPixelBuffer.h>
 #import <ImageIO/ImageIO.h>
+#import <CoreMedia/CoreMedia.h>
 
 #import <Vision/VNDefines.h>
 #import <Vision/VNRequest.h>
@@ -45,6 +46,7 @@
      0	0	1
      fx and fy are the focal length in pixels. For square pixels, they will have the same value.
      ox and oy are the coordinates of the principal point. The origin is the upper left of the frame.
+ @note When using a CMSampleBuffer as an input and that sample buffer has camera intrinsics attached to it, Vision will use the camera intrinsic from there unless overwritten by passing in as an explicit option which will take precedence.
 
  */
 VN_EXPORT VNImageOption const VNImageOptionCameraIntrinsics API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
@@ -178,6 +180,31 @@
 
 
 /*!
+ @brief initWithCMSampleBuffer:options creates a VNImageRequestHandler to be used for performing requests against the image buffer contained in the CMSampleBufferRef
+ 
+ @param sampleBuffer A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain an imageBuffer, be valid and ready.
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @note CMSampleBuffers can contain metadata like the camera intrinsics that will be used by algorithms supporting it unless overwritten by the options.
+ 
+ */
+- (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options;
+
+
+/*!
+ @brief initWithCMSampleBuffer:options creates a VNImageRequestHandler to be used for performing requests against the image buffer contained in the CMSampleBufferRef
+ 
+ @param sampleBuffer A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain an imageBuffer, be valid and ready.
+ @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @note CMSampleBuffers can contain metadata like the camera intrinsics that will be used by algorithms supporting it unless overwritten by the options.
+
+ @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
+ 
+ */
+- (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
+
+
+/*!
  @brief performRequests schedules one or more VNRequests to be performed. The function returns once all requests have been finished.
  
  @discussion The results of the VNRequests as well any possible errors of the individual requests are reported in the VNRequests results and error properties.
@@ -337,7 +364,35 @@
  */
 - (BOOL)performRequests:(NSArray<VNRequest *> *)requests onImageData:(NSData*)imageData orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
 
+
+/*!
+     @brief Perform requests on the image buffer contained in the CMSampleBufferRef.
+
+	@param	requests		The VNRequests to be performed on the image.
+
+	@param	sampleBuffer	A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain an imageBuffer, be valid and ready.
+
+	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
+ */
+- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCMSampleBuffer:(CMSampleBufferRef)sampleBuffer error:(NSError **)error;
+
+
+/*!
+     @brief Perform requests on the image buffer contained in the CMSampleBufferRef.
+     
+	@param	requests		The VNRequests to be performed on the image.
+     
+	@param	sampleBuffer	A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain an imageBuffer, be valid and ready.
+     
+	@param	orientation		The orientation of the image.
+     
+	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
+ */
+- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
+
 @end
 
 
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h	2020-06-18 10:47:14.000000000 -0400
@@ -0,0 +1,49 @@
+//
+//  VNStatefulRequest.h
+//  Vision
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Vision/VNRequest.h>
+#import <Vision/VNRequestHandler.h>
+
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+    @brief A request that builds evidence over time. This means that the request has to be reused from frame to frame. The request requires the use of CMSampleBuffers with timestamps as input. Otherwise a VNErrorTimeStampNotFound error will be returned. VNStatefulRequest is used as a base class to other requests no objects of the type of this request should be created directly.
+*/
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNStatefulRequest : VNImageBasedRequest
+
+- (instancetype) init  NS_UNAVAILABLE;
+- (instancetype) initWithCompletionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_UNAVAILABLE;
+
+/*!
+    @brief Create a new video based request 
+    
+    @param completionHandler    The block to be invoked after the request has completed its processing. The completion handler gets executed on the same dispatch queue as the request being executed.
+    @param frameAnalysisSpacing      The reciprocal of maximum rate at which buffers will be processed. The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of of the time stamps of the samplebuffers being processed. This property is for instance useful to throttle the processing on.
+*/
+
+- (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+
+/*!
+@brief The minimum number of frames that the request has to process on before reporting back any observation. This information is provided by the request once initialized with its required paramters.
+@discussion Video based request often need a minimum number of frames before they can report back any observation. An example would be that a movement detection requires at least 5 frames to be detected. The minimumLatencyFrameCount for that request would report 5 and only after 5 frames have been processed an observation would be returned in the results. This latency is indicative of how responsive a request is in respect to the incoming data.
+*/
+
+@property (readonly) NSUInteger minimumLatencyFrameCount;
+
+/*!
+ @brief The reciprocal of maximum rate at which buffers will be processed.
+ @discussion The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of of the time stamps of the samplebuffers being processed. This property is for instance useful to throttle the processing on.
+ */
+@property (readonly) CMTime     requestFrameAnalysisSpacing;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2020-05-02 22:37:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2020-06-18 10:43:21.000000000 -0400
@@ -11,6 +11,7 @@
 #import <Vision/VNRequestHandler.h>
 
 
+
 NS_ASSUME_NONNULL_BEGIN
 
 @class CIImage;
@@ -250,6 +251,51 @@
 - (instancetype) initWithTargetedImageData:(NSData *)imageData orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 
+
+#pragma mark • Targeting CMSampleBuffer
+
+
+/*!
+    @brief Create a new request with a targeted CMSampleBuffer.
+    
+    @param sampleBuffer            The CMSampleBuffer of which the imagebuffer will be used.
+    @param    options                A dictionary with options specifying auxiliary information for the image.
+*/
+- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options;
+
+
+/*!
+    @brief Create a new request with a targeted CMSampleBuffer.
+    
+    @param sampleBuffer            The CMSampleBuffer of which the imagebuffer will be used.
+    @param    options                A dictionary with options specifying auxiliary information for the image.
+    @param    completionHandler    The block that is invoked when the request has been performed.
+*/
+- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+
+
+/*!
+    @brief Create a new request with a targeted CMSampleBuffer.
+    
+    @param sampleBuffer            The CMSampleBuffer of which the imagebuffer will be used.
+    @param    orientation            The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+    @param    options                A dictionary with options specifying auxiliary information for the image.
+*/
+- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
+
+
+/*!
+    @brief Create a new request with a targeted CMSampleBuffer.
+    
+    @param sampleBuffer            The CMSampleBuffer of which the imagebuffer will be used.
+    @param    orientation            The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+    @param    options                A dictionary with options specifying auxiliary information for the image.
+    @param    completionHandler    The block that is invoked when the request has been performed.
+*/
+- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+
+
+
 @end
 
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h	2020-02-29 03:33:57.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h	2020-06-18 10:47:14.000000000 -0400
@@ -42,12 +42,26 @@
 
 	@param	imageHeight				The pixel height of the image.
 
-	@return the point in normalized coordinates.
+	@return the point in image coordinates.
 */
 VN_EXPORT CGPoint VNImagePointForNormalizedPoint(CGPoint normalizedPoint, size_t imageWidth, size_t imageHeight) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
 
 /*!
+ @discussion    Returns a point in normalized coordinate space that is projected from a point in a image coordinates
+ 
+ @param    imagePoint                  The point in image coordinate space.
+ 
+ @param    imageWidth                  The pixel width of the image.
+ 
+ @param    imageHeight                The pixel height of the image.
+ 
+ @return the point in normalized coordinates.
+ */
+VN_EXPORT CGPoint VNNormalizedPointForImagePoint(CGPoint imagePoint, size_t imageWidth, size_t imageHeight) API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+
+/*!
 	@discussion	Returns a rectangle in (possibly non-integral) image coordinates that is projected from a rectangle in a normalized coordinate space.
 
 	@param	normalizedRect			The rectangle in the normalized coordinate space of [0..1].
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h	2020-06-18 10:42:04.000000000 -0400
@@ -0,0 +1,88 @@
+//
+//  VNVideoProcessor.h
+//  Vision
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Vision/VNDefines.h>
+#import <Vision/VNRequest.h>
+#import <CoreMedia/CoreMedia.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @brief Options keys passed into the VNVideoProcessor with a request to determine how the request is performed such as every n-frames or other time intervals.
+*/
+typedef NSString * VNVideoProcessingOption NS_STRING_ENUM API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/*!
+ @const      VNVideoProcessingOptionFrameCadence
+ @abstract   An NSNumber identifying that a request should be performed at that specified cadence (every n-th frame).
+ */
+
+VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionFrameCadence API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/*!
+@const      VNVideoProcessingOptionTimeInterval
+@abstract   An NSNumber identifying that a request should be performed every n-seconds or fractions thereof. The exact timing can be different based on the timebase of the asset.
+*/
+
+VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionTimeInterval API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+@interface VNVideoProcessor : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+@brief initWithURL:options creates a VNVideoProcessor to be used for performing requests against a video asset specified by it's URL
+
+@param assetURL A URL pointing at a video asset on which the requests will be performed. The video format has to be supported by AVFoundation.
+*/
+- (instancetype)initWithURL:(NSURL*)assetURL;
+
+/*!
+@brief Add a VNRequest with the specified configuration to be performed on the video
+ 
+@param request The VNRequest to be added to the processing queue. If added from within a completionHandler, it will be processed on the same frame that is currently processed.
+@param configuration Dictionary containing request configuration
+@param error Returns an error that happened during scheduling of the requests. Check individual requests results and errors for their respective success and failures. This parameter is optional.
+@return Returns true if all requests were scheduled and performed. Check individual requests results and errors for their respective success and failures.
+@note   The VNRequest must have completion handler set otherwise no results can be returned.
+ */
+- (BOOL)addRequest:(VNRequest*)request withProcessingOptions:(NSDictionary<VNVideoProcessingOption, id> *)configuration error:(NSError **)error;
+
+
+/*!
+@brief Remove a VNRequest from the video processor, which means it won't be performed anymore.
+ 
+@param request The VNRequest to be removed.
+@param error Returns an error that happened during processing of the request, such as if the request was not found in the processing queue. This parameter is optional.
+@return Returns true if the request was found and removed from the processing pipeline.
+*/
+- (BOOL)removeRequest:(VNRequest*)request error:(NSError **)error;
+
+
+/*!
+@brief Processes the video over the specified timerange. This call is synchronous and only returns after the video is processed through its duration or an error prevented the processing. Therefore this call is best performed on a separate dispatch queue.
+ 
+@param timeRange  Start and duration of the timerange within video to process. If the duration is longer than the video such as CMTimeInfinite the processing stops at the end of the video.
+@param error Returns an error that happened during the starting of the processing queue (for instance if the time range is not valid for the video asset). This parameter is optional.
+@return Returns true if the processing was successfully started.
+@note   The intersection of the CMTimeRangeMake(start, duration) and CMTimeRangeMake(kCMTimeZero, asset.duration)
+     will determine the timerange of the video to process
+ */
+- (BOOL)analyzeWithTimeRange:(CMTimeRange)timeRange error:(NSError **)error;
+
+
+/*!
+@brief Cancel the processing of the video. This can return before the last request has completed.
+ */
+- (void)cancel;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h	2020-03-06 13:48:13.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h	2020-06-18 10:47:14.000000000 -0400
@@ -36,8 +36,15 @@
 #import <Vision/VNTrackRectangleRequest.h>
 #import <Vision/VNDetectHumanRectanglesRequest.h>
 #import <Vision/VNRecognizeAnimalsRequest.h>
-#import <Vision/VNDeprecated.h>
-
+#import <Vision/VNGenerateOpticalFlowRequest.h>
+#import <Vision/VNVideoProcessor.h>
+#import <Vision/VNDetectedPoint.h>
+#import <Vision/VNDetectHumanBodyPoseRequest.h>
+#import <Vision/VNDetectHumanHandPoseRequest.h>
+#import <Vision/VNDetectContoursRequest.h>
+#import <Vision/VNGeometry.h>
+#import <Vision/VNGeometryUtils.h>
+#import <Vision/VNDetectTrajectoriesRequest.h>
 
 /* The version of the Vision framework */
 VN_EXPORT double VNVisionVersionNumber API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));

```