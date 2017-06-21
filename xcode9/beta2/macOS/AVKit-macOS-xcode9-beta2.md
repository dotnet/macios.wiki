#AVKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2017-05-19 22:03:34.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2017-06-11 18:53:18.000000000 -0400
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
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2017-06-11 18:53:18.000000000 -0400
@@ -0,0 +1,96 @@
+/*
+	File:  AVRoutePickerView.h
+	
+	Framework:  AVKit
+	
+	Copyright © 2017 Apple Inc. All rights reserved.
+	
+ */
+
+#import <Cocoa/Cocoa.h>
+
+@protocol AVRoutePickerViewDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+	@class		AVRoutePickerView
+	@abstract	AVRoutePickerView is a subclass of NSView that displays controls for picking playback routes.
+ */
+
+API_AVAILABLE(macosx(10.13))
+@interface AVRoutePickerView : NSView
+
+/*!
+	@property	delegate
+	@abstract	The route picker view's delegate.
+ */
+@property (nullable, weak) id<AVRoutePickerViewDelegate> delegate;
+
+/*!
+	@constant	AVRoutePickerViewButtonStateNormal
+				Normal or default state of the picker.
+	@constant	AVRoutePickerViewButtonStateNormalHighlighted
+				Highlighted state of the picker. The picker has this state when a mouse-down event occurs inside the button. It loses this highlight when a mouse-up event occurs.
+	@constant	AVRoutePickerViewButtonStateActive
+				Active state of the picker. The picker has this state when AirPlay is active.
+	@constant	AVRoutePickerViewButtonStateActiveHighlighted
+				Highlighted state of the active picker. The picker has this state when it is highlighted and AirPlay is active.
+ */
+typedef NS_ENUM(NSInteger, AVRoutePickerViewButtonState) {
+	AVRoutePickerViewButtonStateNormal,
+	AVRoutePickerViewButtonStateNormalHighlighted,
+	AVRoutePickerViewButtonStateActive,
+	AVRoutePickerViewButtonStateActiveHighlighted
+} API_AVAILABLE(macosx(10.13));
+
+/*!
+	@method		routePickerButtonColorForState:
+	@param		state
+				The state for which to get the picker button color.
+	@abstract	Returns the color of the picker button for a given state.
+ */
+- (NSColor *)routePickerButtonColorForState:(AVRoutePickerViewButtonState)state;
+
+/*!
+	@method		setRoutePickerButtonColor:forState:
+	@param		color
+				The color the button should have for a given state.
+	@param		state
+				The state for which to set the color of the button image.
+	@abstract	Sets the color of the picker button for a given state.
+	@discussion	If set to nil, the default color will be used for the given state.
+ */
+- (void)setRoutePickerButtonColor:(nullable NSColor *)color forState:(AVRoutePickerViewButtonState)state;
+
+/*!
+	@property	routePickerButtonBordered
+	@abstract	Whether or not the picker button has a border. Default is YES.
+ */
+@property (getter = isRoutePickerButtonBordered) BOOL routePickerButtonBordered;
+
+@end
+
+
+/*!
+	@protocol	AVRoutePickerViewDelegate
+	@abstract	Defines an interface for delegates of AVRoutePickerView.
+ */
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