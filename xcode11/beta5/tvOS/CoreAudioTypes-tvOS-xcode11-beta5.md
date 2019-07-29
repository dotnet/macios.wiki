#CoreAudioTypes.framework

``` diff
diff -ruN /tmp/22092-5719/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h
--- /tmp/22092-5719/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h	2019-07-25 17:40:17.000000000 -0400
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