#CoreLocation.framework

``` diff
diff -ruN /tmp/91619-30413/CoreLocation.framework/Headers/CLError.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h
--- /tmp/91619-30413/CoreLocation.framework/Headers/CLError.h	2019-08-19 19:25:49.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h	2019-08-06 20:58:36.000000000 -0400
@@ -45,6 +45,6 @@
  *    When an error with code kCLErrorRegionMonitoringResponseDelayed is received, this key may be populated
  *    in the userInfo dictionary.  The value is a CLRegion that the location service can more effectively monitor.
  */
-CL_EXTERN NSString *const kCLErrorUserInfoAlternateRegionKey API_AVAILABLE(macos(10.7), ios(5.0)) API_UNAVAILABLE(watchos, tvos);
+CL_EXTERN NSString *const kCLErrorUserInfoAlternateRegionKey NS_AVAILABLE(10_7, 5_0) API_UNAVAILABLE(watchos, tvos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/91619-30413/CoreLocation.framework/Headers/CLPlacemark.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h
--- /tmp/91619-30413/CoreLocation.framework/Headers/CLPlacemark.h	2019-08-19 19:25:49.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h	2019-08-06 20:58:36.000000000 -0400
@@ -61,7 +61,7 @@
  *  Discussion:
  *		Returns the time zone associated with the placemark.
  */
-@property (nonatomic, readonly, copy, nullable) NSTimeZone *timeZone API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, readonly, copy, nullable) NSTimeZone *timeZone NS_AVAILABLE(10_11,9_0);
 
 /*
  *  addressDictionary

```