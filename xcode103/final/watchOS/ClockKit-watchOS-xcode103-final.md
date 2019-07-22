#ClockKit.framework

``` diff
diff -ruN /tmp/35547-10499/ClockKit.framework/Headers/CLKGaugeProvider.h /Applications/Xcode103.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h
--- /tmp/35547-10499/ClockKit.framework/Headers/CLKGaugeProvider.h	2019-07-22 14:17:22.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2019-07-08 17:04:54.000000000 -0500
@@ -13,9 +13,6 @@
 CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
 @interface CLKGaugeProvider : NSObject <NSCopying>
 
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
 @property (nonatomic, assign, readonly) CLKGaugeProviderStyle style;
 
 @property (nonatomic, nullable, readonly) NSArray<UIColor *> *gaugeColors;

```