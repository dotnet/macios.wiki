#ClockKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2017-02-16 11:37:28.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2017-05-26 01:15:05.000000000 -0400
@@ -63,18 +63,18 @@
 /// Return the date when you would next like to be given the opportunity to update your complication content.
 /// We will make an effort to launch you at or around that date, subject to power and budget limitations.
 @optional
-- (void)getNextRequestedUpdateDateWithHandler:(void(^)(NSDate * __nullable updateDate))handler;
+- (void)getNextRequestedUpdateDateWithHandler:(void(^)(NSDate * __nullable updateDate))handler CLK_DEPRECATED_WATCHOS(2.0, 4.0, "Use WKRefreshBackgroundTask instead");
 
 /// This method will be called when you are woken due to a requested update. If your complication data has changed you can
 /// then call -reloadTimelineForComplication: or -extendTimelineForComplication: to trigger an update.
 @optional
-- (void)requestedUpdateDidBegin;
+- (void)requestedUpdateDidBegin CLK_DEPRECATED_WATCHOS(2.0, 4.0, "Use WKRefreshBackgroundTask instead");
 
 /// This method will be called when we would normally wake you for a requested update but you are out of budget. You can can
 /// trigger one more update at this point (by calling -reloadTimelineForComplication: or -extendTimelineForComplication:) but
 /// this will be the last time you will be woken until your budget is replenished.
 @optional
-- (void)requestedUpdateBudgetExhausted;
+- (void)requestedUpdateBudgetExhausted CLK_DEPRECATED_WATCHOS(2.0, 4.0, "Use WKRefreshBackgroundTask instead");
 
 
 #pragma mark - Descriptions and Sample Templates
@@ -89,7 +89,7 @@
 
 /// Deprecated.
 @optional
-- (void)getPlaceholderTemplateForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTemplate * __nullable complicationTemplate))handler;
+- (void)getPlaceholderTemplateForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTemplate * __nullable complicationTemplate))handler CLK_DEPRECATED_WATCHOS(2.0, 3.0, "Use getLocalizableSampleTemplateForComplication:withHandler: instead");
 
 @end
 

```