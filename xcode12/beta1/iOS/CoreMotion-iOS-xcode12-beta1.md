# CoreMotion.framework
https://github.com/xamarin/xamarin-macios/pull/9056

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h	2020-05-02 22:39:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMDeviceMotion.h	2020-06-18 10:42:43.000000000 -0400
@@ -16,6 +16,20 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*
+ *  CMDeviceMotionSensorLocation
+ *
+ *  Discussion:
+ *    CMDeviceMotionSensorLocation indicates the location of
+ *    the sensors used to compute the device motion data.
+ *
+ */
+typedef NS_ENUM(NSInteger, CMDeviceMotionSensorLocation) {
+	CMDeviceMotionSensorLocationDefault,
+	CMDeviceMotionSensorLocationHeadphoneLeft,
+	CMDeviceMotionSensorLocationHeadphoneRight
+} NS_SWIFT_NAME(CMDeviceMotion.SensorLocation);
+
+/*
  *  CMMagneticFieldCalibrationAccuracy
  *
  *  Discussion:
@@ -124,6 +138,15 @@
  */
 @property(readonly, nonatomic) double heading COREMOTION_EXPORT API_AVAILABLE(ios(11.0));
 
+/*
+ *  sensorLocation
+ *
+ *  Discussion:
+ *    Returns the location of the sensors used to compute the device motion data.
+ *
+ */
+@property(readonly, nonatomic) CMDeviceMotionSensorLocation sensorLocation COREMOTION_EXPORT API_AVAILABLE(ios(14.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h	2020-05-02 22:39:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h	2020-06-18 10:42:43.000000000 -0400
@@ -24,5 +24,6 @@
 	CMErrorInvalidAction,
 	CMErrorNotAvailable,
 	CMErrorNotEntitled,
-	CMErrorNotAuthorized
+	CMErrorNotAuthorized,
+	CMErrorSize
 } CMError;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManager.h	2020-06-18 10:42:43.000000000 -0400
@@ -0,0 +1,95 @@
+/*
+ *  CMHeadphoneMotionManager.h
+ *  CoreMotion
+ *
+ *  Copyright (c) 2020 Apple Inc. All rights reserved.
+ *
+ */
+
+#import <Foundation/Foundation.h>
+#import <CoreMotion/CMDeviceMotion.h>
+#import <CoreMotion/CMAvailability.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ *  CMHeadphoneDeviceMotionHandler
+ *
+ *  Discussion:
+ *    Typedef of block to be invoked when device motion data is available.
+ */
+typedef void (^CMHeadphoneDeviceMotionHandler)(CMDeviceMotion * __nullable motion, NSError * __nullable error) NS_SWIFT_NAME(CMHeadphoneMotionManager.DeviceMotionHandler);
+
+@protocol CMHeadphoneMotionManagerDelegate;
+
+/*
+ *  CMHeadphoneMotionManager
+ *
+ *  Discussion:
+ *    The CMHeadphoneMotionManager object is your entry point to the headphone motion service.
+ */
+COREMOTION_EXPORT API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos)
+@interface CMHeadphoneMotionManager : NSObject
+
+/*
+ *  delegate
+ *
+ *  Discussion:
+ *    The delegate object to receive motion manager events.
+ */
+@property(weak, nonatomic, nullable) id<CMHeadphoneMotionManagerDelegate> delegate;
+
+/*
+ *  deviceMotionAvailable
+ *
+ *  Discussion:
+ *    Determines whether device motion is available.
+ */
+@property(readonly, nonatomic, getter=isDeviceMotionAvailable) BOOL deviceMotionAvailable;
+
+/*
+ *  deviceMotionActive
+ *
+ *  Discussion:
+ *    Determines whether the CMHeadphoneMotionManager is currently providing device
+ *    motion updates.
+ */
+@property(readonly, nonatomic, getter=isDeviceMotionActive) BOOL deviceMotionActive;
+
+/*
+ *  deviceMotion
+ *
+ *  Discussion:
+ *    Returns the latest sample of device motion data, or nil if none is available.
+ */
+@property(readonly, nullable) CMDeviceMotion *deviceMotion;
+
+/*
+ *  startDeviceMotionUpdates
+ *
+ *  Discussion:
+ *    Starts device motion updates with no handler. To receive the latest device motion data
+ *    when desired, examine the deviceMotion property.
+ */
+- (void)startDeviceMotionUpdates;
+
+/*
+ *  startDeviceMotionUpdatesToQueue:withHandler:
+ *
+ *  Discussion:
+ *    Starts device motion updates, providing data to the given handler through the given queue.
+ *
+ */
+- (void)startDeviceMotionUpdatesToQueue:(NSOperationQueue *)queue withHandler:(CMHeadphoneDeviceMotionHandler)handler;
+
+/*
+ *  stopDeviceMotionUpdates
+ *
+ *  Discussion:
+ *    Stops device motion updates.
+ */
+- (void)stopDeviceMotionUpdates;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMHeadphoneMotionManagerDelegate.h	2020-06-18 10:42:43.000000000 -0400
@@ -0,0 +1,46 @@
+/*
+ *  CMHeadphoneMotionManagerDelegate.h
+ *  CoreMotion
+ *
+ *  Copyright (c) 2020 Apple Inc. All rights reserved.
+ *
+ */
+
+#import <Availability.h>
+#import <Foundation/Foundation.h>
+#import <CoreMotion/CMHeadphoneMotionManager.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ *  CMHeadphoneMotionManagerDelegate
+ *
+ *  Discussion:
+ *    Delegate for CMHeadphoneMotionManager.
+ */
+COREMOTION_EXPORT API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos)
+@protocol CMHeadphoneMotionManagerDelegate<NSObject>
+
+@optional
+
+/*
+ *  headphoneMotionManagerDidConnect:
+ *
+ *  Discussion:
+ *    Invoked when a headphone is connected. Execution of the delegate callback occurs on the operation queue used to
+ *    deliver the device motion updates. The main thread is used if the queue was not specified.
+ */
+- (void)headphoneMotionManagerDidConnect:(CMHeadphoneMotionManager *)manager;
+
+/*
+ *  headphoneMotionManagerDidDisconnect:
+ *
+ *  Discussion:
+ *    Invoked when a headphone is disconnected. Execution of the delegate callback occurs on the operation queue used to
+ *    deliver the device motion updates. The main thread is used if the queue was not specified.
+ */
+- (void)headphoneMotionManagerDidDisconnect:(CMHeadphoneMotionManager *)manager;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2020-05-02 22:39:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2020-06-18 10:42:43.000000000 -0400
@@ -25,6 +25,8 @@
 #import <CoreMotion/CMMotionActivity.h>
 #import <CoreMotion/CMMotionActivityManager.h>
 #import <CoreMotion/CMMotionManager.h>
+#import <CoreMotion/CMHeadphoneMotionManager.h>
+#import <CoreMotion/CMHeadphoneMotionManagerDelegate.h>
 #import <CoreMotion/CMMovementDisorderManager.h>
 #import <CoreMotion/CMPedometer.h>
 #import <CoreMotion/CMStepCounter.h>

```