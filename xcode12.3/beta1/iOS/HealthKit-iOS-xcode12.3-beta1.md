#HealthKit.framework
https://github.com/xamarin/xamarin-macios/pull/10225

``` diff
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2020-10-13 08:45:22.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2020-11-10 17:06:57.000000000 -0500
@@ -252,6 +252,19 @@
     HKCategoryValueEnvironmentalAudioExposureEventMomentaryLimit = 1,
 } API_AVAILABLE(ios(14.0), watchos(7.0));
 
+/*!
+ @enum          HKCategoryValueContraceptive
+ @abstract      Set of values to indicate the type of contraceptive.
+ */
+typedef NS_ENUM(NSInteger, HKCategoryValueContraceptive) {
+    HKCategoryValueContraceptiveUnspecified = 1,
+    HKCategoryValueContraceptiveImplant,
+    HKCategoryValueContraceptiveInjection,
+    HKCategoryValueContraceptiveIntrauterineDevice,
+    HKCategoryValueContraceptiveIntravaginalRing,
+    HKCategoryValueContraceptiveOral,
+    HKCategoryValueContraceptivePatch,
+} API_AVAILABLE(ios(14.3), watchos(7.2));
 
 /*!
  @enum          HKCategoryValueSeverity
@@ -295,6 +308,16 @@
 } API_AVAILABLE(ios(14.2), watchos(7.1));
 
 /*!
+ @enum          HKCategoryValueLowCardioFitnessEvent
+ @abstract      Specifies the type of cardio fitness event.
+
+ @constant      HKCategoryValueLowCardioFitnessEventLowFitness       This constant defines an event where a VO2Max measurement was recorded that falls into the "Low" fitness classification
+  */
+typedef NS_ENUM(NSInteger, HKCategoryValueLowCardioFitnessEvent) {
+    HKCategoryValueLowCardioFitnessEventLowFitness = 1,
+} API_AVAILABLE(ios(14.3), watchos(7.2));
+
+/*!
  @enum          HKActivityMoveMode
  @abstract      This enumerated type is used to represent the activity mode for the user's move ring.
  @constant      HKActivityMoveModeActiveEnergy     User's move ring is updated from Active Energy Burned
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKElectrocardiogram.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKElectrocardiogram.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKElectrocardiogram.h	2020-09-30 21:19:14.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKElectrocardiogram.h	2020-11-10 16:55:31.000000000 -0500
@@ -29,7 +29,7 @@
 @constant      HKElectrocardiogramClassificationSinusRhythm                 The sample exhibits no signs  of atrial fibrillation.
 @constant      HKElectrocardiogramClassificationAtrialFibrillation          The sample exhibits signs of atrial fibrillation.
 @constant      HKElectrocardiogramClassificationInconclusiveLowHeartRate    The sample classifier could not check for atrial fibrillation due to a heart rate under 50 BPM.
-@constant      HKElectrocardiogramClassificationInconclusiveHighHeartRate   The sample classifier could not check for atrial fibrillation due to a heart rate over 120 BPM.
+@constant      HKElectrocardiogramClassificationInconclusiveHighHeartRate   The sample classifier could not check for atrial fibrillation due to a high heart rate.
 @constant      HKElectrocardiogramClassificationInconclusivePoorReading     The sample classifier did not attempt a classification due to not meeting the signal requirements.
 @constant      HKElectrocardiogramClassificationInconclusiveOther           The sample classifier could not determine a classification.
 @constant      HKElectrocardiogramClassificationUnrecognized                The classification created for this sample is unrecognized on this device.
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h	2020-10-13 06:51:10.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h	2020-11-10 16:53:34.000000000 -0500
@@ -506,7 +506,7 @@
  @constant      HKMetadataKeyAudioExposureLevel
  @abstract      Represents the audio level associated with an audio event.
  @discussion    The expected value is an HKQuantity whose value is the audio level
-                associated with the event measured in dbASPL units.
+                associated with the event measured in dBASPL units.
  */
 HK_EXTERN NSString * const HKMetadataKeyAudioExposureLevel API_AVAILABLE(ios(13.0), watchos(6.0));
 
@@ -573,4 +573,36 @@
  */
 HK_EXTERN NSString * const HKMetadataKeyAppleDeviceCalibrated API_AVAILABLE(ios(14.0), watchos(7.0));
 
+/*!
+@constant      HKMetadataKeyVO2MaxValue
+@abstract      Represents a VO2Max value that can be associated with, for example, Cardio Fitness Events
+@discussion    This key should be used to store an HKQuantity with a unit of `ml/kg·min`
+*/
+HK_EXTERN NSString * const HKMetadataKeyVO2MaxValue API_AVAILABLE(ios(14.3), watchos(7.2));
+
+/*!
+@constant      HKMetadataKeyLowCardioFitnessEventThreshold
+@abstract      Can be used to store a snapshot of the threshold used to classify VO2Max values as "low"
+@discussion    This key should be used to store an HKQuantity, with a unit of `ml/kg·min`, representing the low fitness threshold.
+*/
+HK_EXTERN NSString * const HKMetadataKeyLowCardioFitnessEventThreshold API_AVAILABLE(ios(14.3), watchos(7.2));
+
+/*!
+ @enum          HKAppleSixMinuteWalkTestDistanceEstimateType
+ @abstract      Specificies which alternate estimation algorithm was used when producing this six minute walk test distance sample.
+ @constant      HKAppleSixMinuteWalkTestDistanceEstimateTypeLowLatency   Indicates that this sample was produced using a smaller window of
+                                                                         data. These lower latency estimates can be useful in scenarios where
+                                                                         a user may have recently had a mobility impacting event.
+ */
+typedef NS_ENUM(NSInteger, HKAppleSixMinuteWalkTestDistanceEstimateType) {
+    HKAppleSixMinuteWalkTestDistanceEstimateTypeLowLatency = 1,
+} API_AVAILABLE(ios(14.3), watchos(7.2));
+
+/*!
+ @constant      HKMetadataKeyAppleSixMinuteWalkTestDistanceEstimateType
+ @abstract      Specifies that an alternate estimation algorithm was used when producing this six minute walk test distance sample.
+ @discussion    The expected value type is an NSNumber containing a HKAppleSixMinuteWalkTestDistanceEstimateType value. This key is read-only.
+ */
+HK_EXTERN NSString * const HKMetadataKeyAppleSixMinuteWalkTestDistanceEstimateType API_AVAILABLE(ios(14.3), watchos(7.2));
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h	2020-09-30 21:19:13.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h	2020-11-10 16:55:30.000000000 -0500
@@ -23,6 +23,13 @@
 @property (readonly, strong) NSDate *startDate;
 @property (readonly, strong) NSDate *endDate;
 
+/*!
+ @property      hasUndeterminedDuration
+ @abstract      Indicates whether a sample has an undetermined duration.
+ @discussion    Computed based on the endDate of a sample.
+ */
+@property (readonly) BOOL hasUndeterminedDuration API_AVAILABLE(ios(14.0), watchos(7.0));
+
 
 @end
 
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKTypeIdentifiers.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKTypeIdentifiers.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKTypeIdentifiers.h	2020-10-19 16:38:55.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKTypeIdentifiers.h	2020-11-10 16:53:33.000000000 -0500
@@ -141,9 +141,13 @@
 HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierAudioExposureEvent                                                         // HKCategoryValueAudioExposureEvent
     API_DEPRECATED_WITH_REPLACEMENT("HKCategoryTypeIdentifierEnvironmentalAudioExposureEvent", ios(13.0, 14.0), watchos(6.0, 7.0));
 HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierToothbrushingEvent API_AVAILABLE(ios(13.0), watchos(6.0));                 // HKCategoryValue
+HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierPregnancy API_AVAILABLE(ios(14.3), watchos(7.2));                          // HKCategoryValue
+HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierLactation API_AVAILABLE(ios(14.3), watchos(7.2));                          // HKCategoryValue
+HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierContraceptive API_AVAILABLE(ios(14.3), watchos(7.2));                      // HKCategoryValueContraceptive
 HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierEnvironmentalAudioExposureEvent API_AVAILABLE(ios(14.0), watchos(7.0));    // HKCategoryValueEnvironmentalAudioExposureEvent
 HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierHeadphoneAudioExposureEvent API_AVAILABLE(ios(14.2), watchos(7.1));        // HKCategoryValueHeadphoneAudioExposureEvent
 HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierHandwashingEvent API_AVAILABLE(ios(14.0), watchos(7.0));                   // HKCategoryValue
+HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierLowCardioFitnessEvent API_AVAILABLE(ios(14.3), watchos(7.2));
 
 // Symptoms
 HK_EXTERN HKCategoryTypeIdentifier const HKCategoryTypeIdentifierAbdominalCramps API_AVAILABLE(ios(13.6), watchos(7.0));                    // HKCategoryValueSeverity

```