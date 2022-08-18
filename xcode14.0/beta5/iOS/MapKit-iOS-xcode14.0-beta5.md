#MapKit.framework
https://github.com/xamarin/xamarin-macios/pull/15562

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLookAroundViewController.h /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLookAroundViewController.h
--- /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLookAroundViewController.h	2022-07-25 15:35:47.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLookAroundViewController.h	2022-08-05 16:55:10.000000000 -0400
@@ -59,6 +59,11 @@
 - (void)lookAroundViewControllerWillUpdateScene:(MKLookAroundViewController *)viewController;
 - (void)lookAroundViewControllerDidUpdateScene:(MKLookAroundViewController *)viewController;
 
+- (void)lookAroundViewControllerWillPresentFullScreen:(MKLookAroundViewController *)viewController;
+- (void)lookAroundViewControllerDidPresentFullScreen:(MKLookAroundViewController *)viewController;
+- (void)lookAroundViewControllerWillDismissFullScreen:(MKLookAroundViewController *)viewController;
+- (void)lookAroundViewControllerDidDismissFullScreen:(MKLookAroundViewController *)viewController;
+
 @end
 
 NS_ASSUME_NONNULL_END

```