#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/4313

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-05-23 02:34:14.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-06-11 00:37:04.000000000 -0400
@@ -2364,6 +2364,20 @@
       PropertyKind: Instance
       Type: 'NSString *'
       Nullability: N
+  - Name: AVMutableMovieTrack
+    Methods:
+    - Selector: 'addTrackAssociationToTrack:type:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: 'NSString *'
+        Nullability: N
+    - Selector: 'removeTrackAssociationToTrack:type:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: 'NSString *'
+        Nullability: N
   - Name: AVPlayerMediaSelectionCriteria
     Properties:
     - Name: preferredMediaCharacteristics

```