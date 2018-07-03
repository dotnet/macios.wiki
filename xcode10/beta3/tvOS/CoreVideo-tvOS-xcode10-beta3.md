#CoreVideo.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h	2018-06-14 00:57:11.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h	2018-06-29 12:41:32.000000000 -0400
@@ -97,23 +97,83 @@
 #if defined(__cplusplus)
 extern "C" {
 #endif
+#define COREVIDEO_TRUE (1 && 1)
+#define COREVIDEO_FALSE (0 && 1)
 
-#define COREVIDEO_SUPPORTS_DIRECT3D 	(TARGET_OS_WIN32)
+#if TARGET_OS_WIN32
+	#define COREVIDEO_SUPPORTS_DIRECT3D 	COREVIDEO_TRUE
+#else
+	#define COREVIDEO_SUPPORTS_DIRECT3D 	COREVIDEO_FALSE
+#endif
 
-#define COREVIDEO_SUPPORTS_OPENGL 		(TARGET_OS_OSX)
-#define COREVIDEO_SUPPORTS_OPENGLES		(TARGET_OS_MAC && TARGET_OS_IPHONE)
 
-#define COREVIDEO_SUPPORTS_COLORSPACE 	((TARGET_OS_MAC && ! TARGET_OS_IPHONE) || (TARGET_OS_WIN32))
-#define COREVIDEO_SUPPORTS_DISPLAYLINK 	(TARGET_OS_MAC && ! TARGET_OS_IPHONE)
-#define COREVIDEO_SUPPORTS_IOSURFACE	(TARGET_OS_IPHONE ? TARGET_OS_EMBEDDED : (TARGET_OS_MAC && ((MAC_OS_X_VERSION_MAX_ALLOWED >= 1060))))
-#define COREVIDEO_SUPPORTS_IOSURFACE_PREFETCH    (TARGET_OS_EMBEDDED && (__IPHONE_OS_VERSION_MIN_REQUIRED >= 80300))
-#define COREVIDEO_USE_IOSURFACEREF		(TARGET_OS_IPHONE)
-#define COREVIDEO_SUPPORTS_METAL        (COREVIDEO_SUPPORTS_IOSURFACE && (TARGET_OS_IPHONE || (MAC_OS_X_VERSION_MIN_REQUIRED >= 101100)) && (! TARGET_OS_WATCH))
+#if TARGET_OS_OSX
+	#define COREVIDEO_SUPPORTS_OPENGL 		COREVIDEO_TRUE
+#else
+	#define COREVIDEO_SUPPORTS_OPENGL 		COREVIDEO_FALSE
+#endif
+
+#if TARGET_OS_MAC && TARGET_OS_IPHONE
+	#define COREVIDEO_SUPPORTS_OPENGLES		COREVIDEO_TRUE
+#else
+	#define COREVIDEO_SUPPORTS_OPENGLES		COREVIDEO_FALSE
+#endif
 
-#define COREVIDEO_USE_DERIVED_ENUMS_FOR_CONSTANTS	(__cplusplus && __cplusplus >= 201103L && (__has_extension(cxx_strong_enums) || __has_feature(objc_fixed_enum))) || (!__cplusplus && __has_feature(objc_fixed_enum))
+
+#if ((TARGET_OS_MAC && ! TARGET_OS_IPHONE) || (TARGET_OS_WIN32))
+	#define COREVIDEO_SUPPORTS_COLORSPACE 	COREVIDEO_TRUE
+#else
+	#define COREVIDEO_SUPPORTS_COLORSPACE 	COREVIDEO_FALSE
+#endif
+
+#if (TARGET_OS_MAC && ! TARGET_OS_IPHONE)
+	#define COREVIDEO_SUPPORTS_DISPLAYLINK 	COREVIDEO_TRUE
+#else
+	#define COREVIDEO_SUPPORTS_DISPLAYLINK 	COREVIDEO_FALSE
+#endif
+
+#if TARGET_OS_IPHONE
+	#if TARGET_OS_EMBEDDED
+		#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_TRUE
+	#else
+		#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_FALSE
+	#endif
+#else
+	#if TARGET_OS_MAC && (MAC_OS_X_VERSION_MAX_ALLOWED >= 1060)
+		#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_TRUE
+	#else
+		#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_FALSE
+	#endif
+#endif
+
+#if TARGET_OS_EMBEDDED && (__IPHONE_OS_VERSION_MIN_REQUIRED >= 80300)
+	#define COREVIDEO_SUPPORTS_IOSURFACE_PREFETCH    COREVIDEO_TRUE
+#else
+	#define COREVIDEO_SUPPORTS_IOSURFACE_PREFETCH    COREVIDEO_FALSE
+#endif
+
+#if TARGET_OS_IPHONE
+	#define COREVIDEO_USE_IOSURFACEREF		COREVIDEO_TRUE
+#else
+	#define COREVIDEO_USE_IOSURFACEREF		COREVIDEO_FALSE
+#endif
+
+#if COREVIDEO_SUPPORTS_IOSURFACE && (TARGET_OS_IPHONE || (MAC_OS_X_VERSION_MIN_REQUIRED >= 101100)) && (! TARGET_OS_WATCH)
+	#define COREVIDEO_SUPPORTS_METAL        COREVIDEO_TRUE
+#else
+	#define COREVIDEO_SUPPORTS_METAL        COREVIDEO_FALSE
+#endif
+
+#if (__cplusplus && __cplusplus >= 201103L && (__has_extension(cxx_strong_enums) || __has_feature(objc_fixed_enum))) || (!__cplusplus && __has_feature(objc_fixed_enum))
+#define COREVIDEO_USE_DERIVED_ENUMS_FOR_CONSTANTS	COREVIDEO_TRUE
+#else
+#define COREVIDEO_USE_DERIVED_ENUMS_FOR_CONSTANTS	COREVIDEO_FALSE
+#endif
 
 #if (TARGET_OS_IPHONE || TARGET_OS_MAC) && defined(__has_feature) && __has_feature(nullability)
-	#define COREVIDEO_DECLARE_NULLABILITY 1
+	#define COREVIDEO_DECLARE_NULLABILITY COREVIDEO_TRUE
+#else
+	#define COREVIDEO_DECLARE_NULLABILITY COREVIDEO_FALSE
 #endif
 
 #if (TARGET_OS_IPHONE || TARGET_OS_MAC) && defined(__has_feature) && __has_feature(attribute_cf_returns_on_parameters)
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelFormatDescription.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelFormatDescription.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelFormatDescription.h	2018-06-14 04:59:56.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelFormatDescription.h	2018-06-29 12:41:17.000000000 -0400
@@ -45,6 +45,9 @@
 /* kCFBooleanTrue indicates that the format contains RGB data; */
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelFormatContainsRGB __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
+/* kCFBooleanTrue indicates that the format contains Grayscale data; */
+CV_EXPORT const CFStringRef CV_NONNULL kCVPixelFormatContainsGrayscale __OSX_AVAILABLE_STARTING(__MAC_10_14,__IPHONE_12_0);
+
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelFormatComponentRange __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_9_0);
 
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelFormatComponentRange_VideoRange __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_9_0);

```