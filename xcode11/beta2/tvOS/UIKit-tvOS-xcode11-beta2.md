#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6553

This file only contains the tvOS specific changes

``` diff
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIImage.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIImage.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-06-14 02:39:42.000000000 -0400
@@ -15,6 +15,9 @@
 #import <UIKit/UIColor.h>
 #import <UIKit/UIGeometry.h>
 #import <UIKit/NSItemProvider+UIKitAdditions.h>
+#if __has_include(<UIKit/NSTextAttachment.h>)
+#import <UIKit/NSTextAttachment.h>
+#endif
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -216,7 +219,7 @@
  * That means that `b` might be a different image, but it will still have the same rendering mode
  * as `image`.
  */
-- (nullable UIImage *)imageWithConfiguration:(UIImageConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
+- (UIImage *)imageWithConfiguration:(UIImageConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 
 /*
  * Symbol configuration support
@@ -248,6 +251,10 @@
  */
 - (nullable UIImage *)imageByApplyingSymbolConfiguration:(UIImageSymbolConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 
+
+- (UIImage *)imageWithTintColor:(UIColor *)color;
+- (UIImage *)imageWithTintColor:(UIColor *)color renderingMode:(UIImageRenderingMode)renderingMode;
+
 @end
 
 @interface UIImage (PreconfiguredSystemImages)
@@ -267,6 +274,14 @@
 
 @end
 
+#if __has_include(<UIKit/NSTextAttachment.h>)
+@interface NSTextAttachment (UIImage)
+
++ (NSTextAttachment *)textAttachmentWithImage:(UIImage *)image;
+
+@end
+#endif
+
 
 @interface UIImage(UIImageDeprecated)
 

```