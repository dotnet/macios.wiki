#CoreLocation.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLGeocoder.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLGeocoder.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLGeocoder.h	2016-08-07 00:39:46.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLGeocoder.h	2017-05-24 23:24:02.000000000 -0400
@@ -14,6 +14,7 @@
 @class CLRegion;
 @class CLPlacemark;
 @class CLGeocoderInternal;
+@class CNPostalAddress;
 
 // geocoding handler, CLPlacemarks are provided in order of most confident to least confident
 typedef void (^CLGeocodeCompletionHandler)(NSArray< CLPlacemark *> * __nullable placemarks, NSError * __nullable error);
@@ -29,18 +30,25 @@
 
 // reverse geocode requests
 - (void)reverseGeocodeLocation:(CLLocation *)location completionHandler:(CLGeocodeCompletionHandler)completionHandler;
+- (void)reverseGeocodeLocation:(CLLocation *)location preferredLocale:(nullable NSLocale *)locale completionHandler:(CLGeocodeCompletionHandler)completionHandler API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 // forward geocode requests
 // geocodeAddressDictionary:completionHandler: takes an address dictionary as defined by the AddressBook framework.
 // You can obtain an address dictionary from an ABPerson by retrieving the kABPersonAddressProperty property.
 // Alternately, one can be constructed using the kABPersonAddress* keys defined in <AddressBook/ABPerson.h>.
 
-- (void)geocodeAddressDictionary:(NSDictionary *)addressDictionary completionHandler:(CLGeocodeCompletionHandler)completionHandler;
+- (void)geocodeAddressDictionary:(NSDictionary *)addressDictionary completionHandler:(CLGeocodeCompletionHandler)completionHandler API_DEPRECATED("Use -geocodePostalAddress:completionHandler:", macos(10.8, 10.13), ios(5.0, 11.0), watchos(1.0, 4.0));
 - (void)geocodeAddressString:(NSString *)addressString completionHandler:(CLGeocodeCompletionHandler)completionHandler;
 - (void)geocodeAddressString:(NSString *)addressString inRegion:(nullable CLRegion *)region completionHandler:(CLGeocodeCompletionHandler)completionHandler;
+- (void)geocodeAddressString:(NSString *)addressString inRegion:(nullable CLRegion *)region preferredLocale:(nullable NSLocale *)locale completionHandler:(CLGeocodeCompletionHandler)completionHandler API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 - (void)cancelGeocode;
 
 @end
 
+@interface CLGeocoder (ContactsAdditions)
+- (void)geocodePostalAddress:(CNPostalAddress *)postalAddress completionHandler:(CLGeocodeCompletionHandler)completionHandler API_AVAILABLE(ios(11.0), macos(10.13), watchos(4.0)) API_UNAVAILABLE(tvos);
+- (void)geocodePostalAddress:(CNPostalAddress *)postalAddress preferredLocale:(nullable NSLocale *)locale completionHandler:(CLGeocodeCompletionHandler)completionHandler API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0)) API_UNAVAILABLE(tvos);
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2016-09-23 19:19:31.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2017-05-24 23:52:38.000000000 -0400
@@ -262,7 +262,7 @@
  *      See -requestWhenInUseAuthorization and -requestAlwaysAuthorization for
  *      more details on possible authorization values.
  */
-@property(assign, nonatomic) BOOL allowsBackgroundLocationUpdates __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_9_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+@property(assign, nonatomic) BOOL allowsBackgroundLocationUpdates __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_9_0) __TVOS_PROHIBITED;
 
 /*
  *  location
@@ -363,9 +363,10 @@
  *      When +authorizationStatus != kCLAuthorizationStatusNotDetermined, (ie
  *      generally after the first call) this method will do nothing.
  *
- *      If the NSLocationWhenInUseUsageDescription key is not specified in your
- *      Info.plist, this method will do nothing, as your app will be assumed not
- *      to support WhenInUse authorization.
+ *      Either the NSLocationAlwaysAndWhenInUseUsageDescription key or the
+ *      NSLocationWhenInUseUsageDescription key must be specified in your
+ *      Info.plist; otherwise, this method will do nothing, as your app will be
+ *      assumed not to support WhenInUse authorization.
  */
 - (void)requestWhenInUseAuthorization __OSX_AVAILABLE_STARTING(__MAC_NA, __IPHONE_8_0);
 
@@ -384,7 +385,7 @@
  *      If received, "always" authorization grants access to the user's
  *      location via any CLLocationManager API, and grants access to
  *      launch-capable monitoring API such as geofencing/region monitoring,
- *      significante location visits, etc.  Even if killed by the user, launch
+ *      significant location visits, etc.  Even if killed by the user, launch
  *      events triggered by monitored regions or visit patterns will cause a
  *      relaunch.
  *
@@ -393,12 +394,16 @@
  *      is genuinely required.  Do not call +requestAlwaysAuthorization unless
  *      you think users will thank you for doing so.
  *
- *      When +authorizationStatus != kCLAuthorizationStatusNotDetermined, (ie
+ *      An application which currently has "when-in-use" authorization and has
+ *      never before requested "always" authorization may use this method to
+ *      request "always" authorization one time only.  Otherwise, if
+ *      +authorizationStatus != kCLAuthorizationStatusNotDetermined, (ie
  *      generally after the first call) this method will do nothing.
  *
- *      If the NSLocationAlwaysUsageDescription key is not specified in your
- *      Info.plist, this method will do nothing, as your app will be assumed not
- *      to support Always authorization.
+ *      Either the NSLocationAlwaysAndWhenInUseUsageDescription key or both the
+ *      NSLocationAlwaysUsageDescription and NSLocationWhenInUseUsageDescription
+ *      keys must be specified in your Info.plist; otherwise, this method will do
+ *      nothing, as your app will be assumed not to support Always authorization.
  */
 - (void)requestAlwaysAuthorization __OSX_AVAILABLE_STARTING(__MAC_NA, __IPHONE_8_0) __TVOS_PROHIBITED;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h	2016-08-07 00:39:46.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h	2017-05-24 23:24:02.000000000 -0400
@@ -13,6 +13,8 @@
 @class CLLocation;
 @class CLRegion;
 @class CLPlacemarkInternal;
+@class CNPostalAddress;
+
 
 /*
  *  CLPlacemark
@@ -68,7 +70,7 @@
  *    This dictionary can be formatted as an address using ABCreateStringWithAddressDictionary,
  *    defined in the AddressBookUI framework.
  */
-@property (nonatomic, readonly, copy, nullable) NSDictionary *addressDictionary;
+@property (nonatomic, readonly, copy, nullable) NSDictionary *addressDictionary API_DEPRECATED("Use @properties", macos(10.8, 10.13), ios(5.0, 11.0), watchos(1.0, 4.0));
 
 // address dictionary properties
 @property (nonatomic, readonly, copy, nullable) NSString *name; // eg. Apple Inc.
@@ -86,4 +88,8 @@
 @property (nonatomic, readonly, copy, nullable) NSArray<NSString *> *areasOfInterest; // eg. Golden Gate Park
 @end
 
+@interface CLPlacemark (ContactsAdditions)
+@property (nonatomic, nullable, readonly) CNPostalAddress *postalAddress API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0)) API_UNAVAILABLE(tvos);
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CoreLocation.apinotes	2017-05-24 23:24:02.000000000 -0400
@@ -0,0 +1,25 @@
+---
+Name: CoreLocation
+Classes:
+- Name: CLPlacemark
+  Properties:
+  - Name: ISOcountryCode
+    SwiftName: isoCountryCode
+Protocols:
+- Name: CLLocationManagerDelegate
+  Methods:
+  - Selector: 'locationManager:didUpdateLocations:'
+    SwiftName: 'locationManager(_:didUpdateLocations:)'
+    MethodKind: Instance
+  - Selector: 'locationManager:didUpdateHeading:'
+    SwiftName: 'locationManager(_:didUpdateHeading:)'
+    MethodKind: Instance
+  - Selector: 'locationManager:didEnterRegion:'
+    SwiftName: 'locationManager(_:didEnterRegion:)'
+    MethodKind: Instance
+  - Selector: 'locationManager:didChangeAuthorizationStatus:'
+    SwiftName: 'locationManager(_:didChangeAuthorization:)'
+    MethodKind: Instance
+Tags:
+- Name: CLError
+  NSErrorDomain: kCLErrorDomain

```