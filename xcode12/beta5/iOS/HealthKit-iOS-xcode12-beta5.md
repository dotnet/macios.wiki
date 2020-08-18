#HealthKit.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKActivitySummary.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKActivitySummary.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKActivitySummary.h	2020-07-31 13:12:17.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKActivitySummary.h	2020-08-13 13:11:20.000000000 -0400
@@ -25,13 +25,15 @@
  */
 - (NSDateComponents *)dateComponentsForCalendar:(NSCalendar *)calendar;
 
+
 /**
-  @property      activeEnergyBurned
-  @abstract      The amount of active energy that the user burned.
-  @discussion    This quantity is compatible with energy units.
-  */
+  @property      activeEnergyBurned
+  @abstract      The amount of active energy that the user burned.
+  @discussion    This quantity is compatible with energy units.
+  */
 @property (nonatomic, strong) HKQuantity *activeEnergyBurned;
 
+
 /**
   @property      appleExerciseTime
   @abstract      The amount of exercise time that the user performed.
@@ -49,12 +51,13 @@
 @property (nonatomic, strong) HKQuantity *appleStandHours;
 
 /**
-  @property      activeEnergyBurnedGoal
-  @abstract      The user's active energy goal for the day.
-  @discussion    This quantity is compatible with energy units.
-  */
+  @property      activeEnergyBurnedGoal
+  @abstract      The user's active energy goal for the day.
+  @discussion    This quantity is compatible with energy units.
+  */
 @property (nonatomic, strong) HKQuantity *activeEnergyBurnedGoal;
 
+
 /**
   @property      appleExerciseTimeGoal
   @abstract      The user's exercise time goal for the day.
@@ -63,10 +66,10 @@
 @property (nonatomic, strong) HKQuantity *appleExerciseTimeGoal;
 
 /**
-  @property      appleStandHoursGoal
-  @abstract      The user's active stand hours goal for the day.
-  @discussion    This quantity is compatible with the count unit.
-  */
+  @property      appleStandHoursGoal
+  @abstract      The user's active stand hours goal for the day.
+  @discussion    This quantity is compatible with the count unit.
+  */
 @property (nonatomic, strong) HKQuantity *appleStandHoursGoal;
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKCharacteristicObjects.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKCharacteristicObjects.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKCharacteristicObjects.h	2020-07-31 13:12:17.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKCharacteristicObjects.h	2020-08-13 13:11:21.000000000 -0400
@@ -52,3 +52,4 @@
 @property (readonly) HKWheelchairUse wheelchairUse;
 
 @end
+
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2020-07-31 13:10:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2020-08-13 07:53:19.000000000 -0400
@@ -285,4 +285,5 @@
     HKCategoryValuePresenceNotPresent,
 } API_AVAILABLE(ios(13.6), watchos(7.0));
 
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h	2020-07-31 11:54:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h	2020-08-13 07:54:35.000000000 -0400
@@ -240,6 +240,7 @@
  */
 - (nullable HKWheelchairUseObject *)wheelchairUseWithError:(NSError **)error API_AVAILABLE(ios(10.0), watchos(3.0));
 
+
 @end
 
 @interface HKHealthStore (HKWorkout)

```