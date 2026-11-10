#CoreMotion.framework
https://github.com/dotnet/macios/pull/26947

``` diff
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h	2026-08-20 22:48:25
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMotionManager.h	2026-10-07 01:00:26
@@ -15,6 +15,7 @@
 #import <CoreMotion/CMBody.h>
 
 #import <CoreMotion/CMAvailability.h>
+#import <CoreMotion/CMAuthorization.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -89,6 +90,14 @@
 @private
 	id _internal;
 }
+
+/*
+ *  authorizationStatus
+ *
+ *  Discussion:
+ *      Returns the current authorization status for access to motion sensor data.
+ */
+@property (class, nonatomic, readonly) CMAuthorizationStatus authorizationStatus COREMOTION_EXPORT API_AVAILABLE(ios(27.2), watchos(27.2), visionos(27.2)) API_UNAVAILABLE(macos, tvos);
 
 /*
  *  accelerometerUpdateInterval

```