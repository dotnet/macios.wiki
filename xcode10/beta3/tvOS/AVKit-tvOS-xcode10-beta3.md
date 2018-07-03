#AVKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	2018-06-11 01:26:10.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	2018-06-25 02:26:25.000000000 -0400
@@ -41,12 +41,11 @@
   - Selector: 'pictureInPictureController:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:'
     SwiftName: 'pictureInPictureController(_:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:)'
     MethodKind: Instance
-#
-# Swift 4 specific conversions
-#
+
 SwiftVersions:
+
 - Version: 4
-Classes:
+  Classes:
   - Name: AVPlayerViewController
     Properties:
     - Name: videoGravity
@@ -59,54 +58,55 @@
       PropertyKind: Instance
       Nullability: N
       Type: 'NSString *'
+    Methods:
+    - Selector: 'flashChapterNumber:chapterTitle:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Nullability: N
+      - Position: 1
+        Nullability: N
   - Name: AVCaptureView
     Properties:
     - Name: videoGravity
       PropertyKind: Instance
       Nullability: N
       Type: 'NSString *'
-# Swift 3 specific conversions
-#
-SwiftVersions:
-- Version: 3
-Tags:
-- Name: AVKitError
-  NSErrorDomain: AVKitErrorDomain
-Protocols:
-- Name: AVPlayerViewControllerDelegate
-  Methods:
-  - Selector: 'playerViewControllerWillStartPictureInPicture:'
-    SwiftName: 'playerViewControllerWillStartPictureInPicture(_:)'
-    MethodKind: Instance
-  - Selector: 'playerViewControllerDidStartPictureInPicture:'
-    SwiftName: 'playerViewControllerDidStartPictureInPicture(_:)'
-    MethodKind: Instance
-  - Selector: 'playerViewControllerWillStopPictureInPicture:'
-    SwiftName: 'playerViewControllerWillStopPictureInPicture(_:)'
-    MethodKind: Instance
-  - Selector: 'playerViewControllerDidStopPictureInPicture:'
-    SwiftName: 'playerViewControllerDidStopPictureInPicture(_:)'
-    MethodKind: Instance
-  - Selector: 'playerViewControllerShouldAutomaticallyDismissAtPictureInPictureStart:'
-    SwiftName: 'playerViewControllerShouldAutomaticallyDismissAtPictureInPictureStart(_:)'
-    MethodKind: Instance
-- Name: AVPictureInPictureControllerDelegate
-  Methods:
-  - Selector: 'pictureInPictureControllerWillStartPictureInPicture:'
-    SwiftName: 'pictureInPictureControllerWillStartPictureInPicture(_:)'
-    MethodKind: Instance
-  - Selector: 'pictureInPictureControllerDidStartPictureInPicture:'
-    SwiftName: 'pictureInPictureControllerDidStartPictureInPicture(_:)'
-    MethodKind: Instance
-  - Selector: 'pictureInPictureController:failedToStartPictureInPictureWithError:'
-    SwiftName: 'picture(_:failedToStartPictureInPictureWithError:)'
-    MethodKind: Instance
-  - Selector: 'pictureInPictureControllerWillStopPictureInPicture:'
-    SwiftName: 'pictureInPictureControllerWillStopPictureInPicture(_:)'
-    MethodKind: Instance
-  - Selector: 'pictureInPictureControllerDidStopPictureInPicture:'
-    SwiftName: 'pictureInPictureControllerDidStopPictureInPicture(_:)'
-    MethodKind: Instance
-  - Selector: 'pictureInPictureController:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:'
-    SwiftName: 'picture(_:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:)'
-    MethodKind: Instance
+  Protocols:
+  - Name: AVPlayerViewControllerDelegate
+    Methods:
+    - Selector: 'playerViewControllerWillStartPictureInPicture:'
+      SwiftName: 'playerViewControllerWillStartPictureInPicture(_:)'
+      MethodKind: Instance
+    - Selector: 'playerViewControllerDidStartPictureInPicture:'
+      SwiftName: 'playerViewControllerDidStartPictureInPicture(_:)'
+      MethodKind: Instance
+    - Selector: 'playerViewControllerWillStopPictureInPicture:'
+      SwiftName: 'playerViewControllerWillStopPictureInPicture(_:)'
+      MethodKind: Instance
+    - Selector: 'playerViewControllerDidStopPictureInPicture:'
+      SwiftName: 'playerViewControllerDidStopPictureInPicture(_:)'
+      MethodKind: Instance
+    - Selector: 'playerViewControllerShouldAutomaticallyDismissAtPictureInPictureStart:'
+      SwiftName: 'playerViewControllerShouldAutomaticallyDismissAtPictureInPictureStart(_:)'
+      MethodKind: Instance
+  - Name: AVPictureInPictureControllerDelegate
+    Methods:
+    - Selector: 'pictureInPictureControllerWillStartPictureInPicture:'
+      SwiftName: 'pictureInPictureControllerWillStartPictureInPicture(_:)'
+      MethodKind: Instance
+    - Selector: 'pictureInPictureControllerDidStartPictureInPicture:'
+      SwiftName: 'pictureInPictureControllerDidStartPictureInPicture(_:)'
+      MethodKind: Instance
+    - Selector: 'pictureInPictureController:failedToStartPictureInPictureWithError:'
+      SwiftName: 'picture(_:failedToStartPictureInPictureWithError:)'
+      MethodKind: Instance
+    - Selector: 'pictureInPictureControllerWillStopPictureInPicture:'
+      SwiftName: 'pictureInPictureControllerWillStopPictureInPicture(_:)'
+      MethodKind: Instance
+    - Selector: 'pictureInPictureControllerDidStopPictureInPicture:'
+      SwiftName: 'pictureInPictureControllerDidStopPictureInPicture(_:)'
+      MethodKind: Instance
+    - Selector: 'pictureInPictureController:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:'
+      SwiftName: 'picture(_:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:)'
+      MethodKind: Instance
\ No newline at end of file

```