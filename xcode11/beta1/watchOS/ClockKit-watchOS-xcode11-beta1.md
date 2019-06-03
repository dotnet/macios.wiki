#ClockKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2018-10-19 17:07:26.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2019-05-31 03:59:48.000000000 -0400
@@ -38,6 +38,7 @@
 @optional
 - (void)getTimelineAnimationBehaviorForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTimelineAnimationBehavior behavior))handler;
 
+
 #pragma mark Timeline Population
 
 /// Provide the entry that should currently be displayed.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2018-10-19 17:07:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2019-05-31 03:58:09.000000000 -0400
@@ -128,7 +128,6 @@
 @property (nonatomic, copy, nullable) CLKImageProvider *imageProvider;
 @end
 
-
 #pragma mark - Utilitarian Large
 
 @interface CLKComplicationTemplateUtilitarianLargeFlat : CLKComplicationTemplate
@@ -219,7 +218,6 @@
 @property (nonatomic) BOOL highlightColumn2;
 @end
 
-
 #pragma mark - Graphic Corner
 
 CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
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
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2018-10-19 17:07:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2019-05-31 03:59:48.000000000 -0400
@@ -62,7 +62,6 @@
 
 extern float const CLKSimpleGaugeProviderFillFractionEmpty CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0);
 
-
 #pragma mark - Launch Keys
 
 extern NSString * const CLKLaunchedTimelineEntryDateKey;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2018-10-19 17:07:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2019-05-31 03:59:48.000000000 -0400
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
@@ -23,4 +29,3 @@
 
 NS_ASSUME_NONNULL_END
 
-
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2019-03-14 10:55:29.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2019-05-31 03:59:48.000000000 -0400
@@ -68,4 +68,3 @@
 
 NS_ASSUME_NONNULL_END
 
-
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h	2018-10-19 17:07:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h	2019-05-31 03:59:48.000000000 -0400
@@ -18,19 +18,20 @@
                        twoPieceImageBackground:(UIImage * __nullable)twoPieceImageBackground
                        twoPieceImageForeground:(UIImage * __nullable)twoPieceImageForeground;
 
-/// Image to be used in single-color contexts, e.g. single color faces.
+/// Image to be used in single-color contexts, e.g. single-color faces.
 @property (nonatomic, retain) UIImage *onePieceImage;
 
-/// Tint color, honored in multi-color contexts.
+/// Tint color, honored in multicolor contexts.
+/// Not honored for tinted graphic complications.
 @property (nonatomic, nullable, retain) UIColor *tintColor;
 
-/// Background image to be used in two-color contexts, e.g. multicolor modular faces.
-/// If supplied, a twoPieceImageForeground will be required as well.
+/// Background image to be used in multicolor or tinted contexts, e.g. multicolor modular, tinted graphic complications.
+/// If supplied, a twoPieceImageForeground is required as well.
 @property (nonatomic, nullable, retain) UIImage *twoPieceImageBackground;
 
-/// Foreground image to be used in two-color contexts, e.g. multicolor modular faces.
-/// Will be tinted white and overlayed on the twoPieceImageBackground.
-/// If supplied, a twoPieceImageBackground will be required as well.
+/// Foreground image to be used in multicolor or tinted contexts.
+/// Overlaid on top of twoPieceImageBackground.
+/// If supplied, a twoPieceImageBackground is required as well.
 @property (nonatomic, nullable, retain) UIImage *twoPieceImageForeground;
 
 /// Text for accessibility.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2018-10-19 17:07:26.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2019-05-31 03:59:48.000000000 -0400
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