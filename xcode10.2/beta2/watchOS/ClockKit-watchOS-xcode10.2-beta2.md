#ClockKit.framework
https://github.com/xamarin/xamarin-macios/pull/5549
``` diff
diff -ruN /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h
--- /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2019-01-22 13:20:55.000000000 -0500
+++ /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2019-02-01 03:56:04.000000000 -0500
@@ -13,11 +13,17 @@
 CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
 @interface CLKGaugeProvider : NSObject <NSCopying>
 
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
 @property (nonatomic, assign, readonly) CLKGaugeProviderStyle style;
 
 @property (nonatomic, nullable, readonly) NSArray<UIColor *> *gaugeColors;
 @property (nonatomic, nullable, readonly) NSArray<NSNumber *> *gaugeColorLocations;
 
+/// Text for accessibility.
+@property (nonatomic, nullable, retain) NSString *accessibilityLabel;
+
 @end
 
 CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)

```