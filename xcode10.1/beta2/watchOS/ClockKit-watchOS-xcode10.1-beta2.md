#ClockKit.framework

``` diff
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2018-09-14 01:59:51.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2018-09-27 02:40:38.000000000 -0400
@@ -58,9 +58,9 @@
 typedef NS_ENUM(NSInteger, CLKGaugeProviderStyle) {
     CLKGaugeProviderStyleRing,
     CLKGaugeProviderStyleFill,
-};
+} CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0);
 
-extern float const CLKSimpleGaugeProviderFillFractionEmpty;
+extern float const CLKSimpleGaugeProviderFillFractionEmpty CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0);
 
 
 #pragma mark - Launch Keys
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2018-09-14 01:59:51.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2018-09-27 02:40:38.000000000 -0400
@@ -9,6 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
 @interface CLKFullColorImageProvider : NSObject <NSCopying>
 
 + (instancetype)providerWithFullColorImage:(UIImage *)image;
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2018-09-14 01:59:51.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2018-09-27 02:40:38.000000000 -0400
@@ -10,6 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
 @interface CLKGaugeProvider : NSObject <NSCopying>
 
 @property (nonatomic, assign, readonly) CLKGaugeProviderStyle style;
@@ -19,6 +20,7 @@
 
 @end
 
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
 @interface CLKSimpleGaugeProvider : CLKGaugeProvider
 
 + (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
@@ -34,6 +36,7 @@
 
 @end
 
+CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
 @interface CLKTimeIntervalGaugeProvider : CLKGaugeProvider
 
 + (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style

```