#ClockKit.framework
https://github.com/xamarin/xamarin-macios/pull/4393

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2018-06-14 05:00:14.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2018-06-29 12:41:28.000000000 -0400
@@ -152,6 +152,7 @@
     CLKRelativeDateStyleNatural,
     CLKRelativeDateStyleOffset,
     CLKRelativeDateStyleTimer,
+    CLKRelativeDateStyleNaturalAbbreviated
 };
 
 @interface CLKRelativeDateTextProvider : CLKTextProvider

```