#ScreenCaptureKit.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenCaptureKit.framework/Headers/SCError.h /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenCaptureKit.framework/Headers/SCError.h
--- /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenCaptureKit.framework/Headers/SCError.h	2022-09-22 10:19:35.000000000 -0400
+++ /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenCaptureKit.framework/Headers/SCError.h	2022-10-06 13:31:03.000000000 -0400
@@ -27,8 +27,6 @@
     SCStreamErrorNoCaptureSource = -3815,                        // Failed due to no display or window list to capture
     SCStreamErrorRemovingStream = -3816,                         // Failed to remove stream
     SCStreamErrorUserStopped = -3817,                            // The stream was stopped by the user
-    SCStreamErrorFailedToStartAudio API_AVAILABLE(macos(13.0)) = -3818, // The stream failed to start audio
-    SCStreamErrorFailedToStopAudio API_AVAILABLE(macos(13.0)) = -3819,  // The stream failed to stop audio
     SCStreamErrorFailedToStartAudioCapture API_AVAILABLE(macos(13.0)) = -3818, // The stream failed to start audio
     SCStreamErrorFailedToStopAudioCapture API_AVAILABLE(macos(13.0)) = -3819   // The stream failed to stop audio
 };

```