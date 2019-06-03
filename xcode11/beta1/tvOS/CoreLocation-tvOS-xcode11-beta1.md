#CoreLocation.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLBeaconIdentityConstraint.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLBeaconIdentityConstraint.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLBeaconIdentityConstraint.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLBeaconIdentityConstraint.h	2019-06-02 01:38:54.000000000 -0400
@@ -0,0 +1,110 @@
+/*
+ *  CLBeaconIdentityConstraint.h
+ *  CoreLocation
+ *
+ *  Copyright (c) 2019 Apple Inc. All rights reserved.
+ *
+ */
+
+#import <Foundation/Foundation.h>
+#import <CoreLocation/CLAvailability.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ *  CLBeaconMajorValue
+ *
+ *  Discussion:
+ *    Type represents the most significant value in a beacon.
+ *
+ */
+typedef uint16_t CLBeaconMajorValue;
+
+/*
+ *  CLBeaconMinorValue
+ *
+ *  Discussion:
+ *    Type represents the least significant value in a beacon.
+ *
+ */
+typedef uint16_t CLBeaconMinorValue;
+
+
+/*
+ *  CLBeaconIdentityConstraint
+ *
+ *  Discussion:
+ *    A constraint that describes the identity caracteristics of a beacon.
+ *
+ *    A beacon identity is defined by UUID, major and minor values.
+ *    UUID must be specified. If only UUID is specified, the major and
+ *    minor values will be wildcarded and any beacons with the same
+ *    UUID will satisfy the constraint. Similarly if only UUID and
+ *    major value are specified, the minor value will be wildcarded
+ *    and any beacons with the same UUID and major value will satisfy
+ *    the constraint.
+ *
+ */
+CL_EXTERN
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos)
+@interface CLBeaconIdentityConstraint : NSObject <NSCopying, NSSecureCoding>
+
+/*
+ *  UUID
+ *
+ *  Discussion:
+ *    UUID associated with the beacon.
+ *
+ */
+@property (readonly, nonatomic, copy) NSUUID *UUID;
+
+/*
+ *  major
+ *
+ *  Discussion:
+ *    Most significant value associated with the beacon.
+ *
+ */
+@property (readonly, nonatomic, copy, nullable) NSNumber *major;
+
+/*
+ *  minor
+ *
+ *  Discussion:
+ *    Least significant value associated with the beacon.
+ *
+ */
+@property (readonly, nonatomic, copy, nullable) NSNumber *minor;
+
+/*
+ *  initWithUUID:
+ *
+ *  Discussion:
+ *    Initialize a beacon identity constraint with a UUID. Major and
+ *    minor values will be wildcarded.
+ *
+ */
+- (instancetype)initWithUUID:(NSUUID *)uuid;
+
+/*
+ *  initWithUUID:major:
+ *
+ *  Discussion:
+ *    Initialize a beacon identity constraint with a UUID and major
+ *    value.  Minor value will be wildcarded.
+ *
+ */
+- (instancetype)initWithUUID:(NSUUID *)uuid major:(CLBeaconMajorValue)major;
+
+/*
+ *  initWithUUID:major:minor:
+ *
+ *  Discussion:
+ *    Initialize a beacon identity constraint with a UUID, major, and
+ *    minor values.
+ *
+ */
+- (instancetype)initWithUUID:(NSUUID *)uuid major:(CLBeaconMajorValue)major minor:(CLBeaconMinorValue)minor;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLBeaconRegion.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLBeaconRegion.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLBeaconRegion.h	2018-10-19 17:06:27.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLBeaconRegion.h	2019-06-02 01:40:55.000000000 -0400
@@ -9,70 +9,68 @@
 #import <Foundation/Foundation.h>
 #import <CoreLocation/CLRegion.h>
 #import <CoreLocation/CLAvailability.h>
+#import <CoreLocation/CLBeaconIdentityConstraint.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*
- *  CLBeaconMajorValue
+ *  CLBeaconRegion
  *
  *  Discussion:
- *    Type represents the most significant value in a beacon.
- *
- */
-typedef uint16_t CLBeaconMajorValue;
-
-/*
- *  CLBeaconMinorValue
+ *    A region containing similar beacons.
  *
- *  Discussion:
- *    Type represents the least significant value in a beacon.
+ *    Such a region can be defined by UUID, major and minor values.
+ *    UUID must be specified. If only UUID is specified, the major and
+ *    minor values will be wildcarded and the region will match any
+ *    beacons with the same UUID. Similarly if only UUID and major
+ *    value are specified, the minor value will be wildcarded and the
+ *    region will match against any beacons with the same UUID and
+ *    major value.
  *
  */
-typedef uint16_t CLBeaconMinorValue;
+CL_EXTERN
+API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(watchos, tvos, macos)
+@interface CLBeaconRegion : CLRegion
 
 /*
- *  CLBeaconRegion
+ *  initWithUUID:identifier:
  *
  *  Discussion:
- *    A region containing similar beacons.
- *
- *    Such a region can be defined by proximityUUID, major and minor values.
- *    proximityUUID must be specified. If proximityUUID is only specified, the major and
- *    minor values will be wildcarded and the region will match any beacons with the same
- *    proximityUUID. Similarly if only proximityUUID and major value are specified, the minor value will be
- *    wildcarded and the region will match against any beacons with the same proximityUUID and major
- *    value.
+ *    Initialize a beacon region with a UUID. Major and minor values will be wildcarded.
  *
  */
-API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(watchos, tvos, macos)
-@interface CLBeaconRegion : CLRegion
+- (instancetype)initWithUUID:(NSUUID *)uuid identifier:(NSString *)identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
+- (instancetype)initWithProximityUUID:(NSUUID *)proximityUUID identifier:(NSString *)identifier API_DEPRECATED_WITH_REPLACEMENT("-initWithUUID:identifier:", ios(7.0, 13.0));
 
 /*
- *  initWithProximityUUID:identifier:
+ *  initWithUUID:major:identifier:
  *
  *  Discussion:
- *    Initialize a beacon region with a proximityUUID. Major and minor values will be wildcarded.
+ *    Initialize a beacon region with a UUID and major value. Minor value will be wildcarded.
  *
  */
-- (instancetype)initWithProximityUUID:(NSUUID *)proximityUUID identifier:(NSString *)identifier;
+- (instancetype)initWithUUID:(NSUUID *)uuid major:(CLBeaconMajorValue)major identifier:(NSString *)identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
+- (instancetype)initWithProximityUUID:(NSUUID *)proximityUUID major:(CLBeaconMajorValue)major identifier:(NSString *)identifier API_DEPRECATED_WITH_REPLACEMENT("-initWithUUID:major:identifier:", ios(7.0, 13.0));
 
 /*
- *  initWithProximityUUID:major:identifier:
+ *  initWithUUID:major:minor:identifier:
  *
  *  Discussion:
- *    Initialize a beacon region with an proximityUUID and major value. Minor value will be wildcarded.
+ *    Initialize a beacon region identified by a UUID, major and minor values.
  *
  */
-- (instancetype)initWithProximityUUID:(NSUUID *)proximityUUID major:(CLBeaconMajorValue)major identifier:(NSString *)identifier;
+- (instancetype)initWithUUID:(NSUUID *)uuid major:(CLBeaconMajorValue)major minor:(CLBeaconMinorValue)minor identifier:(NSString *)identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
+- (instancetype)initWithProximityUUID:(NSUUID *)proximityUUID major:(CLBeaconMajorValue)major minor:(CLBeaconMinorValue)minor identifier:(NSString *)identifier API_DEPRECATED_WITH_REPLACEMENT("-initWithUUID:major:identifier:", ios(7.0, 13.0));
 
 /*
- *  initWithProximityUUID:major:minor:identifier:
+ *  initWithBeaconIdentityConstraint:identifier:
  *
  *  Discussion:
- *    Initialize a beacon region identified by an proximityUUID, major and minor values.
+ *    Initialize a beacon region described by a beacon identity
+ *    constraint.
  *
  */
-- (instancetype)initWithProximityUUID:(NSUUID *)proximityUUID major:(CLBeaconMajorValue)major minor:(CLBeaconMinorValue)minor identifier:(NSString *)identifier;
+- (instancetype)initWithBeaconIdentityConstraint:(CLBeaconIdentityConstraint *)beaconIdentityConstraint identifier:(NSString *)identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  peripheralDataWithMeasuredPower:
@@ -90,13 +88,22 @@
 - (NSMutableDictionary<NSString *, id> *)peripheralDataWithMeasuredPower:(nullable NSNumber *)measuredPower;
 
 /*
- *  proximityUUID
+ *  beaconIdentityConstraint
  *
  *  Discussion:
- *    Proximity identifier associated with the region.
+ *    Returns a CLBeaconIdentityConstraint describing the beacons this region monitors.
+ */
+@property (readonly, nonatomic, copy) CLBeaconIdentityConstraint *beaconIdentityConstraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
+
+/*
+ *  UUID
+ *
+ *  Discussion:
+ *    UUID associated with the region.
  *
  */
-@property (readonly, nonatomic, copy) NSUUID *proximityUUID;
+@property (readonly, nonatomic, copy) NSUUID *UUID API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
+@property (readonly, nonatomic, copy) NSUUID *proximityUUID API_DEPRECATED_WITH_REPLACEMENT("-UUID", ios(7.0, 13.0));
 
 /*
  *  major
@@ -127,6 +134,7 @@
 
 @end
 
+
 @class CLBeaconInternal;
 
 /*
@@ -144,13 +152,23 @@
 }
 
 /*
- *  proximityUUID
+ *  timestamp
  *
  *  Discussion:
- *    Proximity identifier associated with the beacon.
+ *    The time when this beacon was observed.
  *
  */
-@property (readonly, nonatomic, copy) NSUUID *proximityUUID;
+@property (readonly, nonatomic, copy) NSDate *timestamp API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
+
+/*
+ *  UUID
+ *
+ *  Discussion:
+ *    UUID associated with the beacon.
+ *
+ */
+@property (readonly, nonatomic, copy) NSUUID *UUID API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
+@property (readonly, nonatomic, copy) NSUUID *proximityUUID API_DEPRECATED_WITH_REPLACEMENT("-UUID", ios(7.0, 13.0));
 
 /*
  *  major
@@ -179,6 +197,7 @@
  */
 @property (readonly, nonatomic) CLProximity proximity;
 
+
 /*
  *  accuracy
  *
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLCircularRegion.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLCircularRegion.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLCircularRegion.h	2018-10-16 01:39:08.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLCircularRegion.h	2019-06-02 01:38:54.000000000 -0400
@@ -19,6 +19,7 @@
  *  Discussion:
  *    A circular geographic area.
  */
+CL_EXTERN
 API_AVAILABLE(macos(10.10), ios(7.0))
 @interface CLCircularRegion : CLRegion
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h	2018-10-16 01:39:08.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h	2019-06-02 01:38:54.000000000 -0400
@@ -45,6 +45,6 @@
  *    When an error with code kCLErrorRegionMonitoringResponseDelayed is received, this key may be populated
  *    in the userInfo dictionary.  The value is a CLRegion that the location service can more effectively monitor.
  */
-extern NSString *const kCLErrorUserInfoAlternateRegionKey NS_AVAILABLE(10_7, 5_0) API_UNAVAILABLE(watchos, tvos);
+CL_EXTERN NSString *const kCLErrorUserInfoAlternateRegionKey NS_AVAILABLE(10_7, 5_0) API_UNAVAILABLE(watchos, tvos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLErrorDomain.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLErrorDomain.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLErrorDomain.h	2018-10-16 01:39:08.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLErrorDomain.h	2019-06-02 01:38:54.000000000 -0400
@@ -6,6 +6,7 @@
  *
  */
 
+#import <CoreLocation/CLAvailability.h>
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -18,6 +19,6 @@
  *
  *  The file CLError.h defines constants for the errors in kCLErrorDomain.
  */
-extern NSString *const kCLErrorDomain;
+CL_EXTERN NSString *const kCLErrorDomain;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLGeocoder.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLGeocoder.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLGeocoder.h	2018-10-16 01:39:08.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLGeocoder.h	2019-06-02 01:38:54.000000000 -0400
@@ -19,6 +19,7 @@
 // geocoding handler, CLPlacemarks are provided in order of most confident to least confident
 typedef void (^CLGeocodeCompletionHandler)(NSArray< CLPlacemark *> * __nullable placemarks, NSError * __nullable error);
 
+CL_EXTERN
 API_AVAILABLE(macos(10.8), ios(5.0))
 @interface CLGeocoder : NSObject
 {
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLHeading.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLHeading.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLHeading.h	2018-10-16 01:39:08.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLHeading.h	2019-06-02 01:38:54.000000000 -0400
@@ -29,7 +29,7 @@
  *    to the heading service that no minimum movement filter is desired - ie, client will be informed
  *    of any movement.
  */
-extern const CLLocationDegrees kCLHeadingFilterNone;
+CL_EXTERN const CLLocationDegrees kCLHeadingFilterNone;
 
 /*
  *  CLHeading
@@ -37,6 +37,7 @@
  *  Discussion:
  *    Represents a vector pointing to magnetic North constructed from axis component values x, y, and z. An accuracy of the heading calculation is also provided along with timestamp information.
  */
+CL_EXTERN
 API_AVAILABLE(macos(10.7), ios(3.0)) API_UNAVAILABLE(watchos, tvos)
 @interface CLHeading : NSObject <NSCopying, NSSecureCoding>
 {
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h	2018-10-01 22:29:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h	2019-06-01 16:49:35.000000000 -0400
@@ -80,7 +80,7 @@
  *    to the location service that no minimum movement filter is desired - ie, client will be informed
  *    of any movement.
  */
-extern const CLLocationDistance kCLDistanceFilterNone;
+CL_EXTERN const CLLocationDistance kCLDistanceFilterNone;
 
 /*
  *  kCLLocationAccuracy<x>
@@ -91,12 +91,12 @@
  *    power performance, be sure to specify an appropriate accuracy for your usage scenario (eg,
  *    use a large accuracy value when only a coarse location is needed).
  */
-extern const CLLocationAccuracy kCLLocationAccuracyBestForNavigation API_AVAILABLE(ios(4.0), macos(10.7));
-extern const CLLocationAccuracy kCLLocationAccuracyBest;
-extern const CLLocationAccuracy kCLLocationAccuracyNearestTenMeters;
-extern const CLLocationAccuracy kCLLocationAccuracyHundredMeters;
-extern const CLLocationAccuracy kCLLocationAccuracyKilometer;
-extern const CLLocationAccuracy kCLLocationAccuracyThreeKilometers;
+CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyBestForNavigation API_AVAILABLE(ios(4.0), macos(10.7));
+CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyBest;
+CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyNearestTenMeters;
+CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyHundredMeters;
+CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyKilometer;
+CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyThreeKilometers;
 
 /*
  *  CLLocationDistanceMax
@@ -104,7 +104,7 @@
  *  Discussion:
  *  	Used to specify the maximum CLLocationDistance
  */
-extern const CLLocationDistance CLLocationDistanceMax API_AVAILABLE(ios(6.0), macos(10.14));
+CL_EXTERN const CLLocationDistance CLLocationDistanceMax API_AVAILABLE(ios(6.0), macos(10.14));
 
 /*
  *  CLTimeIntervalMax
@@ -112,7 +112,7 @@
  *  Discussion:
  *  	Used to specify the maximum NSTimeInterval
  */
-extern const NSTimeInterval CLTimeIntervalMax API_AVAILABLE(ios(6.0), macos(10.14));
+CL_EXTERN const NSTimeInterval CLTimeIntervalMax API_AVAILABLE(ios(6.0), macos(10.14));
 
 /*
  *  kCLLocationCoordinate2DInvalid
@@ -120,7 +120,7 @@
  *  Discussion:
  *    Used to specify an invalid CLLocationCoordinate2D.
  */
-extern const CLLocationCoordinate2D kCLLocationCoordinate2DInvalid API_AVAILABLE(ios(4.0), macos(10.7));
+CL_EXTERN const CLLocationCoordinate2D kCLLocationCoordinate2DInvalid API_AVAILABLE(ios(4.0), macos(10.7));
 
 #ifdef __cplusplus
 extern "C" {
@@ -132,6 +132,7 @@
  *  Discussion:
  *    Returns YES if the specified coordinate is valid, NO otherwise.
  */
+CL_EXTERN
 BOOL CLLocationCoordinate2DIsValid(CLLocationCoordinate2D coord) API_AVAILABLE(ios(4.0), macos(10.7));
 
 /*
@@ -140,6 +141,7 @@
  *  Discussion:
  *    Returns a new CLLocationCoordinate2D at the given latitude and longitude
  */
+CL_EXTERN
 CLLocationCoordinate2D CLLocationCoordinate2DMake(CLLocationDegrees latitude, CLLocationDegrees longitude) API_AVAILABLE(ios(4.0), macos(10.7));
 
 #ifdef __cplusplus
@@ -152,7 +154,8 @@
  *  Discussion:
  *    Encapsulates the information about a floor.
  */
-API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos)
+CL_EXTERN
+API_AVAILABLE(ios(8.0), macos(10.15))
 @interface CLFloor : NSObject <NSCopying, NSSecureCoding>
 
 /*
@@ -176,6 +179,7 @@
  *  Discussion:
  *    Represents a geographical coordinate along with accuracy and timestamp information.
  */
+CL_EXTERN
 API_AVAILABLE(macos(10.6), ios(2.0))
 @interface CLLocation : NSObject <NSCopying, NSSecureCoding>
 {
@@ -259,7 +263,7 @@
  *  Range:
  *    0.0 - 359.9 degrees, 0 being true North
  */
-@property(readonly, nonatomic) CLLocationDirection course API_AVAILABLE(ios(2.2), macos(10.7)) API_UNAVAILABLE(tvos);
+@property(readonly, nonatomic) CLLocationDirection course API_AVAILABLE(ios(2.2), macos(10.7));
 
 /*
  *  speed
@@ -267,7 +271,7 @@
  *  Discussion:
  *    Returns the speed of the location in m/s. Negative if speed is invalid.
  */
-@property(readonly, nonatomic) CLLocationSpeed speed API_AVAILABLE(ios(2.2), macos(10.7)) API_UNAVAILABLE(tvos);
+@property(readonly, nonatomic) CLLocationSpeed speed API_AVAILABLE(ios(2.2), macos(10.7));
 
 /*
  *  timestamp
@@ -285,7 +289,7 @@
  *    in the current building if you are inside a supported venue.
  *    This will be nil if the floor is unavailable.
  */
-@property(readonly, nonatomic, copy, nullable) CLFloor *floor API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos);
+@property(readonly, nonatomic, copy, nullable) CLFloor *floor API_AVAILABLE(ios(8.0), macos(10.15));
 
 /*
  *  getDistanceFrom:
@@ -293,7 +297,7 @@
  *  Discussion:
  *    Deprecated. Use -distanceFromLocation: instead.
  */
-- (CLLocationDistance)getDistanceFrom:(const CLLocation *)location API_DEPRECATED_WITH_REPLACEMENT("-distanceFromLocation:", ios(2.0, 3.2)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (CLLocationDistance)getDistanceFrom:(const CLLocation *)location API_DEPRECATED_WITH_REPLACEMENT("-distanceFromLocation:", ios(2.0, 3.2)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  distanceFromLocation:
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2018-10-19 17:05:51.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2019-06-02 01:41:25.000000000 -0400
@@ -50,17 +50,19 @@
 	// location services are disabled in Settings.
 	kCLAuthorizationStatusDenied,
 
-	// User has granted authorization to use their location at any time,
-	// including monitoring for regions, visits, or significant location changes.
+	// User has granted authorization to use their location at any
+	// time.  Your app may be launched into the background by
+	// monitoring APIs such as visit monitoring, region monitoring,
+	// and significant location change monitoring.
 	//
 	// This value should be used on iOS, tvOS and watchOS.  It is available on
 	// MacOS, but kCLAuthorizationStatusAuthorized is synonymous and preferred.
 	kCLAuthorizationStatusAuthorizedAlways API_AVAILABLE(macos(10.12), ios(8.0)),
 
-	// User has granted authorization to use their location only when your app
-	// is visible to them (it will be made visible to them if you continue to
-	// receive location updates while in the background).  Authorization to use
-	// launch APIs has not been granted.
+	// User has granted authorization to use their location only while
+	// they are using your app.  Note: You can reflect the user's
+	// continued engagement with your app using
+	// -allowsBackgroundLocationUpdates.
 	//
 	// This value is not available on MacOS.  It should be used on iOS, tvOS and
 	// watchOS.
@@ -92,6 +94,7 @@
 @class CLLocation;
 @class CLHeading;
 @class CLBeaconRegion;
+@class CLBeaconIdentityConstraint;
 @protocol CLLocationManagerDelegate;
 
 /*
@@ -100,6 +103,7 @@
  *  Discussion:
  *    The CLLocationManager object is your entry point to the location service.
  */
+CL_EXTERN
 API_AVAILABLE(macos(10.6), ios(2.0))
 @interface CLLocationManager : NSObject
 {
@@ -165,7 +169,7 @@
  *      Determines whether the device supports ranging.
  *      If NO, all attempts to range beacons will fail.
  */
-+ (BOOL)isRangingAvailable API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
++ (BOOL)isRangingAvailable API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  authorizationStatus
@@ -175,7 +179,7 @@
  */
 + (CLAuthorizationStatus)authorizationStatus API_AVAILABLE(ios(4.2), macos(10.7));
 
-@property(assign, nonatomic, nullable) id<CLLocationManagerDelegate> delegate;
+@property(weak, nonatomic, nullable) id<CLLocationManagerDelegate> delegate;
 
 /*
  *  locationServicesEnabled
@@ -183,7 +187,7 @@
  *  Discussion:
  *      Deprecated. Use +locationServicesEnabled instead.
  */
-@property(readonly, nonatomic) BOOL locationServicesEnabled API_DEPRECATED_WITH_REPLACEMENT("+locationServicesEnabled", ios(2.0, 4.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+@property(readonly, nonatomic) BOOL locationServicesEnabled API_DEPRECATED_WITH_REPLACEMENT("+locationServicesEnabled", ios(2.0, 4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  purpose
@@ -205,7 +209,7 @@
  *		the determination of when location updates may be automatically paused.
  *		By default, CLActivityTypeOther is used.
  */
-@property(assign, nonatomic) CLActivityType activityType API_AVAILABLE(ios(6.0), watchos(4.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos);
+@property(assign, nonatomic) CLActivityType activityType API_AVAILABLE(ios(6.0), watchos(4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(tvos);
 
 /*
  *  distanceFilter
@@ -237,7 +241,7 @@
  *		Specifies that location updates may automatically be paused when possible.
  *		By default, this is YES for applications linked against iOS 6.0 or later.
  */
-@property(assign, nonatomic) BOOL pausesLocationUpdatesAutomatically API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+@property(assign, nonatomic) BOOL pausesLocationUpdatesAutomatically API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  allowsBackgroundLocationUpdates
@@ -263,7 +267,7 @@
  *      See -requestWhenInUseAuthorization and -requestAlwaysAuthorization for
  *      more details on possible authorization values.
  */
-@property(assign, nonatomic) BOOL allowsBackgroundLocationUpdates API_AVAILABLE(ios(9.0), watchos(4.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos);
+@property(assign, nonatomic) BOOL allowsBackgroundLocationUpdates API_AVAILABLE(ios(9.0), watchos(4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(tvos);
 
 /*
  *  showsBackgroundLocationIndicator
@@ -283,7 +287,7 @@
  *
  *      The default value of this property is NO.
  */
-@property(assign, nonatomic) BOOL showsBackgroundLocationIndicator API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+@property(assign, nonatomic) BOOL showsBackgroundLocationIndicator API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  location
@@ -299,7 +303,7 @@
  *  Discussion:
  *      Deprecated. Use +headingAvailable instead.
  */
-@property(readonly, nonatomic) BOOL headingAvailable API_DEPRECATED_WITH_REPLACEMENT("+headingAvailable", ios(3.0, 4.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+@property(readonly, nonatomic) BOOL headingAvailable API_DEPRECATED_WITH_REPLACEMENT("+headingAvailable", ios(3.0, 4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  headingFilter
@@ -309,7 +313,7 @@
  *      be notified of updates less than the stated filter value. Pass in kCLHeadingFilterNone to be
  *      notified of all updates. By default, 1 degree is used.
  */
-@property(assign, nonatomic) CLLocationDegrees headingFilter API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+@property(assign, nonatomic) CLLocationDegrees headingFilter API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  headingOrientation
@@ -320,7 +324,7 @@
  *      CLDeviceOrientationFaceDown are ignored.
  *      
  */
-@property(assign, nonatomic) CLDeviceOrientation headingOrientation API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+@property(assign, nonatomic) CLDeviceOrientation headingOrientation API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  heading
@@ -328,7 +332,7 @@
  *  Discussion:
  *      Returns the latest heading update received, or nil if none is available.
  */
-@property(readonly, nonatomic, copy, nullable) CLHeading *heading API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+@property(readonly, nonatomic, copy, nullable) CLHeading *heading API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  maximumRegionMonitoringDistance
@@ -356,7 +360,15 @@
  *  Discussion:
  *       Retrieve a set of objects representing the regions for which this location manager is actively providing ranging.
  */
-@property (readonly, nonatomic, copy) NSSet<__kindof CLRegion *> *rangedRegions API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+@property (readonly, nonatomic, copy) NSSet<__kindof CLRegion *> *rangedRegions API_DEPRECATED("Use -rangedBeaconConstraints", ios(7.0, 13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+
+/*
+ *  rangedBeaconConstraints
+ *
+ *  Discussion:
+ *      Retrieve a set of beacon constraints for which this location manager is actively providing ranging.
+ */
+@property (readonly, nonatomic, copy) NSSet<CLBeaconIdentityConstraint *> *rangedBeaconConstraints API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  requestWhenInUseAuthorization
@@ -364,49 +376,53 @@
  *  Discussion:
  *      When +authorizationStatus == kCLAuthorizationStatusNotDetermined,
  *      calling this method will trigger a prompt to request "when-in-use"
- *      authorization from the user.  If possible, perform this call in response
- *      to direct user request for a location-based service so that the reason
- *      for the prompt will be clear.  Any authorization change as a result of
+ *      authorization from the user.  Any authorization change as a result of
  *      the prompt will be reflected via the usual delegate callback:
  *      -locationManager:didChangeAuthorizationStatus:.
  *
+ *      If possible, perform this call in response to direct user request for a
+ *      location-based service so that the reason for the prompt will be clear,
+ *      and the utility of a one-time grant is maximized.
+ *
  *      If received, "when-in-use" authorization grants access to the user's
- *      location via -startUpdatingLocation/-startRangingBeaconsInRegion while
- *      in the foreground.  If updates have been started when going to the
- *      background, then a status bar banner will be displayed to maintain
- *      visibility to the user, and updates will continue until stopped
- *      normally, or the app is killed by the user.
- *
- *      "When-in-use" authorization does NOT enable monitoring API on regions,
- *      significant location changes, or visits, and -startUpdatingLocation will
- *      not succeed if invoked from the background.
+ *      location via any CoreLocation API as long as your app is being actively
+ *      used by the user.  Typically this means your app must be in the
+ *      foreground.  If you start a Continuous Background Location session (see
+ *      -allowsBackgroundLocationUpdates), then CoreLocation will maintain
+ *      visibility for your app as it enters the background.  This will enable
+ *      your app to continue receiving location information even as another app
+ *      enters the foreground.  Your app will remain visible in this way until
+ *      location updates are stopped or your app is killed by the user.
  *
  *      When +authorizationStatus != kCLAuthorizationStatusNotDetermined, (ie
  *      generally after the first call) this method will do nothing.
  *
+ *      If your app is not currently in use, this method will do nothing.
+ *
  *      The NSLocationWhenInUseUsageDescription key must be specified in your
  *      Info.plist; otherwise, this method will do nothing, as your app will be
  *      assumed not to support WhenInUse authorization.
  */
-- (void)requestWhenInUseAuthorization API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos);
+- (void)requestWhenInUseAuthorization API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac);
 
 /*
  *  requestAlwaysAuthorization
  *
  *  Discussion:
  *      When +authorizationStatus == kCLAuthorizationStatusNotDetermined,
- *      calling this method will trigger a prompt to request "always"
- *      authorization from the user.  If possible, perform this call in response
- *      to direct user request for a location-based service so that the reason
- *      for the prompt will be clear.  Any authorization change as a result of
+ *      calling this method will start the process of requesting "always"
+ *      authorization from the user.  Any authorization change as a result of
  *      the prompt will be reflected via the usual delegate callback:
  *      -locationManager:didChangeAuthorizationStatus:.
  *
- *      If received, "always" authorization grants access to the user's
- *      location via any CLLocationManager API, and grants access to
- *      launch-capable monitoring API such as geofencing/region monitoring,
- *      significant location visits, etc.  Even if killed by the user, launch
- *      events triggered by monitored regions or visit patterns will cause a
+ *      If possible, perform this call in response to direct user request for a
+ *      location-based service so that the reason for the prompt will be clear,
+ *      and the utility of a one-time grant is maximized.
+ *
+ *      If received, "always" authorization grants access to the user's location
+ *      via any CLLocationManager API.  In addition, monitoring APIs may launch
+ *      your app into the background when they detect an event.  Even if killed by
+ *      the user, launch events triggered by monitoring APIs will cause a
  *      relaunch.
  *
  *      "Always" authorization presents a significant risk to user privacy, and
@@ -420,12 +436,14 @@
  *      +authorizationStatus != kCLAuthorizationStatusNotDetermined, (ie
  *      generally after the first call) this method will do nothing.
  *
+ *      If your app is not currently in use, this method will do nothing.
+ *
  *      Both the NSLocationAlwaysAndWhenInUseUsageDescription and
  *      NSLocationWhenInUseUsageDescription keys must be specified in your
  *      Info.plist; otherwise, this method will do nothing, as your app will be
  *      assumed not to support Always authorization.
  */
-- (void)requestAlwaysAuthorization API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos);
+- (void)requestAlwaysAuthorization API_AVAILABLE(ios(8.0), macos(10.15)) API_UNAVAILABLE(tvos);
 
 /*
  *  startUpdatingLocation
@@ -473,7 +491,7 @@
  *  Discussion:
  *      Start updating heading.
  */
-- (void)startUpdatingHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (void)startUpdatingHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  stopUpdatingHeading
@@ -481,7 +499,7 @@
  *  Discussion:
  *      Stop updating heading.
  */
-- (void)stopUpdatingHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (void)stopUpdatingHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  dismissHeadingCalibrationDisplay
@@ -489,7 +507,7 @@
  *  Discussion:
  *      Dismiss the heading calibration immediately.
  */
-- (void)dismissHeadingCalibrationDisplay API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (void)dismissHeadingCalibrationDisplay API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  startMonitoringSignificantLocationChanges
@@ -527,7 +545,7 @@
  *      This is done asynchronously and may not be immediately reflected in monitoredRegions.
  */
 - (void)startMonitoringForRegion:(CLRegion *)region
-                 desiredAccuracy:(CLLocationAccuracy)accuracy API_DEPRECATED_WITH_REPLACEMENT("-startMonitoringForRegion:", ios(4.0, 6.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+                 desiredAccuracy:(CLLocationAccuracy)accuracy API_DEPRECATED_WITH_REPLACEMENT("-startMonitoringForRegion:", ios(4.0, 6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  stopMonitoringForRegion:
@@ -569,7 +587,7 @@
  *  Discussion:
  *      Start calculating ranges for beacons in the specified region.
  */
-- (void)startRangingBeaconsInRegion:(CLBeaconRegion *)region API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (void)startRangingBeaconsInRegion:(CLBeaconRegion *)region API_DEPRECATED("Use -startRangingBeaconsSatisfyingConstraint:", ios(7.0, 13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  stopRangingBeaconsInRegion:
@@ -577,7 +595,25 @@
  *  Discussion:
  *      Stop calculating ranges for the specified region.
  */
-- (void)stopRangingBeaconsInRegion:(CLBeaconRegion *)region API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (void)stopRangingBeaconsInRegion:(CLBeaconRegion *)region API_DEPRECATED("Use -stopRangingBeaconsSatisfyingConstraint:", ios(7.0, 13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+
+/*
+ *  startRangingBeaconsSatisfyingConstraint:
+ *
+ *  Discussion:
+ *      Start producing ranging measurements for beacons that satisfy
+ *      the provided constraint.  Ranging will continue until you pass
+ *      an equivalent constraint to stopRangingBeaconsSatisfyingConstraint:.
+ */
+- (void)startRangingBeaconsSatisfyingConstraint:(CLBeaconIdentityConstraint *)constraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+
+/*
+ *  stopRangingBeaconsSatisfyingConstraint:
+ *
+ *  Discussion:
+ *      Stop an earlier beacon ranging request.  See startRangingBeaconsSatisfyingConstraint:.
+ */
+- (void)stopRangingBeaconsSatisfyingConstraint:(CLBeaconIdentityConstraint *)constraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *	allowDeferredLocationUpdatesUntilTraveled:timeout:
@@ -614,7 +650,7 @@
  *		criteria have not been met.
  */
 - (void)allowDeferredLocationUpdatesUntilTraveled:(CLLocationDistance)distance
-					  timeout:(NSTimeInterval)timeout API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+					  timeout:(NSTimeInterval)timeout API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *	disallowDeferredLocationUpdates
@@ -623,7 +659,7 @@
  *		Disallow deferred location updates if previously enabled. Any outstanding
  *		updates will be sent and regular location updates will resume.
  */
-- (void)disallowDeferredLocationUpdates API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (void)disallowDeferredLocationUpdates API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  deferredLocationUpdatesAvailable
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h	2018-10-19 17:06:28.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h	2019-06-01 16:49:35.000000000 -0400
@@ -63,7 +63,7 @@
  *    Invoked when a new heading is available.
  */
 - (void)locationManager:(CLLocationManager *)manager
-       didUpdateHeading:(CLHeading *)newHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+       didUpdateHeading:(CLHeading *)newHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  locationManagerShouldDisplayHeadingCalibration:
@@ -72,7 +72,7 @@
  *    Invoked when a new heading is available. Return YES to display heading calibration info. The display 
  *    will remain until heading is calibrated, unless dismissed early via dismissHeadingCalibrationDisplay.
  */
-- (BOOL)locationManagerShouldDisplayHeadingCalibration:(CLLocationManager *)manager  API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (BOOL)locationManagerShouldDisplayHeadingCalibration:(CLLocationManager *)manager  API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  locationManager:didDetermineState:forRegion:
@@ -95,7 +95,8 @@
  *    by the device.
  */
 - (void)locationManager:(CLLocationManager *)manager
-	didRangeBeacons:(NSArray<CLBeacon *> *)beacons inRegion:(CLBeaconRegion *)region API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+		didRangeBeacons:(NSArray<CLBeacon *> *)beacons
+			   inRegion:(CLBeaconRegion *)region API_DEPRECATED_WITH_REPLACEMENT("Use locationManager:didRangeBeacons:satisfyingConstraint:", ios(7.0, 13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  locationManager:rangingBeaconsDidFailForRegion:withError:
@@ -104,8 +105,16 @@
  *    Invoked when an error has occurred ranging beacons in a region. Error types are defined in "CLError.h".
  */
 - (void)locationManager:(CLLocationManager *)manager
-	rangingBeaconsDidFailForRegion:(CLBeaconRegion *)region
-	withError:(NSError *)error API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+rangingBeaconsDidFailForRegion:(CLBeaconRegion *)region
+			  withError:(NSError *)error API_DEPRECATED_WITH_REPLACEMENT("Use locationManager:didFailRangingBeaconsForConstraint:error:", ios(7.0, 13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+
+- (void)locationManager:(CLLocationManager *)manager
+		didRangeBeacons:(NSArray<CLBeacon *> *)beacons
+   satisfyingConstraint:(CLBeaconIdentityConstraint *)beaconConstraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+
+- (void)locationManager:(CLLocationManager *)manager
+didFailRangingBeaconsForConstraint:(CLBeaconIdentityConstraint *)beaconConstraint
+				  error:(NSError *)error API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  locationManager:didEnterRegion:
@@ -167,7 +176,7 @@
  *  Discussion:
  *    Invoked when location updates are automatically paused.
  */
-- (void)locationManagerDidPauseLocationUpdates:(CLLocationManager *)manager API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (void)locationManagerDidPauseLocationUpdates:(CLLocationManager *)manager API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  Discussion:
@@ -176,7 +185,7 @@
  *    In the event that your application is terminated while suspended, you will
  *	  not receive this notification.
  */
-- (void)locationManagerDidResumeLocationUpdates:(CLLocationManager *)manager API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (void)locationManagerDidResumeLocationUpdates:(CLLocationManager *)manager API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  locationManager:didFinishDeferredUpdatesWithError:
@@ -200,7 +209,7 @@
  *    a location, if visit monitoring is currently started (possibly from a
  *    prior launch).
  */
-- (void)locationManager:(CLLocationManager *)manager didVisit:(CLVisit *)visit API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+- (void)locationManager:(CLLocationManager *)manager didVisit:(CLVisit *)visit API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h	2018-10-16 01:39:08.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h	2019-06-02 01:38:54.000000000 -0400
@@ -23,7 +23,7 @@
  *    Represents placemark data for a geographic location. Placemark data can be
  *    information such as the country, state, city, and street address.
  */
-
+CL_EXTERN
 API_AVAILABLE(macos(10.8), ios(5.0))
 @interface CLPlacemark : NSObject <NSCopying, NSSecureCoding>
 {
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h	2019-03-14 06:23:23.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h	2019-06-02 01:38:54.000000000 -0400
@@ -47,6 +47,7 @@
  *  Discussion:
  *    A logical area.
  */
+CL_EXTERN
 API_AVAILABLE(macos(10.7), ios(4.0))
 @interface CLRegion : NSObject <NSCopying, NSSecureCoding>
 {
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLVisit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLVisit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLVisit.h	2018-10-16 01:39:08.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLVisit.h	2019-06-02 01:41:25.000000000 -0400
@@ -20,7 +20,8 @@
  *    An instance of this class represents a possibly open-ended event
  *    during which the device was at the specified coordinate.
  */
-API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos)
+CL_EXTERN
+API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos)
 @interface CLVisit : NSObject <NSSecureCoding, NSCopying>
 
 /*
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.apinotes /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.apinotes	2018-10-08 13:34:19.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.apinotes	2019-05-30 00:52:02.000000000 -0400
@@ -5,6 +5,22 @@
   Properties:
   - Name: ISOcountryCode
     SwiftName: isoCountryCode
+- Name: CLBeaconIdentityConstraint
+  Properties:
+  - Name: major
+    PropertyKind: Instance
+    SwiftPrivate: true
+  - Name: minor
+    PropertyKind: Instance
+    SwiftPrivate: true
+- Name: CLLocationManager
+  Methods:
+  - Selector: "startRangingBeaconsSatisfyingConstraint:"
+    MethodKind: Instance
+    SwiftName: "startRangingBeacons(satisfying:)"
+  - Selector: "stopRangingBeaconsSatisfyingConstraint:"
+    MethodKind: Instance
+    SwiftName: "stopRangingBeacons(satisfying:)"
 Protocols:
 - Name: CLLocationManagerDelegate
   Methods:
@@ -20,6 +36,12 @@
   - Selector: 'locationManager:didChangeAuthorizationStatus:'
     SwiftName: 'locationManager(_:didChangeAuthorization:)'
     MethodKind: Instance
+  - Selector: 'locationManager:didRangeBeacons:satisfyingConstraint:'
+    SwiftName: 'locationManager(_:didRange:satisfying:)'
+    MethodKind: Instance
+  - Selector: 'locationManager:didFailRangingBeaconsForConstraint:error:'
+    SwiftName: 'locationManager(_:didFailRangingFor:error:)'
+    MethodKind: Instance
 Tags:
 - Name: CLError
   NSErrorDomain: kCLErrorDomain
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.h	2018-10-16 01:39:08.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.h	2019-06-02 01:38:54.000000000 -0400
@@ -20,6 +20,7 @@
 #import <CoreLocation/CLRegion.h>
 #import <CoreLocation/CLCircularRegion.h>
 #import <CoreLocation/CLBeaconRegion.h>
+#import <CoreLocation/CLBeaconIdentityConstraint.h>
 #import <CoreLocation/CLHeading.h>
 #import <CoreLocation/CLLocation.h>
 #import <CoreLocation/CLLocationManager.h>

```