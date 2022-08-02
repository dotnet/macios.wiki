# CoreMotion.framework
https://github.com/xamarin/xamarin-macios/pull/9316

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h	2020-06-09 03:23:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMError.h	2020-07-17 02:24:40.000000000 -0400
@@ -25,5 +25,6 @@
 	CMErrorNotAvailable,
 	CMErrorNotEntitled,
 	CMErrorNotAuthorized,
+	CMErrorNilData,
 	CMErrorSize
 } CMError;

```