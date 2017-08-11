#ReplayKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2017-06-30 04:32:45.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2017-07-13 05:11:39.000000000 -0400
@@ -21,6 +21,7 @@
     RPRecordingErrorBroadcastInvalidSession = -5808, // Attempted to start a broadcast without a prior session
     RPRecordingErrorSystemDormancy = -5809, // Recording was forced to end when user pressed the power button
     RPRecordingErrorEntitlements = -5810, // Recording failed due to missing entitlements
-    RPRecordingErrorActivePhoneCall = -5811 // Recording unable to to record due to active phone call
+    RPRecordingErrorActivePhoneCall = -5811, // Recording unable to to record due to active phone call
+    RPRecordingErrorFailedToSave = -5812 // Failed to save recording to camera roll
 
 };

```