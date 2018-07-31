#TVUIKit.framework
https://github.com/xamarin/xamarin-macios/pull/4533

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVPosterView.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVPosterView.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVPosterView.h	2018-07-12 00:46:50.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVPosterView.h	2018-07-27 10:06:51.000000000 -0400
@@ -29,6 +29,12 @@
 @property (nullable, nonatomic, strong) UIImage *image; // default is nil
 
 /**
+ The image view.
+ @discussion Avoid setting an image directly on the image view. Instead, always use the .image property of the poster view.
+ */
+@property (nonatomic, readonly, strong) UIImageView *imageView;
+
+/**
  The optional title.
  */
 @property (nullable, nonatomic, copy) NSString *title;

```