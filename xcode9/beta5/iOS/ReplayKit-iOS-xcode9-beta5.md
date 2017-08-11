#ReplayKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2017-07-14 19:48:28.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2017-07-27 23:26:30.000000000 -0400
@@ -22,6 +22,7 @@
     RPRecordingErrorSystemDormancy = -5809, // Recording was forced to end when user pressed the power button
     RPRecordingErrorEntitlements = -5810, // Recording failed due to missing entitlements
     RPRecordingErrorActivePhoneCall = -5811, // Recording unable to to record due to active phone call
-    RPRecordingErrorFailedToSave = -5812 // Failed to save recording to camera roll
-
+    RPRecordingErrorFailedToSave = -5812, // Failed to save recording to camera roll
+    RPRecordingErrorCarPlay = -5813 // Failed to start recording due to carplay being active
+    
 };

```