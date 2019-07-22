#TVUIKit.framework

``` diff
diff -ruN /tmp/33810-18733/TVUIKit.framework/Headers/TVUIKit.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h
--- /tmp/33810-18733/TVUIKit.framework/Headers/TVUIKit.h	2019-07-22 14:17:17.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h	2019-07-08 19:11:44.000000000 -0500
@@ -12,6 +12,7 @@
 
 #import <UIKit/UIKit.h>
 
+#if __has_include(<TVUIKit/TVCaptionButtonView.h>)
 #import <TVUIKit/TVCaptionButtonView.h>
 #import <TVUIKit/TVCardView.h>
 #import <TVUIKit/TVDigitEntryViewController.h>
@@ -19,3 +20,4 @@
 #import <TVUIKit/TVLockupView.h>
 #import <TVUIKit/TVMonogramView.h>
 #import <TVUIKit/TVPosterView.h>
+#endif

```