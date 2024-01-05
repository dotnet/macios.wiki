#GameController.framework
https://github.com/xamarin/xamarin-macios/pull/19708

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCVirtualController.h /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCVirtualController.h
--- /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCVirtualController.h	2023-06-24 04:22:01
+++ /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCVirtualController.h	2023-07-16 23:22:42
@@ -12,7 +12,7 @@
 /**
  *  @class GCVirtualControllerConfiguration
  */
-API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(macos, tvos) API_UNAVAILABLE(xros)
+API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(macos, tvos) API_UNAVAILABLE(visionos)
 NS_SWIFT_NAME(GCVirtualController.Configuration)
 @interface GCVirtualControllerConfiguration : NSObject
  
@@ -34,7 +34,7 @@
 /**
  *  @class GCVirtualControllerElementConfiguration
  */
-API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(macos, tvos) API_UNAVAILABLE(xros)
+API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(macos, tvos) API_UNAVAILABLE(visionos)
 NS_SWIFT_NAME(GCVirtualController.ElementConfiguration)
 @interface GCVirtualControllerElementConfiguration : NSObject
 
@@ -62,7 +62,7 @@
 /**
  *  @class GCVirtualController
  */
-API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(macos, tvos) API_UNAVAILABLE(xros)
+API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(macos, tvos) API_UNAVAILABLE(visionos)
 @interface GCVirtualController : NSObject
 
 /**

```
