#Vision.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDeprecated.h	2020-08-10 13:40:58.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h	2020-08-13 13:18:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,48 +0,0 @@
-//
-//  VNDetectContoursRequest.h
-//  Vision
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <Vision/VNRequest.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-/*!
- @brief A request that will detect the countours for the edges in an image.
-
- @discussion This request will produce a VNContoursObservation which describes the contours.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNDetectContoursRequest : VNImageBasedRequest
-
-/*!
- @brief The amount to adjust the image's contrast by. Valid values are from [0.0 ... +3.0].
-        A value of +1.0 means that the contrast is not adjusted. The default value is +2.0.
- @discussion Countour detection works best with high contrast images. The default value of 2 doubles the image's contrast to aid in detection. If the image already has a high contrast then this value should be set to 1.
-*/
-@property (readwrite, nonatomic) float contrastAdjustment;
-
-/*!
- @brief Identifies to the request if detecting a dark object on a light background, or vice versa, to aid in detection. The default value is YES.
- */
-@property (readwrite, nonatomic) BOOL detectsDarkOnLight;
-@property (readwrite, nonatomic) BOOL detectDarkOnLight API_DEPRECATED_WITH_REPLACEMENT("use detectsDarkOnLight", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-/*!
- @brief The limit on the maximum dimension of the image to be used for contour detection. Valid range of values is [64 ... NSUIntegerMax]. The default value is 512.
- @discussion As the contour request is compute intensive, the input image is scaled down maintaining aspect ratio (if needed), such that its maximum dimension is the value of this property. The image never gets scaled up, so specifying the maximum value ensures that the image gets processed in its original size and not downscaled.
- */
-@property (readwrite, nonatomic) NSUInteger maximumImageDimension;
-
-@end
-
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-static const NSUInteger VNDetectContourRequestRevision1 = 1;
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h	2020-08-13 13:18:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h	2020-08-10 13:40:59.000000000 -0400
@@ -27,7 +27,5 @@
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
 static const NSUInteger VNDetectFaceCaptureQualityRequestRevision1 = 1;
 
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-static const NSUInteger VNDetectFaceCaptureQualityRequestRevision2 = 2;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h	2020-08-21 13:06:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,200 +0,0 @@
-//
-//  VNDetectHumanBodyPoseRequest.h
-//  Vision
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Vision/VNRequest.h>
-#import <Vision/VNObservation.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNose API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameNose", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEye API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftEye", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEye API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightEye", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEar API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftEar", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEar API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightEar", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftShoulder API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftShoulder", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightShoulder API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightShoulder", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNeck API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameNeck", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftElbow API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftElbow", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightElbow API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightElbow", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftWrist API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftWrist", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightWrist API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightWrist", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftHip API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftHip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightHip API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightHip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRoot API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRoot", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftKnee API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftKnee", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightKnee API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightKnee", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftAnkle API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftAnkle", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightAnkle API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightAnkle", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyFace API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameFace", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyTorso API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameTorso", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftArm API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameLeftArm", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightArm API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameRightArm", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftLeg API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameLeftLeg", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightLeg API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameRightLeg", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-
-
-
-
-typedef VNRecognizedPointKey VNHumanBodyPoseObservationJointName NS_TYPED_ENUM NS_SWIFT_NAME(VNHumanBodyPoseObservation.JointName) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameNose API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftEye API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightEye API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftEar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightEar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameNeck API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftElbow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightElbow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftHip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightHip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRoot API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftKnee API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightKnee API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftAnkle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightAnkle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-
-
-typedef VNRecognizedPointGroupKey VNHumanBodyPoseObservationJointsGroupName NS_TYPED_ENUM NS_SWIFT_NAME(VNHumanBodyPoseObservation.JointsGroupName) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameFace API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // nose, eyes, and ears
-VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameTorso API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // shoulders, neck and hips
-VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameLeftArm API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // left shoulder, left elbow, and left wrist
-VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameRightArm API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // right shoulder, right elbow, and right wrist
-VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameLeftLeg API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // left ankle, left knee, and left hip
-VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameRightLeg API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // right ankle, right knee, and right hip
-VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameAll API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNHumanBodyPoseObservation : VNRecognizedPointsObservation
-
-/*!
- @brief All of the joint names available in the observation.
- */
-@property (readonly, copy) NSArray<VNHumanBodyPoseObservationJointName>* availableJointNames;
-
-
-
-/*!
- @brief All of the joints group names available in the observation.
- */
-@property (readonly, copy) NSArray<VNHumanBodyPoseObservationJointsGroupName>* availableJointsGroupNames;
-
-
-/*!
- @brief Obtain a specific normalized point for a named human body joint.
- 
- @param jointName The name of the human body joint.
- @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
- @return the recognized point, or nil if the point could not be obtained.
-*/
-- (nullable VNRecognizedPoint*) recognizedPointForJointName:(VNHumanBodyPoseObservationJointName)jointName error:(NSError**)error NS_SWIFT_NAME(recognizedPoint(_:));
-
-/*!
- @brief Obtains the collection of points associated with a named human body joints group.
- 
- @discussion The obtained collection is a dictionary that provides the mapping of human body join names to the recognized point.
- 
- @param jointsGroupName The name of the human body joints group.
- @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
- @return a dictionary of recognized points in the group, or nil if an error was encountered.
-*/
-- (nullable NSDictionary<VNHumanBodyPoseObservationJointName, VNRecognizedPoint*>*) recognizedPointsForJointsGroupName:(VNHumanBodyPoseObservationJointsGroupName)jointsGroupName error:(NSError**)error NS_SWIFT_NAME(recognizedPoints(_:));
-
-@end
-
-
-
-
-
-
-/*!
- @brief Detects specific landmark points on human bodies.
- @discussion This request will produce a collection of VNHumanBodyPoseObservation objects which describe the pose of each detected human body.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNDetectHumanBodyPoseRequest : VNImageBasedRequest
-
-+ (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-+ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedRecognizedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointsGroupNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-+ (nullable NSArray<VNRecognizedPointKey>*) supportedIdentifiedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-+ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedIdentifiedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointsGroupNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-
-
-/*!
- @brief Obtain the collection of human body joint names that are supported by a given request revision.
- @param revision The revision of VNDetectHumanBodyPoseRequest being queried.
- @param error The address of a variable that will be populated with an error upon failure.  If the caller does not need this information, NULL can be passed.
- @return An array of VNHumanBodyPoseObservationJointName symbols that are supported by the request revision, or nil if a failure occurs.
-*/
-+ (nullable NSArray<VNHumanBodyPoseObservationJointName>*) supportedJointNamesForRevision:(NSUInteger)revision error:(NSError **)error;
-
-
-/*!
- @brief Obtain the collection of human body joints group names that are supported by a given request revision.
- @param revision The revision of VNDetectHumanBodyPoseRequest being queried.
- @param error The address of a variable that will be populated with an error upon failure.  If the caller does not need this information, NULL can be passed.
- @return An array of VNHumanBodyPoseObservationJointsGroupName symbols that are supported by the request revision, or nil if a failure occurs.
-*/
-+ (nullable NSArray<VNHumanBodyPoseObservationJointsGroupName>*) supportedJointsGroupNamesForRevision:(NSUInteger)revision error:(NSError **)error;
-
-
-/*!
- @discussion VNHumanBodyPoseObservation results.
-*/
-@property (readonly, copy, nullable) NSArray<VNHumanBodyPoseObservation*>* results;
-
-@end
-
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-static const NSUInteger VNDetectHumanBodyPoseRequestRevision1 = 1;
-
-
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2020-08-21 12:57:17.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,238 +0,0 @@
-//
-//  VNDetectHumanHandPoseRequest.h
-//  Vision
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-
-#import <Vision/VNRequest.h>
-#import <Vision/VNObservation.h>
-
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-/*
- *	Each finger has three phalanges, separated by two interphalangeal joints.
- *
- *	The Distal Interphalangeal (DIP) joint is the first knuckle from the top of the finger. It connects the two bones at the tip of the finger.
- *
- *	The Proximal Interphalangeal (PIP) joint is the first joint of the finger and is located between the first two bones of the finger
- *
- *	The Metacarpophalangeal (MCP) joint is where the hand bone called the metacarpal meets the finger bones called the phalanges.
- *
- *	The Carpometacarpal (CMC) joint forms where the ends of the metacarpal bone at the base of the thumb and the trapezium bone in the wrist meet.
- *
- *
- *                                      Middle
- *                                       _____
- *                               Index  |     |  Ring
- *                               _____  |     |  _____
- *                              |     | |     | |     |  Little
- *                              |     | |     | |     |  _____
- *                              |     | |_____| |     | |     |
- *                              |_____| |     | |_____| |     |
- *              Thumb           |     | |     | |     | |_____|  <-- DIP
- *              ______          |     | |     | |     | |     |
- *             |      \         |     | |     | |     | |     |
- *              \      \        |_____| |_____| |_____| |     |
- *               \      \       |     | |     | |     | |_____|  <-- PIP
- *        IP -->  \______\      |     | |     | |     | |     |
- *                 \      \     |     | |     | |     | |     |
- *                  \      \    |_____| |_____| |_____| |_____|  <-- MCP
- *                   \      \  /                               \
- *           MCP -->  \______\ |                               |
- *                     \      \|                               |
- *                      \      /                               |
- *                       \    /  <-- CMC                       |
- *                        \  /                                 |
- *                         \/                                  |
- *                          |                                  |
- *                           \                                 /
- *                            \ . . . . . . . . . . . . . . . /
- *                                          Wrist
- */
-
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyWrist API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameWrist", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbCMC API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameThumbCMC", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbMP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameThumbMP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameThumbIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameThumbTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexMCP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameIndexMCP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexPIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameIndexPIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexDIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameIndexDIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameIndexTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleMCP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameMiddleMCP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddlePIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameMiddlePIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleDIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameMiddleDIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameMiddleTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingMCP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameRingMCP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingPIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameRingPIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingDIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameRingDIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameRingTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleMCP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameLittleMCP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittlePIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameLittlePIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleDIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameLittleDIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameLittleTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyThumb API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameThumb", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyIndexFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameIndexFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyMiddleFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameMiddleFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyRingFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameRingFinder", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyLittleFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameLittleFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-
-
-
-typedef VNRecognizedPointKey VNHumanHandPoseObservationJointName NS_TYPED_ENUM NS_SWIFT_NAME(VNHumanHandPoseObservation.JointName) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameThumbCMC API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameThumbMP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameThumbIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameThumbTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameIndexMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameIndexPIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameIndexDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameIndexTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameMiddleMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameMiddlePIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameMiddleDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameMiddleTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameRingMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameRingPIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameRingDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameRingTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameLittleMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameLittlePIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameLittleDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameLittleTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-
-typedef VNRecognizedPointGroupKey VNHumanHandPoseObservationJointsGroupName NS_TYPED_ENUM NS_SWIFT_NAME(VNHumanHandPoseObservation.JointsGroupName) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameThumb API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameIndexFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameMiddleFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameRingFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameLittleFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameAll API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNHumanHandPoseObservation : VNRecognizedPointsObservation
-
-/*!
- @brief All of the joint names available in the observation.
- */
-@property (readonly, copy) NSArray<VNHumanHandPoseObservationJointName>* availableJointNames;
-
-
-/*!
- @brief All of the joints group names available in the observation.
- */
-@property (readonly, copy) NSArray<VNHumanHandPoseObservationJointsGroupName>* availableJointsGroupNames;
-
-
-/*!
- @brief Obtain a specific normalized point for a named human hand joint.
- 
- @param jointName The name of the human hand joint.
- @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
- @return the recognized point, or nil if the point could not be obtained.
-*/
-- (nullable VNRecognizedPoint*) recognizedPointForJointName:(VNHumanHandPoseObservationJointName)jointName error:(NSError**)error NS_SWIFT_NAME(recognizedPoint(_:));
-
-/*!
- @brief Obtains the collection of points associated with a named human hand joints group.
- 
- @discussion The obtained collection is a dictionary that provides the mapping of human hand join names to the recognized point.
- 
- @param jointsGroupName The name of the human hand joints group.
- @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
- @return a dictionary of recognized points in the group, or nil if an error was encountered.
-*/
-- (nullable NSDictionary<VNHumanHandPoseObservationJointName, VNRecognizedPoint*>*) recognizedPointsForJointsGroupName:(VNHumanHandPoseObservationJointsGroupName)jointsGroupName error:(NSError**)error NS_SWIFT_NAME(recognizedPoints(_:));
-
-@end
-
-
-
-
-/*!
- @brief Detects specific landmark points on human hands.
- @discussion This request will produce a collection of VNRecognizedPointsObservation objects which describe the pose of each detected human hand.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNDetectHumanHandPoseRequest : VNImageBasedRequest
-
-+ (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-+ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedRecognizedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointsGroupNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-+ (nullable NSArray<VNRecognizedPointKey>*) supportedIdentifiedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-+ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedIdentifiedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointsGroupNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-
-
-
-/*!
- @brief Obtain the collection of human hand joint names that are supported by a given request revision.
- @param revision The revision of VNDetectHumanHandPoseRequest being queried.
- @param error The address of a variable that will be populated with an error upon failure.  If the caller does not need this information, NULL can be passed.
- @return An array of VNHumanHandPoseObservationJointName symbols that are supported by the request revision, or nil if a failure occurs.
-*/
-+ (nullable NSArray<VNHumanHandPoseObservationJointName>*) supportedJointNamesForRevision:(NSUInteger)revision error:(NSError **)error;
-
-
-/*!
- @brief Obtain the collection of human hand joints group names that are supported by a given request revision.
- @param revision The revision of VNDetectHumanHandPoseRequest being queried.
- @param error The address of a variable that will be populated with an error upon failure.  If the caller does not need this information, NULL can be passed.
- @return An array of VNHumanHandPoseObservationJointsGroupName symbols that are supported by the request revision, or nil if a failure occurs.
-*/
-+ (nullable NSArray<VNHumanHandPoseObservationJointsGroupName>*) supportedJointsGroupNamesForRevision:(NSUInteger)revision error:(NSError **)error;
-
-/*!
-	@brief Defines an upper bounds to the maximum number of hands that will be processed for key points in an image.
-	@discussion The complexity in key points determination is scalable by the number of hands to be processed.  All hands detected in an image will be ordered by relative size, with only the N largest ones having key points determined.  The default value for this property is 2.
-*/
-@property (readwrite, assign) NSUInteger maximumHandCount;
-
-/*!
-	@discussion VNHumanHandPoseObservation results.
-*/
-@property (readonly, copy, nullable) NSArray<VNHumanHandPoseObservation*>* results;
-
-@end
-
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-static const NSUInteger VNDetectHumanHandPoseRequestRevision1 = 1;
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h	2020-08-13 13:18:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,69 +0,0 @@
-//
-//  VNDetectTrajectoriesRequest.h
-//  Vision
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Vision/VNStatefulRequest.h>
-
-
-
-@class VNTrajectoryObservation;
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-/*!
-    @brief A request that detects trajectories of shapes (even small ones) that follow a parabolic path in a sequence of images.
-    
-    @discussion This request detects objects moving and (once their path follows the constraint of a parabola), a VNTrajectoryObservation will be returned with the detected points and the equation describing the parabola. 
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNDetectTrajectoriesRequest : VNStatefulRequest
-
-- (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing completionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_UNAVAILABLE;
-
-
-/*!
- @brief Create a new request that will detect the trajectory of a shape in motion.
-
- @param frameAnalysisSpacing	The reciprocal of the maximum rate at which buffers will be processed. The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of the time stamps of the samplebuffers being processed. This property is for instance useful to throttle the processing on slower devices. If this is set to kCMTimeZero then no frames get skipped in the analysis.
- @param trajectoryLength		The number of points required to analyze a parabola that indicates a trajectory. Must be at least 5.
- @param completionHandler		The block to be invoked after the request has completed its processing. The completion handler gets executed on the same dispatch queue as the request being executed.
- */
-- (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing
-							 trajectoryLength:(NSInteger)trajectoryLength
-							completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
-
-/*!
-	@brief The number of points required to analyze a parabola that indicates a trajectory.
-*/
-@property (readonly) NSInteger trajectoryLength;
-
-/*!
- @brief Specifies the minimum radius of the bounding circle of the object to be tracked. This can be used to filter out noise and small objects. The default is 0.0, which means no filtering is applied. Changing the property from frame to frame can produce eratic trajectories as objects will either disappear or be added to the tracking base on this filtering. The value is specified in normalized coordinates.
- */
-@property (readwrite, nonatomic, assign) float objectMinimumNormalizedRadius;
-@property (readwrite, nonatomic, assign) float minimumObjectSize API_DEPRECATED_WITH_REPLACEMENT("use objectMinimumNormalizedRadius", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-/*!
- @brief Specifies the maximum radius of the bounding circle of the object to be tracked. This can be used to filter out unwanted trajectories from larger objects moving through the scene. The default is 1.0, which means no filtering is applied. Changing the maximum from frame to frame can produce eratic trajectories as objects will either disappear or be added to the tracking base on this filtering. The size is specified in normalized coordinates.
- */
-@property (readwrite, nonatomic, assign) float objectMaximumNormalizedRadius;
-@property (readwrite, nonatomic, assign) float maximumObjectSize API_DEPRECATED_WITH_REPLACEMENT("use objectMaximumNormalizedRadius", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-/*!
- @brief Provides VNTrajectoryObservation results.
-*/
-@property (readonly, copy, nullable) NSArray<VNTrajectoryObservation*>* results;
-
-@end
-
-
-NS_ASSUME_NONNULL_END
-
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-static const NSUInteger VNDetectTrajectoriesRequestRevision1 = 1;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h	2020-08-13 13:18:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,61 +0,0 @@
-//
-//  VNDetectedPoint.h
-//  Vision
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Vision/VNGeometry.h>
-#import <Vision/VNTypes.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-typedef NSString * VNRecognizedPointKey NS_STRING_ENUM;
-
-typedef NSString * VNRecognizedPointGroupKey NS_STRING_ENUM;
-
-
-
-/*!
- @class VNDetectedPoint
- @brief VNDetectedPoint is a VNPoint with a confidence value.
- @discussion It should be noted that VNDetectedPoint is not intended as an overall replacement of CGPoint, NSPoint or vec2, but is used by observations that detect points of interest.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNDetectedPoint : VNPoint
-
-+ (instancetype) new NS_UNAVAILABLE;
-- (instancetype) init NS_UNAVAILABLE;
-- (instancetype) initWithX:(double)x y:(double)y NS_UNAVAILABLE;
-- (instancetype) initWithLocation:(CGPoint)location NS_UNAVAILABLE;
-
-
-/*!
-@brief The confidence in the accuracy of the location, in the range of [0.0, 1.0].
-*/
-@property (readonly) VNConfidence confidence;
-
-@end
-
-
-
-/*!
- @class VNRecognizedPoint
- @brief An extension of VNDetectedPoint that associates an identifier to the point.
- @discussion It should be noted that VNRecognizedPoint is not intended as an overall replacement of CGPoint, NSPoint or vec2, but is used by observations that recognize labeled points of interest.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNRecognizedPoint : VNDetectedPoint
-
-/*!
- @brief The is the identifier that provides context as to the kind of point that was recognized.
- @discussion The string is defined by the model that recognized the point. Usually these are technical labels that are not localized and not meant to be used directly to be presented to an end user in the UI.
- */
-@property (readonly, copy) VNRecognizedPointKey identifier;
-
-@end
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h	2020-08-13 13:18:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h	2020-08-10 13:40:58.000000000 -0400
@@ -30,6 +30,5 @@
     VNErrorInvalidArgument,
     VNErrorInvalidModel,
     VNErrorUnsupportedRevision API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0)),
-    VNErrorDataUnavailable  API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)),
-    VNErrorTimeStampNotFound  API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
+    VNErrorDataUnavailable  API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
 };
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h	2020-08-13 13:18:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,74 +0,0 @@
-//
-//  VNGenerateOpticalFlowRequest.h
-//  Vision
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <Vision/VNTargetedImageRequest.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-/*!
- @brief The level of optical flow computational accuracy.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-typedef NS_ENUM(NSUInteger, VNGenerateOpticalFlowRequestComputationAccuracy)
-{
-    VNGenerateOpticalFlowRequestComputationAccuracyLow = 0,
-    VNGenerateOpticalFlowRequestComputationAccuracyMedium,
-    VNGenerateOpticalFlowRequestComputationAccuracyHigh,
-    VNGenerateOpticalFlowRequestComputationAccuracyVeryHigh
-
-} NS_SWIFT_NAME(VNGenerateOpticalFlowRequest.ComputationAccuracy);
-
-
-/*!
- @brief VNGenerateOpticalFlowRequest will determine directional change vectors for each pixel in the targeted image to transform it into the image processed
-        by the request handler, reporting this result with a single VNPixelBufferObservation.
-
- @discussion	Because this request works at the pixel level, both images must have the same dimensions in order for the request to be successfully performed.
-				Setting a region of interest will isolate where the change determination is performed; however, the resultant observation will still be reported
-				with a full resolution VNPixelBufferObservation.
-				
-                Optical flow requests are very resource intensive, so it is recommended that only one request at a time be created and that the handler
-                where the request was issued be released immediately after generating optical flows.
-
-				Example usage:
-
-					- (nullable VNPixelBufferObservation*) opticalFlowFromImage:(CVPixelBufferRef)fromImage toImage:(CVPixelBuffer)toImage error:(NSError**)error
-					{
-						VNImageRequestHandler* imageRequestHandler = [[VNImageRequestHandler alloc] initWithCVPixelBuffer:fromImage options:@{}];
-						VNGenerateOpticalFlowRequest* request = [[VNGenerateOpticalFlowRequest alloc] initWithTargetedCVPixelBuffer:toImage options:@{}];
-						if (![imageRequestHandler performRequests:@[ request ] error:error])
-						{
-							return nil;
-						}
-
-						return [[request results] firstObject];
-					}
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNGenerateOpticalFlowRequest : VNTargetedImageRequest
-
-/*!
- @brief The level of accuracy used to compute the optical flow. Default is VNGenerateOpticalFlowRequestComputationAccuracyMedium.
- @discussion The computational time typically trends with the accuracy level.  This parameter allows for selective tuning by the client application.
- */
-@property (readwrite, nonatomic) VNGenerateOpticalFlowRequestComputationAccuracy computationAccuracy;
-
-/*!
- @brief Pixel format type of the output buffer. Valid values are kCVPixelFormatType_TwoComponent32Float and kCVPixelFormatType_TwoComponent16Half.
-        Default is kCVPixelFormatType_TwoComponent32Float.
- */
-@property (readwrite, nonatomic) OSType outputPixelFormat;
-
-@end
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-static const NSUInteger VNGenerateOpticalFlowRequestRevision1 = 1;
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h	2020-08-21 13:00:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,308 +0,0 @@
-//
-//  VNGeometry.h
-//  Vision
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <CoreGraphics/CoreGraphics.h>
-#import <simd/simd.h>
-
-#import <Vision/VNDefines.h>
-#import <Vision/VNRequestRevisionProviding.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-@class VNVector;
-
-/*!
-@class VNPoint
-@brief VNPoint represents a single, immutable, two-dimensional point in an image.
-@discussion It should be noted that VNPoint is not intended as an overall replacement of CGPoint, NSPoint or vec2, but is used by observations that need to present points which may contain additional metadata.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNPoint : NSObject<NSCopying, NSSecureCoding>
-
-/*!
-@brief Returns a VNPoint object that represents the location of (0.0, 0.0).
-*/
-@property (class, strong, readonly) VNPoint *zeroPoint;
-
-/*!
-@brief Returns a new VNPoint object that is shifted by X and Y offsets of the vector.
-
-@param vector	The vector offset to be applied to a source point.
-@param point	The source point.
-@return the translated point.
-*/
-+ (VNPoint*)pointByApplyingVector:(VNVector*)vector toPoint:(VNPoint*)point NS_SWIFT_NAME(apply(_:to:));
-
-
-/*!
-@brief Returns the Euclidean distance between two VNPoint objects.
-*/
-+ (double)distanceBetweenPoint:(VNPoint*)point1 point:(VNPoint*)point2 NS_SWIFT_NAME(distance(_:_:)) API_DEPRECATED_WITH_REPLACEMENT("use -distanceToPoint:", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-/*!
-@brief Returns the Euclidean distance to another point.
-@param point The destination point.
-@return the Euclidean distance between the target and specified points.
-*/
-- (double) distanceToPoint:(VNPoint*)point NS_SWIFT_NAME(distance(_:));
-
-
-/*!
-@brief Initializes a VNPoint object from X and Y coordinates.
-*/
-- (instancetype)initWithX:(double)x y:(double)y NS_DESIGNATED_INITIALIZER;
-
-/*!
-@brief Initializes a VNPoint object from a CGPoint.
-*/
-- (instancetype)initWithLocation:(CGPoint)location;
-
-
-/*!
-@brief Returns the X and Y coordinates of the point, as CGPoint type, with respect to the origin of the coordinate system the point is defined in.
-*/
-@property (readonly) CGPoint location;
-
-/*!
-@brief Returns the X coordinate of the point with respect to the origin of the coordinate system the point is defined in.
-*/
-@property (readonly) double x;
-
-/*!
-@brief Returns the Y coordinate of the point with respect to the origin of the coordinate system the point is defined in.
-*/
-@property (readonly) double y;
-
-@end
-
-
-
-
-
-/*!
-@class VNVector
-@brief VNVector is a two-dimensional vector represented its X and Y axis projections. Once created, VNVector objects are immutable.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNVector : NSObject<NSCopying, NSSecureCoding>
-
-/*!
-@brief Returns a VNVector object with zero length. The theta for zeroVector is not defined (NaN).
-*/
-@property (class, strong, readonly) VNVector *zeroVector;
-
-/*!
-@brief Returns a vector that is normalized by preserving direction, such as |v|, or vector length = 1.0.
-*/
-+ (VNVector*)unitVectorForVector:(VNVector*)vector;
-
-/*!
-@brief Returns a vector that whose X and Y projections multiplied by a scalar value.
-*/
-+ (VNVector*)vectorByMultiplyingVector:(VNVector*)vector byScalar:(double)scalar;
-
-/*!
-@brief Adds two vectors v1 and v2 and returns a resulting vector v, such as v = v1 + v2.
-*/
-+ (VNVector *)vectorByAddingVector:(VNVector *)v1 toVector:(VNVector *)v2;
-
-/*!
-@brief Substructs vector v1 from v2 and returns a resulting vector v, such as v = v2 - v1.
-*/
-+ (VNVector *)vectorBySubtractingVector:(VNVector *)v1 fromVector:(VNVector *)v2;
-
-/*!
-@brief Caclulates a dot product (aka 'scalar product' or 'inner product') of two vectors v1 and v2 and returns dot product value.
-*/
-+ (double)dotProductOfVector:(VNVector *)v1 vector:(VNVector *)v2;
-
-
-/*!
-@brief Initializes a vector in Cartesian Coordinate space, using its X and Y axis projections.
-*/
-- (instancetype)initWithXComponent:(double)x yComponent:(double)y NS_DESIGNATED_INITIALIZER;
-
-/*!
-@brief Initializes a vector in polar coordinate space, using R and Theta (radians), where R is the length of the vector and
-       Theta is the ange that the vector forms with the positive direction of X axis.
-*/
-- (instancetype)initWithR:(double)r theta:(double)theta;
-
-/*!
-@brief Initializes a vector in Cartesian Coordinate space, using two VNPoints - the head and the tail of the vector.
-*/
-- (instancetype)initWithVectorHead:(VNPoint*)head tail:(VNPoint*)tail;
-
-
-/*!
-@brief Signed projection on X-axis, or X component of the vector. Sign determines direction the vector is facing in X direction.
-*/
-@property (readonly) double x;
-/*!
-@brief Signed projection on Y-axis, or Y component of the vector. Sign determines direction the vector is facing in Y direction.
-*/
-@property (readonly) double y;
-
-/*!
-@brief Radius, or absolute value, or length of the vector.
-*/
-@property (readonly) double r;
-
-/*!
-@brief Angle between the vector direction and positive direction of X axis.
-*/
-@property (readonly) double theta;
-
-/*!
-@brief Returns a length, or absolute value, of the vector.
-*/
-@property (readonly) double length;
-
-/*!
-@brief Returns a length ^ 2 of a vector.
-*/
-@property (readonly) double squaredLength;
-
-@end
-
-
-
-
-
-/*!
-@class VNCircle
-@brief VNCircle is two-dimensional circle represented by the center point 'center' and its radius 'radius'. Once created, VNCircle objects are immutable.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNCircle : NSObject<NSCopying, NSSecureCoding>
-
-/*!
-@brief Returns a VNCircle object with center at the Origin [0.0; 0.0] and zero radius.
-*/
-@property (class, strong, readonly) VNCircle *zeroCircle;
-
-
-/*!
-@brief Initializes VNCircle object with given circle center and circle radius.
-*/
-- (instancetype)initWithCenter:(VNPoint*)center radius:(double)radius NS_DESIGNATED_INITIALIZER;
-
-/*!
-@brief Initializes VNCircle object with given circle center and circle diameter.
-*/
-- (instancetype)initWithCenter:(VNPoint*)center diameter:(double)diameter;
-
-
-/*!
-@brief Returns YES if the point is inside the circle, including the boundary.
-*/
-- (BOOL)containsPoint:(VNPoint*)point;
-
-/*!
-@brief Returns YES if the point is within the ring bound by two circles [radius - delta; radius + delta].
-*/
-- (BOOL)containsPoint:(VNPoint*)point inCircumferentialRingOfWidth:(double)ringWidth;
-
-
-/*!
-@brief Returns circle center.
-*/
-@property (strong, readonly) VNPoint *center;
-
-/*!
-@brief Returns circle radius.
-*/
-@property (readonly) double radius;
-
-/*!
-@brief Returns circle diameter.
-*/
-@property (readonly) double diameter;
-
-
-@end
-
-
-/*!
-  @brief The VNContour class describes a contour provided by a VNContoursObservation.
-
-  @discussion	VNContour objects are lightweight objects that act as a façade which allows access to a small slice of the usually much larger block of data owned by a VNContoursObservation that represents all of the contours detected in an image.
-				While the interface does present the notion of a hierarchy of parent/child contours, the implementation purposefully does not contain any explicit internal bookkeeping for this relationship.  Instead, contours are uniquely identified via their indexPath property.
-				As a side effect of this choice, repeated calls to methods that would return relational contours (e.g., -childContours or -childContourAtIndex:error:) are NOT guaranteed to return the same VNContour instances over and over again.  If this kind of parent/child object stability is an absolute requirement of the client, then they are responsible for creating the necessary data structures to represent and build that instance-stable hierarchy.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNContour : NSObject<NSCopying, VNRequestRevisionProviding>
-
-+ (instancetype) new NS_UNAVAILABLE;
-- (instancetype) init NS_UNAVAILABLE;
-
-/*!
- @brief The path to the target VNContour as it is stored in the owning VNContoursObservation's hierarchy of contours.
- */
-@property (readonly) NSIndexPath * indexPath;
-
-/*!
- @brief The total number of child contours in the target contour.
- @discussion The use of this property is prefered over childContours.count due to the cost of building the child objects.
- */
-@property (readonly) NSInteger childContourCount;
-
-
-/*!
- @brief The array of the contours enclosed by the target contour.
- @discussion This property may come with the cost of instantiating new VNContour objects; therefore, clients are strongly encouraged to hold the results in a local variable instead of repeatedly invoking it.
- */
-@property (readonly) NSArray<VNContour *> * childContours;
-
-/*!
- @brief Returns a VNContour object that is a child of this VNContour at the specified index.
- @param childContourIndex The index into the childContours array.
- @param error The error returned if the child contour cannot be provided.
- @return The VNContour object at the spefiied index path, or nil of a failure occurs.
- */
-- (nullable VNContour *) childContourAtIndex:(NSUInteger)childContourIndex error:(NSError **)error;
-
-/*!
- @brief The number of points that describe the contour.
- */
-@property (readonly) NSInteger pointCount;
-
-/*!
- @brief The array of points in normalized coordinates that describe the contour.
- @discussion Provides the address of a buffer containing the array of (x,y) points stored as a simd_float2 value.  This buffer is owned by the target object and is guaranteed to exist as long as this VNContour instance exists.
-*/
-@property (readonly) simd_float2 const * normalizedPoints NS_RETURNS_INNER_POINTER;
-
-/*!
- @brief The contour represented as a CGPath in normalized coordinates.
- @details The path is owned by this object and therefore will be alive as long as the the observation is alive.
- */
-@property (readonly) CGPathRef normalizedPath NS_RETURNS_INNER_POINTER;
-
-/*!
- @brief The aspect ratio of the contour from the original image aspect ration expressed as width/height
- */
-@property (readonly) float aspectRatio;
-
-
-/*!
- @brief Simplifies the contour's collection of points into a polygon using the Ramer Douglas Peucker Algorithm.
- @discussion See <https://en.wikipedia.org/wiki/Ramer–Douglas–Peucker_algorithm>
- @param epsilon Points that have a perpendicular distance to the line segment they are on that greather than epsilon are kept, others are eliminated.
- @param error The error returned if a simplified contour cannot be created.
- @return A new VNContour object with a simplified polygon consisting of a subset of the points that defined the original VNContour.
- */
-- (nullable VNContour *) polygonApproximationWithEpsilon:(float)epsilon 
-												   error:(NSError **)error NS_SWIFT_NAME(polygonApproximation(epsilon:));
-
-@end
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h	2020-08-21 12:57:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,95 +0,0 @@
-//
-//  VNGeometryUtils.h
-//  Vision
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <CoreGraphics/CoreGraphics.h>
-#import <simd/simd.h>
-
-#import <Vision/VNDefines.h>
-#import <Vision/VNTypes.h>
-#import <Vision/VNGeometry.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-@class VNContour;
-
- 
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNGeometryUtils : NSObject
-
-/*!
-    @discussion    Calculates a bounding circle that includes a collection of points or a VNContour object. Note that because this is based on a geometric shape the aspect ratio is important when using normalized points.
-				   This takes the aspect ratio of the contour into account when using a VNContour as an input. 
-				   boundingCircleForPoints and boundingCircleForSIMDPoints assume that the aspect ratio is correctly applied to the points.
-
-    @param    contour          A contour around which to find the bounding circle.
-    
-    @param    points            A collection of points around which to find the bounding circle.
-
-    @param    pointCount   Number of points in points
-
-    @param    contour          VNContour object whose bounding circle needs to be calculated
-
-    @param    error              An output parameter, populated only in case of algorithmic failure
-
-    @return the VNCircle object describing the bounding circle or nil, if the algorithm failed. The latter case is accompanied by populating an 'error' output parameter
-*/
-+ (nullable VNCircle*)boundingCircleForContour:(VNContour*)contour
-                                         error:(NSError**)error;
-+ (nullable VNCircle*)boundingCircleForPoints:(NSArray<VNPoint*>*)points
-                                        error:(NSError**)error;
-+ (nullable VNCircle*)boundingCircleForSIMDPoints:(simd_float2 const *)points
-                                       pointCount:(NSInteger)pointCount
-                                            error:(NSError**)error;
-
-
-/*!
-    @discussion    Calculates a closed contour area using Green's theorem. The contour is represented by a set of points in VNContour object,
-                   It's important to note that a random set of points, or a contour with self-crossing edges will likely produce undefined results
-				   Note that because this is based on a geometric shape the aspect ratio is important when using normalized points.
-				   This takes the aspect ratio of the contour into account when using a VNContour as an input. 
-
-    @param    area                   Output parameter to be populated with calculated contour area
-
-    @param    contour             A VNContour object whose area is being calculated
-    
-    @param    orientedArea  If true, returns signed area - positive for CCW oriented contours and negative for CW oriented contours.
-                           If false, returned area is always positive.
-
-    @param    error                 An output parameter, populated only in case of algorithmic failure
-
-    @return Area calculation status, YES indicates success, NO - failure. The failure case is accompanied by populating an 'error' output parameter
-*/
-+ (BOOL)calculateArea:(double*)area
-           forContour:(VNContour*)contour
-         orientedArea:(BOOL)orientedArea
-                error:(NSError**)error;
-
-
-/*!
-    @discussion    Calculates perimeter, or a sum of all arc-lengths (edges), of a closed contour. The contour is represented by a set of points in VNContour object.
-				   Note that because this is based on a geometric shape the aspect ratio is important when using normalized points.
-				   This takes the aspect ratio of the contour into account when using a VNContour as an input.
-
-    @param    perimeter      Output parameter to be populated with calculated contour perimeter
-
-    @param    contour          A VNContour object whose perimeter is being calculated
-
-    @param    error              An output parameter, populated only in case of algorithmic failure
-
-    @return Perimeter calculation status, YES indicates success, NO - failure. The failure case is accompanied by populating an 'error' output parameter
-*/
-+ (BOOL)calculatePerimeter:(double*)perimeter
-                forContour:(VNContour*)contour
-                     error:(NSError**)error;
-
-@end
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2020-08-21 13:00:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2020-08-10 13:40:58.000000000 -0400
@@ -8,12 +8,9 @@
 #import <Foundation/Foundation.h>
 #import <CoreVideo/CVPixelBuffer.h>
 #import <CoreML/CoreML.h>
-#import <CoreMedia/CoreMedia.h>
 #import <simd/simd.h>
 
 #import <Vision/VNTypes.h>
-#import <Vision/VNGeometry.h>
-#import <Vision/VNDetectedPoint.h>
 #import <Vision/VNRequestRevisionProviding.h>
 
 
@@ -30,6 +27,7 @@
 @class VNFaceLandmarks2D;
 
 
+
 /*!
  @class VNObservation
  @brief VNObservation describes the results of performing a VNRequest. The result has a confidence score. The different types of requests will create different subclasses of VNObservation to return their results in properties of those subclasses.
@@ -49,12 +47,6 @@
  */
 @property (readonly, nonatomic, assign) VNConfidence confidence;
 
-/*!
- * @brief The duration of the observation reporting when first detected and how long it is valid.
- * @discussion The duration of the observation when used with a sequence of buffers. If a request does not support a timeRange or the timeRange is not known, the start time and duration will be set to 0.
- */
-@property (readonly, nonatomic, assign) CMTimeRange timeRange API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
 @end
 
 
@@ -93,10 +85,8 @@
 @interface VNFaceObservation: VNDetectedObjectObservation
 
 /*!
- @brief Create a new VNFaceObservation with a normalized bounding box, roll and yaw.
- @param requestRevision The revision of the VNDetectFaceRectanglesRequest that provided the bounding box.  If this observation is being created with data that did not originate from a Vision request, this parameter should be VNRequestRevisionUnspecified.
- @param roll The roll angle of the face, reported in radians.  A positive angle corresponds to counterclockwise direction, range [-Pi, Pi). If no roll information is avilable, this parameter should be nil.
- @param yaw The yaw angle of the face, reported in radians.  A positive angle corresponds to counterclockwise direction, range [-Pi/2, Pi/2). If no yaw information is avilable, this parameter should be nil.
+ @brief create a new VNFaceObservation with a normalized bounding box, roll and yaw
+ @discussion If you're creating your bounding box without using Vision, set the requestRevision to VNRequestRevisionUnspecified
  */
 + (instancetype)faceObservationWithRequestRevision:(NSUInteger)requestRevision boundingBox:(CGRect)boundingBox roll:(nullable NSNumber *)roll yaw:(nullable NSNumber *)yaw API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
 
@@ -230,7 +220,7 @@
  @brief The resulting image from a request like VNCoreMLRequest where the model produces an image as an output.
  
  */
-@property (readonly, nonatomic) CVPixelBufferRef pixelBuffer CF_RETURNS_NOT_RETAINED;
+@property (readonly, nonatomic) CVPixelBufferRef pixelBuffer;
 
 /*!
  @brief The name used in the model description of the CoreML model that produced this observation allowing to correlate the observation back to the output of the model. This can be nil if the observation is not the result of a VNCoreMLRequest operation.
@@ -262,35 +252,6 @@
 
 
 /*!
- @class VNTrajectoryObservation
- @superclass VNObservation
- @brief The VNTrajectoryObservation describes a detected trajectory with the points on the trajectory and the equation describing the trajectory. The observation also reprorts the duration describing when the trajectory was first detected (which will be in the past).
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNTrajectoryObservation : VNObservation
-
-/*!
-@brief The centroids of the contour being detected along the trajectory.
-@details These are the unprocessed centroid points of the detected contour that is tracked on the trajectory. The points may be slightly off the ideal trajectory as these are the measured points that fall within the allowed tolerance. The maximum number or past points is limited by the maximum trajectory length set in the request.
-*/
-@property (readonly, nonatomic, copy) NSArray<VNPoint *> *detectedPoints;
-
-/*!
-@brief The centroids of  the calculated trajectory from the detected points.
-@details These are the calculated centroid points along the ideal trajectory described by the parabolic equation. The equation and the projected points of the detected trajectory get refined over time. The maximum number of cached points is limited by the maximum points needed to describe the trajectory together with the parabolic equation.
-*/
-@property (readonly, nonatomic, copy) NSArray<VNPoint *> *projectedPoints;
-
-/*!
-@brief The coefficients of the parabolic equation y = a*x^2 + b*x + c.
-@details This equation describes the parabola on which the detected contour is traveling. The equation and the projected points get refined over time of the detected trajectory.
-*/
-@property (readonly, nonatomic) simd_float3 equationCoefficients;
-
-@end
-
-
-/*!
  @class VNTextObservation
  @superclass VNDetectedObjectObservation
  @brief VNTextObservation Describes a text area detected by the VNRequestNameDetectTextRectangles request.
@@ -474,144 +435,4 @@
 @end
 
 
-#pragma mark - VNContoursObservation
-
-@class VNContour;
-
-/*
- * @brief An observation that provides all of the detected contours in an image.
- * @discussion Contours can be referenced as a flattened array or as a tree of enclosing parent contours to enclosed child contours.
- *
- *      ┌ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─
- *                         ┌───────────────────┐   │
- *      │        Λ         │       ┌─────────┐ │
- *              ╱ ╲        │       │         │ │   │
- *      │      ╱   ╲       │       │         │ │
- *            ╱     ╲      │       │ C       │ │   │
- *      │    ▕   A   ▏     │       └─────────┘ │
- *            ╲     ╱      │                   │   │
- *      │      ╲   ╱       │ B                 │
- *              ╲ ╱        └───────────────────┘   │
- *      │        V
- *                                                 │
- *      └ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─
- *
- *	        Contour A index 0, index path [0].
- *	        Contour B index 1, index path [1].
- *	        Contour C index 2, index path [1, 0].
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNContoursObservation : VNObservation
-
-/*!
- @brief The total number of contours detected.
- */
-@property (readonly) NSInteger contourCount;
-
-/*!
- @brief Returns the VNContour object at the specified index, irrespective of hierarchy.
- @param contourIndex The index of the contour to request. Valid values are in the range [0..contourCount-1].
- @param error The error returned if the index path is out of range.
- @return The detected VNContour at the specified index without regard to hierarchy.
- */
-- (nullable VNContour *) contourAtIndex:(NSInteger)contourIndex error:(NSError **)error;
-
-/*!
- @brief The total number of top-level contours detected.
- */
-@property (readonly) NSInteger topLevelContourCount;
-
-/*!
- @brief An array of the top level contours (i.e. contours that are not enclosed inside another contour),.
- @details This array constitutes the top of the contour hierarchy. Each contour object can be further iterated to determine its children.
- @see VNContour for more information.
- */
-@property (readonly) NSArray<VNContour *> * topLevelContours;
-
-/*!
- @brief Returns the VNContour object at the specified index path.
- @details Use the indexPath property from a VNContour instance to pass to this method.
- @param indexPath The index path is the heirarchical path to the contour.
- @param error The error returned if the index path is out of range.
- @return The VNContour object at the specified index path.
-*/
-- (nullable VNContour *) contourAtIndexPath:(NSIndexPath *)indexPath error:(NSError **)error;
-
-/*!
- @brief Obtain all of the contours represented as a CGPath in normalized coordinates.
- @details The path is owned by the observation and therefore will be alive as long as the the observation is alive.
- */
-@property (readonly) CGPathRef normalizedPath CF_RETURNS_NOT_RETAINED;
-
-@end
-
-
-#pragma mark ---- VNRecognizedPointsObservation ----
-
-
-VN_EXPORT VNRecognizedPointGroupKey const VNRecognizedPointGroupKeyAll API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-/*!
- @class VNRecognizedPointsObservation
- @superclass VNObservation
- @brief VNRecognizedPointsObservation is a request result detailing points in an image.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNRecognizedPointsObservation : VNObservation
-
-+ (instancetype) new NS_UNAVAILABLE;
-- (instancetype) init NS_UNAVAILABLE;
-
-
-/*!
- @brief Returns all of the point group keys available in the observation.
- */
-@property (readonly, copy) NSArray<VNRecognizedPointKey>* availableKeys;
-
-
-/*!
- @brief The availableGroupKeys property returns all of the point group labels usable with the observation.
- */
-@property (readonly, copy) NSArray<VNRecognizedPointGroupKey>* availableGroupKeys;
-
-/*!
- @brief Obtains a specific normalized recognized point.
- 
- @param pointKey The key specifying the desired recognized point.
- 
- @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
- 
- @return the recognized point, or nil if the specific point is not defined.
-*/
-- (nullable VNRecognizedPoint*) recognizedPointForKey:(VNRecognizedPointKey)pointKey error:(NSError**)error;
-
-/*!
- @brief Obtains the collection of points associated with an identified grouping.
- 
- @discussion The obtained collection is a dictionary that provides the mapping of a recognized point's key to the recognized point.
- 
- @param groupKey The key representing a specific grouping of points.
- @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
- @return the dictionary of recognized points in the group, or nil if an error was encountered.
-*/
-- (nullable NSDictionary<VNRecognizedPointKey, VNRecognizedPoint*>*) recognizedPointsForGroupKey:(VNRecognizedPointGroupKey)groupKey error:(NSError**)error;
-
-/*!
- @brief    Returns the recognized points packaged into an MLMultiArray.
- 
- @discussion The MLMultiArray will contain the raw data output of (x coordinate, y coordinate, confidence) for specific points in the format expected by CreateML action recognition models.
- The datatype of the elements in the array is double and the dimensions are [1, 3, # of possible points].  If an expected point key is not available in the obeservation, that entry in the MLMultiArray will be populated with 0s.
-
- @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
-
- @return the MLMultiArray representation of the points, or nil if an error was encountered.
-*/
-- (nullable MLMultiArray*) keypointsMultiArrayAndReturnError:(NSError**)error;
-
-@end
-
-
-
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h	2020-08-13 13:18:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRecognizeTextRequest.h	2020-08-10 13:40:58.000000000 -0400
@@ -64,18 +64,8 @@
 
 @end
 
-/*
- @brief VNRecognizeTextRequestRevision1 only supports English
- */
-
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
 static const NSUInteger VNRecognizeTextRequestRevision1 = 1;
 
-/*
- @brief VNRecognizeTextRequestRevision2 supports English, Chinese, Portuguese, French, Italian, German and Spanish in the accurate recognition level. The fast recognition level supports English, Portuguese, French, Italian, German and Spanish. Best practice is to use supportedRecognitionLanguagesForTextRecognitionLevel to check for supported languages. As the underlying engine has changed from VNRecognizeTextRequestRevision1, results can differ but are generally more accurate. 
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-static const NSUInteger VNRecognizeTextRequestRevision2 = 2;
-
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2020-08-21 12:57:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2020-08-10 13:40:58.000000000 -0400
@@ -15,7 +15,6 @@
 #import <Foundation/Foundation.h>
 #import <CoreVideo/CVPixelBuffer.h>
 #import <ImageIO/ImageIO.h>
-#import <CoreMedia/CoreMedia.h>
 
 #import <Vision/VNDefines.h>
 #import <Vision/VNRequest.h>
@@ -46,7 +45,6 @@
      0	0	1
      fx and fy are the focal length in pixels. For square pixels, they will have the same value.
      ox and oy are the coordinates of the principal point. The origin is the upper left of the frame.
- @note When using a CMSampleBuffer as an input and that sample buffer has camera intrinsics attached to it, Vision will use the camera intrinsic from there unless overwritten by passing in as an explicit option which will take precedence.
 
  */
 VN_EXPORT VNImageOption const VNImageOptionCameraIntrinsics API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
@@ -72,7 +70,7 @@
  @brief initWithCVPixelBuffer:options creates a VNImageRequestHandler to be used for performing requests against the image passed in as buffer.
  
  @param pixelBuffer A CVPixelBuffer containing the image to be used for performing the requests. The content of the buffer cannot be modified for the lifetime of the VNImageRequestHandler.
- @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
+ 
  */
 - (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -89,7 +87,7 @@
  @brief initWithCGImage:options creates a VNImageRequestHandler to be used for performing requests against the image passed in as a CGImageRef.
  
  @param image A CGImageRef containing the image to be used for performing the requests. The content of the image cannot be modified.
- @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
+ 
  */
 - (instancetype)initWithCGImage:(CGImageRef)image options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -180,28 +178,6 @@
 
 
 /*!
- @brief Creates a VNImageRequestHandler to be used for performing requests against the image buffer contained in the CMSampleBufferRef
- 
- @param sampleBuffer A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain a CVImageBuffer, be valid and ready.
- @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
- @note CMSampleBuffers can contain metadata like camera intrinsics that will be used by algorithms supporting it unless overwritten by the options.
- */
-- (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-/*!
- @brief Creates a VNImageRequestHandler to be used for performing requests against the image buffer contained in the CMSampleBufferRef
- 
- @param sampleBuffer A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain a CVImageBuffer, be valid and ready.
- @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
- @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
- @note CMSampleBuffers can contain metadata like camera intrinsics that will be used by algorithms supporting it unless overwritten by the options.
- @note:  Because CoreImage is unable to render certain pixel formats in the iOS simulator, request results may not be accurate in those cases.
- */
-- (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-/*!
  @brief performRequests schedules one or more VNRequests to be performed. The function returns once all requests have been finished.
  
  @discussion The results of the VNRequests as well any possible errors of the individual requests are reported in the VNRequests results and error properties.
@@ -361,35 +337,7 @@
  */
 - (BOOL)performRequests:(NSArray<VNRequest *> *)requests onImageData:(NSData*)imageData orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
 
-
-/*!
-    @brief Perform requests on the image buffer contained in the CMSampleBufferRef.
-
-	@param	requests		The VNRequests to be performed on the image.
-
-	@param	sampleBuffer	A CMSampleBuffer containing an image that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain a CVImageBuffer, be valid and ready.
-
-	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
- */
-- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCMSampleBuffer:(CMSampleBufferRef)sampleBuffer error:(NSError **)error API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-/*!
-    @brief Perform requests on the image buffer contained in the CMSampleBufferRef.
-     
-	@param	requests		The VNRequests to be performed on the image.
-     
-	@param	sampleBuffer	A CMSampleBuffer containing an image that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain a CVImageBuffer, be valid and ready.
-     
-	@param	orientation		The orientation of the image.
-     
-	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
- */
-- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
 @end
 
 
-
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h	2020-08-13 13:18:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,50 +0,0 @@
-//
-//  VNStatefulRequest.h
-//  Vision
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Vision/VNRequest.h>
-#import <Vision/VNRequestHandler.h>
-
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-/*!
- @brief A request that builds evidence over time by being reused on multiple images.
- @discussion The request requires the use of CMSampleBuffers with timestamps as input; otherwise, a VNErrorTimeStampNotFound error will be returned. VNStatefulRequest is used as a base class of other requests, so no objects of this class should be created directly.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNStatefulRequest : VNImageBasedRequest
-
-+ (instancetype) new NS_UNAVAILABLE;
-- (instancetype) init NS_UNAVAILABLE;
-- (instancetype) initWithCompletionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_UNAVAILABLE;
-
-/*!
- @brief Create a new video-based stateful request.
-    
- @param frameAnalysisSpacing The reciprocal of maximum rate at which buffers will be processed. The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of of the time stamps of the samplebuffers being processed.
- @param completionHandler The block to be invoked after the request has completed its processing. The completion handler gets executed on the same dispatch queue as the request being executed.
-*/
-- (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
-
-/*!
- @brief The minimum number of frames that the request has to process on before reporting back any observation. This information is provided by the request once initialized with its required paramters.
- @discussion Video based request often need a minimum number of frames before they can report back any observation. An example would be that a movement detection requires at least 5 frames to be detected. The minimumLatencyFrameCount for that request would report 5 and only after 5 frames have been processed an observation would be returned in the results. This latency is indicative of how responsive a request is in respect to the incoming data.
-*/
-@property (readonly) NSInteger minimumLatencyFrameCount;
-
-/*!
- @brief The reciprocal of maximum rate at which buffers will be processed.
- @discussion The request will not process buffers that fall within the requestFrameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of of the time stamps of the samplebuffers being processed.
- */
-@property (readonly) CMTime frameAnalysisSpacing;
-@property (readonly) CMTime requestFrameAnalysisSpacing API_DEPRECATED_WITH_REPLACEMENT("use frameAnalysisSpacing", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-@end
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2020-08-13 13:18:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2020-08-10 13:40:58.000000000 -0400
@@ -11,7 +11,6 @@
 #import <Vision/VNRequestHandler.h>
 
 
-
 NS_ASSUME_NONNULL_BEGIN
 
 @class CIImage;
@@ -251,50 +250,6 @@
 - (instancetype) initWithTargetedImageData:(NSData *)imageData orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 
-
-#pragma mark • Targeting CMSampleBuffer
-
-
-/*!
-    @brief Create a new request with a targeted CMSampleBuffer.
-    
-    @param sampleBuffer The CMSampleBuffer containing the CVImageBuffer to be used by the request.
-    @param options A dictionary with options specifying auxiliary information for the image.
-*/
-- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-/*!
-    @brief Create a new request with a targeted CMSampleBuffer.
-    
-    @param sampleBuffer The CMSampleBuffer containing the CVImageBuffer to be used by the request.
-    @param options A dictionary with options specifying auxiliary information for the image.
-    @param completionHandler The block that is invoked after the request has been performed.
-*/
-- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-/*!
-    @brief Create a new request with a targeted CMSampleBuffer.
-    
-    @param sampleBuffer The CMSampleBuffer containing the CVImageBuffer to be used by the request.
-    @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
-    @param options A dictionary with options specifying auxiliary information for the image.
-*/
-- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-/*!
-    @brief Create a new request with a targeted CMSampleBuffer.
-    
-    @param sampleBuffer The CMSampleBuffer containing the CVImageBuffer to be used by the request.
-    @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
-    @param options A dictionary with options specifying auxiliary information for the image.
-    @param completionHandler The block that is invoked after the request has been performed.
-*/
-- (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
 @end
 
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2020-08-13 13:18:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2020-08-10 13:40:58.000000000 -0400
@@ -56,10 +56,3 @@
 	VNElementTypeFloat   = 1,		// IEEE 754 single-precision floating point value
 	VNElementTypeDouble  = 2,		// IEEE 754 double-precision floating point value
 };
-
-
-
-
-typedef NSString* VNVideoProcessingOption NS_STRING_ENUM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionFrameCadence API_DEPRECATED_WITH_REPLACEMENT("use VNVideoProcessorRequestProcessingOptions", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionTimeInterval API_DEPRECATED_WITH_REPLACEMENT("use VNVideoProcessorRequestProcessingOptions", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h	2020-08-13 13:18:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h	2020-08-10 13:40:58.000000000 -0400
@@ -42,26 +42,12 @@
 
 	@param	imageHeight				The pixel height of the image.
 
-	@return the point in image coordinates.
+	@return the point in normalized coordinates.
 */
 VN_EXPORT CGPoint VNImagePointForNormalizedPoint(CGPoint normalizedPoint, size_t imageWidth, size_t imageHeight) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
 
 /*!
- @discussion    Returns a point in normalized coordinate space that is projected from a point in a image coordinates
- 
- @param    imagePoint                  The point in image coordinate space.
- 
- @param    imageWidth                  The pixel width of the image.
- 
- @param    imageHeight                The pixel height of the image.
- 
- @return the point in normalized coordinates.
- */
-VN_EXPORT CGPoint VNNormalizedPointForImagePoint(CGPoint imagePoint, size_t imageWidth, size_t imageHeight) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-/*!
 	@discussion	Returns a rectangle in (possibly non-integral) image coordinates that is projected from a rectangle in a normalized coordinate space.
 
 	@param	normalizedRect			The rectangle in the normalized coordinate space of [0..1].
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h	2020-08-21 12:57:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,133 +0,0 @@
-//
-//  VNVideoProcessor.h
-//  Vision
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <Vision/VNDefines.h>
-#import <Vision/VNRequest.h>
-#import <Vision/VNTypes.h>
-#import <CoreMedia/CoreMedia.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-
-/*!
-	@brief An object that defines the cadence at which the video stream is processed.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-NS_SWIFT_NAME(VNVideoProcessor.Cadence)
-@interface VNVideoProcessorCadence : NSObject < NSCopying >
-@end
-
-
-/*!
-	@brief An object that defines a frame-based cadence for processing the video stream.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-NS_SWIFT_NAME(VNVideoProcessor.FrameRateCadence)
-@interface VNVideoProcessorFrameRateCadence : VNVideoProcessorCadence
-- (instancetype) init NS_UNAVAILABLE;
-- (instancetype) initWithFrameRate:(NSInteger)frameRate NS_DESIGNATED_INITIALIZER NS_SWIFT_NAME(init(_:));
-@property (readonly) NSInteger frameRate;
-@end
-
-
-/*!
-	@brief An object that defines a time-based cadence for processing the video stream.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-NS_SWIFT_NAME(VNVideoProcessor.TimeIntervalCadence)
-@interface VNVideoProcessorTimeIntervalCadence : VNVideoProcessorCadence
-- (instancetype) init NS_UNAVAILABLE;
-- (instancetype) initWithTimeInterval:(CFTimeInterval)timeInterval NS_DESIGNATED_INITIALIZER NS_SWIFT_NAME(init(_:));
-@property (readonly) CFTimeInterval timeInterval;
-@end
-
-
-
-/*!
-	@abstract Options applied to a request's processing of the video.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-NS_SWIFT_NAME(VNVideoProcessor.RequestProcessingOptions)
-@interface VNVideoProcessorRequestProcessingOptions : NSObject < NSCopying >
-
-/*!
-	@brief The cadence at which the request should be performed.
-	@discussion If this property is not defined, then every frame will be processed.
-*/
-@property (readwrite, copy, nullable) VNVideoProcessorCadence* cadence;
-
-@end
-
-
-
-
-/*!
-	@abstract	A controller object that is used to perform one or more requests on a video stream.
-	@discussion	VNVideoProcessor handles the video decoding and buffer management, feeding the buffers to the associated requests at the best desired frame rate.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface VNVideoProcessor : NSObject
-
-- (instancetype)init NS_UNAVAILABLE;
-
-/*!
- @brief Creates a VNVideoProcessor to be used for performing requests against a video asset specified by it's URL.
-
- @param videoURL A URL pointing at a video asset on which the requests will be performed. The video format has to be supported by AVFoundation.
-*/
-- (instancetype)initWithURL:(NSURL *)videoURL;
-
-
-/*!
- @brief Add a VNRequest with the specified processing options to be performed on the video.
- @details This method can be called either before calling -analyzeTimeRange:error: or from within one of the already associated request's completion handlers.
-
- @param request The VNRequest to be added to the processing pipeline. If added from within a completionHandler, it will be processed on the same frame that is currently being processed.
- @param processingOptions The options applied to the request's processing of the video.
- @param error Returns an error that happened during scheduling of the requests. Check individual requests results and errors for their respective success and failures. This parameter is optional.
- @return Returns true if the request added to the processing pipeline.
- @note   The VNRequest must have completion handler set otherwise no results can be returned.
- */
-- (BOOL)addRequest:(VNRequest *)request processingOptions:(VNVideoProcessorRequestProcessingOptions *)processingOptions error:(NSError **)error NS_SWIFT_NAME(addRequest(_:processingOptions:));
-- (BOOL)addRequest:(VNRequest *)request withProcessingOptions:(NSDictionary<VNVideoProcessingOption, id>*)processingOptions error:(NSError **)error  API_DEPRECATED_WITH_REPLACEMENT("-addRequest:processingOptions:error:", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-/*!
- @brief Remove a VNRequest from the video processor, which means it won't be performed anymore.
- @details This method can be called either before calling -analyzeTimeRange:error: or from within one of the already associated request's completion handlers.
- 
- @param request The VNRequest to be removed from the processing pipeline.
- @param error Returns an error that happened during processing of the request, such as if the request was not found in the processing queue. This parameter is optional.
- @return Returns true if the request was found and removed from the processing pipeline.
-*/
-- (BOOL)removeRequest:(VNRequest *)request error:(NSError **)error NS_SWIFT_NAME(removeRequest(_:));
-
-
-/*!
- @brief Processes the video over the specified time range.
- @details This call is synchronous and only returns after the video is processed through its duration or an error prevented the processing.
- 
- @param timeRange  Start and duration of the timerange within video to process. If the duration is longer than the video (e.g., kCMTimeIndefinite) the processing stops at the end of the video.
- @param error Returns an error that happened during the starting of the processing queue (for instance if the time range is not valid for the video asset). This parameter is optional.
- @return Returns true if all requests were scheduled and performed. Check individual requests results and errors for their respective success and failures.
- @note   The intersection of the CMTimeRangeMake(start, duration) and CMTimeRangeMake(kCMTimeZero, asset.duration) will determine the timerange of the video to process
- */
-- (BOOL)analyzeTimeRange:(CMTimeRange)timeRange error:(NSError **)error;
-- (BOOL)analyzeWithTimeRange:(CMTimeRange)timeRange error:(NSError **)error API_DEPRECATED_WITH_REPLACEMENT("-analyzeTimeRange:error:", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-
-/*!
- @brief Cancel the processing of the video. This can return before the last request has completed.
- */
-- (void)cancel;
-
-@end
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2020-07-01 13:08:26.000000000 -0400
@@ -71,14 +71,7 @@
     SwiftName: "__boundingBox"
     SwiftPrivate: true
     NullabilityOfRet: N
-    
-- Name: VNContour
-  Properties:
-  - Name: normalizedPoints
-    PropertyKind: Instance
-    SwiftName: __normalizedPoints
-    SwiftPrivate: true
-    Nullability: N
+
 
 SwiftVersions:
 - Version: 4
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h	2020-08-13 13:18:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h	2020-08-10 13:40:58.000000000 -0400
@@ -36,15 +36,8 @@
 #import <Vision/VNTrackRectangleRequest.h>
 #import <Vision/VNDetectHumanRectanglesRequest.h>
 #import <Vision/VNRecognizeAnimalsRequest.h>
-#import <Vision/VNGenerateOpticalFlowRequest.h>
-#import <Vision/VNVideoProcessor.h>
-#import <Vision/VNDetectedPoint.h>
-#import <Vision/VNDetectHumanBodyPoseRequest.h>
-#import <Vision/VNDetectHumanHandPoseRequest.h>
-#import <Vision/VNDetectContoursRequest.h>
-#import <Vision/VNGeometry.h>
-#import <Vision/VNGeometryUtils.h>
-#import <Vision/VNDetectTrajectoriesRequest.h>
+#import <Vision/VNDeprecated.h>
+
 
 /* The version of the Vision framework */
 VN_EXPORT double VNVisionVersionNumber API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));

```