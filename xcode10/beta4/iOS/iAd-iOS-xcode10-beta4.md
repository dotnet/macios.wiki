#iAd.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h	2018-06-29 16:30:59.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h	2018-07-12 11:48:55.000000000 +0200
@@ -5,6 +5,7 @@
 //  Copyright 2012 Apple, Inc. All rights reserved.
 //
 
+#if HAS_AVPLAYERVIEWCONTROLLER
 #import <AVKit/AVPlayerViewController.h>
 
 @interface AVPlayerViewController (iAdPreroll)
@@ -51,3 +52,4 @@
 @end
 
 NS_ASSUME_NONNULL_END
+#endif

```