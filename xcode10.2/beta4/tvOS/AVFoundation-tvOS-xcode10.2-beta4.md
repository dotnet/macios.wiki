#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-02-09 03:41:51.000000000 -0500
+++ /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-02-24 19:51:34.000000000 -0500
@@ -35,11 +35,11 @@
     MethodKind: Instance
   # AVAudioSession setCategory
   - Selector: 'setCategory:error:'
+    SwiftName: setCategory(_:)
     MethodKind: Instance
-    Availability: nonswift
   - Selector: 'setCategory:withOptions:error:'
+    SwiftName: setCategory(_:options:)
     MethodKind: Instance
-    Availability: nonswift
   - Selector: 'setCategory:mode:options:error:'
     SwiftName: setCategory(_:mode:options:)
     MethodKind: Instance

```