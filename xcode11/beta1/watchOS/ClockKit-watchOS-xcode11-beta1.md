# ClockKit.framework
## Sebastien

``` diff
diff -ruN /tmp/77478-20930/ClockKit.framework/Headers/CLKComplicationTemplate.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h
--- /tmp/77478-20930/ClockKit.framework/Headers/CLKComplicationTemplate.h	2019-06-05 16:46:22.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2019-05-31 00:58:09.000000000 -0700
@@ -301,6 +299,18 @@
 @property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
 @end
 
+CLK_AVAILABLE_WATCHOS_IOS(6_0, 13_0)
+@interface CLKComplicationTemplateGraphicCircularStackText : CLKComplicationTemplateGraphicCircular
+@property (nonatomic, copy) CLKTextProvider *line1TextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider; // Supports multi-color text.
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(6_0, 13_0)
+@interface CLKComplicationTemplateGraphicCircularStackImage : CLKComplicationTemplateGraphicCircular
+@property (nonatomic, copy) CLKFullColorImageProvider *line1ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider; // Supports multi-color text.
+@end
+
 #pragma mark - Graphic Bezel
 
 CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
@@ -321,20 +331,19 @@
 @interface CLKComplicationTemplateGraphicRectangularStandardBody : CLKComplicationTemplate
 @property (nonatomic, copy, nullable) CLKFullColorImageProvider *headerImageProvider;
 @property (nonatomic, copy) CLKTextProvider *headerTextProvider; // Supports multi-color text.
-@property (nonatomic, copy) CLKTextProvider *body1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *body1TextProvider; // Supports multi-color text.
 
 // Optional. if omitted, the first line of body text will be allowed to wrap.
-@property (nonatomic, copy, nullable) CLKTextProvider *body2TextProvider;
+@property (nonatomic, copy, nullable) CLKTextProvider *body2TextProvider; // Supports multi-color text.
 @end
 
 CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
 @interface CLKComplicationTemplateGraphicRectangularTextGauge : CLKComplicationTemplate
 @property (nonatomic, copy, nullable) CLKFullColorImageProvider *headerImageProvider;
 @property (nonatomic, copy) CLKTextProvider *headerTextProvider; // Supports multi-color text.
-@property (nonatomic, copy) CLKTextProvider *body1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *body1TextProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
 @end
 
-
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/77478-20930/ClockKit.framework/Headers/CLKFullColorImageProvider.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h
--- /tmp/77478-20930/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2019-06-05 16:46:22.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2019-05-31 00:59:48.000000000 -0700
@@ -4,8 +4,10 @@
 //
 //  Copyright © 2018 Apple Inc. All rights reserved.
 //
+
 #import <UIKit/UIImage.h>
 #import <ClockKit/CLKDefines.h>
+#import <ClockKit/CLKImageProvider.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -13,8 +15,12 @@
 @interface CLKFullColorImageProvider : NSObject <NSCopying>
 
 + (instancetype)providerWithFullColorImage:(UIImage *)image;
++ (instancetype)providerWithFullColorImage:(UIImage *)image
+                       tintedImageProvider:(CLKImageProvider * _Nullable)tintedImageProvider CLK_AVAILABLE_WATCHOS_IOS(6_0, 13_0);
 
 @property (nonatomic, retain) UIImage *image;
+/// Optional image provider for monochrome contexts. If nil, the full color image is desaturated.
+@property (nonatomic, nullable, retain) CLKImageProvider *tintedImageProvider CLK_AVAILABLE_WATCHOS_IOS(6_0, 13_0);
 
 /// Text for accessibility.
 @property (nonatomic, nullable, retain) NSString *accessibilityLabel;
diff -ruN /tmp/77478-20930/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /tmp/77478-20930/ClockKit.framework/Headers/CLKTextProvider.h	2019-06-05 16:46:22.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2019-05-31 00:59:48.000000000 -0700
@@ -68,6 +68,7 @@
 @property (nonatomic, retain) NSDate *date;
 @property (nonatomic) NSCalendarUnit calendarUnits;
 @property (nonatomic, nullable, retain) NSTimeZone *timeZone;
+@property (nonatomic) BOOL uppercase;
 
 @end
 
@@ -153,7 +154,8 @@
     CLKRelativeDateStyleNatural,
     CLKRelativeDateStyleOffset,
     CLKRelativeDateStyleTimer,
-    CLKRelativeDateStyleNaturalAbbreviated
+    CLKRelativeDateStyleNaturalAbbreviated,
+    CLKRelativeDateStyleOffsetShort,
 };
 
 @interface CLKRelativeDateTextProvider : CLKTextProvider

```