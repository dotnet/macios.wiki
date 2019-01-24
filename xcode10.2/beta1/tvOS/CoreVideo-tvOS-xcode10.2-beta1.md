#CoreVideo.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h	2018-10-19 17:05:53.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h	2019-01-22 13:14:01.000000000 -0500
@@ -20,9 +20,7 @@
 #include <Availability.h>
 #include <AvailabilityMacros.h>
 
-#if TARGET_OS_WIN32
-#pragma warning (disable: 4068)		// ignore unknown pragmas
-#endif
+
 
 #ifndef API_AVAILABLE
 #define API_AVAILABLE(...)
@@ -100,11 +98,9 @@
 #define COREVIDEO_TRUE (1 && 1)
 #define COREVIDEO_FALSE (0 && 1)
 
-#if TARGET_OS_WIN32
-	#define COREVIDEO_SUPPORTS_DIRECT3D 	COREVIDEO_TRUE
-#else
+
 	#define COREVIDEO_SUPPORTS_DIRECT3D 	COREVIDEO_FALSE
-#endif
+
 
 
 #if TARGET_OS_OSX
@@ -120,7 +116,7 @@
 #endif
 
 
-#if ((TARGET_OS_MAC && ! TARGET_OS_IPHONE) || (TARGET_OS_WIN32))
+#if ((TARGET_OS_MAC && ! TARGET_OS_IPHONE) || (0))
 	#define COREVIDEO_SUPPORTS_COLORSPACE 	COREVIDEO_TRUE
 #else
 	#define COREVIDEO_SUPPORTS_COLORSPACE 	COREVIDEO_FALSE
@@ -205,17 +201,9 @@
 	
 #define CV_INTERNAL __attribute__((visibility("hidden")))
 
-#if TARGET_OS_WIN32 && defined(CV_BUILDING_CV) && defined(__cplusplus)
-#define CV_EXPORT extern "C" __declspec(dllexport) 
-#elif TARGET_OS_WIN32 && defined(CV_BUILDING_CV) && !defined(__cplusplus)
-#define CV_EXPORT extern __declspec(dllexport) 
-#elif TARGET_OS_WIN32 && defined(__cplusplus)
-#define CV_EXPORT extern "C" __declspec(dllimport) 
-#elif TARGET_OS_WIN32
-#define CV_EXPORT extern __declspec(dllimport) 
-#else
+
 #define CV_EXPORT __attribute__((visibility("default"))) CF_EXPORT 
-#endif
+
 
 #define CV_INLINE CF_INLINE
 
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVImageBuffer.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVImageBuffer.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVImageBuffer.h	2018-10-19 17:07:30.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVImageBuffer.h	2019-01-22 12:27:03.000000000 -0500
@@ -22,7 +22,7 @@
 #include <AvailabilityMacros.h>
 
 // For legacy reasons CVImageBuffer.h includes CoreGraphics.h and ApplicationServices.h
-#if TARGET_OS_IPHONE || TARGET_OS_WIN32
+#if TARGET_OS_IPHONE || 0
 #include <CoreGraphics/CoreGraphics.h>
 #else
 #include <ApplicationServices/ApplicationServices.h>

```