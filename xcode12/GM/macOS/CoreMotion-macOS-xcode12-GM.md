#CoreMotion.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h	2020-08-13 13:16:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h	2020-08-10 13:39:31.000000000 -0400
@@ -16,20 +16,6 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*
- *  CMDeviceMotionSensorLocation
- *
- *  Discussion:
- *    CMDeviceMotionSensorLocation indicates the location of
- *    the sensors used to compute the device motion data.
- *
- */
-typedef NS_ENUM(NSInteger, CMDeviceMotionSensorLocation) {
-	CMDeviceMotionSensorLocationDefault,
-	CMDeviceMotionSensorLocationHeadphoneLeft,
-	CMDeviceMotionSensorLocationHeadphoneRight
-} NS_SWIFT_NAME(CMDeviceMotion.SensorLocation);
-
-/*
  *  CMMagneticFieldCalibrationAccuracy
  *
  *  Discussion:
@@ -138,15 +124,6 @@
  */
 @property(readonly, nonatomic) double heading COREMOTION_EXPORT API_AVAILABLE(ios(11.0));
 
-/*
- *  sensorLocation
- *
- *  Discussion:
- *    Returns the location of the sensors used to compute the device motion data.
- *
- */
-@property(readonly, nonatomic) CMDeviceMotionSensorLocation sensorLocation COREMOTION_EXPORT API_AVAILABLE(ios(14.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h	2020-08-13 09:32:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h	2020-06-06 00:05:42.000000000 -0400
@@ -24,7 +24,5 @@
 	CMErrorInvalidAction,
 	CMErrorNotAvailable,
 	CMErrorNotEntitled,
-	CMErrorNotAuthorized,
-	CMErrorNilData,
-	CMErrorSize
+	CMErrorNotAuthorized
 } CMError;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h	2020-08-13 13:16:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,104 +0,0 @@
-/*
- *  CMHeadphoneMotionManager.h
- *  CoreMotion
- *
- *  Copyright (c) 2020 Apple Inc. All rights reserved.
- *
- */
-
-#import <Foundation/Foundation.h>
-#import <CoreMotion/CMDeviceMotion.h>
-#import <CoreMotion/CMAvailability.h>
-#import <CoreMotion/CMAuthorization.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/*
- *  CMHeadphoneDeviceMotionHandler
- *
- *  Discussion:
- *    Typedef of block to be invoked when device motion data is available.
- */
-typedef void (^CMHeadphoneDeviceMotionHandler)(CMDeviceMotion * __nullable motion, NSError * __nullable error) NS_SWIFT_NAME(CMHeadphoneMotionManager.DeviceMotionHandler);
-
-@protocol CMHeadphoneMotionManagerDelegate;
-
-/*
- *  CMHeadphoneMotionManager
- *
- *  Discussion:
- *    The CMHeadphoneMotionManager object is your entry point to the headphone motion service.
- */
-COREMOTION_EXPORT API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos)
-@interface CMHeadphoneMotionManager : NSObject
-
-/*
- *  authorizationStatus
- *
- *  Discussion:
- *    Returns the current authorization status for headphone motion.
- */
-+ (CMAuthorizationStatus)authorizationStatus;
-
-/*
- *  delegate
- *
- *  Discussion:
- *    The delegate object to receive motion manager events.
- */
-@property(weak, nonatomic, nullable) id<CMHeadphoneMotionManagerDelegate> delegate;
-
-/*
- *  deviceMotionAvailable
- *
- *  Discussion:
- *    Determines whether device motion is available.
- */
-@property(readonly, nonatomic, getter=isDeviceMotionAvailable) BOOL deviceMotionAvailable;
-
-/*
- *  deviceMotionActive
- *
- *  Discussion:
- *    Determines whether the CMHeadphoneMotionManager is currently providing device
- *    motion updates.
- */
-@property(readonly, nonatomic, getter=isDeviceMotionActive) BOOL deviceMotionActive;
-
-/*
- *  deviceMotion
- *
- *  Discussion:
- *    Returns the latest sample of device motion data, or nil if none is available.
- */
-@property(readonly, nullable) CMDeviceMotion *deviceMotion;
-
-/*
- *  startDeviceMotionUpdates
- *
- *  Discussion:
- *    Starts device motion updates with no handler. To receive the latest device motion data
- *    when desired, examine the deviceMotion property.
- */
-- (void)startDeviceMotionUpdates;
-
-/*
- *  startDeviceMotionUpdatesToQueue:withHandler:
- *
- *  Discussion:
- *    Starts device motion updates, providing data to the given handler through the given queue.
- *
- */
-- (void)startDeviceMotionUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMHeadphoneDeviceMotionHandler)handler;
-
-/*
- *  stopDeviceMotionUpdates
- *
- *  Discussion:
- *    Stops device motion updates.
- */
-- (void)stopDeviceMotionUpdates;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h	2020-08-13 13:16:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,46 +0,0 @@
-/*
- *  CMHeadphoneMotionManagerDelegate.h
- *  CoreMotion
- *
- *  Copyright (c) 2020 Apple Inc. All rights reserved.
- *
- */
-
-#import <Availability.h>
-#import <Foundation/Foundation.h>
-#import <CoreMotion/CMHeadphoneMotionManager.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/*
- *  CMHeadphoneMotionManagerDelegate
- *
- *  Discussion:
- *    Delegate for CMHeadphoneMotionManager.
- */
-COREMOTION_EXPORT API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos)
-@protocol CMHeadphoneMotionManagerDelegate<NSObject>
-
-@optional
-
-/*
- *  headphoneMotionManagerDidConnect:
- *
- *  Discussion:
- *    Invoked when a headphone is connected. Execution of the delegate callback occurs on the operation queue used to
- *    deliver the device motion updates. The main thread is used if the queue was not specified.
- */
-- (void)headphoneMotionManagerDidConnect:(CMHeadphoneMotionManager *)manager;
-
-/*
- *  headphoneMotionManagerDidDisconnect:
- *
- *  Discussion:
- *    Invoked when a headphone is disconnected. Execution of the delegate callback occurs on the operation queue used to
- *    deliver the device motion updates. The main thread is used if the queue was not specified.
- */
-- (void)headphoneMotionManagerDidDisconnect:(CMHeadphoneMotionManager *)manager;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h	2020-08-13 13:16:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,43 +0,0 @@
-/*
- *  CMRecordedAccelerometerData.h
- *  CoreMotion
- *
- *  Copyright (c) 2020 Apple Inc. All rights reserved.
- *
- */
-
-#import <CoreMotion/CMAccelerometer.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/*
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
- *   Time at which the acceleration measurement was observed.
- *
- */
-@property (readonly) NSDate *startDate;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRotationRateData.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRotationRateData.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRotationRateData.h	2020-08-13 13:16:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRotationRateData.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,58 +0,0 @@
-/*
- *  CMRotationRateData.h
- *  CoreMotion
- *
- *  Copyright (c) 2020 Apple Inc. All rights reserved.
- *
- */
-
-#import <CoreMotion/CMGyro.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/*
- *  CMRotationRateData
- *
- *  Discussion:
- *    Contains a single rotation rate measurement.
- *
- */
-COREMOTION_EXPORT API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos)
-@interface CMRotationRateData : CMLogItem
-{
-@private
-	id _internal;
-}
-
-/*
- *  rotationRate
- *
- *  Discussion:
- *    The rotation rate as measured by the gyro.
- *
- */
-@property (readonly, nonatomic) CMRotationRate rotationRate;
-
-@end
-
-/*
- * CMRecordedRotationRateData
- *
- * Discussion:
- *   CMRecordedRotationRateData contains data for each rotation rate sample.
- */
-COREMOTION_EXPORT API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos)
-@interface CMRecordedRotationRateData : CMRotationRateData
-
-/*
- * startDate
- *
- * Discussion:
- *   Time at which the rotation rate was observed.
- *
- */
-@property (readonly) NSDate *startDate;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h	2020-08-13 13:16:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h	2020-08-10 13:39:31.000000000 -0400
@@ -7,13 +7,43 @@
  */
 
 #import <Foundation/Foundation.h>
-#import <CoreMotion/CMRecordedAccelerometerData.h>
+#import <CoreMotion/CMAccelerometer.h>
 #import <CoreMotion/CMAvailability.h>
 #import <CoreMotion/CMAuthorization.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*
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
+ *   Wall time for when this sensor sample is recorded.
+ *
+ */
+@property (readonly) NSDate *startDate;
+
+@end
+
+/*
  * CMSensorDataList
  *
  * Discussion:
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2020-08-13 09:32:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2020-06-06 00:05:41.000000000 -0400
@@ -25,11 +25,8 @@
 #import <CoreMotion/CMMotionActivity.h>
 #import <CoreMotion/CMMotionActivityManager.h>
 #import <CoreMotion/CMMotionManager.h>
-#import <CoreMotion/CMHeadphoneMotionManager.h>
-#import <CoreMotion/CMHeadphoneMotionManagerDelegate.h>
 #import <CoreMotion/CMMovementDisorderManager.h>
 #import <CoreMotion/CMPedometer.h>
-#import <CoreMotion/CMRotationRateData.h>
 #import <CoreMotion/CMStepCounter.h>
 #import <CoreMotion/CMSensorRecorder.h>
 

```