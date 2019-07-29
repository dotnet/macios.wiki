#WatchConnectivity.framework

``` diff
diff -ruN /tmp/13627-3954/WatchConnectivity.framework/Headers/WCSession.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h
--- /tmp/13627-3954/WatchConnectivity.framework/Headers/WCSession.h	2019-07-29 14:46:13.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h	2019-07-25 17:40:16.000000000 -0400
@@ -27,7 +27,7 @@
  *  activate. This will allow the system to populate the state properties and
  *  deliver any outstanding background transfers.
  */
-API_AVAILABLE(ios(9.0), uikitformac(13.0), watchos(2.0)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(9.0), macCatalyst(13.0), watchos(2.0)) API_UNAVAILABLE(macos, tvos)
 @interface WCSession : NSObject
 
 /** Check if session is supported on this iOS device. Session is always available on WatchOS */

```