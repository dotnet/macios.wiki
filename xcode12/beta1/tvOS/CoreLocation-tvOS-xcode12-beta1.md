#CoreLocation.framework
https://github.com/xamarin/xamarin-macios/pull/9001

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h	2020-06-18 10:47:29.000000000 -0400
@@ -36,6 +36,7 @@
     kCLErrorDeferredCanceled,             // Deferred mode request canceled a previous request
 	kCLErrorRangingUnavailable,           // Ranging cannot be performed
 	kCLErrorRangingFailure,               // General ranging failure
+	kCLErrorPromptDeclined,               // Authorization request not presented to user
 };
 
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h	2020-05-02 22:41:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h	2020-06-18 10:55:57.000000000 -0400
@@ -117,6 +117,19 @@
 CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyThreeKilometers;
 
 /*
+ *  kCLLocationAccuracyReduced
+ *
+ *  Discussion:
+ *    If you set your CLLocationManager's desiredAccuracy property to
+ *    this value, locations delivered to your delegate in response to
+ *    startUpdatingLocation or requestLocation will have their
+ *    accuracy reduced.  The locations you receive will match the
+ *    locations your app would have received if the user had decided
+ *    not to grant your app authorization for precise location.
+ */
+CL_EXTERN const CLLocationAccuracy kCLLocationAccuracyReduced API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+
+/*
  *  CLLocationDistanceMax
  *
  *  Discussion:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2020-03-09 19:13:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2020-06-18 10:55:57.000000000 -0400
@@ -75,6 +75,22 @@
 	kCLAuthorizationStatusAuthorized API_DEPRECATED("Use kCLAuthorizationStatusAuthorizedAlways", ios(2.0, 8.0)) API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(watchos, tvos) = kCLAuthorizationStatusAuthorizedAlways
 };
 
+typedef NS_ENUM(NSInteger, CLAccuracyAuthorization) {
+	// This application has the user's permission to receive accurate location information.
+	CLAccuracyAuthorizationFullAccuracy,
+
+	// The user has chosen to grant this application access to location information with reduced accuracy.
+	// Region monitoring and beacon ranging are not available to the application.  Other CoreLocation APIs
+	// are available with reduced accuracy.
+
+	// Location estimates will have a horizontalAccuracy on the order of about 5km.  To achieve the
+	// reduction in accuracy, CoreLocation will snap location estimates to a nearby point which represents
+	// the region the device is in.  Furthermore, CoreLocation will reduce the rate at which location
+	// estimates are produced.  Applications should be prepared to receive locations that are up to 20
+	// minutes old.
+	CLAccuracyAuthorizationReducedAccuracy,
+};
+
 /*
  *	CLActivityType
  *
@@ -158,9 +174,9 @@
  *  regionMonitoringEnabled
  *  
  *  Discussion:
- *      Deprecated. Use +isMonitoringAvailableForClass: and +authorizationStatus instead.
+ *      Deprecated. Use +isMonitoringAvailableForClass: and -authorizationStatus instead.
  */
-+ (BOOL)regionMonitoringEnabled API_DEPRECATED("Use +isMonitoringAvailableForClass: and +authorizationStatus instead", ios(4.0, 6.0), macos(10.8, 10.10)) API_UNAVAILABLE(watchos, tvos);
++ (BOOL)regionMonitoringEnabled API_DEPRECATED("Use +isMonitoringAvailableForClass: and -authorizationStatus instead", ios(4.0, 6.0), macos(10.8, 10.10)) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *  isRangingAvailable
@@ -177,7 +193,31 @@
  *  Discussion:
  *      Returns the current authorization status of the calling application.
  */
-+ (CLAuthorizationStatus)authorizationStatus API_AVAILABLE(ios(4.2), macos(10.7));
+- (CLAuthorizationStatus)authorizationStatus API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+
+/*
+ *  authorizationStatus
+ *
+ *  Discussion:
+ *      Deprecated.  Use the instance property authorizationStatus instead.
+ */
++ (CLAuthorizationStatus)authorizationStatus API_DEPRECATED_WITH_REPLACEMENT("-authorizationStatus", ios(4.2, 14.0), macos(10.7, 10.16), watchos(1.0, 7.0), tvos(9.0, 14.0));
+
+@property (nonatomic, readonly, getter=isAuthorizedForPreciseLocation) BOOL authorizedForPreciseLocation API_DEPRECATED_WITH_REPLACEMENT("-accuracyAuthorization", ios(14.0, 14.0), macos(10.16, 10.16), watchos(7.0, 7.0), tvos(14.0, 14.0));
+
+/*
+ *  accuracyAuthorization
+ *
+ *  Discussion:
+ *      Returns information about the calling application's access to accurate location.  See the
+ *      documentation for CLAccuracyAuthorization for information about how to interpret the return value.
+ *
+ *      Note that this property should generally be interpreted in the context of the authorizationStatus
+ *      property.  For example, if authorizationStatus == kCLAuthorizationStatusNotDetermined then accurate
+ *      location information cannot be received even when accuracyAuthorization is
+ *      CLAccuracyAuthorizationFullAccuracy.
+ */
+@property (nonatomic, readonly) CLAccuracyAuthorization accuracyAuthorization API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
 
 @property(weak, nonatomic, nullable) id<CLLocationManagerDelegate> delegate;
 
@@ -199,7 +239,7 @@
  *
  *      Deprecated.  Set the purpose string in Info.plist using key NSLocationUsageDescription.
  */
-@property(copy, nonatomic, nullable) NSString *purpose API_AVAILABLE(macos(10.7)) API_DEPRECATED("Set the purpose string in Info.plist using key NSLocationUsageDescription", ios(3.2, 6.0)) API_UNAVAILABLE(watchos, tvos);
+@property(copy, nonatomic, nullable) NSString *purpose API_DEPRECATED("Set the purpose string in Info.plist using key NSLocationUsageDescription", ios(3.2, 6.0), macos(10.7, 10.16)) API_UNAVAILABLE(watchos, tvos);
 
 /*
  *	activityType
@@ -374,7 +414,7 @@
  *  requestWhenInUseAuthorization
  *
  *  Discussion:
- *      When +authorizationStatus == kCLAuthorizationStatusNotDetermined,
+ *      When -authorizationStatus == kCLAuthorizationStatusNotDetermined,
  *      calling this method will trigger a prompt to request "when-in-use"
  *      authorization from the user.  Any authorization change as a result of
  *      the prompt will be reflected via the usual delegate callback:
@@ -394,7 +434,7 @@
  *      enters the foreground.  Your app will remain visible in this way until
  *      location updates are stopped or your app is killed by the user.
  *
- *      When +authorizationStatus != kCLAuthorizationStatusNotDetermined, (ie
+ *      When -authorizationStatus != kCLAuthorizationStatusNotDetermined, (ie
  *      generally after the first call) this method will do nothing.
  *
  *      If your app is not currently in use, this method will do nothing.
@@ -409,7 +449,7 @@
  *  requestAlwaysAuthorization
  *
  *  Discussion:
- *      When +authorizationStatus == kCLAuthorizationStatusNotDetermined,
+ *      When -authorizationStatus == kCLAuthorizationStatusNotDetermined,
  *      calling this method will start the process of requesting "always"
  *      authorization from the user.  Any authorization change as a result of
  *      the prompt will be reflected via the usual delegate callback:
@@ -433,7 +473,7 @@
  *      An application which currently has "when-in-use" authorization and has
  *      never before requested "always" authorization may use this method to
  *      request "always" authorization one time only.  Otherwise, if
- *      +authorizationStatus != kCLAuthorizationStatusNotDetermined, (ie
+ *      -authorizationStatus != kCLAuthorizationStatusNotDetermined, (ie
  *      generally after the first call) this method will do nothing.
  *
  *      If your app is not currently in use, this method will do nothing.
@@ -446,6 +486,71 @@
 - (void)requestAlwaysAuthorization API_AVAILABLE(ios(8.0), macos(10.15)) API_UNAVAILABLE(tvos);
 
 /*
+ *  requestTemporaryFullAccuracyAuthorizationWithPurposeKey:completion:
+ *
+ *  Discussion:
+ *      If your app doesn't have permission to access accurate location (see
+ *      -accuracyAuthorization), you can use this method to request temporary access
+ *      to accurate location.  This access will expire automatically, but it won't expire
+ *      while the user is still engaged with your app.  So, for example, while your app
+ *      is in the foreground your app will retain the temporary access it was granted.
+ *      Similarly, if your app starts a Continuous Background Location session with the
+ *      background location indicator enabled (see -showsBackgroundLocationIndicator),
+ *      your access to accurate location will remain as long as the background location
+ *      indicator remains enabled.  This allows your app to provide session-oriented
+ *      experiences which require accurate location (e.g. fitness or navigation), even if
+ *      the user has decided not to grant your app persistent access to accurate location.
+ *
+ *      When CoreLocation prepares the prompt for display, it will look at the
+ *      NSLocationTemporaryUsageDescriptionDictionary key in your Info.plist.  The value
+ *      should be a dictionary containing usage descriptions.  The purposeKey you provide
+ *      to this method must correspond to an entry in that dictionary.  To retrieve a
+ *      localized string, CoreLocation will load your InfoPlist.strings file and try to
+ *      look up a string using the purposeKey you provided.  If that fails, CoreLocation
+ *      will use the content provided in your Info.plist.  For example, suppose your
+ *      Info.plist contains the following.
+ *
+ *          <key>NSLocationTemporaryUsageDescriptionDictionary</key>
+ *          <dict>
+ *            <key>ExampleUsageDescription</key>
+ *            <string>This app needs accurate location so it can verify that you're in a supported region.</string>
+ *            <key>AnotherUsageDescription</key>
+ *            <string>This app needs accurate location so it can show you relevant results.</string>
+ *          </dict>
+ *
+ *      In this case, you would be able to provide either "ExampleUsageDescription" or
+ *      "AnotherUsageDescription" for the purposeKey argument.  Passing any other string
+ *      would result in the prompt not being displayed.  To localize these usage
+ *      descriptions, you would add entries for "ExampleUsageDescription" and
+ *      "AnotherUsageDescription" to your InfoPlist.strings file.
+ *
+ *      CoreLocation may decide against showing the user a prompt.  For example, if your
+ *      app already has access to accurate location or it is currently in the background.
+ *      When that happens, your completion block will be called with an appropriate
+ *      NSError.  If the user responded to the prompt, your completion block will be
+ *      called with a nil error.  At that point, you may query the state of your
+ *      CLLocationManager to see if you have been granted accurate access.
+ *
+ *      The completion block will be called in the same threading context where delegate
+ *      callbacks occur.  That is, it will be called on the runloop where the
+ *      CLLocationManager was originally initialized.
+ */
+- (void)requestTemporaryFullAccuracyAuthorizationWithPurposeKey:(NSString *)purposeKey completion:(void(^ _Nullable)(NSError * _Nullable))completion API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+
+/*
+ *  requestTemporaryFullAccuracyAuthorizationWithPurposeKey:
+ *
+ *  Discussion:
+ *      This is a variant of requestTemporaryAccurateLocationAuthorizationWithPurposeKey:completion:
+ *      which doesn't take a completion block.  This is equivalent to passing in a nil
+ *      completion block.
+ */
+- (void)requestTemporaryFullAccuracyAuthorizationWithPurposeKey:(NSString *)purposeKey API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
+
+- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey completion:(void(^ _Nullable)(NSError * _Nullable))completion API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:completion:", ios(14.0, 14.0), macos(10.16, 10.16), watchos(7.0, 7.0), tvos(14.0, 14.0));
+- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:", ios(14.0, 14.0), macos(10.16, 10.16), watchos(7.0, 7.0), tvos(14.0, 14.0));
+
+/*
  *  startUpdatingLocation
  *  
  *  Discussion:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h	2020-05-02 22:41:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManagerDelegate.h	2020-06-18 10:48:55.000000000 -0400
@@ -161,7 +161,16 @@
  *  Discussion:
  *    Invoked when the authorization status changes for this application.
  */
-- (void)locationManager:(CLLocationManager *)manager didChangeAuthorizationStatus:(CLAuthorizationStatus)status API_AVAILABLE(ios(4.2), macos(10.7));
+- (void)locationManager:(CLLocationManager *)manager didChangeAuthorizationStatus:(CLAuthorizationStatus)status API_DEPRECATED_WITH_REPLACEMENT("-locationManagerDidChangeAuthorization:", ios(4.2, 14.0), macos(10.7, 10.16), watchos(1.0, 7.0), tvos(9.0, 14.0));
+
+/*
+ *  locationManagerDidChangeAuthorization:
+ *
+ *  Discussion:
+ *    Invoked when either the authorizationStatus or
+ *    accuracyAuthorization properties change
+ */
+- (void)locationManagerDidChangeAuthorization:(CLLocationManager *)manager API_AVAILABLE(ios(14.0), macos(10.16), watchos(7.0), tvos(14.0));
 
 /*
  *  locationManager:didStartMonitoringForRegion:

```