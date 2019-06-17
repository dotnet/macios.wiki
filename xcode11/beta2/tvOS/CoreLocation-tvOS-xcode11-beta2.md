#CoreLocation.framework

``` diff
diff -ruN /tmp/67513-15552/CoreLocation.framework/Headers/CLError.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h
--- /tmp/67513-15552/CoreLocation.framework/Headers/CLError.h	2019-06-17 14:08:03.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h	2019-06-13 23:51:17.000000000 -0400
@@ -45,6 +45,6 @@
  *    When an error with code kCLErrorRegionMonitoringResponseDelayed is received, this key may be populated
  *    in the userInfo dictionary.  The value is a CLRegion that the location service can more effectively monitor.
  */
-CL_EXTERN NSString *const kCLErrorUserInfoAlternateRegionKey API_AVAILABLE(macos(10.7), ios(5.0)) API_UNAVAILABLE(watchos, tvos);
+CL_EXTERN NSString *const kCLErrorUserInfoAlternateRegionKey NS_AVAILABLE(10_7, 5_0) API_UNAVAILABLE(watchos, tvos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/67513-15552/CoreLocation.framework/Headers/CLLocationManager+CLVisitExtensions.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager+CLVisitExtensions.h
--- /tmp/67513-15552/CoreLocation.framework/Headers/CLLocationManager+CLVisitExtensions.h	2019-06-17 14:08:03.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager+CLVisitExtensions.h	2019-06-13 23:51:17.000000000 -0400
@@ -26,7 +26,7 @@
  *    Detected visits are sent to the delegate's -locationManager:didVisit:
  *    method.
  */
-- (void)startMonitoringVisits NS_AVAILABLE(NA, 8_0) API_UNAVAILABLE(watchos, tvos);
+- (void)startMonitoringVisits API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  stopMonitoringVisits
@@ -38,7 +38,7 @@
  *    Note that stopping and starting are asynchronous operations and may not
  *    immediately reflect in delegate callback patterns.
  */
-- (void)stopMonitoringVisits NS_AVAILABLE(NA, 8_0) API_UNAVAILABLE(watchos, tvos);
+- (void)stopMonitoringVisits API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 @end
 
diff -ruN /tmp/67513-15552/CoreLocation.framework/Headers/CLLocationManager.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h
--- /tmp/67513-15552/CoreLocation.framework/Headers/CLLocationManager.h	2019-06-17 14:08:03.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2019-06-14 04:58:16.000000000 -0400
@@ -169,7 +169,7 @@
  *      Determines whether the device supports ranging.
  *      If NO, all attempts to range beacons will fail.
  */
-+ (BOOL)isRangingAvailable API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
++ (BOOL)isRangingAvailable API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  authorizationStatus
@@ -209,7 +209,7 @@
  *		the determination of when location updates may be automatically paused.
  *		By default, CLActivityTypeOther is used.
  */
-@property(assign, nonatomic) CLActivityType activityType API_AVAILABLE(ios(6.0), watchos(4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(tvos);
+@property(assign, nonatomic) CLActivityType activityType API_AVAILABLE(ios(6.0), watchos(4.0)) API_UNAVAILABLE(tvos, macos);
 
 /*
  *  distanceFilter
@@ -241,7 +241,7 @@
  *		Specifies that location updates may automatically be paused when possible.
  *		By default, this is YES for applications linked against iOS 6.0 or later.
  */
-@property(assign, nonatomic) BOOL pausesLocationUpdatesAutomatically API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+@property(assign, nonatomic) BOOL pausesLocationUpdatesAutomatically API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  allowsBackgroundLocationUpdates
@@ -267,7 +267,7 @@
  *      See -requestWhenInUseAuthorization and -requestAlwaysAuthorization for
  *      more details on possible authorization values.
  */
-@property(assign, nonatomic) BOOL allowsBackgroundLocationUpdates API_AVAILABLE(ios(9.0), watchos(4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(tvos);
+@property(assign, nonatomic) BOOL allowsBackgroundLocationUpdates API_AVAILABLE(ios(9.0), watchos(4.0)) API_UNAVAILABLE(tvos, macos);
 
 /*
  *  showsBackgroundLocationIndicator
@@ -287,7 +287,7 @@
  *
  *      The default value of this property is NO.
  */
-@property(assign, nonatomic) BOOL showsBackgroundLocationIndicator API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+@property(assign, nonatomic) BOOL showsBackgroundLocationIndicator API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  location
@@ -313,7 +313,7 @@
  *      be notified of updates less than the stated filter value. Pass in kCLHeadingFilterNone to be
  *      notified of all updates. By default, 1 degree is used.
  */
-@property(assign, nonatomic) CLLocationDegrees headingFilter API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+@property(assign, nonatomic) CLLocationDegrees headingFilter API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  headingOrientation
@@ -324,7 +324,7 @@
  *      CLDeviceOrientationFaceDown are ignored.
  *      
  */
-@property(assign, nonatomic) CLDeviceOrientation headingOrientation API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+@property(assign, nonatomic) CLDeviceOrientation headingOrientation API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  heading
@@ -332,7 +332,7 @@
  *  Discussion:
  *      Returns the latest heading update received, or nil if none is available.
  */
-@property(readonly, nonatomic, copy, nullable) CLHeading *heading API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+@property(readonly, nonatomic, copy, nullable) CLHeading *heading API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  maximumRegionMonitoringDistance
@@ -368,7 +368,7 @@
  *  Discussion:
  *      Retrieve a set of beacon constraints for which this location manager is actively providing ranging.
  */
-@property (readonly, nonatomic, copy) NSSet<CLBeaconIdentityConstraint *> *rangedBeaconConstraints API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+@property (readonly, nonatomic, copy) NSSet<CLBeaconIdentityConstraint *> *rangedBeaconConstraints API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  requestWhenInUseAuthorization
@@ -403,7 +403,7 @@
  *      Info.plist; otherwise, this method will do nothing, as your app will be
  *      assumed not to support WhenInUse authorization.
  */
-- (void)requestWhenInUseAuthorization API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac);
+- (void)requestWhenInUseAuthorization API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos);
 
 /*
  *  requestAlwaysAuthorization
@@ -491,7 +491,7 @@
  *  Discussion:
  *      Start updating heading.
  */
-- (void)startUpdatingHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (void)startUpdatingHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  stopUpdatingHeading
@@ -499,7 +499,7 @@
  *  Discussion:
  *      Stop updating heading.
  */
-- (void)stopUpdatingHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (void)stopUpdatingHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  dismissHeadingCalibrationDisplay
@@ -507,7 +507,7 @@
  *  Discussion:
  *      Dismiss the heading calibration immediately.
  */
-- (void)dismissHeadingCalibrationDisplay API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (void)dismissHeadingCalibrationDisplay API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  startMonitoringSignificantLocationChanges
@@ -605,7 +605,7 @@
  *      the provided constraint.  Ranging will continue until you pass
  *      an equivalent constraint to stopRangingBeaconsSatisfyingConstraint:.
  */
-- (void)startRangingBeaconsSatisfyingConstraint:(CLBeaconIdentityConstraint *)constraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (void)startRangingBeaconsSatisfyingConstraint:(CLBeaconIdentityConstraint *)constraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  stopRangingBeaconsSatisfyingConstraint:
@@ -613,7 +613,7 @@
  *  Discussion:
  *      Stop an earlier beacon ranging request.  See startRangingBeaconsSatisfyingConstraint:.
  */
-- (void)stopRangingBeaconsSatisfyingConstraint:(CLBeaconIdentityConstraint *)constraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (void)stopRangingBeaconsSatisfyingConstraint:(CLBeaconIdentityConstraint *)constraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *	allowDeferredLocationUpdatesUntilTraveled:timeout:
@@ -650,7 +650,7 @@
  *		criteria have not been met.
  */
 - (void)allowDeferredLocationUpdatesUntilTraveled:(CLLocationDistance)distance
-					  timeout:(NSTimeInterval)timeout API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+                                          timeout:(NSTimeInterval)timeout API_DEPRECATED("You can remove calls to this method", ios(6.0, 13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *	disallowDeferredLocationUpdates
@@ -659,7 +659,7 @@
  *		Disallow deferred location updates if previously enabled. Any outstanding
  *		updates will be sent and regular location updates will resume.
  */
-- (void)disallowDeferredLocationUpdates API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (void)disallowDeferredLocationUpdates API_DEPRECATED("You can remove calls to this method", ios(6.0, 13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  deferredLocationUpdatesAvailable
@@ -667,7 +667,7 @@
  *  Discussion:
  *      Returns YES if the device supports deferred location updates, otherwise NO.
  */
-+ (BOOL)deferredLocationUpdatesAvailable API_AVAILABLE(ios(6.0), macos(10.9)) API_UNAVAILABLE(watchos, tvos);
++ (BOOL)deferredLocationUpdatesAvailable API_DEPRECATED("You can remove calls to this method", ios(6.0, 13.0), macos(10.9, 10.15)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /tmp/67513-15552/CoreLocation.framework/Headers/CLLocationManagerDelegate.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h
--- /tmp/67513-15552/CoreLocation.framework/Headers/CLLocationManagerDelegate.h	2019-06-17 14:08:03.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h	2019-06-13 23:53:37.000000000 -0400
@@ -63,7 +63,7 @@
  *    Invoked when a new heading is available.
  */
 - (void)locationManager:(CLLocationManager *)manager
-       didUpdateHeading:(CLHeading *)newHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+       didUpdateHeading:(CLHeading *)newHeading API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  locationManagerShouldDisplayHeadingCalibration:
@@ -72,7 +72,7 @@
  *    Invoked when a new heading is available. Return YES to display heading calibration info. The display 
  *    will remain until heading is calibrated, unless dismissed early via dismissHeadingCalibrationDisplay.
  */
-- (BOOL)locationManagerShouldDisplayHeadingCalibration:(CLLocationManager *)manager  API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (BOOL)locationManagerShouldDisplayHeadingCalibration:(CLLocationManager *)manager  API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  locationManager:didDetermineState:forRegion:
@@ -110,11 +110,11 @@
 
 - (void)locationManager:(CLLocationManager *)manager
 		didRangeBeacons:(NSArray<CLBeacon *> *)beacons
-   satisfyingConstraint:(CLBeaconIdentityConstraint *)beaconConstraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+   satisfyingConstraint:(CLBeaconIdentityConstraint *)beaconConstraint API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 - (void)locationManager:(CLLocationManager *)manager
 didFailRangingBeaconsForConstraint:(CLBeaconIdentityConstraint *)beaconConstraint
-				  error:(NSError *)error API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+				  error:(NSError *)error API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  locationManager:didEnterRegion:
@@ -176,7 +176,7 @@
  *  Discussion:
  *    Invoked when location updates are automatically paused.
  */
-- (void)locationManagerDidPauseLocationUpdates:(CLLocationManager *)manager API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (void)locationManagerDidPauseLocationUpdates:(CLLocationManager *)manager API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  Discussion:
@@ -185,7 +185,7 @@
  *    In the event that your application is terminated while suspended, you will
  *	  not receive this notification.
  */
-- (void)locationManagerDidResumeLocationUpdates:(CLLocationManager *)manager API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (void)locationManagerDidResumeLocationUpdates:(CLLocationManager *)manager API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /*
  *  locationManager:didFinishDeferredUpdatesWithError:
@@ -209,7 +209,7 @@
  *    a location, if visit monitoring is currently started (possibly from a
  *    prior launch).
  */
-- (void)locationManager:(CLLocationManager *)manager didVisit:(CLVisit *)visit API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos);
+- (void)locationManager:(CLLocationManager *)manager didVisit:(CLVisit *)visit API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 @end
 
diff -ruN /tmp/67513-15552/CoreLocation.framework/Headers/CLPlacemark.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h
--- /tmp/67513-15552/CoreLocation.framework/Headers/CLPlacemark.h	2019-06-17 14:08:03.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h	2019-06-13 23:51:17.000000000 -0400
@@ -61,7 +61,7 @@
  *  Discussion:
  *		Returns the time zone associated with the placemark.
  */
-@property (nonatomic, readonly, copy, nullable) NSTimeZone *timeZone API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, readonly, copy, nullable) NSTimeZone *timeZone NS_AVAILABLE(10_11,9_0);
 
 /*
  *  addressDictionary
diff -ruN /tmp/67513-15552/CoreLocation.framework/Headers/CLVisit.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLVisit.h
--- /tmp/67513-15552/CoreLocation.framework/Headers/CLVisit.h	2019-06-17 14:08:03.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLVisit.h	2019-06-13 23:51:17.000000000 -0400
@@ -21,7 +21,7 @@
  *    during which the device was at the specified coordinate.
  */
 CL_EXTERN
-API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac) API_UNAVAILABLE(watchos, tvos)
+API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(watchos, tvos, macos)
 @interface CLVisit : NSObject <NSSecureCoding, NSCopying>
 
 /*

```