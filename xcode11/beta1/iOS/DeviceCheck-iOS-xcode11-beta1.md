# DeviceCheck.framework
https://github.com/xamarin/xamarin-macios/pull/6286

``` diff
diff -ruN /tmp/68177-12107/DeviceCheck.framework/Headers/DCDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h
--- /tmp/68177-12107/DeviceCheck.framework/Headers/DCDevice.h	2019-06-05 16:44:54.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h	2019-06-01 13:41:48.000000000 -0700
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(watchos, macos)
+API_AVAILABLE(ios(11.0), macos(10.15), tvos(11.0)) API_UNAVAILABLE(watchos)
 @interface DCDevice : NSObject
 
 /**
diff -ruN /tmp/68177-12107/DeviceCheck.framework/Headers/DCError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h
--- /tmp/68177-12107/DeviceCheck.framework/Headers/DCError.h	2019-06-05 16:44:54.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h	2019-06-01 13:41:48.000000000 -0700
@@ -9,12 +9,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-extern NSErrorDomain const DCErrorDomain API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(watchos, macos);
+extern NSErrorDomain const DCErrorDomain API_AVAILABLE(ios(11.0), macos(10.15), tvos(11.0)) API_UNAVAILABLE(watchos);
 
 typedef NS_ERROR_ENUM(DCErrorDomain, DCError) {
     DCErrorUnknownSystemFailure,
     DCErrorFeatureUnsupported
-} API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(watchos, macos);
+} API_AVAILABLE(ios(11.0), macos(10.15), tvos(11.0)) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_END
 

```