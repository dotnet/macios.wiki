#AVKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	2020-07-30 17:28:15.000000000 -0400
@@ -0,0 +1,112 @@
+---
+Name: AVKit
+Tags:
+- Name: AVKitError
+  NSErrorDomain: AVKitErrorDomain
+Protocols:
+- Name: AVPlayerViewControllerDelegate
+  Methods:
+  - Selector: 'playerViewControllerWillStartPictureInPicture:'
+    SwiftName: 'playerViewControllerWillStartPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'playerViewControllerDidStartPictureInPicture:'
+    SwiftName: 'playerViewControllerDidStartPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'playerViewControllerWillStopPictureInPicture:'
+    SwiftName: 'playerViewControllerWillStopPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'playerViewControllerDidStopPictureInPicture:'
+    SwiftName: 'playerViewControllerDidStopPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'playerViewControllerShouldAutomaticallyDismissAtPictureInPictureStart:'
+    SwiftName: 'playerViewControllerShouldAutomaticallyDismissAtPictureInPictureStart(_:)'
+    MethodKind: Instance
+- Name: AVPictureInPictureControllerDelegate
+  Methods:
+  - Selector: 'pictureInPictureControllerWillStartPictureInPicture:'
+    SwiftName: 'pictureInPictureControllerWillStartPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'pictureInPictureControllerDidStartPictureInPicture:'
+    SwiftName: 'pictureInPictureControllerDidStartPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'pictureInPictureController:failedToStartPictureInPictureWithError:'
+    SwiftName: 'pictureInPictureController(_:failedToStartPictureInPictureWithError:)'
+    MethodKind: Instance
+  - Selector: 'pictureInPictureControllerWillStopPictureInPicture:'
+    SwiftName: 'pictureInPictureControllerWillStopPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'pictureInPictureControllerDidStopPictureInPicture:'
+    SwiftName: 'pictureInPictureControllerDidStopPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'pictureInPictureController:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:'
+    SwiftName: 'pictureInPictureController(_:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:)'
+    MethodKind: Instance
+
+SwiftVersions:
+
+- Version: 4
+  Classes:
+  - Name: AVPlayerViewController
+    Properties:
+    - Name: videoGravity
+      PropertyKind: Instance
+      Nullability: N
+      Type: 'NSString *'
+  - Name: AVPlayerView
+    Properties:
+    - Name: videoGravity
+      PropertyKind: Instance
+      Nullability: N
+      Type: 'NSString *'
+    Methods:
+    - Selector: 'flashChapterNumber:chapterTitle:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Nullability: N
+      - Position: 1
+        Nullability: N
+  - Name: AVCaptureView
+    Properties:
+    - Name: videoGravity
+      PropertyKind: Instance
+      Nullability: N
+      Type: 'NSString *'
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
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2020-07-31 11:53:18.000000000 -0400
@@ -0,0 +1,10 @@
+/*
+	File:  AVKit.h
+	
+	Framework:  AVKit
+	
+	Copyright © 2015-2020 Apple Inc. All rights reserved.
+	
+	To report bugs, go to:  http://developer.apple.com/bugreporter/
+	
+ */

```