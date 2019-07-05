# ClockKit.framework
https://github.com/xamarin/xamarin-macios/pull/6508

``` diff
diff -ruN /tmp/3537-13420/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /tmp/3537-13420/ClockKit.framework/Headers/CLKTextProvider.h	2019-07-02 15:25:20.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2019-06-28 06:37:48.000000000 -0400
@@ -20,6 +20,8 @@
 
 @property (nonatomic, retain) UIColor *tintColor;
 
+@property (nonatomic, copy, nullable) NSString *accessibilityLabel;
+
 @end
 
 
@@ -37,8 +39,6 @@
 @property (nonatomic, copy) NSString *text;
 @property (nonatomic, copy, nullable) NSString *shortText;
 
-@property (nonatomic, copy, nullable) NSString *accessibilityLabel;
-
 @end
 
 
@@ -154,9 +154,9 @@
     CLKRelativeDateStyleNatural,
     CLKRelativeDateStyleOffset,
     CLKRelativeDateStyleTimer,
-    CLKRelativeDateStyleNaturalAbbreviated,
-    CLKRelativeDateStyleOffsetShort,
-    CLKRelativeDateStyleNaturalFull,
+    CLKRelativeDateStyleNaturalAbbreviated API_AVAILABLE(watchos(5.0)),
+    CLKRelativeDateStyleOffsetShort API_AVAILABLE(watchos(6.0)),
+    CLKRelativeDateStyleNaturalFull API_AVAILABLE(watchos(6.0)),
 };
 
 @interface CLKRelativeDateTextProvider : CLKTextProvider

```