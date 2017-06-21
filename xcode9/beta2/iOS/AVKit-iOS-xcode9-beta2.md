#AVKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2017-05-24 00:45:03.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2017-06-14 01:07:17.000000000 -0400
@@ -15,7 +15,9 @@
 #import <AVKit/AVError.h>
 #import <AVKit/AVPictureInPictureController.h>
 #import <AVKit/AVPlayerViewController.h>
+#import <AVKit/AVRoutePickerView.h>
 #else
 #import <AVKit/AVCaptureView.h>
 #import <AVKit/AVPlayerView.h>
+#import <AVKit/AVRoutePickerView.h>
 #endif // TARGET_OS_IPHONE
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2017-06-14 01:07:17.000000000 -0400
@@ -0,0 +1,81 @@
+/*
+ File:  AVRoutePickerView.h
+ 
+ Framework:  AVKit
+ 
+ Copyright © 2017 Apple Inc. All rights reserved.
+ 
+ */
+
+#import <UIKit/UIKit.h>
+
+@protocol AVRoutePickerViewDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+	@class		AVRoutePickerView
+	@abstract	AVRoutePickerView is a subclass of UIView that displays controls for picking playback routes.
+ */
+
+API_AVAILABLE(ios(11.0), tvos(11.0))
+@interface AVRoutePickerView : UIView
+
+/*!
+	@property	delegate
+	@abstract	The route picker view's delegate.
+ */
+@property (nonatomic, nullable, weak) id<AVRoutePickerViewDelegate> delegate;
+
+/*!
+	@property	activeTintColor
+	@abstract	The view's tint color when AirPlay is active.
+ */
+@property (nonatomic, null_resettable) UIColor *activeTintColor;
+
+/*!
+	@constant	AVRoutePickerViewButtonStyleSystem
+				A system style for the route picker button.
+	@constant	AVRoutePickerViewButtonStylePlain
+				A plain style for the route picker button, which has the same appearance as the system style without the blurred background view.
+	@constant	AVRoutePickerViewButtonStyleCustom
+				A custom style for the route picker button, which allows customizing the background view and focused appearance.
+ */
+typedef NS_ENUM(NSInteger, AVRoutePickerViewButtonStyle) {
+	AVRoutePickerViewButtonStyleSystem,
+	AVRoutePickerViewButtonStylePlain,
+	AVRoutePickerViewButtonStyleCustom
+} API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios);
+
+/*!
+	@property	routePickerButtonStyle
+	@abstract	The route picker button style.
+ */
+@property (nonatomic) AVRoutePickerViewButtonStyle routePickerButtonStyle API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios);
+
+@end
+
+
+/*!
+	@protocol	AVRoutePickerViewDelegate
+	@abstract	Defines an interface for delegates of AVRoutePickerView.
+ */
+
+@protocol AVRoutePickerViewDelegate <NSObject>
+@optional
+
+/*!
+	@method		routePickerViewWillBeginPresentingRoutes:
+	@abstract	Informs the delegate that the route picker view will start presenting routes to the user.
+ */
+- (void)routePickerViewWillBeginPresentingRoutes:(AVRoutePickerView *)routePickerView;
+
+/*!
+	@method		routePickerViewDidEndPresentingRoutes:
+	@abstract	Informs the delegate that the route picker view finished presenting routes to the user.
+ */
+- (void)routePickerViewDidEndPresentingRoutes:(AVRoutePickerView *)routePickerView;
+
+@end
+
+NS_ASSUME_NONNULL_END

```