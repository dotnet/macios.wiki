#CoreLocation.framework
https://github.com/xamarin/xamarin-macios/pull/9281

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2020-07-16 19:36:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocationManager.h	2020-07-31 13:11:24.000000000 -0400
@@ -560,30 +560,6 @@
  */
 - (void)requestTemporaryFullAccuracyAuthorizationWithPurposeKey:(NSString *)purposeKey API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0), tvos(14.0));
 
-// These methods will be removed entirely before GM ships.  Please migrate to the final naming of the API!
-/*
- *  requestTemporaryPreciseLocationAuthorizationWithPurposeKey:completion:
- *
- *  Discussion:
- *      Do not use
- */
-- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey completion:(void(^ _Nullable)(NSError * _Nullable))completion API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:completion:", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0), tvos(14.0, 14.0));
-/*
- *  requestTemporaryPreciseLocationAuthorizationWithPurposeKey:
- *
- *  Discussion:
- *      Do not use
- */
-- (void)requestTemporaryPreciseLocationAuthorizationWithPurposeKey:(NSString *)purposeKey API_DEPRECATED_WITH_REPLACEMENT("-requestTemporaryAccurateLocationAuthorizationWithPurposeKey:", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0), tvos(14.0, 14.0));
-/*
- *  authorizedForPreciseLocation:
- *
- *  Discussion:
- *      Do not use
- */
-@property (nonatomic, readonly, getter=isAuthorizedForPreciseLocation) BOOL authorizedForPreciseLocation API_DEPRECATED_WITH_REPLACEMENT("-accuracyAuthorization", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0), tvos(14.0, 14.0));
-
-
 /*
  *  startUpdatingLocation
  *  

```