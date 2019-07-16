# CoreLocation.framework
## Sebastien

``` diff
diff -ruN /tmp/3537-13420/CoreLocation.framework/Headers/CLError.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h
--- /tmp/3537-13420/CoreLocation.framework/Headers/CLError.h	2019-07-02 15:25:48.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLError.h	2019-06-28 06:38:15.000000000 -0400
@@ -45,6 +45,6 @@
  *    When an error with code kCLErrorRegionMonitoringResponseDelayed is received, this key may be populated
  *    in the userInfo dictionary.  The value is a CLRegion that the location service can more effectively monitor.
  */
-CL_EXTERN NSString *const kCLErrorUserInfoAlternateRegionKey API_AVAILABLE(macos(10.7), ios(5.0)) API_UNAVAILABLE(watchos, tvos);
+CL_EXTERN NSString *const kCLErrorUserInfoAlternateRegionKey NS_AVAILABLE(10_7, 5_0) API_UNAVAILABLE(watchos, tvos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/3537-13420/CoreLocation.framework/Headers/CLPlacemark.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h
--- /tmp/3537-13420/CoreLocation.framework/Headers/CLPlacemark.h	2019-07-02 15:25:48.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h	2019-06-28 06:38:16.000000000 -0400
@@ -61,7 +61,7 @@
  *  Discussion:
  *		Returns the time zone associated with the placemark.
  */
-@property (nonatomic, readonly, copy, nullable) NSTimeZone *timeZone API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, readonly, copy, nullable) NSTimeZone *timeZone NS_AVAILABLE(10_11,9_0);
 
 /*
  *  addressDictionary

```