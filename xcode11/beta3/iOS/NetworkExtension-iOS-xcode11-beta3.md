# NetworkExtension.framework
https://github.com/xamarin/xamarin-macios/pull/6788

``` diff
diff -ruN /tmp/92554-22398/NetworkExtension.framework/Headers/NEFilterManager.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h
--- /tmp/92554-22398/NetworkExtension.framework/Headers/NEFilterManager.h	2019-07-02 15:16:07.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h	2019-06-27 23:18:07.000000000 -0400
@@ -39,6 +39,10 @@
 	NEFilterManagerErrorConfigurationStale = 3,
 	/*! @const NEFilterManagerErrorConfigurationCannotBeRemoved The filter configuration cannot be removed. */
 	NEFilterManagerErrorConfigurationCannotBeRemoved = 4,
+	/*! @const NEFilterManagerErrorConfigurationPermissionDenied Operation permission denied. */
+	NEFilterManagerErrorConfigurationPermissionDenied API_AVAILABLE(macos(10.15), ios(13.0)) API_UNAVAILABLE(watchos, tvos) = 5,
+	/*! @const NEFilterManagerErrorConfigurationInternalError An internal configuration error occurred. */
+	NEFilterManagerErrorConfigurationInternalError API_AVAILABLE(macos(10.15), ios(13.0)) API_UNAVAILABLE(watchos, tvos) = 6,
 } API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEFilterErrorDomain The filter error domain */
diff -ruN /tmp/92554-22398/NetworkExtension.framework/Headers/NEFilterProvider.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h
--- /tmp/92554-22398/NetworkExtension.framework/Headers/NEFilterProvider.h	2019-07-02 15:16:07.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h	2019-06-28 09:38:53.000000000 -0400
@@ -112,7 +112,7 @@
  * flow will also cause the data provider's -[NEFilterProvider handleReport:] method to be called when the flow
  * is closed.
  */
-@property BOOL shouldReport API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+@property BOOL shouldReport API_AVAILABLE(ios(11.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 

```