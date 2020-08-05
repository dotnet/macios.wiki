#CoreLocation.framework
https://github.com/xamarin/xamarin-macios/pull/9281

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h	2020-07-01 15:09:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h	2020-07-17 21:43:11.000000000 -0400
@@ -127,7 +127,7 @@
  *    locations your app would have received if the user had decided
  *    not to grant your app authorization for precise location.
  */
-CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyReduced API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyReduced API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0), tvos(14.0));
 
 /*
  *  CLLocationDistanceMax
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2020-07-06 00:32:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2020-07-17 06:24:40.000000000 -0400
@@ -193,7 +193,7 @@
  *  Discussion:
  *      Returns the current authorization status of the calling application.
  */
-- (CLAuthorizationStatus)authorizationStatus API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+- (CLAuthorizationStatus)authorizationStatus API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0), tvos(14.0));
 
 /*
  *  authorizationStatus
@@ -201,9 +201,9 @@
  *  Discussion:
  *      Deprecated.  Use the instance property authorizationStatus instead.
  */
-+ (CLAuthorizationStatus)authorizationStatus API_DEPRECATED_WITH_REPLACEMENT("-authorizationStatus", ios(4.2, 14.0), macos(10.7, 10.16), watchos(1.0, 7.0), tvos(9.0, 14.0));
++ (CLAuthorizationStatus)authorizationStatus API_DEPRECATED_WITH_REPLACEMENT("-authorizationStatus", ios(4.2, 14.0), macos(10.7, 11.0), watchos(1.0, 7.0), tvos(9.0, 14.0));
 
-@property (nonatomic, readonly, getter=isAuthorizedForPreciseLocation) BOOL authorizedForPreciseLocation API_DEPRECATED_WITH_REPLACEMENT("-accuracyAuthorization", ios(14.0, 14.0), macos(10.16, 10.16), watchos(7.0, 7.0), tvos(14.0, 14.0));
+@property (nonatomic, readonly, getter=isAuthorizedForPreciseLocation) BOOL authorizedForPreciseLocation API_DEPRECATED_WITH_REPLACEMENT("-accuracyAuthorization", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0), tvos(14.0, 14.0));
 
 /*
  *  accuracyAuthorization
@@ -217,7 +217,7 @@
  *      location information cannot be received even when accuracyAuthorization is
  *      CLAccuracyAuthorizationFullAccuracy.
  */
-@property (nonatomic, readonly) CLAccuracyAuthorization accuracyAuthorization API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+@property (nonatomic, readonly) CLAccuracyAuthorization accuracyAuthorization API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0), tvos(14.0));
 
 @property(weak, nonatomic, nullable) id<CLLocationManagerDelegate> delegate;
 
@@ -239,7 +239,7 @@
  *
  *      Deprecated.  Set the purpose string in Info.plist using key NSLocationUsageDescription.
  */
-@property(copy, nonatomic, nullable) NSString *purpose API_DEPRECATED("Set the purpose string in Info.plist using key NSLocationUsageDescription", ios(3.2, 6.0), macos(10.7, 10.16)) API_UNAVAILABLE(watchos, tvos);
+@property(copy, nonatomic, nullable) NSString *purpose API_DEPRECATED("Set the purpose string in Info.plist using key NSLocationUsageDescription", ios(3.2, 6.0), macos(10.7, 11.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *	activityType
@@ -535,7 +535,7 @@
  *      callbacks occur.  That is, it will be called on the runloop where the
  *      CLLocationManager was originally initialized.
  */
-- (void)requestTemporaryFullAccuracyAuthorizationWithPurposeKey:(NSString *)purposeKey completion:(void(^ _Nullable)(NSError * _Nullable))completion API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+- (void)requestTemporaryFullAccuracyAuthorizationWithPurposeKey:(NSString *)purposeKey completion:(void(^ _Nullable)(NSError * _Nullable))completion API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0), tvos(14.0));
 
 /*
  *  requestTemporaryFullAccuracyAuthorizationWithPurposeKey:
@@ -545,10 +545,10 @@
  *      which doesn't take a completion block.  This is equivalent to passing in a nil
  *      completion block.
  */
-- (void)requestTemporaryFullAccuracyAuthorizationWithPurposeKey:(NSString *)purposeKey API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+- (void)requestTemporaryFullAccuracyAuthorizationWithPurposeKey:(NSString *)purposeKey API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0), tvos(14.0));
 
-- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey completion:(void(^ _Nullable)(NSError * _Nullable))completion API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:completion:", ios(14.0, 14.0), macos(10.16, 10.16), watchos(7.0, 7.0), tvos(14.0, 14.0));
-- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:", ios(14.0, 14.0), macos(10.16, 10.16), watchos(7.0, 7.0), tvos(14.0, 14.0));
+- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey completion:(void(^ _Nullable)(NSError * _Nullable))completion API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:completion:", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0), tvos(14.0, 14.0));
+- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0), tvos(14.0, 14.0));
 
 /*
  *  startUpdatingLocation
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h	2020-07-01 15:10:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h	2020-07-16 19:35:09.000000000 -0400
@@ -161,7 +161,7 @@
  *  Discussion:
  *    Invoked when the authorization status changes for this application.
  */
-- (void)locationManager:(CLLocationManager *)manager didChangeAuthorizationStatus:(CLAuthorizationStatus)status API_DEPRECATED_WITH_REPLACEMENT("-locationManagerDidChangeAuthorization:", ios(4.2, 14.0), macos(10.7, 10.16), watchos(1.0, 7.0), tvos(9.0, 14.0));
+- (void)locationManager:(CLLocationManager *)manager didChangeAuthorizationStatus:(CLAuthorizationStatus)status API_DEPRECATED_WITH_REPLACEMENT("-locationManagerDidChangeAuthorization:", ios(4.2, 14.0), macos(10.7, 11.0), watchos(1.0, 7.0), tvos(9.0, 14.0));
 
 /*
  *  locationManagerDidChangeAuthorization:
@@ -170,7 +170,7 @@
  *    Invoked when either the authorizationStatus or
  *    accuracyAuthorization properties change
  */
-- (void)locationManagerDidChangeAuthorization:(CLLocationManager *)manager API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+- (void)locationManagerDidChangeAuthorization:(CLLocationManager *)manager API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0), tvos(14.0));
 
 /*
  *  locationManager:didStartMonitoringForRegion:

```