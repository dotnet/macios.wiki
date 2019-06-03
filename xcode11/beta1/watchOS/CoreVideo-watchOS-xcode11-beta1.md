#CoreVideo.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h	2019-03-14 06:23:55.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVBase.h	2019-05-31 04:00:45.000000000 -0400
@@ -22,73 +22,7 @@
 
 
 
-#ifndef API_AVAILABLE
-#define API_AVAILABLE(...)
-#endif
-
-#ifndef API_UNAVAILABLE
-#define API_UNAVAILABLE(...)
-#endif
-
-#ifndef __IOS_PROHIBITED
-#define __IOS_PROHIBITED
-#endif
-
-#ifndef __TVOS_PROHIBITED
-#define __TVOS_PROHIBITED
-#endif
-
-#ifndef __WATCHOS_PROHIBITED
-#define __WATCHOS_PROHIBITED
-#endif
-
-#ifndef AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER
-#define AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER       WEAK_IMPORT_ATTRIBUTE
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__MAC_10_7
-#define __AVAILABILITY_INTERNAL__MAC_10_7        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__MAC_10_8
-#define __AVAILABILITY_INTERNAL__MAC_10_8        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__MAC_10_9
-#define __AVAILABILITY_INTERNAL__MAC_10_9        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__MAC_10_10
-#define __AVAILABILITY_INTERNAL__MAC_10_10        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__IPHONE_8_0
-#define __AVAILABILITY_INTERNAL__IPHONE_8_0        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__MAC_10_11
-#define __AVAILABILITY_INTERNAL__MAC_10_11        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__MAC_10_12
-#define __AVAILABILITY_INTERNAL__MAC_10_12        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
 
-#ifndef __AVAILABILITY_INTERNAL__MAC_10_13
-#define __AVAILABILITY_INTERNAL__MAC_10_13        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__IPHONE_9_0
-#define __AVAILABILITY_INTERNAL__IPHONE_9_0        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__IPHONE_10_0
-#define __AVAILABILITY_INTERNAL__IPHONE_10_0        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-#ifndef __AVAILABILITY_INTERNAL__IPHONE_11_0
-#define __AVAILABILITY_INTERNAL__IPHONE_11_0        __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
 
 #include <CoreFoundation/CFBase.h>
 
@@ -102,7 +36,10 @@
 	#define COREVIDEO_SUPPORTS_DIRECT3D 	COREVIDEO_FALSE
 
 
-
+#if TARGET_OS_UIKITFORMAC
+#define COREVIDEO_SUPPORTS_OPENGL 		COREVIDEO_TRUE
+#define COREVIDEO_SUPPORTS_OPENGLES		COREVIDEO_FALSE
+#else
 #if TARGET_OS_OSX
 	#define COREVIDEO_SUPPORTS_OPENGL 		COREVIDEO_TRUE
 #else
@@ -114,7 +51,7 @@
 #else
 	#define COREVIDEO_SUPPORTS_OPENGLES		COREVIDEO_FALSE
 #endif
-
+#endif
 
 #if ((TARGET_OS_MAC && ! TARGET_OS_IPHONE) || (0))
 	#define COREVIDEO_SUPPORTS_COLORSPACE 	COREVIDEO_TRUE
@@ -128,25 +65,33 @@
 	#define COREVIDEO_SUPPORTS_DISPLAYLINK 	COREVIDEO_FALSE
 #endif
 
-#if TARGET_OS_IPHONE
-	#if TARGET_OS_EMBEDDED
-		#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_TRUE
-	#else
-		#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_FALSE
-	#endif
-#else
-	#if TARGET_OS_MAC && (MAC_OS_X_VERSION_MAX_ALLOWED >= 1060)
-		#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_TRUE
-	#else
-		#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_FALSE
-	#endif
+#if TARGET_OS_MAC
+	#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_TRUE
+#else
+	#define COREVIDEO_SUPPORTS_IOSURFACE COREVIDEO_FALSE
 #endif
 
 #if TARGET_OS_EMBEDDED && (__IPHONE_OS_VERSION_MIN_REQUIRED >= 80300)
+	#define COREVIDEO_SUPPORTS_PREFETCH    COREVIDEO_TRUE
+#elif TARGET_OS_OSX
+	#define COREVIDEO_SUPPORTS_PREFETCH    COREVIDEO_TRUE	
+#else
+	#define COREVIDEO_SUPPORTS_PREFETCH    COREVIDEO_FALSE
+#endif
+	
+#if TARGET_OS_EMBEDDED && (__IPHONE_OS_VERSION_MIN_REQUIRED >= 80300)
 	#define COREVIDEO_SUPPORTS_IOSURFACE_PREFETCH    COREVIDEO_TRUE
+#elif TARGET_OS_OSX && (__MAC_OS_X_VERSION_MIN_REQUIRED >= 101500)
+	#define COREVIDEO_SUPPORTS_IOSURFACE_PREFETCH    COREVIDEO_TRUE	
 #else
 	#define COREVIDEO_SUPPORTS_IOSURFACE_PREFETCH    COREVIDEO_FALSE
 #endif
+	
+#if TARGET_OS_SIMULATOR
+	#define COREVIDEO_SUPPORTS_GLES_TEX_IMAGE_IOSURFACE    COREVIDEO_FALSE
+#else 
+	#define COREVIDEO_SUPPORTS_GLES_TEX_IMAGE_IOSURFACE    COREVIDEO_SUPPORTS_IOSURFACE
+#endif
 
 #if TARGET_OS_IPHONE
 	#define COREVIDEO_USE_IOSURFACEREF		COREVIDEO_TRUE
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVHostTime.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVHostTime.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVHostTime.h	2018-10-19 17:07:06.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVHostTime.h	2019-05-31 03:59:29.000000000 -0400
@@ -5,6 +5,9 @@
  *  Copyright (c) 2004-2014 Apple Inc. All rights reserved.
  
  $ManualLog$
+	16aug2018 mito
+	[43359877] In C language, a function prototype declaration should use void for empty arguments <jdecoodt>
+
 	13jan2017 aballow
 	[28840287] Added CoreVideo Support for TiledCompressed IOSurfaces. <jsam>
  *
@@ -36,7 +39,7 @@
                 may be used interchangeably.
     @result     The current host time.
 */
-CV_EXPORT uint64_t CVGetCurrentHostTime() __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_4_0);
+CV_EXPORT uint64_t CVGetCurrentHostTime(void) __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_4_0);
 
 /*!
     @function   CVGetHostClockFrequency
@@ -45,14 +48,14 @@
                 may be used interchangeably.
     @result     The current host frequency.
 */
-CV_EXPORT double   CVGetHostClockFrequency() __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_4_0);
+CV_EXPORT double   CVGetHostClockFrequency(void) __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_4_0);
 
 /*!
     @function   CVGetHostClockMinimumTimeDelta
     @abstract   Retrieve the smallest possible increment in the host time base.
     @result     The smallest valid increment in the host time base.
 */
-CV_EXPORT uint32_t CVGetHostClockMinimumTimeDelta() __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_4_0);
+CV_EXPORT uint32_t CVGetHostClockMinimumTimeDelta(void) __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_4_0);
 
 #if defined(__cplusplus)
 }
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVImageBuffer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVImageBuffer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVImageBuffer.h	2019-02-22 22:12:29.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVImageBuffer.h	2019-06-02 01:39:36.000000000 -0400
@@ -118,6 +118,10 @@
 // Can be set to kCFBooleanTrue as a hint that the alpha channel is fully opaque.  Not used if the pixel format type has no alpha channel.
 CV_EXPORT const CFStringRef CV_NONNULL kCVImageBufferAlphaChannelIsOpaque __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
+CV_EXPORT const CFStringRef CV_NONNULL kCVImageBufferAlphaChannelModeKey API_AVAILABLE(macosx(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
+CV_EXPORT const CFStringRef CV_NONNULL kCVImageBufferAlphaChannelMode_StraightAlpha API_AVAILABLE(macosx(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
+CV_EXPORT const CFStringRef CV_NONNULL kCVImageBufferAlphaChannelMode_PremultipliedAlpha API_AVAILABLE(macosx(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);	
+
 // Returns the standard integer code point corresponding to a given CoreVideo YCbCrMatrix constant string (in the kCVImageBufferYCbCrMatrix_... family).  Returns 2 (the code point for "unknown") if the string is NULL or not recognized.
 CV_EXPORT int CVYCbCrMatrixGetIntegerCodePointForString( CV_NULLABLE CFStringRef yCbCrMatrixString ) API_AVAILABLE(macosx(10.13), ios(11.0), tvos(11.0), watchos(4.0));
 // Returns the standard integer code point corresponding to a given CoreVideo ColorPrimaries constant string (in the kCVImageBufferColorPrimaries_... family).  Returns 2 (the code point for "unknown") if the string is NULL or not recognized.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVMetalTexture.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVMetalTexture.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVMetalTexture.h	2018-10-19 17:07:06.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVMetalTexture.h	2019-05-18 21:31:32.000000000 -0400
@@ -70,16 +70,22 @@
     @param      upperLeft  - array of two floats where the s and t normalized texture coordinates of the upper right corner of the image will be stored
 */
 CV_EXPORT void CVMetalTextureGetCleanTexCoords( CVMetalTextureRef CV_NONNULL image,
-                                                   float lowerLeft[2],
-                                                   float lowerRight[2],
-                                                   float upperRight[2],
-                                                   float upperLeft[2] ) API_AVAILABLE(macosx(10.11), ios(8.0), tvos(9.0)) __WATCHOS_PROHIBITED;
+                                                   float lowerLeft[CV_NONNULL 2],
+                                                   float lowerRight[CV_NONNULL 2],
+                                                   float upperRight[CV_NONNULL 2],
+                                                   float upperLeft[CV_NONNULL 2] ) API_AVAILABLE(macosx(10.11), ios(8.0), tvos(9.0)) __WATCHOS_PROHIBITED;
 #endif // defined(__OBJC__)
 	
 /*!
     @discussion kCVMetalTextureUsage is a property that can be placed on a CVMetalTextureCache to instruct the MTLTextureUsage of the created MTLTexture. Values for this can can be read from MTLTexture.h
  */
 CV_EXPORT const CFStringRef CV_NONNULL kCVMetalTextureUsage API_AVAILABLE(macosx(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
+	
+	
+/*!
+ @discussion kCVMetalTextureStorageMode is a property that can be placed on a CVMetalTextureCache to instruct the MTLTextureStorageMode of the created MTLTexture. Values for this can can be read from MTLTexture.h
+ */
+CV_EXPORT const CFStringRef CV_NONNULL kCVMetalTextureStorageMode API_AVAILABLE(macosx(10.15), ios(13.0), tvos(13.0)) __WATCHOS_PROHIBITED;
 
 #endif // COREVIDEO_SUPPORTS_METAL
 	
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBuffer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBuffer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBuffer.h	2018-10-19 17:07:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBuffer.h	2019-06-01 16:44:13.000000000 -0400
@@ -159,10 +159,10 @@
 	CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferOpenGLCompatibilityKey API_AVAILABLE(macosx(10.4), ios(4.0), tvos(9.0), watchos(4.0));   // CFBoolean
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferPlaneAlignmentKey API_AVAILABLE(macosx(10.6), ios(4.0), tvos(9.0), watchos(4.0));		    // CFNumber
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferIOSurfacePropertiesKey API_AVAILABLE(macosx(10.6), ios(4.0), tvos(9.0), watchos(4.0));     // CFDictionary; presence requests buffer allocation via IOSurface
-CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferOpenGLESCompatibilityKey API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(macosx) __WATCHOS_PROHIBITED;	    // CFBoolean
+CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferOpenGLESCompatibilityKey API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(macosx, uikitformac) __WATCHOS_PROHIBITED;	    // CFBoolean
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferMetalCompatibilityKey API_AVAILABLE(macosx(10.11), ios(8.0), tvos(9.0), watchos(4.0));	    // CFBoolean
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferOpenGLTextureCacheCompatibilityKey API_AVAILABLE(macosx(10.11)) API_UNAVAILABLE(ios, tvos, watchos);
-CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferOpenGLESTextureCacheCompatibilityKey API_AVAILABLE(ios(9.0), tvos(9.0)) API_UNAVAILABLE(macosx) __WATCHOS_PROHIBITED;
+CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferOpenGLESTextureCacheCompatibilityKey API_AVAILABLE(ios(9.0), tvos(9.0)) API_UNAVAILABLE(macosx, uikitformac) __WATCHOS_PROHIBITED;
 
 /*!
     @typedef	CVPixelBufferRef
@@ -253,7 +253,7 @@
     CFDictionaryRef CV_NULLABLE pixelBufferAttributes,
     CV_RETURNS_RETAINED_PARAMETER CVPixelBufferRef CV_NULLABLE * CV_NONNULL pixelBufferOut) __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_4_0);
 
-typedef void (*CVPixelBufferReleasePlanarBytesCallback)( void * CV_NULLABLE releaseRefCon, const void * CV_NULLABLE dataPtr, size_t dataSize, size_t numberOfPlanes, const void * CV_NULLABLE planeAddresses[] );
+typedef void (*CVPixelBufferReleasePlanarBytesCallback)( void * CV_NULLABLE releaseRefCon, const void * CV_NULLABLE dataPtr, size_t dataSize, size_t numberOfPlanes, const void * CV_NULLABLE planeAddresses[CV_NULLABLE ] );
 
 /*!
     @function   CVPixelBufferCreateWithPlanarBytes
@@ -283,10 +283,10 @@
     void * CV_NULLABLE dataPtr, // pass a pointer to a plane descriptor block, or NULL
     size_t dataSize, // pass size if planes are contiguous, NULL if not
     size_t numberOfPlanes,
-    void * CV_NULLABLE planeBaseAddress[],
-    size_t planeWidth[],
-    size_t planeHeight[],
-    size_t planeBytesPerRow[],
+    void * CV_NULLABLE planeBaseAddress[CV_NONNULL ],
+    size_t planeWidth[CV_NONNULL ],
+    size_t planeHeight[CV_NONNULL ],
+    size_t planeBytesPerRow[CV_NONNULL ],
     CVPixelBufferReleasePlanarBytesCallback CV_NULLABLE releaseCallback,
     void * CV_NULLABLE releaseRefCon,
     CFDictionaryRef CV_NULLABLE pixelBufferAttributes,
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBufferIOSurface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBufferIOSurface.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBufferIOSurface.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBufferIOSurface.h	2019-06-02 01:41:26.000000000 -0400
@@ -0,0 +1,93 @@
+/*
+ *  CVPixelBufferIOSurface.h
+ *  CoreVideo
+ *
+ *  Copyright (c) 2010-2017 Apple Inc. All rights reserved.
+ *
+ */
+ 
+  /*! @header CVPixelBufferIOSurface.h
+	@copyright 2010-2017 Apple Inc. All rights reserved.
+	@availability Mac OS X 10.4 or later; iOS 11 or later
+    @discussion routines for accessing and manipulating IOSurface backings for CVPixelBuffers
+		   
+*/
+
+#if !defined(__COREVIDEO_CVPIXELBUFFERIOSURFACE_H__)
+#define __COREVIDEO_CVPIXELBUFFERIOSURFACE_H__ 1
+
+#include <TargetConditionals.h>
+#include <CoreVideo/CVBase.h>
+#include <CoreVideo/CVPixelBuffer.h>
+
+#if COREVIDEO_SUPPORTS_IOSURFACE
+#if COREVIDEO_USE_IOSURFACEREF
+#if __has_include(<IOSurface/IOSurfaceRef.h>)
+#include <IOSurface/IOSurfaceRef.h>
+#define COREVIDEO_INCLUDED_IOSURFACE_HEADER_FILE 1
+#endif
+#else
+#if __has_include(<IOSurface/IOSurface.h>)
+#include <IOSurface/IOSurface.h>
+#define COREVIDEO_INCLUDED_IOSURFACE_HEADER_FILE 1
+#endif
+#endif
+#endif // COREVIDEO_SUPPORTS_IOSURFACE
+
+
+#if defined(__cplusplus)
+extern "C" {
+#endif
+
+// Ensures that CGLTexImageIOSurface2D() will succeed in creating a valid texture object from the CVPixelBuffer's IOSurface.
+CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferIOSurfaceOpenGLTextureCompatibilityKey API_AVAILABLE(macosx(10.6)) __IOS_PROHIBITED __TVOS_PROHIBITED __WATCHOS_PROHIBITED;	// CFBoolean
+// Ensures that CGLTexImageIOSurface2D() will succeed in creating a valid texture object from the CVPixelBuffer's IOSurface AND that the resulting texture may be used as a color buffer attachment to a OpenGL frame buffer object.
+CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferIOSurfaceOpenGLFBOCompatibilityKey API_AVAILABLE(macosx(10.6)) __IOS_PROHIBITED __TVOS_PROHIBITED __WATCHOS_PROHIBITED;	// CFBoolean
+// Ensures that the CVPixelBuffer's IOSurfaceRef can be displayed in an CoreAnimation CALayer.
+CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferIOSurfaceCoreAnimationCompatibilityKey AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;	// CFBoolean
+
+// Ensures that OpenGLES can create a valid texture object from IOSurface-backed CVPixelBuffers.
+CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferIOSurfaceOpenGLESTextureCompatibilityKey API_AVAILABLE(ios(5.0), tvos(9.0)) API_UNAVAILABLE(macosx, uikitformac) __WATCHOS_PROHIBITED;	// CFBoolean
+// Ensures that OpenGLES can create a valid texture object from IOSurface-backed CVPixelBuffers AND that the resulting texture may be used as a color buffer attachment to a OpenGLES frame buffer object.
+CV_EXPORT const CFStringRef CV_NONNULL kCVPixelBufferIOSurfaceOpenGLESFBOCompatibilityKey API_AVAILABLE(ios(5.0), tvos(9.0)) API_UNAVAILABLE(macosx, uikitformac) __WATCHOS_PROHIBITED;	// CFBoolean
+    
+#if COREVIDEO_SUPPORTS_IOSURFACE
+#if COREVIDEO_INCLUDED_IOSURFACE_HEADER_FILE
+
+/*!
+	@function   CVPixelBufferGetIOSurface
+	@abstract   Returns the IOSurface backing the pixel buffer, or NULL if it is not backed by an IOSurface.
+	@param      pixelBuffer Target PixelBuffer.
+*/
+CV_EXPORT IOSurfaceRef CV_NULLABLE CVPixelBufferGetIOSurface(CVPixelBufferRef CV_NULLABLE pixelBuffer) API_AVAILABLE(macosx(10.6), ios(4.0), tvos(9.0), watchos(4.0));
+
+/*!
+    @function   CVPixelBufferCreateWithIOSurface
+    @abstract   Call to create a single CVPixelBuffer for a passed-in IOSurface.
+    @discussion The CVPixelBuffer will retain the IOSurface.
+    	IMPORTANT NOTE: If you are using IOSurface to share CVPixelBuffers between processes
+    	and those CVPixelBuffers are allocated via a CVPixelBufferPool, it is important
+    	that the CVPixelBufferPool does not reuse CVPixelBuffers whose IOSurfaces are still
+    	in use in other processes.  
+    	CoreVideo and IOSurface will take care of this for if you use IOSurfaceCreateMachPort 
+    	and IOSurfaceLookupFromMachPort, but NOT if you pass IOSurfaceIDs.
+    @param      surface		            The IOSurface to wrap.
+    @param      pixelBufferAttributes   A dictionary with additional attributes for a a pixel buffer. This parameter is optional. See PixelBufferAttributes for more details.
+    @param      pixelBufferOut          The new pixel buffer will be returned here
+    @result     returns kCVReturnSuccess on success.
+*/
+CV_EXPORT CVReturn CVPixelBufferCreateWithIOSurface(
+		CFAllocatorRef CV_NULLABLE allocator,
+		IOSurfaceRef CV_NONNULL surface,
+		CFDictionaryRef CV_NULLABLE pixelBufferAttributes,
+		CVPixelBufferRef CV_NULLABLE * CV_NONNULL pixelBufferOut) __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_4_0);
+
+#endif
+#endif // COREVIDEO_SUPPORTS_IOSURFACE
+
+
+#if defined(__cplusplus)
+}
+#endif
+
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelFormatDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelFormatDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelFormatDescription.h	2018-10-16 01:39:10.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelFormatDescription.h	2019-06-01 16:44:13.000000000 -0400
@@ -111,7 +111,7 @@
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelFormatCGBitmapContextCompatibility API_AVAILABLE(macosx(10.4), ios(4.0), tvos(9.0), watchos(4.0));
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelFormatCGImageCompatibility API_AVAILABLE(macosx(10.4), ios(4.0), tvos(9.0), watchos(4.0));
 CV_EXPORT const CFStringRef CV_NONNULL kCVPixelFormatOpenGLCompatibility API_AVAILABLE(macosx(10.4), ios(4.0), tvos(9.0), watchos(4.0));
-CV_EXPORT const CFStringRef CV_NONNULL kCVPixelFormatOpenGLESCompatibility API_AVAILABLE(ios(5.0), tvos(9.0)) API_UNAVAILABLE(macosx) __WATCHOS_PROHIBITED;
+CV_EXPORT const CFStringRef CV_NONNULL kCVPixelFormatOpenGLESCompatibility API_AVAILABLE(ios(5.0), tvos(9.0)) API_UNAVAILABLE(macosx, uikitformac) __WATCHOS_PROHIBITED;
     
 /* This callback routine implements code to handle the functionality of CVPixelBufferFillExtendedPixels.  
    For custom pixel formats where you will never need to use that call, this is not required. */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CoreVideo.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CoreVideo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CoreVideo.h	2018-10-19 17:07:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CoreVideo.h	2019-05-31 03:59:29.000000000 -0400
@@ -29,6 +29,7 @@
 #include <CoreVideo/CVPixelBuffer.h>
 #include <CoreVideo/CVPixelBufferPool.h>
 
+
 #if COREVIDEO_SUPPORTS_OPENGL
 #include <CoreVideo/CVOpenGLBuffer.h>
 #include <CoreVideo/CVOpenGLBufferPool.h>

```