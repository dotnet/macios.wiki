#HealthKit.framework

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSeriesBuilder.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSeriesBuilder.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSeriesBuilder.h	2017-08-19 00:34:11.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSeriesBuilder.h	2018-01-13 04:33:33.000000000 -0500
@@ -15,7 +15,7 @@
                 Concrete subclasses generate the actual HKSeriesSample objects.
  */
 HK_EXTERN
-@interface HKSeriesBuilder : NSObject <NSSecureCoding>
+@interface HKSeriesBuilder : NSObject
 
 /*!
  @method        discard

```