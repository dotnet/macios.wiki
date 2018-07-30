#CoreMotion.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAccelerometer.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAccelerometer.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAccelerometer.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAccelerometer.h	2018-07-28 01:15:39.000000000 -0400
@@ -40,7 +40,7 @@
  *    Contains a single accelerometer measurement.
  *
  */
-NS_CLASS_AVAILABLE(NA,4_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA,4_0) API_UNAVAILABLE(tvos)
 @interface CMAccelerometerData : CMLogItem
 {
 @private
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltimeter.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltimeter.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltimeter.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltimeter.h	2018-07-28 01:15:39.000000000 -0400
@@ -19,7 +19,7 @@
  *  Discussion:
  *    Typedef of block to be invoked when the device's altitude is updated.
  */
-typedef void (^CMAltitudeHandler)(CMAltitudeData * __nullable altitudeData, NSError * __nullable error) NS_AVAILABLE(NA,8_0) __TVOS_PROHIBITED;
+typedef void (^CMAltitudeHandler)(CMAltitudeData * __nullable altitudeData, NSError * __nullable error) NS_AVAILABLE(NA,8_0) API_UNAVAILABLE(tvos);
 
 /*
  *  CMAltimeter
@@ -27,7 +27,7 @@
  *  Discussion:
  *		CMAltimeter provides information about the altitude of the device.
  */
-NS_CLASS_AVAILABLE(NA,8_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA,8_0) API_UNAVAILABLE(tvos)
 @interface CMAltimeter : NSObject
 
 /*
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltitude.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltitude.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltitude.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltitude.h	2018-07-28 01:15:39.000000000 -0400
@@ -18,7 +18,7 @@
  *  Discussion:
  *      Contains a single altimeter measurement.
  */
-NS_CLASS_AVAILABLE(NA, 8_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 8_0) API_UNAVAILABLE(tvos)
 @interface CMAltitudeData : CMLogItem
 
 /*
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAttitude.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAttitude.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAttitude.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAttitude.h	2018-07-28 01:15:39.000000000 -0400
@@ -65,14 +65,14 @@
  *          Note that using this reference frame may require device movement to 
  *          calibrate the magnetometer.
  */
-typedef NS_OPTIONS(NSUInteger, CMAttitudeReferenceFrame) __TVOS_PROHIBITED {
+typedef NS_OPTIONS(NSUInteger, CMAttitudeReferenceFrame) API_UNAVAILABLE(tvos) {
 	CMAttitudeReferenceFrameXArbitraryZVertical = 1 << 0,
 	CMAttitudeReferenceFrameXArbitraryCorrectedZVertical = 1 << 1,
 	CMAttitudeReferenceFrameXMagneticNorthZVertical = 1 << 2,
 	CMAttitudeReferenceFrameXTrueNorthZVertical = 1 << 3
 };
 
-NS_CLASS_AVAILABLE(NA,4_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA,4_0) API_UNAVAILABLE(tvos)
 @interface CMAttitude : NSObject <NSCopying, NSSecureCoding>
 {
 @private
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAuthorization.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAuthorization.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAuthorization.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAuthorization.h	2018-07-28 01:15:39.000000000 -0400
@@ -25,4 +25,4 @@
 	CMAuthorizationStatusRestricted,
 	CMAuthorizationStatusDenied,
 	CMAuthorizationStatusAuthorized
-} NS_ENUM_AVAILABLE(NA, 11_0) __WATCHOS_AVAILABLE(4.0) __TVOS_PROHIBITED;
+} NS_ENUM_AVAILABLE(NA, 11_0) __WATCHOS_AVAILABLE(4.0) API_UNAVAILABLE(tvos);
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h	2018-07-28 01:15:39.000000000 -0400
@@ -8,6 +8,10 @@
 
 #import <Availability.h>
 
+#ifndef SPI_AVAILABLE
+#define SPI_AVAILABLE(...)
+#endif
+
 #ifdef __cplusplus
 #define CM_EXTERN extern "C" __attribute__((visibility ("default")))
 #else
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h	2018-07-28 01:15:39.000000000 -0400
@@ -56,7 +56,7 @@
  *    A CMDeviceMotion object contains basic information about the device's
  *    motion.
  */
-NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 4_0) API_UNAVAILABLE(tvos)
 @interface CMDeviceMotion : CMLogItem
 {
 @private
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMGyro.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMGyro.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMGyro.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMGyro.h	2018-07-28 01:15:39.000000000 -0400
@@ -49,7 +49,7 @@
  *    Contains a single gyro measurement.
  *
  */
-NS_CLASS_AVAILABLE(NA,4_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA,4_0) API_UNAVAILABLE(tvos)
 @interface CMGyroData : CMLogItem
 {
 @private
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMagnetometer.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMagnetometer.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMagnetometer.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMagnetometer.h	2018-07-28 01:15:39.000000000 -0400
@@ -39,7 +39,7 @@
  *  Discussion:
  *    Contains a single magnetometer measurement.
  */
-NS_CLASS_AVAILABLE(NA,5_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA,5_0) API_UNAVAILABLE(tvos)
 @interface CMMagnetometerData : CMLogItem
 {
 @private
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivity.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivity.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivity.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivity.h	2018-07-28 01:15:39.000000000 -0400
@@ -46,7 +46,7 @@
  *    Note in this case all of the properties are NO.
  *
  */
-NS_CLASS_AVAILABLE(NA, 7_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 7_0) API_UNAVAILABLE(tvos)
 @interface CMMotionActivity : CMLogItem
 
 /*
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivityManager.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivityManager.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivityManager.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivityManager.h	2018-07-28 01:15:39.000000000 -0400
@@ -18,7 +18,7 @@
  *  Discussion:
  *    Typedef of block to be invoked when the device's activity is updated.
  */
-typedef void (^CMMotionActivityHandler)(CMMotionActivity * __nullable activity) NS_AVAILABLE(NA,7_0) __TVOS_PROHIBITED;
+typedef void (^CMMotionActivityHandler)(CMMotionActivity * __nullable activity) NS_AVAILABLE(NA,7_0) API_UNAVAILABLE(tvos);
 
 /*
  *  CMMotionActivityQueryHandler
@@ -27,7 +27,7 @@
  *    Typedef of block to be invoked when the historical activity query is
  *    completed.  The array is an array of CMMotionActivity objects.
  */
-typedef void (^CMMotionActivityQueryHandler)(NSArray<CMMotionActivity *> * __nullable activities, NSError * __nullable error) NS_AVAILABLE(NA,7_0) __TVOS_PROHIBITED;
+typedef void (^CMMotionActivityQueryHandler)(NSArray<CMMotionActivity *> * __nullable activities, NSError * __nullable error) NS_AVAILABLE(NA,7_0) API_UNAVAILABLE(tvos);
 
 /*
  *   CMMotionActivityManager
@@ -42,7 +42,7 @@
  *      2. By providing a queue and a block to startActivityUpdatesToQueue:withHandler:
  *      which will provide live activity updates to a running application.
  */
-NS_CLASS_AVAILABLE(NA,7_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA,7_0) API_UNAVAILABLE(tvos)
 @interface CMMotionActivityManager : NSObject
 
 /*
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h	2018-07-12 05:49:10.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h	2018-07-28 01:16:15.000000000 -0400
@@ -50,7 +50,7 @@
  *  Discussion:
  *    Typedef of block to be invoked when accelerometer data is available.
  */
-typedef void (^CMAccelerometerHandler)(CMAccelerometerData * __nullable accelerometerData, NSError * __nullable error) __TVOS_PROHIBITED;
+typedef void (^CMAccelerometerHandler)(CMAccelerometerData * __nullable accelerometerData, NSError * __nullable error) API_UNAVAILABLE(tvos);
 
 /*
  *  CMGyroHandler
@@ -58,7 +58,7 @@
  *  Discussion:
  *    Typedef of block to be invoked when gyro data is available.
  */
-typedef void (^CMGyroHandler)(CMGyroData * __nullable gyroData, NSError * __nullable error) __TVOS_PROHIBITED;
+typedef void (^CMGyroHandler)(CMGyroData * __nullable gyroData, NSError * __nullable error) API_UNAVAILABLE(tvos);
 
 /*
  *  CMDeviceMotionHandler
@@ -66,7 +66,7 @@
  *  Discussion:
  *    Typedef of block to be invoked when device motion data is available.
  */
-typedef void (^CMDeviceMotionHandler)(CMDeviceMotion * __nullable motion, NSError * __nullable error) __TVOS_PROHIBITED;
+typedef void (^CMDeviceMotionHandler)(CMDeviceMotion * __nullable motion, NSError * __nullable error) API_UNAVAILABLE(tvos);
 
 /*
  *  CMMagnetometerHandler
@@ -74,7 +74,7 @@
  *  Discussion:
  *    Typedef of block to be invoked when magnetometer data is available.
  */
-typedef void (^CMMagnetometerHandler)(CMMagnetometerData * __nullable magnetometerData, NSError * __nullable error) NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+typedef void (^CMMagnetometerHandler)(CMMagnetometerData * __nullable magnetometerData, NSError * __nullable error) NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  CMMotionManager
@@ -102,7 +102,7 @@
  *    timestamps on the delivered CMAcceleration instances to determine the
  *    true update interval.
  */
-@property(assign, nonatomic) NSTimeInterval accelerometerUpdateInterval __TVOS_PROHIBITED;
+@property(assign, nonatomic) NSTimeInterval accelerometerUpdateInterval API_UNAVAILABLE(tvos);
 
 /*
  *  accelerometerAvailable
@@ -110,7 +110,7 @@
  *  Discussion:
  *    Determines whether accelerometer is available.
  */
-@property(readonly, nonatomic, getter=isAccelerometerAvailable) BOOL accelerometerAvailable __TVOS_PROHIBITED;
+@property(readonly, nonatomic, getter=isAccelerometerAvailable) BOOL accelerometerAvailable API_UNAVAILABLE(tvos);
 
 /*
  *  accelerometerActive
@@ -119,7 +119,7 @@
  *    Determines whether the CMMotionManager is currently providing
  *    accelerometer updates.
  */
-@property(readonly, nonatomic, getter=isAccelerometerActive) BOOL accelerometerActive __TVOS_PROHIBITED;
+@property(readonly, nonatomic, getter=isAccelerometerActive) BOOL accelerometerActive API_UNAVAILABLE(tvos);
 
 /*
  *  accelerometerData
@@ -128,7 +128,7 @@
  *    Returns the latest sample of accelerometer data, or nil if none is available.
  */
 
-@property(readonly, nullable) CMAccelerometerData *accelerometerData __TVOS_PROHIBITED;
+@property(readonly, nullable) CMAccelerometerData *accelerometerData API_UNAVAILABLE(tvos);
 
 /*
  *  startAccelerometerUpdates
@@ -137,7 +137,7 @@
  *    Starts accelerometer updates with no handler. To receive the latest accelerometer data
  *    when desired, examine the accelerometerData property.
  */
-- (void)startAccelerometerUpdates __TVOS_PROHIBITED;
+- (void)startAccelerometerUpdates API_UNAVAILABLE(tvos);
 
 /*
  *  startAccelerometerUpdatesToQueue:withHandler:
@@ -147,7 +147,7 @@
  *    Note that when the updates are stopped, all operations in the
  *    given NSOperationQueue will be cancelled.
  */
-- (void)startAccelerometerUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMAccelerometerHandler)handler __TVOS_PROHIBITED;
+- (void)startAccelerometerUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMAccelerometerHandler)handler API_UNAVAILABLE(tvos);
 
 /*
  *  stopAccelerometerUpdates
@@ -155,7 +155,7 @@
  *  Discussion:
  *    Stop accelerometer updates.
  */
-- (void)stopAccelerometerUpdates __TVOS_PROHIBITED;
+- (void)stopAccelerometerUpdates API_UNAVAILABLE(tvos);
 
 /*
  *  gyroUpdateInterval
@@ -170,7 +170,7 @@
  *    timestamps on the delivered CMGyroData instances to determine the
  *    true update interval.
  */
-@property(assign, nonatomic) NSTimeInterval gyroUpdateInterval __TVOS_PROHIBITED;
+@property(assign, nonatomic) NSTimeInterval gyroUpdateInterval API_UNAVAILABLE(tvos);
 
 /*
  *  gyroAvailable
@@ -178,7 +178,7 @@
  *  Discussion:
  *    Determines whether gyro is available.
  */
-@property(readonly, nonatomic, getter=isGyroAvailable) BOOL gyroAvailable __TVOS_PROHIBITED;
+@property(readonly, nonatomic, getter=isGyroAvailable) BOOL gyroAvailable API_UNAVAILABLE(tvos);
 
 /*
  *  gyroActive
@@ -186,7 +186,7 @@
  *  Discussion:
  *    Determines whether the CMMotionManager is currently providing gyro updates.
  */
-@property(readonly, nonatomic, getter=isGyroActive) BOOL gyroActive __TVOS_PROHIBITED;
+@property(readonly, nonatomic, getter=isGyroActive) BOOL gyroActive API_UNAVAILABLE(tvos);
 
 /*
  *  gyroData
@@ -194,7 +194,7 @@
  *  Discussion:
  *    Returns the latest sample of gyro data, or nil if none is available.
  */
-@property(readonly, nullable) CMGyroData *gyroData __TVOS_PROHIBITED;
+@property(readonly, nullable) CMGyroData *gyroData API_UNAVAILABLE(tvos);
 
 /*
  *  startGyroUpdates
@@ -203,7 +203,7 @@
  *    Starts gyro updates with no handler. To receive the latest gyro data
  *    when desired, examine the gyroData property.
  */
-- (void)startGyroUpdates __TVOS_PROHIBITED;
+- (void)startGyroUpdates API_UNAVAILABLE(tvos);
 
 /*
  *  startGyroUpdatesToQueue:withHandler:
@@ -214,7 +214,7 @@
  *    given NSOperationQueue will be cancelled.
 
  */
-- (void)startGyroUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMGyroHandler)handler __TVOS_PROHIBITED;
+- (void)startGyroUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMGyroHandler)handler API_UNAVAILABLE(tvos);
 
 /*
  *  stopGyroUpdates
@@ -222,7 +222,7 @@
  *  Discussion:
  *    Stops gyro updates.
  */
-- (void)stopGyroUpdates __TVOS_PROHIBITED;
+- (void)stopGyroUpdates API_UNAVAILABLE(tvos);
 
 /*
  *  magnetometerUpdateInterval
@@ -237,7 +237,7 @@
  *    timestamps on the delivered CMMagnetometerData instances to determine the
  *    true update interval.
  */
-@property(assign, nonatomic) NSTimeInterval magnetometerUpdateInterval NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+@property(assign, nonatomic) NSTimeInterval magnetometerUpdateInterval NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  magnetometerAvailable
@@ -245,7 +245,7 @@
  *  Discussion:
  *    Determines whether magetometer is available.
  */
-@property(readonly, nonatomic, getter=isMagnetometerAvailable) BOOL magnetometerAvailable NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+@property(readonly, nonatomic, getter=isMagnetometerAvailable) BOOL magnetometerAvailable NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  magnetometerActive
@@ -253,7 +253,7 @@
  *  Discussion:
  *    Determines whether the CMMotionManager is currently providing magnetometer updates.
  */
-@property(readonly, nonatomic, getter=isMagnetometerActive) BOOL magnetometerActive NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+@property(readonly, nonatomic, getter=isMagnetometerActive) BOOL magnetometerActive NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  magnetometerData
@@ -261,7 +261,7 @@
  *  Discussion:
  *    Returns the latest sample of magnetometer data, or nil if none is available.
  */
-@property(readonly, nullable) CMMagnetometerData *magnetometerData NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+@property(readonly, nullable) CMMagnetometerData *magnetometerData NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  startMagnetometerUpdates
@@ -270,7 +270,7 @@
  *    Starts magnetometer updates with no handler. To receive the latest magnetometer data
  *    when desired, examine the magnetometerData property.
  */
-- (void)startMagnetometerUpdates NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+- (void)startMagnetometerUpdates NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  startMagnetometerUpdatesToQueue:withHandler:
@@ -278,7 +278,7 @@
  *  Discussion:
  *    Starts magnetometer updates, providing data to the given handler through the given queue.
  */
-- (void)startMagnetometerUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMMagnetometerHandler)handler NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+- (void)startMagnetometerUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMMagnetometerHandler)handler NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  stopMagnetometerUpdates
@@ -286,7 +286,7 @@
  *  Discussion:
  *    Stops magnetometer updates.
  */
-- (void)stopMagnetometerUpdates NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+- (void)stopMagnetometerUpdates NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  deviceMotionUpdateInterval
@@ -301,7 +301,7 @@
  *    timestamps on the delivered CMDeviceMotion instances to determine the
  *    true update interval.
  */
-@property(assign, nonatomic) NSTimeInterval deviceMotionUpdateInterval __TVOS_PROHIBITED;
+@property(assign, nonatomic) NSTimeInterval deviceMotionUpdateInterval API_UNAVAILABLE(tvos);
 
 /*
  *  availableAttitudeReferenceFrames
@@ -309,7 +309,7 @@
  *  Discussion:
  *     Returns a bitmask specifying the available attitude reference frames on the device.
  */
-+ (CMAttitudeReferenceFrame)availableAttitudeReferenceFrames NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
++ (CMAttitudeReferenceFrame)availableAttitudeReferenceFrames NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  attitudeReferenceFrame
@@ -321,7 +321,7 @@
  *    is undefined.
  *
  */
-@property(readonly, nonatomic) CMAttitudeReferenceFrame attitudeReferenceFrame NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+@property(readonly, nonatomic) CMAttitudeReferenceFrame attitudeReferenceFrame NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  deviceMotionAvailable
@@ -329,7 +329,7 @@
  *  Discussion:
  *    Determines whether device motion is available using any available attitude reference frame.
  */
-@property(readonly, nonatomic, getter=isDeviceMotionAvailable) BOOL deviceMotionAvailable __TVOS_PROHIBITED;
+@property(readonly, nonatomic, getter=isDeviceMotionAvailable) BOOL deviceMotionAvailable API_UNAVAILABLE(tvos);
 
 /*
  *  deviceMotionActive
@@ -338,7 +338,7 @@
  *    Determines whether the CMMotionManager is currently providing device
  *    motion updates.
  */
-@property(readonly, nonatomic, getter=isDeviceMotionActive) BOOL deviceMotionActive __TVOS_PROHIBITED;
+@property(readonly, nonatomic, getter=isDeviceMotionActive) BOOL deviceMotionActive API_UNAVAILABLE(tvos);
 
 /*
  *  deviceMotion
@@ -346,7 +346,7 @@
  *  Discussion:
  *    Returns the latest sample of device motion data, or nil if none is available.
  */
-@property(readonly, nullable) CMDeviceMotion *deviceMotion __TVOS_PROHIBITED;
+@property(readonly, nullable) CMDeviceMotion *deviceMotion API_UNAVAILABLE(tvos);
 
 /*
  *  startDeviceMotionUpdates
@@ -356,7 +356,7 @@
  *    when desired, examine the deviceMotion property. Uses the default reference frame for
  *    the device. Examine CMMotionManager's attitudeReferenceFrame to determine this.
  */
-- (void)startDeviceMotionUpdates __TVOS_PROHIBITED;
+- (void)startDeviceMotionUpdates API_UNAVAILABLE(tvos);
 
 /*
  *  startDeviceMotionUpdatesToQueue:withHandler:
@@ -367,7 +367,7 @@
  *    attitudeReferenceFrame to determine this.
  *
  */
-- (void)startDeviceMotionUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMDeviceMotionHandler)handler __TVOS_PROHIBITED;
+- (void)startDeviceMotionUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMDeviceMotionHandler)handler API_UNAVAILABLE(tvos);
 
 /*
  *  startDeviceMotionUpdatesUsingReferenceFrame:
@@ -378,7 +378,7 @@
  *    reference for the attitude estimates.
  *
  */
-- (void)startDeviceMotionUpdatesUsingReferenceFrame:(CMAttitudeReferenceFrame)referenceFrame NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+- (void)startDeviceMotionUpdatesUsingReferenceFrame:(CMAttitudeReferenceFrame)referenceFrame NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  startDeviceMotionUpdatesUsingReferenceFrame:toQueue:withHandler
@@ -388,7 +388,7 @@
  *    The specified frame will be used as reference for the attitude estimates.
  *
  */
-- (void)startDeviceMotionUpdatesUsingReferenceFrame:(CMAttitudeReferenceFrame)referenceFrame toQueue:(NSOperationQueue *)queue withHandler:(CMDeviceMotionHandler)handler NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+- (void)startDeviceMotionUpdatesUsingReferenceFrame:(CMAttitudeReferenceFrame)referenceFrame toQueue:(NSOperationQueue *)queue withHandler:(CMDeviceMotionHandler)handler NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 /*
  *  stopDeviceMotionUpdates
@@ -396,7 +396,7 @@
  *  Discussion:
  *    Stops device motion updates.
  */
-- (void)stopDeviceMotionUpdates __TVOS_PROHIBITED;
+- (void)stopDeviceMotionUpdates API_UNAVAILABLE(tvos);
 
 /*
  *  showsDeviceMovementDisplay
@@ -407,7 +407,7 @@
  *    CMErrorDeviceRequiresMovement is reported once via CMDeviceMotionHandler. By default,
  *    showsDeviceMovementDisplay is NO.
  */
-@property(assign, nonatomic) BOOL showsDeviceMovementDisplay NS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED;
+@property(assign, nonatomic) BOOL showsDeviceMovementDisplay NS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMPedometer.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMPedometer.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMPedometer.h	2018-07-12 05:49:10.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMPedometer.h	2018-07-28 01:16:15.000000000 -0400
@@ -20,7 +20,7 @@
  *      object contains a step count. On supported platforms it also contains
  *      distance, flights of stairs, pace, and cadence.
  */
-NS_CLASS_AVAILABLE(NA, 8_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 8_0) API_UNAVAILABLE(tvos)
 @interface CMPedometerData : NSObject <NSSecureCoding, NSCopying>
 
 /*
@@ -141,7 +141,7 @@
 typedef NS_ENUM(NSInteger, CMPedometerEventType) {
 	CMPedometerEventTypePause,
 	CMPedometerEventTypeResume
-} NS_ENUM_AVAILABLE(NA, 10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_PROHIBITED;
+} NS_ENUM_AVAILABLE(NA, 10_0) __WATCHOS_AVAILABLE(3_0) API_UNAVAILABLE(tvos);
 
 /*
  *  CMPedometerEvent
@@ -149,7 +149,7 @@
  *  Discussion:
  *      An event marking the change in user's pedestrian activity.
  */
-NS_CLASS_AVAILABLE(NA, 10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 10_0) __WATCHOS_AVAILABLE(3_0) API_UNAVAILABLE(tvos)
 @interface CMPedometerEvent : NSObject <NSSecureCoding, NSCopying>
 
 /*
@@ -177,7 +177,7 @@
  *      Typedef of block to be invoked when pedometer data is available. Error
  *      types are defined in "CMError.h".
  */
-typedef void (^CMPedometerHandler)(CMPedometerData * __nullable pedometerData, NSError * __nullable error) __TVOS_PROHIBITED;
+typedef void (^CMPedometerHandler)(CMPedometerData * __nullable pedometerData, NSError * __nullable error) API_UNAVAILABLE(tvos);
 
 /*
  *  CMPedometerEventHandler
@@ -186,7 +186,7 @@
  *      Typedef of block that will be invoked when pedometer event is available.
  *      Error types are defined in "CMError.h".
  */
-typedef void (^CMPedometerEventHandler)(CMPedometerEvent * __nullable pedometerEvent, NSError * __nullable error) NS_AVAILABLE(NA, 10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_PROHIBITED;
+typedef void (^CMPedometerEventHandler)(CMPedometerEvent * __nullable pedometerEvent, NSError * __nullable error) NS_AVAILABLE(NA, 10_0) __WATCHOS_AVAILABLE(3_0) API_UNAVAILABLE(tvos);
 
 /*
  *  CMPedometer
@@ -204,7 +204,7 @@
  *      updates can be stopped by calling stopPedometerUpdates.
  *
  */
-NS_CLASS_AVAILABLE(NA,8_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA,8_0) API_UNAVAILABLE(tvos)
 @interface CMPedometer : NSObject
 
 /*
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h	2018-07-28 01:15:39.000000000 -0400
@@ -19,7 +19,7 @@
  * Discussion:
  *   CMRecordedAccelerometerData contains data for each accelerometer sample.
  */
-NS_CLASS_AVAILABLE(NA, 9_0) __WATCHOS_AVAILABLE(2.0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 9_0) __WATCHOS_AVAILABLE(2.0) API_UNAVAILABLE(tvos)
 @interface CMRecordedAccelerometerData : CMAccelerometerData
 
 /*
@@ -53,7 +53,7 @@
  *   Due to the large number of samples that can be processed, the
  *   enumeration should not be run on the main/UI thread.
  */
-NS_CLASS_AVAILABLE(NA, 9_0) __WATCHOS_AVAILABLE(2.0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 9_0) __WATCHOS_AVAILABLE(2.0) API_UNAVAILABLE(tvos)
 @interface CMSensorDataList : NSObject <NSFastEnumeration>
 @end
 
@@ -66,7 +66,7 @@
  *    available for later access (up to 3 days) when the application
  *    is run at a later time.
  */
-NS_CLASS_AVAILABLE(NA, 9_0) __WATCHOS_AVAILABLE(2.0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 9_0) __WATCHOS_AVAILABLE(2.0) API_UNAVAILABLE(tvos)
 @interface CMSensorRecorder : NSObject
 
 /*
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMStepCounter.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMStepCounter.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMStepCounter.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMStepCounter.h	2018-07-28 01:15:39.000000000 -0400
@@ -18,7 +18,7 @@
  *  Discussion:
  *    Typedef of block to be invoked when the step count query is completed.
  */
-typedef void (^CMStepQueryHandler)(NSInteger numberOfSteps, NSError * __nullable error) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+typedef void (^CMStepQueryHandler)(NSInteger numberOfSteps, NSError * __nullable error) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  CMStepUpdateHandler
@@ -27,7 +27,7 @@
  *      Typedef of block to be invoked on every update.  The total step count since startStepCountingUpdatesToQueue
  *      was called along with the timestamp associated with the latest determination will be returned.
  */
-typedef void (^CMStepUpdateHandler)(NSInteger numberOfSteps, NSDate *timestamp, NSError * __nullable error) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+typedef void (^CMStepUpdateHandler)(NSInteger numberOfSteps, NSDate *timestamp, NSError * __nullable error) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  CMStepCounter
@@ -47,7 +47,7 @@
  *      by either calling stopStepCountingUpdates or upon CMStepCounter deallocation.
  *
  */
-NS_CLASS_DEPRECATED_IOS(7_0,8_0,"Use CMPedometer instead") __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+NS_CLASS_DEPRECATED_IOS(7_0,8_0,"Use CMPedometer instead") API_UNAVAILABLE(watchos, tvos)
 @interface CMStepCounter : NSObject
 
 /*

```