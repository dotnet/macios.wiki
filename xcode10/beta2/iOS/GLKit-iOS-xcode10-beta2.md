#GLKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h	2018-05-31 04:40:29.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h	2018-06-14 08:49:30.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <TargetConditionals.h>
 #import <os/availability.h>
-#if TARGET_OS_IPHONE
+#if TARGET_OS_IPHONE && (!0 || !0)
 #import <OpenGLES/gltypes.h>
 #else // !TARGET_OS_IPHONE
 #import <OpenGL/gltypes.h>
@@ -20,7 +20,7 @@
 	#define GLK_EXTERN extern 
 #endif
 
-#if TARGET_OS_IPHONE
+#if TARGET_OS_IPHONE && (!0 || !0)
 #import <OpenGLES/OpenGLESAvailability.h>
 #define OPENGL_DEPRECATED(...)
 #else

```