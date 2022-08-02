#CoreMotion.framework
https://github.com/xamarin/xamarin-macios/pull/9316

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2020-07-17 15:46:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CoreMotion.h	2020-07-31 11:53:10.000000000 -0400
@@ -29,6 +29,7 @@
 #import <CoreMotion/CMHeadphoneMotionManagerDelegate.h>
 #import <CoreMotion/CMMovementDisorderManager.h>
 #import <CoreMotion/CMPedometer.h>
+#import <CoreMotion/CMRotationRateData.h>
 #import <CoreMotion/CMStepCounter.h>
 #import <CoreMotion/CMSensorRecorder.h>
 

```