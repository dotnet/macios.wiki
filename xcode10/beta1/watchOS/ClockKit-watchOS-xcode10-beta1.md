#ClockKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2018-03-14 01:57:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2018-05-31 01:40:02.000000000 -0700
@@ -41,7 +41,7 @@
 #pragma mark Timeline Population
 
 /// Provide the entry that should currently be displayed.
-/// If you pass back nil, we will conclude you have no content loaded and will stop talking to you until you next call -reloadTimelineForComplication:.
+/// If you pass back nil, we will conclude you have no content loaded and will stop talking to your until you next call -reloadTimelineForComplication:.
 @required
 - (void)getCurrentTimelineEntryForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTimelineEntry * __nullable))handler;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2018-03-14 02:17:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2018-05-31 01:40:02.000000000 -0700
@@ -12,6 +12,7 @@
 @class CLKImageProvider;
 @class UIColor;
 
+
 NS_ASSUME_NONNULL_BEGIN
 
 @interface CLKComplicationTemplate : NSObject <NSCopying>
@@ -216,5 +217,6 @@
 @property (nonatomic) BOOL highlightColumn2;
 @end
 
+
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h	2018-03-14 02:17:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h	2018-05-31 01:39:34.000000000 -0700
@@ -16,7 +16,7 @@
 + (instancetype)entryWithDate:(NSDate *)date complicationTemplate:(CLKComplicationTemplate *)complicationTemplate;
 + (instancetype)entryWithDate:(NSDate *)date complicationTemplate:(CLKComplicationTemplate *)complicationTemplate timelineAnimationGroup:(NSString * __nullable)timelineAnimationGroup;
 
-@property (nonatomic) NSDate *date;
+@property (nonatomic, retain) NSDate *date;
 @property (nonatomic, copy) CLKComplicationTemplate *complicationTemplate;
 @property (nonatomic, copy) NSString * __nullable timelineAnimationGroup;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2018-03-14 02:17:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2018-05-31 01:39:34.000000000 -0700
@@ -18,6 +18,7 @@
     CLKComplicationFamilyUtilitarianLarge                                                     = 3,
     CLKComplicationFamilyCircularSmall                                                        = 4,
     CLKComplicationFamilyExtraLarge CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)                      = 7,
+    
 };
 
 typedef NS_OPTIONS(NSUInteger, CLKComplicationTimeTravelDirections) {
@@ -49,7 +50,7 @@
     CLKComplicationRingStyleOpen,
 };
 
+
 #pragma mark - Launch Keys
 
 extern NSString * const CLKLaunchedTimelineEntryDateKey;
-
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h	2018-03-14 02:17:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h	2018-05-31 01:39:34.000000000 -0700
@@ -19,23 +19,23 @@
                        twoPieceImageForeground:(UIImage * __nullable)twoPieceImageForeground;
 
 /// Image to be used in single-color contexts, e.g. single color faces.
-@property (nonatomic) UIImage *onePieceImage;
+@property (nonatomic, retain) UIImage *onePieceImage;
 
 /// Tint color, honored in multi-color contexts.
-@property (nonatomic, nullable) UIColor *tintColor;
+@property (nonatomic, nullable, retain) UIColor *tintColor;
 
 /// Background image to be used in two-color contexts, e.g. multicolor modular faces.
 /// If supplied, a twoPieceImageForeground will be required as well.
-@property (nonatomic, nullable) UIImage *twoPieceImageBackground;
+@property (nonatomic, nullable, retain) UIImage *twoPieceImageBackground;
 
 /// Foreground image to be used in two-color contexts, e.g. multicolor modular faces.
 /// Will be tinted white and overlayed on the twoPieceImageBackground.
 /// If supplied, a twoPieceImageBackground will be required as well.
-@property (nonatomic, nullable) UIImage *twoPieceImageForeground;
+@property (nonatomic, nullable, retain) UIImage *twoPieceImageForeground;
 
 /// Text for accessibility.
-@property (nonatomic, nullable) NSString *accessibilityLabel;
+@property (nonatomic, nullable, retain) NSString *accessibilityLabel;
 
 @end
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2018-03-14 02:17:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2018-05-31 01:40:02.000000000 -0700
@@ -17,7 +17,7 @@
 // By passing one or more CLKTextProviders in the format substitutions, you can add text around the output of a text provider.
 + (CLKTextProvider *)textProviderWithFormat:(NSString *)format, ... NS_FORMAT_FUNCTION(1, 2);
 
-@property (nonatomic) UIColor *tintColor;
+@property (nonatomic, retain) UIColor *tintColor;
 
 @end
 
@@ -64,9 +64,9 @@
 + (instancetype)textProviderWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits;
 + (instancetype)textProviderWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits timeZone:(NSTimeZone * __nullable)timeZone;
 
-@property (nonatomic) NSDate *date;
+@property (nonatomic, retain) NSDate *date;
 @property (nonatomic) NSCalendarUnit calendarUnits;
-@property (nonatomic, nullable) NSTimeZone *timeZone;
+@property (nonatomic, nullable, retain) NSTimeZone *timeZone;
 
 @end
 
@@ -82,8 +82,8 @@
 + (instancetype)textProviderWithDate:(NSDate *)date;
 + (instancetype)textProviderWithDate:(NSDate *)date timeZone:(NSTimeZone * __nullable)timeZone;
 
-@property (nonatomic) NSDate *date;
-@property (nonatomic, nullable) NSTimeZone *timeZone;
+@property (nonatomic, retain) NSDate *date;
+@property (nonatomic, nullable, retain) NSTimeZone *timeZone;
 
 @end
 
@@ -109,9 +109,9 @@
 + (instancetype)textProviderWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate;
 + (instancetype)textProviderWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate timeZone:(NSTimeZone * __nullable)timeZone;
 
-@property (nonatomic) NSDate *startDate;
-@property (nonatomic) NSDate *endDate;
-@property (nonatomic, nullable) NSTimeZone *timeZone;
+@property (nonatomic, retain) NSDate *startDate;
+@property (nonatomic, retain) NSDate *endDate;
+@property (nonatomic, nullable, retain) NSTimeZone *timeZone;
 
 @end
 
@@ -158,7 +158,7 @@
 
 + (instancetype)textProviderWithDate:(NSDate *)date style:(CLKRelativeDateStyle)style units:(NSCalendarUnit)calendarUnits;
 
-@property (nonatomic) NSDate *date;
+@property (nonatomic, retain) NSDate *date;
 @property (nonatomic) CLKRelativeDateStyle relativeDateStyle;
 @property (nonatomic) NSCalendarUnit calendarUnits;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h	2018-03-14 02:17:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h	2018-05-31 01:39:34.000000000 -0700
@@ -15,3 +15,4 @@
 #import <ClockKit/CLKDefines.h>
 #import <ClockKit/CLKImageProvider.h>
 #import <ClockKit/CLKTextProvider.h>
+

```