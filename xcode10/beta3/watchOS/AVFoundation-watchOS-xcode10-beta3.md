#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-06-11 00:37:04.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-06-25 09:11:19.000000000 -0400
@@ -368,6 +368,14 @@
   - Selector: 'addInputGroup:'
     SwiftName: add(_:)
     MethodKind: Instance
+- Name: AVMetadataItemValueRequest
+  Methods:
+  - Selector: 'respondWithError:'
+    SwiftName: respond(error:)
+    MethodKind: Instance
+  - Selector: 'respondWithValue:'
+    SwiftName: respond(value:)
+    MethodKind: Instance
 - Name: AVMutableAudioMixInputParameters
   Methods:
   - Selector: 'setVolumeRampFromStartVolume:toEndVolume:timeRange:'
@@ -2364,6 +2372,14 @@
       PropertyKind: Instance
       Type: 'NSString *'
       Nullability: N
+  - Name: AVMetadataItemValueRequest
+    Methods:
+    - Selector: 'respondWithError:'
+      SwiftName: respondWithError(_:)
+      MethodKind: Instance
+    - Selector: 'respondWithValue:'
+      SwiftName: respond(withValue:)
+      MethodKind: Instance
   - Name: AVMutableMovieTrack
     Methods:
     - Selector: 'addTrackAssociationToTrack:type:'

```