#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-01-31 02:32:09.000000000 -0500
+++ /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-02-09 03:41:51.000000000 -0500
@@ -608,6 +608,8 @@
   SwiftName: AVAudioSession.RouteChangeReason
 - Name: AVAudioSessionRouteSharingPolicy
   SwiftName: AVAudioSession.RouteSharingPolicy
+- Name: AVAudioSessionPromptStyle
+  SwiftName: AVAudioSession.PromptStyle
 - Name: AVAudioSessionSetActiveOptions
   SwiftName: AVAudioSession.SetActiveOptions
 - Name: AVAudioSessionSilenceSecondaryAudioHintType
@@ -2570,3 +2572,14 @@
     SwiftName: AVAudioSessionRouteChange
   - Name: AVAudioSessionSilenceSecondaryAudioHintNotification
     SwiftName: AVAudioSessionSilenceSecondaryAudioHint
+
+- Version: 4.2
+  Classes:
+  - Name: AVCaptureConnection
+    Properties:
+    - Name: output
+      PropertyKind: Instance
+      Nullability: N
+    - Name: videoPreviewLayer
+      PropertyKind: Instance
+      Nullability: N

```