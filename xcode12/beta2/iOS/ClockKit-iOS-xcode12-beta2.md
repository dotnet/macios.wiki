#ClockKit.framework
https://github.com/xamarin/xamarin-macios/pull/9010

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h	2020-06-18 10:43:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h	2020-07-01 15:13:47.000000000 -0400
@@ -22,14 +22,14 @@
 
 @property (nonatomic, readonly, nullable) NSArray<CLKComplication *> *activeComplications;
 
-@property (nonatomic, readonly) NSDate *earliestTimeTravelDate;
-@property (nonatomic, readonly) NSDate *latestTimeTravelDate;
-
 - (void)reloadTimelineForComplication:(CLKComplication *)complication;
 - (void)extendTimelineForComplication:(CLKComplication *)complication;
 
 - (void)reloadComplicationDescriptors API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
 
+@property (nonatomic, readonly) NSDate *earliestTimeTravelDate API_DEPRECATED("Time Travel is no longer supported.", watchos(2.0, 7.0));
+@property (nonatomic, readonly) NSDate *latestTimeTravelDate API_DEPRECATED("Time Travel is no longer supported.", watchos(2.0, 7.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2020-06-18 10:55:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2020-07-06 00:32:38.000000000 -0400
@@ -600,7 +600,7 @@
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                   leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
                  trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
-                    outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+                    outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:leadingTextProvider:trailingTextProvider:outerTextProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                         outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
@@ -626,7 +626,7 @@
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                   leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
                  trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
-                        imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+                        imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:leadingTextProvider:trailingTextProvider:imageProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                             imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
@@ -706,7 +706,7 @@
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                   leadingTextProvider:(CLKTextProvider *)leadingTextProvider
                  trailingTextProvider:(CLKTextProvider *)trailingTextProvider
-                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:leadingTextProvider:trailingTextProvider:centerTextProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                       leadingTextProvider:(CLKTextProvider *)leadingTextProvider
@@ -724,7 +724,7 @@
 
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                    bottomTextProvider:(CLKTextProvider *)bottomTextProvider
-                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:bottomTextProvider:centerTextProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                        bottomTextProvider:(CLKTextProvider *)bottomTextProvider
@@ -741,7 +741,7 @@
 
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                   bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
-                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:bottomImageProvider:centerTextProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                       bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
@@ -756,7 +756,7 @@
 @property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
 
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
-                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:centerTextProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                        centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
@@ -954,7 +954,7 @@
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                   leadingTextProvider:(CLKTextProvider *)leadingTextProvider
                  trailingTextProvider:(CLKTextProvider *)trailingTextProvider
-                   centerTextProvider:(CLKTextProvider *)centerTextProvider;
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_NAME(init(gaugeProvider:leadingTextProvider:trailingTextProvider:centerTextProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                       leadingTextProvider:(CLKTextProvider *)leadingTextProvider
@@ -972,7 +972,7 @@
 
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                    bottomTextProvider:(CLKTextProvider *)bottomTextProvider
-                   centerTextProvider:(CLKTextProvider *)centerTextProvider;
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_NAME(init(gaugeProvider:bottomTextProvider:centerTextProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                        bottomTextProvider:(CLKTextProvider *)bottomTextProvider
@@ -989,7 +989,7 @@
 
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                   bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
-                   centerTextProvider:(CLKTextProvider *)centerTextProvider;
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_NAME(init(gaugeProvider:bottomImageProvider:centerTextProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                       bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
@@ -1004,7 +1004,7 @@
 @property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
 
 - (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
-                   centerTextProvider:(CLKTextProvider *)centerTextProvider;
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_NAME(init(gaugeProvider:centerTextProvider:));
 
 + (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
                        centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_UNAVAILABLE("Use initializer");

```