#Vision.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h
--- /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2021-06-02 11:07:29.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHumanHandPoseRequest.h	2021-06-22 17:37:05.000000000 -0400
@@ -95,11 +95,6 @@
 VN_EXPORT VNHumanHandPoseObservationJointsGroupName const VNHumanHandPoseObservationJointsGroupNameAll API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
-#define VNHumanHandPoseObservationChirality        VNChirality
-#define VNHumanHandPoseObservationChiralityUnknown VNChiralityUnknown
-#define VNHumanHandPoseObservationChiralityLeft    VNChiralityLeft
-#define VNHumanHandPoseObservationChiralityRight   VNChiralityRight
-
 
 
 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
diff -ruN /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeneratePersonSegmentationRequest.h /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeneratePersonSegmentationRequest.h
--- /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeneratePersonSegmentationRequest.h	2021-06-02 05:35:39.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNGeneratePersonSegmentationRequest.h	2021-06-17 03:43:48.000000000 -0400
@@ -33,7 +33,7 @@
 API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0))
 @interface VNGeneratePersonSegmentationRequest : VNStatefulRequest
 
-+ (instancetype) new;
++ (instancetype) new NS_SWIFT_UNAVAILABLE("");
 - (instancetype) init;
 - (instancetype) initWithCompletionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 - (instancetype) initWithFrameAnalysisSpacing:(CMTime)frameAnalysisSpacing

```