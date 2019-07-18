#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6553

``` diff
diff -ruN /tmp/69492-3935/UIKit.framework/Headers/NSText.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h
--- /tmp/69492-3935/UIKit.framework/Headers/NSText.h	2019-06-17 14:08:08.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h	2019-06-14 02:39:42.000000000 -0400
@@ -19,10 +19,10 @@
 /* Values for NSTextAlignment */
 typedef NS_ENUM(NSInteger, NSTextAlignment) {
     NSTextAlignmentLeft      = 0,    // Visually left aligned
-#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#if TARGET_ABI_USES_IOS_VALUES
     NSTextAlignmentCenter    = 1,    // Visually centered
     NSTextAlignmentRight     = 2,    // Visually right aligned
-#else /* !TARGET_OS_IPHONE */
+#else /* !TARGET_ABI_USES_IOS_VALUES */
     NSTextAlignmentRight     = 1,    // Visually right aligned
     NSTextAlignmentCenter    = 2,    // Visually centered
 #endif
diff -ruN /tmp/69492-3935/UIKit.framework/Headers/UIFontDescriptor.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h
--- /tmp/69492-3935/UIKit.framework/Headers/UIFontDescriptor.h	2019-06-17 14:08:08.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2019-06-14 04:55:53.000000000 -0400
@@ -55,7 +55,7 @@
 
 typedef NSString * UIFontDescriptorSystemDesign NS_TYPED_ENUM;
 UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignDefault API_AVAILABLE(ios(13.0), watchos(5.2), tvos(13.0));
-UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignRounded API_AVAILABLE(watchos(5.2)) API_UNAVAILABLE(ios, tvos);
+UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignRounded API_AVAILABLE(ios(13.0), watchos(5.2), tvos(13.0));
 UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignSerif API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
 UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignMonospaced API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
 
diff -ruN /tmp/69492-3935/UIKit.framework/Headers/UIImage.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /tmp/69492-3935/UIKit.framework/Headers/UIImage.h	2019-06-17 14:08:08.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-06-14 02:39:42.000000000 -0400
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
 
diff -ruN /tmp/69492-3935/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /tmp/69492-3935/UIKit.framework/Headers/UIKitCore.h	2019-06-17 14:08:08.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-06-13 23:53:38.000000000 -0400
@@ -5,6 +5,7 @@
 //  Copyright (c) 2005-2018 Apple Inc. All rights reserved.
 //
 
+#import <TargetConditionals.h>
 #import <UIKit/UIKitDefines.h>
 
 #if __has_include(<UIKit/UIAccelerometer.h>)
@@ -441,9 +442,11 @@
 #import <UIKit/UIAction.h>
 #endif
 
-#if __has_include(<UIKit/UIMenuElement.h>)
-#import <UIKit/UIMenuElement.h>
+#if __has_include(<UIKit/UIMenu.h>)
 #import <UIKit/UIMenu.h>
+#import <UIKit/UIMenuBuilder.h>
+#import <UIKit/UIMenuElement.h>
+#import <UIKit/UIMenuSystem.h>
 #endif
 
 #if __has_include(<UIKit/UIContextMenuInteraction.h>)

```