#CoreLocation.framework
https://github.com/xamarin/xamarin-macios/pull/9281

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2020-07-17 06:24:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2020-07-31 13:11:24.000000000 -0400
@@ -95,16 +95,31 @@
  *	CLActivityType
  *
  *  Discussion:
- *		Enumerates the different possible activity types. This currently
- *		affects behavior such as the determination of when location updates
- *		may be automatically paused.
+ *		Expected user activity for the lifetime of the corresponding CLLocationManager instance.
+ *		Used to optimize the positioning experience delivered to this CLLocationManager instance
+ *		for the expected activity.
  */
 typedef NS_ENUM(NSInteger, CLActivityType) {
-    CLActivityTypeOther = 1,
-    CLActivityTypeAutomotiveNavigation,	// for automotive navigation
-    CLActivityTypeFitness,				// includes any pedestrian activities
-    CLActivityTypeOtherNavigation, 		// for other navigation cases (excluding pedestrian navigation), e.g. navigation for boats, trains, or planes
+    CLActivityTypeOther = 1,			// positioning in activities that are not covered by one of
+										// the other activity types.  Includes activities without a
+										// specific user intention; for example, positioning while
+										// the user sits on a bench interacting with the device
+
+    CLActivityTypeAutomotiveNavigation,	// positioning in an automobile following a road network
+
+    CLActivityTypeFitness,				// positioning in dedicated fitness sessions, e.g. walking
+										// workouts, running workouts, cycling workouts, etc.
+
+    CLActivityTypeOtherNavigation, 		// positioning for transportation that does not or may not
+										// adhere to roads such as cycling, scooters, trains, boats
+										// and off-road vehicles; also for positioning indoors and
+										// outdoors that isn’t tied to a dedicated fitness session,
+										// e.g. walking
+
     CLActivityTypeAirborne API_AVAILABLE(ios(12.0), macos(10.14), tvos(12.0), watchos(5.0)),
+										// positioning for activities in the air, e.g. flying in an
+										// airplane or helicopter, paragliding, flying on a drone,
+										// skydiving, etc.  Also includes runway taxiing
 };
 
 @class CLLocation;
@@ -203,8 +218,6 @@
  */
 + (CLAuthorizationStatus)authorizationStatus API_DEPRECATED_WITH_REPLACEMENT("-authorizationStatus", ios(4.2, 14.0), macos(10.7, 11.0), watchos(1.0, 7.0), tvos(9.0, 14.0));
 
-@property (nonatomic, readonly, getter=isAuthorizedForPreciseLocation) BOOL authorizedForPreciseLocation API_DEPRECATED_WITH_REPLACEMENT("-accuracyAuthorization", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0), tvos(14.0, 14.0));
-
 /*
  *  accuracyAuthorization
  *
@@ -547,9 +560,6 @@
  */
 - (void)requestTemporaryFullAccuracyAuthorizationWithPurposeKey:(NSString *)purposeKey API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0), tvos(14.0));
 
-- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey completion:(void(^ _Nullable)(NSError * _Nullable))completion API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:completion:", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0), tvos(14.0, 14.0));
-- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0), tvos(14.0, 14.0));
-
 /*
  *  startUpdatingLocation
  *  

```