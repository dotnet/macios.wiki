# CoreMotion.framework
https://github.com/xamarin/xamarin-macios/pull/9056

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h	2020-06-18 10:56:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h	2020-07-06 00:32:27.000000000 -0400
@@ -25,5 +25,6 @@
 	CMErrorNotAvailable,
 	CMErrorNotEntitled,
 	CMErrorNotAuthorized,
+	CMErrorNilData,
 	CMErrorSize
 } CMError;

```