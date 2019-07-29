#GLKit.framework

``` diff
diff -ruN /tmp/16603-10181/GLKit.framework/Headers/GLKEffectPropertyFog.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyFog.h
--- /tmp/16603-10181/GLKit.framework/Headers/GLKEffectPropertyFog.h	2019-07-29 14:47:29.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyFog.h	2019-07-20 08:27:48.000000000 -0400
@@ -13,7 +13,7 @@
     GLKFogModeExp=0,
     GLKFogModeExp2,
     GLKFogModeLinear
-} API_AVAILABLE(macos(10.8), ios(5.0));
+} NS_ENUM_AVAILABLE(10_8, 5_0);
 
 
 /*
diff -ruN /tmp/16603-10181/GLKit.framework/Headers/GLKEffectPropertyLight.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyLight.h
--- /tmp/16603-10181/GLKit.framework/Headers/GLKEffectPropertyLight.h	2019-07-29 14:47:29.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyLight.h	2019-07-20 08:27:48.000000000 -0400
@@ -12,7 +12,7 @@
 {
     GLKLightingTypePerVertex,
     GLKLightingTypePerPixel
-} API_AVAILABLE(macos(10.8), ios(5.0));
+} NS_ENUM_AVAILABLE(10_8, 5_0);
 
 /*
  GLKEffectPropertyLight
diff -ruN /tmp/16603-10181/GLKit.framework/Headers/GLKEffectPropertyTexture.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTexture.h
--- /tmp/16603-10181/GLKit.framework/Headers/GLKEffectPropertyTexture.h	2019-07-29 14:47:29.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTexture.h	2019-07-20 08:27:48.000000000 -0400
@@ -20,7 +20,7 @@
     GLKTextureTarget2D = GL_TEXTURE_2D,
     GLKTextureTargetCubeMap = GL_TEXTURE_CUBE_MAP,
     GLKTextureTargetCt = 2
-} API_AVAILABLE(macos(10.8), ios(5.0));
+} NS_ENUM_AVAILABLE(10_8, 5_0);
 
 // Texture env mode
 typedef NS_ENUM(GLint, GLKTextureEnvMode)
@@ -28,7 +28,7 @@
     GLKTextureEnvModeReplace,
     GLKTextureEnvModeModulate,
     GLKTextureEnvModeDecal
-} API_AVAILABLE(macos(10.8), ios(5.0));
+} NS_ENUM_AVAILABLE(10_8, 5_0);
 
 
 // GLKEffectPropertyTexture
diff -ruN /tmp/16603-10181/GLKit.framework/Headers/GLKEffects.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffects.h
--- /tmp/16603-10181/GLKit.framework/Headers/GLKEffects.h	2019-07-29 14:47:29.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffects.h	2019-07-20 08:27:48.000000000 -0400
@@ -18,4 +18,4 @@
     GLKVertexAttribColor,
     GLKVertexAttribTexCoord0,
     GLKVertexAttribTexCoord1
-} API_AVAILABLE(macos(10.8), ios(5.0));
+} NS_ENUM_AVAILABLE(10_8, 5_0);
diff -ruN /tmp/16603-10181/GLKit.framework/Headers/GLKTextureLoader.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKTextureLoader.h
--- /tmp/16603-10181/GLKit.framework/Headers/GLKTextureLoader.h	2019-07-29 14:47:29.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKTextureLoader.h	2019-07-20 08:27:48.000000000 -0400
@@ -47,7 +47,7 @@
  For compressed formats, this option must be omitted, or false.
  False by default.
  */
-GLK_EXTERN NSString *const GLKTextureLoaderApplyPremultiplication API_AVAILABLE(macos(10.8), ios(5.0)) OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
+GLK_EXTERN NSString *const GLKTextureLoaderApplyPremultiplication NS_AVAILABLE(10_8, 5_0) OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
 
 /*
  GLKTextureLoaderGenerateMipmaps - A boolean NSNumber
@@ -55,13 +55,13 @@
  Generates mipmap levels for all faces when used with cube maps.
  Sets GL_TEXTURE_MIN_FILTER parameter to GL_LINEAR_MIPMAP_LINEAR when true.
  False by default. */
-GLK_EXTERN NSString *const GLKTextureLoaderGenerateMipmaps API_AVAILABLE(macos(10.8), ios(5.0)) OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
+GLK_EXTERN NSString *const GLKTextureLoaderGenerateMipmaps NS_AVAILABLE(10_8, 5_0) OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
 
 /*
  GLKTextureLoaderOriginBottomLeft - A boolean NSNumber.
  Transform image data to match OpenGL's bottom left orientation specification.
  False by default. */
-GLK_EXTERN NSString *const GLKTextureLoaderOriginBottomLeft API_AVAILABLE(macos(10.8), ios(5.0)) OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
+GLK_EXTERN NSString *const GLKTextureLoaderOriginBottomLeft NS_AVAILABLE(10_8, 5_0) OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
 
 /*
  GLKTextureLoaderGrayscaleAsAlpha - A boolean NSNumber.
@@ -121,7 +121,7 @@
     GLKTextureLoaderErrorInvalidEAGLContext = 17,
     GLKTextureLoaderErrorIncompatibleFormatSRGB = 18,
     GLKTextureLoaderErrorUnsupportedTextureTarget = 19,
-} API_AVAILABLE(macos(10.8), ios(5.0));
+} NS_ENUM_AVAILABLE(10_8, 5_0);
 
 #pragma mark -
 #pragma mark GLKTextureInfo
@@ -135,7 +135,7 @@
     GLKTextureInfoAlphaStateNone = 0,
     GLKTextureInfoAlphaStateNonPremultiplied,
     GLKTextureInfoAlphaStatePremultiplied
-} API_AVAILABLE(macos(10.8), ios(5.0));
+} NS_ENUM_AVAILABLE(10_8, 5_0);
 
 /*
  Image origin of loaded texture
@@ -145,7 +145,7 @@
     GLKTextureInfoOriginUnknown = 0,
     GLKTextureInfoOriginTopLeft,
     GLKTextureInfoOriginBottomLeft
-} API_AVAILABLE(macos(10.8), ios(5.0));
+} NS_ENUM_AVAILABLE(10_8, 5_0);
 
 /*
  Immutable Texture Object Data
diff -ruN /tmp/16603-10181/GLKit.framework/Headers/GLKitBase.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h
--- /tmp/16603-10181/GLKit.framework/Headers/GLKitBase.h	2019-07-29 14:47:29.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h	2019-07-25 17:55:26.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <TargetConditionals.h>
 #import <os/availability.h>
-#if TARGET_OS_IPHONE && (!defined(TARGET_OS_UIKITFORMAC) || !TARGET_OS_UIKITFORMAC)
+#if TARGET_OS_IPHONE && (!defined(TARGET_OS_MACCATALYST) || !TARGET_OS_MACCATALYST)
 #import <OpenGLES/gltypes.h>
 #else // !TARGET_OS_IPHONE
 #import <OpenGL/gltypes.h>
@@ -20,7 +20,7 @@
 	#define GLK_EXTERN extern 
 #endif
 
-#if TARGET_OS_IPHONE && (!defined(TARGET_OS_UIKITFORMAC) || !TARGET_OS_UIKITFORMAC)
+#if TARGET_OS_IPHONE && (!defined(TARGET_OS_MACCATALYST) || !TARGET_OS_MACCATALYST)
 #import <OpenGLES/OpenGLESAvailability.h>
 #define OPENGL_DEPRECATED(...)
 #else

```