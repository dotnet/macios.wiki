#ClockKit.framework
https://github.com/xamarin/xamarin-macios/pull/4801

``` diff
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2018-08-10 17:40:16.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2018-08-29 05:55:28.000000000 -0400
@@ -12,6 +12,8 @@
 @class CLKImageProvider;
 @class UIColor;
 
+@class CLKGaugeProvider;
+@class CLKFullColorImageProvider;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -218,5 +220,121 @@
 @end
 
 
+#pragma mark - Graphic Corner
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCornerGaugeText : CLKComplicationTemplate
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy, nullable) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy, nullable) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
+
+@property (nonatomic, copy) CLKTextProvider *outerTextProvider;
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCornerGaugeImage : CLKComplicationTemplate
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy, nullable) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy, nullable) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
+
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCornerTextImage : CLKComplicationTemplate
+@property (nonatomic, copy) CLKTextProvider *textProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCornerStackText : CLKComplicationTemplate
+@property (nonatomic, copy) CLKTextProvider *innerTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *outerTextProvider;
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCornerCircularImage : CLKComplicationTemplate
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+@end
+
+#pragma mark - Graphic Circular
+
+@interface CLKComplicationTemplateGraphicCircular : CLKComplicationTemplate
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCircularImage : CLKComplicationTemplateGraphicCircular
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCircularOpenGaugeRangeText : CLKComplicationTemplateGraphicCircular
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCircularOpenGaugeSimpleText : CLKComplicationTemplateGraphicCircular
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKTextProvider *bottomTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCircularOpenGaugeImage : CLKComplicationTemplateGraphicCircular
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKFullColorImageProvider *bottomImageProvider;
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCircularClosedGaugeText : CLKComplicationTemplateGraphicCircular
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicCircularClosedGaugeImage : CLKComplicationTemplateGraphicCircular
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+@end
+
+#pragma mark - Graphic Bezel
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicBezelCircularText : CLKComplicationTemplate
+@property (nonatomic, copy) CLKComplicationTemplateGraphicCircular *circularTemplate;
+@property (nonatomic, copy, nullable) CLKTextProvider *textProvider;
+@end
+
+#pragma mark - Graphic Rectangular
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicRectangularLargeImage : CLKComplicationTemplate
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+@property (nonatomic, copy) CLKTextProvider *textProvider; // Supports multi-color text.
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicRectangularStandardBody : CLKComplicationTemplate
+@property (nonatomic, copy, nullable) CLKFullColorImageProvider *headerImageProvider;
+@property (nonatomic, copy) CLKTextProvider *headerTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *body1TextProvider;
+
+// Optional. if omitted, the first line of body text will be allowed to wrap.
+@property (nonatomic, copy, nullable) CLKTextProvider *body2TextProvider;
+@end
+
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+@interface CLKComplicationTemplateGraphicRectangularTextGauge : CLKComplicationTemplate
+@property (nonatomic, copy, nullable) CLKFullColorImageProvider *headerImageProvider;
+@property (nonatomic, copy) CLKTextProvider *headerTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *body1TextProvider;
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@end
+
+
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2018-08-10 17:39:53.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2018-08-29 05:55:06.000000000 -0400
@@ -19,6 +19,10 @@
     CLKComplicationFamilyCircularSmall                                                        = 4,
     CLKComplicationFamilyExtraLarge CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)                      = 7,
     
+    CLKComplicationFamilyGraphicCorner CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)                 = 8,
+    CLKComplicationFamilyGraphicBezel CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)                  = 9,
+    CLKComplicationFamilyGraphicCircular CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)               = 10,
+    CLKComplicationFamilyGraphicRectangular CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)            = 11,
 };
 
 typedef NS_OPTIONS(NSUInteger, CLKComplicationTimeTravelDirections) {
@@ -51,6 +55,14 @@
 };
 
 
+typedef NS_ENUM(NSInteger, CLKGaugeProviderStyle) {
+    CLKGaugeProviderStyleRing,
+    CLKGaugeProviderStyleFill,
+};
+
+extern float const CLKSimpleGaugeProviderFillFractionEmpty;
+
+
 #pragma mark - Launch Keys
 
 extern NSString * const CLKLaunchedTimelineEntryDateKey;
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2018-08-29 05:55:06.000000000 -0400
@@ -0,0 +1,25 @@
+//
+//  CLKFullColorImageProvider.h
+//  ClockKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+#import <UIKit/UIImage.h>
+#import <ClockKit/CLKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface CLKFullColorImageProvider : NSObject <NSCopying>
+
++ (instancetype)providerWithFullColorImage:(UIImage *)image;
+
+@property (nonatomic, retain) UIImage *image;
+
+/// Text for accessibility.
+@property (nonatomic, nullable, retain) NSString *accessibilityLabel;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2018-08-29 05:55:06.000000000 -0400
@@ -0,0 +1,62 @@
+//
+//  CLKGaugeProvider.h
+//  ClockKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIColor.h>
+#import <ClockKit/CLKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface CLKGaugeProvider : NSObject <NSCopying>
+
+@property (nonatomic, assign, readonly) CLKGaugeProviderStyle style;
+
+@property (nonatomic, nullable, readonly) NSArray<UIColor *> *gaugeColors;
+@property (nonatomic, nullable, readonly) NSArray<NSNumber *> *gaugeColorLocations;
+
+@end
+
+@interface CLKSimpleGaugeProvider : CLKGaugeProvider
+
++ (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
+                           gaugeColors:(NSArray<UIColor *> *_Nullable)gaugeColors
+                   gaugeColorLocations:(NSArray<NSNumber *> *_Nullable)gaugeColorLocations
+                          fillFraction:(float)fillFraction;
+
++ (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
+                            gaugeColor:(UIColor *)color
+                          fillFraction:(float)fillFraction;
+
+@property (nonatomic, assign, readonly) float fillFraction;
+
+@end
+
+@interface CLKTimeIntervalGaugeProvider : CLKGaugeProvider
+
++ (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
+                           gaugeColors:(NSArray<UIColor *> *_Nullable)gaugeColors
+                   gaugeColorLocations:(NSArray<NSNumber *> *_Nullable)gaugeColorLocations
+                             startDate:(NSDate *)startDate
+                               endDate:(NSDate *)endDate;
+
++ (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
+                           gaugeColors:(NSArray<UIColor *> *_Nullable)gaugeColors
+                   gaugeColorLocations:(NSArray<NSNumber *> *_Nullable)gaugeColorLocations
+                             startDate:(NSDate *)startDate
+                     startFillFraction:(float)startFillFraction
+                               endDate:(NSDate *)endDate
+                       endFillFraction:(float)endFillFraction;
+
+@property (nonatomic, readonly) NSDate *startDate;
+@property (nonatomic, readonly) NSDate *endDate;
+@property (nonatomic, readonly) float startFillFraction;
+@property (nonatomic, readonly) float endFillFraction;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2018-08-10 17:39:53.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2018-08-29 05:55:28.000000000 -0400
@@ -15,6 +15,7 @@
 @interface CLKTextProvider : NSObject <NSCopying>
 
 // By passing one or more CLKTextProviders in the format substitutions, you can add text around the output of a text provider.
+// In certain multi-color contexts, it can provide multi-color text to the template by nesting text providers with different tint colors.
 + (CLKTextProvider *)textProviderWithFormat:(NSString *)format, ... NS_FORMAT_FUNCTION(1, 2);
 
 @property (nonatomic, retain) UIColor *tintColor;
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h	2018-08-10 17:39:53.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h	2018-08-29 05:55:06.000000000 -0400
@@ -16,3 +16,5 @@
 #import <ClockKit/CLKImageProvider.h>
 #import <ClockKit/CLKTextProvider.h>
 
+#import <ClockKit/CLKGaugeProvider.h>
+#import <ClockKit/CLKFullColorImageProvider.h>

```