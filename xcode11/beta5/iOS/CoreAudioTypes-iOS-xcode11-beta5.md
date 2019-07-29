#CoreAudioTypes.framework

``` diff
diff -ruN /tmp/13627-3954/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h
--- /tmp/13627-3954/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h	2019-07-29 14:46:31.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h	2019-07-25 17:40:17.000000000 -0400
@@ -20,7 +20,7 @@
 // CA_PREFER_FIXED_POINT is true on iOS, but the concept is no longer true. This symbol WILL
 // be removed in a future release. (Only deprecated symbols depend on it.)
 #if !defined(CA_PREFER_FIXED_POINT)
-	#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+	#if TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
 		#define CA_PREFER_FIXED_POINT 1
 	#endif
 #endif

```