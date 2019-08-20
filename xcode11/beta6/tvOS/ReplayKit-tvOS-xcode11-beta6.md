# ReplayKit.framework
https://github.com/xamarin/xamarin-macios/pull/6803

``` diff
diff -ruN /tmp/343-10916/ReplayKit.framework/Headers/RPError.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /tmp/343-10916/ReplayKit.framework/Headers/RPError.h	2019-08-19 19:27:38.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-08-06 21:03:22.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.15), ios(9.0))
+NS_ENUM_AVAILABLE(10_15, 9_0)
 typedef NS_ENUM(NSInteger, RPRecordingErrorCode) {
     RPRecordingErrorUnknown = -5800,
     RPRecordingErrorUserDeclined = -5801, // The user declined app recording.
@@ -45,6 +45,7 @@
     RPRecordingErrorAttemptToStartInRecordingState = -5830, // Failed due to attempting to start a recording thats already in a recording state
     RPRecordingErrorPhotoFailure = -5831, // Failed during saving to camera roll
     RPRecordingErrorRecordingInvalidSession = -5832, // Attempted to start an invalid recording session
+    RPRecordingErrorFailedToStartCaptureStack = -5833, // Failed to start due to video/audio capture failure
     RPRecordingErrorCodeSuccessful = 0 //Successfully saved video to camera roll
 };
 

```