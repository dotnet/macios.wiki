#GLKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h	2020-08-13 13:16:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h	2020-08-10 13:39:30.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <TargetConditionals.h>
 #import <os/availability.h>
-#if TARGET_OS_IPHONE && __has_include("OpenGLES/gltypes.h")
+#if TARGET_OS_IPHONE && ((!defined(TARGET_OS_MACCATALYST) || !TARGET_OS_MACCATALYST) && (!defined(TARGET_OS_MACCATALYST) || !TARGET_OS_MACCATALYST))
 #import <OpenGLES/gltypes.h>
 #else // !TARGET_OS_IPHONE
 #import <OpenGL/gltypes.h>
@@ -20,7 +20,7 @@
 	#define GLK_EXTERN extern 
 #endif
 
-#if TARGET_OS_IPHONE && __has_include("OpenGLES/OpenGLESAvailability.h")
+#if TARGET_OS_IPHONE && ((!defined(TARGET_OS_MACCATALYST) || !TARGET_OS_MACCATALYST) && (!defined(TARGET_OS_MACCATALYST) || !TARGET_OS_MACCATALYST))
 #import <OpenGLES/OpenGLESAvailability.h>
 #define OPENGL_DEPRECATED(...)
 #else

```