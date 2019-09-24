#ReplayKit.framework
https://github.com/xamarin/xamarin-macios/pull/6803

``` diff
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-09-03 21:27:19.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-09-19 11:06:47.000000000 -0400
@@ -45,6 +45,7 @@
     RPRecordingErrorAttemptToStartInRecordingState = -5830, // Failed due to attempting to start a recording thats already in a recording state
     RPRecordingErrorPhotoFailure = -5831, // Failed during saving to camera roll
     RPRecordingErrorRecordingInvalidSession = -5832, // Attempted to start an invalid recording session
+    RPRecordingErrorFailedToStartCaptureStack = -5833, // Failed to start due to video/audio capture failure
     RPRecordingErrorCodeSuccessful = 0 //Successfully saved video to camera roll
 };
 

```