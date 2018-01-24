#HealthKit.framework

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSeriesBuilder.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSeriesBuilder.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSeriesBuilder.h	2017-08-25 23:46:37.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSeriesBuilder.h	2018-01-13 04:18:52.000000000 -0500
@@ -15,7 +15,7 @@
                 Concrete subclasses generate the actual HKSeriesSample objects.
  */
 HK_EXTERN
-@interface HKSeriesBuilder : NSObject <NSSecureCoding>
+@interface HKSeriesBuilder : NSObject
 
 /*!
  @method        discard

```