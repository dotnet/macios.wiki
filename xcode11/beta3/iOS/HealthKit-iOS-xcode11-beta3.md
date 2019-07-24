#HealthKit.framework
https://github.com/xamarin/xamarin-macios/pull/6647

``` diff
diff -ruN /tmp/92554-22398/HealthKit.framework/Headers/HKDefines.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h
--- /tmp/92554-22398/HealthKit.framework/Headers/HKDefines.h	2019-07-02 15:15:50.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2019-06-28 06:32:34.000000000 -0400
@@ -199,13 +199,15 @@
 /*!
  @enum          HKCategoryValueOvulationTestResult
  @abstract      Set of values that may be used for HKCategorySamples with the HKCategoryValueOvulationTestResult type.
- @discussion    This category value tracks the result of a home ovulation test that use surges in luteinizing hormone
-                levels to indicate fertility.
+ @discussion    This category value tracks the result of a home ovulation test that use surges in hormone levels to
+                indicate fertility.
  */
 typedef NS_ENUM(NSInteger, HKCategoryValueOvulationTestResult) {
     HKCategoryValueOvulationTestResultNegative = 1,
-    HKCategoryValueOvulationTestResultPositive,
-    HKCategoryValueOvulationTestResultIndeterminate,
+    HKCategoryValueOvulationTestResultLuteinizingHormoneSurge API_AVAILABLE(ios(13.0), watchos(6.0)) = 2,
+    HKCategoryValueOvulationTestResultPositive API_DEPRECATED_WITH_REPLACEMENT("HKCategoryValueOvulationTestResultLuteinizingHormoneSurge", ios(9.0, 13.0), watchos(2.0, 6.0)) = HKCategoryValueOvulationTestResultLuteinizingHormoneSurge,
+    HKCategoryValueOvulationTestResultIndeterminate = 3,
+    HKCategoryValueOvulationTestResultEstrogenSurge API_AVAILABLE(ios(13.0), watchos(6.0)) = 4,
 } API_AVAILABLE(ios(9.0), watchos(2.0));
 
 /*!

```