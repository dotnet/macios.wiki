#ExposureNotification.framework

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2023-06-29 00:18:21
+++ /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2023-07-15 00:42:54
@@ -26,7 +26,7 @@
 
 /// General API support available. Allows compile-time conditionalization of code.
 #ifndef EN_FEATURE_GENERAL
-	#if TARGET_OS_IOS && !TARGET_OS_XR
+	#if TARGET_OS_IOS && !TARGET_OS_VISION
 		#define EN_FEATURE_GENERAL		1
 	#else
 		#define EN_FEATURE_GENERAL		0

```