#AVKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	2018-04-27 19:53:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	2018-05-16 17:29:52.000000000 -0700
@@ -42,6 +42,29 @@
     SwiftName: 'pictureInPictureController(_:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:)'
     MethodKind: Instance
 #
+# Swift 4 specific conversions
+#
+SwiftVersions:
+- Version: 4
+Classes:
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
+  - Name: AVCaptureView
+    Properties:
+    - Name: videoGravity
+      PropertyKind: Instance
+      Nullability: N
+      Type: 'NSString *'
 # Swift 3 specific conversions
 #
 SwiftVersions:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2018-04-27 19:53:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2018-05-31 01:40:20.000000000 -0700
@@ -39,9 +39,8 @@
 	@property	videoGravity
 	@abstract	A string defining how the video is displayed within an AVPlayerLayer bounds rect.
 	@discussion	Options are AVLayerVideoGravityResizeAspect, AVLayerVideoGravityResizeAspectFill and AVLayerVideoGravityResize. AVLayerVideoGravityResizeAspect is default.
-				See <AVFoundation/AVAnimation.h> for a description of these options.
  */
-@property (nonatomic, copy) NSString *videoGravity;
+@property (nonatomic, copy) AVLayerVideoGravity videoGravity;
 
 /*!
 	@property	readyForDisplay

```