#GLKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h	2018-10-19 17:05:55.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h	2019-06-01 16:44:16.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <TargetConditionals.h>
 #import <os/availability.h>
-#if TARGET_OS_IPHONE && (!0 || !0)
+#if TARGET_OS_IPHONE && (!defined(TARGET_OS_UIKITFORMAC) || !TARGET_OS_UIKITFORMAC)
 #import <OpenGLES/gltypes.h>
 #else // !TARGET_OS_IPHONE
 #import <OpenGL/gltypes.h>
@@ -20,7 +20,7 @@
 	#define GLK_EXTERN extern 
 #endif
 
-#if TARGET_OS_IPHONE && (!0 || !0)
+#if TARGET_OS_IPHONE && (!defined(TARGET_OS_UIKITFORMAC) || !TARGET_OS_UIKITFORMAC)
 #import <OpenGLES/OpenGLESAvailability.h>
 #define OPENGL_DEPRECATED(...)
 #else

```