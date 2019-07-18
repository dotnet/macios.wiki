# ReplayKit.framework
https://github.com/xamarin/xamarin-macios/pull/6610

``` diff
diff -ruN /tmp/25765-3964/ReplayKit.framework/Headers/RPError.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /tmp/25765-3964/ReplayKit.framework/Headers/RPError.h	2019-07-17 15:22:46.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-07-11 10:31:02.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_ENUM_AVAILABLE_IOS(9_0) NS_ENUM_AVAILABLE_MAC(10_15)
+NS_ENUM_AVAILABLE(10_15, 9_0)
 typedef NS_ENUM(NSInteger, RPRecordingErrorCode) {
     RPRecordingErrorUnknown = -5800,
     RPRecordingErrorUserDeclined = -5801, // The user declined app recording.
@@ -44,6 +44,7 @@
     RPRecordingErrorAttemptToStopNonRecording = -5829, // Failed due to attempting to stop a recording that wasn't in recording state
     RPRecordingErrorAttemptToStartInRecordingState = -5830, // Failed due to attempting to start a recording thats already in a recording state
     RPRecordingErrorPhotoFailure = -5831, // Failed during saving to camera roll
+    RPRecordingErrorRecordingInvalidSession = -5832, // Attempted to start an invalid recording session
     RPRecordingErrorCodeSuccessful = 0 //Successfully saved video to camera roll
 };
 

```