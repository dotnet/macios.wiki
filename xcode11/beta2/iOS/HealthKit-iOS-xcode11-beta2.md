#HealthKit.framework
https://github.com/xamarin/xamarin-macios/pull/6647

``` diff
diff -ruN /tmp/59035-583/HealthKit.framework/Headers/HKActivitySummary.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKActivitySummary.h
--- /tmp/59035-583/HealthKit.framework/Headers/HKActivitySummary.h	2019-06-17 14:06:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKActivitySummary.h	2019-06-14 04:56:55.000000000 -0400
@@ -35,7 +35,7 @@
 /**
   @property      appleExerciseTime
   @abstract      The amount of exercise time that the user performed.
-  @discussion    This quantity is compatible with time units. The measurement criteria of 
+  @discussion    This quantity is compatible with time units. The measurement criteria of
                  exercise time is defined by Apple.
   */
 @property (nonatomic, strong) HKQuantity *appleExerciseTime;
diff -ruN /tmp/59035-583/HealthKit.framework/Headers/HKDefines.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h
--- /tmp/59035-583/HealthKit.framework/Headers/HKDefines.h	2019-06-17 14:06:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2019-06-14 04:56:56.000000000 -0400
@@ -19,7 +19,7 @@
 
 /*!
  @enum      HKErrorCode
- 
+
  @constant  HKNoError                           No error.
  @constant  HKErrorHealthDataUnavailable        HealthKit is not available on this device.
  @constant  HKErrorHealthDataRestricted         HealthKit is restricted on this device.
@@ -62,8 +62,8 @@
  @enum      HKAuthorizationStatus
  @abstract  This enumerated type is used to indicate the currently granted authorization status for a specific
             HKObjectType.
- 
- @constant  HKAuthorizationStatusNotDetermined      The user has not yet made a choice regarding whether this 
+
+ @constant  HKAuthorizationStatusNotDetermined      The user has not yet made a choice regarding whether this
                                                     application may save objects of the specified type.
  @constant  HKAuthorizationStatusSharingDenied      This application is not allowed to save objects of the specified type.
  @constant  HKAuthorizationStatusSharingAuthorized  This application is authorized to save objects of the specified type.
@@ -77,7 +77,7 @@
 /*!
  @enum      HKAuthorizationRequestStatus
  @abstract  This enumerated type is used to indicate whether it is necessary to request authorization from the user.
- 
+
  @constant  HKAuthorizationRequestStatusUnknown         The authorization request status could not be determined because
                                                         an error occurred.
  @constant  HKAuthorizationRequestStatusShouldRequest   The application should request authorization from the user.
@@ -119,8 +119,8 @@
 /*!
  @enum          HKCategoryValueSleepAnalysis
  @abstract      Set of values that may be used for HKCategorySamples with the HKCategoryTypeIdentifierSleepAnalysis type.
- @discussion    To represent the user being both in bed and asleep, use two or more samples with overlapping times. By comparing the 
-                start and end times of these samples, it is possible to calculate a number of secondary statistics: 
+ @discussion    To represent the user being both in bed and asleep, use two or more samples with overlapping times. By comparing the
+                start and end times of these samples, it is possible to calculate a number of secondary statistics:
                 1) The amount of time it took for the user to fall asleep
                 2) The percentage of time in bed that the user actually spent sleeping,
                 3) The number of times the user woke while in bed
@@ -136,7 +136,7 @@
 /*!
  @enum          HKCategoryValueAppleStandHour
  @abstract      Set of values that may be used for HKCategorySamples with the HKCategoryTypeIdentifierAppleStandHour type.
- 
+
  @constant      HKCategoryValueAppleStandHourStood  The user stood up and moved a little for at least one minute during
                                                     the sample.
  @constant      HKCategoryValueAppleStandHourIdle   The user did not stand up and move a little for at least one
@@ -173,7 +173,7 @@
 /*!
  @enum          HKWheelchairUse
  @abstract      This enumerated type is used to represent whether the user uses a wheelchair.
- 
+
  @constant      HKWheelchairUseNo      The user does not use a wheelchair.
  @constant      HKWheelchairUseYes     The user does use a wheelchair.
  */
@@ -199,7 +199,7 @@
 /*!
  @enum          HKCategoryValueOvulationTestResult
  @abstract      Set of values that may be used for HKCategorySamples with the HKCategoryValueOvulationTestResult type.
- @discussion    This category value tracks the result of a home ovulation test that use surges in luteinizing hormone 
+ @discussion    This category value tracks the result of a home ovulation test that use surges in luteinizing hormone
                 levels to indicate fertility.
  */
 typedef NS_ENUM(NSInteger, HKCategoryValueOvulationTestResult) {
diff -ruN /tmp/59035-583/HealthKit.framework/Headers/HKObjectType.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKObjectType.h
--- /tmp/59035-583/HealthKit.framework/Headers/HKObjectType.h	2019-06-17 14:06:59.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKObjectType.h	2019-06-13 23:52:04.000000000 -0400
@@ -66,19 +66,33 @@
 @interface HKSampleType : HKObjectType
 
 /*!
- @property      isDurationRestricted
+ @property      isMaximumDurationRestricted
  @abstract      Returns YES if the start and end date for samples of this type are restricted by a maximum duration.
  */
-@property (nonatomic, readonly) BOOL isDurationRestricted;
+@property (nonatomic, readonly) BOOL isMaximumDurationRestricted;
 
 /*!
  @property      maximumAllowedDuration
  @abstract      When the duration is restricted for samples of this type, returns the maximum duration allowed,
                 calculated as the difference between end and start dates.
- @discussion    Throws an exception if the duration is not restricted for samples of this type.
+ @discussion    Throws an exception if there is no maximum restriction on duration for samples of this type.
  */
 @property (nonatomic, readonly) NSTimeInterval maximumAllowedDuration;
 
+/*!
+ @property      isMinimumDurationRestricted
+ @abstract      Returns YES if the start and end date for samples of this type are restricted by a minimum duration.
+ */
+@property (nonatomic, readonly) BOOL isMinimumDurationRestricted;
+
+/*!
+ @property      minimumAllowedDuration
+ @abstract      When the duration is restricted for samples of this type, returns the minimum duration allowed,
+                calculated as the difference between end and start dates.
+ @discussion    Throws an exception if there is no minimum restriction on duration for samples of this type.
+ */
+@property (nonatomic, readonly) NSTimeInterval minimumAllowedDuration;
+
 @end
 
 /*!

```