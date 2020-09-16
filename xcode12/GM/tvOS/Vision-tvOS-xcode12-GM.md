#Vision.framework
https://github.com/xamarin/xamarin-macios/pull/9644

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2020-08-21 12:57:17.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2020-09-01 04:34:25.000000000 -0400
@@ -87,7 +87,7 @@
 VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyThumb API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameThumb", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyIndexFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameIndexFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyMiddleFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameMiddleFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyRingFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameRingFinder", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyRingFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameRingFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 VN_EXPORT VNRecognizedPointGroupKey const VNHandLandmarkRegionKeyLittleFinger API_DEPRECATED_WITH_REPLACEMENT("VNHumanHandPoseObservationJointsGroupNameLittleFinger", macos(11.0, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 

```