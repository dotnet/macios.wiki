#AVKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	2018-05-16 17:29:52.000000000 -0700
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
+#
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
+# Swift 3 specific conversions
+#
+SwiftVersions:
+- Version: 3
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
+    SwiftName: 'picture(_:failedToStartPictureInPictureWithError:)'
+    MethodKind: Instance
+  - Selector: 'pictureInPictureControllerWillStopPictureInPicture:'
+    SwiftName: 'pictureInPictureControllerWillStopPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'pictureInPictureControllerDidStopPictureInPicture:'
+    SwiftName: 'pictureInPictureControllerDidStopPictureInPicture(_:)'
+    MethodKind: Instance
+  - Selector: 'pictureInPictureController:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:'
+    SwiftName: 'picture(_:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:)'
+    MethodKind: Instance
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2018-04-26 15:22:14.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2018-05-30 21:10:52.000000000 -0700
@@ -6,15 +6,12 @@
 	Copyright © 2015-2017 Apple Inc. All rights reserved.
  */
 
-#import <CoreMedia/CoreMedia.h>
+#import <AVFoundation/AVFoundation.h>
 #import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class AVContentProposal;
-@class AVPlayer;
-@class AVMediaSelectionOption;
-@class AVMediaSelectionGroup;
 @class AVInterstitialTimeRange;
 @protocol AVPlayerViewControllerDelegate;
 @protocol AVPlayerViewControllerAnimationCoordinator;
@@ -59,9 +56,8 @@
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