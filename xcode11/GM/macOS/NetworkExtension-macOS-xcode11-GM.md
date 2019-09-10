#NetworkExtension.framework

``` diff
diff -ruN /tmp/4000-14591/NetworkExtension.framework/Headers/NEFilterProvider.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h
--- /tmp/4000-14591/NetworkExtension.framework/Headers/NEFilterProvider.h	2019-09-10 16:33:06.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h	2019-08-19 21:05:42.000000000 -0400
@@ -287,8 +287,8 @@
 @property (readonly) NEFilterAction action API_AVAILABLE(macos(10.15), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
- * @property type
- * @discussion The type of the report.
+ * @property event
+ * @discussion The type of event that the report is reporting.
  */
 @property (readonly) NEFilterReportEvent event API_AVAILABLE(macos(10.15), ios(13.0)) API_UNAVAILABLE(watchos, tvos);
 
diff -ruN /tmp/4000-14591/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h
--- /tmp/4000-14591/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h	2019-09-10 16:33:06.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h	2019-08-19 21:05:42.000000000 -0400
@@ -381,7 +381,7 @@
  * @const NEHotspotConfigurationErrorApplicationIsNotInForeground The application is not in the foreground.
  * @const NEHotspotConfigurationErrorInvalidSSIDPrefix The given SSID Prefix string is invalid.
  */
-typedef NS_ERROR_ENUM(NEHotspotConfigurationErrorDomain, NEHotspotConfigurationError) {
+typedef NS_ENUM(NSInteger, NEHotspotConfigurationError) {
 	NEHotspotConfigurationErrorInvalid 				= 0,
 	NEHotspotConfigurationErrorInvalidSSID 				= 1,
 	NEHotspotConfigurationErrorInvalidWPAPassphrase 		= 2,

```