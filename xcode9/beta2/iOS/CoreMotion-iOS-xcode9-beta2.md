#CoreMotion.framework
## Alex
``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltimeter.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltimeter.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltimeter.h	2017-05-24 23:53:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAltimeter.h	2017-06-11 02:31:38.000000000 -0400
@@ -9,6 +9,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreMotion/CMAltitude.h>
 #import <CoreMotion/CMAvailability.h>
+#import <CoreMotion/CMAuthorization.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -24,7 +25,7 @@
  *  CMAltimeter
  *
  *  Discussion:
- *		CMAltimeter provides information about the altiude of the device.
+ *		CMAltimeter provides information about the altitude of the device.
  */
 NS_CLASS_AVAILABLE(NA,8_0) __TVOS_PROHIBITED
 @interface CMAltimeter : NSObject
@@ -38,6 +39,14 @@
 + (BOOL)isRelativeAltitudeAvailable;
 
 /*
+ *  authorizationStatus
+ *
+ *  Discussion:
+ *		Returns the current authorization status for altimeter.
+ */
++ (CMAuthorizationStatus)authorizationStatus NS_AVAILABLE(NA, 11_0) __WATCHOS_AVAILABLE(4_0);
+
+/*
  *  startRelativeAltitudeUpdatesToQueue:withHandler:
  *
  *  Discussion:
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAuthorization.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAuthorization.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAuthorization.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAuthorization.h	2017-06-11 02:31:38.000000000 -0400
@@ -0,0 +1,28 @@
+/*
+ *  CMAuthorization.h
+ *  CoreMotion
+ *
+ *  Copyright (c) 2017 Apple Inc. All rights reserved.
+ *
+ */
+
+#import <Foundation/Foundation.h>
+
+/*
+ *  CMAuthorizationStatus
+ *
+ *  Discussion:
+ *      Represents the current motion authorization state.
+ *
+ *      CMAuthorizationStatusNotDetermined when the user has not been prompted yet.
+ *      CMAuthorizationStatusRestricted when access is denied due to system-wide restrictions.
+ *      CMAuthorizationStatusDenied when access is denied by the user.
+ *      CMAuthorizationStatusAuthorized when access is authorized by the user.
+ *
+ */
+typedef NS_ENUM(NSInteger, CMAuthorizationStatus) {
+	CMAuthorizationStatusNotDetermined = 0,
+	CMAuthorizationStatusRestricted,
+	CMAuthorizationStatusDenied,
+	CMAuthorizationStatusAuthorized
+} NS_ENUM_AVAILABLE(NA, 11_0) __WATCHOS_AVAILABLE(4.0) __TVOS_PROHIBITED;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivityManager.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivityManager.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivityManager.h	2017-05-24 23:53:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionActivityManager.h	2017-06-11 02:31:38.000000000 -0400
@@ -7,8 +7,8 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreMotion/CMMotionActivity.h>
-
 #import <CoreMotion/CMAvailability.h>
+#import <CoreMotion/CMAuthorization.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -54,6 +54,14 @@
 + (BOOL)isActivityAvailable;
 
 /*
+ *  authorizationStatus
+ *
+ *  Discussion:
+ *      Returns the current authorization status for activity.
+ */
++ (CMAuthorizationStatus)authorizationStatus NS_AVAILABLE(NA, 11_0) __WATCHOS_AVAILABLE(4_0);
+
+/*
  * queryActivityStartingFrom:to:toQueue:withHandler:
  *
  * Discussion:
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMPedometer.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMPedometer.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMPedometer.h	2017-05-24 23:53:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMPedometer.h	2017-06-11 02:31:38.000000000 -0400
@@ -7,8 +7,8 @@
  */
 
 #import <Foundation/Foundation.h>
-
 #import <CoreMotion/CMAvailability.h>
+#import <CoreMotion/CMAuthorization.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -260,6 +260,14 @@
 + (BOOL)isPedometerEventTrackingAvailable NS_AVAILABLE(NA,10_0) __WATCHOS_AVAILABLE(3_0);
 
 /*
+ *  authorizationStatus
+ *
+ *  Discussion:
+ *      Returns the current authorization status for pedometer.
+ */
++ (CMAuthorizationStatus)authorizationStatus NS_AVAILABLE(NA, 11_0) __WATCHOS_AVAILABLE(4_0);
+
+/*
  *  queryPedometerDataFromDate:toDate:withHandler:
  *
  *  Discussion:
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h	2017-05-24 23:53:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMSensorRecorder.h	2017-06-11 02:31:38.000000000 -0400
@@ -8,8 +8,8 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreMotion/CMAccelerometer.h>
-
 #import <CoreMotion/CMAvailability.h>
+#import <CoreMotion/CMAuthorization.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -78,12 +78,20 @@
 + (BOOL)isAccelerometerRecordingAvailable;
 
 /*
+ * authorizationStatus
+ *
+ * Discussion:
+ *   Returns the current authorization status for sensor recording.
+ */
++ (CMAuthorizationStatus)authorizationStatus NS_AVAILABLE(NA, 11_0) __WATCHOS_AVAILABLE(4_0);
+
+/*
  * isAuthorizedForRecording
  *
  * Discussion:
  *   Determines whether the application is authorized for sensor recording.
  */
-+ (BOOL)isAuthorizedForRecording;
++ (BOOL)isAuthorizedForRecording __API_DEPRECATED_WITH_REPLACEMENT("authorizationStatus", ios(9_0, 11_0), watchos(2_0, 4_0));
 
 /*
  * accelerometerDataFromDate:ToDate:
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2017-05-24 23:53:02.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2017-06-11 02:31:38.000000000 -0400
@@ -14,6 +14,7 @@
 #import <CoreMotion/CMAltimeter.h>
 #import <CoreMotion/CMAltitude.h>
 #import <CoreMotion/CMAttitude.h>
+#import <CoreMotion/CMAuthorization.h>
 #import <CoreMotion/CMAvailability.h>
 #import <CoreMotion/CMDeviceMotion.h>
 #import <CoreMotion/CMError.h>

```