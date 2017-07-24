#AVKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2017-06-30 02:39:04.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2017-07-14 19:20:54.000000000 -0400
@@ -1,9 +1,9 @@
 /*
- File:  AVRoutePickerView.h
+	File:  AVRoutePickerView.h
  
- Framework:  AVKit
+	Framework:  AVKit
  
- Copyright © 2017 Apple Inc. All rights reserved.
+	Copyright © 2017 Apple Inc. All rights reserved.
  
  */
 
@@ -25,13 +25,13 @@
 	@property	delegate
 	@abstract	The route picker view's delegate.
  */
-@property (nonatomic, nullable, weak) id<AVRoutePickerViewDelegate> delegate;
+@property (nonatomic, weak, nullable) id<AVRoutePickerViewDelegate> delegate;
 
 /*!
 	@property	activeTintColor
 	@abstract	The view's tint color when AirPlay is active.
  */
-@property (nonatomic, null_resettable) UIColor *activeTintColor;
+@property (nonatomic, strong, null_resettable) UIColor *activeTintColor;
 
 /*!
 	@constant	AVRoutePickerViewButtonStyleSystem

```