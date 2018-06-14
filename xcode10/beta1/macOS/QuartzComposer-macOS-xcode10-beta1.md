#QuartzComposer.framework
https://github.com/xamarin/xamarin-macios/pull/4258

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h	2017-07-17 22:35:56.000000000 -0400
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h	2018-05-15 17:05:53.000000000 -0400
@@ -35,8 +35,6 @@
 extern NSString* const QCCompositionInputImageKey; //Image port
 extern NSString* const QCCompositionInputSourceImageKey; //Image port
 extern NSString* const QCCompositionInputDestinationImageKey; //Image port
-extern NSString* const QCCompositionInputRSSFeedURLKey; //String port (must be passed a http or feed scheme URL)
-extern NSString* const QCCompositionInputRSSArticleDurationKey; //Number port (expressed in seconds)
 extern NSString* const QCCompositionInputPreviewModeKey; //Boolean port
 extern NSString* const QCCompositionInputXKey; //Number port (normalized to the image width with the origin on the left)
 extern NSString* const QCCompositionInputYKey; //Number port (normalized to the image height with the origin at the bottom)
@@ -93,12 +91,6 @@
 */
 extern NSString* const QCCompositionProtocolScreenSaver;
 
-/* Composition RSS visualizer protocol (the composition acts as a visualizer for a RSS feed):
-- QCCompositionInputRSSFeedURLKey: RSS Feed URL
-- QCCompositionInputRSSArticleDurationKey (optional): The display duration of each feed article
-*/
-extern NSString* const QCCompositionProtocolRSSVisualizer;
-
 /* Composition music visualizer protocol (the composition acts as a visualizer for music):
 - QCCompositionInputAudioPeakKey: the instantaneous audio peak
 - QCCompositionInputAudioSpectrumKey: the instantaneous audio spectrum
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionLayer.h	2017-07-17 22:35:56.000000000 -0400
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionLayer.h	2018-05-15 17:05:53.000000000 -0400
@@ -2,6 +2,8 @@
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
 
+#import <QuartzComposer/QuartzComposerDefines.h>
+
 #import <Foundation/Foundation.h>
 
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
@@ -21,6 +23,7 @@
 */
 
 /* Quartz Composer Composition Core Animation layer */
+QC_GL_CLASS_DEPRECATED(10_5, 10_14)
 @interface QCCompositionLayer : CAOpenGLLayer <QCCompositionRenderer>
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugIn.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugIn.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugIn.h	2017-07-17 22:35:56.000000000 -0400
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugIn.h	2018-05-15 17:05:53.000000000 -0400
@@ -2,6 +2,8 @@
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
 
+#import <QuartzComposer/QuartzComposerDefines.h>
+
 #import <Foundation/Foundation.h>
 #import <ApplicationServices/ApplicationServices.h>
 #import <OpenGL/OpenGL.h>
@@ -131,7 +133,7 @@
 The plug-in must save / restore all the OpenGL states it changes except the ones defined by GL_CURRENT_BIT.
 You can retrieve the corresponding OpenGL pixel format using CGLGetPixelFormat().
 */
-- (CGLContextObj) CGLContextObj;
+- (CGLContextObj) CGLContextObj QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Convenience method that returns an image provider from a single memory buffer, which must not be modified anymore until the release callback is called.
@@ -147,7 +149,7 @@
 The "shouldColorMatch" argument should be NO if the image should not be color matched (e.g. it's a mask or gradient).
 The release callback must be defined and will be called and passed the texture name and info arguments when the OpenGL texture is not needed anymore - note that the callback can be called from any thread at any time.
 */
-- (id) outputImageProviderFromTextureWithPixelFormat:(NSString*)format pixelsWide:(NSUInteger)width pixelsHigh:(NSUInteger)height name:(GLuint)name flipped:(BOOL)flipped releaseCallback:(QCPlugInTextureReleaseCallback)callback releaseContext:(void*)context colorSpace:(CGColorSpaceRef)colorSpace shouldColorMatch:(BOOL)colorMatch;
+- (id) outputImageProviderFromTextureWithPixelFormat:(NSString*)format pixelsWide:(NSUInteger)width pixelsHigh:(NSUInteger)height name:(GLuint)name flipped:(BOOL)flipped releaseCallback:(QCPlugInTextureReleaseCallback)callback releaseContext:(void*)context colorSpace:(CGColorSpaceRef)colorSpace shouldColorMatch:(BOOL)colorMatch QC_GL_DEPRECATED(10_5, 10_14);
 
 @end
 
@@ -211,47 +213,47 @@
 Neither the content of the texture nor its states (e.g. wrap mode) must be modified: you can only draw with it.
 The created texture is only valid in the plug-in context.
 */
-- (BOOL) lockTextureRepresentationWithColorSpace:(CGColorSpaceRef)colorSpace forBounds:(NSRect)bounds;
+- (BOOL) lockTextureRepresentationWithColorSpace:(CGColorSpaceRef)colorSpace forBounds:(NSRect)bounds QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Returns the width and height of the texture expressed in pixels (those might not match the requested bounds if they were greater than the maximum supported texture size).
 */
-- (NSUInteger) texturePixelsWide;
-- (NSUInteger) texturePixelsHigh;
+- (NSUInteger) texturePixelsWide QC_GL_DEPRECATED(10_5, 10_14);
+- (NSUInteger) texturePixelsHigh QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Returns the target and name of the texture.
 */
-- (GLenum) textureTarget;
-- (GLuint) textureName;
+- (GLenum) textureTarget QC_GL_DEPRECATED(10_5, 10_14);
+- (GLuint) textureName QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Returns the colorspace of the texture.
 */
-- (CGColorSpaceRef) textureColorSpace;
+- (CGColorSpaceRef) textureColorSpace QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Returns true if the contents of the texture is flipped upside-down.
 */
-- (BOOL) textureFlipped;
+- (BOOL) textureFlipped QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Returns an optional 4x4 texture matrix to be applied to the texture coordinates or NULL if identity.
 */
-- (const GLfloat*) textureMatrix;
+- (const GLfloat*) textureMatrix QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Convenience method that bind the texture to a given texture unit (GL_TEXTURE0...) - it also loads the optional texture matrix on the texture matrix stack.
 If "flag" is YES, another texture matrix will be applied if necessary to scale coordinates (from [0, pixels] to [0,1]) and / or flip them vertically.
 Make sure that each call to -bindTextureRepresentationToCGLContext is balanced with a call to -unbindTextureRepresentationFromCGLContext.
 */
-- (void) bindTextureRepresentationToCGLContext:(CGLContextObj)cgl_ctx textureUnit:(GLenum)unit normalizeCoordinates:(BOOL)flag;
-- (void) unbindTextureRepresentationFromCGLContext:(CGLContextObj)cgl_ctx textureUnit:(GLenum)unit;
+- (void) bindTextureRepresentationToCGLContext:(CGLContextObj)cgl_ctx textureUnit:(GLenum)unit normalizeCoordinates:(BOOL)flag QC_GL_DEPRECATED(10_5, 10_14);
+- (void) unbindTextureRepresentationFromCGLContext:(CGLContextObj)cgl_ctx textureUnit:(GLenum)unit QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Destroy the OpenGL texture representation of the image source.
 */
-- (void) unlockTextureRepresentation;
+- (void) unlockTextureRepresentation QC_GL_DEPRECATED(10_5, 10_14);
 
 @end
 
@@ -290,7 +292,7 @@
 Returns the list of texture pixel formats supported by -copyRenderedTextureForCGLContext (or nil if not supported) - nil by default.
 If this methods returns nil, then -canRenderWithCGLContext / -renderWithCGLContext are called.
 */
-- (NSArray*) supportedRenderedTexturePixelFormats;
+- (NSArray*) supportedRenderedTexturePixelFormats QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Returns the name of an OpenGL texture of type GL_TEXTURE_RECTANGLE_EXT that contains a subregion of the image in a given pixel format - 0 by default.
@@ -298,21 +300,21 @@
 Use <OpenGL/CGLMacro.h> to send commands to the OpenGL context.
 Make sure to preserve all the OpenGL states except the ones defined by GL_CURRENT_BIT.
 */
-- (GLuint) copyRenderedTextureForCGLContext:(CGLContextObj)cgl_ctx pixelFormat:(NSString*)format bounds:(NSRect)bounds isFlipped:(BOOL*)flipped;
+- (GLuint) copyRenderedTextureForCGLContext:(CGLContextObj)cgl_ctx pixelFormat:(NSString*)format bounds:(NSRect)bounds isFlipped:(BOOL*)flipped QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Called to release the previously copied texture.
 Use <OpenGL/CGLMacro.h> to send commands to the OpenGL context.
 Make sure to preserve all the OpenGL states except the ones defined by GL_CURRENT_BIT.
 */
-- (void) releaseRenderedTexture:(GLuint)name forCGLContext:(CGLContextObj)cgl_ctx;
+- (void) releaseRenderedTexture:(GLuint)name forCGLContext:(CGLContextObj)cgl_ctx QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Performs extra checkings on the capabilities of the OpenGL context (e.g check for supported extensions) and returns YES if the image can be rendered into this context - NO by default.
 Use <OpenGL/CGLMacro.h> to send commands to the OpenGL context.
 If this methods returns NO, then -renderToBuffer is called.
 */
-- (BOOL) canRenderWithCGLContext:(CGLContextObj)cgl_ctx;
+- (BOOL) canRenderWithCGLContext:(CGLContextObj)cgl_ctx QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Renders a subregion of the image with the provided OpenGL context or returns NO on failure.
@@ -320,7 +322,7 @@
 The viewport is already set to the proper dimensions and the projection and modelview matrices are identity.
 The rendering must save / restore all the OpenGL states it changes except the ones defined by GL_CURRENT_BIT.
 */
-- (BOOL) renderWithCGLContext:(CGLContextObj)cgl_ctx forBounds:(NSRect)bounds;
+- (BOOL) renderWithCGLContext:(CGLContextObj)cgl_ctx forBounds:(NSRect)bounds QC_GL_DEPRECATED(10_5, 10_14);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCRenderer.h	2017-07-17 22:35:56.000000000 -0400
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCRenderer.h	2018-05-15 17:05:54.000000000 -0400
@@ -2,6 +2,8 @@
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
 
+#import <QuartzComposer/QuartzComposerDefines.h>
+
 #import <Foundation/Foundation.h>
 #import <OpenGL/OpenGL.h>
 
@@ -146,7 +148,7 @@
 The CGLContext must have both a color and a depth buffer.
 If any error occurs during loading of the composition, nil will be returned.
 */
-- (id) initWithCGLContext:(CGLContextObj)context pixelFormat:(CGLPixelFormatObj)format colorSpace:(CGColorSpaceRef)colorSpace composition:(QCComposition*)composition;
+- (id) initWithCGLContext:(CGLContextObj)context pixelFormat:(CGLPixelFormatObj)format colorSpace:(CGColorSpaceRef)colorSpace composition:(QCComposition*)composition QC_GL_DEPRECATED(10_5, 10_14);
 
 /*
 Create a new offline renderer of a given size with an RGB colorspace (non-device), and a QCComposition object.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposer.h	2017-07-17 22:35:57.000000000 -0400
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposer.h	2018-05-15 17:05:54.000000000 -0400
@@ -2,6 +2,8 @@
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
 
+#import <QuartzComposer/QuartzComposerDefines.h>
+
 #import <QuartzComposer/QCPlugIn.h>
 #import <QuartzComposer/QCComposition.h>
 #import <QuartzComposer/QCCompositionRepository.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposerDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposerDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposerDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposerDefines.h	2018-05-15 17:05:54.000000000 -0400
@@ -0,0 +1,12 @@
+/*
+	Copyright:	(c) 2003-2018 by Apple, Inc., all rights reserved.
+*/
+
+// GL Deprecation
+#ifdef QC_SILENCE_GL_DEPRECATION
+#define QC_GL_DEPRECATED(from, to) NS_AVAILABLE_MAC(from)
+#define QC_GL_CLASS_DEPRECATED(from, to) NS_CLASS_AVAILABLE_MAC(from)
+#else
+#define QC_GL_DEPRECATED(from, to) NS_DEPRECATED_MAC(from, to, "Quartz Composer OpenGL API deprecated. (Define QC_SILENCE_GL_DEPRECATION to silence these warnings)")
+#define QC_GL_CLASS_DEPRECATED(from, to) NS_CLASS_DEPRECATED_MAC(from, to, "Quartz Composer OpenGL API deprecated. (Define QC_SILENCE_GL_DEPRECATION to silence these warnings)")
+#endif

```