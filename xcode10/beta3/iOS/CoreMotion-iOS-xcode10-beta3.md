#CoreMotion.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMovementDisorderManager.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMovementDisorderManager.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMovementDisorderManager.h	2018-06-14 08:49:27.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMovementDisorderManager.h	2018-06-29 10:31:15.000000000 -0400
@@ -14,7 +14,7 @@
 /*!
  * @class CMDyskineticSymptomResult
  * @discussion A CMDyskineticSymptomResult object describes the presence and prevalence of dyskinetic symptoms (specifically, choreiform movements) during a one minute result period when subjects wear the Apple Watch on their most affected arm.
- * percentOffWrist + percentUnlikely + percentLikely = 1.0
+ * percentUnlikely + percentLikely = 1.0
  * Please note dyskinetic symptom measurements are designed for subjects with known presence of chorea in the arm and should not be displayed to users who do not report episodes of dyskinetic symptoms.
  */
 API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos)
@@ -31,11 +31,6 @@
 @property (copy, nonatomic, readonly) NSDate *endDate;
 
 /*!
- * @brief The percentage of time the device was not on the user's wrist for the result.
- */
-@property (nonatomic, readonly) float percentOffWrist;
-
-/*!
  * @brief The percentage of time dyskinetic symptoms were unlikely for the result.
  */
 @property (nonatomic, readonly) float percentUnlikely;
@@ -50,7 +45,7 @@
 /*!
  * @class CMTremorResult
  * @discussion A CMTremorResult object describes the presence and prevalence of tremor symptoms (specifically, resting tremor) during a one minute result period when subjects wear the Apple Watch on their most affected arm.
- * percentOffWrist + percentUnknown + percentNoTremor + percentTremorSlight + percentTremorMild + percentTremorModerate + percentTremorStrong = 1.0
+ * percentUnknown + percentNoTremor + percentTremorSlight + percentTremorMild + percentTremorModerate + percentTremorStrong = 1.0
  */
 API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos)
 @interface CMTremorResult : NSObject <NSCopying, NSSecureCoding>
@@ -66,11 +61,6 @@
 @property (copy, nonatomic, readonly) NSDate *endDate;
 
 /*!
- * @brief The percentage of time the device was not on the user's wrist for the result.
- */
-@property (nonatomic, readonly) float percentOffWrist;
-
-/*!
  * @discussion The percentage of time tremor was unknown for the result.
  * Unknown periods include times when:
  *   1. the subject is moving and therefore a resting tremor cannot be assessed, and
@@ -166,6 +156,13 @@
  */
 - (void)queryTremorFromDate:(NSDate *)fromDate toDate:(NSDate *)toDate withHandler:(CMTremorResultHandler)handler;
 
+/*!
+ * @method lastProcessedDate
+ * @discussion The last time that data has been processed; queries for periods before this point will return their final results. Data after this point may become available later if monitoring is continuing.
+ * @warning Returns nil if no data has been processed or monitoring was not enabled.
+ */
+- (NSDate *)lastProcessedDate;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2018-06-14 08:49:27.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2018-06-29 10:30:39.000000000 -0400
@@ -25,6 +25,7 @@
 #import <CoreMotion/CMMotionActivity.h>
 #import <CoreMotion/CMMotionActivityManager.h>
 #import <CoreMotion/CMMotionManager.h>
+#import <CoreMotion/CMMovementDisorderManager.h>
 #import <CoreMotion/CMPedometer.h>
 #import <CoreMotion/CMStepCounter.h>
 #import <CoreMotion/CMSensorRecorder.h>

```