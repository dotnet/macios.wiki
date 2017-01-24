#ClockKit.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2016-09-22 19:11:57.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2017-01-13 20:42:29.000000000 -0500
@@ -85,7 +85,7 @@
 /// should as much as possible reflect what your complication would normally look like, but the data should be fake.
 /// If you pass back nil, we will use the default placeholder template (which is a combination of your icon and app name).
 @optional
-- (void)getLocalizableSampleTemplateForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTemplate * __nullable complicationTemplate))handler;
+- (void)getLocalizableSampleTemplateForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTemplate * __nullable complicationTemplate))handler CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0);
 
 /// Deprecated.
 @optional
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2016-09-22 19:11:57.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2017-01-13 20:42:29.000000000 -0500
@@ -168,38 +168,45 @@
 
 #pragma mark - Extra Large
 
+CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
 @interface CLKComplicationTemplateExtraLargeSimpleText : CLKComplicationTemplate
 @property (nonatomic, copy) CLKTextProvider *textProvider;
 @end
 
+CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
 @interface CLKComplicationTemplateExtraLargeSimpleImage : CLKComplicationTemplate
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
 @end
 
+CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
 @interface CLKComplicationTemplateExtraLargeRingText : CLKComplicationTemplate
 @property (nonatomic, copy) CLKTextProvider *textProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
 @end
 
+CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
 @interface CLKComplicationTemplateExtraLargeRingImage : CLKComplicationTemplate
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
 @end
 
+CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
 @interface CLKComplicationTemplateExtraLargeStackText : CLKComplicationTemplate
 @property (nonatomic, copy) CLKTextProvider *line1TextProvider;
 @property (nonatomic, copy) CLKTextProvider *line2TextProvider;
 @property (nonatomic) BOOL highlightLine2;
 @end
 
+CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
 @interface CLKComplicationTemplateExtraLargeStackImage : CLKComplicationTemplate
 @property (nonatomic, copy) CLKImageProvider *line1ImageProvider;
 @property (nonatomic, copy) CLKTextProvider  *line2TextProvider;
 @property (nonatomic) BOOL highlightLine2;
 @end
 
+CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
 @interface CLKComplicationTemplateExtraLargeColumnsText : CLKComplicationTemplate
 @property (nonatomic, copy) CLKTextProvider *row1Column1TextProvider;
 @property (nonatomic, copy) CLKTextProvider *row1Column2TextProvider;
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2016-09-22 19:11:57.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2017-01-13 20:42:29.000000000 -0500
@@ -7,17 +7,17 @@
 
 #import <Foundation/Foundation.h>
 
-#define CLK_AVAILABLE_WATCHOS(_watchOSIntro) __WATCHOS_AVAILABLE(_watchOSIntro) __IOS_UNAVAILABLE
+#define CLK_AVAILABLE_WATCHOS_IOS(_watchOSIntro, _iOSIntro) __WATCHOS_AVAILABLE(_watchOSIntro) __IOS_AVAILABLE(_iOSIntro)
 #define CLK_DEPRECATED_WATCHOS(_watchOSIntro, _watchOSDep, ...) __WATCHOS_DEPRECATED(_watchOSIntro, _watchOSDep, __VA_ARGS__)
 
 typedef NS_ENUM(NSInteger, CLKComplicationFamily) {
     CLKComplicationFamilyModularSmall                                                         = 0,
     CLKComplicationFamilyModularLarge                                                         = 1,
     CLKComplicationFamilyUtilitarianSmall                                                     = 2,
-    CLKComplicationFamilyUtilitarianSmallFlat   /* subset of UtilitarianSmall */              = 6,
+    CLKComplicationFamilyUtilitarianSmallFlat CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0) /* subset of UtilitarianSmall */ = 6,
     CLKComplicationFamilyUtilitarianLarge                                                     = 3,
     CLKComplicationFamilyCircularSmall                                                        = 4,
-    CLKComplicationFamilyExtraLarge                                                           = 7,
+    CLKComplicationFamilyExtraLarge CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)                      = 7,
 };
 
 typedef NS_OPTIONS(NSUInteger, CLKComplicationTimeTravelDirections) {
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2016-09-22 19:11:57.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2017-01-13 20:28:14.000000000 -0500
@@ -5,6 +5,7 @@
 //  Copyright © 2015 Apple Inc. All rights reserved.
 //
 
+#import <ClockKit/CLKDefines.h>
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -169,12 +170,12 @@
 @interface CLKTextProvider (Localizable)
 
 // Creates a localizable simple text provider with a strings file key for the text and (optionally) a strings file key for shorter fallback text.
-+ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey;
-+ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey shortTextKey:(NSString * __nullable)shortTextKey;
++ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0);
++ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey shortTextKey:(NSString * __nullable)shortTextKey CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0);
 
 // Creates a localizable text provider with a strings file key that resolves to a format, and text provider replacement arguments.
 // Since the replacement arguments must all be text providers, the only allowable format specifiers are %@ and variants. (Reordering specifiers like %1@ are supported.)
-+ (instancetype)localizableTextProviderWithStringsFileFormatKey:(NSString *)formatKey textProviders:(NSArray<CLKTextProvider *> *)textProviders;
++ (instancetype)localizableTextProviderWithStringsFileFormatKey:(NSString *)formatKey textProviders:(NSArray<CLKTextProvider *> *)textProviders CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0);
 
 @end
 

```