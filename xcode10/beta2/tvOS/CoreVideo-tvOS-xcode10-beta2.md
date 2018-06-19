#CoreVideo.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h	2018-05-31 04:40:26.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h	2018-06-14 00:57:11.000000000 -0400
@@ -99,8 +99,10 @@
 #endif
 
 #define COREVIDEO_SUPPORTS_DIRECT3D 	(TARGET_OS_WIN32)
-#define COREVIDEO_SUPPORTS_OPENGL 		(TARGET_OS_OSX || (0 && ! TARGET_OS_SIMULATOR && ! TARGET_OS_EMBEDDED))
-#define COREVIDEO_SUPPORTS_OPENGLES		(TARGET_OS_MAC && TARGET_OS_IPHONE && (TARGET_OS_SIMULATOR || TARGET_OS_EMBEDDED || !0))
+
+#define COREVIDEO_SUPPORTS_OPENGL 		(TARGET_OS_OSX)
+#define COREVIDEO_SUPPORTS_OPENGLES		(TARGET_OS_MAC && TARGET_OS_IPHONE)
+
 #define COREVIDEO_SUPPORTS_COLORSPACE 	((TARGET_OS_MAC && ! TARGET_OS_IPHONE) || (TARGET_OS_WIN32))
 #define COREVIDEO_SUPPORTS_DISPLAYLINK 	(TARGET_OS_MAC && ! TARGET_OS_IPHONE)
 #define COREVIDEO_SUPPORTS_IOSURFACE	(TARGET_OS_IPHONE ? TARGET_OS_EMBEDDED : (TARGET_OS_MAC && ((MAC_OS_X_VERSION_MAX_ALLOWED >= 1060))))

```