#Vision.framework
https://github.com/xamarin/xamarin-macios/pull/9523

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h	2020-07-01 15:08:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h	2020-07-16 19:34:42.000000000 -0400
@@ -16,7 +16,7 @@
 
  @discussion This request will produce a VNContoursObservation which describes the contours.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNDetectContoursRequest : VNImageBasedRequest
 
 /*!
@@ -40,7 +40,7 @@
 @end
 
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 static const NSUInteger VNDetectContourRequestRevision1 = 1;
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h	2020-07-01 15:08:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h	2020-07-16 19:34:43.000000000 -0400
@@ -27,7 +27,7 @@
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
 static const NSUInteger VNDetectFaceCaptureQualityRequestRevision1 = 1;
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 static const NSUInteger VNDetectFaceCaptureQualityRequestRevision2 = 2;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h	2020-07-01 15:08:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h	2020-07-17 21:42:37.000000000 -0400
@@ -12,47 +12,47 @@
 NS_ASSUME_NONNULL_BEGIN
 
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNose API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNose API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEye API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEye API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEye API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEye API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEar API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEar API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftShoulder API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightShoulder API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNeck API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNeck API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftElbow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightElbow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftElbow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightElbow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftWrist API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightWrist API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftHip API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightHip API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRoot API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftHip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightHip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRoot API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftKnee API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightKnee API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftKnee API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightKnee API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftAnkle API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightAnkle API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftAnkle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightAnkle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyFace API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // This will be nose, eyes, and ears
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyTorso API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // This will be shoulders, neck and hips
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftArm API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // This will be shoulders, elbows, and wrists
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightArm API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // Same as above
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftLeg API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // This will be ankles, knees, and hips
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightLeg API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // Same as above
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyFace API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // This will be nose, eyes, and ears
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyTorso API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // This will be shoulders, neck and hips
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftArm API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // This will be shoulders, elbows, and wrists
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightArm API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // Same as above
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftLeg API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // This will be ankles, knees, and hips
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightLeg API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // Same as above
 
 
 /*!
  @brief Classifies body pose and returns results in -bodyLandmarks property of VNRecognizedPointsObservation.
  The -bodyLandmarks property is a collection of key-value pairs that maps a hand region name to it's normalized coordinate location in an image and gives it a confidence score in a range [0, 1].
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNDetectHumanBodyPoseRequest : VNImageBasedRequest
 
 + (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error;
@@ -61,15 +61,15 @@
 
 
 + (nullable NSArray<VNRecognizedPointKey>*) supportedIdentifiedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointKeysForRevision:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointKeysForRevision:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 + (nullable NSArray<VNRecognizedPointGroupKey>*) supportedIdentifiedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointGroupKeysForRevision:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointGroupKeysForRevision:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 @end
 
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 static const NSUInteger VNDetectHumanBodyPoseRequestRevision1 = 1;
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2020-07-01 15:10:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2020-07-16 19:36:15.000000000 -0400
@@ -13,49 +13,49 @@
 NS_ASSUME_NONNULL_BEGIN
 
 
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyWrist API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!Finger Joints Anatomy Keys
  *  Finger Joints Anatomy Keys follow definitions from: https://handcare.assh.org/Anatomy/Joints
 */
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbCMC API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbMP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexMCP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexPIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexDIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleMCP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddlePIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleDIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingMCP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingPIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingDIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleMCP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittlePIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleDIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleTIP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyThumb API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyMiddleFinger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyIndexFinger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyRingFinger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyLittleFinger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbCMC API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbMP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexPIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddlePIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingPIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittlePIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyThumb API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyMiddleFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyIndexFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyRingFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyLittleFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /*!
  @brief Classifies hand pose and returns results in -handLandmarks property of VNRecognizedPointsObservation.
  The -handLandmarks property is a collection of key-value pairs that maps a hand region name to it's normalized coordinate location in an image and gives it a confidence score in a range [0, 1].
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNDetectHumanHandPoseRequest : VNImageBasedRequest
 
 + (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error;
@@ -64,10 +64,10 @@
 
 
 + (nullable NSArray<VNRecognizedPointKey>*) supportedIdentifiedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointKeysForRevision:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointKeysForRevision:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 + (nullable NSArray<VNRecognizedPointGroupKey>*) supportedIdentifiedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointGroupKeysForRevision:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointGroupKeysForRevision:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 /*!
 	@brief Defines an upper bounds to the maximum number of hands that will be processed for key points in an image.
@@ -79,7 +79,7 @@
 @end
 
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 static const NSUInteger VNDetectHumanHandPoseRequestRevision1 = 1;
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h	2020-07-01 15:08:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h	2020-07-16 19:34:42.000000000 -0400
@@ -16,7 +16,7 @@
     
     @discussion This request detects objects moving and (once their path follows the constraint of a parabola), a VNTrajectoryObservation will be returned with the detected points and the equation describing the parabola. 
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNDetectTrajectoriesRequest : VNStatefulRequest
 
 
@@ -53,6 +53,6 @@
 NS_ASSUME_NONNULL_END
 
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 static const NSUInteger VNDetectTrajectoriesRequestRevision1 = 1;
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h	2020-07-01 15:08:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h	2020-07-16 19:34:43.000000000 -0400
@@ -20,7 +20,7 @@
  @class VNDetectedPoint
  @brief VNPoint is a tuple of a single normalized point in an image and a confidence. It should be noted that VNPoint is not intended as an overall replacement of CGPoint or NSPoint or vec2 but is used by observations that detect points of interest.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNDetectedPoint : VNPoint
 
 - (instancetype) init NS_UNAVAILABLE;
@@ -38,7 +38,7 @@
  @brief An extension of VNPoint that gives the point a label. It should be noted that VNPoint is not intended as an overall replacement of CGPoint or NSPoint or vec2 but is used by observations that detect labeled points of interest.
         The observation that takes advantage of this class is VNRecognizedPointsObservation.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNRecognizedPoint : VNDetectedPoint
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h	2020-07-01 15:08:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h	2020-07-16 19:34:42.000000000 -0400
@@ -31,5 +31,5 @@
     VNErrorInvalidModel,
     VNErrorUnsupportedRevision API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0)),
     VNErrorDataUnavailable  API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)),
-    VNErrorTimeStampNotFound  API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+    VNErrorTimeStampNotFound  API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 };
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h	2020-07-01 15:08:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h	2020-07-16 19:34:42.000000000 -0400
@@ -33,7 +33,7 @@
                 Optical flow requests are very resource intensive, so it is recommended that only one request at a time be created and that the handler
                 where the request was issued be released immediately after generating optical flows.
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNGenerateOpticalFlowRequest : VNTargetedImageRequest
 
 /*!
@@ -49,7 +49,7 @@
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 static const NSUInteger VNGenerateOpticalFlowRequestRevision1 = 1;
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h	2020-06-11 23:34:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h	2020-07-17 21:42:37.000000000 -0400
@@ -22,7 +22,7 @@
  @class VNPoint
  @brief VNPoint represents a single, two-dimensional point in an image. Once cretaed, VNPoint objects are immutable.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNPoint : NSObject<NSCopying, NSSecureCoding>
 
 /*!
@@ -78,7 +78,7 @@
 @class VNVector
 @brief VNVector is a two-dimensional vector represented its X and Y axis projections. Once cretaed, VNVector objects are immutable.
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNVector : NSObject<NSCopying, NSSecureCoding>
 
 /*!
@@ -168,7 +168,7 @@
 @class VNCircle
 @brief VNCircle is two-dimensional circle represented by the center point 'center' and its radius 'radius'. Once cretaed, VNCircle objects are immutable.
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNCircle : NSObject<NSCopying, NSSecureCoding>
 
 /*!
@@ -222,7 +222,7 @@
  @brief The VNContour class is used for iterating over a the the contours returned in VNContoursObservation.
  @discussion This class is non-serializable. Serialization is done on the observation. The indexPath can be used to retrieve this specific contour from the observation after deserialization.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNContour : NSObject<NSCopying, VNRequestRevisionProviding>
 
 - (instancetype) init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h	2020-07-01 15:12:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h	2020-07-16 19:34:42.000000000 -0400
@@ -20,7 +20,7 @@
 @class VNContour;
 
  
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNGeometryUtils : NSObject
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2020-07-01 15:10:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2020-07-17 21:42:36.000000000 -0400
@@ -53,7 +53,7 @@
  * @brief The duration of the observation reporting when first detected and how long it is valid.
  * @discussion The duration of the observation when used with a sequence of buffers. If a request does not support a timeRange or the timeRange is not known, the start time and duration will be set to 0.
  */
-@property (readonly, nonatomic, assign) CMTimeRange timeRange API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (readonly, nonatomic, assign) CMTimeRange timeRange API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 @end
 
@@ -266,7 +266,7 @@
  @superclass VNObservation
  @brief The VNTrajectoryObservation describes a detected trajectory with the points on the trajectory and the equation describing the trajectory. The observation also reprorts the duration describing when the trajectory was first detected (which will be in the past).
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNTrajectoryObservation : VNObservation
 
 /*!
@@ -481,7 +481,7 @@
 /*!
  @brief An observation that provides all the detected contours in an image
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNContoursObservation : VNObservation
 
 /*!
@@ -532,7 +532,7 @@
  @discussion Is the result of requests that detect points of interest like VNDetectHumanBodyPoseRequest or VNDetectHumanHandPoseRequest.
  
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNRecognizedPointsObservation : VNObservation
 
 VN_EXPORT VNRecognizedPointGroupKey const VNRecognizedPointGroupKeyAll;
@@ -542,9 +542,15 @@
 
 
 /*!
- @brief The availableGroupKeys property retruns all of the point group labels usable with the observation
+ @brief The availableKeys property returns all of the point keys usable with the observation
  */
-@property (readonly) NSArray<VNRecognizedPointGroupKey>* availableGroupKeys;
+@property (readonly, copy) NSArray<VNRecognizedPointKey>* availableKeys;
+
+
+/*!
+ @brief The availableGroupKeys property returns all of the point group labels usable with the observation
+ */
+@property (readonly, copy) NSArray<VNRecognizedPointGroupKey>* availableGroupKeys;
 
 
 /*!
@@ -557,6 +563,16 @@
 - (nullable NSDictionary<VNRecognizedPointKey, VNRecognizedPoint*>*) recognizedPointsForGroupKey:(VNRecognizedPointGroupKey)groupKey error:(NSError**)error;
 
 
+/*!
+@brief    Obtains a specific normalized recognize point.
+
+@param pointKey The key specifying the desired recognized point.
+@param error The error returned if the point could not be obtained.
+@return the recognized point, or nil if the specific point is not defined.
+*/
+- (nullable VNRecognizedPoint*) recognizedPointForKey:(VNRecognizedPointKey)pointKey error:(NSError**)error;
+
+
 
 /*!
 @brief    Returns the grouping of normalized point coordinates and confidences in an MLMultiArray format.
@@ -573,11 +589,11 @@
 
 
 
-API_DEPRECATED_WITH_REPLACEMENT("Use VNRecognizedPointsObservation instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0))
+API_DEPRECATED_WITH_REPLACEMENT("Use VNRecognizedPointsObservation instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0))
 @interface VNIdentifiedPointsObservation : VNRecognizedPointsObservation
 
 - (nullable NSDictionary<VNRecognizedPointKey, VNRecognizedPoint*>*) identifiedPointsForGroupKey:(VNRecognizedPointGroupKey)groupKey error:(NSError**)error
-				API_DEPRECATED_WITH_REPLACEMENT("Use -[VNRecognizedPointsObservation recognizedPointsForGroupKey:error:] instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+				API_DEPRECATED_WITH_REPLACEMENT("Use -[VNRecognizedPointsObservation recognizedPointsForGroupKey:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 @end
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h	2020-07-01 15:08:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h	2020-07-16 19:34:42.000000000 -0400
@@ -67,7 +67,7 @@
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
 static const NSUInteger VNRecognizeTextRequestRevision1 = 1;
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 static const NSUInteger VNRecognizeTextRequestRevision2 = 2;
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2020-07-01 15:12:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2020-07-17 06:24:14.000000000 -0400
@@ -187,7 +187,7 @@
  @note CMSampleBuffers can contain metadata like the camera intrinsics that will be used by algorithms supporting it unless overwritten by the options.
  
  */
-- (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options;
+- (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /*!
@@ -201,7 +201,7 @@
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
  
  */
-- (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
+- (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /*!
@@ -374,7 +374,7 @@
 
 	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
  */
-- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCMSampleBuffer:(CMSampleBufferRef)sampleBuffer error:(NSError **)error;
+- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCMSampleBuffer:(CMSampleBufferRef)sampleBuffer error:(NSError **)error API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /*!
@@ -388,7 +388,7 @@
      
 	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
  */
-- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
+- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h	2020-07-01 15:08:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h	2020-07-16 19:34:42.000000000 -0400
@@ -15,7 +15,7 @@
 /*!
     @brief A request that builds evidence over time. This means that the request has to be reused from frame to frame. The request requires the use of CMSampleBuffers with timestamps as input. Otherwise a VNErrorTimeStampNotFound error will be returned. VNStatefulRequest is used as a base class to other requests no objects of the type of this request should be created directly.
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNStatefulRequest : VNImageBasedRequest
 
 - (instancetype) init  NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2020-06-11 23:34:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2020-07-17 06:24:15.000000000 -0400
@@ -261,7 +261,7 @@
     @param sampleBuffer            The CMSampleBuffer of which the imagebuffer will be used.
     @param    options                A dictionary with options specifying auxiliary information for the image.
 */
-- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options;
+- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /*!
@@ -271,7 +271,7 @@
     @param    options                A dictionary with options specifying auxiliary information for the image.
     @param    completionHandler    The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /*!
@@ -281,7 +281,7 @@
     @param    orientation            The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
     @param    options                A dictionary with options specifying auxiliary information for the image.
 */
-- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
+- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /*!
@@ -292,7 +292,7 @@
     @param    options                A dictionary with options specifying auxiliary information for the image.
     @param    completionHandler    The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h	2020-07-01 15:12:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h	2020-07-16 19:36:14.000000000 -0400
@@ -58,7 +58,7 @@
  
  @return the point in normalized coordinates.
  */
-VN_EXPORT CGPoint VNNormalizedPointForImagePoint(CGPoint imagePoint, size_t imageWidth, size_t imageHeight) API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT CGPoint VNNormalizedPointForImagePoint(CGPoint imagePoint, size_t imageWidth, size_t imageHeight) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h	2020-06-11 23:34:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h	2020-07-16 19:36:13.000000000 -0400
@@ -15,24 +15,24 @@
 /*!
  @brief Options keys passed into the VNVideoProcessor with a request to determine how the request is performed such as every n-frames or other time intervals.
 */
-typedef NSString * VNVideoProcessingOption NS_STRING_ENUM API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+typedef NSString * VNVideoProcessingOption NS_STRING_ENUM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
  @const      VNVideoProcessingOptionFrameCadence
  @abstract   An NSNumber identifying that a request should be performed at that specified cadence (every n-th frame).
  */
 
-VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionFrameCadence API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionFrameCadence API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
 @const      VNVideoProcessingOptionTimeInterval
 @abstract   An NSNumber identifying that a request should be performed every n-seconds or fractions thereof. The exact timing can be different based on the timebase of the asset.
 */
 
-VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionTimeInterval API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionTimeInterval API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNVideoProcessor : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;

```