#GLKit.framework
https://github.com/xamarin/xamarin-macios/pull/4245

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKBaseEffect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKBaseEffect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKBaseEffect.h	2018-04-25 17:35:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKBaseEffect.h	2018-05-31 01:41:05.000000000 -0700
@@ -6,13 +6,6 @@
 //
 
 #import <GLKit/GLKitBase.h>
-
-#if TARGET_OS_IPHONE
-#import <OpenGLES/gltypes.h>
-#else // !TARGET_OS_IPHONE
-#import <OpenGL/gltypes.h>
-#endif // !TARGET_OS_IPHONE
-
 #import <GLKit/GLKNamedEffect.h>
 #import <GLKit/GLKEffectPropertyTransform.h>
 #import <GLKit/GLKEffectPropertyLight.h>
@@ -105,7 +98,8 @@
 @class GLKEffectPropertyTexture;
 
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKBaseEffect : NSObject <GLKNamedEffect>
 {
     @protected
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectProperty.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectProperty.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectProperty.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectProperty.h	2018-05-30 21:10:58.000000000 -0700
@@ -6,13 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
-
-#if TARGET_OS_IPHONE
-#import <OpenGLES/gltypes.h>
-#else // !TARGET_OS_IPHONE
-#import <OpenGL/gltypes.h>
-#endif // !TARGET_OS_IPHONE
-
+#import <GLKit/GLKitBase.h>
 #import <GLKit/GLKMath.h>
 
 
@@ -36,7 +30,8 @@
 NS_ASSUME_NONNULL_BEGIN
 typedef struct GLKEffectPropertyPrv *GLKEffectPropertyPrvPtr;
 
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKEffectProperty : NSObject 
 {
     @protected
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyFog.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyFog.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyFog.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyFog.h	2018-05-30 21:10:59.000000000 -0700
@@ -4,7 +4,7 @@
 //
 //  Copyright (c) 2011-2012 Apple Inc. All rights reserved.
 //
-
+#import <GLKit/GLKitBase.h>
 #import <GLKit/GLKEffectProperty.h>
 
 // Fog modes per the OpenGL ES 1.1 specification
@@ -32,7 +32,8 @@
       end             1.0
 */
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKEffectPropertyFog : GLKEffectProperty 
 {
     @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyLight.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyLight.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyLight.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyLight.h	2018-05-30 21:10:59.000000000 -0700
@@ -4,7 +4,7 @@
 //
 //  Copyright (c) 2011-2012 Apple Inc. All rights reserved.
 //
-
+#import <GLKit/GLKitBase.h>
 #import <GLKit/GLKEffectProperty.h>
 #import <GLKit/GLKEffectPropertyTransform.h>
 
@@ -48,7 +48,8 @@
  spot light.
 */
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKEffectPropertyLight : GLKEffectProperty 
 {
     @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyMaterial.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyMaterial.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyMaterial.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyMaterial.h	2018-05-30 21:10:59.000000000 -0700
@@ -4,7 +4,7 @@
 //
 //  Copyright (c) 2011-2012 Apple Inc. All rights reserved.
 //
-
+#import <GLKit/GLKitBase.h>
 #import <GLKit/GLKEffectProperty.h>
 
 /*
@@ -14,7 +14,8 @@
  accordance with the specification and lighting behavior of OpenGL ES 1.1.
 */
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKEffectPropertyMaterial : GLKEffectProperty
 {    
     @private
@@ -32,4 +33,4 @@
 @property (nonatomic, assign) GLfloat          shininess;              // 0.0
 
 @end
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTexture.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTexture.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTexture.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTexture.h	2018-05-30 21:10:59.000000000 -0700
@@ -4,7 +4,7 @@
 //
 //  Copyright (c) 2011-2012 Apple Inc. All rights reserved.
 //
-
+#import <GLKit/GLKitBase.h>
 #if TARGET_OS_IPHONE
 #import <OpenGLES/ES2/gl.h>
 #else // !TARGET_OS_IPHONE
@@ -35,7 +35,8 @@
 //
 // GLKEffectPropertyTexture simply contains properties to configure GL texture rendering.
 //
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKEffectPropertyTexture : GLKEffectProperty
 {
     // Texture Enabled
@@ -58,4 +59,4 @@
 @property (nonatomic, assign) GLKTextureEnvMode    envMode;    // GLKTextureEnvModeModulate
 
 @end
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTransform.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTransform.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTransform.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKEffectPropertyTransform.h	2018-05-30 21:10:59.000000000 -0700
@@ -4,7 +4,7 @@
 //
 //  Copyright (c) 2011-2012 Apple Inc. All rights reserved.
 //
-
+#import <GLKit/GLKitBase.h>
 #import <GLKit/GLKEffectProperty.h>
 #import <GLKit/GLKMath.h>
 
@@ -24,7 +24,8 @@
  a current result with respect to the modelviewMatrix.
 */
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKEffectPropertyTransform : GLKEffectProperty 
 {
     @private
@@ -41,4 +42,4 @@
 @property (nonatomic, readonly) GLKMatrix3   normalMatrix;                                       // Identity 
 
 @end
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKModel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKModel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKModel.h	2018-04-25 17:35:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKModel.h	2018-05-30 21:11:25.000000000 -0700
@@ -6,12 +6,6 @@
 #import <Availability.h>
 #import <ModelIO/ModelIO.h>
 #import <GLKit/GLKitBase.h>
-#if TARGET_OS_IPHONE
-#import <OpenGLES/gltypes.h>
-#else // !TARGET_OS_IPHONE
-#import <OpenGL/gltypes.h>
-#endif // !TARGET_OS_IPHONE
-
 
 /*!
  @group GLKModelErrors
@@ -20,11 +14,11 @@
 /*!
  @constant kGLKModelErrorDomain
  */
-GLK_EXTERN NSString * __nonnull const kGLKModelErrorDomain NS_AVAILABLE(10_11, 9_0);
+GLK_EXTERN NSString * __nonnull const kGLKModelErrorDomain OPENGL_DEPRECATED(10.11,10.14) OPENGLES_DEPRECATED(ios(9.0, 12.0), tvos(9.0, 12.0));
 /*!
  @constant kGLKModelErrorKey
  */
-GLK_EXTERN NSString * __nonnull const kGLKModelErrorKey NS_AVAILABLE(10_11, 9_0);
+GLK_EXTERN NSString * __nonnull const kGLKModelErrorKey OPENGL_DEPRECATED(10.11,10.14) OPENGLES_DEPRECATED(ios(9.0,12.0), tvos(9.0,12.0));
 
 
 
@@ -32,7 +26,8 @@
  @class GLKMeshBufferAllocator
  @abstract Allocator passed to MDLAsset init method to load vertex and index data directly into OpenGL buffer object
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+
+OPENGL_DEPRECATED(10.11,10.14) OPENGLES_DEPRECATED(ios(9.0,12.0), tvos(9.0,12.0))
 @interface GLKMeshBufferAllocator : NSObject<MDLMeshBufferAllocator>
 
 @end
@@ -42,7 +37,8 @@
  @abstract Mesh buffers created when  needs to allocate memory to back vertex or index data
  @discussion Memory backing these buffer are OpenGL buffers. Model I/O will load index and vertex data from from a model asset directly in to the OpenGL buffer object.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+
+OPENGL_DEPRECATED(10.11,10.14) OPENGLES_DEPRECATED(ios(9.0,12.0), tvos(9.0, 12.0))
 @interface GLKMeshBuffer : NSObject <MDLMeshBuffer>
 
 /*!
@@ -89,7 +85,8 @@
 
 @class GLKMesh;
 
-NS_CLASS_AVAILABLE(10_11, 9_0)
+
+OPENGL_DEPRECATED(10.11,10.14) OPENGLES_DEPRECATED(ios(9.0,12.0), tvos(9.0, 12.0))
 @interface GLKSubmesh : NSObject
 
 /*!
@@ -142,7 +139,8 @@
 
 @end
 
-NS_CLASS_AVAILABLE(10_11, 9_0)
+
+OPENGL_DEPRECATED(10.11,10.14) OPENGLES_DEPRECATED(ios(9.0,12.0), tvos(9.0, 12.0))
 @interface GLKMesh : NSObject
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKReflectionMapEffect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKReflectionMapEffect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKReflectionMapEffect.h	2018-04-27 19:52:43.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKReflectionMapEffect.h	2018-05-31 01:40:28.000000000 -0700
@@ -118,7 +118,8 @@
 */
 
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKReflectionMapEffect : GLKBaseEffect <GLKNamedEffect>
 {
     @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKSkyboxEffect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKSkyboxEffect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKSkyboxEffect.h	2018-04-27 19:52:04.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKSkyboxEffect.h	2018-05-31 01:41:05.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <GLKit/GLKBaseEffect.h>
 
+
 /*
  GLKSkyboxEffect
 
@@ -77,7 +78,8 @@
 */
 
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKSkyboxEffect : NSObject <GLKNamedEffect>
 {
     @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKTextureLoader.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKTextureLoader.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKTextureLoader.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKTextureLoader.h	2018-05-19 04:28:28.000000000 -0700
@@ -25,18 +25,13 @@
  */
 
 #import <CoreGraphics/CoreGraphics.h>
-
 #import <Foundation/Foundation.h>
-
+#import <GLKit/GLKitBase.h>
 #if TARGET_OS_IPHONE
 #import <OpenGLES/EAGL.h>
-#import <OpenGLES/gltypes.h>
-#else // !TARGET_OS_IPHONE
-#import <OpenGL/gltypes.h>
+#else //!TARGET_OS_IPHONE
 #import <AppKit/AppKit.h>
-#endif // !TARGET_OS_IPHONE
-
-#import <GLKit/GLKitBase.h>
+#endif //!TARGET_OS_IPHONE
 
 NS_ASSUME_NONNULL_BEGIN
 #pragma mark -
@@ -52,7 +47,7 @@
  For compressed formats, this option must be omitted, or false.
  False by default.
  */
-GLK_EXTERN NSString *const GLKTextureLoaderApplyPremultiplication NS_AVAILABLE(10_8, 5_0);
+GLK_EXTERN NSString *const GLKTextureLoaderApplyPremultiplication NS_AVAILABLE(10_8, 5_0) OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
 
 /*
  GLKTextureLoaderGenerateMipmaps - A boolean NSNumber
@@ -60,13 +55,13 @@
  Generates mipmap levels for all faces when used with cube maps.
  Sets GL_TEXTURE_MIN_FILTER parameter to GL_LINEAR_MIPMAP_LINEAR when true.
  False by default. */
-GLK_EXTERN NSString *const GLKTextureLoaderGenerateMipmaps NS_AVAILABLE(10_8, 5_0);
+GLK_EXTERN NSString *const GLKTextureLoaderGenerateMipmaps NS_AVAILABLE(10_8, 5_0) OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
 
 /*
  GLKTextureLoaderOriginBottomLeft - A boolean NSNumber.
  Transform image data to match OpenGL's bottom left orientation specification.
  False by default. */
-GLK_EXTERN NSString *const GLKTextureLoaderOriginBottomLeft NS_AVAILABLE(10_8, 5_0);
+GLK_EXTERN NSString *const GLKTextureLoaderOriginBottomLeft NS_AVAILABLE(10_8, 5_0) OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
 
 /*
  GLKTextureLoaderGrayscaleAsAlpha - A boolean NSNumber.
@@ -75,7 +70,7 @@
  Has no effect on non-grayscale images and on OS X.
  False by default.
  */
-GLK_EXTERN NSString *const GLKTextureLoaderGrayscaleAsAlpha NS_AVAILABLE_IOS(5_0);
+GLK_EXTERN NSString *const GLKTextureLoaderGrayscaleAsAlpha; API_UNAVAILABLE(macos) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
 
 
 /*
@@ -85,7 +80,7 @@
  False by default.
  */
 #if TARGET_OS_IPHONE || defined(MAC_OS_X_VERSION_10_9)
-GLK_EXTERN NSString *const GLKTextureLoaderSRGB NS_AVAILABLE(10_9, 7_0);
+GLK_EXTERN NSString *const GLKTextureLoaderSRGB  OPENGL_DEPRECATED(10.9,10.14) OPENGLES_DEPRECATED(ios(7.0,12.0), tvos(9.0,12.0));
 #else
 GLK_EXTERN NSString *const GLKTextureLoaderSRGB;
 #endif
@@ -93,13 +88,13 @@
 /*
  Error domain for GLKTextureLoader
  */
-GLK_EXTERN NSString *const GLKTextureLoaderErrorDomain NS_AVAILABLE(10_8, 5_0);
+GLK_EXTERN NSString *const GLKTextureLoaderErrorDomain OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
 
 /*
  Error keys for obtaining more error information
  */
-GLK_EXTERN NSString *const GLKTextureLoaderErrorKey NS_AVAILABLE(10_8, 5_0);
-GLK_EXTERN NSString *const GLKTextureLoaderGLErrorKey NS_AVAILABLE(10_8, 5_0);
+GLK_EXTERN NSString *const GLKTextureLoaderErrorKey OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
+GLK_EXTERN NSString *const GLKTextureLoaderGLErrorKey OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0));
 
 /*
  Error codes
@@ -155,7 +150,8 @@
 /*
  Immutable Texture Object Data
  */
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKTextureInfo : NSObject <NSCopying>
 {
 @private
@@ -190,7 +186,8 @@
 
 typedef void (^GLKTextureLoaderCallback) (GLKTextureInfo * __nullable textureInfo, NSError * __nullable outError);
 
-NS_CLASS_AVAILABLE(10_8, 5_0)
+
+OPENGL_DEPRECATED(10.8,10.14) OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
 @interface GLKTextureLoader : NSObject
 {
     
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKView.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKView.h	2018-05-30 21:10:59.000000000 -0700
@@ -6,7 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
-
+#import <GLKit/GLKitBase.h>
 #import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -55,7 +55,9 @@
 #pragma mark GLKView
 #pragma mark -
 
-NS_CLASS_AVAILABLE(NA, 5_0)
+
+OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
+API_UNAVAILABLE(macos)
 @interface GLKView : UIView <NSCoding>
 {
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKViewController.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKViewController.h	2018-05-30 21:10:59.000000000 -0700
@@ -18,7 +18,8 @@
 #pragma mark GLKViewController
 #pragma mark -
 
-NS_CLASS_AVAILABLE(NA, 5_0)
+OPENGLES_DEPRECATED(ios(5.0,12.0), tvos(9.0,12.0))
+API_UNAVAILABLE(macos)
 @interface GLKViewController : UIViewController <NSCoding, GLKViewDelegate>
 {
     
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h	2018-04-25 17:21:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKitBase.h	2018-05-30 21:10:59.000000000 -0700
@@ -6,7 +6,12 @@
 */
 
 #import <TargetConditionals.h>
-
+#import <os/availability.h>
+#if TARGET_OS_IPHONE
+#import <OpenGLES/gltypes.h>
+#else // !TARGET_OS_IPHONE
+#import <OpenGL/gltypes.h>
+#endif // !TARGET_OS_IPHONE
 #define GLK_INLINE	static __inline__
 
 #ifdef __cplusplus
@@ -15,3 +20,11 @@
 	#define GLK_EXTERN extern 
 #endif
 
+#if TARGET_OS_IPHONE
+#import <OpenGLES/OpenGLESAvailability.h>
+#define OPENGL_DEPRECATED(...)
+#else
+#import <OpenGL/OpenGLAvailability.h>
+#define OPENGLES_DEPRECATED(...)
+#endif
+

```