# ClockKit.framework
https://github.com/xamarin/xamarin-macios/pull/6405

``` diff
diff -ruN /tmp/69492-3935/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /tmp/69492-3935/ClockKit.framework/Headers/CLKTextProvider.h	2019-06-17 14:08:10.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2019-06-14 02:39:26.000000000 -0400
@@ -156,6 +156,7 @@
     CLKRelativeDateStyleTimer,
     CLKRelativeDateStyleNaturalAbbreviated,
     CLKRelativeDateStyleOffsetShort,
+    CLKRelativeDateStyleNaturalFull,
 };
 
 @interface CLKRelativeDateTextProvider : CLKTextProvider

```