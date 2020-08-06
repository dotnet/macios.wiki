#CoreMotion.framework
https://github.com/xamarin/xamarin-macios/pull/9316

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h	2020-07-30 08:14:00.000000000 -0400
@@ -0,0 +1,43 @@
+/*
+ *  CMRecordedAccelerometerData.h
+ *  CoreMotion
+ *
+ *  Copyright (c) 2020 Apple Inc. All rights reserved.
+ *
+ */
+
+#import <CoreMotion/CMAccelerometer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ * CMRecordedAccelerometerData
+ *
+ * Discussion:
+ *   CMRecordedAccelerometerData contains data for each accelerometer sample.
+ */
+COREMOTION_EXPORT API_AVAILABLE(ios(9.0), watchos(2.0)) API_UNAVAILABLE(macos)
+@interface CMRecordedAccelerometerData : CMAccelerometerData
+
+/*
+ * identifier
+ *
+ * Discussion:
+ *   Unique identifier that identifies the batch for which the accelerometer sample
+ *   was recorded in. This identifier will be monotonically increased
+ *   for each new sensor batch recorded and can be used as an anchor for future queries.
+ */
+@property (readonly) uint64_t identifier;
+
+/*
+ * startDate
+ *
+ * Discussion:
+ *   Time at which the acceleration measurement was observed.
+ *
+ */
+@property (readonly) NSDate *startDate;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRotationRateData.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRotationRateData.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRotationRateData.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRotationRateData.h	2020-07-30 08:14:00.000000000 -0400
@@ -0,0 +1,58 @@
+/*
+ *  CMRotationRateData.h
+ *  CoreMotion
+ *
+ *  Copyright (c) 2020 Apple Inc. All rights reserved.
+ *
+ */
+
+#import <CoreMotion/CMGyro.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ *  CMRotationRateData
+ *
+ *  Discussion:
+ *    Contains a single rotation rate measurement.
+ *
+ */
+COREMOTION_EXPORT API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos)
+@interface CMRotationRateData : CMLogItem
+{
+@private
+	id _internal;
+}
+
+/*
+ *  rotationRate
+ *
+ *  Discussion:
+ *    The rotation rate as measured by the gyro.
+ *
+ */
+@property (readonly, nonatomic) CMRotationRate rotationRate;
+
+@end
+
+/*
+ * CMRecordedRotationRateData
+ *
+ * Discussion:
+ *   CMRecordedRotationRateData contains data for each rotation rate sample.
+ */
+COREMOTION_EXPORT API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos)
+@interface CMRecordedRotationRateData : CMRotationRateData
+
+/*
+ * startDate
+ *
+ * Discussion:
+ *   Time at which the rotation rate was observed.
+ *
+ */
+@property (readonly) NSDate *startDate;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h	2020-07-17 06:22:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h	2020-07-30 08:14:01.000000000 -0400
@@ -7,43 +7,13 @@
  */
 
 #import <Foundation/Foundation.h>
-#import <CoreMotion/CMAccelerometer.h>
+#import <CoreMotion/CMRecordedAccelerometerData.h>
 #import <CoreMotion/CMAvailability.h>
 #import <CoreMotion/CMAuthorization.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*
- * CMRecordedAccelerometerData
- *
- * Discussion:
- *   CMRecordedAccelerometerData contains data for each accelerometer sample.
- */
-COREMOTION_EXPORT API_AVAILABLE(ios(9.0), watchos(2.0)) API_UNAVAILABLE(macos)
-@interface CMRecordedAccelerometerData : CMAccelerometerData
-
-/*
- * identifier
- *
- * Discussion:
- *   Unique identifier that identifies the batch for which the accelerometer sample
- *   was recorded in. This identifier will be monotonically increased
- *   for each new sensor batch recorded and can be used as an anchor for future queries.
- */
-@property (readonly) uint64_t identifier;
-
-/*
- * startDate
- *
- * Discussion:
- *   Wall time for when this sensor sample is recorded.
- *
- */
-@property (readonly) NSDate *startDate;
-
-@end
-
-/*
  * CMSensorDataList
  *
  * Discussion:
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2020-07-17 02:24:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2020-07-30 04:40:41.000000000 -0400
@@ -29,6 +29,7 @@
 #import <CoreMotion/CMHeadphoneMotionManagerDelegate.h>
 #import <CoreMotion/CMMovementDisorderManager.h>
 #import <CoreMotion/CMPedometer.h>
+#import <CoreMotion/CMRotationRateData.h>
 #import <CoreMotion/CMStepCounter.h>
 #import <CoreMotion/CMSensorRecorder.h>
 

```