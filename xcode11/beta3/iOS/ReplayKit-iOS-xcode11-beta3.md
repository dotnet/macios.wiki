# ReplayKit.framework
https://github.com/xamarin/xamarin-macios/pull/6483

``` diff
diff -ruN /tmp/92554-22398/ReplayKit.framework/Headers/RPError.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /tmp/92554-22398/ReplayKit.framework/Headers/RPError.h	2019-07-02 15:15:35.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-06-28 09:40:06.000000000 -0400
@@ -8,7 +8,9 @@
 #import <Foundation/Foundation.h>
 extern NSString * const __nonnull RPRecordingErrorDomain;
 
-NS_ENUM_AVAILABLE_IOS(9_0) NS_ENUM_AVAILABLE_MAC(11_0)
+NS_ASSUME_NONNULL_BEGIN
+
+NS_ENUM_AVAILABLE_IOS(9_0) NS_ENUM_AVAILABLE_MAC(10_15)
 typedef NS_ENUM(NSInteger, RPRecordingErrorCode) {
     RPRecordingErrorUnknown = -5800,
     RPRecordingErrorUserDeclined = -5801, // The user declined app recording.
@@ -29,7 +31,7 @@
     RPRecordingErrorFailedNoMatchingApplicationContext = -5816, // Failed during recording context id does not match application
     RPRecordingErrorFailedMediaServicesFailure = -5817, // Failed during recording due to mediaservices failure
     RPRecordingErrorVideoMixingFailure = -5818, // Failed during recording due to audio/video mixing failure
-    RPRecordingErrorPhotoFailure = -5819, // Failed during saving to camera roll
+    RPRecordingErrorBroadcastSetupFailed = -5819, // Failed during saving to camera roll
     RPRecordingErrorFailedToObtainURL = -5820, // Failed to obtain video URL
     RPRecordingErrorFailedIncorrectTimeStamps = -5821, // Failed to due to malformed start and end time intervals
     RPRecordingErrorFailedToProcessFirstSample = -5822, // Failed to failure to process first sample buffer for the asset writer
@@ -39,6 +41,10 @@
     RPRecordingErrorFailedAssetWriterExportFailed = -5826, // Failed due to export session failing
     RPRecordingErrorFailedToRemoveFile = -5827, // Failed to properly remove temp file for recording
     RPRecordingErrorFailedAssetWriterExportCanceled = -5828, // Failed due to export session being canceled
-    RPRecordingErrorAttemptToStopNonRecording = -5829 // Failed due to attempting to stop a recording that wasn't in recording state
-
+    RPRecordingErrorAttemptToStopNonRecording = -5829, // Failed due to attempting to stop a recording that wasn't in recording state
+    RPRecordingErrorAttemptToStartInRecordingState = -5830, // Failed due to attempting to start a recording thats already in a recording state
+    RPRecordingErrorPhotoFailure = -5831, // Failed during saving to camera roll
+    RPRecordingErrorCodeSuccessful = 0 //Successfully saved video to camera roll
 };
+
+NS_ASSUME_NONNULL_END 

```