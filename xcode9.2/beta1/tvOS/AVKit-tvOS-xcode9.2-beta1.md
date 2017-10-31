#AVKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h	2017-10-25 23:50:58.000000000 -0400
@@ -0,0 +1,35 @@
+/*
+	File:  AVDisplayManager.h
+ 
+	Framework:  AVKit
+ 
+	Copyright © 2017 Apple Inc. All rights reserved.
+ */
+
+#import <AVKit/AVKitDefines.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class AVDisplayCriteria;
+
+API_AVAILABLE(tvos(11.2))
+@interface AVDisplayManager : NSObject
+
+/*!
+	@property	preferredDisplayCriteria
+	@abstract	Allows the caller to hint which AV display mode it would prefer the display to use.
+	@discussion	This value will only be honored when user settings allow it. Set to nil to guide to a display mode that is suitable for a wide range of video and non-video content (such as user interfaces or games).
+ */
+@property (nonatomic, copy, nullable) AVDisplayCriteria *preferredDisplayCriteria;
+
+/*!
+	@property	displayModeSwitchInProgress
+	@abstract	True while clients should behave as if the display is in the middle of changing modes (i.e. the display may be temporarily blank).
+	@discussion	The accuracy of this setting is dependent on the hardware, and on the nature of the mode switch. The mode switch may last several seconds longer. When displaying temporary content/user interface elements, such as hints/tips, leave them visible longer after a mode switch to ensure the user will see them. This property is observable.
+ */
+@property (nonatomic, readonly, getter = isDisplayModeSwitchInProgress) BOOL displayModeSwitchInProgress;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2017-08-12 01:22:47.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2017-10-25 23:50:58.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2016 Apple Inc. All rights reserved.
+	Copyright © 2015-2017 Apple Inc. All rights reserved.
 	
 	To report bugs, go to:  http://developer.apple.com/bugreporter/
 	
@@ -13,8 +13,11 @@
 
 #import <AVKit/AVContentProposal.h>
 #import <AVKit/AVContentProposalViewController.h>
+#import <AVKit/AVDisplayManager.h>
 #import <AVKit/AVInterstitialTimeRange.h>
 #import <AVKit/AVNavigationMarkersGroup.h>
 #import <AVKit/AVPlayerItem.h>
 #import <AVKit/AVPlayerViewController.h>
 #import <AVKit/AVRoutePickerView.h>
+#import <AVKit/UIWindow.h>
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2017-08-12 01:21:45.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2017-10-25 23:50:58.000000000 -0400
@@ -49,6 +49,13 @@
 @property (nonatomic) BOOL requiresLinearPlayback;
 
 /*!
+	@property	appliesPreferredDisplayCriteriaAutomatically
+	@abstract	Whether or not the receiver automatically changes the screen preferredDisplayCriteria to that of the asset being played.
+	@discussion	If set, then when the receiver plays an asset full-screen the UIScreen.preferredAssetDisplayMode will be set to the preferredDisplayMode of that asset. The preferredDisplayCriteria will be reset to the defaultDisplayCriteria when full-screen playback is complete. This should not be changed during full-screen presentation unless the player or player item has been removed.
+ */
+@property (nonatomic) BOOL appliesPreferredDisplayCriteriaAutomatically API_AVAILABLE(tvos(11.2));
+
+/*!
 	@property	videoGravity
 	@abstract	A string defining how the video is displayed within an AVPlayerLayer bounds rect.
 	@discussion	Options are AVLayerVideoGravityResizeAspect, AVLayerVideoGravityResizeAspectFill and AVLayerVideoGravityResize. AVLayerVideoGravityResizeAspect is default.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/UIWindow.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/UIWindow.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/UIWindow.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/UIWindow.h	2017-10-25 23:50:58.000000000 -0400
@@ -0,0 +1,27 @@
+/*
+	File:  UIWindow.h
+ 
+	Framework:  AVKit
+ 
+	Copyright © 2017 Apple Inc. All rights reserved.
+ */
+
+#import <AVKit/AVKitDefines.h>
+#import <UIKit/UIKit.h>
+
+@class AVDisplayManager;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface UIWindow (AVAdditions)
+
+/*!
+	@property   avDisplayManager
+	@abstract   The AVDisplayManager instance coordinating screen display properties for this UIWindow
+	@discussion Use this object to manually manage requests for specific screen resolution, refresh rate & HDR modes.
+ */
+@property (nonatomic, readonly) AVDisplayManager *avDisplayManager API_AVAILABLE(tvos(11.2));
+
+@end
+
+NS_ASSUME_NONNULL_END

```