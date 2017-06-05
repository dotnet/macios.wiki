#AVKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVError.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVError.h	2016-09-23 21:50:35.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVError.h	2017-05-24 00:45:03.000000000 -0400
@@ -15,16 +15,16 @@
 	@constant	AVKitErrorDomain
 	@abstract	Domain for errors from AVKit APIs.
  */
-AVKIT_EXTERN NSString * const AVKitErrorDomain NS_AVAILABLE_IOS(9_0);
+AVKIT_EXTERN NSString * const AVKitErrorDomain API_AVAILABLE(ios(9.0));
 
 
 /*!
 	@constant	AVKitErrorUnknown
-	@abstract	Unknown error.
+				Unknown error.
 	@constant	AVKitErrorPictureInPictureStartFailed
-	@abstract	Failed to start Picture in Picture.
+				Failed to start Picture in Picture.
  */
 typedef NS_ENUM(NSInteger, AVKitError) {
 	AVKitErrorUnknown						= -1000,
 	AVKitErrorPictureInPictureStartFailed	= -1001
-} NS_ENUM_AVAILABLE_IOS(9_0);
+} API_AVAILABLE(ios(9.0));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.apinotes	2017-05-24 00:45:03.000000000 -0400
@@ -0,0 +1,89 @@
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2016-09-23 21:34:17.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2017-05-24 00:45:03.000000000 -0400
@@ -3,17 +3,17 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2016 Apple Inc. All rights reserved.
+	Copyright © 2015-2017 Apple Inc. All rights reserved.
 	
  */
 
 #import <Foundation/Foundation.h>
+#import <AVFoundation/AVFoundation.h>
 
 #import <AVKit/AVKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class AVPlayerLayer;
 @class UIImage;
 @class UITraitCollection;
 @protocol AVPictureInPictureControllerDelegate;
@@ -23,7 +23,7 @@
 	@abstract	AVPictureInPictureController is a subclass of NSObject that can be used to present the contents of an AVPlayerLayer floating on top of applications.
  */
 
-NS_CLASS_AVAILABLE_IOS(9_0)
+API_AVAILABLE(ios(9.0))
 @interface AVPictureInPictureController : NSObject
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2016-09-23 21:34:17.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2017-05-24 00:42:58.000000000 -0400
@@ -3,15 +3,15 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2014-2016 Apple Inc. All rights reserved.
+	Copyright © 2014-2017 Apple Inc. All rights reserved.
 	
  */
 
 #import <UIKit/UIKit.h>
+#import <AVFoundation/AVFoundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class AVPlayer;
 @protocol AVPlayerViewControllerDelegate;
 
 /*!
@@ -19,7 +19,7 @@
 	@abstract	AVPlayerViewController is a subclass of UIViewController that can be used to display the visual content of an AVPlayer object and the standard playback controls.
  */
 
-NS_CLASS_AVAILABLE_IOS(8_0)
+API_AVAILABLE(ios(8.0))
 @interface AVPlayerViewController : UIViewController
 
 /*!
@@ -32,7 +32,6 @@
 	@property	showsPlaybackControls
 	@abstract	Whether or not the receiver shows playback controls. Default is YES.
 	@discussion	Clients can set this property to NO when they don't want to have any playback controls on top of the visual content (e.g. for a game splash screen).
-				This property should not be used to temporarily change the visibility of the playback controls since it will create or destroy UI elements.
  */
 @property (nonatomic) BOOL showsPlaybackControls;
 
@@ -66,19 +65,33 @@
 	@property	allowsPictureInPicturePlayback
 	@abstract	Whether or not the receiver allows Picture in Picture playback. Default is YES.
  */
-@property (nonatomic) BOOL allowsPictureInPicturePlayback NS_AVAILABLE_IOS(9_0);
+@property (nonatomic) BOOL allowsPictureInPicturePlayback API_AVAILABLE(ios(9.0));
 
 /*!
 	@property	updatesNowPlayingInfoCenter
 	@abstract	Whether or not the now playing info center should be updated. Default is YES.
  */
-@property (nonatomic) BOOL updatesNowPlayingInfoCenter NS_AVAILABLE_IOS(10_0);
+@property (nonatomic) BOOL updatesNowPlayingInfoCenter API_AVAILABLE(ios(10.0));
+
+/*!
+	@property	entersFullScreenWhenPlaybackBegins
+	@abstract	Whether or not the receiver automatically enters full screen when the play button is tapped. Default is NO.
+	@discussion	If YES, the receiver will show a user interface tailored to this behavior.
+ */
+@property (nonatomic) BOOL entersFullScreenWhenPlaybackBegins API_AVAILABLE(ios(11.0));
+
+/*!
+	@property	exitsFullScreenWhenPlaybackEnds
+	@abstract	Whether or not the receiver automatically exits full screen when playback ends. Default is NO.
+	@discussion	If multiple player items have been enqueued, the receiver exits fullscreen once no more items are remaining in the queue.
+ */
+@property (nonatomic) BOOL exitsFullScreenWhenPlaybackEnds API_AVAILABLE(ios(11.0));
 
 /*!
 	@property	delegate
 	@abstract	The receiver's delegate.
  */
-@property (nonatomic, weak, nullable) id <AVPlayerViewControllerDelegate> delegate NS_AVAILABLE_IOS(9_0);
+@property (nonatomic, weak, nullable) id <AVPlayerViewControllerDelegate> delegate API_AVAILABLE(ios(9.0));
 
 @end
 

```