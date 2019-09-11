#ClockKit.framework
https://github.com/xamarin/xamarin-macios/pull/6972

``` diff
diff -ruN /tmp/11687-13727/ClockKit.framework/Headers/CLKComplicationDataSource.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h
--- /tmp/11687-13727/ClockKit.framework/Headers/CLKComplicationDataSource.h	2019-09-10 16:34:25.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2019-09-05 18:38:44.000000000 -0400
@@ -38,6 +38,11 @@
 @optional
 - (void)getTimelineAnimationBehaviorForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTimelineAnimationBehavior behavior))handler;
 
+/// Provide the entry that should currently be displayed during always on time.
+/// If you pass back nil, we will continue to show the current timeline entry if it exists.
+@optional
+- (void)getAlwaysOnTemplateForComplication:(CLKComplication *)complication
+    withHandler:(void(^)(CLKComplicationTemplate * __nullable))handler;
 
 #pragma mark Timeline Population
 

```