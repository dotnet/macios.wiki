#CoreMotion.framework
https://github.com/dotnet/macios/pull/26119

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMBatchedSensorManager.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMBatchedSensorManager.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMBatchedSensorManager.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMBatchedSensorManager.h	2026-05-28 02:11:09
@@ -17,7 +17,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-COREMOTION_EXPORT API_AVAILABLE(watchos(10.0)) API_UNAVAILABLE(macos)
+COREMOTION_EXPORT API_AVAILABLE(watchos(10.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos)
 @interface CMBatchedSensorManager : NSObject
 
 /*
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMBody.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMBody.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMBody.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMBody.h	2026-05-28 02:11:10
@@ -0,0 +1,25 @@
+/*
+ *  CMBody.h
+ *  CoreMotion
+ *
+ *  Copyright (c) 2026 Apple Inc. All rights reserved.
+ *
+ */
+
+#import <Foundation/Foundation.h>
+#import <CoreMotion/CMAvailability.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ *  CMBodyIdentifiable
+ *
+ *  Discussion:
+ *      A protocol that objects adopt to identify a body for device motion calculations.
+ *
+ */
+COREMOTION_EXPORT API_AVAILABLE(ios(27.0), macos(27.0), watchos(27.0), tvos(27.0), visionos(27.0))
+@protocol CMBodyIdentifiable <NSObject>
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h	2026-05-29 23:09:50
@@ -139,6 +139,14 @@
 @property(readonly, nonatomic) double heading COREMOTION_EXPORT API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(visionos);
 
 /*
+ *  headingAccuracy
+ *
+ *  Discussion:
+ *    Represents the maximum deviation of where the estimated heading may differ from the actual heading in degrees. A negative value indicates an invalid heading.
+ */
+@property(readonly, nonatomic) double headingAccuracy COREMOTION_EXPORT API_AVAILABLE(ios(27.0));
+
+/*
  *  sensorLocation
  *
  *  Discussion:
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneActivityManager.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneActivityManager.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneActivityManager.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneActivityManager.h	2026-05-28 02:11:09
@@ -13,7 +13,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#define CM_VISION_OS_AVAILABLE API_UNAVAILABLE(visionos)
+#define CM_VISION_OS_AVAILABLE API_UNAVAILABLE(visionos, tvos)
 
 typedef NS_ENUM(NSInteger, CMHeadphoneActivityStatus) {
 	CMHeadphoneActivityStatusDisconnected = 0,
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h	2026-05-28 02:11:09
@@ -19,6 +19,7 @@
  *  Discussion:
  *    Typedef of block to be invoked when device motion data is available.
  */
+API_UNAVAILABLE(tvos)
 typedef void (^CMHeadphoneDeviceMotionHandler)(CMDeviceMotion * __nullable motion, NSError * __nullable error) NS_SWIFT_NAME(CMHeadphoneMotionManager.DeviceMotionHandler);
 
 @protocol CMHeadphoneMotionManagerDelegate;
@@ -29,7 +30,7 @@
  *  Discussion:
  *    The CMHeadphoneMotionManager object is your entry point to the headphone motion service.
  */
-COREMOTION_EXPORT API_AVAILABLE(macos(14.0), ios(14.0), watchos(7.0)) API_UNAVAILABLE(visionos)
+COREMOTION_EXPORT API_AVAILABLE(macos(14.0), ios(14.0), watchos(7.0)) API_UNAVAILABLE(visionos, tvos)
 @interface CMHeadphoneMotionManager : NSObject
 
 /*
@@ -98,6 +99,7 @@
  *
  */
 - (void)startDeviceMotionUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMHeadphoneDeviceMotionHandler)handler;
+
 
 /*
  *  stopDeviceMotionUpdates
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h	2026-05-28 02:11:10
@@ -18,7 +18,7 @@
  *  Discussion:
  *    Delegate for CMHeadphoneMotionManager.
  */
-COREMOTION_EXPORT API_AVAILABLE(macos(14.0), ios(14.0), watchos(7.0)) API_UNAVAILABLE(visionos)
+COREMOTION_EXPORT API_AVAILABLE(macos(14.0), ios(14.0), watchos(7.0)) API_UNAVAILABLE(visionos, tvos)
 @protocol CMHeadphoneMotionManagerDelegate<NSObject>
 
 @optional
@@ -31,6 +31,7 @@
  *    deliver the device motion updates. The main thread is used if the queue was not specified.
  */
 - (void)headphoneMotionManagerDidConnect:(CMHeadphoneMotionManager *)manager;
+
 
 /*
  *  headphoneMotionManagerDidDisconnect:
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMLogItem.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMLogItem.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMLogItem.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMLogItem.h	2026-05-28 02:11:09
@@ -23,7 +23,7 @@
  *  timestamp
  *  
  *  Discussion:
- *    Time at which the item is valid.
+ *    Mach absolute time at which the item is valid.
  *
  */
 @property(readonly, nonatomic) NSTimeInterval timestamp;
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h	2026-05-29 23:13:29
@@ -12,6 +12,7 @@
 #import <CoreMotion/CMGyro.h>
 #import <CoreMotion/CMDeviceMotion.h>
 #import <CoreMotion/CMMagnetometer.h>
+#import <CoreMotion/CMBody.h>
 
 #import <CoreMotion/CMAvailability.h>
 
@@ -322,6 +323,15 @@
  *
  */
 @property(readonly, nonatomic) CMAttitudeReferenceFrame attitudeReferenceFrame COREMOTION_EXPORT API_AVAILABLE(ios(5.0)) API_UNAVAILABLE(tvos);
+
+/*
+ *  deviceMotionBody
+ *
+ *  Discussion:
+ *      Specifies a body from which device motion should be referenced.
+ *
+ */
+@property(retain, nonatomic, nullable) id<CMBodyIdentifiable> deviceMotionBody COREMOTION_EXPORT API_AVAILABLE(ios(27.0), watchos(27.0), visionos(27.0)) API_UNAVAILABLE(macos, tvos);
 
 /*
  *  deviceMotionAvailable
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedAccelerometerData.h	2026-05-28 02:11:10
@@ -16,7 +16,7 @@
  * Discussion:
  *   CMRecordedAccelerometerData contains data for each accelerometer sample.
  */
-COREMOTION_EXPORT API_AVAILABLE(ios(9.0), watchos(2.0)) API_UNAVAILABLE(macos)
+COREMOTION_EXPORT API_AVAILABLE(ios(9.0), watchos(2.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos)
 @interface CMRecordedAccelerometerData : CMAccelerometerData
 
 /*
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedDeviceMotion.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedDeviceMotion.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedDeviceMotion.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMRecordedDeviceMotion.h	2026-05-28 02:11:09
@@ -0,0 +1,45 @@
+/*
+ *  CMRecordedDeviceMotion.h
+ *  CoreMotion
+ *
+ *  Copyright (c) 2025 Apple Inc. All rights reserved.
+ *
+ */
+
+#import <CoreMotion/CMDeviceMotion.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ * CMRecordedDeviceMotion
+ *
+ * Discussion:
+ *   CMRecordedDeviceMotion contains historical device motion data that has been
+ *   recorded for later retrieval. This class extends CMDeviceMotion to support
+ *   passively collected motion data, including data from accessories such as
+ *   headphones.
+ */
+COREMOTION_EXPORT API_AVAILABLE(ios(27), watchos(27), macos(27), visionos(27)) API_UNAVAILABLE(tvos)
+@interface CMRecordedDeviceMotion : CMDeviceMotion
+
+/*
+ * identifier
+ *
+ * Discussion:
+ *   Unique identifier that identifies the batch for which the device motion sample
+ *   was recorded in. This identifier will be monotonically increased for each new
+ *   sensor batch recorded and can be used as an anchor for future queries.
+ */
+@property (readonly) uint64_t identifier;
+
+/*
+ * startDate
+ *
+ * Discussion:
+ *   The date and time when this device motion sample was observed.
+ */
+@property (readonly) NSDate *startDate;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMStepCounter.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMStepCounter.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMStepCounter.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMStepCounter.h	2026-05-28 02:11:10
@@ -47,7 +47,7 @@
  *      by either calling stopStepCountingUpdates or upon CMStepCounter deallocation.
  *
  */
-NS_CLASS_DEPRECATED_IOS(7_0,8_0,"Use CMPedometer instead") API_UNAVAILABLE(watchos)
+NS_CLASS_DEPRECATED_IOS(7_0,8_0,"Use CMPedometer instead") API_UNAVAILABLE(watchos, tvos)
 @interface CMStepCounter : NSObject
 
 /*
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMWaterSubmersionManager.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMWaterSubmersionManager.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMWaterSubmersionManager.h	2026-04-18 20:53:13
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMWaterSubmersionManager.h	2026-05-28 02:11:09
@@ -31,6 +31,7 @@
  *     When the delegate is first set, this method will invoked immediately so
  *     that the client always has the current state.
  */
+@optional
 - (void)manager:(CMWaterSubmersionManager*)manager didUpdateEvent:(CMWaterSubmersionEvent*)event;
 
 /*
@@ -43,6 +44,7 @@
  *
  *
  */
+@optional
 - (void)manager:(CMWaterSubmersionManager*)manager didUpdateMeasurement:(CMWaterSubmersionMeasurement*)measurement;
 
 /*
@@ -52,6 +54,7 @@
  * 	   Delegate method is called when there is a new temperature measurement available.
  *     New measurements will only be available while device is in the WaterSubmerged state.
  */
+@optional
 - (void)manager:(CMWaterSubmersionManager*)manager didUpdateTemperature:(CMWaterTemperature*)measurement;
 
 /*
@@ -59,6 +62,7 @@
  * Discussion:
  * 	   Delegate method is called when an error has occurred.
  */
+@optional
 - (void)manager:(CMWaterSubmersionManager*)manager errorOccurred:(NSError*)error;
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2026-04-18 20:53:11
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2026-05-28 02:11:08
@@ -18,6 +18,7 @@
 #import <CoreMotion/CMAuthorization.h>
 #import <CoreMotion/CMAvailability.h>
 #import <CoreMotion/CMDeviceMotion.h>
+#import <CoreMotion/CMRecordedDeviceMotion.h>
 #import <CoreMotion/CMError.h>
 #import <CoreMotion/CMErrorDomain.h>
 #import <CoreMotion/CMFallDetectionManager.h>
@@ -40,5 +41,6 @@
 #import <CoreMotion/CMWaterSubmersionManager.h>
 #import <CoreMotion/CMBatchedSensorManager.h>
 #import <CoreMotion/CMHeadphoneActivityManager.h>
+#import <CoreMotion/CMBody.h>
 
 #endif /* __COREMOTION__ */

```