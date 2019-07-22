#CoreVideo.framework

``` diff
diff -ruN /tmp/33810-18733/CoreVideo.framework/Headers/CVBase.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h
--- /tmp/33810-18733/CoreVideo.framework/Headers/CVBase.h	2019-07-22 14:17:12.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h	2019-07-11 10:28:55.000000000 -0500
@@ -143,9 +143,19 @@
 #endif
 
 #if TARGET_OS_EMBEDDED && (__IPHONE_OS_VERSION_MIN_REQUIRED >= 80300)
-	#define COREVIDEO_SUPPORTS_IOSURFACE_PREFETCH    COREVIDEO_TRUE
+	#define COREVIDEO_SUPPORTS_PREFETCH    COREVIDEO_TRUE
+#elif TARGET_OS_OSX
+	#define COREVIDEO_SUPPORTS_PREFETCH    COREVIDEO_TRUE	
 #else
-	#define COREVIDEO_SUPPORTS_IOSURFACE_PREFETCH    COREVIDEO_FALSE
+	#define COREVIDEO_SUPPORTS_PREFETCH    COREVIDEO_FALSE
+#endif
+	
+#if TARGET_OS_EMBEDDED && (__IPHONE_OS_VERSION_MIN_REQUIRED >= 80300)
+	#define COREVIDEO_SUPPORTS_IOSURFACE_FOOBAR_PREFETCH_SPI    COREVIDEO_TRUE
+#elif TARGET_OS_OSX && (__MAC_OS_X_VERSION_MIN_REQUIRED >= 101500)
+	#define COREVIDEO_SUPPORTS_IOSURFACE_FOOBAR_PREFETCH_SPI    COREVIDEO_TRUE	
+#else
+	#define COREVIDEO_SUPPORTS_IOSURFACE_FOOBAR_PREFETCH_SPI    COREVIDEO_FALSE
 #endif
 
 #if TARGET_OS_IPHONE

```