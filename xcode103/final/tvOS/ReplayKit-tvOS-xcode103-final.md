#ReplayKit.framework
https://github.com/xamarin/xamarin-macios/pull/6851

``` diff
diff -ruN /tmp/33810-18733/ReplayKit.framework/Headers/RPError.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /tmp/33810-18733/ReplayKit.framework/Headers/RPError.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-07-08 19:11:42.000000000 -0500
@@ -28,5 +28,7 @@
     RPRecordingErrorFailedApplicationConnectionInterrupted = -5815, // Failed during recording appliation connection interrupted
     RPRecordingErrorFailedNoMatchingApplicationContext = -5816, // Failed during recording context id does not match application
     RPRecordingErrorFailedMediaServicesFailure = -5817, // Failed during recording due to mediaservices failure
-    RPRecordingErrorVideoMixingFailure = -5818 // Failed during recording due to audio/video mixing failure
+    RPRecordingErrorVideoMixingFailure = -5818, // Failed during recording due to audio/video mixing failure
+    RPRecordingErrorBroadcastSetupFailed = -5819, // Broadcast setup failed because client process doesn't have required entitlement
+    RPRecordingErrorCodeSuccessful = 0 //Successfully saved video to camera
 };

```