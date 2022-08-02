#Vision.framework
https://github.com/xamarin/xamarin-macios/pull/9523

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h	2020-07-30 18:54:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectContoursRequest.h	2020-08-13 07:35:40.000000000 -0400
@@ -29,7 +29,8 @@
 /*!
  @brief Identifies to the request if detecting a dark object on a light background, or vice versa, to aid in detection. The default value is YES.
  */
-@property (readwrite, nonatomic) BOOL detectDarkOnLight;
+@property (readwrite, nonatomic) BOOL detectsDarkOnLight;
+@property (readwrite, nonatomic) BOOL detectDarkOnLight API_DEPRECATED_WITH_REPLACEMENT("use detectsDarkOnLight", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 /*!
  @brief The limit on the maximum dimension of the image to be used for contour detection. Valid range of values is [64 ... NSUIntegerMax]. The default value is 512.
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h	2020-07-30 18:55:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanBodyPoseRequest.h	2020-08-13 07:37:26.000000000 -0400
@@ -6,65 +6,187 @@
 //
 
 #import <Vision/VNRequest.h>
-#import <Vision/VNDetectedPoint.h>
+#import <Vision/VNObservation.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
 
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNose API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNose API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameNose", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEye API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEye API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEye API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftEye", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEye API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightEye", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftEar API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftEar", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightEar API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightEar", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNeck API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftShoulder API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftShoulder", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightShoulder API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightShoulder", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyNeck API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameNeck", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftElbow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightElbow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftElbow API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftElbow", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightElbow API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightElbow", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftWrist API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftWrist", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightWrist API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightWrist", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftHip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightHip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRoot API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftHip API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftHip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightHip API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightHip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRoot API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRoot", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftKnee API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightKnee API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftKnee API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftKnee", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightKnee API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightKnee", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftAnkle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightAnkle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyLeftAnkle API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameLeftAnkle", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNBodyLandmarkKeyRightAnkle API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointNameRightAnkle", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyFace API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // This will be nose, eyes, and ears
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyTorso API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // This will be shoulders, neck and hips
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftArm API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // This will be shoulders, elbows, and wrists
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightArm API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // Same as above
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftLeg API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // This will be ankles, knees, and hips
-VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightLeg API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // Same as above
 
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyFace API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameFace", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyTorso API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameTorso", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftArm API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameLeftArm", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightArm API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameRightArm", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyLeftLeg API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameLeftLeg", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNBodyLandmarkRegionKeyRightLeg API_DEPRECATED_WITH_REPLACEMENT("VNHumanBodyPoseObservationJointsGroupNameRightLeg", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+
+
+
+
+
+typedef VNRecognizedPointKey VNHumanBodyPoseObservationJointName NS_TYPED_ENUM NS_SWIFT_NAME(VNHumanBodyPoseObservation.JointName) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameNose API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftEye API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightEye API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftEar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightEar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameNeck API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftElbow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightElbow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftHip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightHip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRoot API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftKnee API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightKnee API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameLeftAnkle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanBodyPoseObservationJointName const VNHumanBodyPoseObservationJointNameRightAnkle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+
+
+
+typedef VNRecognizedPointGroupKey VNHumanBodyPoseObservationJointsGroupName NS_TYPED_ENUM NS_SWIFT_NAME(VNHumanBodyPoseObservation.JointsGroupName) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameFace API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // nose, eyes, and ears
+VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameTorso API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // shoulders, neck and hips
+VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameLeftArm API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // left shoulder, left elbow, and left wrist
+VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameRightArm API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // right shoulder, right elbow, and right wrist
+VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameLeftLeg API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // left ankle, left knee, and left hip
+VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameRightLeg API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // right ankle, right knee, and right hip
+VN_EXPORT VNHumanBodyPoseObservationJointsGroupName const VNHumanBodyPoseObservationJointsGroupNameAll API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+
+
+
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
+@interface VNHumanBodyPoseObservation : VNRecognizedPointsObservation
 
 /*!
- @brief Classifies body pose and returns results in -bodyLandmarks property of VNRecognizedPointsObservation.
- The -bodyLandmarks property is a collection of key-value pairs that maps a hand region name to it's normalized coordinate location in an image and gives it a confidence score in a range [0, 1].
+ @brief All of the joint names available in the observation.
  */
+@property (readonly, copy) NSArray<VNHumanBodyPoseObservationJointName>* availableJointNames;
+
+
+
+/*!
+ @brief All of the joints group names available in the observation.
+ */
+@property (readonly, copy) NSArray<VNHumanBodyPoseObservationJointsGroupName>* availableJointsGroupNames;
+
+
+/*!
+ @brief Obtain a specific normalized point for a named human body joint.
+ 
+ @param jointName The name of the human body joint.
+ @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
+ @return the recognized point, or nil if the point could not be obtained.
+*/
+- (nullable VNRecognizedPoint*) recognizedPointForJointName:(VNHumanBodyPoseObservationJointName)jointName error:(NSError**)error NS_SWIFT_NAME(recognizedPoint(_:));
+
+/*!
+ @brief Obtains the collection of points associated with a named human body joints group.
+ 
+ @discussion The obtained collection is a dictionary that provides the mapping of human body join names to the recognized point.
+ 
+ @param jointsGroupName The name of the human body joints group.
+ @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
+ @return a dictionary of recognized points in the group, or nil if an error was encountered.
+*/
+- (nullable NSDictionary<VNHumanBodyPoseObservationJointName, VNRecognizedPoint*>*) recognizedPointsForJointsGroupName:(VNHumanBodyPoseObservationJointsGroupName)jointsGroupName error:(NSError**)error NS_SWIFT_NAME(recognizedPoints(_:));
+
+@end
+
+
+
+
+
+
+/*!
+ @brief Detects specific landmark points on human bodies.
+ @discussion This request will produce a collection of VNHumanBodyPoseObservation objects which describe the pose of each detected human body.
+*/
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNDetectHumanBodyPoseRequest : VNImageBasedRequest
 
-+ (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error;
++ (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-+ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedRecognizedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error;
++ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedRecognizedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointsGroupNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 
 + (nullable NSArray<VNRecognizedPointKey>*) supportedIdentifiedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointKeysForRevision:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 + (nullable NSArray<VNRecognizedPointGroupKey>*) supportedIdentifiedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointGroupKeysForRevision:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointsGroupNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+
+
+
+/*!
+ @brief Obtain the collection of human body joint names that are supported by a given request revision.
+ @param revision The revision of VNDetectHumanBodyPoseRequest being queried.
+ @param error The address of a variable that will be populated with an error upon failure.  If the caller does not need this information, NULL can be passed.
+ @return An array of VNHumanBodyPoseObservationJointName symbols that are supported by the request revision, or nil if a failure occurs.
+*/
++ (nullable NSArray<VNHumanBodyPoseObservationJointName>*) supportedJointNamesForRevision:(NSUInteger)revision error:(NSError **)error;
+
+
+/*!
+ @brief Obtain the collection of human body joints group names that are supported by a given request revision.
+ @param revision The revision of VNDetectHumanBodyPoseRequest being queried.
+ @param error The address of a variable that will be populated with an error upon failure.  If the caller does not need this information, NULL can be passed.
+ @return An array of VNHumanBodyPoseObservationJointsGroupName symbols that are supported by the request revision, or nil if a failure occurs.
+*/
++ (nullable NSArray<VNHumanBodyPoseObservationJointsGroupName>*) supportedJointsGroupNamesForRevision:(NSUInteger)revision error:(NSError **)error;
+
+
+/*!
+ @discussion VNHumanBodyPoseObservation results.
+*/
+@property (readonly, copy, nullable) NSArray<VNHumanBodyPoseObservation*>* results;
 
 @end
 
@@ -73,4 +195,6 @@
 static const NSUInteger VNDetectHumanBodyPoseRequestRevision1 = 1;
 
 
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2020-07-30 08:15:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2020-08-13 07:37:26.000000000 -0400
@@ -7,75 +7,227 @@
 
 
 #import <Vision/VNRequest.h>
-#import <Vision/VNDetectedPoint.h>
+#import <Vision/VNObservation.h>
+
 
 
 NS_ASSUME_NONNULL_BEGIN
 
 
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+/*
+ *	Each finger has three phalanges, separated by two interphalangeal joints.
+ *
+ *	The Distal Interphalangeal (DIP) joint is the first knuckle from the top of the finger. It connects the two bones at the tip of the finger.
+ *
+ *	The Proximal Interphalangeal (PIP) joint is the first joint of the finger and is located between the first two bones of the finger
+ *
+ *	The Metacarpophalangeal (MCP) joint is where the hand bone called the metacarpal meets the finger bones called the phalanges.
+ *
+ *	The Carpometacarpal (CMC) joint forms where the ends of the metacarpal bone at the base of the thumb and the trapezium bone in the wrist meet.
+ *
+ *
+ *                                      Middle
+ *                                       _____
+ *                               Index  |     |  Ring
+ *                               _____  |     |  _____
+ *                              |     | |     | |     |  Little
+ *                              |     | |     | |     |  _____
+ *                              |     | |_____| |     | |     |
+ *                              |_____| |     | |_____| |     |
+ *              Thumb           |     | |     | |     | |_____|  <-- DIP
+ *              ______          |     | |     | |     | |     |
+ *             |      \         |     | |     | |     | |     |
+ *              \      \        |_____| |_____| |_____| |     |
+ *               \      \       |     | |     | |     | |_____|  <-- PIP
+ *        IP -->  \______\      |     | |     | |     | |     |
+ *                 \      \     |     | |     | |     | |     |
+ *                  \      \    |_____| |_____| |_____| |_____|  <-- MCP
+ *                   \      \  /                               \
+ *           MCP -->  \______\ |                               |
+ *                     \      \|                               |
+ *                      \      /                               |
+ *                       \    /  <-- CMC                       |
+ *                        \  /                                 |
+ *                         \/                                  |
+ *                          |                                  |
+ *                           \                                 /
+ *                            \ . . . . . . . . . . . . . . . /
+ *                                          Wrist
+ */
+
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyWrist API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameWrist", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbCMC API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameThumbCMC", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbMP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameThumbMP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameThumbIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameThumbTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexMCP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameIndexMCP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexPIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameIndexPIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexDIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameIndexDIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameIndexTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleMCP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameMiddleMCP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddlePIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameMiddlePIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleDIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameMiddleDIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameMiddleTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingMCP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameRingMCP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingPIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameRingPIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingDIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameRingDIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameRingTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleMCP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameLittleMCP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittlePIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameLittlePIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleDIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameLittleDIP", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleTIP API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointNameLittleTip", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyThumb API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameThumb", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyIndexFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameIndexFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyMiddleFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameMiddleFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyRingFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameRingFinder", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyLittleFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameLittleFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+
+
 
-/*!Finger Joints Anatomy Keys
- *  Finger Joints Anatomy Keys follow definitions from: https://handcare.assh.org/Anatomy/Joints
-*/
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbCMC API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbMP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyThumbTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+typedef VNRecognizedPointKey VNHumanHandPoseObservationJointName NS_TYPED_ENUM NS_SWIFT_NAME(VNHumanHandPoseObservation.JointName) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexPIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyIndexTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameWrist API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddlePIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyMiddleTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameThumbCMC API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameThumbMP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameThumbIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameThumbTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingPIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyRingTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameIndexMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameIndexPIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameIndexDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameIndexTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittlePIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointKey const VNHandLandmarkKeyLittleTIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameMiddleMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameMiddlePIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameMiddleDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameMiddleTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyThumb API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyMiddleFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyIndexFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyRingFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyLittleFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameRingMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameRingPIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameRingDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameRingTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameLittleMCP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameLittlePIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameLittleDIP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointName const VNHumanHandPoseObservationJointNameLittleTip API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+
+
+typedef VNRecognizedPointGroupKey VNHumanHandPoseObservationJointsGroupName NS_TYPED_ENUM NS_SWIFT_NAME(VNHumanHandPoseObservation.JointsGroupName) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameThumb API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameIndexFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameMiddleFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameRingFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameLittleFinger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameAll API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+
+
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
+@interface VNHumanHandPoseObservation : VNRecognizedPointsObservation
 
 /*!
- @brief Classifies hand pose and returns results in -handLandmarks property of VNRecognizedPointsObservation.
- The -handLandmarks property is a collection of key-value pairs that maps a hand region name to it's normalized coordinate location in an image and gives it a confidence score in a range [0, 1].
+ @brief All of the joint names available in the observation.
+ */
+@property (readonly, copy) NSArray<VNHumanHandPoseObservationJointName>* availableJointNames;
+
+
+/*!
+ @brief All of the joints group names available in the observation.
+ */
+@property (readonly, copy) NSArray<VNHumanHandPoseObservationJointsGroupName>* availableJointsGroupNames;
+
+
+/*!
+ @brief Obtain a specific normalized point for a named human hand joint.
+ 
+ @param jointName The name of the human hand joint.
+ @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
+ @return the recognized point, or nil if the point could not be obtained.
+*/
+- (nullable VNRecognizedPoint*) recognizedPointForJointName:(VNHumanHandPoseObservationJointName)jointName error:(NSError**)error NS_SWIFT_NAME(recognizedPoint(_:));
+
+/*!
+ @brief Obtains the collection of points associated with a named human hand joints group.
+ 
+ @discussion The obtained collection is a dictionary that provides the mapping of human hand join names to the recognized point.
+ 
+ @param jointsGroupName The name of the human hand joints group.
+ @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
+ @return a dictionary of recognized points in the group, or nil if an error was encountered.
+*/
+- (nullable NSDictionary<VNHumanHandPoseObservationJointName, VNRecognizedPoint*>*) recognizedPointsForJointsGroupName:(VNHumanHandPoseObservationJointsGroupName)jointsGroupName error:(NSError**)error NS_SWIFT_NAME(recognizedPoints(_:));
+
+@end
+
+
+
+
+/*!
+ @brief Detects specific landmark points on human hands.
+ @discussion This request will produce a collection of VNRecognizedPointsObservation objects which describe the pose of each detected human hand.
  */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNDetectHumanHandPoseRequest : VNImageBasedRequest
 
-+ (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error;
++ (nullable NSArray<VNRecognizedPointKey>*) supportedRecognizedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-+ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedRecognizedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error;
++ (nullable NSArray<VNRecognizedPointGroupKey>*) supportedRecognizedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointsGroupNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 
 + (nullable NSArray<VNRecognizedPointKey>*) supportedIdentifiedPointKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointKeysForRevision:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 + (nullable NSArray<VNRecognizedPointGroupKey>*) supportedIdentifiedPointGroupKeysForRevision:(NSUInteger)revision error:(NSError **)error
-	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedRecognizedPointGroupKeysForRevision:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+	API_DEPRECATED_WITH_REPLACEMENT("Use +supportedJointsGroupNamesForRevision:error:] instead", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+
+
+
 
 /*!
-	@brief Defines an upper bounds to the maximum number of hands that will be processed for key points in an image.
+ @brief Obtain the collection of human hand joint names that are supported by a given request revision.
+ @param revision The revision of VNDetectHumanHandPoseRequest being queried.
+ @param error The address of a variable that will be populated with an error upon failure.  If the caller does not need this information, NULL can be passed.
+ @return An array of VNHumanHandPoseObservationJointName symbols that are supported by the request revision, or nil if a failure occurs.
+*/
++ (nullable NSArray<VNHumanHandPoseObservationJointName>*) supportedJointNamesForRevision:(NSUInteger)revision error:(NSError **)error;
+
+
+/*!
+ @brief Obtain the collection of human hand joints group names that are supported by a given request revision.
+ @param revision The revision of VNDetectHumanHandPoseRequest being queried.
+ @param error The address of a variable that will be populated with an error upon failure.  If the caller does not need this information, NULL can be passed.
+ @return An array of VNHumanHandPoseObservationJointsGroupName symbols that are supported by the request revision, or nil if a failure occurs.
+*/
++ (nullable NSArray<VNHumanHandPoseObservationJointsGroupName>*) supportedJointsGroupNamesForRevision:(NSUInteger)revision error:(NSError **)error;
 
-	@discussion	The complexity in key points determination is scalable by the number of hands to be processed.  All hands detected in an image will be ordered by relative size, with only the N largest ones having key points determined.  The default value for this property is 2.
+/*!
+	@brief Defines an upper bounds to the maximum number of hands that will be processed for key points in an image.
+	@discussion The complexity in key points determination is scalable by the number of hands to be processed.  All hands detected in an image will be ordered by relative size, with only the N largest ones having key points determined.  The default value for this property is 2.
 */
 @property (readwrite, assign) NSUInteger maximumHandCount;
 
+/*!
+	@discussion VNHumanHandPoseObservation results.
+*/
+@property (readonly, copy, nullable) NSArray<VNHumanHandPoseObservation*>* results;
+
 @end
 
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h	2020-07-30 18:54:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTrajectoriesRequest.h	2020-08-13 07:35:40.000000000 -0400
@@ -9,8 +9,12 @@
 
 
 
+@class VNTrajectoryObservation;
+
+
 NS_ASSUME_NONNULL_BEGIN
 
+
 /*!
     @brief A request that detects trajectories of shapes (even small ones) that follow a parabolic path in a sequence of images.
     
@@ -19,33 +23,41 @@
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNDetectTrajectoriesRequest : VNStatefulRequest
 
-
 - (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing completionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_UNAVAILABLE;
 
+
 /*!
-     @brief Create a new video based request
-     
-     @param frameAnalysisSpacing      The reciprocal of maximum rate at which buffers will be processed. The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of the time stamps of the samplebuffers being processed. This property is for instance useful to throttle the processing on slower devices. If this is set to kCMTimeZero then no frames get skipped in the analysis.
-     @param trajectoryLength		The number of points required to analyze a parabola that indicates a trajectory. Must be at least 5.
-     @param maximumImageDimension	The limit on the maximum dimension of the image to be used for trajectory detection. This can be used to reduce the computational cost by doing the analysis on a lower-resolution image, if the object that forms the trajectory is large. The default value is 800. A value bigger than 800 will be ignored.
-     @param completionHandler		The block to be invoked after the request has completed its processing. The completion handler gets executed on the same dispatch queue as the request being executed.
- 
- */
+ @brief Create a new request that will detect the trajectory of a shape in motion.
 
+ @param frameAnalysisSpacing	The reciprocal of the maximum rate at which buffers will be processed. The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of the time stamps of the samplebuffers being processed. This property is for instance useful to throttle the processing on slower devices. If this is set to kCMTimeZero then no frames get skipped in the analysis.
+ @param trajectoryLength		The number of points required to analyze a parabola that indicates a trajectory. Must be at least 5.
+ @param completionHandler		The block to be invoked after the request has completed its processing. The completion handler gets executed on the same dispatch queue as the request being executed.
+ */
 - (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing
-                              trajectoryLength:(NSUInteger)trajectoryLength
-                             completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+							 trajectoryLength:(NSInteger)trajectoryLength
+							completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
+/*!
+	@brief The number of points required to analyze a parabola that indicates a trajectory.
+*/
+@property (readonly) NSInteger trajectoryLength;
 
 /*!
- @brief Specifies the minimum size measured as the radius of the bounding circle of the object to be tracked. This can be used to filter out noise and small objects. The default is zero, which means no filtering is applied. Changing the minimumSize from frame to frame can produce eratic trajectories as objects will either disappear or being added to the tracking base on this filtering. The size is specified in normalized coordinates.
+ @brief Specifies the minimum radius of the bounding circle of the object to be tracked. This can be used to filter out noise and small objects. The default is 0.0, which means no filtering is applied. Changing the property from frame to frame can produce eratic trajectories as objects will either disappear or be added to the tracking base on this filtering. The value is specified in normalized coordinates.
  */
-@property (readwrite, nonatomic, assign) float minimumObjectSize;
+@property (readwrite, nonatomic, assign) float objectMinimumNormalizedRadius;
+@property (readwrite, nonatomic, assign) float minimumObjectSize API_DEPRECATED_WITH_REPLACEMENT("use objectMinimumNormalizedRadius", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 /*!
- @brief Specifies the maximum size measured as the radius of the bounding circle of the object to be tracked. This can be used to filter out unwanted trajectories from larger objects moving through the scene. The default is one, which means no filtering is applied. Changing the maximum from frame to frame can produce eratic trajectories as objects will either disappear or being added to the tracking base on this filtering. The size is specified in normalized coordinates.
+ @brief Specifies the maximum radius of the bounding circle of the object to be tracked. This can be used to filter out unwanted trajectories from larger objects moving through the scene. The default is 1.0, which means no filtering is applied. Changing the maximum from frame to frame can produce eratic trajectories as objects will either disappear or be added to the tracking base on this filtering. The size is specified in normalized coordinates.
  */
-@property (readwrite, nonatomic, assign) float maximumObjectSize;
+@property (readwrite, nonatomic, assign) float objectMaximumNormalizedRadius;
+@property (readwrite, nonatomic, assign) float maximumObjectSize API_DEPRECATED_WITH_REPLACEMENT("use objectMaximumNormalizedRadius", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+/*!
+ @brief Provides VNTrajectoryObservation results.
+*/
+@property (readonly, copy, nullable) NSArray<VNTrajectoryObservation*>* results;
 
 @end
 
@@ -55,4 +67,3 @@
 
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 static const NSUInteger VNDetectTrajectoriesRequestRevision1 = 1;
-
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h	2020-07-30 18:54:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectedPoint.h	2020-08-13 07:35:40.000000000 -0400
@@ -13,38 +13,47 @@
 
 
 typedef NSString * VNRecognizedPointKey NS_STRING_ENUM;
+
 typedef NSString * VNRecognizedPointGroupKey NS_STRING_ENUM;
 
 
+
 /*!
  @class VNDetectedPoint
- @brief VNPoint is a tuple of a single normalized point in an image and a confidence. It should be noted that VNPoint is not intended as an overall replacement of CGPoint or NSPoint or vec2 but is used by observations that detect points of interest.
+ @brief VNDetectedPoint is a VNPoint with a confidence value.
+ @discussion It should be noted that VNDetectedPoint is not intended as an overall replacement of CGPoint, NSPoint or vec2, but is used by observations that detect points of interest.
  */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNDetectedPoint : VNPoint
 
++ (instancetype) new NS_UNAVAILABLE;
 - (instancetype) init NS_UNAVAILABLE;
+- (instancetype) initWithX:(double)x y:(double)y NS_UNAVAILABLE;
+- (instancetype) initWithLocation:(CGPoint)location NS_UNAVAILABLE;
+
 
 /*!
-@brief Confidence in likelyhood of VNPoint being accurate, in range of [0.0, 1.0]
+@brief The confidence in the accuracy of the location, in the range of [0.0, 1.0].
 */
-@property (readonly, nonatomic) VNConfidence confidence;
+@property (readonly) VNConfidence confidence;
 
 @end
 
 
+
 /*!
  @class VNRecognizedPoint
- @brief An extension of VNPoint that gives the point a label. It should be noted that VNPoint is not intended as an overall replacement of CGPoint or NSPoint or vec2 but is used by observations that detect labeled points of interest.
-        The observation that takes advantage of this class is VNRecognizedPointsObservation.
+ @brief An extension of VNDetectedPoint that associates an identifier to the point.
+ @discussion It should be noted that VNRecognizedPoint is not intended as an overall replacement of CGPoint, NSPoint or vec2, but is used by observations that recognize labeled points of interest.
  */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNRecognizedPoint : VNDetectedPoint
 
 /*!
-@brief A  label for a VNPoint
-*/
-@property (readonly, nonatomic, copy) NSString* identifier;
+ @brief The is the identifier that provides context as to the kind of point that was recognized.
+ @discussion The string is defined by the model that recognized the point. Usually these are technical labels that are not localized and not meant to be used directly to be presented to an end user in the UI.
+ */
+@property (readonly, copy) VNRecognizedPointKey identifier;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h	2020-07-30 18:54:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGenerateOpticalFlowRequest.h	2020-08-13 07:35:40.000000000 -0400
@@ -12,15 +12,17 @@
 
 
 /*!
- @brief  The level options to favor speed or accuracy.
+ @brief The level of optical flow computational accuracy.
  */
-typedef NS_ENUM(NSUInteger, VNOpticalFlowGenerateLevel)
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
+typedef NS_ENUM(NSUInteger, VNGenerateOpticalFlowRequestComputationAccuracy)
 {
-    VNOpticalFlowGenerateLevelLow = 0,
-    VNOpticalFlowGenerateLevelMedium,
-    VNOpticalFlowGenerateLevelHigh,
-    VNOpticalFlowGenerateLevelVeryHigh,
-};
+    VNGenerateOpticalFlowRequestComputationAccuracyLow = 0,
+    VNGenerateOpticalFlowRequestComputationAccuracyMedium,
+    VNGenerateOpticalFlowRequestComputationAccuracyHigh,
+    VNGenerateOpticalFlowRequestComputationAccuracyVeryHigh
+
+} NS_SWIFT_NAME(VNGenerateOpticalFlowRequest.ComputationAccuracy);
 
 
 /*!
@@ -30,22 +32,38 @@
  @discussion	Because this request works at the pixel level, both images must have the same dimensions in order for the request to be successfully performed.
 				Setting a region of interest will isolate where the change determination is performed; however, the resultant observation will still be reported
 				with a full resolution VNPixelBufferObservation.
+				
                 Optical flow requests are very resource intensive, so it is recommended that only one request at a time be created and that the handler
                 where the request was issued be released immediately after generating optical flows.
+
+				Example usage:
+
+					- (nullable VNPixelBufferObservation*) opticalFlowFromImage:(CVPixelBufferRef)fromImage toImage:(CVPixelBuffer)toImage error:(NSError**)error
+					{
+						VNImageRequestHandler* imageRequestHandler = [[VNImageRequestHandler alloc] initWithCVPixelBuffer:fromImage options:@{}];
+						VNGenerateOpticalFlowRequest* request = [[VNGenerateOpticalFlowRequest alloc] initWithTargetedCVPixelBuffer:toImage options:@{}];
+						if (![imageRequestHandler performRequests:@[ request ] error:error])
+						{
+							return nil;
+						}
+
+						return [[request results] firstObject];
+					}
 */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNGenerateOpticalFlowRequest : VNTargetedImageRequest
 
 /*!
- @brief The level used to compute the optical flow. Default is VNOpticalFlowGenerateLevelMedium.
+ @brief The level of accuracy used to compute the optical flow. Default is VNGenerateOpticalFlowRequestComputationAccuracyMedium.
+ @discussion The computational time typically trends with the accuracy level.  This parameter allows for selective tuning by the client application.
  */
-@property(readwrite, nonatomic) VNOpticalFlowGenerateLevel generateLevel;
+@property (readwrite, nonatomic) VNGenerateOpticalFlowRequestComputationAccuracy computationAccuracy;
 
 /*!
  @brief Pixel format type of the output buffer. Valid values are kCVPixelFormatType_TwoComponent32Float and kCVPixelFormatType_TwoComponent16Half.
         Default is kCVPixelFormatType_TwoComponent32Float.
  */
-@property(readwrite, nonatomic) OSType outputPixelFormat;
+@property (readwrite, nonatomic) OSType outputPixelFormat;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h	2020-07-31 13:10:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometry.h	2020-08-13 13:11:53.000000000 -0400
@@ -19,52 +19,64 @@
 @class VNVector;
 
 /*!
- @class VNPoint
- @brief VNPoint represents a single, two-dimensional point in an image. Once cretaed, VNPoint objects are immutable.
+@class VNPoint
+@brief VNPoint represents a single, immutable, two-dimensional point in an image.
+@discussion It should be noted that VNPoint is not intended as an overall replacement of CGPoint, NSPoint or vec2, but is used by observations that need to present points which may contain additional metadata.
  */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNPoint : NSObject<NSCopying, NSSecureCoding>
 
 /*!
-@brief Returns a VNPoint object that represents the Origin  [0.0; 0.0]
+@brief Returns a VNPoint object that represents the location of (0.0, 0.0).
 */
 @property (class, strong, readonly) VNPoint *zeroPoint;
 
 /*!
-@brief Returns a VNPoint object that is shifted by X and Y offsets of the vector
+@brief Returns a new VNPoint object that is shifted by X and Y offsets of the vector.
+
+@param vector	The vector offset to be applied to a source point.
+@param point	The source point.
+@return the translated point.
 */
-+ (VNPoint*)pointByApplyingVector:(VNVector*)vector toPoint:(VNPoint*)point;
++ (VNPoint*)pointByApplyingVector:(VNVector*)vector toPoint:(VNPoint*)point NS_SWIFT_NAME(apply(_:to:));
+
 
+/*!
+@brief Returns the Euclidean distance between two VNPoint objects.
+*/
++ (double)distanceBetweenPoint:(VNPoint*)point1 point:(VNPoint*)point2 NS_SWIFT_NAME(distance(_:_:)) API_DEPRECATED_WITH_REPLACEMENT("use -distanceToPoint:", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 /*!
-@brief Returns calculated distance between two VNPoint objects
+@brief Returns the Euclidean distance to another point.
+@param point The destination point.
+@return the Euclidean distance between the target and specified points.
 */
-+ (double)distanceBetweenPoint:(VNPoint*)point1 point:(VNPoint*)point2;
+- (double) distanceToPoint:(VNPoint*)point NS_SWIFT_NAME(distance(_:));
 
 
 /*!
-@brief Initializes a VNPoint object from X and Y coordinates
+@brief Initializes a VNPoint object from X and Y coordinates.
 */
 - (instancetype)initWithX:(double)x y:(double)y NS_DESIGNATED_INITIALIZER;
 
 /*!
-@brief Initializes a VNPoint object from CGPoint
+@brief Initializes a VNPoint object from a CGPoint.
 */
 - (instancetype)initWithLocation:(CGPoint)location;
 
 
 /*!
-@brief Returns X and Y coordinate of the point, as CGPoint type, with respect to the Origin of the coordinate system the point is defined in
+@brief Returns the X and Y coordinates of the point, as CGPoint type, with respect to the origin of the coordinate system the point is defined in.
 */
 @property (readonly) CGPoint location;
 
 /*!
-@brief Returns X coordinate of the point with respect to the Origin of the coordinate system the point is defined in
+@brief Returns the X coordinate of the point with respect to the origin of the coordinate system the point is defined in.
 */
 @property (readonly) double x;
 
 /*!
-@brief Returns Y coordinate of the point with respect to the Origin of the coordinate system the point is defined in
+@brief Returns the Y coordinate of the point with respect to the origin of the coordinate system the point is defined in.
 */
 @property (readonly) double y;
 
@@ -76,85 +88,85 @@
 
 /*!
 @class VNVector
-@brief VNVector is a two-dimensional vector represented its X and Y axis projections. Once cretaed, VNVector objects are immutable.
+@brief VNVector is a two-dimensional vector represented its X and Y axis projections. Once created, VNVector objects are immutable.
 */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNVector : NSObject<NSCopying, NSSecureCoding>
 
 /*!
-@brief Returns a VNVector object with zero length. Theta for zeroVector is not defined (NaN)
+@brief Returns a VNVector object with zero length. The theta for zeroVector is not defined (NaN).
 */
 @property (class, strong, readonly) VNVector *zeroVector;
 
 /*!
-@brief Returns a vector that is normalized by preserving direction, such as |v|, or vector length = 1.0
+@brief Returns a vector that is normalized by preserving direction, such as |v|, or vector length = 1.0.
 */
 + (VNVector*)unitVectorForVector:(VNVector*)vector;
 
 /*!
-@brief Returns a vector that whose X and Y projections multiplied by a scalar value
+@brief Returns a vector that whose X and Y projections multiplied by a scalar value.
 */
 + (VNVector*)vectorByMultiplyingVector:(VNVector*)vector byScalar:(double)scalar;
 
 /*!
-@brief Adds two vectors v1 and v2 and returns a resulting vector v, such as v = v1 + v2
+@brief Adds two vectors v1 and v2 and returns a resulting vector v, such as v = v1 + v2.
 */
 + (VNVector *)vectorByAddingVector:(VNVector *)v1 toVector:(VNVector *)v2;
 
 /*!
-@brief Substructs vector v1 from v2 and returns a resulting vector v, such as v = v2 - v1
+@brief Substructs vector v1 from v2 and returns a resulting vector v, such as v = v2 - v1.
 */
 + (VNVector *)vectorBySubtractingVector:(VNVector *)v1 fromVector:(VNVector *)v2;
 
 /*!
-@brief Caclulates a dot product (aka 'scalar product' or 'inner product') of two vectors v1 and v2 and returns dot product value
+@brief Caclulates a dot product (aka 'scalar product' or 'inner product') of two vectors v1 and v2 and returns dot product value.
 */
 + (double)dotProductOfVector:(VNVector *)v1 vector:(VNVector *)v2;
 
 
 /*!
-@brief Initializes a vector in Cartesian Coordinate space, using its X and Y axis projections
+@brief Initializes a vector in Cartesian Coordinate space, using its X and Y axis projections.
 */
 - (instancetype)initWithXComponent:(double)x yComponent:(double)y NS_DESIGNATED_INITIALIZER;
 
 /*!
 @brief Initializes a vector in polar coordinate space, using R and Theta (radians), where R is the length of the vector and
-       Theta is the ange that the vector forms with the positive direction of X axis
+       Theta is the ange that the vector forms with the positive direction of X axis.
 */
 - (instancetype)initWithR:(double)r theta:(double)theta;
 
 /*!
-@brief Initializes a vector in Cartesian Coordinate space, using two VNPoints - the head and the tail of the vector
+@brief Initializes a vector in Cartesian Coordinate space, using two VNPoints - the head and the tail of the vector.
 */
 - (instancetype)initWithVectorHead:(VNPoint*)head tail:(VNPoint*)tail;
 
 
 /*!
-@brief Signed projection on X-axis, or X component of the vector. Sign determines direction the vector is facing in X direction
+@brief Signed projection on X-axis, or X component of the vector. Sign determines direction the vector is facing in X direction.
 */
 @property (readonly) double x;
 /*!
-@brief Signed projection on Y-axis, or Y component of the vector. Sign determines direction the vector is facing in Y direction
+@brief Signed projection on Y-axis, or Y component of the vector. Sign determines direction the vector is facing in Y direction.
 */
 @property (readonly) double y;
 
 /*!
-@brief Radius, or absolute value, or length of the vector
+@brief Radius, or absolute value, or length of the vector.
 */
 @property (readonly) double r;
 
 /*!
-@brief Angle between vector direction and positive direction of X axis
+@brief Angle between the vector direction and positive direction of X axis.
 */
 @property (readonly) double theta;
 
 /*!
-@brief Returns a length, or absolute value, of the vector
+@brief Returns a length, or absolute value, of the vector.
 */
 @property (readonly) double length;
 
 /*!
-@brief Returns a length ^ 2 of a vector
+@brief Returns a length ^ 2 of a vector.
 */
 @property (readonly) double squaredLength;
 
@@ -166,51 +178,51 @@
 
 /*!
 @class VNCircle
-@brief VNCircle is two-dimensional circle represented by the center point 'center' and its radius 'radius'. Once cretaed, VNCircle objects are immutable.
+@brief VNCircle is two-dimensional circle represented by the center point 'center' and its radius 'radius'. Once created, VNCircle objects are immutable.
 */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNCircle : NSObject<NSCopying, NSSecureCoding>
 
 /*!
-@brief Returns a VNCircle object with center at the Origin [0.0; 0.0] and zero radius
+@brief Returns a VNCircle object with center at the Origin [0.0; 0.0] and zero radius.
 */
 @property (class, strong, readonly) VNCircle *zeroCircle;
 
 
 /*!
-@brief Initializes VNCircle object with given circle center and circle radius
+@brief Initializes VNCircle object with given circle center and circle radius.
 */
 - (instancetype)initWithCenter:(VNPoint*)center radius:(double)radius NS_DESIGNATED_INITIALIZER;
 
 /*!
-@brief Initializes VNCircle object with given circle center and circle diameter
+@brief Initializes VNCircle object with given circle center and circle diameter.
 */
 - (instancetype)initWithCenter:(VNPoint*)center diameter:(double)diameter;
 
 
 /*!
-@brief Returns YES if the point is inside the circle, including the boundary
+@brief Returns YES if the point is inside the circle, including the boundary.
 */
 - (BOOL)containsPoint:(VNPoint*)point;
 
 /*!
-@brief Returns YES if the point is within the ring bound by two circles [radius - delta; radius + delta]
+@brief Returns YES if the point is within the ring bound by two circles [radius - delta; radius + delta].
 */
 - (BOOL)containsPoint:(VNPoint*)point inCircumferentialRingOfWidth:(double)ringWidth;
 
 
 /*!
-@brief Returns circle center
+@brief Returns circle center.
 */
 @property (strong, readonly) VNPoint *center;
 
 /*!
-@brief Returns circle radius
+@brief Returns circle radius.
 */
 @property (readonly) double radius;
 
 /*!
-@brief Returns circle diameter
+@brief Returns circle diameter.
 */
 @property (readonly) double diameter;
 
@@ -219,45 +231,52 @@
 
 
 /*!
- @brief The VNContour class is used for iterating over a the the contours returned in VNContoursObservation.
- @discussion This class is non-serializable. Serialization is done on the observation. The indexPath can be used to retrieve this specific contour from the observation after deserialization.
+  @brief The VNContour class describes a contour provided by a VNContoursObservation.
+
+  @discussion	VNContour objects are lightweight objects that act as a façade which allows access to a small slice of the usually much larger block of data owned by a VNContoursObservation that represents all of the contours detected in an image.
+				While the interface does present the notion of a hierarchy of parent/child contours, the implementation purposefully does not contain any explicit internal bookkeeping for this relationship.  Instead, contours are uniquely identified via their indexPath property.
+				As a side effect of this choice, repeated calls to methods that would return relational contours (e.g., -childContours or -childContourAtIndex:error:) are NOT guaranteed to return the same VNContour instances over and over again.  If this kind of parent/child object stability is an absolute requirement of the client, then they are responsible for creating the necessary data structures to represent and build that instance-stable hierarchy.
  */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNContour : NSObject<NSCopying, VNRequestRevisionProviding>
 
++ (instancetype) new NS_UNAVAILABLE;
 - (instancetype) init NS_UNAVAILABLE;
 
 /*!
- @brief The NSIndexPath of this contour.
+ @brief The path to the target VNContour as it is stored in the owning VNContoursObservation's hierarchy of contours.
  */
 @property (readonly) NSIndexPath * indexPath;
 
 /*!
- @brief The total number of child contours detected.
+ @brief The total number of child contours in the target contour.
+ @discussion The use of this property is prefered over childContours.count due to the cost of building the child objects.
  */
-@property (readonly) NSUInteger childContourCount;
+@property (readonly) NSInteger childContourCount;
+
 
 /*!
- @brief An array of the child contours (i.e. contours that are enclosed by this  contour).
+ @brief The array of the contours enclosed by the target contour.
+ @discussion This property may come with the cost of instantiating new VNContour objects; therefore, clients are strongly encouraged to hold the results in a local variable instead of repeatedly invoking it.
  */
 @property (readonly) NSArray<VNContour *> * childContours;
 
 /*!
  @brief Returns a VNContour object that is a child of this VNContour at the specified index.
  @param childContourIndex The index into the childContours array.
- @param error The error returned if the index is out of range.
- @return The VNContour object at the spefiied index path.
+ @param error The error returned if the child contour cannot be provided.
+ @return The VNContour object at the spefiied index path, or nil of a failure occurs.
  */
 - (nullable VNContour *) childContourAtIndex:(NSUInteger)childContourIndex error:(NSError **)error;
 
 /*!
- @brief The number of points for the contour.
+ @brief The number of points that describe the contour.
  */
-@property (readonly) NSUInteger pointCount;
+@property (readonly) NSInteger pointCount;
 
 /*!
- @brief The array of  points in normalized coordinates for the contour.
- @discussion Provides the address of a buffer containing the array of CGPoints.  This buffer is owned by the target object and is guaranteed to exist as long as this VNContour instance exists.
+ @brief The array of points in normalized coordinates that describe the contour.
+ @discussion Provides the address of a buffer containing the array of (x,y) points stored as a simd_float2 value.  This buffer is owned by the target object and is guaranteed to exist as long as this VNContour instance exists.
 */
 @property (readonly) simd_float2 const * normalizedPoints NS_RETURNS_INNER_POINTER;
 
@@ -265,7 +284,7 @@
  @brief The contour represented as a CGPath in normalized coordinates.
  @details The path is owned by this object and therefore will be alive as long as the the observation is alive.
  */
-@property (readonly) CGPathRef normalizedPath CF_RETURNS_NOT_RETAINED;
+@property (readonly) CGPathRef normalizedPath NS_RETURNS_INNER_POINTER;
 
 /*!
  @brief The aspect ratio of the contour from the original image aspect ration expressed as width/height
@@ -274,14 +293,14 @@
 
 
 /*!
- @brief Simplifies the contour to a polygon using a Ramer Douglas Peucker Algorithm
- @discussion See https://en.wikipedia.org/wiki/Ramer–Douglas–Peucker_algorithm
+ @brief Simplifies the contour's collection of points into a polygon using the Ramer Douglas Peucker Algorithm.
+ @discussion See <https://en.wikipedia.org/wiki/Ramer–Douglas–Peucker_algorithm>
  @param epsilon Points that have a perpendicular distance to the line segment they are on that greather than epsilon are kept, others are eliminated.
  @param error The error returned if a simplified contour cannot be created.
- @return The VNContour object with a simplified polygon consisting of a subset of the points that defined the original VNContour.
+ @return A new VNContour object with a simplified polygon consisting of a subset of the points that defined the original VNContour.
  */
 - (nullable VNContour *) polygonApproximationWithEpsilon:(float)epsilon 
-												   error:(NSError **)error;
+												   error:(NSError **)error NS_SWIFT_NAME(polygonApproximation(epsilon:));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h	2020-07-31 13:12:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeometryUtils.h	2020-08-13 13:11:53.000000000 -0400
@@ -45,7 +45,7 @@
 + (nullable VNCircle*)boundingCircleForPoints:(NSArray<VNPoint*>*)points
                                         error:(NSError**)error;
 + (nullable VNCircle*)boundingCircleForSIMDPoints:(simd_float2 const *)points
-                                       pointCount:(NSUInteger)pointCount
+                                       pointCount:(NSInteger)pointCount
                                             error:(NSError**)error;
 
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2020-07-31 13:10:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2020-08-13 13:18:06.000000000 -0400
@@ -274,19 +274,19 @@
 @details These are the unprocessed centroid points of the detected contour that is tracked on the trajectory. The points may be slightly off the ideal trajectory as these are the measured points that fall within the allowed tolerance. The maximum number or past points is limited by the maximum trajectory length set in the request.
 */
 @property (readonly, nonatomic, copy) NSArray<VNPoint *> *detectedPoints;
+
 /*!
 @brief The centroids of  the calculated trajectory from the detected points.
 @details These are the calculated centroid points along the ideal trajectory described by the parabolic equation. The equation and the projected points of the detected trajectory get refined over time. The maximum number of cached points is limited by the maximum points needed to describe the trajectory together with the parabolic equation.
 */
 @property (readonly, nonatomic, copy) NSArray<VNPoint *> *projectedPoints;
+
 /*!
-@brief The coefficients of the parabolic equation (y = a*x^2 + b*x + c).
+@brief The coefficients of the parabolic equation y = a*x^2 + b*x + c.
 @details This equation describes the parabola on which the detected contour is traveling. The equation and the projected points get refined over time of the detected trajectory.
 */
 @property (readonly, nonatomic) simd_float3 equationCoefficients;
 
-
-
 @end
 
 
@@ -478,25 +478,48 @@
 
 @class VNContour;
 
-/*!
- @brief An observation that provides all the detected contours in an image
+/*
+ * @brief An observation that provides all of the detected contours in an image.
+ * @discussion Contours can be referenced as a flattened array or as a tree of enclosing parent contours to enclosed child contours.
+ *
+ *      ┌ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─
+ *                         ┌───────────────────┐   │
+ *      │        Λ         │       ┌─────────┐ │
+ *              ╱ ╲        │       │         │ │   │
+ *      │      ╱   ╲       │       │         │ │
+ *            ╱     ╲      │       │ C       │ │   │
+ *      │    ▕   A   ▏     │       └─────────┘ │
+ *            ╲     ╱      │                   │   │
+ *      │      ╲   ╱       │ B                 │
+ *              ╲ ╱        └───────────────────┘   │
+ *      │        V
+ *                                                 │
+ *      └ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─
+ *
+ *	        Contour A index 0, index path [0].
+ *	        Contour B index 1, index path [1].
+ *	        Contour C index 2, index path [1, 0].
  */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNContoursObservation : VNObservation
 
 /*!
  @brief The total number of contours detected.
- @details This value can be used to determine the number of indices available for calling contourAtIndex.
  */
-@property (readonly) NSUInteger contourCount;
+@property (readonly) NSInteger contourCount;
 
 /*!
  @brief Returns the VNContour object at the specified index, irrespective of hierarchy.
- @param contourIndex The index of the contour to request. Valid values are in the range of 0 to the value of the contourCount property minus 1, [0 ... contourCount-1].
+ @param contourIndex The index of the contour to request. Valid values are in the range [0..contourCount-1].
  @param error The error returned if the index path is out of range.
  @return The detected VNContour at the specified index without regard to hierarchy.
  */
-- (nullable VNContour *) contourAtIndex:(NSUInteger)contourIndex error:(NSError **)error;
+- (nullable VNContour *) contourAtIndex:(NSInteger)contourIndex error:(NSError **)error;
+
+/*!
+ @brief The total number of top-level contours detected.
+ */
+@property (readonly) NSInteger topLevelContourCount;
 
 /*!
  @brief An array of the top level contours (i.e. contours that are not enclosed inside another contour),.
@@ -515,7 +538,7 @@
 - (nullable VNContour *) contourAtIndexPath:(NSIndexPath *)indexPath error:(NSError **)error;
 
 /*!
- @brief All the contours represented as a CGPath in normalized coordinates.
+ @brief Obtain all of the contours represented as a CGPath in normalized coordinates.
  @details The path is owned by the observation and therefore will be alive as long as the the observation is alive.
  */
 @property (readonly) CGPathRef normalizedPath CF_RETURNS_NOT_RETAINED;
@@ -525,75 +548,67 @@
 
 #pragma mark ---- VNRecognizedPointsObservation ----
 
+
+VN_EXPORT VNRecognizedPointGroupKey const VNRecognizedPointGroupKeyAll API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+
 /*!
  @class VNRecognizedPointsObservation
  @superclass VNObservation
  @brief VNRecognizedPointsObservation is a request result detailing points in an image.
- @discussion Is the result of requests that detect points of interest like VNDetectHumanBodyPoseRequest or VNDetectHumanHandPoseRequest.
- 
  */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNRecognizedPointsObservation : VNObservation
 
-VN_EXPORT VNRecognizedPointGroupKey const VNRecognizedPointGroupKeyAll;
-
-
++ (instancetype) new NS_UNAVAILABLE;
 - (instancetype) init NS_UNAVAILABLE;
 
 
 /*!
- @brief The availableKeys property returns all of the point keys usable with the observation
+ @brief Returns all of the point group keys available in the observation.
  */
 @property (readonly, copy) NSArray<VNRecognizedPointKey>* availableKeys;
 
 
 /*!
- @brief The availableGroupKeys property returns all of the point group labels usable with the observation
+ @brief The availableGroupKeys property returns all of the point group labels usable with the observation.
  */
 @property (readonly, copy) NSArray<VNRecognizedPointGroupKey>* availableGroupKeys;
 
-
 /*!
-@brief    Obtains the grouping of normalized recognized points.
+ @brief Obtains a specific normalized recognized point.
  
-@discussion A dictionary that maps a landmark region key name to the corresponding VNIdentifiedPoint, which represents the normalized landmark point and its confidence.
-
-@return the dictionary of key-region points.
+ @param pointKey The key specifying the desired recognized point.
+ 
+ @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
+ 
+ @return the recognized point, or nil if the specific point is not defined.
 */
-- (nullable NSDictionary<VNRecognizedPointKey, VNRecognizedPoint*>*) recognizedPointsForGroupKey:(VNRecognizedPointGroupKey)groupKey error:(NSError**)error;
-
+- (nullable VNRecognizedPoint*) recognizedPointForKey:(VNRecognizedPointKey)pointKey error:(NSError**)error;
 
 /*!
-@brief    Obtains a specific normalized recognize point.
-
-@param pointKey The key specifying the desired recognized point.
-@param error The error returned if the point could not be obtained.
-@return the recognized point, or nil if the specific point is not defined.
+ @brief Obtains the collection of points associated with an identified grouping.
+ 
+ @discussion The obtained collection is a dictionary that provides the mapping of a recognized point's key to the recognized point.
+ 
+ @param groupKey The key representing a specific grouping of points.
+ @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
+ @return the dictionary of recognized points in the group, or nil if an error was encountered.
 */
-- (nullable VNRecognizedPoint*) recognizedPointForKey:(VNRecognizedPointKey)pointKey error:(NSError**)error;
-
-
+- (nullable NSDictionary<VNRecognizedPointKey, VNRecognizedPoint*>*) recognizedPointsForGroupKey:(VNRecognizedPointGroupKey)groupKey error:(NSError**)error;
 
 /*!
-@brief    Returns the grouping of normalized point coordinates and confidences in an MLMultiArray format.
+ @brief    Returns the recognized points packaged into an MLMultiArray.
  
-@discussion A MLMultiArray that contains the raw data output of the returned points in the form (x coordinate, y coordinate, confidence) in the format expected by CreateML action recognition models.
-            The datatype of the elements in the array is double and the dimensions are [1, 3, # of possible points].  If a point expected is not found, the MLMultiArray will be populated with 0s
+ @discussion The MLMultiArray will contain the raw data output of (x coordinate, y coordinate, confidence) for specific points in the format expected by CreateML action recognition models.
+ The datatype of the elements in the array is double and the dimensions are [1, 3, # of possible points].  If an expected point key is not available in the obeservation, that entry in the MLMultiArray will be populated with 0s.
+
+ @param error The address of a variable that will be populated with the error that describes the failure.  If the caller does not require this information, NULL can be passed.
 
-@return the MLMultiArray representation of key-region points.
+ @return the MLMultiArray representation of the points, or nil if an error was encountered.
 */
 - (nullable MLMultiArray*) keypointsMultiArrayAndReturnError:(NSError**)error;
 
-
-@end
-
-
-
-API_DEPRECATED_WITH_REPLACEMENT("Use VNRecognizedPointsObservation instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0))
-@interface VNIdentifiedPointsObservation : VNRecognizedPointsObservation
-
-- (nullable NSDictionary<VNRecognizedPointKey, VNRecognizedPoint*>*) identifiedPointsForGroupKey:(VNRecognizedPointGroupKey)groupKey error:(NSError**)error
-				API_DEPRECATED_WITH_REPLACEMENT("Use -[VNRecognizedPointsObservation recognizedPointsForGroupKey:error:] instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 @end
 
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2020-07-31 13:10:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2020-08-13 13:11:52.000000000 -0400
@@ -72,7 +72,7 @@
  @brief initWithCVPixelBuffer:options creates a VNImageRequestHandler to be used for performing requests against the image passed in as buffer.
  
  @param pixelBuffer A CVPixelBuffer containing the image to be used for performing the requests. The content of the buffer cannot be modified for the lifetime of the VNImageRequestHandler.
- 
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
  */
 - (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -89,7 +89,7 @@
  @brief initWithCGImage:options creates a VNImageRequestHandler to be used for performing requests against the image passed in as a CGImageRef.
  
  @param image A CGImageRef containing the image to be used for performing the requests. The content of the image cannot be modified.
- 
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
  */
 - (instancetype)initWithCGImage:(CGImageRef)image options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -180,26 +180,23 @@
 
 
 /*!
- @brief initWithCMSampleBuffer:options creates a VNImageRequestHandler to be used for performing requests against the image buffer contained in the CMSampleBufferRef
+ @brief Creates a VNImageRequestHandler to be used for performing requests against the image buffer contained in the CMSampleBufferRef
  
- @param sampleBuffer A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain an imageBuffer, be valid and ready.
+ @param sampleBuffer A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain a CVImageBuffer, be valid and ready.
  @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
- @note CMSampleBuffers can contain metadata like the camera intrinsics that will be used by algorithms supporting it unless overwritten by the options.
- 
+ @note CMSampleBuffers can contain metadata like camera intrinsics that will be used by algorithms supporting it unless overwritten by the options.
  */
 - (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /*!
- @brief initWithCMSampleBuffer:options creates a VNImageRequestHandler to be used for performing requests against the image buffer contained in the CMSampleBufferRef
+ @brief Creates a VNImageRequestHandler to be used for performing requests against the image buffer contained in the CMSampleBufferRef
  
- @param sampleBuffer A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain an imageBuffer, be valid and ready.
+ @param sampleBuffer A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain a CVImageBuffer, be valid and ready.
  @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
  @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
- @note CMSampleBuffers can contain metadata like the camera intrinsics that will be used by algorithms supporting it unless overwritten by the options.
-
- @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
- 
+ @note CMSampleBuffers can contain metadata like camera intrinsics that will be used by algorithms supporting it unless overwritten by the options.
+ @note:  Because CoreImage is unable to render certain pixel formats in the iOS simulator, request results may not be accurate in those cases.
  */
 - (instancetype)initWithCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
@@ -366,11 +363,11 @@
 
 
 /*!
-     @brief Perform requests on the image buffer contained in the CMSampleBufferRef.
+    @brief Perform requests on the image buffer contained in the CMSampleBufferRef.
 
 	@param	requests		The VNRequests to be performed on the image.
 
-	@param	sampleBuffer	A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain an imageBuffer, be valid and ready.
+	@param	sampleBuffer	A CMSampleBuffer containing an image that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain a CVImageBuffer, be valid and ready.
 
 	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
  */
@@ -378,11 +375,11 @@
 
 
 /*!
-     @brief Perform requests on the image buffer contained in the CMSampleBufferRef.
+    @brief Perform requests on the image buffer contained in the CMSampleBufferRef.
      
 	@param	requests		The VNRequests to be performed on the image.
      
-	@param	sampleBuffer	A CMSampleBuffer containing the imageBuffer that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain an imageBuffer, be valid and ready.
+	@param	sampleBuffer	A CMSampleBuffer containing an image that will be used for performing the requests. Not all types of sample buffers are supported. They need to contain a CVImageBuffer, be valid and ready.
      
 	@param	orientation		The orientation of the image.
      
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h	2020-07-30 18:54:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNStatefulRequest.h	2020-08-13 07:35:39.000000000 -0400
@@ -13,35 +13,36 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
-    @brief A request that builds evidence over time. This means that the request has to be reused from frame to frame. The request requires the use of CMSampleBuffers with timestamps as input. Otherwise a VNErrorTimeStampNotFound error will be returned. VNStatefulRequest is used as a base class to other requests no objects of the type of this request should be created directly.
+ @brief A request that builds evidence over time by being reused on multiple images.
+ @discussion The request requires the use of CMSampleBuffers with timestamps as input; otherwise, a VNErrorTimeStampNotFound error will be returned. VNStatefulRequest is used as a base class of other requests, so no objects of this class should be created directly.
 */
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNStatefulRequest : VNImageBasedRequest
 
-- (instancetype) init  NS_UNAVAILABLE;
++ (instancetype) new NS_UNAVAILABLE;
+- (instancetype) init NS_UNAVAILABLE;
 - (instancetype) initWithCompletionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_UNAVAILABLE;
 
 /*!
-    @brief Create a new video based request 
+ @brief Create a new video-based stateful request.
     
-    @param completionHandler    The block to be invoked after the request has completed its processing. The completion handler gets executed on the same dispatch queue as the request being executed.
-    @param frameAnalysisSpacing      The reciprocal of maximum rate at which buffers will be processed. The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of of the time stamps of the samplebuffers being processed. This property is for instance useful to throttle the processing on.
+ @param frameAnalysisSpacing The reciprocal of maximum rate at which buffers will be processed. The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of of the time stamps of the samplebuffers being processed.
+ @param completionHandler The block to be invoked after the request has completed its processing. The completion handler gets executed on the same dispatch queue as the request being executed.
 */
-
 - (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 /*!
-@brief The minimum number of frames that the request has to process on before reporting back any observation. This information is provided by the request once initialized with its required paramters.
-@discussion Video based request often need a minimum number of frames before they can report back any observation. An example would be that a movement detection requires at least 5 frames to be detected. The minimumLatencyFrameCount for that request would report 5 and only after 5 frames have been processed an observation would be returned in the results. This latency is indicative of how responsive a request is in respect to the incoming data.
+ @brief The minimum number of frames that the request has to process on before reporting back any observation. This information is provided by the request once initialized with its required paramters.
+ @discussion Video based request often need a minimum number of frames before they can report back any observation. An example would be that a movement detection requires at least 5 frames to be detected. The minimumLatencyFrameCount for that request would report 5 and only after 5 frames have been processed an observation would be returned in the results. This latency is indicative of how responsive a request is in respect to the incoming data.
 */
-
-@property (readonly) NSUInteger minimumLatencyFrameCount;
+@property (readonly) NSInteger minimumLatencyFrameCount;
 
 /*!
  @brief The reciprocal of maximum rate at which buffers will be processed.
- @discussion The request will not process buffers that fall within the frameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of of the time stamps of the samplebuffers being processed. This property is for instance useful to throttle the processing on.
+ @discussion The request will not process buffers that fall within the requestFrameAnalysisSpacing after it has performed the analysis. The analysis is not done by wall time but by analysis of of the time stamps of the samplebuffers being processed.
  */
-@property (readonly) CMTime     requestFrameAnalysisSpacing;
+@property (readonly) CMTime frameAnalysisSpacing;
+@property (readonly) CMTime requestFrameAnalysisSpacing API_DEPRECATED_WITH_REPLACEMENT("use frameAnalysisSpacing", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2020-07-30 18:55:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2020-08-13 13:11:53.000000000 -0400
@@ -258,8 +258,8 @@
 /*!
     @brief Create a new request with a targeted CMSampleBuffer.
     
-    @param sampleBuffer            The CMSampleBuffer of which the imagebuffer will be used.
-    @param    options                A dictionary with options specifying auxiliary information for the image.
+    @param sampleBuffer The CMSampleBuffer containing the CVImageBuffer to be used by the request.
+    @param options A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
@@ -267,9 +267,9 @@
 /*!
     @brief Create a new request with a targeted CMSampleBuffer.
     
-    @param sampleBuffer            The CMSampleBuffer of which the imagebuffer will be used.
-    @param    options                A dictionary with options specifying auxiliary information for the image.
-    @param    completionHandler    The block that is invoked when the request has been performed.
+    @param sampleBuffer The CMSampleBuffer containing the CVImageBuffer to be used by the request.
+    @param options A dictionary with options specifying auxiliary information for the image.
+    @param completionHandler The block that is invoked after the request has been performed.
 */
 - (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
@@ -277,9 +277,9 @@
 /*!
     @brief Create a new request with a targeted CMSampleBuffer.
     
-    @param sampleBuffer            The CMSampleBuffer of which the imagebuffer will be used.
-    @param    orientation            The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
-    @param    options                A dictionary with options specifying auxiliary information for the image.
+    @param sampleBuffer The CMSampleBuffer containing the CVImageBuffer to be used by the request.
+    @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+    @param options A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
@@ -287,15 +287,14 @@
 /*!
     @brief Create a new request with a targeted CMSampleBuffer.
     
-    @param sampleBuffer            The CMSampleBuffer of which the imagebuffer will be used.
-    @param    orientation            The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
-    @param    options                A dictionary with options specifying auxiliary information for the image.
-    @param    completionHandler    The block that is invoked when the request has been performed.
+    @param sampleBuffer The CMSampleBuffer containing the CVImageBuffer to be used by the request.
+    @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+    @param options A dictionary with options specifying auxiliary information for the image.
+    @param completionHandler The block that is invoked after the request has been performed.
 */
 - (instancetype) initWithTargetedCMSampleBuffer:(CMSampleBufferRef)sampleBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
-
 @end
 
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2020-07-30 18:54:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2020-08-13 07:35:39.000000000 -0400
@@ -56,3 +56,10 @@
 	VNElementTypeFloat   = 1,		// IEEE 754 single-precision floating point value
 	VNElementTypeDouble  = 2,		// IEEE 754 double-precision floating point value
 };
+
+
+
+
+typedef NSString* VNVideoProcessingOption NS_STRING_ENUM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionFrameCadence API_DEPRECATED_WITH_REPLACEMENT("use VNVideoProcessorRequestProcessingOptions", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionTimeInterval API_DEPRECATED_WITH_REPLACEMENT("use VNVideoProcessorRequestProcessingOptions", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h	2020-07-30 08:15:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNVideoProcessor.h	2020-08-13 07:35:39.000000000 -0400
@@ -8,81 +8,126 @@
 #import <Foundation/Foundation.h>
 #import <Vision/VNDefines.h>
 #import <Vision/VNRequest.h>
+#import <Vision/VNTypes.h>
 #import <CoreMedia/CoreMedia.h>
 
+
 NS_ASSUME_NONNULL_BEGIN
 
+
 /*!
- @brief Options keys passed into the VNVideoProcessor with a request to determine how the request is performed such as every n-frames or other time intervals.
+	@brief An object that defines the cadence at which the video stream is processed.
 */
-typedef NSString * VNVideoProcessingOption NS_STRING_ENUM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
+NS_SWIFT_NAME(VNVideoProcessor.Cadence)
+@interface VNVideoProcessorCadence : NSObject < NSCopying >
+@end
+
 
 /*!
- @const      VNVideoProcessingOptionFrameCadence
- @abstract   An NSNumber identifying that a request should be performed at that specified cadence (every n-th frame).
- */
+	@brief An object that defines a frame-based cadence for processing the video stream.
+*/
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
+NS_SWIFT_NAME(VNVideoProcessor.FrameRateCadence)
+@interface VNVideoProcessorFrameRateCadence : VNVideoProcessorCadence
+- (instancetype) init NS_UNAVAILABLE;
+- (instancetype) initWithFrameRate:(NSInteger)frameRate NS_DESIGNATED_INITIALIZER NS_SWIFT_NAME(init(_:));
+@property (readonly) NSInteger frameRate;
+@end
 
-VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionFrameCadence API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
-@const      VNVideoProcessingOptionTimeInterval
-@abstract   An NSNumber identifying that a request should be performed every n-seconds or fractions thereof. The exact timing can be different based on the timebase of the asset.
+	@brief An object that defines a time-based cadence for processing the video stream.
 */
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
+NS_SWIFT_NAME(VNVideoProcessor.TimeIntervalCadence)
+@interface VNVideoProcessorTimeIntervalCadence : VNVideoProcessorCadence
+- (instancetype) init NS_UNAVAILABLE;
+- (instancetype) initWithTimeInterval:(CFTimeInterval)timeInterval NS_DESIGNATED_INITIALIZER NS_SWIFT_NAME(init(_:));
+@property (readonly) CFTimeInterval timeInterval;
+@end
 
-VN_EXPORT VNVideoProcessingOption const VNVideoProcessingOptionTimeInterval API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
+/*!
+	@abstract Options applied to a request's processing of the video.
+*/
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
+NS_SWIFT_NAME(VNVideoProcessor.RequestProcessingOptions)
+@interface VNVideoProcessorRequestProcessingOptions : NSObject < NSCopying >
+
+/*!
+	@brief The cadence at which the request should be performed.
+	@discussion If this property is not defined, then every frame will be processed.
+*/
+@property (readwrite, copy, nullable) VNVideoProcessorCadence* cadence;
+
+@end
+
+
+
+
+/*!
+	@abstract	A controller object that is used to perform one or more requests on a video stream.
+	@discussion	VNVideoProcessor handles the video decoding and buffer management, feeding the buffers to the associated requests at the best desired frame rate.
+*/
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface VNVideoProcessor : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
 
 /*!
-@brief initWithURL:options creates a VNVideoProcessor to be used for performing requests against a video asset specified by it's URL
+ @brief Creates a VNVideoProcessor to be used for performing requests against a video asset specified by it's URL.
 
-@param assetURL A URL pointing at a video asset on which the requests will be performed. The video format has to be supported by AVFoundation.
+ @param videoURL A URL pointing at a video asset on which the requests will be performed. The video format has to be supported by AVFoundation.
 */
-- (instancetype)initWithURL:(NSURL*)assetURL;
+- (instancetype)initWithURL:(NSURL *)videoURL;
+
 
 /*!
-@brief Add a VNRequest with the specified configuration to be performed on the video
- 
-@param request The VNRequest to be added to the processing queue. If added from within a completionHandler, it will be processed on the same frame that is currently processed.
-@param configuration Dictionary containing request configuration
-@param error Returns an error that happened during scheduling of the requests. Check individual requests results and errors for their respective success and failures. This parameter is optional.
-@return Returns true if all requests were scheduled and performed. Check individual requests results and errors for their respective success and failures.
-@note   The VNRequest must have completion handler set otherwise no results can be returned.
+ @brief Add a VNRequest with the specified processing options to be performed on the video.
+ @details This method can be called either before calling -analyzeTimeRange:error: or from within one of the already associated request's completion handlers.
+
+ @param request The VNRequest to be added to the processing pipeline. If added from within a completionHandler, it will be processed on the same frame that is currently being processed.
+ @param processingOptions The options applied to the request's processing of the video.
+ @param error Returns an error that happened during scheduling of the requests. Check individual requests results and errors for their respective success and failures. This parameter is optional.
+ @return Returns true if the request added to the processing pipeline.
+ @note   The VNRequest must have completion handler set otherwise no results can be returned.
  */
-- (BOOL)addRequest:(VNRequest*)request withProcessingOptions:(NSDictionary<VNVideoProcessingOption, id> *)configuration error:(NSError **)error;
+- (BOOL)addRequest:(VNRequest *)request processingOptions:(VNVideoProcessorRequestProcessingOptions *)processingOptions error:(NSError **)error NS_SWIFT_NAME(addRequest(_:processingOptions:));
+- (BOOL)addRequest:(VNRequest *)request withProcessingOptions:(NSDictionary<VNVideoProcessingOption, id>*)processingOptions error:(NSError **)error  API_DEPRECATED_WITH_REPLACEMENT("-addRequest:processingOptions:error:", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 
 /*!
-@brief Remove a VNRequest from the video processor, which means it won't be performed anymore.
+ @brief Remove a VNRequest from the video processor, which means it won't be performed anymore.
+ @details This method can be called either before calling -analyzeTimeRange:error: or from within one of the already associated request's completion handlers.
  
-@param request The VNRequest to be removed.
-@param error Returns an error that happened during processing of the request, such as if the request was not found in the processing queue. This parameter is optional.
-@return Returns true if the request was found and removed from the processing pipeline.
+ @param request The VNRequest to be removed from the processing pipeline.
+ @param error Returns an error that happened during processing of the request, such as if the request was not found in the processing queue. This parameter is optional.
+ @return Returns true if the request was found and removed from the processing pipeline.
 */
-- (BOOL)removeRequest:(VNRequest*)request error:(NSError **)error;
+- (BOOL)removeRequest:(VNRequest *)request error:(NSError **)error NS_SWIFT_NAME(removeRequest(_:));
 
 
 /*!
-@brief Processes the video over the specified timerange. This call is synchronous and only returns after the video is processed through its duration or an error prevented the processing. Therefore this call is best performed on a separate dispatch queue.
+ @brief Processes the video over the specified time range.
+ @details This call is synchronous and only returns after the video is processed through its duration or an error prevented the processing.
  
-@param timeRange  Start and duration of the timerange within video to process. If the duration is longer than the video such as CMTimeInfinite the processing stops at the end of the video.
-@param error Returns an error that happened during the starting of the processing queue (for instance if the time range is not valid for the video asset). This parameter is optional.
-@return Returns true if the processing was successfully started.
-@note   The intersection of the CMTimeRangeMake(start, duration) and CMTimeRangeMake(kCMTimeZero, asset.duration)
-     will determine the timerange of the video to process
+ @param timeRange  Start and duration of the timerange within video to process. If the duration is longer than the video (e.g., kCMTimeIndefinite) the processing stops at the end of the video.
+ @param error Returns an error that happened during the starting of the processing queue (for instance if the time range is not valid for the video asset). This parameter is optional.
+ @return Returns true if all requests were scheduled and performed. Check individual requests results and errors for their respective success and failures.
+ @note   The intersection of the CMTimeRangeMake(start, duration) and CMTimeRangeMake(kCMTimeZero, asset.duration) will determine the timerange of the video to process
  */
-- (BOOL)analyzeWithTimeRange:(CMTimeRange)timeRange error:(NSError **)error;
+- (BOOL)analyzeTimeRange:(CMTimeRange)timeRange error:(NSError **)error;
+- (BOOL)analyzeWithTimeRange:(CMTimeRange)timeRange error:(NSError **)error API_DEPRECATED_WITH_REPLACEMENT("-analyzeTimeRange:error:", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 
 /*!
-@brief Cancel the processing of the video. This can return before the last request has completed.
+ @brief Cancel the processing of the video. This can return before the last request has completed.
  */
 - (void)cancel;
 
 @end
 
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2020-07-30 17:28:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2020-08-13 03:24:30.000000000 -0400
@@ -80,7 +80,6 @@
     SwiftPrivate: true
     Nullability: N
 
-
 SwiftVersions:
 - Version: 4
   Globals:

```