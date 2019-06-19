# ReplayKit.framework
https://github.com/xamarin/xamarin-macios/pull/6367

``` diff
diff -ruN /tmp/67513-15552/ReplayKit.framework/Headers/RPError.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /tmp/67513-15552/ReplayKit.framework/Headers/RPError.h	2019-06-17 14:07:59.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-06-13 23:50:31.000000000 -0400
@@ -29,5 +29,16 @@
     RPRecordingErrorFailedNoMatchingApplicationContext = -5816, // Failed during recording context id does not match application
     RPRecordingErrorFailedMediaServicesFailure = -5817, // Failed during recording due to mediaservices failure
     RPRecordingErrorVideoMixingFailure = -5818, // Failed during recording due to audio/video mixing failure
-    RPRecordingErrorPhotoFailure = -5819 // Failed during saving to camera roll
+    RPRecordingErrorPhotoFailure = -5819, // Failed during saving to camera roll
+    RPRecordingErrorFailedToObtainURL = -5820, // Failed to obtain video URL
+    RPRecordingErrorFailedIncorrectTimeStamps = -5821, // Failed to due to malformed start and end time intervals
+    RPRecordingErrorFailedToProcessFirstSample = -5822, // Failed to failure to process first sample buffer for the asset writer
+    RPRecordingErrorFailedAssetWriterFailedToSave = -5823, // Failed due to finishWritingWithCompletionHandler failed
+    RPRecordingErrorFailedNoAssetWriter = -5824, // Failed due to no asset writer
+    RPRecordingErrorFailedAssetWriterInWrongState = -5825, // Failed due to no asset writer being in wrong state
+    RPRecordingErrorFailedAssetWriterExportFailed = -5826, // Failed due to export session failing
+    RPRecordingErrorFailedToRemoveFile = -5827, // Failed to properly remove temp file for recording
+    RPRecordingErrorFailedAssetWriterExportCanceled = -5828, // Failed due to export session being canceled
+    RPRecordingErrorAttemptToStopNonRecording = -5829 // Failed due to attempting to stop a recording that wasn't in recording state
+
 };

```