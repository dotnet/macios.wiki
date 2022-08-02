# SensorKit.framework
https://github.com/xamarin/xamarin-macios/pull/9142

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/NSDate+SensorKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/NSDate+SensorKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/NSDate+SensorKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/NSDate+SensorKit.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  NSDate+SensorKit.h
+//  SensorKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <SensorKit/SRAbsoluteTime.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos, macos)
+@interface NSDate (SensorKit)
+
++ (instancetype)dateWithSRAbsoluteTime:(SRAbsoluteTime)time;
+- (instancetype)initWithSRAbsoluteTime:(SRAbsoluteTime)time;
+
+@property (readonly) SRAbsoluteTime srAbsoluteTime;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRAbsoluteTime.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRAbsoluteTime.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRAbsoluteTime.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRAbsoluteTime.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,57 @@
+//
+//  SRAbsoluteTime.h
+//  SensorKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#ifndef SRAbsoluteTime_h
+#define SRAbsoluteTime_h
+
+#import <CoreFoundation/CoreFoundation.h>
+#import <SensorKit/SRDefines.h>
+
+typedef CFTimeInterval SRAbsoluteTime
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+/**
+ * @brief Get the current SRAbsoluteTime for this device.
+ *
+ * This timestamp ticks across sleeps and reboots.
+ */
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos)
+SR_EXTERN SRAbsoluteTime SRAbsoluteTimeGetCurrent(void);
+
+/**
+ * @brief Convert a mach_continuous_time to an SRAbsoluteTime.
+ *
+ * Because mach_continuous_time is volatile and hardware specific, the
+ * mach_continuous_time must originate from the same device and boot session
+ * that SRAbsoluteTimeFromContinuousTime() is called from.
+ * The return value for mach_continuous_times spanning boot sessions or devices
+ * is undefined.
+ */
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos)
+SR_EXTERN SRAbsoluteTime SRAbsoluteTimeFromContinuousTime(uint64_t cont);
+
+/**
+ * @brief Convert a SRAbsoluteTime to a CFAbsoluteTime.
+ *
+ * The CFAbsoluteTime returned is based on calculations relative to the current
+ * wall clock. This means that if the system time is 5 seconds fast against UTC,
+ * the result will be 5 seconds fast to when the event happened relative to UTC.
+ */
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos)
+SR_EXTERN CFAbsoluteTime SRAbsoluteTimeToCFAbsoluteTime(SRAbsoluteTime sr);
+
+/**
+ * @brief Convert a CFAbsoluteTime to an SRAbsoluteTime.
+ *
+ * The SRAbsoluteTime returned is based on calculations relative to the current
+ * wall clock. This means that if the system time is 5 seconds fast against UTC,
+ * the result will be 5 seconds fast to when the event happened relative to UTC.
+ */
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos)
+SR_EXTERN SRAbsoluteTime SRAbsoluteTimeFromCFAbsoluteTime(CFAbsoluteTime cf);
+
+#endif /* SRAbsoluteTime_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRAmbientLightSample.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRAmbientLightSample.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRAmbientLightSample.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRAmbientLightSample.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,42 @@
+//
+//  SRALSSample.h
+//  SensorKit
+//
+//  Copyright © 2017 Apple Inc All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <SensorKit/SRDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, SRAmbientLightSensorPlacement) {
+    SRAmbientLightSensorPlacementUnknown,
+    SRAmbientLightSensorPlacementFrontTop,
+    SRAmbientLightSensorPlacementFrontBottom,
+    SRAmbientLightSensorPlacementFrontRight,
+    SRAmbientLightSensorPlacementFrontLeft,
+    SRAmbientLightSensorPlacementFrontTopRight,
+    SRAmbientLightSensorPlacementFrontTopLeft,
+    SRAmbientLightSensorPlacementFrontBottomRight,
+    SRAmbientLightSensorPlacementFrontBottomLeft,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+typedef struct {
+    Float32 x;
+    Float32 y;
+} SRAmbientLightChromaticity API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos, macos)
+@interface SRAmbientLightSample : NSObject
+
+@property (readonly) SRAmbientLightSensorPlacement placement;
+
+/// Chromaticity is only valid on supporting devices. If not supported,
+/// the values will be zero.
+@property (readonly) SRAmbientLightChromaticity chromaticity;
+
+@property (readonly, copy) NSMeasurement<NSUnitIlluminance *> *lux;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDefines.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,18 @@
+//
+//  SRDefines.h
+//  SensorKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#if !defined(__cplusplus)
+#define SR_EXTERN extern __attribute__((visibility("default")))
+#else
+#define SR_EXTERN extern "C" __attribute__((visibility("default")))
+#endif
+
+#if !defined(__cplusplus)
+#define SR_EXTERN_HIDDEN extern __attribute__((visibility("hidden")))
+#else
+#define SR_EXTERN_HIDDEN extern "C" __attribute__((visibility("hidden")))
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDeletionRecord.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDeletionRecord.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDeletionRecord.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDeletionRecord.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,37 @@
+//
+//  SRDeletionRecord.h
+//  SensorKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <SensorKit/SRAbsoluteTime.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, SRDeletionReason) {
+    /// The user initiated deletion
+    SRDeletionReasonUserInitiated,
+
+    /// Samples were removed due to low disk conditions
+    SRDeletionReasonLowDiskSpace,
+
+    /// Samples were removed because they were recorded beyond our retention limit
+    SRDeletionReasonAgeLimit,
+
+    /// Samples were removed because there are no longer any interested clients
+    SRDeletionReasonNoInterestedClients,
+
+    /// Samples were removed because the system was in an invalid state
+    SRDeletionReasonSystemInitiated,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos, macos);
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos, macos) 
+@interface SRDeletionRecord : NSObject <NSSecureCoding>
+@property (readonly) SRAbsoluteTime startTime;
+@property (readonly) SRAbsoluteTime endTime;
+@property (readonly) SRDeletionReason reason;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRDevice.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,25 @@
+//
+//  SRDeviceDescription.h
+//  SensorKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <SensorKit/SRDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos)
+@interface SRDevice : NSObject
+
+@property(class, readonly) SRDevice *currentDevice;
+
+@property(readonly, copy) NSString *name;              // e.g. "My iPhone"
+@property(readonly, copy) NSString *model;             // e.g. @"iPhone"
+@property(readonly, copy) NSString *systemName;        // e.g. @"iOS"
+@property(readonly, copy) NSString *systemVersion;     // e.g. @"4.0"
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRError.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRError.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,22 @@
+#import <Foundation/Foundation.h>
+#import <SensorKit/SRDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SR_EXTERN NSErrorDomain SRErrorDomain API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+typedef NS_ERROR_ENUM(SRErrorDomain, SRErrorCode) {
+    /// No valid entitlement found
+    SRErrorInvalidEntitlement,
+
+    /// Insufficient authorization to perform the action.
+    SRErrorNoAuthorization,
+
+    /// Data is not accessible at this time
+    SRErrorDataInaccessible,
+
+    /// Fetch request contained invalid values
+    SRErrorFetchRequestInvalid,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRFetchRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRFetchRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRFetchRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRFetchRequest.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,45 @@
+//
+//  SRFetchRequest.h
+//  SensorKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <SensorKit/SRAbsoluteTime.h>
+#import <SensorKit/SRDevice.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos)
+@interface SRFetchRequest : NSObject
+
+/**
+ * @brief Fetch data starting after this time.
+ * @discussion This value must be specified for a valid request to be performed.
+ * If it is not specified, this will result in a SRErrorInvalidRequest error in the
+ * -sensorReader:fetchingRequest:failedWithError: SRSensorReaderDelegate callback.
+ *
+ * The time range for fetching will be exclusive of start time and inclusive of end time:
+ * (start, end] . An SRSensorReader can use this to continue fetching a stream of
+ * data based on the last sample timestamp they have read.
+ */
+@property (assign) SRAbsoluteTime from;
+
+/**
+ * @brief Fetch data ending at this time.
+ * @discussion This value must be specified for a valid request to be performed.
+ * If it is not specified, this will result in a SRErrorInvalidRequest error in the
+ * -sensorReader:fetchingRequest:failedWithError: SRSensorReaderDelegate callback.
+*/
+@property (assign) SRAbsoluteTime to;
+
+/**
+ * @brief Fetch data generated on this device
+ * @discussion If this is not specified, the current device will be used.
+ */
+@property (strong) SRDevice *device;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRFetchResult.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRFetchResult.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRFetchResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRFetchResult.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,32 @@
+//
+//  SRFetchResult.h
+//  SensorKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <SensorKit/SRAbsoluteTime.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos)
+@interface SRFetchResult <SampleType> : NSObject <NSCopying>
+/**
+ * @brief Retrieves the resultant sample
+ * @discussion The caller is expected to know what the result type should be
+ * @note This may thrown an exception if the sample could not be constructed from
+ * the data in the datastore
+ */
+@property (readonly, copy) SampleType sample;
+
+/**
+ * @brief the timestamp the sample was written to the data store
+ */
+@property (readonly, assign) SRAbsoluteTime timestamp;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensorReader.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensorReader.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensorReader.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensorReader.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,201 @@
+//
+//  SRSensorReader.h
+//  SensorKit
+//
+//  Copyright © 2017 Apple Inc All rights reserved.
+//
+
+#import <SensorKit/SRAbsoluteTime.h>
+#import <SensorKit/SRDevice.h>
+#import <SensorKit/SRSensors.h>
+#import <SensorKit/SRFetchRequest.h>
+#import <SensorKit/SRFetchResult.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class SRSensorReader;
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos)
+@protocol SRSensorReaderDelegate <NSObject>
+@optional
+
+/**
+ * @brief Invoked when a sample has been fetched
+ *
+ * @description This callback can be called multiple times
+ * when there are multiple results.
+ *
+ * @param fetchRequest The request corresponding to the this result
+ * @param result One result of the fetch. The caller is expected to
+ * know what type of sample is returned.
+ *
+ * @note The fetchResult is not valid after the callback is complete. If the caller needs
+ * to access the result at a later time, it must be copied not merely retained
+ *
+ * @return
+ * The delegate should return YES if the fetch should continue, NO if the fetch should stop
+ */
+- (BOOL)sensorReader:(SRSensorReader *)reader
+     fetchingRequest:(SRFetchRequest *)fetchRequest
+      didFetchResult:(SRFetchResult *)result;
+
+/**
+ * @brief Invoked when a fetch has been completed successfully
+ */
+- (void)sensorReader:(SRSensorReader *)reader
+    didCompleteFetch:(SRFetchRequest *)fetchRequest;
+/**
+ * @brief Invoked when a fetch has completed with an error
+ */
+- (void)sensorReader:(SRSensorReader *)reader
+     fetchingRequest:(SRFetchRequest *)fetchRequest
+     failedWithError:(NSError *)error;
+
+/**
+ * @brief Invoked when authorization status has changed
+ */
+- (void)sensorReader:(SRSensorReader *)reader didChangeAuthorizationStatus:(BOOL)authorized;
+
+/**
+ * @brief Invoked after a SRSensorReader has request that recording be
+ * started for a sensor
+ */
+- (void)sensorReaderWillStartRecording:(SRSensorReader *)reader;
+
+/**
+ * @brief Invoked if there was an error starting recording for a given sensor
+ */
+- (void)sensorReader:(SRSensorReader *)reader startRecordingFailedWithError:(NSError *)error;
+
+/**
+ * @brief Invoked after a SRSensorReader has request that recording be
+ * stopped for a sensor
+ */
+- (void)sensorReaderDidStopRecording:(SRSensorReader *)reader;
+
+/**
+ * @brief Invoked if there was an error starting recording for a given sensor
+ */
+- (void)sensorReader:(SRSensorReader *)reader stopRecordingFailedWithError:(NSError *)error;
+
+- (void)sensorReader:(SRSensorReader *)reader didFetchDevices:(NSArray<SRDevice *> *)devices;
+- (void)sensorReader:(SRSensorReader *)reader fetchDevicesDidFailWithError:(NSError *)error;
+
+@end
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos)
+@interface SRSensorReader : NSObject
+
+/**
+ * @brief
+ * Initializes an SRSensorReader that will fetch data for the current device
+ * and any companion
+ */
+- (instancetype)initWithSensor:(SRSensor)sensor;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ * @brief
+ * Starts recording for the reader's sensor
+ *
+ * @discussion
+ * The reader must be authorized for the sensor for this to succeed.
+ * This starts recording on this device and any paired devices.
+ * If other readers have already started the sensor recording this
+ * reader's interest in recording will be maintained. Other readers in
+ * other apps for the same sensor will not affect the recording status
+ * of this reader.
+ *
+ * In the case of success, completion notification will be delivered
+ * to the delegate in the sensorReaderWillStartRecording:
+ * delegate method.
+ *
+ * In the case of failure, error notification will be delivered
+ * to the delegate in the sensorReader:startRecordingFailedWithError:
+ * delegate method.
+ */
+- (void)startRecording;
+
+/**
+ * @brief
+ * Stops recording for the reader's sensor
+ *
+ * @discussion
+ * The reader must be authorized for the sensor for this to succeed.
+ * This stops recording on this device and any paired devices.
+ * Sensor recording will continue until the last interested reader has
+ * stopped recording.
+ *
+ * In the case of success, completion notification will be delivered
+ * to the delegate in the sensorReaderDidStopRecording:
+ * delegate method.
+ *
+ * In the case of failure, error notification will be delivered
+ * to the delegate in the sensorReader:stopRecordingFailedWithError:
+ * delegate method.
+ */
+- (void)stopRecording;
+
+/**
+ * @brief
+ * Fetches device information for all devices that have stored data for
+ * the given sensor in SensorKit
+ *
+ * If the request completes successfully, devices will be returned to the
+ * delegate in the sensorReader:fetchedDevices: callback. If the request
+ * failed, an error will be returned to the delegate in the
+ * sensorReader:fetchDevicesFailedWithError:
+ * method
+ */
+- (void)fetchDevices;
+
+/**
+ * @brief
+ * Fetches samples for the reader's sensor for given request parameters
+ *
+ * @discussion
+ * The reader must be authorized for the sensor for this to succeed.
+ *
+ * Samples will be delivered to the delegate through multiple calls
+ * to the sensorReader:fetchingRequest:didFetchResult: delegate method
+ *
+ * In the case of a failure, any error will be delivered to the delegate in the
+ * sensorReader:fetchingRequest:failedWithError: method.
+ *
+ * In the case of success, completion notification will be delivered
+ * to the delegate in the sensorReader:didCompleteFetch: method.
+ *
+ * @param request The query parameters for this fetch
+ */
+- (void)fetch:(SRFetchRequest *)request;
+
+/**
+ * @brief Whether or not this reader is authorized for its initialized sensor.
+ */
+@property (readonly, getter=isAuthorized) BOOL authorized;
+
+/**
+ * @brief the sensor this reader was initialized with
+ */
+@property (readonly, copy) SRSensor sensor;
+
+@property (weak) id<SRSensorReaderDelegate> delegate;
+
+/**
+ * @brief Request authorization to a given set of sensors
+ *
+ * @discussion If the SRSensorReader instance is not authorized, this
+ * method must be called before any other methods. Failure to request
+ * authorization will cause errors to be returned from the other methods.
+ *
+ * Changes in authorization status will delivered to the delegate in the
+ * sensorReader:didChangeAuthorizationStatus: method
+ *
+ */
++ (void)requestAuthorizationForSensors:(NSSet<SRSensor> *)sensors;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensors+SRDeletionRecord.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensors+SRDeletionRecord.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensors+SRDeletionRecord.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensors+SRDeletionRecord.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  SRSensors+SRDeletionRecord.h
+//  SensorKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <SensorKit/SRSensors.h>
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos, macos)
+@interface NSString (SRDeletionRecord)
+/**
+ * @brief Returns a sensor stream that contains deletion records of the sensor
+ *
+ * @discussion This sensor stream should only be used for fetching. All other
+ * operations will be ignored. Deletion records share the recording and authorization
+ * state with their parent sensor.
+ */
+- (SRSensor)sr_sensorForDeletionRecordsFromSensor;
+@end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensors.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensors.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensors.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRSensors.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  SRSensors.h
+//  SensorKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <SensorKit/SRDefines.h>
+
+typedef NSString * SRSensor NS_TYPED_ENUM API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+NS_ASSUME_NONNULL_BEGIN
+
+SR_EXTERN SRSensor const SRSensorAmbientLightSensor API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+SR_EXTERN SRSensor const SRSensorAccelerometer API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+SR_EXTERN SRSensor const SRSensorGyroscope API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+SR_EXTERN SRSensor const SRSensorVisits API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+SR_EXTERN SRSensor const SRSensorPedometerData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+SR_EXTERN SRSensor const SRSensorOnWristState API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRVisit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRVisit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRVisit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRVisit.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,42 @@
+//
+//  SRVisit.h
+//  SensorKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreLocation/CoreLocation.h>
+#import <SensorKit/SRDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, SRLocationCategory) {
+    SRLocationCategoryUnknown,
+    SRLocationCategoryHome,
+    SRLocationCategoryWork,
+    SRLocationCategorySchool,
+    SRLocationCategoryGym,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos, macos)
+@interface SRVisit : NSObject
+
+/// The distance between the location of interest to home
+@property (readonly) CLLocationDistance distanceFromHome;
+
+/// The range of time the arrival to a location of interest occurred
+@property (readonly, strong) NSDateInterval *arrivalDateInterval;
+
+/// The range of time the departure from a location of interest occurred
+@property (readonly, strong) NSDateInterval *departureDateInterval;
+
+@property (readonly) SRLocationCategory locationCategory;
+
+/// An identifier for the location of interest.
+/// This can be used to identify the same location regardless of type
+@property (readonly, strong) NSUUID *identifier;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRWristDetection.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRWristDetection.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRWristDetection.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SRWristDetection.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  SRWristDetection.h
+//  SensorKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <SensorKit/SRDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, SRWristLocation) {
+    SRWristLocationLeft,
+    SRWristLocationRight,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+typedef NS_ENUM(NSInteger, SRCrownOrientation) {
+    SRCrownOrientationLeft,
+    SRCrownOrientationRight,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos) API_UNAVAILABLE(tvos);
+
+SR_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos, macos)
+@interface SRWristDetection : NSObject
+@property(readonly) BOOL onWrist;
+@property(readonly) SRWristLocation wristLocation;
+@property(readonly) SRCrownOrientation crownOrientation;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SensorKit.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SensorKit.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SensorKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SensorKit.apinotes	2020-06-18 04:00:34.000000000 -0400
@@ -0,0 +1,49 @@
+Name: SensorKit
+Classes:
+- Name: SRSensorReader
+  Methods:
+  - Selector: "requestAuthorizationForSensors:"
+    MethodKind: Class
+    SwiftName: "requestAuthorization(sensors:)"
+- Name: SRKeyboardProbabilityMetric
+  SwiftName: SRKeyboardMetrics.ProbabilityMetric
+- Name: SRApplicationUsage
+  SwiftName: SRDeviceUsageReport.ApplicationUsage
+- Name: SRNotificationUsage
+  SwiftName: SRDeviceUsageReport.NotificationUsage
+- Name: SRWebUsage
+  SwiftName: SRDeviceUsageReport.WebUsage
+- Name: SREmpiricalCharacteristicFunctionValue
+  SwiftName: SRKeyboardMetrics.EmpiricalCharacteristicFunctionValue
+Typedefs:
+- Name: SRAbsoluteTime
+  SwiftWrapper: struct
+- Name: SRAmbientLightChromaticity
+  SwiftName: SRAmbientLightSample.Chromaticity
+- Name: SRDeviceUsageCategoryKey
+  SwiftName: SRDeviceUsageReport.CategoryKey
+Functions:
+- Name: SRAbsoluteTimeGetCurrent
+  SwiftName: 'SRAbsoluteTime.current()'
+- Name: SRAbsoluteTimeFromContinuousTime
+  SwiftName: 'SRAbsoluteTime.fromContinuousTime(_continuous:)'
+- Name: SRAbsoluteTimeToCFAbsoluteTime
+  SwiftName: 'SRAbsoluteTime.toCFAbsoluteTime(self:)'
+- Name: SRAbsoluteTimeFromCFAbsoluteTime
+  SwiftName: 'SRAbsoluteTime.fromCFAbsoluteTime(_cf:)'
+Tags:
+- Name: SRAmbientLightSensorPlacement
+  SwiftName: SRAmbientLightSample.SensorPlacement
+- Name: SRLocationCategory
+  SwiftName: SRVisit.LocationCategory
+- Name: SRNotificationEvent
+  SwiftName: SRNotificationUsage.Event
+- Name: SRKeyboardOrientation
+  SwiftName: SRKeyboardMetrics.KeyboardOrientation
+- Name: SRWristLocation
+  SwiftName: SRWristDetection.WristLocation
+- Name: SRCrownOrientation
+  SwiftName: SRWristDetection.CrownOrientation
+# Local Variables:
+# mode: yaml
+# End:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SensorKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SensorKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SensorKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensorKit.framework/Headers/SensorKit.h	2020-06-18 10:42:44.000000000 -0400
@@ -0,0 +1,18 @@
+//
+//  SensorKit.h
+//  SensorKit
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <SensorKit/SRDefines.h>
+#import <SensorKit/SRSensors.h>
+#import <SensorKit/SRAbsoluteTime.h>
+#import <SensorKit/NSDate+SensorKit.h>
+#import <SensorKit/SRFetchResult.h>
+#import <SensorKit/SRFetchRequest.h>
+#import <SensorKit/SRSensorReader.h>
+#import <SensorKit/SRError.h>
+#import <SensorKit/SRDevice.h>

```