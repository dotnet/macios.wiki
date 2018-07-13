#OpenGL.framework
## Chris H


``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/CGLTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/CGLTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/CGLTypes.h	2018-02-25 22:20:25.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/CGLTypes.h	2018-05-15 13:11:29.000000000 -0700
@@ -45,7 +45,7 @@
 typedef struct _CGLContextObject       *CGLContextObj;
 typedef struct _CGLPixelFormatObject   *CGLPixelFormatObj;
 typedef struct _CGLRendererInfoObject  *CGLRendererInfoObj;
-typedef struct _CGLPBufferObject       *CGLPBufferObj OPENGL_DEPRECATED(10_3, 10_7);
+typedef struct _CGLPBufferObject       *CGLPBufferObj OPENGL_DEPRECATED(10.3, 10.7);
 
 /*
 ** Attribute names for CGLChoosePixelFormat and CGLDescribePixelFormat.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/OpenGL.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/OpenGL.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/OpenGL.h	2018-02-25 22:20:24.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/OpenGL.h	2018-05-15 13:11:29.000000000 -0700
@@ -11,7 +11,6 @@
 #include <OpenGL/CGLRenderers.h>
 #include <OpenGL/CGLIOSurface.h>
 #include <OpenGL/gltypes.h>
-
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -29,98 +28,98 @@
 /*
 ** Pixel format functions
 */
-extern CGLError CGLChoosePixelFormat(const CGLPixelFormatAttribute *attribs, CGLPixelFormatObj OPENGL_NULLABLE * OPENGL_NONNULL pix, GLint *npix);
-extern CGLError CGLDestroyPixelFormat(CGLPixelFormatObj pix);
-extern CGLError CGLDescribePixelFormat(CGLPixelFormatObj pix, GLint pix_num, CGLPixelFormatAttribute attrib, GLint *value);
-extern void CGLReleasePixelFormat(CGLPixelFormatObj pix) OPENGL_AVAILABLE(10_5);
-extern CGLPixelFormatObj CGLRetainPixelFormat(CGLPixelFormatObj pix) OPENGL_AVAILABLE(10_5);
-extern GLuint CGLGetPixelFormatRetainCount(CGLPixelFormatObj pix) OPENGL_AVAILABLE(10_5);
+extern CGLError CGLChoosePixelFormat(const CGLPixelFormatAttribute *attribs, CGLPixelFormatObj OPENGL_NULLABLE * OPENGL_NONNULL pix, GLint *npix) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLDestroyPixelFormat(CGLPixelFormatObj pix) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLDescribePixelFormat(CGLPixelFormatObj pix, GLint pix_num, CGLPixelFormatAttribute attrib, GLint *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void CGLReleasePixelFormat(CGLPixelFormatObj pix) OPENGL_AVAILABLE(10_5) OPENGL_DEPRECATED(10.5, 10.14);
+extern CGLPixelFormatObj CGLRetainPixelFormat(CGLPixelFormatObj pix) OPENGL_AVAILABLE(10_5) OPENGL_DEPRECATED(10.5, 10.14); 
+extern GLuint CGLGetPixelFormatRetainCount(CGLPixelFormatObj pix) OPENGL_AVAILABLE(10_5) OPENGL_DEPRECATED(10.5, 10.14);
 
 /*
 ** Renderer information functions
 */
-extern CGLError CGLQueryRendererInfo(GLuint display_mask, CGLRendererInfoObj OPENGL_NULLABLE * OPENGL_NONNULL rend, GLint *nrend);
-extern CGLError CGLDestroyRendererInfo(CGLRendererInfoObj rend);
-extern CGLError CGLDescribeRenderer(CGLRendererInfoObj rend, GLint rend_num, CGLRendererProperty prop, GLint * OPENGL_NULLABLE value);
+extern CGLError CGLQueryRendererInfo(GLuint display_mask, CGLRendererInfoObj OPENGL_NULLABLE * OPENGL_NONNULL rend, GLint *nrend) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLDestroyRendererInfo(CGLRendererInfoObj rend) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLDescribeRenderer(CGLRendererInfoObj rend, GLint rend_num, CGLRendererProperty prop, GLint * OPENGL_NULLABLE value) OPENGL_DEPRECATED(10.0, 10.14);
 
 /*
 ** Context functions
 */
-extern CGLError CGLCreateContext(CGLPixelFormatObj pix, CGLContextObj OPENGL_NULLABLE share, CGLContextObj OPENGL_NULLABLE * OPENGL_NONNULL ctx);
-extern CGLError CGLDestroyContext(CGLContextObj ctx);
-extern CGLError CGLCopyContext(CGLContextObj src, CGLContextObj dst, GLbitfield mask) OPENGL_DEPRECATED(10_0, 10_8);
-extern CGLContextObj CGLRetainContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_5);
-extern void CGLReleaseContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_5);
-extern GLuint CGLGetContextRetainCount(CGLContextObj ctx) OPENGL_AVAILABLE(10_5);
-extern CGLPixelFormatObj OPENGL_NULLABLE CGLGetPixelFormat(CGLContextObj ctx) OPENGL_AVAILABLE(10_5);
+extern CGLError CGLCreateContext(CGLPixelFormatObj pix, CGLContextObj OPENGL_NULLABLE share, CGLContextObj OPENGL_NULLABLE * OPENGL_NONNULL ctx) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLDestroyContext(CGLContextObj ctx) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLCopyContext(CGLContextObj src, CGLContextObj dst, GLbitfield mask) OPENGL_DEPRECATED(10.0, 10.8);
+extern CGLContextObj CGLRetainContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_5) OPENGL_DEPRECATED(10.4, 10.14);
+extern void CGLReleaseContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_5) OPENGL_DEPRECATED(10.4, 10.14);
+extern GLuint CGLGetContextRetainCount(CGLContextObj ctx) OPENGL_AVAILABLE(10_5) OPENGL_DEPRECATED(10.5, 10.14);
+extern CGLPixelFormatObj OPENGL_NULLABLE CGLGetPixelFormat(CGLContextObj ctx) OPENGL_AVAILABLE(10_5) OPENGL_DEPRECATED(10.5, 10.14);
 
 /*
 ** PBuffer functions
 */
-extern CGLError CGLCreatePBuffer(GLsizei width, GLsizei height, GLenum target, GLenum internalFormat, GLint max_level, CGLPBufferObj OPENGL_NULLABLE * OPENGL_NONNULL pbuffer) OPENGL_DEPRECATED(10_3, 10_7);
-extern CGLError CGLDestroyPBuffer(CGLPBufferObj pbuffer) OPENGL_DEPRECATED(10_3, 10_7);
-extern CGLError CGLDescribePBuffer(CGLPBufferObj obj, GLsizei *width, GLsizei *height, GLenum *target, GLenum *internalFormat, GLint *mipmap) OPENGL_DEPRECATED(10_3, 10_7);
-extern CGLError CGLTexImagePBuffer(CGLContextObj ctx, CGLPBufferObj pbuffer, GLenum source) OPENGL_DEPRECATED(10_3, 10_7);
-extern CGLPBufferObj CGLRetainPBuffer(CGLPBufferObj pbuffer) OPENGL_DEPRECATED(10_5, 10_7);
-extern void CGLReleasePBuffer(CGLPBufferObj pbuffer) OPENGL_DEPRECATED(10_5, 10_7);
-extern GLuint CGLGetPBufferRetainCount(CGLPBufferObj pbuffer) OPENGL_DEPRECATED(10_5, 10_7);
+extern CGLError CGLCreatePBuffer(GLsizei width, GLsizei height, GLenum target, GLenum internalFormat, GLint max_level, CGLPBufferObj OPENGL_NULLABLE * OPENGL_NONNULL pbuffer) OPENGL_DEPRECATED(10.3, 10.7);
+extern CGLError CGLDestroyPBuffer(CGLPBufferObj pbuffer) OPENGL_DEPRECATED(10.3, 10.7);
+extern CGLError CGLDescribePBuffer(CGLPBufferObj obj, GLsizei *width, GLsizei *height, GLenum *target, GLenum *internalFormat, GLint *mipmap) OPENGL_DEPRECATED(10.3, 10.7);
+extern CGLError CGLTexImagePBuffer(CGLContextObj ctx, CGLPBufferObj pbuffer, GLenum source) OPENGL_DEPRECATED(10.3, 10.7);
+extern CGLPBufferObj CGLRetainPBuffer(CGLPBufferObj pbuffer) OPENGL_DEPRECATED(10.5, 10.7);
+extern void CGLReleasePBuffer(CGLPBufferObj pbuffer) OPENGL_DEPRECATED(10.5, 10.7);
+extern GLuint CGLGetPBufferRetainCount(CGLPBufferObj pbuffer) OPENGL_DEPRECATED(10.5, 10.7);
 
 /*
 ** Drawable Functions
 */
-extern CGLError CGLSetOffScreen(CGLContextObj ctx, GLsizei width, GLsizei height, GLint rowbytes, void *baseaddr) OPENGL_DEPRECATED(10_0, 10_7);
-extern CGLError CGLGetOffScreen(CGLContextObj ctx, GLsizei *width, GLsizei *height, GLint *rowbytes, void * OPENGL_NULLABLE * OPENGL_NONNULL baseaddr) OPENGL_DEPRECATED(10_0, 10_7);
-extern CGLError CGLSetFullScreen(CGLContextObj ctx) OPENGL_DEPRECATED(10_0, 10_6);
-extern CGLError CGLSetFullScreenOnDisplay(CGLContextObj ctx, GLuint display_mask) OPENGL_DEPRECATED(10_5, 10_7);
+extern CGLError CGLSetOffScreen(CGLContextObj ctx, GLsizei width, GLsizei height, GLint rowbytes, void *baseaddr) OPENGL_DEPRECATED(10.0, 10.7);
+extern CGLError CGLGetOffScreen(CGLContextObj ctx, GLsizei *width, GLsizei *height, GLint *rowbytes, void * OPENGL_NULLABLE * OPENGL_NONNULL baseaddr) OPENGL_DEPRECATED(10.0, 10.7);
+extern CGLError CGLSetFullScreen(CGLContextObj ctx) OPENGL_DEPRECATED(10.0, 10.6);
+extern CGLError CGLSetFullScreenOnDisplay(CGLContextObj ctx, GLuint display_mask) OPENGL_DEPRECATED(10.5, 10.7);
 
-extern CGLError CGLSetPBuffer(CGLContextObj ctx, CGLPBufferObj pbuffer, GLenum face, GLint level, GLint screen) OPENGL_DEPRECATED(10_3, 10_7);
-extern CGLError CGLGetPBuffer(CGLContextObj ctx, CGLPBufferObj OPENGL_NULLABLE * OPENGL_NONNULL pbuffer, GLenum *face, GLint *level, GLint *screen) OPENGL_DEPRECATED(10_3, 10_7);
+extern CGLError CGLSetPBuffer(CGLContextObj ctx, CGLPBufferObj pbuffer, GLenum face, GLint level, GLint screen) OPENGL_DEPRECATED(10.3, 10.7);
+extern CGLError CGLGetPBuffer(CGLContextObj ctx, CGLPBufferObj OPENGL_NULLABLE * OPENGL_NONNULL pbuffer, GLenum *face, GLint *level, GLint *screen) OPENGL_DEPRECATED(10.3, 10.7);
 
-extern CGLError CGLClearDrawable(CGLContextObj ctx);
-extern CGLError CGLFlushDrawable(CGLContextObj ctx);
+extern CGLError CGLClearDrawable(CGLContextObj ctx) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLFlushDrawable(CGLContextObj ctx) OPENGL_DEPRECATED(10.0, 10.14);
 
 /*
 ** Per context enables and parameters
 */
-extern CGLError CGLEnable(CGLContextObj ctx, CGLContextEnable pname);
-extern CGLError CGLDisable(CGLContextObj ctx, CGLContextEnable pname);
-extern CGLError CGLIsEnabled(CGLContextObj ctx, CGLContextEnable pname, GLint *enable);
-extern CGLError CGLSetParameter(CGLContextObj ctx, CGLContextParameter pname, const GLint *params);
-extern CGLError CGLGetParameter(CGLContextObj ctx, CGLContextParameter pname, GLint *params);
+extern CGLError CGLEnable(CGLContextObj ctx, CGLContextEnable pname) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLDisable(CGLContextObj ctx, CGLContextEnable pname) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLIsEnabled(CGLContextObj ctx, CGLContextEnable pname, GLint *enable) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLSetParameter(CGLContextObj ctx, CGLContextParameter pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLGetParameter(CGLContextObj ctx, CGLContextParameter pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
 
 /*
 ** Virtual screen functions
 */
-extern CGLError CGLSetVirtualScreen(CGLContextObj ctx, GLint screen);
-extern CGLError CGLGetVirtualScreen(CGLContextObj ctx, GLint *screen);
+extern CGLError CGLSetVirtualScreen(CGLContextObj ctx, GLint screen) OPENGL_DEPRECATED(10.0, 10.14);
+extern CGLError CGLGetVirtualScreen(CGLContextObj ctx, GLint *screen) OPENGL_DEPRECATED(10.0, 10.14);
 
-extern CGLError CGLUpdateContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_7);
+extern CGLError CGLUpdateContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_7) OPENGL_DEPRECATED(10.7, 10.14);
 
 /*
 ** Global library options
 */
-extern CGLError CGLSetGlobalOption(CGLGlobalOption pname, const GLint * OPENGL_NULLABLE params) OPENGL_AVAILABLE(10_6);
-extern CGLError CGLGetGlobalOption(CGLGlobalOption pname, GLint *params) OPENGL_AVAILABLE(10_6);
+extern CGLError CGLSetGlobalOption(CGLGlobalOption pname, const GLint * OPENGL_NULLABLE params) OPENGL_AVAILABLE(10_6) OPENGL_DEPRECATED(10.6, 10.14);
+extern CGLError CGLGetGlobalOption(CGLGlobalOption pname, GLint *params) OPENGL_AVAILABLE(10_6) OPENGL_DEPRECATED(10.6, 10.14);
 
-extern CGLError CGLSetOption(CGLGlobalOption pname, GLint param);  /* Use CGLSetGlobalOption */
-extern CGLError CGLGetOption(CGLGlobalOption pname, GLint *param); /* Use CGLGetGlobalOption */
+extern CGLError CGLSetOption(CGLGlobalOption pname, GLint param)  OPENGL_DEPRECATED(10.0, 10.14);  /* Use CGLSetGlobalOption */
+extern CGLError CGLGetOption(CGLGlobalOption pname, GLint *param) OPENGL_DEPRECATED(10.0, 10.14); /* Use CGLGetGlobalOption */
 
 /*
 ** Locking functions
 */
-extern CGLError CGLLockContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_4);
+extern CGLError CGLLockContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_4) OPENGL_DEPRECATED(10.4, 10.14);
 
-extern CGLError CGLUnlockContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_4);
+extern CGLError CGLUnlockContext(CGLContextObj ctx) OPENGL_AVAILABLE(10_4) OPENGL_DEPRECATED(10.4, 10.14);
 
 /*
 ** Version numbers
 */
-extern void CGLGetVersion(GLint * OPENGL_NULLABLE majorvers, GLint * OPENGL_NULLABLE minorvers);
+extern void CGLGetVersion(GLint * OPENGL_NULLABLE majorvers, GLint * OPENGL_NULLABLE minorvers) OPENGL_DEPRECATED(10.0, 10.14);
 
 /*
 ** Convert an error code to a string
 */
-const char *CGLErrorString(CGLError error);
+const char *CGLErrorString(CGLError error) OPENGL_DEPRECATED(10.0, 10.14);
 
 OPENGL_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/OpenGLAvailability.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/OpenGLAvailability.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/OpenGLAvailability.h	2018-02-25 22:20:24.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/OpenGLAvailability.h	2018-05-15 13:11:29.000000000 -0700
@@ -1,24 +1,20 @@
 #ifndef _OpenGLAvailability_H
 #define _OpenGLAvailability_H
 
-#include <Availability.h>
+#include <os/availability.h>
 
-#if !defined(__has_extension)
-	#define __has_extension(x) 0
-#endif
-
-#define OPENGL_AVAILABLE(from) __OSX_AVAILABLE_STARTING(__MAC_##from, __IPHONE_NA)
-#define OPENGL_DEPRECATED(from, to) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_##from, __MAC_##to, __IPHONE_NA, __IPHONE_NA)
-#define OPENGL_DEPRECATED_MSG(from, to, msg) __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_##from, __MAC_##to, __IPHONE_NA, __IPHONE_NA, "" #msg "")
-
-#if __has_extension(enumerator_attributes)
-	#define OPENGL_ENUM_AVAILABLE(from) OPENGL_AVAILABLE(from)
-	#define OPENGL_ENUM_DEPRECATED(from, to) OPENGL_DEPRECATED(from, to)
-	#define OPENGL_ENUM_DEPRECATED_MSG(from, to, msg) OPENGL_DEPRECATED_MSG(from, to, msg)
+#ifdef GL_SILENCE_DEPRECATION
+	#define OPENGL_AVAILABLE(from)
+	#define OPENGL_DEPRECATED(from, to)
+	#define OPENGL_DEPRECATED_MSG(from, to, msg)
 #else
-	#define OPENGL_ENUM_AVAILABLE(from)
-	#define OPENGL_ENUM_DEPRECATED(from, to)
-	#define OPENGL_ENUM_DEPRECATED_MSG(from, to, msg)
+	#define OPENGL_AVAILABLE(from) API_AVAILABLE(macos(from))
+	#define OPENGL_DEPRECATED(from, to) API_DEPRECATED("OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)", macos(from, to))
+	#define OPENGL_DEPRECATED_MSG(from, to, msg) API_DEPRECATED("" #msg "", macos(from, to))
 #endif
 
+#define OPENGL_ENUM_AVAILABLE(from) OPENGL_AVAILABLE(from)
+#define OPENGL_ENUM_DEPRECATED(from, to) OPENGL_DEPRECATED(from, to)
+#define OPENGL_ENUM_DEPRECATED_MSG(from, to, msg) OPENGL_DEPRECATED_MSG(from, to, msg)
+
 #endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl.h	2018-02-25 22:20:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl.h	2018-05-15 13:11:29.000000000 -0700
@@ -5,6 +5,7 @@
 #warning gl.h and gl3.h are both included.  Compiler will not invoke errors if using removed OpenGL functionality.
 #endif
 
+
 /*
 ** License Applicability. Except to the extent portions of this file are
 ** made subject to an alternative license as permitted in the SGI Free
@@ -42,6 +43,8 @@
 #ifndef GL_GLEXT_LEGACY
 #include <OpenGL/glext.h>
 #endif
+#include <OpenGL/OpenGLAvailability.h>
+
 
 #ifdef __cplusplus
 extern "C" {
@@ -2375,603 +2378,603 @@
 
 #else /* GL_GLEXT_FUNCTION_POINTERS */
 
-extern void glAccum (GLenum op, GLfloat value);
-extern void glAlphaFunc (GLenum func, GLclampf ref);
-extern GLboolean glAreTexturesResident (GLsizei n, const GLuint *textures, GLboolean *residences);
-extern void glArrayElement (GLint i);
-extern void glBegin (GLenum mode);
-extern void glBindTexture (GLenum target, GLuint texture);
-extern void glBitmap (GLsizei width, GLsizei height, GLfloat xorig, GLfloat yorig, GLfloat xmove, GLfloat ymove, const GLubyte *bitmap);
-extern void glBlendColor (GLclampf red, GLclampf green, GLclampf blue, GLclampf alpha);
-extern void glBlendEquation (GLenum mode);
-extern void glBlendEquationSeparate (GLenum modeRGB, GLenum modeAlpha);
-extern void glBlendFunc (GLenum sfactor, GLenum dfactor);
-extern void glCallList (GLuint list);
-extern void glCallLists (GLsizei n, GLenum type, const GLvoid *lists);
-extern void glClear (GLbitfield mask);
-extern void glClearAccum (GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha);
-extern void glClearColor (GLclampf red, GLclampf green, GLclampf blue, GLclampf alpha);
-extern void glClearDepth (GLclampd depth);
-extern void glClearIndex (GLfloat c);
-extern void glClearStencil (GLint s);
-extern void glClipPlane (GLenum plane, const GLdouble *equation);
-extern void glColor3b (GLbyte red, GLbyte green, GLbyte blue);
-extern void glColor3bv (const GLbyte *v);
-extern void glColor3d (GLdouble red, GLdouble green, GLdouble blue);
-extern void glColor3dv (const GLdouble *v);
-extern void glColor3f (GLfloat red, GLfloat green, GLfloat blue);
-extern void glColor3fv (const GLfloat *v);
-extern void glColor3i (GLint red, GLint green, GLint blue);
-extern void glColor3iv (const GLint *v);
-extern void glColor3s (GLshort red, GLshort green, GLshort blue);
-extern void glColor3sv (const GLshort *v);
-extern void glColor3ub (GLubyte red, GLubyte green, GLubyte blue);
-extern void glColor3ubv (const GLubyte *v);
-extern void glColor3ui (GLuint red, GLuint green, GLuint blue);
-extern void glColor3uiv (const GLuint *v);
-extern void glColor3us (GLushort red, GLushort green, GLushort blue);
-extern void glColor3usv (const GLushort *v);
-extern void glColor4b (GLbyte red, GLbyte green, GLbyte blue, GLbyte alpha);
-extern void glColor4bv (const GLbyte *v);
-extern void glColor4d (GLdouble red, GLdouble green, GLdouble blue, GLdouble alpha);
-extern void glColor4dv (const GLdouble *v);
-extern void glColor4f (GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha);
-extern void glColor4fv (const GLfloat *v);
-extern void glColor4i (GLint red, GLint green, GLint blue, GLint alpha);
-extern void glColor4iv (const GLint *v);
-extern void glColor4s (GLshort red, GLshort green, GLshort blue, GLshort alpha);
-extern void glColor4sv (const GLshort *v);
-extern void glColor4ub (GLubyte red, GLubyte green, GLubyte blue, GLubyte alpha);
-extern void glColor4ubv (const GLubyte *v);
-extern void glColor4ui (GLuint red, GLuint green, GLuint blue, GLuint alpha);
-extern void glColor4uiv (const GLuint *v);
-extern void glColor4us (GLushort red, GLushort green, GLushort blue, GLushort alpha);
-extern void glColor4usv (const GLushort *v);
-extern void glColorMask (GLboolean red, GLboolean green, GLboolean blue, GLboolean alpha);
-extern void glColorMaterial (GLenum face, GLenum mode);
-extern void glColorPointer (GLint size, GLenum type, GLsizei stride, const GLvoid *pointer);
-extern void glColorSubTable (GLenum target, GLsizei start, GLsizei count, GLenum format, GLenum type, const GLvoid *data);
-extern void glColorTable (GLenum target, GLenum internalformat, GLsizei width, GLenum format, GLenum type, const GLvoid *table);
-extern void glColorTableParameterfv (GLenum target, GLenum pname, const GLfloat *params);
-extern void glColorTableParameteriv (GLenum target, GLenum pname, const GLint *params);
-extern void glConvolutionFilter1D (GLenum target, GLenum internalformat, GLsizei width, GLenum format, GLenum type, const GLvoid *image);
-extern void glConvolutionFilter2D (GLenum target, GLenum internalformat, GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *image);
-extern void glConvolutionParameterf (GLenum target, GLenum pname, GLfloat params);
-extern void glConvolutionParameterfv (GLenum target, GLenum pname, const GLfloat *params);
-extern void glConvolutionParameteri (GLenum target, GLenum pname, GLint params);
-extern void glConvolutionParameteriv (GLenum target, GLenum pname, const GLint *params);
-extern void glCopyColorSubTable (GLenum target, GLsizei start, GLint x, GLint y, GLsizei width);
-extern void glCopyColorTable (GLenum target, GLenum internalformat, GLint x, GLint y, GLsizei width);
-extern void glCopyConvolutionFilter1D (GLenum target, GLenum internalformat, GLint x, GLint y, GLsizei width);
-extern void glCopyConvolutionFilter2D (GLenum target, GLenum internalformat, GLint x, GLint y, GLsizei width, GLsizei height);
-extern void glCopyPixels (GLint x, GLint y, GLsizei width, GLsizei height, GLenum type);
-extern void glCopyTexImage1D (GLenum target, GLint level, GLenum internalformat, GLint x, GLint y, GLsizei width, GLint border);
-extern void glCopyTexImage2D (GLenum target, GLint level, GLenum internalformat, GLint x, GLint y, GLsizei width, GLsizei height, GLint border);
-extern void glCopyTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLint x, GLint y, GLsizei width);
-extern void glCopyTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint x, GLint y, GLsizei width, GLsizei height);
-extern void glCopyTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLint x, GLint y, GLsizei width, GLsizei height);
-extern void glCullFace (GLenum mode);
-extern void glDeleteLists (GLuint list, GLsizei range);
-extern void glDeleteTextures (GLsizei n, const GLuint *textures);
-extern void glDepthFunc (GLenum func);
-extern void glDepthMask (GLboolean flag);
-extern void glDepthRange (GLclampd zNear, GLclampd zFar);
-extern void glDisable (GLenum cap);
-extern void glDisableClientState (GLenum array);
-extern void glDrawArrays (GLenum mode, GLint first, GLsizei count);
-extern void glDrawBuffer (GLenum mode);
-extern void glDrawElements (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices);
-extern void glDrawPixels (GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *pixels);
-extern void glDrawRangeElements (GLenum mode, GLuint start, GLuint end, GLsizei count, GLenum type, const GLvoid *indices);
-extern void glEdgeFlag (GLboolean flag);
-extern void glEdgeFlagPointer (GLsizei stride, const GLvoid *pointer);
-extern void glEdgeFlagv (const GLboolean *flag);
-extern void glEnable (GLenum cap);
-extern void glEnableClientState (GLenum array);
-extern void glEnd (void);
-extern void glEndList (void);
-extern void glEvalCoord1d (GLdouble u);
-extern void glEvalCoord1dv (const GLdouble *u);
-extern void glEvalCoord1f (GLfloat u);
-extern void glEvalCoord1fv (const GLfloat *u);
-extern void glEvalCoord2d (GLdouble u, GLdouble v);
-extern void glEvalCoord2dv (const GLdouble *u);
-extern void glEvalCoord2f (GLfloat u, GLfloat v);
-extern void glEvalCoord2fv (const GLfloat *u);
-extern void glEvalMesh1 (GLenum mode, GLint i1, GLint i2);
-extern void glEvalMesh2 (GLenum mode, GLint i1, GLint i2, GLint j1, GLint j2);
-extern void glEvalPoint1 (GLint i);
-extern void glEvalPoint2 (GLint i, GLint j);
-extern void glFeedbackBuffer (GLsizei size, GLenum type, GLfloat *buffer);
-extern void glFinish (void);
-extern void glFlush (void);
-extern void glFogf (GLenum pname, GLfloat param);
-extern void glFogfv (GLenum pname, const GLfloat *params);
-extern void glFogi (GLenum pname, GLint param);
-extern void glFogiv (GLenum pname, const GLint *params);
-extern void glFrontFace (GLenum mode);
-extern void glFrustum (GLdouble left, GLdouble right, GLdouble bottom, GLdouble top, GLdouble zNear, GLdouble zFar);
-extern GLuint glGenLists (GLsizei range);
-extern void glGenTextures (GLsizei n, GLuint *textures);
-extern void glGetBooleanv (GLenum pname, GLboolean *params);
-extern void glGetClipPlane (GLenum plane, GLdouble *equation);
-extern void glGetColorTable (GLenum target, GLenum format, GLenum type, GLvoid *table);
-extern void glGetColorTableParameterfv (GLenum target, GLenum pname, GLfloat *params);
-extern void glGetColorTableParameteriv (GLenum target, GLenum pname, GLint *params);
-extern void glGetConvolutionFilter (GLenum target, GLenum format, GLenum type, GLvoid *image);
-extern void glGetConvolutionParameterfv (GLenum target, GLenum pname, GLfloat *params);
-extern void glGetConvolutionParameteriv (GLenum target, GLenum pname, GLint *params);
-extern void glGetDoublev (GLenum pname, GLdouble *params);
-extern GLenum glGetError (void);
-extern void glGetFloatv (GLenum pname, GLfloat *params);
-extern void glGetHistogram (GLenum target, GLboolean reset, GLenum format, GLenum type, GLvoid *values);
-extern void glGetHistogramParameterfv (GLenum target, GLenum pname, GLfloat *params);
-extern void glGetHistogramParameteriv (GLenum target, GLenum pname, GLint *params);
-extern void glGetIntegerv (GLenum pname, GLint *params);
-extern void glGetLightfv (GLenum light, GLenum pname, GLfloat *params);
-extern void glGetLightiv (GLenum light, GLenum pname, GLint *params);
-extern void glGetMapdv (GLenum target, GLenum query, GLdouble *v);
-extern void glGetMapfv (GLenum target, GLenum query, GLfloat *v);
-extern void glGetMapiv (GLenum target, GLenum query, GLint *v);
-extern void glGetMaterialfv (GLenum face, GLenum pname, GLfloat *params);
-extern void glGetMaterialiv (GLenum face, GLenum pname, GLint *params);
-extern void glGetMinmax (GLenum target, GLboolean reset, GLenum format, GLenum type, GLvoid *values);
-extern void glGetMinmaxParameterfv (GLenum target, GLenum pname, GLfloat *params);
-extern void glGetMinmaxParameteriv (GLenum target, GLenum pname, GLint *params);
-extern void glGetPixelMapfv (GLenum map, GLfloat *values);
-extern void glGetPixelMapuiv (GLenum map, GLuint *values);
-extern void glGetPixelMapusv (GLenum map, GLushort *values);
-extern void glGetPointerv (GLenum pname, GLvoid **params);
-extern void glGetPolygonStipple (GLubyte *mask);
-extern void glGetSeparableFilter (GLenum target, GLenum format, GLenum type, GLvoid *row, GLvoid *column, GLvoid *span);
-extern const GLubyte *glGetString (GLenum name);
-extern void glGetTexEnvfv (GLenum target, GLenum pname, GLfloat *params);
-extern void glGetTexEnviv (GLenum target, GLenum pname, GLint *params);
-extern void glGetTexGendv (GLenum coord, GLenum pname, GLdouble *params);
-extern void glGetTexGenfv (GLenum coord, GLenum pname, GLfloat *params);
-extern void glGetTexGeniv (GLenum coord, GLenum pname, GLint *params);
-extern void glGetTexImage (GLenum target, GLint level, GLenum format, GLenum type, GLvoid *pixels);
-extern void glGetTexLevelParameterfv (GLenum target, GLint level, GLenum pname, GLfloat *params);
-extern void glGetTexLevelParameteriv (GLenum target, GLint level, GLenum pname, GLint *params);
-extern void glGetTexParameterfv (GLenum target, GLenum pname, GLfloat *params);
-extern void glGetTexParameteriv (GLenum target, GLenum pname, GLint *params);
-extern void glHint (GLenum target, GLenum mode);
-extern void glHistogram (GLenum target, GLsizei width, GLenum internalformat, GLboolean sink);
-extern void glIndexMask (GLuint mask);
-extern void glIndexPointer (GLenum type, GLsizei stride, const GLvoid *pointer);
-extern void glIndexd (GLdouble c);
-extern void glIndexdv (const GLdouble *c);
-extern void glIndexf (GLfloat c);
-extern void glIndexfv (const GLfloat *c);
-extern void glIndexi (GLint c);
-extern void glIndexiv (const GLint *c);
-extern void glIndexs (GLshort c);
-extern void glIndexsv (const GLshort *c);
-extern void glIndexub (GLubyte c);
-extern void glIndexubv (const GLubyte *c);
-extern void glInitNames (void);
-extern void glInterleavedArrays (GLenum format, GLsizei stride, const GLvoid *pointer);
-extern GLboolean glIsEnabled (GLenum cap);
-extern GLboolean glIsList (GLuint list);
-extern GLboolean glIsTexture (GLuint texture);
-extern void glLightModelf (GLenum pname, GLfloat param);
-extern void glLightModelfv (GLenum pname, const GLfloat *params);
-extern void glLightModeli (GLenum pname, GLint param);
-extern void glLightModeliv (GLenum pname, const GLint *params);
-extern void glLightf (GLenum light, GLenum pname, GLfloat param);
-extern void glLightfv (GLenum light, GLenum pname, const GLfloat *params);
-extern void glLighti (GLenum light, GLenum pname, GLint param);
-extern void glLightiv (GLenum light, GLenum pname, const GLint *params);
-extern void glLineStipple (GLint factor, GLushort pattern);
-extern void glLineWidth (GLfloat width);
-extern void glListBase (GLuint base);
-extern void glLoadIdentity (void);
-extern void glLoadMatrixd (const GLdouble *m);
-extern void glLoadMatrixf (const GLfloat *m);
-extern void glLoadName (GLuint name);
-extern void glLogicOp (GLenum opcode);
-extern void glMap1d (GLenum target, GLdouble u1, GLdouble u2, GLint stride, GLint order, const GLdouble *points);
-extern void glMap1f (GLenum target, GLfloat u1, GLfloat u2, GLint stride, GLint order, const GLfloat *points);
-extern void glMap2d (GLenum target, GLdouble u1, GLdouble u2, GLint ustride, GLint uorder, GLdouble v1, GLdouble v2, GLint vstride, GLint vorder, const GLdouble *points);
-extern void glMap2f (GLenum target, GLfloat u1, GLfloat u2, GLint ustride, GLint uorder, GLfloat v1, GLfloat v2, GLint vstride, GLint vorder, const GLfloat *points);
-extern void glMapGrid1d (GLint un, GLdouble u1, GLdouble u2);
-extern void glMapGrid1f (GLint un, GLfloat u1, GLfloat u2);
-extern void glMapGrid2d (GLint un, GLdouble u1, GLdouble u2, GLint vn, GLdouble v1, GLdouble v2);
-extern void glMapGrid2f (GLint un, GLfloat u1, GLfloat u2, GLint vn, GLfloat v1, GLfloat v2);
-extern void glMaterialf (GLenum face, GLenum pname, GLfloat param);
-extern void glMaterialfv (GLenum face, GLenum pname, const GLfloat *params);
-extern void glMateriali (GLenum face, GLenum pname, GLint param);
-extern void glMaterialiv (GLenum face, GLenum pname, const GLint *params);
-extern void glMatrixMode (GLenum mode);
-extern void glMinmax (GLenum target, GLenum internalformat, GLboolean sink);
-extern void glMultMatrixd (const GLdouble *m);
-extern void glMultMatrixf (const GLfloat *m);
-extern void glNewList (GLuint list, GLenum mode);
-extern void glNormal3b (GLbyte nx, GLbyte ny, GLbyte nz);
-extern void glNormal3bv (const GLbyte *v);
-extern void glNormal3d (GLdouble nx, GLdouble ny, GLdouble nz);
-extern void glNormal3dv (const GLdouble *v);
-extern void glNormal3f (GLfloat nx, GLfloat ny, GLfloat nz);
-extern void glNormal3fv (const GLfloat *v);
-extern void glNormal3i (GLint nx, GLint ny, GLint nz);
-extern void glNormal3iv (const GLint *v);
-extern void glNormal3s (GLshort nx, GLshort ny, GLshort nz);
-extern void glNormal3sv (const GLshort *v);
-extern void glNormalPointer (GLenum type, GLsizei stride, const GLvoid *pointer);
-extern void glOrtho (GLdouble left, GLdouble right, GLdouble bottom, GLdouble top, GLdouble zNear, GLdouble zFar);
-extern void glPassThrough (GLfloat token);
-extern void glPixelMapfv (GLenum map, GLint mapsize, const GLfloat *values);
-extern void glPixelMapuiv (GLenum map, GLint mapsize, const GLuint *values);
-extern void glPixelMapusv (GLenum map, GLint mapsize, const GLushort *values);
-extern void glPixelStoref (GLenum pname, GLfloat param);
-extern void glPixelStorei (GLenum pname, GLint param);
-extern void glPixelTransferf (GLenum pname, GLfloat param);
-extern void glPixelTransferi (GLenum pname, GLint param);
-extern void glPixelZoom (GLfloat xfactor, GLfloat yfactor);
-extern void glPointSize (GLfloat size);
-extern void glPolygonMode (GLenum face, GLenum mode);
-extern void glPolygonOffset (GLfloat factor, GLfloat units);
-extern void glPolygonStipple (const GLubyte *mask);
-extern void glPopAttrib (void);
-extern void glPopClientAttrib (void);
-extern void glPopMatrix (void);
-extern void glPopName (void);
-extern void glPrioritizeTextures (GLsizei n, const GLuint *textures, const GLclampf *priorities);
-extern void glPushAttrib (GLbitfield mask);
-extern void glPushClientAttrib (GLbitfield mask);
-extern void glPushMatrix (void);
-extern void glPushName (GLuint name);
-extern void glRasterPos2d (GLdouble x, GLdouble y);
-extern void glRasterPos2dv (const GLdouble *v);
-extern void glRasterPos2f (GLfloat x, GLfloat y);
-extern void glRasterPos2fv (const GLfloat *v);
-extern void glRasterPos2i (GLint x, GLint y);
-extern void glRasterPos2iv (const GLint *v);
-extern void glRasterPos2s (GLshort x, GLshort y);
-extern void glRasterPos2sv (const GLshort *v);
-extern void glRasterPos3d (GLdouble x, GLdouble y, GLdouble z);
-extern void glRasterPos3dv (const GLdouble *v);
-extern void glRasterPos3f (GLfloat x, GLfloat y, GLfloat z);
-extern void glRasterPos3fv (const GLfloat *v);
-extern void glRasterPos3i (GLint x, GLint y, GLint z);
-extern void glRasterPos3iv (const GLint *v);
-extern void glRasterPos3s (GLshort x, GLshort y, GLshort z);
-extern void glRasterPos3sv (const GLshort *v);
-extern void glRasterPos4d (GLdouble x, GLdouble y, GLdouble z, GLdouble w);
-extern void glRasterPos4dv (const GLdouble *v);
-extern void glRasterPos4f (GLfloat x, GLfloat y, GLfloat z, GLfloat w);
-extern void glRasterPos4fv (const GLfloat *v);
-extern void glRasterPos4i (GLint x, GLint y, GLint z, GLint w);
-extern void glRasterPos4iv (const GLint *v);
-extern void glRasterPos4s (GLshort x, GLshort y, GLshort z, GLshort w);
-extern void glRasterPos4sv (const GLshort *v);
-extern void glReadBuffer (GLenum mode);
-extern void glReadPixels (GLint x, GLint y, GLsizei width, GLsizei height, GLenum format, GLenum type, GLvoid *pixels);
-extern void glRectd (GLdouble x1, GLdouble y1, GLdouble x2, GLdouble y2);
-extern void glRectdv (const GLdouble *v1, const GLdouble *v2);
-extern void glRectf (GLfloat x1, GLfloat y1, GLfloat x2, GLfloat y2);
-extern void glRectfv (const GLfloat *v1, const GLfloat *v2);
-extern void glRecti (GLint x1, GLint y1, GLint x2, GLint y2);
-extern void glRectiv (const GLint *v1, const GLint *v2);
-extern void glRects (GLshort x1, GLshort y1, GLshort x2, GLshort y2);
-extern void glRectsv (const GLshort *v1, const GLshort *v2);
-extern GLint glRenderMode (GLenum mode);
-extern void glResetHistogram (GLenum target);
-extern void glResetMinmax (GLenum target);
-extern void glRotated (GLdouble angle, GLdouble x, GLdouble y, GLdouble z);
-extern void glRotatef (GLfloat angle, GLfloat x, GLfloat y, GLfloat z);
-extern void glScaled (GLdouble x, GLdouble y, GLdouble z);
-extern void glScalef (GLfloat x, GLfloat y, GLfloat z);
-extern void glScissor (GLint x, GLint y, GLsizei width, GLsizei height);
-extern void glSelectBuffer (GLsizei size, GLuint *buffer);
-extern void glSeparableFilter2D (GLenum target, GLenum internalformat, GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *row, const GLvoid *column);
-extern void glShadeModel (GLenum mode);
-extern void glStencilFunc (GLenum func, GLint ref, GLuint mask);
-extern void glStencilMask (GLuint mask);
-extern void glStencilOp (GLenum fail, GLenum zfail, GLenum zpass);
-extern void glTexCoord1d (GLdouble s);
-extern void glTexCoord1dv (const GLdouble *v);
-extern void glTexCoord1f (GLfloat s);
-extern void glTexCoord1fv (const GLfloat *v);
-extern void glTexCoord1i (GLint s);
-extern void glTexCoord1iv (const GLint *v);
-extern void glTexCoord1s (GLshort s);
-extern void glTexCoord1sv (const GLshort *v);
-extern void glTexCoord2d (GLdouble s, GLdouble t);
-extern void glTexCoord2dv (const GLdouble *v);
-extern void glTexCoord2f (GLfloat s, GLfloat t);
-extern void glTexCoord2fv (const GLfloat *v);
-extern void glTexCoord2i (GLint s, GLint t);
-extern void glTexCoord2iv (const GLint *v);
-extern void glTexCoord2s (GLshort s, GLshort t);
-extern void glTexCoord2sv (const GLshort *v);
-extern void glTexCoord3d (GLdouble s, GLdouble t, GLdouble r);
-extern void glTexCoord3dv (const GLdouble *v);
-extern void glTexCoord3f (GLfloat s, GLfloat t, GLfloat r);
-extern void glTexCoord3fv (const GLfloat *v);
-extern void glTexCoord3i (GLint s, GLint t, GLint r);
-extern void glTexCoord3iv (const GLint *v);
-extern void glTexCoord3s (GLshort s, GLshort t, GLshort r);
-extern void glTexCoord3sv (const GLshort *v);
-extern void glTexCoord4d (GLdouble s, GLdouble t, GLdouble r, GLdouble q);
-extern void glTexCoord4dv (const GLdouble *v);
-extern void glTexCoord4f (GLfloat s, GLfloat t, GLfloat r, GLfloat q);
-extern void glTexCoord4fv (const GLfloat *v);
-extern void glTexCoord4i (GLint s, GLint t, GLint r, GLint q);
-extern void glTexCoord4iv (const GLint *v);
-extern void glTexCoord4s (GLshort s, GLshort t, GLshort r, GLshort q);
-extern void glTexCoord4sv (const GLshort *v);
-extern void glTexCoordPointer (GLint size, GLenum type, GLsizei stride, const GLvoid *pointer);
-extern void glTexEnvf (GLenum target, GLenum pname, GLfloat param);
-extern void glTexEnvfv (GLenum target, GLenum pname, const GLfloat *params);
-extern void glTexEnvi (GLenum target, GLenum pname, GLint param);
-extern void glTexEnviv (GLenum target, GLenum pname, const GLint *params);
-extern void glTexGend (GLenum coord, GLenum pname, GLdouble param);
-extern void glTexGendv (GLenum coord, GLenum pname, const GLdouble *params);
-extern void glTexGenf (GLenum coord, GLenum pname, GLfloat param);
-extern void glTexGenfv (GLenum coord, GLenum pname, const GLfloat *params);
-extern void glTexGeni (GLenum coord, GLenum pname, GLint param);
-extern void glTexGeniv (GLenum coord, GLenum pname, const GLint *params);
-extern void glTexImage1D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLint border, GLenum format, GLenum type, const GLvoid *pixels);
-extern void glTexImage2D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLint border, GLenum format, GLenum type, const GLvoid *pixels);
-extern void glTexImage3D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLenum format, GLenum type, const GLvoid *pixels);
-extern void glTexParameterf (GLenum target, GLenum pname, GLfloat param);
-extern void glTexParameterfv (GLenum target, GLenum pname, const GLfloat *params);
-extern void glTexParameteri (GLenum target, GLenum pname, GLint param);
-extern void glTexParameteriv (GLenum target, GLenum pname, const GLint *params);
-extern void glTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLsizei width, GLenum format, GLenum type, const GLvoid *pixels);
-extern void glTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *pixels);
-extern void glTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, const GLvoid *pixels);
-extern void glTranslated (GLdouble x, GLdouble y, GLdouble z);
-extern void glTranslatef (GLfloat x, GLfloat y, GLfloat z);
-extern void glVertex2d (GLdouble x, GLdouble y);
-extern void glVertex2dv (const GLdouble *v);
-extern void glVertex2f (GLfloat x, GLfloat y);
-extern void glVertex2fv (const GLfloat *v);
-extern void glVertex2i (GLint x, GLint y);
-extern void glVertex2iv (const GLint *v);
-extern void glVertex2s (GLshort x, GLshort y);
-extern void glVertex2sv (const GLshort *v);
-extern void glVertex3d (GLdouble x, GLdouble y, GLdouble z);
-extern void glVertex3dv (const GLdouble *v);
-extern void glVertex3f (GLfloat x, GLfloat y, GLfloat z);
-extern void glVertex3fv (const GLfloat *v);
-extern void glVertex3i (GLint x, GLint y, GLint z);
-extern void glVertex3iv (const GLint *v);
-extern void glVertex3s (GLshort x, GLshort y, GLshort z);
-extern void glVertex3sv (const GLshort *v);
-extern void glVertex4d (GLdouble x, GLdouble y, GLdouble z, GLdouble w);
-extern void glVertex4dv (const GLdouble *v);
-extern void glVertex4f (GLfloat x, GLfloat y, GLfloat z, GLfloat w);
-extern void glVertex4fv (const GLfloat *v);
-extern void glVertex4i (GLint x, GLint y, GLint z, GLint w);
-extern void glVertex4iv (const GLint *v);
-extern void glVertex4s (GLshort x, GLshort y, GLshort z, GLshort w);
-extern void glVertex4sv (const GLshort *v);
-extern void glVertexPointer (GLint size, GLenum type, GLsizei stride, const GLvoid *pointer);
-extern void glViewport (GLint x, GLint y, GLsizei width, GLsizei height);
-
-extern void glSampleCoverage (GLclampf value, GLboolean invert);
-
-extern void glLoadTransposeMatrixf (const GLfloat *m);
-extern void glLoadTransposeMatrixd (const GLdouble *m);
-extern void glMultTransposeMatrixf (const GLfloat *m);
-extern void glMultTransposeMatrixd (const GLdouble *m);
-
-extern void glCompressedTexImage3D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLsizei imageSize, const GLvoid *data);
-extern void glCompressedTexImage2D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLint border, GLsizei imageSize, const GLvoid *data);
-extern void glCompressedTexImage1D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLint border, GLsizei imageSize, const GLvoid *data);
-extern void glCompressedTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLsizei imageSize, const GLvoid *data);
-extern void glCompressedTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLsizei imageSize, const GLvoid *data);
-extern void glCompressedTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLsizei width, GLenum format, GLsizei imageSize, const GLvoid *data);
-extern void glGetCompressedTexImage (GLenum target, GLint lod, GLvoid *img);
-
-extern void glActiveTexture (GLenum texture);
-extern void glClientActiveTexture (GLenum texture);
-extern void glMultiTexCoord1d (GLenum target, GLdouble s);
-extern void glMultiTexCoord1dv (GLenum target, const GLdouble *v);
-extern void glMultiTexCoord1f (GLenum target, GLfloat s);
-extern void glMultiTexCoord1fv (GLenum target, const GLfloat *v);
-extern void glMultiTexCoord1i (GLenum target, GLint s);
-extern void glMultiTexCoord1iv (GLenum target, const GLint *v);
-extern void glMultiTexCoord1s (GLenum target, GLshort s);
-extern void glMultiTexCoord1sv (GLenum target, const GLshort *v);
-extern void glMultiTexCoord2d (GLenum target, GLdouble s, GLdouble t);
-extern void glMultiTexCoord2dv (GLenum target, const GLdouble *v);
-extern void glMultiTexCoord2f (GLenum target, GLfloat s, GLfloat t);
-extern void glMultiTexCoord2fv (GLenum target, const GLfloat *v);
-extern void glMultiTexCoord2i (GLenum target, GLint s, GLint t);
-extern void glMultiTexCoord2iv (GLenum target, const GLint *v);
-extern void glMultiTexCoord2s (GLenum target, GLshort s, GLshort t);
-extern void glMultiTexCoord2sv (GLenum target, const GLshort *v);
-extern void glMultiTexCoord3d (GLenum target, GLdouble s, GLdouble t, GLdouble r);
-extern void glMultiTexCoord3dv (GLenum target, const GLdouble *v);
-extern void glMultiTexCoord3f (GLenum target, GLfloat s, GLfloat t, GLfloat r);
-extern void glMultiTexCoord3fv (GLenum target, const GLfloat *v);
-extern void glMultiTexCoord3i (GLenum target, GLint s, GLint t, GLint r);
-extern void glMultiTexCoord3iv (GLenum target, const GLint *v);
-extern void glMultiTexCoord3s (GLenum target, GLshort s, GLshort t, GLshort r);
-extern void glMultiTexCoord3sv (GLenum target, const GLshort *v);
-extern void glMultiTexCoord4d (GLenum target, GLdouble s, GLdouble t, GLdouble r, GLdouble q);
-extern void glMultiTexCoord4dv (GLenum target, const GLdouble *v);
-extern void glMultiTexCoord4f (GLenum target, GLfloat s, GLfloat t, GLfloat r, GLfloat q);
-extern void glMultiTexCoord4fv (GLenum target, const GLfloat *v);
-extern void glMultiTexCoord4i (GLenum target, GLint s, GLint t, GLint r, GLint q);
-extern void glMultiTexCoord4iv (GLenum target, const GLint *v);
-extern void glMultiTexCoord4s (GLenum target, GLshort s, GLshort t, GLshort r, GLshort q);
-extern void glMultiTexCoord4sv (GLenum target, const GLshort *v);
-
-extern void glFogCoordf (GLfloat coord);
-extern void glFogCoordfv (const GLfloat *coord);  
-extern void glFogCoordd (GLdouble coord);
-extern void glFogCoorddv (const GLdouble *coord);   
-extern void glFogCoordPointer (GLenum type, GLsizei stride, const GLvoid *pointer);
-
-extern void glSecondaryColor3b (GLbyte red, GLbyte green, GLbyte blue);
-extern void glSecondaryColor3bv (const GLbyte *v);
-extern void glSecondaryColor3d (GLdouble red, GLdouble green, GLdouble blue);
-extern void glSecondaryColor3dv (const GLdouble *v);
-extern void glSecondaryColor3f (GLfloat red, GLfloat green, GLfloat blue);
-extern void glSecondaryColor3fv (const GLfloat *v);
-extern void glSecondaryColor3i (GLint red, GLint green, GLint blue);
-extern void glSecondaryColor3iv (const GLint *v);
-extern void glSecondaryColor3s (GLshort red, GLshort green, GLshort blue);
-extern void glSecondaryColor3sv (const GLshort *v);
-extern void glSecondaryColor3ub (GLubyte red, GLubyte green, GLubyte blue);
-extern void glSecondaryColor3ubv (const GLubyte *v);
-extern void glSecondaryColor3ui (GLuint red, GLuint green, GLuint blue);
-extern void glSecondaryColor3uiv (const GLuint *v);
-extern void glSecondaryColor3us (GLushort red, GLushort green, GLushort blue);
-extern void glSecondaryColor3usv (const GLushort *v);
-extern void glSecondaryColorPointer (GLint size, GLenum type, GLsizei stride, const GLvoid *pointer);
-
-extern void glPointParameterf (GLenum pname, GLfloat param); 
-extern void glPointParameterfv (GLenum pname, const GLfloat *params);
-extern void glPointParameteri (GLenum pname, GLint param); 
-extern void glPointParameteriv (GLenum pname, const GLint *params);
-
-extern void glBlendFuncSeparate (GLenum srcRGB, GLenum dstRGB, GLenum srcAlpha, GLenum dstAlpha);
-
-extern void glMultiDrawArrays (GLenum mode, const GLint *first, const GLsizei *count, GLsizei primcount);
-extern void glMultiDrawElements (GLenum mode, const GLsizei *count, GLenum type, const GLvoid* const *indices, GLsizei primcount);
-
-extern void glWindowPos2d (GLdouble x, GLdouble y);
-extern void glWindowPos2dv (const GLdouble *v);
-extern void glWindowPos2f (GLfloat x, GLfloat y);
-extern void glWindowPos2fv (const GLfloat *v);
-extern void glWindowPos2i (GLint x, GLint y); 
-extern void glWindowPos2iv (const GLint *v);
-extern void glWindowPos2s (GLshort x, GLshort y);
-extern void glWindowPos2sv (const GLshort *v);
-extern void glWindowPos3d (GLdouble x, GLdouble y, GLdouble z);
-extern void glWindowPos3dv (const GLdouble *v);
-extern void glWindowPos3f (GLfloat x, GLfloat y, GLfloat z);
-extern void glWindowPos3fv (const GLfloat *v);
-extern void glWindowPos3i (GLint x, GLint y, GLint z);
-extern void glWindowPos3iv (const GLint *v);
-extern void glWindowPos3s (GLshort x, GLshort y, GLshort z);
-extern void glWindowPos3sv (const GLshort *v);
-
-extern void glGenQueries (GLsizei n, GLuint *ids);
-extern void glDeleteQueries (GLsizei n, const GLuint *ids);
-extern GLboolean glIsQuery (GLuint id);
-extern void glBeginQuery (GLenum target, GLuint id);
-extern void glEndQuery (GLenum target);
-extern void glGetQueryiv (GLenum target, GLenum pname, GLint *params);
-extern void glGetQueryObjectiv (GLuint id, GLenum pname, GLint *params);
-extern void glGetQueryObjectuiv (GLuint id, GLenum pname, GLuint *params);
-
-extern void glBindBuffer (GLenum target, GLuint buffer);
-extern void glDeleteBuffers (GLsizei n, const GLuint *buffers);
-extern void glGenBuffers (GLsizei n, GLuint *buffers);
-extern GLboolean glIsBuffer (GLuint buffer);
-extern void glBufferData (GLenum target, GLsizeiptr size, const GLvoid *data, GLenum usage);
-extern void glBufferSubData (GLenum target, GLintptr offset, GLsizeiptr size, const GLvoid *data);
-extern void glGetBufferSubData (GLenum target, GLintptr offset, GLsizeiptr size, GLvoid *data);
-extern GLvoid *glMapBuffer (GLenum target, GLenum access);
-extern GLboolean glUnmapBuffer (GLenum target);
-extern void glGetBufferParameteriv (GLenum target, GLenum pname, GLint *params);
-extern void glGetBufferPointerv (GLenum target, GLenum pname, GLvoid **params);
-
-extern void glDrawBuffers (GLsizei n, const GLenum *bufs);
-extern void glVertexAttrib1d (GLuint index, GLdouble x);
-extern void glVertexAttrib1dv (GLuint index, const GLdouble *v);
-extern void glVertexAttrib1f (GLuint index, GLfloat x);
-extern void glVertexAttrib1fv (GLuint index, const GLfloat *v);
-extern void glVertexAttrib1s (GLuint index, GLshort x);
-extern void glVertexAttrib1sv (GLuint index, const GLshort *v);
-extern void glVertexAttrib2d (GLuint index, GLdouble x, GLdouble y);
-extern void glVertexAttrib2dv (GLuint index, const GLdouble *v);
-extern void glVertexAttrib2f (GLuint index, GLfloat x, GLfloat y);
-extern void glVertexAttrib2fv (GLuint index, const GLfloat *v);
-extern void glVertexAttrib2s (GLuint index, GLshort x, GLshort y);
-extern void glVertexAttrib2sv (GLuint index, const GLshort *v);
-extern void glVertexAttrib3d (GLuint index, GLdouble x, GLdouble y, GLdouble z);
-extern void glVertexAttrib3dv (GLuint index, const GLdouble *v);
-extern void glVertexAttrib3f (GLuint index, GLfloat x, GLfloat y, GLfloat z);
-extern void glVertexAttrib3fv (GLuint index, const GLfloat *v);
-extern void glVertexAttrib3s (GLuint index, GLshort x, GLshort y, GLshort z);
-extern void glVertexAttrib3sv (GLuint index, const GLshort *v);
-extern void glVertexAttrib4Nbv (GLuint index, const GLbyte *v);
-extern void glVertexAttrib4Niv (GLuint index, const GLint *v);
-extern void glVertexAttrib4Nsv (GLuint index, const GLshort *v);
-extern void glVertexAttrib4Nub (GLuint index, GLubyte x, GLubyte y, GLubyte z, GLubyte w);
-extern void glVertexAttrib4Nubv (GLuint index, const GLubyte *v);
-extern void glVertexAttrib4Nuiv (GLuint index, const GLuint *v);
-extern void glVertexAttrib4Nusv (GLuint index, const GLushort *v);
-extern void glVertexAttrib4bv (GLuint index, const GLbyte *v);
-extern void glVertexAttrib4d (GLuint index, GLdouble x, GLdouble y, GLdouble z, GLdouble w);
-extern void glVertexAttrib4dv (GLuint index, const GLdouble *v);
-extern void glVertexAttrib4f (GLuint index, GLfloat x, GLfloat y, GLfloat z, GLfloat w);
-extern void glVertexAttrib4fv (GLuint index, const GLfloat *v);
-extern void glVertexAttrib4iv (GLuint index, const GLint *v);
-extern void glVertexAttrib4s (GLuint index, GLshort x, GLshort y, GLshort z, GLshort w);
-extern void glVertexAttrib4sv (GLuint index, const GLshort *v);
-extern void glVertexAttrib4ubv (GLuint index, const GLubyte *v);
-extern void glVertexAttrib4uiv (GLuint index, const GLuint *v);
-extern void glVertexAttrib4usv (GLuint index, const GLushort *v);
-extern void glVertexAttribPointer (GLuint index, GLint size, GLenum type, GLboolean normalized, GLsizei stride, const GLvoid *pointer);
-extern void glEnableVertexAttribArray (GLuint index);
-extern void glDisableVertexAttribArray (GLuint index);
-extern void glGetVertexAttribdv (GLuint index, GLenum pname, GLdouble *params);
-extern void glGetVertexAttribfv (GLuint index, GLenum pname, GLfloat *params);
-extern void glGetVertexAttribiv (GLuint index, GLenum pname, GLint *params);
-extern void glGetVertexAttribPointerv (GLuint index, GLenum pname, GLvoid **pointer);
-extern void glDeleteShader (GLuint shader);
-extern void glDetachShader (GLuint program, GLuint shader);
-extern GLuint glCreateShader (GLenum type);
-extern void glShaderSource (GLuint shader, GLsizei count, const GLchar* const *string, const GLint *length);
-extern void glCompileShader (GLuint shader);
-extern GLuint glCreateProgram (void);
-extern void glAttachShader (GLuint program, GLuint shader);
-extern void glLinkProgram (GLuint program);
-extern void glUseProgram (GLuint program);
-extern void glDeleteProgram (GLuint program);
-extern void glValidateProgram (GLuint program);
-extern void glUniform1f (GLint location, GLfloat v0);
-extern void glUniform2f (GLint location, GLfloat v0, GLfloat v1);
-extern void glUniform3f (GLint location, GLfloat v0, GLfloat v1, GLfloat v2);
-extern void glUniform4f (GLint location, GLfloat v0, GLfloat v1, GLfloat v2, GLfloat v3);
-extern void glUniform1i (GLint location, GLint v0);
-extern void glUniform2i (GLint location, GLint v0, GLint v1);
-extern void glUniform3i (GLint location, GLint v0, GLint v1, GLint v2);
-extern void glUniform4i (GLint location, GLint v0, GLint v1, GLint v2, GLint v3);
-extern void glUniform1fv (GLint location, GLsizei count, const GLfloat *value);
-extern void glUniform2fv (GLint location, GLsizei count, const GLfloat *value);
-extern void glUniform3fv (GLint location, GLsizei count, const GLfloat *value);
-extern void glUniform4fv (GLint location, GLsizei count, const GLfloat *value);
-extern void glUniform1iv (GLint location, GLsizei count, const GLint *value);
-extern void glUniform2iv (GLint location, GLsizei count, const GLint *value);
-extern void glUniform3iv (GLint location, GLsizei count, const GLint *value);
-extern void glUniform4iv (GLint location, GLsizei count, const GLint *value);
-extern void glUniformMatrix2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-extern void glUniformMatrix3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-extern void glUniformMatrix4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-extern GLboolean glIsShader (GLuint shader);
-extern GLboolean glIsProgram (GLuint program);
-extern void glGetShaderiv (GLuint shader, GLenum pname, GLint *params);
-extern void glGetProgramiv (GLuint program, GLenum pname, GLint *params);
-extern void glGetAttachedShaders (GLuint program, GLsizei maxCount, GLsizei *count, GLuint *shaders);
-extern void glGetShaderInfoLog (GLuint shader, GLsizei bufSize, GLsizei *length, GLchar *infoLog);
-extern void glGetProgramInfoLog (GLuint program, GLsizei bufSize, GLsizei *length, GLchar *infoLog);
-extern GLint glGetUniformLocation (GLuint program, const GLchar *name);
-extern void glGetActiveUniform (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLint *size, GLenum *type, GLchar *name);
-extern void glGetUniformfv (GLuint program, GLint location, GLfloat *params);
-extern void glGetUniformiv (GLuint program, GLint location, GLint *params);
-extern void glGetShaderSource (GLuint shader, GLsizei bufSize, GLsizei *length, GLchar *source);
-extern void glBindAttribLocation (GLuint program, GLuint index, const GLchar *name);
-extern void glGetActiveAttrib (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLint *size, GLenum *type, GLchar *name);
-extern GLint glGetAttribLocation (GLuint program, const GLchar *name);
-extern void glStencilFuncSeparate (GLenum face, GLenum func, GLint ref, GLuint mask);
-extern void glStencilOpSeparate (GLenum face, GLenum fail, GLenum zfail, GLenum zpass);
-extern void glStencilMaskSeparate (GLenum face, GLuint mask);
-
-extern void glUniformMatrix2x3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-extern void glUniformMatrix3x2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-extern void glUniformMatrix2x4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-extern void glUniformMatrix4x2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-extern void glUniformMatrix3x4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-extern void glUniformMatrix4x3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
+extern void glAccum (GLenum op, GLfloat value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glAlphaFunc (GLenum func, GLclampf ref) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLboolean glAreTexturesResident (GLsizei n, const GLuint *textures, GLboolean *residences) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glArrayElement (GLint i) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBegin (GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBindTexture (GLenum target, GLuint texture) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBitmap (GLsizei width, GLsizei height, GLfloat xorig, GLfloat yorig, GLfloat xmove, GLfloat ymove, const GLubyte *bitmap) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBlendColor (GLclampf red, GLclampf green, GLclampf blue, GLclampf alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBlendEquation (GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBlendEquationSeparate (GLenum modeRGB, GLenum modeAlpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBlendFunc (GLenum sfactor, GLenum dfactor) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCallList (GLuint list) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCallLists (GLsizei n, GLenum type, const GLvoid *lists) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glClear (GLbitfield mask) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glClearAccum (GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glClearColor (GLclampf red, GLclampf green, GLclampf blue, GLclampf alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glClearDepth (GLclampd depth) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glClearIndex (GLfloat c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glClearStencil (GLint s) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glClipPlane (GLenum plane, const GLdouble *equation) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3b (GLbyte red, GLbyte green, GLbyte blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3bv (const GLbyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3d (GLdouble red, GLdouble green, GLdouble blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3f (GLfloat red, GLfloat green, GLfloat blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3i (GLint red, GLint green, GLint blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3s (GLshort red, GLshort green, GLshort blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3ub (GLubyte red, GLubyte green, GLubyte blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3ubv (const GLubyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3ui (GLuint red, GLuint green, GLuint blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3uiv (const GLuint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3us (GLushort red, GLushort green, GLushort blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor3usv (const GLushort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4b (GLbyte red, GLbyte green, GLbyte blue, GLbyte alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4bv (const GLbyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4d (GLdouble red, GLdouble green, GLdouble blue, GLdouble alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4f (GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4i (GLint red, GLint green, GLint blue, GLint alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4s (GLshort red, GLshort green, GLshort blue, GLshort alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4ub (GLubyte red, GLubyte green, GLubyte blue, GLubyte alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4ubv (const GLubyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4ui (GLuint red, GLuint green, GLuint blue, GLuint alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4uiv (const GLuint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4us (GLushort red, GLushort green, GLushort blue, GLushort alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColor4usv (const GLushort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColorMask (GLboolean red, GLboolean green, GLboolean blue, GLboolean alpha) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColorMaterial (GLenum face, GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColorPointer (GLint size, GLenum type, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColorSubTable (GLenum target, GLsizei start, GLsizei count, GLenum format, GLenum type, const GLvoid *data) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColorTable (GLenum target, GLenum internalformat, GLsizei width, GLenum format, GLenum type, const GLvoid *table) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColorTableParameterfv (GLenum target, GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glColorTableParameteriv (GLenum target, GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glConvolutionFilter1D (GLenum target, GLenum internalformat, GLsizei width, GLenum format, GLenum type, const GLvoid *image) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glConvolutionFilter2D (GLenum target, GLenum internalformat, GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *image) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glConvolutionParameterf (GLenum target, GLenum pname, GLfloat params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glConvolutionParameterfv (GLenum target, GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glConvolutionParameteri (GLenum target, GLenum pname, GLint params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glConvolutionParameteriv (GLenum target, GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyColorSubTable (GLenum target, GLsizei start, GLint x, GLint y, GLsizei width) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyColorTable (GLenum target, GLenum internalformat, GLint x, GLint y, GLsizei width) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyConvolutionFilter1D (GLenum target, GLenum internalformat, GLint x, GLint y, GLsizei width) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyConvolutionFilter2D (GLenum target, GLenum internalformat, GLint x, GLint y, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyPixels (GLint x, GLint y, GLsizei width, GLsizei height, GLenum type) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyTexImage1D (GLenum target, GLint level, GLenum internalformat, GLint x, GLint y, GLsizei width, GLint border) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyTexImage2D (GLenum target, GLint level, GLenum internalformat, GLint x, GLint y, GLsizei width, GLsizei height, GLint border) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLint x, GLint y, GLsizei width) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint x, GLint y, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCopyTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLint x, GLint y, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCullFace (GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDeleteLists (GLuint list, GLsizei range) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDeleteTextures (GLsizei n, const GLuint *textures) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDepthFunc (GLenum func) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDepthMask (GLboolean flag) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDepthRange (GLclampd zNear, GLclampd zFar) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDisable (GLenum cap) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDisableClientState (GLenum array) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDrawArrays (GLenum mode, GLint first, GLsizei count) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDrawBuffer (GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDrawElements (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDrawPixels (GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDrawRangeElements (GLenum mode, GLuint start, GLuint end, GLsizei count, GLenum type, const GLvoid *indices) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEdgeFlag (GLboolean flag) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEdgeFlagPointer (GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEdgeFlagv (const GLboolean *flag) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEnable (GLenum cap) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEnableClientState (GLenum array) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEnd (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEndList (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalCoord1d (GLdouble u) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalCoord1dv (const GLdouble *u) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalCoord1f (GLfloat u) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalCoord1fv (const GLfloat *u) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalCoord2d (GLdouble u, GLdouble v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalCoord2dv (const GLdouble *u) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalCoord2f (GLfloat u, GLfloat v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalCoord2fv (const GLfloat *u) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalMesh1 (GLenum mode, GLint i1, GLint i2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalMesh2 (GLenum mode, GLint i1, GLint i2, GLint j1, GLint j2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalPoint1 (GLint i) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEvalPoint2 (GLint i, GLint j) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFeedbackBuffer (GLsizei size, GLenum type, GLfloat *buffer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFinish (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFlush (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFogf (GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFogfv (GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFogi (GLenum pname, GLint param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFogiv (GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFrontFace (GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFrustum (GLdouble left, GLdouble right, GLdouble bottom, GLdouble top, GLdouble zNear, GLdouble zFar) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLuint glGenLists (GLsizei range) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGenTextures (GLsizei n, GLuint *textures) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetBooleanv (GLenum pname, GLboolean *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetClipPlane (GLenum plane, GLdouble *equation) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetColorTable (GLenum target, GLenum format, GLenum type, GLvoid *table) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetColorTableParameterfv (GLenum target, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetColorTableParameteriv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetConvolutionFilter (GLenum target, GLenum format, GLenum type, GLvoid *image) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetConvolutionParameterfv (GLenum target, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetConvolutionParameteriv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetDoublev (GLenum pname, GLdouble *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLenum glGetError (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetFloatv (GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetHistogram (GLenum target, GLboolean reset, GLenum format, GLenum type, GLvoid *values) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetHistogramParameterfv (GLenum target, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetHistogramParameteriv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetIntegerv (GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetLightfv (GLenum light, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetLightiv (GLenum light, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetMapdv (GLenum target, GLenum query, GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetMapfv (GLenum target, GLenum query, GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetMapiv (GLenum target, GLenum query, GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetMaterialfv (GLenum face, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetMaterialiv (GLenum face, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetMinmax (GLenum target, GLboolean reset, GLenum format, GLenum type, GLvoid *values) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetMinmaxParameterfv (GLenum target, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetMinmaxParameteriv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetPixelMapfv (GLenum map, GLfloat *values) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetPixelMapuiv (GLenum map, GLuint *values) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetPixelMapusv (GLenum map, GLushort *values) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetPointerv (GLenum pname, GLvoid **params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetPolygonStipple (GLubyte *mask) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetSeparableFilter (GLenum target, GLenum format, GLenum type, GLvoid *row, GLvoid *column, GLvoid *span) OPENGL_DEPRECATED(10.0, 10.14);
+extern const GLubyte *glGetString (GLenum name) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexEnvfv (GLenum target, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexEnviv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexGendv (GLenum coord, GLenum pname, GLdouble *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexGenfv (GLenum coord, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexGeniv (GLenum coord, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexImage (GLenum target, GLint level, GLenum format, GLenum type, GLvoid *pixels) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexLevelParameterfv (GLenum target, GLint level, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexLevelParameteriv (GLenum target, GLint level, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexParameterfv (GLenum target, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetTexParameteriv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glHint (GLenum target, GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glHistogram (GLenum target, GLsizei width, GLenum internalformat, GLboolean sink) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexMask (GLuint mask) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexPointer (GLenum type, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexd (GLdouble c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexdv (const GLdouble *c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexf (GLfloat c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexfv (const GLfloat *c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexi (GLint c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexiv (const GLint *c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexs (GLshort c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexsv (const GLshort *c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexub (GLubyte c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glIndexubv (const GLubyte *c) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glInitNames (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glInterleavedArrays (GLenum format, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLboolean glIsEnabled (GLenum cap) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLboolean glIsList (GLuint list) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLboolean glIsTexture (GLuint texture) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLightModelf (GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLightModelfv (GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLightModeli (GLenum pname, GLint param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLightModeliv (GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLightf (GLenum light, GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLightfv (GLenum light, GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLighti (GLenum light, GLenum pname, GLint param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLightiv (GLenum light, GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLineStipple (GLint factor, GLushort pattern) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLineWidth (GLfloat width) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glListBase (GLuint base) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLoadIdentity (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLoadMatrixd (const GLdouble *m) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLoadMatrixf (const GLfloat *m) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLoadName (GLuint name) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLogicOp (GLenum opcode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMap1d (GLenum target, GLdouble u1, GLdouble u2, GLint stride, GLint order, const GLdouble *points) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMap1f (GLenum target, GLfloat u1, GLfloat u2, GLint stride, GLint order, const GLfloat *points) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMap2d (GLenum target, GLdouble u1, GLdouble u2, GLint ustride, GLint uorder, GLdouble v1, GLdouble v2, GLint vstride, GLint vorder, const GLdouble *points) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMap2f (GLenum target, GLfloat u1, GLfloat u2, GLint ustride, GLint uorder, GLfloat v1, GLfloat v2, GLint vstride, GLint vorder, const GLfloat *points) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMapGrid1d (GLint un, GLdouble u1, GLdouble u2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMapGrid1f (GLint un, GLfloat u1, GLfloat u2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMapGrid2d (GLint un, GLdouble u1, GLdouble u2, GLint vn, GLdouble v1, GLdouble v2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMapGrid2f (GLint un, GLfloat u1, GLfloat u2, GLint vn, GLfloat v1, GLfloat v2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMaterialf (GLenum face, GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMaterialfv (GLenum face, GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMateriali (GLenum face, GLenum pname, GLint param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMaterialiv (GLenum face, GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMatrixMode (GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMinmax (GLenum target, GLenum internalformat, GLboolean sink) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultMatrixd (const GLdouble *m) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultMatrixf (const GLfloat *m) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNewList (GLuint list, GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3b (GLbyte nx, GLbyte ny, GLbyte nz) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3bv (const GLbyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3d (GLdouble nx, GLdouble ny, GLdouble nz) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3f (GLfloat nx, GLfloat ny, GLfloat nz) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3i (GLint nx, GLint ny, GLint nz) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3s (GLshort nx, GLshort ny, GLshort nz) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormal3sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glNormalPointer (GLenum type, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glOrtho (GLdouble left, GLdouble right, GLdouble bottom, GLdouble top, GLdouble zNear, GLdouble zFar) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPassThrough (GLfloat token) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPixelMapfv (GLenum map, GLint mapsize, const GLfloat *values) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPixelMapuiv (GLenum map, GLint mapsize, const GLuint *values) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPixelMapusv (GLenum map, GLint mapsize, const GLushort *values) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPixelStoref (GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPixelStorei (GLenum pname, GLint param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPixelTransferf (GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPixelTransferi (GLenum pname, GLint param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPixelZoom (GLfloat xfactor, GLfloat yfactor) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPointSize (GLfloat size) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPolygonMode (GLenum face, GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPolygonOffset (GLfloat factor, GLfloat units) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPolygonStipple (const GLubyte *mask) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPopAttrib (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPopClientAttrib (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPopMatrix (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPopName (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPrioritizeTextures (GLsizei n, const GLuint *textures, const GLclampf *priorities) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPushAttrib (GLbitfield mask) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPushClientAttrib (GLbitfield mask) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPushMatrix (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPushName (GLuint name) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos2d (GLdouble x, GLdouble y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos2dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos2f (GLfloat x, GLfloat y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos2fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos2i (GLint x, GLint y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos2iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos2s (GLshort x, GLshort y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos2sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos3d (GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos3dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos3f (GLfloat x, GLfloat y, GLfloat z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos3fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos3i (GLint x, GLint y, GLint z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos3iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos3s (GLshort x, GLshort y, GLshort z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos3sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos4d (GLdouble x, GLdouble y, GLdouble z, GLdouble w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos4dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos4f (GLfloat x, GLfloat y, GLfloat z, GLfloat w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos4fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos4i (GLint x, GLint y, GLint z, GLint w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos4iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos4s (GLshort x, GLshort y, GLshort z, GLshort w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRasterPos4sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glReadBuffer (GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glReadPixels (GLint x, GLint y, GLsizei width, GLsizei height, GLenum format, GLenum type, GLvoid *pixels) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRectd (GLdouble x1, GLdouble y1, GLdouble x2, GLdouble y2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRectdv (const GLdouble *v1, const GLdouble *v2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRectf (GLfloat x1, GLfloat y1, GLfloat x2, GLfloat y2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRectfv (const GLfloat *v1, const GLfloat *v2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRecti (GLint x1, GLint y1, GLint x2, GLint y2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRectiv (const GLint *v1, const GLint *v2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRects (GLshort x1, GLshort y1, GLshort x2, GLshort y2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRectsv (const GLshort *v1, const GLshort *v2) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLint glRenderMode (GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glResetHistogram (GLenum target) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glResetMinmax (GLenum target) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRotated (GLdouble angle, GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glRotatef (GLfloat angle, GLfloat x, GLfloat y, GLfloat z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glScaled (GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glScalef (GLfloat x, GLfloat y, GLfloat z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glScissor (GLint x, GLint y, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSelectBuffer (GLsizei size, GLuint *buffer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSeparableFilter2D (GLenum target, GLenum internalformat, GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *row, const GLvoid *column) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glShadeModel (GLenum mode) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glStencilFunc (GLenum func, GLint ref, GLuint mask) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glStencilMask (GLuint mask) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glStencilOp (GLenum fail, GLenum zfail, GLenum zpass) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord1d (GLdouble s) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord1dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord1f (GLfloat s) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord1fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord1i (GLint s) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord1iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord1s (GLshort s) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord1sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord2d (GLdouble s, GLdouble t) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord2dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord2f (GLfloat s, GLfloat t) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord2fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord2i (GLint s, GLint t) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord2iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord2s (GLshort s, GLshort t) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord2sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord3d (GLdouble s, GLdouble t, GLdouble r) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord3dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord3f (GLfloat s, GLfloat t, GLfloat r) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord3fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord3i (GLint s, GLint t, GLint r) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord3iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord3s (GLshort s, GLshort t, GLshort r) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord3sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord4d (GLdouble s, GLdouble t, GLdouble r, GLdouble q) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord4dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord4f (GLfloat s, GLfloat t, GLfloat r, GLfloat q) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord4fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord4i (GLint s, GLint t, GLint r, GLint q) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord4iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord4s (GLshort s, GLshort t, GLshort r, GLshort q) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoord4sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexCoordPointer (GLint size, GLenum type, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexEnvf (GLenum target, GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexEnvfv (GLenum target, GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexEnvi (GLenum target, GLenum pname, GLint param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexEnviv (GLenum target, GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexGend (GLenum coord, GLenum pname, GLdouble param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexGendv (GLenum coord, GLenum pname, const GLdouble *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexGenf (GLenum coord, GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexGenfv (GLenum coord, GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexGeni (GLenum coord, GLenum pname, GLint param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexGeniv (GLenum coord, GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexImage1D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLint border, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexImage2D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLint border, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexImage3D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexParameterf (GLenum target, GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexParameterfv (GLenum target, GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexParameteri (GLenum target, GLenum pname, GLint param) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexParameteriv (GLenum target, GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLsizei width, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTranslated (GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glTranslatef (GLfloat x, GLfloat y, GLfloat z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex2d (GLdouble x, GLdouble y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex2dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex2f (GLfloat x, GLfloat y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex2fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex2i (GLint x, GLint y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex2iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex2s (GLshort x, GLshort y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex2sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex3d (GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex3dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex3f (GLfloat x, GLfloat y, GLfloat z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex3fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex3i (GLint x, GLint y, GLint z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex3iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex3s (GLshort x, GLshort y, GLshort z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex3sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex4d (GLdouble x, GLdouble y, GLdouble z, GLdouble w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex4dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex4f (GLfloat x, GLfloat y, GLfloat z, GLfloat w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex4fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex4i (GLint x, GLint y, GLint z, GLint w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex4iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex4s (GLshort x, GLshort y, GLshort z, GLshort w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertex4sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexPointer (GLint size, GLenum type, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glViewport (GLint x, GLint y, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glSampleCoverage (GLclampf value, GLboolean invert) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glLoadTransposeMatrixf (const GLfloat *m) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLoadTransposeMatrixd (const GLdouble *m) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultTransposeMatrixf (const GLfloat *m) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultTransposeMatrixd (const GLdouble *m) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glCompressedTexImage3D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCompressedTexImage2D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLint border, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCompressedTexImage1D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLint border, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCompressedTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCompressedTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCompressedTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLsizei width, GLenum format, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetCompressedTexImage (GLenum target, GLint lod, GLvoid *img) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glActiveTexture (GLenum texture) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glClientActiveTexture (GLenum texture) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord1d (GLenum target, GLdouble s) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord1dv (GLenum target, const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord1f (GLenum target, GLfloat s) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord1fv (GLenum target, const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord1i (GLenum target, GLint s) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord1iv (GLenum target, const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord1s (GLenum target, GLshort s) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord1sv (GLenum target, const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord2d (GLenum target, GLdouble s, GLdouble t) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord2dv (GLenum target, const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord2f (GLenum target, GLfloat s, GLfloat t) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord2fv (GLenum target, const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord2i (GLenum target, GLint s, GLint t) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord2iv (GLenum target, const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord2s (GLenum target, GLshort s, GLshort t) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord2sv (GLenum target, const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord3d (GLenum target, GLdouble s, GLdouble t, GLdouble r) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord3dv (GLenum target, const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord3f (GLenum target, GLfloat s, GLfloat t, GLfloat r) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord3fv (GLenum target, const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord3i (GLenum target, GLint s, GLint t, GLint r) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord3iv (GLenum target, const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord3s (GLenum target, GLshort s, GLshort t, GLshort r) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord3sv (GLenum target, const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord4d (GLenum target, GLdouble s, GLdouble t, GLdouble r, GLdouble q) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord4dv (GLenum target, const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord4f (GLenum target, GLfloat s, GLfloat t, GLfloat r, GLfloat q) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord4fv (GLenum target, const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord4i (GLenum target, GLint s, GLint t, GLint r, GLint q) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord4iv (GLenum target, const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord4s (GLenum target, GLshort s, GLshort t, GLshort r, GLshort q) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiTexCoord4sv (GLenum target, const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glFogCoordf (GLfloat coord) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFogCoordfv (const GLfloat *coord);  OPENGL_DEPRECATED(10.0, 10.14) 
+extern void glFogCoordd (GLdouble coord) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glFogCoorddv (const GLdouble *coord);   OPENGL_DEPRECATED(10.0, 10.14) 
+extern void glFogCoordPointer (GLenum type, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glSecondaryColor3b (GLbyte red, GLbyte green, GLbyte blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3bv (const GLbyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3d (GLdouble red, GLdouble green, GLdouble blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3f (GLfloat red, GLfloat green, GLfloat blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3i (GLint red, GLint green, GLint blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3s (GLshort red, GLshort green, GLshort blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3ub (GLubyte red, GLubyte green, GLubyte blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3ubv (const GLubyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3ui (GLuint red, GLuint green, GLuint blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3uiv (const GLuint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3us (GLushort red, GLushort green, GLushort blue) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColor3usv (const GLushort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glSecondaryColorPointer (GLint size, GLenum type, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glPointParameterf (GLenum pname, GLfloat param); OPENGL_DEPRECATED(10.0, 10.14) 
+extern void glPointParameterfv (GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glPointParameteri (GLenum pname, GLint param); OPENGL_DEPRECATED(10.0, 10.14) 
+extern void glPointParameteriv (GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glBlendFuncSeparate (GLenum srcRGB, GLenum dstRGB, GLenum srcAlpha, GLenum dstAlpha) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glMultiDrawArrays (GLenum mode, const GLint *first, const GLsizei *count, GLsizei primcount) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glMultiDrawElements (GLenum mode, const GLsizei *count, GLenum type, const GLvoid* const *indices, GLsizei primcount) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glWindowPos2d (GLdouble x, GLdouble y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos2dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos2f (GLfloat x, GLfloat y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos2fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos2i (GLint x, GLint y); OPENGL_DEPRECATED(10.0, 10.14) 
+extern void glWindowPos2iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos2s (GLshort x, GLshort y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos2sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos3d (GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos3dv (const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos3f (GLfloat x, GLfloat y, GLfloat z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos3fv (const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos3i (GLint x, GLint y, GLint z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos3iv (const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos3s (GLshort x, GLshort y, GLshort z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glWindowPos3sv (const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glGenQueries (GLsizei n, GLuint *ids) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDeleteQueries (GLsizei n, const GLuint *ids) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLboolean glIsQuery (GLuint id) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBeginQuery (GLenum target, GLuint id) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEndQuery (GLenum target) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetQueryiv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetQueryObjectiv (GLuint id, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetQueryObjectuiv (GLuint id, GLenum pname, GLuint *params) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glBindBuffer (GLenum target, GLuint buffer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDeleteBuffers (GLsizei n, const GLuint *buffers) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGenBuffers (GLsizei n, GLuint *buffers) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLboolean glIsBuffer (GLuint buffer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBufferData (GLenum target, GLsizeiptr size, const GLvoid *data, GLenum usage) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBufferSubData (GLenum target, GLintptr offset, GLsizeiptr size, const GLvoid *data) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetBufferSubData (GLenum target, GLintptr offset, GLsizeiptr size, GLvoid *data) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLvoid *glMapBuffer (GLenum target, GLenum access) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLboolean glUnmapBuffer (GLenum target) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetBufferParameteriv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetBufferPointerv (GLenum target, GLenum pname, GLvoid **params) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glDrawBuffers (GLsizei n, const GLenum *bufs) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib1d (GLuint index, GLdouble x) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib1dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib1f (GLuint index, GLfloat x) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib1fv (GLuint index, const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib1s (GLuint index, GLshort x) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib1sv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib2d (GLuint index, GLdouble x, GLdouble y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib2dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib2f (GLuint index, GLfloat x, GLfloat y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib2fv (GLuint index, const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib2s (GLuint index, GLshort x, GLshort y) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib2sv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib3d (GLuint index, GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib3dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib3f (GLuint index, GLfloat x, GLfloat y, GLfloat z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib3fv (GLuint index, const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib3s (GLuint index, GLshort x, GLshort y, GLshort z) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib3sv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4Nbv (GLuint index, const GLbyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4Niv (GLuint index, const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4Nsv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4Nub (GLuint index, GLubyte x, GLubyte y, GLubyte z, GLubyte w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4Nubv (GLuint index, const GLubyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4Nuiv (GLuint index, const GLuint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4Nusv (GLuint index, const GLushort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4bv (GLuint index, const GLbyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4d (GLuint index, GLdouble x, GLdouble y, GLdouble z, GLdouble w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4f (GLuint index, GLfloat x, GLfloat y, GLfloat z, GLfloat w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4fv (GLuint index, const GLfloat *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4iv (GLuint index, const GLint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4s (GLuint index, GLshort x, GLshort y, GLshort z, GLshort w) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4sv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4ubv (GLuint index, const GLubyte *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4uiv (GLuint index, const GLuint *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttrib4usv (GLuint index, const GLushort *v) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glVertexAttribPointer (GLuint index, GLint size, GLenum type, GLboolean normalized, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glEnableVertexAttribArray (GLuint index) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDisableVertexAttribArray (GLuint index) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetVertexAttribdv (GLuint index, GLenum pname, GLdouble *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetVertexAttribfv (GLuint index, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetVertexAttribiv (GLuint index, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetVertexAttribPointerv (GLuint index, GLenum pname, GLvoid **pointer) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDeleteShader (GLuint shader) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDetachShader (GLuint program, GLuint shader) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLuint glCreateShader (GLenum type) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glShaderSource (GLuint shader, GLsizei count, const GLchar* const *string, const GLint *length) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glCompileShader (GLuint shader) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLuint glCreateProgram (void) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glAttachShader (GLuint program, GLuint shader) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glLinkProgram (GLuint program) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUseProgram (GLuint program) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glDeleteProgram (GLuint program) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glValidateProgram (GLuint program) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform1f (GLint location, GLfloat v0) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform2f (GLint location, GLfloat v0, GLfloat v1) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform3f (GLint location, GLfloat v0, GLfloat v1, GLfloat v2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform4f (GLint location, GLfloat v0, GLfloat v1, GLfloat v2, GLfloat v3) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform1i (GLint location, GLint v0) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform2i (GLint location, GLint v0, GLint v1) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform3i (GLint location, GLint v0, GLint v1, GLint v2) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform4i (GLint location, GLint v0, GLint v1, GLint v2, GLint v3) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform1fv (GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform2fv (GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform3fv (GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform4fv (GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform1iv (GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform2iv (GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform3iv (GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniform4iv (GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniformMatrix2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniformMatrix3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniformMatrix4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLboolean glIsShader (GLuint shader) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLboolean glIsProgram (GLuint program) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetShaderiv (GLuint shader, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetProgramiv (GLuint program, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetAttachedShaders (GLuint program, GLsizei maxCount, GLsizei *count, GLuint *shaders) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetShaderInfoLog (GLuint shader, GLsizei bufSize, GLsizei *length, GLchar *infoLog) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetProgramInfoLog (GLuint program, GLsizei bufSize, GLsizei *length, GLchar *infoLog) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLint glGetUniformLocation (GLuint program, const GLchar *name) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetActiveUniform (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLint *size, GLenum *type, GLchar *name) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetUniformfv (GLuint program, GLint location, GLfloat *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetUniformiv (GLuint program, GLint location, GLint *params) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetShaderSource (GLuint shader, GLsizei bufSize, GLsizei *length, GLchar *source) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glBindAttribLocation (GLuint program, GLuint index, const GLchar *name) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glGetActiveAttrib (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLint *size, GLenum *type, GLchar *name) OPENGL_DEPRECATED(10.0, 10.14);
+extern GLint glGetAttribLocation (GLuint program, const GLchar *name) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glStencilFuncSeparate (GLenum face, GLenum func, GLint ref, GLuint mask) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glStencilOpSeparate (GLenum face, GLenum fail, GLenum zfail, GLenum zpass) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glStencilMaskSeparate (GLenum face, GLuint mask) OPENGL_DEPRECATED(10.0, 10.14);
+
+extern void glUniformMatrix2x3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniformMatrix3x2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniformMatrix2x4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniformMatrix4x2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniformMatrix3x4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
+extern void glUniformMatrix4x3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.0, 10.14);
 
 
 #endif /* GL_GLEXT_FUNCTION_POINTERS */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl3.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl3.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl3.h	2018-02-25 22:20:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl3.h	2018-05-15 13:11:29.000000000 -0700
@@ -108,6 +108,7 @@
 
 /* Base GL types */
 #include <OpenGL/gltypes.h>
+#include <OpenGL/OpenGLAvailability.h>
 
 #ifdef __cplusplus
 extern "C" {
@@ -1613,54 +1614,54 @@
 #ifndef GL_VERSION_1_0
 #define GL_VERSION_1_0 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glCullFace (GLenum mode);
-GLAPI void APIENTRY glFrontFace (GLenum mode);
-GLAPI void APIENTRY glHint (GLenum target, GLenum mode);
-GLAPI void APIENTRY glLineWidth (GLfloat width);
-GLAPI void APIENTRY glPointSize (GLfloat size);
-GLAPI void APIENTRY glPolygonMode (GLenum face, GLenum mode);
-GLAPI void APIENTRY glScissor (GLint x, GLint y, GLsizei width, GLsizei height);
-GLAPI void APIENTRY glTexParameterf (GLenum target, GLenum pname, GLfloat param);
-GLAPI void APIENTRY glTexParameterfv (GLenum target, GLenum pname, const GLfloat *params);
-GLAPI void APIENTRY glTexParameteri (GLenum target, GLenum pname, GLint param);
-GLAPI void APIENTRY glTexParameteriv (GLenum target, GLenum pname, const GLint *params);
-GLAPI void APIENTRY glTexImage1D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLint border, GLenum format, GLenum type, const GLvoid *pixels);
-GLAPI void APIENTRY glTexImage2D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLint border, GLenum format, GLenum type, const GLvoid *pixels);
-GLAPI void APIENTRY glDrawBuffer (GLenum mode);
-GLAPI void APIENTRY glClear (GLbitfield mask);
-GLAPI void APIENTRY glClearColor (GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha);
-GLAPI void APIENTRY glClearStencil (GLint s);
-GLAPI void APIENTRY glClearDepth (GLclampd depth);
-GLAPI void APIENTRY glStencilMask (GLuint mask);
-GLAPI void APIENTRY glColorMask (GLboolean red, GLboolean green, GLboolean blue, GLboolean alpha);
-GLAPI void APIENTRY glDepthMask (GLboolean flag);
-GLAPI void APIENTRY glDisable (GLenum cap);
-GLAPI void APIENTRY glEnable (GLenum cap);
-GLAPI void APIENTRY glFinish (void);
-GLAPI void APIENTRY glFlush (void);
-GLAPI void APIENTRY glBlendFunc (GLenum sfactor, GLenum dfactor);
-GLAPI void APIENTRY glLogicOp (GLenum opcode);
-GLAPI void APIENTRY glStencilFunc (GLenum func, GLint ref, GLuint mask);
-GLAPI void APIENTRY glStencilOp (GLenum fail, GLenum zfail, GLenum zpass);
-GLAPI void APIENTRY glDepthFunc (GLenum func);
-GLAPI void APIENTRY glPixelStoref (GLenum pname, GLfloat param);
-GLAPI void APIENTRY glPixelStorei (GLenum pname, GLint param);
-GLAPI void APIENTRY glReadBuffer (GLenum mode);
-GLAPI void APIENTRY glReadPixels (GLint x, GLint y, GLsizei width, GLsizei height, GLenum format, GLenum type, GLvoid *pixels);
-GLAPI void APIENTRY glGetBooleanv (GLenum pname, GLboolean *params);
-GLAPI void APIENTRY glGetDoublev (GLenum pname, GLdouble *params);
-GLAPI GLenum APIENTRY glGetError (void);
-GLAPI void APIENTRY glGetFloatv (GLenum pname, GLfloat *params);
-GLAPI void APIENTRY glGetIntegerv (GLenum pname, GLint *params);
-GLAPI const GLubyte * APIENTRY glGetString (GLenum name);
-GLAPI void APIENTRY glGetTexImage (GLenum target, GLint level, GLenum format, GLenum type, GLvoid *pixels);
-GLAPI void APIENTRY glGetTexParameterfv (GLenum target, GLenum pname, GLfloat *params);
-GLAPI void APIENTRY glGetTexParameteriv (GLenum target, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetTexLevelParameterfv (GLenum target, GLint level, GLenum pname, GLfloat *params);
-GLAPI void APIENTRY glGetTexLevelParameteriv (GLenum target, GLint level, GLenum pname, GLint *params);
-GLAPI GLboolean APIENTRY glIsEnabled (GLenum cap);
-GLAPI void APIENTRY glDepthRange (GLclampd near, GLclampd far);
-GLAPI void APIENTRY glViewport (GLint x, GLint y, GLsizei width, GLsizei height);
+GLAPI void APIENTRY glCullFace (GLenum mode) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glFrontFace (GLenum mode) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glHint (GLenum target, GLenum mode) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glLineWidth (GLfloat width) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glPointSize (GLfloat size) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glPolygonMode (GLenum face, GLenum mode) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glScissor (GLint x, GLint y, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexParameterf (GLenum target, GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexParameterfv (GLenum target, GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexParameteri (GLenum target, GLenum pname, GLint param) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexParameteriv (GLenum target, GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexImage1D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLint border, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexImage2D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLint border, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDrawBuffer (GLenum mode) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glClear (GLbitfield mask) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glClearColor (GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glClearStencil (GLint s) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glClearDepth (GLclampd depth) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glStencilMask (GLuint mask) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glColorMask (GLboolean red, GLboolean green, GLboolean blue, GLboolean alpha) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDepthMask (GLboolean flag) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDisable (GLenum cap) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glEnable (GLenum cap) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glFinish (void) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glFlush (void) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glBlendFunc (GLenum sfactor, GLenum dfactor) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glLogicOp (GLenum opcode) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glStencilFunc (GLenum func, GLint ref, GLuint mask) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glStencilOp (GLenum fail, GLenum zfail, GLenum zpass) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDepthFunc (GLenum func) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glPixelStoref (GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glPixelStorei (GLenum pname, GLint param) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glReadBuffer (GLenum mode) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glReadPixels (GLint x, GLint y, GLsizei width, GLsizei height, GLenum format, GLenum type, GLvoid *pixels) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetBooleanv (GLenum pname, GLboolean *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetDoublev (GLenum pname, GLdouble *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLenum APIENTRY glGetError (void) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetFloatv (GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetIntegerv (GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI const GLubyte * APIENTRY glGetString (GLenum name) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetTexImage (GLenum target, GLint level, GLenum format, GLenum type, GLvoid *pixels) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetTexParameterfv (GLenum target, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetTexParameteriv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetTexLevelParameterfv (GLenum target, GLint level, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetTexLevelParameteriv (GLenum target, GLint level, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLboolean APIENTRY glIsEnabled (GLenum cap) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDepthRange (GLclampd near, GLclampd far) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glViewport (GLint x, GLint y, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLCULLFACEPROC) (GLenum mode);
 typedef void (APIENTRYP PFNGLFRONTFACEPROC) (GLenum mode);
@@ -1715,19 +1716,19 @@
 #ifndef GL_VERSION_1_1
 #define GL_VERSION_1_1 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glDrawArrays (GLenum mode, GLint first, GLsizei count);
-GLAPI void APIENTRY glDrawElements (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices);
-GLAPI void APIENTRY glPolygonOffset (GLfloat factor, GLfloat units);
-GLAPI void APIENTRY glCopyTexImage1D (GLenum target, GLint level, GLenum internalformat, GLint x, GLint y, GLsizei width, GLint border);
-GLAPI void APIENTRY glCopyTexImage2D (GLenum target, GLint level, GLenum internalformat, GLint x, GLint y, GLsizei width, GLsizei height, GLint border);
-GLAPI void APIENTRY glCopyTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLint x, GLint y, GLsizei width);
-GLAPI void APIENTRY glCopyTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint x, GLint y, GLsizei width, GLsizei height);
-GLAPI void APIENTRY glTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLsizei width, GLenum format, GLenum type, const GLvoid *pixels);
-GLAPI void APIENTRY glTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *pixels);
-GLAPI void APIENTRY glBindTexture (GLenum target, GLuint texture);
-GLAPI void APIENTRY glDeleteTextures (GLsizei n, const GLuint *textures);
-GLAPI void APIENTRY glGenTextures (GLsizei n, GLuint *textures);
-GLAPI GLboolean APIENTRY glIsTexture (GLuint texture);
+GLAPI void APIENTRY glDrawArrays (GLenum mode, GLint first, GLsizei count) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDrawElements (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glPolygonOffset (GLfloat factor, GLfloat units) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCopyTexImage1D (GLenum target, GLint level, GLenum internalformat, GLint x, GLint y, GLsizei width, GLint border) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCopyTexImage2D (GLenum target, GLint level, GLenum internalformat, GLint x, GLint y, GLsizei width, GLsizei height, GLint border) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCopyTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLint x, GLint y, GLsizei width) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCopyTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint x, GLint y, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLsizei width, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glBindTexture (GLenum target, GLuint texture) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDeleteTextures (GLsizei n, const GLuint *textures) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGenTextures (GLsizei n, GLuint *textures) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLboolean APIENTRY glIsTexture (GLuint texture) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLDRAWARRAYSPROC) (GLenum mode, GLint first, GLsizei count);
 typedef void (APIENTRYP PFNGLDRAWELEMENTSPROC) (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices);
@@ -1747,12 +1748,12 @@
 #ifndef GL_VERSION_1_2
 #define GL_VERSION_1_2 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glBlendColor (GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha);
-GLAPI void APIENTRY glBlendEquation (GLenum mode);
-GLAPI void APIENTRY glDrawRangeElements (GLenum mode, GLuint start, GLuint end, GLsizei count, GLenum type, const GLvoid *indices);
-GLAPI void APIENTRY glTexImage3D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLenum format, GLenum type, const GLvoid *pixels);
-GLAPI void APIENTRY glTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, const GLvoid *pixels);
-GLAPI void APIENTRY glCopyTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLint x, GLint y, GLsizei width, GLsizei height);
+GLAPI void APIENTRY glBlendColor (GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glBlendEquation (GLenum mode) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDrawRangeElements (GLenum mode, GLuint start, GLuint end, GLsizei count, GLenum type, const GLvoid *indices) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexImage3D (GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, const GLvoid *pixels) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCopyTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLint x, GLint y, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLBLENDCOLORPROC) (GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha);
 typedef void (APIENTRYP PFNGLBLENDEQUATIONPROC) (GLenum mode);
@@ -1765,15 +1766,15 @@
 #ifndef GL_VERSION_1_3
 #define GL_VERSION_1_3 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glActiveTexture (GLenum texture);
-GLAPI void APIENTRY glSampleCoverage (GLclampf value, GLboolean invert);
-GLAPI void APIENTRY glCompressedTexImage3D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLsizei imageSize, const GLvoid *data);
-GLAPI void APIENTRY glCompressedTexImage2D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLint border, GLsizei imageSize, const GLvoid *data);
-GLAPI void APIENTRY glCompressedTexImage1D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLint border, GLsizei imageSize, const GLvoid *data);
-GLAPI void APIENTRY glCompressedTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLsizei imageSize, const GLvoid *data);
-GLAPI void APIENTRY glCompressedTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLsizei imageSize, const GLvoid *data);
-GLAPI void APIENTRY glCompressedTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLsizei width, GLenum format, GLsizei imageSize, const GLvoid *data);
-GLAPI void APIENTRY glGetCompressedTexImage (GLenum target, GLint level, GLvoid *img);
+GLAPI void APIENTRY glActiveTexture (GLenum texture) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glSampleCoverage (GLclampf value, GLboolean invert) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCompressedTexImage3D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCompressedTexImage2D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLint border, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCompressedTexImage1D (GLenum target, GLint level, GLenum internalformat, GLsizei width, GLint border, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCompressedTexSubImage3D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCompressedTexSubImage2D (GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCompressedTexSubImage1D (GLenum target, GLint level, GLint xoffset, GLsizei width, GLenum format, GLsizei imageSize, const GLvoid *data) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetCompressedTexImage (GLenum target, GLint level, GLvoid *img) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLACTIVETEXTUREPROC) (GLenum texture);
 typedef void (APIENTRYP PFNGLSAMPLECOVERAGEPROC) (GLclampf value, GLboolean invert);
@@ -1789,13 +1790,13 @@
 #ifndef GL_VERSION_1_4
 #define GL_VERSION_1_4 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glBlendFuncSeparate (GLenum sfactorRGB, GLenum dfactorRGB, GLenum sfactorAlpha, GLenum dfactorAlpha);
-GLAPI void APIENTRY glMultiDrawArrays (GLenum mode, const GLint *first, const GLsizei *count, GLsizei drawcount);
-GLAPI void APIENTRY glMultiDrawElements (GLenum mode, const GLsizei *count, GLenum type, const GLvoid* const *indices, GLsizei drawcount);
-GLAPI void APIENTRY glPointParameterf (GLenum pname, GLfloat param);
-GLAPI void APIENTRY glPointParameterfv (GLenum pname, const GLfloat *params);
-GLAPI void APIENTRY glPointParameteri (GLenum pname, GLint param);
-GLAPI void APIENTRY glPointParameteriv (GLenum pname, const GLint *params);
+GLAPI void APIENTRY glBlendFuncSeparate (GLenum sfactorRGB, GLenum dfactorRGB, GLenum sfactorAlpha, GLenum dfactorAlpha) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glMultiDrawArrays (GLenum mode, const GLint *first, const GLsizei *count, GLsizei drawcount) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glMultiDrawElements (GLenum mode, const GLsizei *count, GLenum type, const GLvoid* const *indices, GLsizei drawcount) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glPointParameterf (GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glPointParameterfv (GLenum pname, const GLfloat *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glPointParameteri (GLenum pname, GLint param) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glPointParameteriv (GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLBLENDFUNCSEPARATEPROC) (GLenum sfactorRGB, GLenum dfactorRGB, GLenum sfactorAlpha, GLenum dfactorAlpha);
 typedef void (APIENTRYP PFNGLMULTIDRAWARRAYSPROC) (GLenum mode, const GLint *first, const GLsizei *count, GLsizei drawcount);
@@ -1809,25 +1810,25 @@
 #ifndef GL_VERSION_1_5
 #define GL_VERSION_1_5 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glGenQueries (GLsizei n, GLuint *ids);
-GLAPI void APIENTRY glDeleteQueries (GLsizei n, const GLuint *ids);
-GLAPI GLboolean APIENTRY glIsQuery (GLuint id);
-GLAPI void APIENTRY glBeginQuery (GLenum target, GLuint id);
-GLAPI void APIENTRY glEndQuery (GLenum target);
-GLAPI void APIENTRY glGetQueryiv (GLenum target, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetQueryObjectiv (GLuint id, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetQueryObjectuiv (GLuint id, GLenum pname, GLuint *params);
-GLAPI void APIENTRY glBindBuffer (GLenum target, GLuint buffer);
-GLAPI void APIENTRY glDeleteBuffers (GLsizei n, const GLuint *buffers);
-GLAPI void APIENTRY glGenBuffers (GLsizei n, GLuint *buffers);
-GLAPI GLboolean APIENTRY glIsBuffer (GLuint buffer);
-GLAPI void APIENTRY glBufferData (GLenum target, GLsizeiptr size, const GLvoid *data, GLenum usage);
-GLAPI void APIENTRY glBufferSubData (GLenum target, GLintptr offset, GLsizeiptr size, const GLvoid *data);
-GLAPI void APIENTRY glGetBufferSubData (GLenum target, GLintptr offset, GLsizeiptr size, GLvoid *data);
-GLAPI GLvoid* APIENTRY glMapBuffer (GLenum target, GLenum access);
-GLAPI GLboolean APIENTRY glUnmapBuffer (GLenum target);
-GLAPI void APIENTRY glGetBufferParameteriv (GLenum target, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetBufferPointerv (GLenum target, GLenum pname, GLvoid* *params);
+GLAPI void APIENTRY glGenQueries (GLsizei n, GLuint *ids) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDeleteQueries (GLsizei n, const GLuint *ids) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLboolean APIENTRY glIsQuery (GLuint id) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glBeginQuery (GLenum target, GLuint id) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glEndQuery (GLenum target) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetQueryiv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetQueryObjectiv (GLuint id, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetQueryObjectuiv (GLuint id, GLenum pname, GLuint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glBindBuffer (GLenum target, GLuint buffer) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDeleteBuffers (GLsizei n, const GLuint *buffers) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGenBuffers (GLsizei n, GLuint *buffers) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLboolean APIENTRY glIsBuffer (GLuint buffer) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glBufferData (GLenum target, GLsizeiptr size, const GLvoid *data, GLenum usage) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glBufferSubData (GLenum target, GLintptr offset, GLsizeiptr size, const GLvoid *data) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetBufferSubData (GLenum target, GLintptr offset, GLsizeiptr size, GLvoid *data) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLvoid* APIENTRY glMapBuffer (GLenum target, GLenum access) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLboolean APIENTRY glUnmapBuffer (GLenum target) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetBufferParameteriv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetBufferPointerv (GLenum target, GLenum pname, GLvoid* *params) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLGENQUERIESPROC) (GLsizei n, GLuint *ids);
 typedef void (APIENTRYP PFNGLDELETEQUERIESPROC) (GLsizei n, const GLuint *ids);
@@ -1853,99 +1854,99 @@
 #ifndef GL_VERSION_2_0
 #define GL_VERSION_2_0 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glBlendEquationSeparate (GLenum modeRGB, GLenum modeAlpha);
-GLAPI void APIENTRY glDrawBuffers (GLsizei n, const GLenum *bufs);
-GLAPI void APIENTRY glStencilOpSeparate (GLenum face, GLenum sfail, GLenum dpfail, GLenum dppass);
-GLAPI void APIENTRY glStencilFuncSeparate (GLenum face, GLenum func, GLint ref, GLuint mask);
-GLAPI void APIENTRY glStencilMaskSeparate (GLenum face, GLuint mask);
-GLAPI void APIENTRY glAttachShader (GLuint program, GLuint shader);
-GLAPI void APIENTRY glBindAttribLocation (GLuint program, GLuint index, const GLchar *name);
-GLAPI void APIENTRY glCompileShader (GLuint shader);
-GLAPI GLuint APIENTRY glCreateProgram (void);
-GLAPI GLuint APIENTRY glCreateShader (GLenum type);
-GLAPI void APIENTRY glDeleteProgram (GLuint program);
-GLAPI void APIENTRY glDeleteShader (GLuint shader);
-GLAPI void APIENTRY glDetachShader (GLuint program, GLuint shader);
-GLAPI void APIENTRY glDisableVertexAttribArray (GLuint index);
-GLAPI void APIENTRY glEnableVertexAttribArray (GLuint index);
-GLAPI void APIENTRY glGetActiveAttrib (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLint *size, GLenum *type, GLchar *name);
-GLAPI void APIENTRY glGetActiveUniform (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLint *size, GLenum *type, GLchar *name);
-GLAPI void APIENTRY glGetAttachedShaders (GLuint program, GLsizei maxCount, GLsizei *count, GLuint *shaders);
-GLAPI GLint APIENTRY glGetAttribLocation (GLuint program, const GLchar *name);
-GLAPI void APIENTRY glGetProgramiv (GLuint program, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetProgramInfoLog (GLuint program, GLsizei bufSize, GLsizei *length, GLchar *infoLog);
-GLAPI void APIENTRY glGetShaderiv (GLuint shader, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetShaderInfoLog (GLuint shader, GLsizei bufSize, GLsizei *length, GLchar *infoLog);
-GLAPI void APIENTRY glGetShaderSource (GLuint shader, GLsizei bufSize, GLsizei *length, GLchar *source);
-GLAPI GLint APIENTRY glGetUniformLocation (GLuint program, const GLchar *name);
-GLAPI void APIENTRY glGetUniformfv (GLuint program, GLint location, GLfloat *params);
-GLAPI void APIENTRY glGetUniformiv (GLuint program, GLint location, GLint *params);
-GLAPI void APIENTRY glGetVertexAttribdv (GLuint index, GLenum pname, GLdouble *params);
-GLAPI void APIENTRY glGetVertexAttribfv (GLuint index, GLenum pname, GLfloat *params);
-GLAPI void APIENTRY glGetVertexAttribiv (GLuint index, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetVertexAttribPointerv (GLuint index, GLenum pname, GLvoid* *pointer);
-GLAPI GLboolean APIENTRY glIsProgram (GLuint program);
-GLAPI GLboolean APIENTRY glIsShader (GLuint shader);
-GLAPI void APIENTRY glLinkProgram (GLuint program);
-GLAPI void APIENTRY glShaderSource (GLuint shader, GLsizei count, const GLchar* const *string, const GLint *length);
-GLAPI void APIENTRY glUseProgram (GLuint program);
-GLAPI void APIENTRY glUniform1f (GLint location, GLfloat v0);
-GLAPI void APIENTRY glUniform2f (GLint location, GLfloat v0, GLfloat v1);
-GLAPI void APIENTRY glUniform3f (GLint location, GLfloat v0, GLfloat v1, GLfloat v2);
-GLAPI void APIENTRY glUniform4f (GLint location, GLfloat v0, GLfloat v1, GLfloat v2, GLfloat v3);
-GLAPI void APIENTRY glUniform1i (GLint location, GLint v0);
-GLAPI void APIENTRY glUniform2i (GLint location, GLint v0, GLint v1);
-GLAPI void APIENTRY glUniform3i (GLint location, GLint v0, GLint v1, GLint v2);
-GLAPI void APIENTRY glUniform4i (GLint location, GLint v0, GLint v1, GLint v2, GLint v3);
-GLAPI void APIENTRY glUniform1fv (GLint location, GLsizei count, const GLfloat *value);
-GLAPI void APIENTRY glUniform2fv (GLint location, GLsizei count, const GLfloat *value);
-GLAPI void APIENTRY glUniform3fv (GLint location, GLsizei count, const GLfloat *value);
-GLAPI void APIENTRY glUniform4fv (GLint location, GLsizei count, const GLfloat *value);
-GLAPI void APIENTRY glUniform1iv (GLint location, GLsizei count, const GLint *value);
-GLAPI void APIENTRY glUniform2iv (GLint location, GLsizei count, const GLint *value);
-GLAPI void APIENTRY glUniform3iv (GLint location, GLsizei count, const GLint *value);
-GLAPI void APIENTRY glUniform4iv (GLint location, GLsizei count, const GLint *value);
-GLAPI void APIENTRY glUniformMatrix2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glUniformMatrix3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glUniformMatrix4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glValidateProgram (GLuint program);
-GLAPI void APIENTRY glVertexAttrib1d (GLuint index, GLdouble x);
-GLAPI void APIENTRY glVertexAttrib1dv (GLuint index, const GLdouble *v);
-GLAPI void APIENTRY glVertexAttrib1f (GLuint index, GLfloat x);
-GLAPI void APIENTRY glVertexAttrib1fv (GLuint index, const GLfloat *v);
-GLAPI void APIENTRY glVertexAttrib1s (GLuint index, GLshort x);
-GLAPI void APIENTRY glVertexAttrib1sv (GLuint index, const GLshort *v);
-GLAPI void APIENTRY glVertexAttrib2d (GLuint index, GLdouble x, GLdouble y);
-GLAPI void APIENTRY glVertexAttrib2dv (GLuint index, const GLdouble *v);
-GLAPI void APIENTRY glVertexAttrib2f (GLuint index, GLfloat x, GLfloat y);
-GLAPI void APIENTRY glVertexAttrib2fv (GLuint index, const GLfloat *v);
-GLAPI void APIENTRY glVertexAttrib2s (GLuint index, GLshort x, GLshort y);
-GLAPI void APIENTRY glVertexAttrib2sv (GLuint index, const GLshort *v);
-GLAPI void APIENTRY glVertexAttrib3d (GLuint index, GLdouble x, GLdouble y, GLdouble z);
-GLAPI void APIENTRY glVertexAttrib3dv (GLuint index, const GLdouble *v);
-GLAPI void APIENTRY glVertexAttrib3f (GLuint index, GLfloat x, GLfloat y, GLfloat z);
-GLAPI void APIENTRY glVertexAttrib3fv (GLuint index, const GLfloat *v);
-GLAPI void APIENTRY glVertexAttrib3s (GLuint index, GLshort x, GLshort y, GLshort z);
-GLAPI void APIENTRY glVertexAttrib3sv (GLuint index, const GLshort *v);
-GLAPI void APIENTRY glVertexAttrib4Nbv (GLuint index, const GLbyte *v);
-GLAPI void APIENTRY glVertexAttrib4Niv (GLuint index, const GLint *v);
-GLAPI void APIENTRY glVertexAttrib4Nsv (GLuint index, const GLshort *v);
-GLAPI void APIENTRY glVertexAttrib4Nub (GLuint index, GLubyte x, GLubyte y, GLubyte z, GLubyte w);
-GLAPI void APIENTRY glVertexAttrib4Nubv (GLuint index, const GLubyte *v);
-GLAPI void APIENTRY glVertexAttrib4Nuiv (GLuint index, const GLuint *v);
-GLAPI void APIENTRY glVertexAttrib4Nusv (GLuint index, const GLushort *v);
-GLAPI void APIENTRY glVertexAttrib4bv (GLuint index, const GLbyte *v);
-GLAPI void APIENTRY glVertexAttrib4d (GLuint index, GLdouble x, GLdouble y, GLdouble z, GLdouble w);
-GLAPI void APIENTRY glVertexAttrib4dv (GLuint index, const GLdouble *v);
-GLAPI void APIENTRY glVertexAttrib4f (GLuint index, GLfloat x, GLfloat y, GLfloat z, GLfloat w);
-GLAPI void APIENTRY glVertexAttrib4fv (GLuint index, const GLfloat *v);
-GLAPI void APIENTRY glVertexAttrib4iv (GLuint index, const GLint *v);
-GLAPI void APIENTRY glVertexAttrib4s (GLuint index, GLshort x, GLshort y, GLshort z, GLshort w);
-GLAPI void APIENTRY glVertexAttrib4sv (GLuint index, const GLshort *v);
-GLAPI void APIENTRY glVertexAttrib4ubv (GLuint index, const GLubyte *v);
-GLAPI void APIENTRY glVertexAttrib4uiv (GLuint index, const GLuint *v);
-GLAPI void APIENTRY glVertexAttrib4usv (GLuint index, const GLushort *v);
-GLAPI void APIENTRY glVertexAttribPointer (GLuint index, GLint size, GLenum type, GLboolean normalized, GLsizei stride, const GLvoid *pointer);
+GLAPI void APIENTRY glBlendEquationSeparate (GLenum modeRGB, GLenum modeAlpha) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDrawBuffers (GLsizei n, const GLenum *bufs) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glStencilOpSeparate (GLenum face, GLenum sfail, GLenum dpfail, GLenum dppass) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glStencilFuncSeparate (GLenum face, GLenum func, GLint ref, GLuint mask) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glStencilMaskSeparate (GLenum face, GLuint mask) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glAttachShader (GLuint program, GLuint shader) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glBindAttribLocation (GLuint program, GLuint index, const GLchar *name) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glCompileShader (GLuint shader) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLuint APIENTRY glCreateProgram (void) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLuint APIENTRY glCreateShader (GLenum type) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDeleteProgram (GLuint program) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDeleteShader (GLuint shader) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDetachShader (GLuint program, GLuint shader) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDisableVertexAttribArray (GLuint index) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glEnableVertexAttribArray (GLuint index) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetActiveAttrib (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLint *size, GLenum *type, GLchar *name) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetActiveUniform (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLint *size, GLenum *type, GLchar *name) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetAttachedShaders (GLuint program, GLsizei maxCount, GLsizei *count, GLuint *shaders) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLint APIENTRY glGetAttribLocation (GLuint program, const GLchar *name) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetProgramiv (GLuint program, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetProgramInfoLog (GLuint program, GLsizei bufSize, GLsizei *length, GLchar *infoLog) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetShaderiv (GLuint shader, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetShaderInfoLog (GLuint shader, GLsizei bufSize, GLsizei *length, GLchar *infoLog) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetShaderSource (GLuint shader, GLsizei bufSize, GLsizei *length, GLchar *source) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLint APIENTRY glGetUniformLocation (GLuint program, const GLchar *name) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetUniformfv (GLuint program, GLint location, GLfloat *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetUniformiv (GLuint program, GLint location, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetVertexAttribdv (GLuint index, GLenum pname, GLdouble *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetVertexAttribfv (GLuint index, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetVertexAttribiv (GLuint index, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetVertexAttribPointerv (GLuint index, GLenum pname, GLvoid* *pointer) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLboolean APIENTRY glIsProgram (GLuint program) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLboolean APIENTRY glIsShader (GLuint shader) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glLinkProgram (GLuint program) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glShaderSource (GLuint shader, GLsizei count, const GLchar* const *string, const GLint *length) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUseProgram (GLuint program) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform1f (GLint location, GLfloat v0) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform2f (GLint location, GLfloat v0, GLfloat v1) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform3f (GLint location, GLfloat v0, GLfloat v1, GLfloat v2) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform4f (GLint location, GLfloat v0, GLfloat v1, GLfloat v2, GLfloat v3) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform1i (GLint location, GLint v0) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform2i (GLint location, GLint v0, GLint v1) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform3i (GLint location, GLint v0, GLint v1, GLint v2) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform4i (GLint location, GLint v0, GLint v1, GLint v2, GLint v3) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform1fv (GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform2fv (GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform3fv (GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform4fv (GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform1iv (GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform2iv (GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform3iv (GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniform4iv (GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniformMatrix2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniformMatrix3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniformMatrix4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glValidateProgram (GLuint program) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib1d (GLuint index, GLdouble x) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib1dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib1f (GLuint index, GLfloat x) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib1fv (GLuint index, const GLfloat *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib1s (GLuint index, GLshort x) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib1sv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib2d (GLuint index, GLdouble x, GLdouble y) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib2dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib2f (GLuint index, GLfloat x, GLfloat y) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib2fv (GLuint index, const GLfloat *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib2s (GLuint index, GLshort x, GLshort y) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib2sv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib3d (GLuint index, GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib3dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib3f (GLuint index, GLfloat x, GLfloat y, GLfloat z) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib3fv (GLuint index, const GLfloat *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib3s (GLuint index, GLshort x, GLshort y, GLshort z) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib3sv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4Nbv (GLuint index, const GLbyte *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4Niv (GLuint index, const GLint *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4Nsv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4Nub (GLuint index, GLubyte x, GLubyte y, GLubyte z, GLubyte w) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4Nubv (GLuint index, const GLubyte *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4Nuiv (GLuint index, const GLuint *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4Nusv (GLuint index, const GLushort *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4bv (GLuint index, const GLbyte *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4d (GLuint index, GLdouble x, GLdouble y, GLdouble z, GLdouble w) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4f (GLuint index, GLfloat x, GLfloat y, GLfloat z, GLfloat w) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4fv (GLuint index, const GLfloat *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4iv (GLuint index, const GLint *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4s (GLuint index, GLshort x, GLshort y, GLshort z, GLshort w) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4sv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4ubv (GLuint index, const GLubyte *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4uiv (GLuint index, const GLuint *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttrib4usv (GLuint index, const GLushort *v) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glVertexAttribPointer (GLuint index, GLint size, GLenum type, GLboolean normalized, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLBLENDEQUATIONSEPARATEPROC) (GLenum modeRGB, GLenum modeAlpha);
 typedef void (APIENTRYP PFNGLDRAWBUFFERSPROC) (GLsizei n, const GLenum *bufs);
@@ -2045,12 +2046,12 @@
 #ifndef GL_VERSION_2_1
 #define GL_VERSION_2_1 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glUniformMatrix2x3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glUniformMatrix3x2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glUniformMatrix2x4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glUniformMatrix4x2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glUniformMatrix3x4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glUniformMatrix4x3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
+GLAPI void APIENTRY glUniformMatrix2x3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniformMatrix3x2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniformMatrix2x4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniformMatrix4x2fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniformMatrix3x4fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniformMatrix4x3fv (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLUNIFORMMATRIX2X3FVPROC) (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
 typedef void (APIENTRYP PFNGLUNIFORMMATRIX3X2FVPROC) (GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
@@ -2067,64 +2068,64 @@
 /* ARB_map_buffer_range */
 /* ARB_vertex_array_object */
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glColorMaski (GLuint index, GLboolean r, GLboolean g, GLboolean b, GLboolean a);
-GLAPI void APIENTRY glGetBooleani_v (GLenum target, GLuint index, GLboolean *data);
-GLAPI void APIENTRY glGetIntegeri_v (GLenum target, GLuint index, GLint *data);
-GLAPI void APIENTRY glEnablei (GLenum target, GLuint index);
-GLAPI void APIENTRY glDisablei (GLenum target, GLuint index);
-GLAPI GLboolean APIENTRY glIsEnabledi (GLenum target, GLuint index);
-GLAPI void APIENTRY glBeginTransformFeedback (GLenum primitiveMode);
-GLAPI void APIENTRY glEndTransformFeedback (void);
-GLAPI void APIENTRY glBindBufferRange (GLenum target, GLuint index, GLuint buffer, GLintptr offset, GLsizeiptr size);
-GLAPI void APIENTRY glBindBufferBase (GLenum target, GLuint index, GLuint buffer);
-GLAPI void APIENTRY glTransformFeedbackVaryings (GLuint program, GLsizei count, const GLchar* const *varyings, GLenum bufferMode);
-GLAPI void APIENTRY glGetTransformFeedbackVarying (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLsizei *size, GLenum *type, GLchar *name);
-GLAPI void APIENTRY glClampColor (GLenum target, GLenum clamp);
-GLAPI void APIENTRY glBeginConditionalRender (GLuint id, GLenum mode);
-GLAPI void APIENTRY glEndConditionalRender (void);
-GLAPI void APIENTRY glVertexAttribIPointer (GLuint index, GLint size, GLenum type, GLsizei stride, const GLvoid *pointer);
-GLAPI void APIENTRY glGetVertexAttribIiv (GLuint index, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetVertexAttribIuiv (GLuint index, GLenum pname, GLuint *params);
-GLAPI void APIENTRY glVertexAttribI1i (GLuint index, GLint x);
-GLAPI void APIENTRY glVertexAttribI2i (GLuint index, GLint x, GLint y);
-GLAPI void APIENTRY glVertexAttribI3i (GLuint index, GLint x, GLint y, GLint z);
-GLAPI void APIENTRY glVertexAttribI4i (GLuint index, GLint x, GLint y, GLint z, GLint w);
-GLAPI void APIENTRY glVertexAttribI1ui (GLuint index, GLuint x);
-GLAPI void APIENTRY glVertexAttribI2ui (GLuint index, GLuint x, GLuint y);
-GLAPI void APIENTRY glVertexAttribI3ui (GLuint index, GLuint x, GLuint y, GLuint z);
-GLAPI void APIENTRY glVertexAttribI4ui (GLuint index, GLuint x, GLuint y, GLuint z, GLuint w);
-GLAPI void APIENTRY glVertexAttribI1iv (GLuint index, const GLint *v);
-GLAPI void APIENTRY glVertexAttribI2iv (GLuint index, const GLint *v);
-GLAPI void APIENTRY glVertexAttribI3iv (GLuint index, const GLint *v);
-GLAPI void APIENTRY glVertexAttribI4iv (GLuint index, const GLint *v);
-GLAPI void APIENTRY glVertexAttribI1uiv (GLuint index, const GLuint *v);
-GLAPI void APIENTRY glVertexAttribI2uiv (GLuint index, const GLuint *v);
-GLAPI void APIENTRY glVertexAttribI3uiv (GLuint index, const GLuint *v);
-GLAPI void APIENTRY glVertexAttribI4uiv (GLuint index, const GLuint *v);
-GLAPI void APIENTRY glVertexAttribI4bv (GLuint index, const GLbyte *v);
-GLAPI void APIENTRY glVertexAttribI4sv (GLuint index, const GLshort *v);
-GLAPI void APIENTRY glVertexAttribI4ubv (GLuint index, const GLubyte *v);
-GLAPI void APIENTRY glVertexAttribI4usv (GLuint index, const GLushort *v);
-GLAPI void APIENTRY glGetUniformuiv (GLuint program, GLint location, GLuint *params);
-GLAPI void APIENTRY glBindFragDataLocation (GLuint program, GLuint color, const GLchar *name);
-GLAPI GLint APIENTRY glGetFragDataLocation (GLuint program, const GLchar *name);
-GLAPI void APIENTRY glUniform1ui (GLint location, GLuint v0);
-GLAPI void APIENTRY glUniform2ui (GLint location, GLuint v0, GLuint v1);
-GLAPI void APIENTRY glUniform3ui (GLint location, GLuint v0, GLuint v1, GLuint v2);
-GLAPI void APIENTRY glUniform4ui (GLint location, GLuint v0, GLuint v1, GLuint v2, GLuint v3);
-GLAPI void APIENTRY glUniform1uiv (GLint location, GLsizei count, const GLuint *value);
-GLAPI void APIENTRY glUniform2uiv (GLint location, GLsizei count, const GLuint *value);
-GLAPI void APIENTRY glUniform3uiv (GLint location, GLsizei count, const GLuint *value);
-GLAPI void APIENTRY glUniform4uiv (GLint location, GLsizei count, const GLuint *value);
-GLAPI void APIENTRY glTexParameterIiv (GLenum target, GLenum pname, const GLint *params);
-GLAPI void APIENTRY glTexParameterIuiv (GLenum target, GLenum pname, const GLuint *params);
-GLAPI void APIENTRY glGetTexParameterIiv (GLenum target, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetTexParameterIuiv (GLenum target, GLenum pname, GLuint *params);
-GLAPI void APIENTRY glClearBufferiv (GLenum buffer, GLint drawbuffer, const GLint *value);
-GLAPI void APIENTRY glClearBufferuiv (GLenum buffer, GLint drawbuffer, const GLuint *value);
-GLAPI void APIENTRY glClearBufferfv (GLenum buffer, GLint drawbuffer, const GLfloat *value);
-GLAPI void APIENTRY glClearBufferfi (GLenum buffer, GLint drawbuffer, GLfloat depth, GLint stencil);
-GLAPI const GLubyte * APIENTRY glGetStringi (GLenum name, GLuint index);
+GLAPI void APIENTRY glColorMaski (GLuint index, GLboolean r, GLboolean g, GLboolean b, GLboolean a) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetBooleani_v (GLenum target, GLuint index, GLboolean *data) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetIntegeri_v (GLenum target, GLuint index, GLint *data) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glEnablei (GLenum target, GLuint index) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDisablei (GLenum target, GLuint index) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLboolean APIENTRY glIsEnabledi (GLenum target, GLuint index) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glBeginTransformFeedback (GLenum primitiveMode) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glEndTransformFeedback (void) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glBindBufferRange (GLenum target, GLuint index, GLuint buffer, GLintptr offset, GLsizeiptr size) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glBindBufferBase (GLenum target, GLuint index, GLuint buffer) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glTransformFeedbackVaryings (GLuint program, GLsizei count, const GLchar* const *varyings, GLenum bufferMode) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetTransformFeedbackVarying (GLuint program, GLuint index, GLsizei bufSize, GLsizei *length, GLsizei *size, GLenum *type, GLchar *name) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glClampColor (GLenum target, GLenum clamp) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glBeginConditionalRender (GLuint id, GLenum mode) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glEndConditionalRender (void) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribIPointer (GLuint index, GLint size, GLenum type, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetVertexAttribIiv (GLuint index, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetVertexAttribIuiv (GLuint index, GLenum pname, GLuint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI1i (GLuint index, GLint x) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI2i (GLuint index, GLint x, GLint y) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI3i (GLuint index, GLint x, GLint y, GLint z) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI4i (GLuint index, GLint x, GLint y, GLint z, GLint w) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI1ui (GLuint index, GLuint x) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI2ui (GLuint index, GLuint x, GLuint y) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI3ui (GLuint index, GLuint x, GLuint y, GLuint z) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI4ui (GLuint index, GLuint x, GLuint y, GLuint z, GLuint w) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI1iv (GLuint index, const GLint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI2iv (GLuint index, const GLint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI3iv (GLuint index, const GLint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI4iv (GLuint index, const GLint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI1uiv (GLuint index, const GLuint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI2uiv (GLuint index, const GLuint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI3uiv (GLuint index, const GLuint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI4uiv (GLuint index, const GLuint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI4bv (GLuint index, const GLbyte *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI4sv (GLuint index, const GLshort *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI4ubv (GLuint index, const GLubyte *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribI4usv (GLuint index, const GLushort *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetUniformuiv (GLuint program, GLint location, GLuint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glBindFragDataLocation (GLuint program, GLuint color, const GLchar *name) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLint APIENTRY glGetFragDataLocation (GLuint program, const GLchar *name) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform1ui (GLint location, GLuint v0) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform2ui (GLint location, GLuint v0, GLuint v1) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform3ui (GLint location, GLuint v0, GLuint v1, GLuint v2) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform4ui (GLint location, GLuint v0, GLuint v1, GLuint v2, GLuint v3) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform1uiv (GLint location, GLsizei count, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform2uiv (GLint location, GLsizei count, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform3uiv (GLint location, GLsizei count, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform4uiv (GLint location, GLsizei count, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glTexParameterIiv (GLenum target, GLenum pname, const GLint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glTexParameterIuiv (GLenum target, GLenum pname, const GLuint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetTexParameterIiv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetTexParameterIuiv (GLenum target, GLenum pname, GLuint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glClearBufferiv (GLenum buffer, GLint drawbuffer, const GLint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glClearBufferuiv (GLenum buffer, GLint drawbuffer, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glClearBufferfv (GLenum buffer, GLint drawbuffer, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glClearBufferfi (GLenum buffer, GLint drawbuffer, GLfloat depth, GLint stencil) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI const GLubyte * APIENTRY glGetStringi (GLenum name, GLuint index) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLCOLORMASKIPROC) (GLuint index, GLboolean r, GLboolean g, GLboolean b, GLboolean a);
 typedef void (APIENTRYP PFNGLGETBOOLEANI_VPROC) (GLenum target, GLuint index, GLboolean *data);
@@ -2192,10 +2193,10 @@
 /* ARB_copy_buffer */
 /* ARB_uniform_buffer_object */
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glDrawArraysInstanced (GLenum mode, GLint first, GLsizei count, GLsizei instancecount);
-GLAPI void APIENTRY glDrawElementsInstanced (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices, GLsizei instancecount);
-GLAPI void APIENTRY glTexBuffer (GLenum target, GLenum internalformat, GLuint buffer);
-GLAPI void APIENTRY glPrimitiveRestartIndex (GLuint index);
+GLAPI void APIENTRY glDrawArraysInstanced (GLenum mode, GLint first, GLsizei count, GLsizei instancecount) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDrawElementsInstanced (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices, GLsizei instancecount) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glTexBuffer (GLenum target, GLenum internalformat, GLuint buffer) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glPrimitiveRestartIndex (GLuint index) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLDRAWARRAYSINSTANCEDPROC) (GLenum mode, GLint first, GLsizei count, GLsizei instancecount);
 typedef void (APIENTRYP PFNGLDRAWELEMENTSINSTANCEDPROC) (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices, GLsizei instancecount);
@@ -2211,9 +2212,9 @@
 /* ARB_sync */
 /* ARB_texture_multisample */
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glGetInteger64i_v (GLenum target, GLuint index, GLint64 *data);
-GLAPI void APIENTRY glGetBufferParameteri64v (GLenum target, GLenum pname, GLint64 *params);
-GLAPI void APIENTRY glFramebufferTexture (GLenum target, GLenum attachment, GLuint texture, GLint level);
+GLAPI void APIENTRY glGetInteger64i_v (GLenum target, GLuint index, GLint64 *data) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetBufferParameteri64v (GLenum target, GLenum pname, GLint64 *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glFramebufferTexture (GLenum target, GLenum attachment, GLuint texture, GLint level) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLGETINTEGER64I_VPROC) (GLenum target, GLuint index, GLint64 *data);
 typedef void (APIENTRYP PFNGLGETBUFFERPARAMETERI64VPROC) (GLenum target, GLenum pname, GLint64 *params);
@@ -2253,11 +2254,11 @@
 /* ARB_transform_feedback2 */
 /* ARB_transform_feedback3 */
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glMinSampleShading (GLfloat value);
-GLAPI void APIENTRY glBlendEquationi (GLuint buf, GLenum mode);
-GLAPI void APIENTRY glBlendEquationSeparatei (GLuint buf, GLenum modeRGB, GLenum modeAlpha);
-GLAPI void APIENTRY glBlendFunci (GLuint buf, GLenum src, GLenum dst);
-GLAPI void APIENTRY glBlendFuncSeparatei (GLuint buf, GLenum srcRGB, GLenum dstRGB, GLenum srcAlpha, GLenum dstAlpha);
+GLAPI void APIENTRY glMinSampleShading (GLfloat value) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glBlendEquationi (GLuint buf, GLenum mode) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glBlendEquationSeparatei (GLuint buf, GLenum modeRGB, GLenum modeAlpha) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glBlendFunci (GLuint buf, GLenum src, GLenum dst) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glBlendFuncSeparatei (GLuint buf, GLenum srcRGB, GLenum dstRGB, GLenum srcAlpha, GLenum dstAlpha) OPENGL_DEPRECATED(10.8, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLMINSAMPLESHADINGPROC) (GLfloat value);
 typedef void (APIENTRYP PFNGLBLENDEQUATIONIPROC) (GLuint buf, GLenum mode);
@@ -2284,26 +2285,26 @@
 #ifndef GL_ARB_framebuffer_object
 #define GL_ARB_framebuffer_object 1
 #ifdef GL3_PROTOTYPES
-GLAPI GLboolean APIENTRY glIsRenderbuffer (GLuint renderbuffer);
-GLAPI void APIENTRY glBindRenderbuffer (GLenum target, GLuint renderbuffer);
-GLAPI void APIENTRY glDeleteRenderbuffers (GLsizei n, const GLuint *renderbuffers);
-GLAPI void APIENTRY glGenRenderbuffers (GLsizei n, GLuint *renderbuffers);
-GLAPI void APIENTRY glRenderbufferStorage (GLenum target, GLenum internalformat, GLsizei width, GLsizei height);
-GLAPI void APIENTRY glGetRenderbufferParameteriv (GLenum target, GLenum pname, GLint *params);
-GLAPI GLboolean APIENTRY glIsFramebuffer (GLuint framebuffer);
-GLAPI void APIENTRY glBindFramebuffer (GLenum target, GLuint framebuffer);
-GLAPI void APIENTRY glDeleteFramebuffers (GLsizei n, const GLuint *framebuffers);
-GLAPI void APIENTRY glGenFramebuffers (GLsizei n, GLuint *framebuffers);
-GLAPI GLenum APIENTRY glCheckFramebufferStatus (GLenum target);
-GLAPI void APIENTRY glFramebufferTexture1D (GLenum target, GLenum attachment, GLenum textarget, GLuint texture, GLint level);
-GLAPI void APIENTRY glFramebufferTexture2D (GLenum target, GLenum attachment, GLenum textarget, GLuint texture, GLint level);
-GLAPI void APIENTRY glFramebufferTexture3D (GLenum target, GLenum attachment, GLenum textarget, GLuint texture, GLint level, GLint zoffset);
-GLAPI void APIENTRY glFramebufferRenderbuffer (GLenum target, GLenum attachment, GLenum renderbuffertarget, GLuint renderbuffer);
-GLAPI void APIENTRY glGetFramebufferAttachmentParameteriv (GLenum target, GLenum attachment, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGenerateMipmap (GLenum target);
-GLAPI void APIENTRY glBlitFramebuffer (GLint srcX0, GLint srcY0, GLint srcX1, GLint srcY1, GLint dstX0, GLint dstY0, GLint dstX1, GLint dstY1, GLbitfield mask, GLenum filter);
-GLAPI void APIENTRY glRenderbufferStorageMultisample (GLenum target, GLsizei samples, GLenum internalformat, GLsizei width, GLsizei height);
-GLAPI void APIENTRY glFramebufferTextureLayer (GLenum target, GLenum attachment, GLuint texture, GLint level, GLint layer);
+GLAPI GLboolean APIENTRY glIsRenderbuffer (GLuint renderbuffer) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glBindRenderbuffer (GLenum target, GLuint renderbuffer) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glDeleteRenderbuffers (GLsizei n, const GLuint *renderbuffers) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glGenRenderbuffers (GLsizei n, GLuint *renderbuffers) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glRenderbufferStorage (GLenum target, GLenum internalformat, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glGetRenderbufferParameteriv (GLenum target, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI GLboolean APIENTRY glIsFramebuffer (GLuint framebuffer) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glBindFramebuffer (GLenum target, GLuint framebuffer) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glDeleteFramebuffers (GLsizei n, const GLuint *framebuffers) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glGenFramebuffers (GLsizei n, GLuint *framebuffers) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI GLenum APIENTRY glCheckFramebufferStatus (GLenum target) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glFramebufferTexture1D (GLenum target, GLenum attachment, GLenum textarget, GLuint texture, GLint level) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glFramebufferTexture2D (GLenum target, GLenum attachment, GLenum textarget, GLuint texture, GLint level) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glFramebufferTexture3D (GLenum target, GLenum attachment, GLenum textarget, GLuint texture, GLint level, GLint zoffset) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glFramebufferRenderbuffer (GLenum target, GLenum attachment, GLenum renderbuffertarget, GLuint renderbuffer) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glGetFramebufferAttachmentParameteriv (GLenum target, GLenum attachment, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glGenerateMipmap (GLenum target) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glBlitFramebuffer (GLint srcX0, GLint srcY0, GLint srcX1, GLint srcY1, GLint dstX0, GLint dstY0, GLint dstX1, GLint dstY1, GLbitfield mask, GLenum filter) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glRenderbufferStorageMultisample (GLenum target, GLsizei samples, GLenum internalformat, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.8, 10.14);
+GLAPI void APIENTRY glFramebufferTextureLayer (GLenum target, GLenum attachment, GLuint texture, GLint level, GLint layer) OPENGL_DEPRECATED(10.8, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef GLboolean (APIENTRYP PFNGLISRENDERBUFFERPROC) (GLuint renderbuffer);
 typedef void (APIENTRYP PFNGLBINDRENDERBUFFERPROC) (GLenum target, GLuint renderbuffer);
@@ -2356,10 +2357,10 @@
 #ifndef GL_ARB_vertex_array_object
 #define GL_ARB_vertex_array_object 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glBindVertexArray (GLuint array);
-GLAPI void APIENTRY glDeleteVertexArrays (GLsizei n, const GLuint *arrays);
-GLAPI void APIENTRY glGenVertexArrays (GLsizei n, GLuint *arrays);
-GLAPI GLboolean APIENTRY glIsVertexArray (GLuint array);
+GLAPI void APIENTRY glBindVertexArray (GLuint array) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glDeleteVertexArrays (GLsizei n, const GLuint *arrays) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGenVertexArrays (GLsizei n, GLuint *arrays) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLboolean APIENTRY glIsVertexArray (GLuint array) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLBINDVERTEXARRAYPROC) (GLuint array);
 typedef void (APIENTRYP PFNGLDELETEVERTEXARRAYSPROC) (GLsizei n, const GLuint *arrays);
@@ -2370,13 +2371,13 @@
 #ifndef GL_ARB_uniform_buffer_object
 #define GL_ARB_uniform_buffer_object 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glGetUniformIndices (GLuint program, GLsizei uniformCount, const GLchar* const *uniformNames, GLuint *uniformIndices);
-GLAPI void APIENTRY glGetActiveUniformsiv (GLuint program, GLsizei uniformCount, const GLuint *uniformIndices, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetActiveUniformName (GLuint program, GLuint uniformIndex, GLsizei bufSize, GLsizei *length, GLchar *uniformName);
-GLAPI GLuint APIENTRY glGetUniformBlockIndex (GLuint program, const GLchar *uniformBlockName);
-GLAPI void APIENTRY glGetActiveUniformBlockiv (GLuint program, GLuint uniformBlockIndex, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetActiveUniformBlockName (GLuint program, GLuint uniformBlockIndex, GLsizei bufSize, GLsizei *length, GLchar *uniformBlockName);
-GLAPI void APIENTRY glUniformBlockBinding (GLuint program, GLuint uniformBlockIndex, GLuint uniformBlockBinding);
+GLAPI void APIENTRY glGetUniformIndices (GLuint program, GLsizei uniformCount, const GLchar* const *uniformNames, GLuint *uniformIndices) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetActiveUniformsiv (GLuint program, GLsizei uniformCount, const GLuint *uniformIndices, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetActiveUniformName (GLuint program, GLuint uniformIndex, GLsizei bufSize, GLsizei *length, GLchar *uniformName) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI GLuint APIENTRY glGetUniformBlockIndex (GLuint program, const GLchar *uniformBlockName) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetActiveUniformBlockiv (GLuint program, GLuint uniformBlockIndex, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glGetActiveUniformBlockName (GLuint program, GLuint uniformBlockIndex, GLsizei bufSize, GLsizei *length, GLchar *uniformBlockName) OPENGL_DEPRECATED(10.5, 10.14);
+GLAPI void APIENTRY glUniformBlockBinding (GLuint program, GLuint uniformBlockIndex, GLuint uniformBlockBinding) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLGETUNIFORMINDICESPROC) (GLuint program, GLsizei uniformCount, const GLchar* const *uniformNames, GLuint *uniformIndices);
 typedef void (APIENTRYP PFNGLGETACTIVEUNIFORMSIVPROC) (GLuint program, GLsizei uniformCount, const GLuint *uniformIndices, GLenum pname, GLint *params);
@@ -2390,7 +2391,7 @@
 #ifndef GL_ARB_copy_buffer
 #define GL_ARB_copy_buffer 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glCopyBufferSubData (GLenum readTarget, GLenum writeTarget, GLintptr readOffset, GLintptr writeOffset, GLsizeiptr size);
+GLAPI void APIENTRY glCopyBufferSubData (GLenum readTarget, GLenum writeTarget, GLintptr readOffset, GLintptr writeOffset, GLsizeiptr size) OPENGL_DEPRECATED(10.5, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLCOPYBUFFERSUBDATAPROC) (GLenum readTarget, GLenum writeTarget, GLintptr readOffset, GLintptr writeOffset, GLsizeiptr size);
 #endif
@@ -2402,10 +2403,10 @@
 #ifndef GL_ARB_draw_elements_base_vertex
 #define GL_ARB_draw_elements_base_vertex 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glDrawElementsBaseVertex (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices, GLint basevertex);
-GLAPI void APIENTRY glDrawRangeElementsBaseVertex (GLenum mode, GLuint start, GLuint end, GLsizei count, GLenum type, const GLvoid *indices, GLint basevertex);
-GLAPI void APIENTRY glDrawElementsInstancedBaseVertex (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices, GLsizei instancecount, GLint basevertex);
-GLAPI void APIENTRY glMultiDrawElementsBaseVertex (GLenum mode, const GLsizei *count, GLenum type, const GLvoid* const *indices, GLsizei drawcount, const GLint *basevertex);
+GLAPI void APIENTRY glDrawElementsBaseVertex (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices, GLint basevertex) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDrawRangeElementsBaseVertex (GLenum mode, GLuint start, GLuint end, GLsizei count, GLenum type, const GLvoid *indices, GLint basevertex) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDrawElementsInstancedBaseVertex (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices, GLsizei instancecount, GLint basevertex) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glMultiDrawElementsBaseVertex (GLenum mode, const GLsizei *count, GLenum type, const GLvoid* const *indices, GLsizei drawcount, const GLint *basevertex) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLDRAWELEMENTSBASEVERTEXPROC) (GLenum mode, GLsizei count, GLenum type, const GLvoid *indices, GLint basevertex);
 typedef void (APIENTRYP PFNGLDRAWRANGEELEMENTSBASEVERTEXPROC) (GLenum mode, GLuint start, GLuint end, GLsizei count, GLenum type, const GLvoid *indices, GLint basevertex);
@@ -2420,7 +2421,7 @@
 #ifndef GL_ARB_provoking_vertex
 #define GL_ARB_provoking_vertex 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glProvokingVertex (GLenum mode);
+GLAPI void APIENTRY glProvokingVertex (GLenum mode) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLPROVOKINGVERTEXPROC) (GLenum mode);
 #endif
@@ -2432,13 +2433,13 @@
 #ifndef GL_ARB_sync
 #define GL_ARB_sync 1
 #ifdef GL3_PROTOTYPES
-GLAPI GLsync APIENTRY glFenceSync (GLenum condition, GLbitfield flags);
-GLAPI GLboolean APIENTRY glIsSync (GLsync sync);
-GLAPI void APIENTRY glDeleteSync (GLsync sync);
-GLAPI GLenum APIENTRY glClientWaitSync (GLsync sync, GLbitfield flags, GLuint64 timeout);
-GLAPI void APIENTRY glWaitSync (GLsync sync, GLbitfield flags, GLuint64 timeout);
-GLAPI void APIENTRY glGetInteger64v (GLenum pname, GLint64 *params);
-GLAPI void APIENTRY glGetSynciv (GLsync sync, GLenum pname, GLsizei bufSize, GLsizei *length, GLint *values);
+GLAPI GLsync APIENTRY glFenceSync (GLenum condition, GLbitfield flags) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLboolean APIENTRY glIsSync (GLsync sync) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDeleteSync (GLsync sync) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLenum APIENTRY glClientWaitSync (GLsync sync, GLbitfield flags, GLuint64 timeout) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glWaitSync (GLsync sync, GLbitfield flags, GLuint64 timeout) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetInteger64v (GLenum pname, GLint64 *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetSynciv (GLsync sync, GLenum pname, GLsizei bufSize, GLsizei *length, GLint *values) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef GLsync (APIENTRYP PFNGLFENCESYNCPROC) (GLenum condition, GLbitfield flags);
 typedef GLboolean (APIENTRYP PFNGLISSYNCPROC) (GLsync sync);
@@ -2452,10 +2453,10 @@
 #ifndef GL_ARB_texture_multisample
 #define GL_ARB_texture_multisample 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glTexImage2DMultisample (GLenum target, GLsizei samples, GLint internalformat, GLsizei width, GLsizei height, GLboolean fixedsamplelocations);
-GLAPI void APIENTRY glTexImage3DMultisample (GLenum target, GLsizei samples, GLint internalformat, GLsizei width, GLsizei height, GLsizei depth, GLboolean fixedsamplelocations);
-GLAPI void APIENTRY glGetMultisamplefv (GLenum pname, GLuint index, GLfloat *val);
-GLAPI void APIENTRY glSampleMaski (GLuint index, GLbitfield mask);
+GLAPI void APIENTRY glTexImage2DMultisample (GLenum target, GLsizei samples, GLint internalformat, GLsizei width, GLsizei height, GLboolean fixedsamplelocations) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glTexImage3DMultisample (GLenum target, GLsizei samples, GLint internalformat, GLsizei width, GLsizei height, GLsizei depth, GLboolean fixedsamplelocations) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetMultisamplefv (GLenum pname, GLuint index, GLfloat *val) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glSampleMaski (GLuint index, GLbitfield mask) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLTEXIMAGE2DMULTISAMPLEPROC) (GLenum target, GLsizei samples, GLint internalformat, GLsizei width, GLsizei height, GLboolean fixedsamplelocations);
 typedef void (APIENTRYP PFNGLTEXIMAGE3DMULTISAMPLEPROC) (GLenum target, GLsizei samples, GLint internalformat, GLsizei width, GLsizei height, GLsizei depth, GLboolean fixedsamplelocations);
@@ -2474,8 +2475,8 @@
 #ifndef GL_ARB_blend_func_extended
 #define GL_ARB_blend_func_extended 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glBindFragDataLocationIndexed (GLuint program, GLuint colorNumber, GLuint index, const GLchar *name);
-GLAPI GLint APIENTRY glGetFragDataIndex (GLuint program, const GLchar *name);
+GLAPI void APIENTRY glBindFragDataLocationIndexed (GLuint program, GLuint colorNumber, GLuint index, const GLchar *name) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLint APIENTRY glGetFragDataIndex (GLuint program, const GLchar *name) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLBINDFRAGDATALOCATIONINDEXEDPROC) (GLuint program, GLuint colorNumber, GLuint index, const GLchar *name);
 typedef GLint (APIENTRYP PFNGLGETFRAGDATAINDEXPROC) (GLuint program, const GLchar *name);
@@ -2492,20 +2493,20 @@
 #ifndef GL_ARB_sampler_objects
 #define GL_ARB_sampler_objects 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glGenSamplers (GLsizei count, GLuint *samplers);
-GLAPI void APIENTRY glDeleteSamplers (GLsizei count, const GLuint *samplers);
-GLAPI GLboolean APIENTRY glIsSampler (GLuint sampler);
-GLAPI void APIENTRY glBindSampler (GLuint unit, GLuint sampler);
-GLAPI void APIENTRY glSamplerParameteri (GLuint sampler, GLenum pname, GLint param);
-GLAPI void APIENTRY glSamplerParameteriv (GLuint sampler, GLenum pname, const GLint *param);
-GLAPI void APIENTRY glSamplerParameterf (GLuint sampler, GLenum pname, GLfloat param);
-GLAPI void APIENTRY glSamplerParameterfv (GLuint sampler, GLenum pname, const GLfloat *param);
-GLAPI void APIENTRY glSamplerParameterIiv (GLuint sampler, GLenum pname, const GLint *param);
-GLAPI void APIENTRY glSamplerParameterIuiv (GLuint sampler, GLenum pname, const GLuint *param);
-GLAPI void APIENTRY glGetSamplerParameteriv (GLuint sampler, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetSamplerParameterIiv (GLuint sampler, GLenum pname, GLint *params);
-GLAPI void APIENTRY glGetSamplerParameterfv (GLuint sampler, GLenum pname, GLfloat *params);
-GLAPI void APIENTRY glGetSamplerParameterIuiv (GLuint sampler, GLenum pname, GLuint *params);
+GLAPI void APIENTRY glGenSamplers (GLsizei count, GLuint *samplers) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDeleteSamplers (GLsizei count, const GLuint *samplers) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLboolean APIENTRY glIsSampler (GLuint sampler) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glBindSampler (GLuint unit, GLuint sampler) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glSamplerParameteri (GLuint sampler, GLenum pname, GLint param) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glSamplerParameteriv (GLuint sampler, GLenum pname, const GLint *param) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glSamplerParameterf (GLuint sampler, GLenum pname, GLfloat param) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glSamplerParameterfv (GLuint sampler, GLenum pname, const GLfloat *param) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glSamplerParameterIiv (GLuint sampler, GLenum pname, const GLint *param) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glSamplerParameterIuiv (GLuint sampler, GLenum pname, const GLuint *param) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetSamplerParameteriv (GLuint sampler, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetSamplerParameterIiv (GLuint sampler, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetSamplerParameterfv (GLuint sampler, GLenum pname, GLfloat *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetSamplerParameterIuiv (GLuint sampler, GLenum pname, GLuint *params) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLGENSAMPLERSPROC) (GLsizei count, GLuint *samplers);
 typedef void (APIENTRYP PFNGLDELETESAMPLERSPROC) (GLsizei count, const GLuint *samplers);
@@ -2538,9 +2539,9 @@
 #ifndef GL_ARB_timer_query
 #define GL_ARB_timer_query 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glQueryCounter (GLuint id, GLenum target);
-GLAPI void APIENTRY glGetQueryObjecti64v (GLuint id, GLenum pname, GLint64 *params);
-GLAPI void APIENTRY glGetQueryObjectui64v (GLuint id, GLenum pname, GLuint64 *params);
+GLAPI void APIENTRY glQueryCounter (GLuint id, GLenum target) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetQueryObjecti64v (GLuint id, GLenum pname, GLint64 *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetQueryObjectui64v (GLuint id, GLenum pname, GLuint64 *params) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLQUERYCOUNTERPROC) (GLuint id, GLenum target);
 typedef void (APIENTRYP PFNGLGETQUERYOBJECTI64VPROC) (GLuint id, GLenum pname, GLint64 *params);
@@ -2550,14 +2551,14 @@
 #ifndef GL_ARB_vertex_type_2_10_10_10_rev
 #define GL_ARB_vertex_type_2_10_10_10_rev 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glVertexAttribP1ui (GLuint index, GLenum type, GLboolean normalized, GLuint value);
-GLAPI void APIENTRY glVertexAttribP1uiv (GLuint index, GLenum type, GLboolean normalized, const GLuint *value);
-GLAPI void APIENTRY glVertexAttribP2ui (GLuint index, GLenum type, GLboolean normalized, GLuint value);
-GLAPI void APIENTRY glVertexAttribP2uiv (GLuint index, GLenum type, GLboolean normalized, const GLuint *value);
-GLAPI void APIENTRY glVertexAttribP3ui (GLuint index, GLenum type, GLboolean normalized, GLuint value);
-GLAPI void APIENTRY glVertexAttribP3uiv (GLuint index, GLenum type, GLboolean normalized, const GLuint *value);
-GLAPI void APIENTRY glVertexAttribP4ui (GLuint index, GLenum type, GLboolean normalized, GLuint value);
-GLAPI void APIENTRY glVertexAttribP4uiv (GLuint index, GLenum type, GLboolean normalized, const GLuint *value);
+GLAPI void APIENTRY glVertexAttribP1ui (GLuint index, GLenum type, GLboolean normalized, GLuint value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribP1uiv (GLuint index, GLenum type, GLboolean normalized, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribP2ui (GLuint index, GLenum type, GLboolean normalized, GLuint value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribP2uiv (GLuint index, GLenum type, GLboolean normalized, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribP3ui (GLuint index, GLenum type, GLboolean normalized, GLuint value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribP3uiv (GLuint index, GLenum type, GLboolean normalized, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribP4ui (GLuint index, GLenum type, GLboolean normalized, GLuint value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribP4uiv (GLuint index, GLenum type, GLboolean normalized, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLVERTEXATTRIBP1UIPROC) (GLuint index, GLenum type, GLboolean normalized, GLuint value);
 typedef void (APIENTRYP PFNGLVERTEXATTRIBP1UIVPROC) (GLuint index, GLenum type, GLboolean normalized, const GLuint *value);
@@ -2572,8 +2573,8 @@
 #ifndef GL_ARB_draw_indirect
 #define GL_ARB_draw_indirect 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glDrawArraysIndirect (GLenum mode, const GLvoid *indirect);
-GLAPI void APIENTRY glDrawElementsIndirect (GLenum mode, GLenum type, const GLvoid *indirect);
+GLAPI void APIENTRY glDrawArraysIndirect (GLenum mode, const GLvoid *indirect) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDrawElementsIndirect (GLenum mode, GLenum type, const GLvoid *indirect) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLDRAWARRAYSINDIRECTPROC) (GLenum mode, const GLvoid *indirect);
 typedef void (APIENTRYP PFNGLDRAWELEMENTSINDIRECTPROC) (GLenum mode, GLenum type, const GLvoid *indirect);
@@ -2586,24 +2587,24 @@
 #ifndef GL_ARB_gpu_shader_fp64
 #define GL_ARB_gpu_shader_fp64 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glUniform1d (GLint location, GLdouble x);
-GLAPI void APIENTRY glUniform2d (GLint location, GLdouble x, GLdouble y);
-GLAPI void APIENTRY glUniform3d (GLint location, GLdouble x, GLdouble y, GLdouble z);
-GLAPI void APIENTRY glUniform4d (GLint location, GLdouble x, GLdouble y, GLdouble z, GLdouble w);
-GLAPI void APIENTRY glUniform1dv (GLint location, GLsizei count, const GLdouble *value);
-GLAPI void APIENTRY glUniform2dv (GLint location, GLsizei count, const GLdouble *value);
-GLAPI void APIENTRY glUniform3dv (GLint location, GLsizei count, const GLdouble *value);
-GLAPI void APIENTRY glUniform4dv (GLint location, GLsizei count, const GLdouble *value);
-GLAPI void APIENTRY glUniformMatrix2dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glUniformMatrix3dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glUniformMatrix4dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glUniformMatrix2x3dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glUniformMatrix2x4dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glUniformMatrix3x2dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glUniformMatrix3x4dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glUniformMatrix4x2dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glUniformMatrix4x3dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glGetUniformdv (GLuint program, GLint location, GLdouble *params);
+GLAPI void APIENTRY glUniform1d (GLint location, GLdouble x) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform2d (GLint location, GLdouble x, GLdouble y) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform3d (GLint location, GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform4d (GLint location, GLdouble x, GLdouble y, GLdouble z, GLdouble w) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform1dv (GLint location, GLsizei count, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform2dv (GLint location, GLsizei count, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform3dv (GLint location, GLsizei count, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniform4dv (GLint location, GLsizei count, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformMatrix2dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformMatrix3dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformMatrix4dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformMatrix2x3dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformMatrix2x4dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformMatrix3x2dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformMatrix3x4dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformMatrix4x2dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformMatrix4x3dv (GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetUniformdv (GLuint program, GLint location, GLdouble *params) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLUNIFORM1DPROC) (GLint location, GLdouble x);
 typedef void (APIENTRYP PFNGLUNIFORM2DPROC) (GLint location, GLdouble x, GLdouble y);
@@ -2628,14 +2629,14 @@
 #ifndef GL_ARB_shader_subroutine
 #define GL_ARB_shader_subroutine 1
 #ifdef GL3_PROTOTYPES
-GLAPI GLint APIENTRY glGetSubroutineUniformLocation (GLuint program, GLenum shadertype, const GLchar *name);
-GLAPI GLuint APIENTRY glGetSubroutineIndex (GLuint program, GLenum shadertype, const GLchar *name);
-GLAPI void APIENTRY glGetActiveSubroutineUniformiv (GLuint program, GLenum shadertype, GLuint index, GLenum pname, GLint *values);
-GLAPI void APIENTRY glGetActiveSubroutineUniformName (GLuint program, GLenum shadertype, GLuint index, GLsizei bufsize, GLsizei *length, GLchar *name);
-GLAPI void APIENTRY glGetActiveSubroutineName (GLuint program, GLenum shadertype, GLuint index, GLsizei bufsize, GLsizei *length, GLchar *name);
-GLAPI void APIENTRY glUniformSubroutinesuiv (GLenum shadertype, GLsizei count, const GLuint *indices);
-GLAPI void APIENTRY glGetUniformSubroutineuiv (GLenum shadertype, GLint location, GLuint *params);
-GLAPI void APIENTRY glGetProgramStageiv (GLuint program, GLenum shadertype, GLenum pname, GLint *values);
+GLAPI GLint APIENTRY glGetSubroutineUniformLocation (GLuint program, GLenum shadertype, const GLchar *name) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLuint APIENTRY glGetSubroutineIndex (GLuint program, GLenum shadertype, const GLchar *name) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetActiveSubroutineUniformiv (GLuint program, GLenum shadertype, GLuint index, GLenum pname, GLint *values) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetActiveSubroutineUniformName (GLuint program, GLenum shadertype, GLuint index, GLsizei bufsize, GLsizei *length, GLchar *name) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetActiveSubroutineName (GLuint program, GLenum shadertype, GLuint index, GLsizei bufsize, GLsizei *length, GLchar *name) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glUniformSubroutinesuiv (GLenum shadertype, GLsizei count, const GLuint *indices) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetUniformSubroutineuiv (GLenum shadertype, GLint location, GLuint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetProgramStageiv (GLuint program, GLenum shadertype, GLenum pname, GLint *values) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef GLint (APIENTRYP PFNGLGETSUBROUTINEUNIFORMLOCATIONPROC) (GLuint program, GLenum shadertype, const GLchar *name);
 typedef GLuint (APIENTRYP PFNGLGETSUBROUTINEINDEXPROC) (GLuint program, GLenum shadertype, const GLchar *name);
@@ -2650,8 +2651,8 @@
 #ifndef GL_ARB_tessellation_shader
 #define GL_ARB_tessellation_shader 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glPatchParameteri (GLenum pname, GLint value);
-GLAPI void APIENTRY glPatchParameterfv (GLenum pname, const GLfloat *values);
+GLAPI void APIENTRY glPatchParameteri (GLenum pname, GLint value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glPatchParameterfv (GLenum pname, const GLfloat *values) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLPATCHPARAMETERIPROC) (GLenum pname, GLint value);
 typedef void (APIENTRYP PFNGLPATCHPARAMETERFVPROC) (GLenum pname, const GLfloat *values);
@@ -2664,13 +2665,13 @@
 #ifndef GL_ARB_transform_feedback2
 #define GL_ARB_transform_feedback2 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glBindTransformFeedback (GLenum target, GLuint id);
-GLAPI void APIENTRY glDeleteTransformFeedbacks (GLsizei n, const GLuint *ids);
-GLAPI void APIENTRY glGenTransformFeedbacks (GLsizei n, GLuint *ids);
-GLAPI GLboolean APIENTRY glIsTransformFeedback (GLuint id);
-GLAPI void APIENTRY glPauseTransformFeedback (void);
-GLAPI void APIENTRY glResumeTransformFeedback (void);
-GLAPI void APIENTRY glDrawTransformFeedback (GLenum mode, GLuint id);
+GLAPI void APIENTRY glBindTransformFeedback (GLenum target, GLuint id) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDeleteTransformFeedbacks (GLsizei n, const GLuint *ids) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGenTransformFeedbacks (GLsizei n, GLuint *ids) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLboolean APIENTRY glIsTransformFeedback (GLuint id) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glPauseTransformFeedback (void) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glResumeTransformFeedback (void) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDrawTransformFeedback (GLenum mode, GLuint id) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLBINDTRANSFORMFEEDBACKPROC) (GLenum target, GLuint id);
 typedef void (APIENTRYP PFNGLDELETETRANSFORMFEEDBACKSPROC) (GLsizei n, const GLuint *ids);
@@ -2684,10 +2685,10 @@
 #ifndef GL_ARB_transform_feedback3
 #define GL_ARB_transform_feedback3 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glDrawTransformFeedbackStream (GLenum mode, GLuint id, GLuint stream);
-GLAPI void APIENTRY glBeginQueryIndexed (GLenum target, GLuint index, GLuint id);
-GLAPI void APIENTRY glEndQueryIndexed (GLenum target, GLuint index);
-GLAPI void APIENTRY glGetQueryIndexediv (GLenum target, GLuint index, GLenum pname, GLint *params);
+GLAPI void APIENTRY glDrawTransformFeedbackStream (GLenum mode, GLuint id, GLuint stream) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glBeginQueryIndexed (GLenum target, GLuint index, GLuint id) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glEndQueryIndexed (GLenum target, GLuint index) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetQueryIndexediv (GLenum target, GLuint index, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLDRAWTRANSFORMFEEDBACKSTREAMPROC) (GLenum mode, GLuint id, GLuint stream);
 typedef void (APIENTRYP PFNGLBEGINQUERYINDEXEDPROC) (GLenum target, GLuint index, GLuint id);
@@ -2698,11 +2699,11 @@
 #ifndef GL_ARB_ES2_compatibility
 #define GL_ARB_ES2_compatibility 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glReleaseShaderCompiler (void);
-GLAPI void APIENTRY glShaderBinary (GLsizei count, const GLuint *shaders, GLenum binaryformat, const GLvoid *binary, GLsizei length);
-GLAPI void APIENTRY glGetShaderPrecisionFormat (GLenum shadertype, GLenum precisiontype, GLint *range, GLint *precision);
-GLAPI void APIENTRY glDepthRangef (GLclampf n, GLclampf f);
-GLAPI void APIENTRY glClearDepthf (GLclampf d);
+GLAPI void APIENTRY glReleaseShaderCompiler (void) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glShaderBinary (GLsizei count, const GLuint *shaders, GLenum binaryformat, const GLvoid *binary, GLsizei length) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetShaderPrecisionFormat (GLenum shadertype, GLenum precisiontype, GLint *range, GLint *precision) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDepthRangef (GLclampf n, GLclampf f) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glClearDepthf (GLclampf d) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLRELEASESHADERCOMPILERPROC) (void);
 typedef void (APIENTRYP PFNGLSHADERBINARYPROC) (GLsizei count, const GLuint *shaders, GLenum binaryformat, const GLvoid *binary, GLsizei length);
@@ -2714,9 +2715,9 @@
 #ifndef GL_ARB_get_program_binary
 #define GL_ARB_get_program_binary 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glGetProgramBinary (GLuint program, GLsizei bufSize, GLsizei *length, GLenum *binaryFormat, GLvoid *binary);
-GLAPI void APIENTRY glProgramBinary (GLuint program, GLenum binaryFormat, const GLvoid *binary, GLsizei length);
-GLAPI void APIENTRY glProgramParameteri (GLuint program, GLenum pname, GLint value);
+GLAPI void APIENTRY glGetProgramBinary (GLuint program, GLsizei bufSize, GLsizei *length, GLenum *binaryFormat, GLvoid *binary) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramBinary (GLuint program, GLenum binaryFormat, const GLvoid *binary, GLsizei length) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramParameteri (GLuint program, GLenum pname, GLint value) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLGETPROGRAMBINARYPROC) (GLuint program, GLsizei bufSize, GLsizei *length, GLenum *binaryFormat, GLvoid *binary);
 typedef void (APIENTRYP PFNGLPROGRAMBINARYPROC) (GLuint program, GLenum binaryFormat, const GLvoid *binary, GLsizei length);
@@ -2726,66 +2727,66 @@
 #ifndef GL_ARB_separate_shader_objects
 #define GL_ARB_separate_shader_objects 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glUseProgramStages (GLuint pipeline, GLbitfield stages, GLuint program);
-GLAPI void APIENTRY glActiveShaderProgram (GLuint pipeline, GLuint program);
-GLAPI GLuint APIENTRY glCreateShaderProgramv (GLenum type, GLsizei count, const GLchar* const *strings);
-GLAPI void APIENTRY glBindProgramPipeline (GLuint pipeline);
-GLAPI void APIENTRY glDeleteProgramPipelines (GLsizei n, const GLuint *pipelines);
-GLAPI void APIENTRY glGenProgramPipelines (GLsizei n, GLuint *pipelines);
-GLAPI GLboolean APIENTRY glIsProgramPipeline (GLuint pipeline);
-GLAPI void APIENTRY glGetProgramPipelineiv (GLuint pipeline, GLenum pname, GLint *params);
-GLAPI void APIENTRY glProgramUniform1i (GLuint program, GLint location, GLint v0);
-GLAPI void APIENTRY glProgramUniform1iv (GLuint program, GLint location, GLsizei count, const GLint *value);
-GLAPI void APIENTRY glProgramUniform1f (GLuint program, GLint location, GLfloat v0);
-GLAPI void APIENTRY glProgramUniform1fv (GLuint program, GLint location, GLsizei count, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniform1d (GLuint program, GLint location, GLdouble v0);
-GLAPI void APIENTRY glProgramUniform1dv (GLuint program, GLint location, GLsizei count, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniform1ui (GLuint program, GLint location, GLuint v0);
-GLAPI void APIENTRY glProgramUniform1uiv (GLuint program, GLint location, GLsizei count, const GLuint *value);
-GLAPI void APIENTRY glProgramUniform2i (GLuint program, GLint location, GLint v0, GLint v1);
-GLAPI void APIENTRY glProgramUniform2iv (GLuint program, GLint location, GLsizei count, const GLint *value);
-GLAPI void APIENTRY glProgramUniform2f (GLuint program, GLint location, GLfloat v0, GLfloat v1);
-GLAPI void APIENTRY glProgramUniform2fv (GLuint program, GLint location, GLsizei count, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniform2d (GLuint program, GLint location, GLdouble v0, GLdouble v1);
-GLAPI void APIENTRY glProgramUniform2dv (GLuint program, GLint location, GLsizei count, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniform2ui (GLuint program, GLint location, GLuint v0, GLuint v1);
-GLAPI void APIENTRY glProgramUniform2uiv (GLuint program, GLint location, GLsizei count, const GLuint *value);
-GLAPI void APIENTRY glProgramUniform3i (GLuint program, GLint location, GLint v0, GLint v1, GLint v2);
-GLAPI void APIENTRY glProgramUniform3iv (GLuint program, GLint location, GLsizei count, const GLint *value);
-GLAPI void APIENTRY glProgramUniform3f (GLuint program, GLint location, GLfloat v0, GLfloat v1, GLfloat v2);
-GLAPI void APIENTRY glProgramUniform3fv (GLuint program, GLint location, GLsizei count, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniform3d (GLuint program, GLint location, GLdouble v0, GLdouble v1, GLdouble v2);
-GLAPI void APIENTRY glProgramUniform3dv (GLuint program, GLint location, GLsizei count, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniform3ui (GLuint program, GLint location, GLuint v0, GLuint v1, GLuint v2);
-GLAPI void APIENTRY glProgramUniform3uiv (GLuint program, GLint location, GLsizei count, const GLuint *value);
-GLAPI void APIENTRY glProgramUniform4i (GLuint program, GLint location, GLint v0, GLint v1, GLint v2, GLint v3);
-GLAPI void APIENTRY glProgramUniform4iv (GLuint program, GLint location, GLsizei count, const GLint *value);
-GLAPI void APIENTRY glProgramUniform4f (GLuint program, GLint location, GLfloat v0, GLfloat v1, GLfloat v2, GLfloat v3);
-GLAPI void APIENTRY glProgramUniform4fv (GLuint program, GLint location, GLsizei count, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniform4d (GLuint program, GLint location, GLdouble v0, GLdouble v1, GLdouble v2, GLdouble v3);
-GLAPI void APIENTRY glProgramUniform4dv (GLuint program, GLint location, GLsizei count, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniform4ui (GLuint program, GLint location, GLuint v0, GLuint v1, GLuint v2, GLuint v3);
-GLAPI void APIENTRY glProgramUniform4uiv (GLuint program, GLint location, GLsizei count, const GLuint *value);
-GLAPI void APIENTRY glProgramUniformMatrix2fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniformMatrix3fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniformMatrix4fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniformMatrix2dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniformMatrix3dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniformMatrix4dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniformMatrix2x3fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniformMatrix3x2fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniformMatrix2x4fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniformMatrix4x2fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniformMatrix3x4fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniformMatrix4x3fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value);
-GLAPI void APIENTRY glProgramUniformMatrix2x3dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniformMatrix3x2dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniformMatrix2x4dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniformMatrix4x2dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniformMatrix3x4dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glProgramUniformMatrix4x3dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value);
-GLAPI void APIENTRY glValidateProgramPipeline (GLuint pipeline);
-GLAPI void APIENTRY glGetProgramPipelineInfoLog (GLuint pipeline, GLsizei bufSize, GLsizei *length, GLchar *infoLog);
+GLAPI void APIENTRY glUseProgramStages (GLuint pipeline, GLbitfield stages, GLuint program) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glActiveShaderProgram (GLuint pipeline, GLuint program) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLuint APIENTRY glCreateShaderProgramv (GLenum type, GLsizei count, const GLchar* const *strings) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glBindProgramPipeline (GLuint pipeline) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDeleteProgramPipelines (GLsizei n, const GLuint *pipelines) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGenProgramPipelines (GLsizei n, GLuint *pipelines) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI GLboolean APIENTRY glIsProgramPipeline (GLuint pipeline) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetProgramPipelineiv (GLuint pipeline, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform1i (GLuint program, GLint location, GLint v0) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform1iv (GLuint program, GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform1f (GLuint program, GLint location, GLfloat v0) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform1fv (GLuint program, GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform1d (GLuint program, GLint location, GLdouble v0) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform1dv (GLuint program, GLint location, GLsizei count, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform1ui (GLuint program, GLint location, GLuint v0) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform1uiv (GLuint program, GLint location, GLsizei count, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform2i (GLuint program, GLint location, GLint v0, GLint v1) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform2iv (GLuint program, GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform2f (GLuint program, GLint location, GLfloat v0, GLfloat v1) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform2fv (GLuint program, GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform2d (GLuint program, GLint location, GLdouble v0, GLdouble v1) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform2dv (GLuint program, GLint location, GLsizei count, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform2ui (GLuint program, GLint location, GLuint v0, GLuint v1) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform2uiv (GLuint program, GLint location, GLsizei count, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform3i (GLuint program, GLint location, GLint v0, GLint v1, GLint v2) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform3iv (GLuint program, GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform3f (GLuint program, GLint location, GLfloat v0, GLfloat v1, GLfloat v2) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform3fv (GLuint program, GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform3d (GLuint program, GLint location, GLdouble v0, GLdouble v1, GLdouble v2) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform3dv (GLuint program, GLint location, GLsizei count, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform3ui (GLuint program, GLint location, GLuint v0, GLuint v1, GLuint v2) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform3uiv (GLuint program, GLint location, GLsizei count, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform4i (GLuint program, GLint location, GLint v0, GLint v1, GLint v2, GLint v3) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform4iv (GLuint program, GLint location, GLsizei count, const GLint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform4f (GLuint program, GLint location, GLfloat v0, GLfloat v1, GLfloat v2, GLfloat v3) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform4fv (GLuint program, GLint location, GLsizei count, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform4d (GLuint program, GLint location, GLdouble v0, GLdouble v1, GLdouble v2, GLdouble v3) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform4dv (GLuint program, GLint location, GLsizei count, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform4ui (GLuint program, GLint location, GLuint v0, GLuint v1, GLuint v2, GLuint v3) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniform4uiv (GLuint program, GLint location, GLsizei count, const GLuint *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix2fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix3fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix4fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix2dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix3dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix4dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix2x3fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix3x2fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix2x4fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix4x2fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix3x4fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix4x3fv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLfloat *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix2x3dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix3x2dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix2x4dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix4x2dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix3x4dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glProgramUniformMatrix4x3dv (GLuint program, GLint location, GLsizei count, GLboolean transpose, const GLdouble *value) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glValidateProgramPipeline (GLuint pipeline) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetProgramPipelineInfoLog (GLuint pipeline, GLsizei bufSize, GLsizei *length, GLchar *infoLog) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLUSEPROGRAMSTAGESPROC) (GLuint pipeline, GLbitfield stages, GLuint program);
 typedef void (APIENTRYP PFNGLACTIVESHADERPROGRAMPROC) (GLuint pipeline, GLuint program);
@@ -2856,16 +2857,16 @@
 #ifndef GL_ARB_vertex_attrib_64bit
 #define GL_ARB_vertex_attrib_64bit 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glVertexAttribL1d (GLuint index, GLdouble x);
-GLAPI void APIENTRY glVertexAttribL2d (GLuint index, GLdouble x, GLdouble y);
-GLAPI void APIENTRY glVertexAttribL3d (GLuint index, GLdouble x, GLdouble y, GLdouble z);
-GLAPI void APIENTRY glVertexAttribL4d (GLuint index, GLdouble x, GLdouble y, GLdouble z, GLdouble w);
-GLAPI void APIENTRY glVertexAttribL1dv (GLuint index, const GLdouble *v);
-GLAPI void APIENTRY glVertexAttribL2dv (GLuint index, const GLdouble *v);
-GLAPI void APIENTRY glVertexAttribL3dv (GLuint index, const GLdouble *v);
-GLAPI void APIENTRY glVertexAttribL4dv (GLuint index, const GLdouble *v);
-GLAPI void APIENTRY glVertexAttribLPointer (GLuint index, GLint size, GLenum type, GLsizei stride, const GLvoid *pointer);
-GLAPI void APIENTRY glGetVertexAttribLdv (GLuint index, GLenum pname, GLdouble *params);
+GLAPI void APIENTRY glVertexAttribL1d (GLuint index, GLdouble x) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribL2d (GLuint index, GLdouble x, GLdouble y) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribL3d (GLuint index, GLdouble x, GLdouble y, GLdouble z) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribL4d (GLuint index, GLdouble x, GLdouble y, GLdouble z, GLdouble w) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribL1dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribL2dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribL3dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribL4dv (GLuint index, const GLdouble *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glVertexAttribLPointer (GLuint index, GLint size, GLenum type, GLsizei stride, const GLvoid *pointer) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetVertexAttribLdv (GLuint index, GLenum pname, GLdouble *params) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLVERTEXATTRIBL1DPROC) (GLuint index, GLdouble x);
 typedef void (APIENTRYP PFNGLVERTEXATTRIBL2DPROC) (GLuint index, GLdouble x, GLdouble y);
@@ -2882,16 +2883,16 @@
 #ifndef GL_ARB_viewport_array
 #define GL_ARB_viewport_array 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glViewportArrayv (GLuint first, GLsizei count, const GLfloat *v);
-GLAPI void APIENTRY glViewportIndexedf (GLuint index, GLfloat x, GLfloat y, GLfloat w, GLfloat h);
-GLAPI void APIENTRY glViewportIndexedfv (GLuint index, const GLfloat *v);
-GLAPI void APIENTRY glScissorArrayv (GLuint first, GLsizei count, const GLint *v);
-GLAPI void APIENTRY glScissorIndexed (GLuint index, GLint left, GLint bottom, GLsizei width, GLsizei height);
-GLAPI void APIENTRY glScissorIndexedv (GLuint index, const GLint *v);
-GLAPI void APIENTRY glDepthRangeArrayv (GLuint first, GLsizei count, const GLclampd *v);
-GLAPI void APIENTRY glDepthRangeIndexed (GLuint index, GLclampd n, GLclampd f);
-GLAPI void APIENTRY glGetFloati_v (GLenum target, GLuint index, GLfloat *data);
-GLAPI void APIENTRY glGetDoublei_v (GLenum target, GLuint index, GLdouble *data);
+GLAPI void APIENTRY glViewportArrayv (GLuint first, GLsizei count, const GLfloat *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glViewportIndexedf (GLuint index, GLfloat x, GLfloat y, GLfloat w, GLfloat h) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glViewportIndexedfv (GLuint index, const GLfloat *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glScissorArrayv (GLuint first, GLsizei count, const GLint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glScissorIndexed (GLuint index, GLint left, GLint bottom, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glScissorIndexedv (GLuint index, const GLint *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDepthRangeArrayv (GLuint first, GLsizei count, const GLclampd *v) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glDepthRangeIndexed (GLuint index, GLclampd n, GLclampd f) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetFloati_v (GLenum target, GLuint index, GLfloat *data) OPENGL_DEPRECATED(10.7, 10.14);
+GLAPI void APIENTRY glGetDoublei_v (GLenum target, GLuint index, GLdouble *data) OPENGL_DEPRECATED(10.7, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLVIEWPORTARRAYVPROC) (GLuint first, GLsizei count, const GLfloat *v);
 typedef void (APIENTRYP PFNGLVIEWPORTINDEXEDFPROC) (GLuint index, GLfloat x, GLfloat y, GLfloat w, GLfloat h);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl3ext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl3ext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl3ext.h	2018-02-25 22:20:26.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gl3ext.h	2018-05-15 13:11:29.000000000 -0700
@@ -170,10 +170,10 @@
 #ifndef GL_ARB_draw_buffers_blend
 #define GL_ARB_draw_buffers_blend 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glBlendEquationiARB (GLuint buf, GLenum mode);
-GLAPI void APIENTRY glBlendEquationSeparateiARB (GLuint buf, GLenum modeRGB, GLenum modeAlpha);
-GLAPI void APIENTRY glBlendFunciARB (GLuint buf, GLenum src, GLenum dst);
-GLAPI void APIENTRY glBlendFuncSeparateiARB (GLuint buf, GLenum srcRGB, GLenum dstRGB, GLenum srcAlpha, GLenum dstAlpha);
+GLAPI void APIENTRY glBlendEquationiARB (GLuint buf, GLenum mode) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glBlendEquationSeparateiARB (GLuint buf, GLenum modeRGB, GLenum modeAlpha) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glBlendFunciARB (GLuint buf, GLenum src, GLenum dst) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glBlendFuncSeparateiARB (GLuint buf, GLenum srcRGB, GLenum dstRGB, GLenum srcAlpha, GLenum dstAlpha) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLBLENDEQUATIONIARBPROC) (GLuint buf, GLenum mode);
 typedef void (APIENTRYP PFNGLBLENDEQUATIONSEPARATEIARBPROC) (GLuint buf, GLenum modeRGB, GLenum modeAlpha);
@@ -184,7 +184,7 @@
 #ifndef GL_ARB_instanced_arrays
 #define GL_ARB_instanced_arrays 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glVertexAttribDivisorARB (GLuint index, GLuint divisor);
+GLAPI void APIENTRY glVertexAttribDivisorARB (GLuint index, GLuint divisor) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLVERTEXATTRIBDIVISORARBPROC) (GLuint index, GLuint divisor);
 #endif
@@ -192,7 +192,7 @@
 #ifndef GL_ARB_internalformat_query
 #define GL_ARB_internalformat_query 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glGetInternalformativ (GLenum target, GLenum internalformat, GLenum pname, GLsizei bufSize, GLint *params);
+GLAPI void APIENTRY glGetInternalformativ (GLenum target, GLenum internalformat, GLenum pname, GLsizei bufSize, GLint *params) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLGETINTERNALFORMATIVPROC) (GLenum target, GLenum internalformat, GLenum pname, GLsizei bufSize, GLint *params);
 #endif
@@ -200,7 +200,7 @@
 #ifndef GL_ARB_sample_shading
 #define GL_ARB_sample_shading 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glMinSampleShadingARB (GLclampf value);
+GLAPI void APIENTRY glMinSampleShadingARB (GLclampf value) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLMINSAMPLESHADINGARBPROC) (GLclampf value);
 #endif
@@ -208,12 +208,12 @@
 #ifndef GL_ARB_shading_language_include
 #define GL_ARB_shading_language_include 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glNamedStringARB (GLenum type, GLint namelen, const GLchar *name, GLint stringlen, const GLchar *string);
-GLAPI void APIENTRY glDeleteNamedStringARB (GLint namelen, const GLchar *name);
-GLAPI void APIENTRY glCompileShaderIncludeARB (GLuint shader, GLsizei count, const GLchar* const *path, const GLint *length);
-GLAPI GLboolean APIENTRY glIsNamedStringARB (GLint namelen, const GLchar *name);
-GLAPI void APIENTRY glGetNamedStringARB (GLint namelen, const GLchar *name, GLsizei bufSize, GLint *stringlen, GLchar *string);
-GLAPI void APIENTRY glGetNamedStringivARB (GLint namelen, const GLchar *name, GLenum pname, GLint *params);
+GLAPI void APIENTRY glNamedStringARB (GLenum type, GLint namelen, const GLchar *name, GLint stringlen, const GLchar *string) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glDeleteNamedStringARB (GLint namelen, const GLchar *name) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glCompileShaderIncludeARB (GLuint shader, GLsizei count, const GLchar* const *path, const GLint *length) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI GLboolean APIENTRY glIsNamedStringARB (GLint namelen, const GLchar *name) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glGetNamedStringARB (GLint namelen, const GLchar *name, GLsizei bufSize, GLint *stringlen, GLchar *string) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glGetNamedStringivARB (GLint namelen, const GLchar *name, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLNAMEDSTRINGARBPROC) (GLenum type, GLint namelen, const GLchar *name, GLint stringlen, const GLchar *string);
 typedef void (APIENTRYP PFNGLDELETENAMEDSTRINGARBPROC) (GLint namelen, const GLchar *name);
@@ -234,9 +234,9 @@
 #ifndef GL_ARB_texture_storage
 #define GL_ARB_texture_storage 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glTexStorage1D (GLenum target, GLsizei levels, GLenum internalformat, GLsizei width);
-GLAPI void APIENTRY glTexStorage2D (GLenum target, GLsizei levels, GLenum internalformat, GLsizei width, GLsizei height);
-GLAPI void APIENTRY glTexStorage3D (GLenum target, GLsizei levels, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth);
+GLAPI void APIENTRY glTexStorage1D (GLenum target, GLsizei levels, GLenum internalformat, GLsizei width) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glTexStorage2D (GLenum target, GLsizei levels, GLenum internalformat, GLsizei width, GLsizei height) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glTexStorage3D (GLenum target, GLsizei levels, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLTEXSTORAGE1DPROC) (GLenum target, GLsizei levels, GLenum internalformat, GLsizei width);
 typedef void (APIENTRYP PFNGLTEXSTORAGE2DPROC) (GLenum target, GLsizei levels, GLenum internalformat, GLsizei width, GLsizei height);
@@ -246,8 +246,8 @@
 #ifndef GL_EXT_debug_label
 #define GL_EXT_debug_label 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glLabelObjectEXT (GLenum type, GLuint object, GLsizei length, const GLchar *label);
-GLAPI void APIENTRY glGetObjectLabelEXT (GLenum type, GLuint object, GLsizei bufSize, GLsizei *length, GLchar *label);
+GLAPI void APIENTRY glLabelObjectEXT (GLenum type, GLuint object, GLsizei length, const GLchar *label) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glGetObjectLabelEXT (GLenum type, GLuint object, GLsizei bufSize, GLsizei *length, GLchar *label) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLLABELOBJECTEXTPROC) (GLenum type, GLuint object, GLsizei length, const GLchar *label);
 typedef void (APIENTRYP PFNGLGETOBJECTLABELEXTPROC) (GLenum type, GLuint object, GLsizei bufSize, GLsizei *length, GLchar *label);
@@ -256,9 +256,9 @@
 #ifndef GL_EXT_debug_marker
 #define GL_EXT_debug_marker 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glInsertEventMarkerEXT (GLsizei length, const char *marker);
-GLAPI void APIENTRY glPushGroupMarkerEXT (GLsizei length, const char *marker);
-GLAPI void APIENTRY glPopGroupMarkerEXT (void);
+GLAPI void APIENTRY glInsertEventMarkerEXT (GLsizei length, const char *marker) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glPushGroupMarkerEXT (GLsizei length, const char *marker) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glPopGroupMarkerEXT (void) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLINSERTEVENTMARKEREXTPROC) (GLsizei length, const char *marker);
 typedef void (APIENTRYP PFNGLPUSHGROUPMARKEREXTPROC) (GLsizei length, const char *marker);
@@ -268,7 +268,7 @@
 #ifndef GL_EXT_depth_bounds_test
 #define GL_EXT_depth_bounds_test 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glDepthBoundsEXT (GLclampd zmin, GLclampd zmax);
+GLAPI void APIENTRY glDepthBoundsEXT (GLclampd zmin, GLclampd zmax) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLDEPTHBOUNDSEXTPROC) (GLclampd zmin, GLclampd zmax);
 #endif
@@ -304,9 +304,9 @@
 #ifndef GL_APPLE_flush_render
 #define GL_APPLE_flush_render 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glFlushRenderAPPLE (void);
-GLAPI void APIENTRY glFinishRenderAPPLE (void);
-GLAPI void APIENTRY glSwapAPPLE (void);
+GLAPI void APIENTRY glFlushRenderAPPLE (void) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glFinishRenderAPPLE (void) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glSwapAPPLE (void) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLFLUSHRENDERAPPLEPROC) (void);
 typedef void (APIENTRYP PFNGLFINISHRENDERAPPLEPROC) (void);
@@ -316,9 +316,9 @@
 #ifndef GL_APPLE_object_purgeable
 #define GL_APPLE_object_purgeable 1
 #ifdef GL3_PROTOTYPES
-GLAPI GLenum APIENTRY glObjectPurgeableAPPLE (GLenum objectType, GLuint name, GLenum option);
-GLAPI GLenum APIENTRY glObjectUnpurgeableAPPLE (GLenum objectType, GLuint name, GLenum option);
-GLAPI void APIENTRY glGetObjectParameterivAPPLE (GLenum objectType, GLuint name, GLenum pname, GLint *params);
+GLAPI GLenum APIENTRY glObjectPurgeableAPPLE (GLenum objectType, GLuint name, GLenum option) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI GLenum APIENTRY glObjectUnpurgeableAPPLE (GLenum objectType, GLuint name, GLenum option) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glGetObjectParameterivAPPLE (GLenum objectType, GLuint name, GLenum pname, GLint *params) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef GLenum (APIENTRYP PFNGLOBJECTPURGEABLEAPPLEPROC) (GLenum objectType, GLuint name, GLenum option);
 typedef GLenum (APIENTRYP PFNGLOBJECTUNPURGEABLEAPPLEPROC) (GLenum objectType, GLuint name, GLenum option);
@@ -336,8 +336,8 @@
 #ifndef GL_APPLE_texture_range
 #define GL_APPLE_texture_range 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glTextureRangeAPPLE (GLenum target, GLsizei length, const GLvoid *pointer);
-GLAPI void APIENTRY glGetTexParameterPointervAPPLE (GLenum target, GLenum pname, GLvoid **params);
+GLAPI void APIENTRY glTextureRangeAPPLE (GLenum target, GLsizei length, const GLvoid *pointer) OPENGL_DEPRECATED(10.6, 10.14);
+GLAPI void APIENTRY glGetTexParameterPointervAPPLE (GLenum target, GLenum pname, GLvoid **params) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLTEXTURERANGEAPPLEPROC) (GLenum target, GLsizei length, const GLvoid *pointer);
 typedef void (APIENTRYP PFNGLGETTEXPARAMETERPOINTERVAPPLEPROC) (GLenum target, GLenum pname, GLvoid **params);
@@ -350,7 +350,7 @@
 #ifndef GL_NV_texture_barrier
 #define GL_NV_texture_barrier 1
 #ifdef GL3_PROTOTYPES
-GLAPI void APIENTRY glTextureBarrierNV (void);
+GLAPI void APIENTRY glTextureBarrierNV (void) OPENGL_DEPRECATED(10.6, 10.14);
 #endif /* GL3_PROTOTYPES */
 typedef void (APIENTRYP PFNGLTEXTUREBARRIERNVPROC) (void);
 #endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/glu.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/glu.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/glu.h	2018-02-25 22:20:24.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/glu.h	2018-05-15 13:11:29.000000000 -0700
@@ -220,80 +220,80 @@
 class GLUquadric;
 class GLUtesselator;
 
-typedef class GLUnurbs GLUnurbsObj OPENGL_DEPRECATED(10_0, 10_9);
-typedef class GLUquadric GLUquadricObj OPENGL_DEPRECATED(10_0, 10_9);
-typedef class GLUtesselator GLUtesselatorObj OPENGL_DEPRECATED(10_0, 10_9);
-typedef class GLUtesselator GLUtriangulatorObj OPENGL_DEPRECATED(10_0, 10_9);
+typedef class GLUnurbs GLUnurbsObj OPENGL_DEPRECATED(10.0, 10.9);
+typedef class GLUquadric GLUquadricObj OPENGL_DEPRECATED(10.0, 10.9);
+typedef class GLUtesselator GLUtesselatorObj OPENGL_DEPRECATED(10.0, 10.9);
+typedef class GLUtesselator GLUtriangulatorObj OPENGL_DEPRECATED(10.0, 10.9);
 #else
-typedef struct GLUnurbs GLUnurbs OPENGL_DEPRECATED(10_0, 10_9);
-typedef struct GLUquadric GLUquadric OPENGL_DEPRECATED(10_0, 10_9);
-typedef struct GLUtesselator GLUtesselator OPENGL_DEPRECATED(10_0, 10_9);
-
-typedef struct GLUnurbs GLUnurbsObj OPENGL_DEPRECATED(10_0, 10_9);
-typedef struct GLUquadric GLUquadricObj OPENGL_DEPRECATED(10_0, 10_9);
-typedef struct GLUtesselator GLUtesselatorObj OPENGL_DEPRECATED(10_0, 10_9);
-typedef struct GLUtesselator GLUtriangulatorObj OPENGL_DEPRECATED(10_0, 10_9);
+typedef struct GLUnurbs GLUnurbs OPENGL_DEPRECATED(10.0, 10.9);
+typedef struct GLUquadric GLUquadric OPENGL_DEPRECATED(10.0, 10.9);
+typedef struct GLUtesselator GLUtesselator OPENGL_DEPRECATED(10.0, 10.9);
+
+typedef struct GLUnurbs GLUnurbsObj OPENGL_DEPRECATED(10.0, 10.9);
+typedef struct GLUquadric GLUquadricObj OPENGL_DEPRECATED(10.0, 10.9);
+typedef struct GLUtesselator GLUtesselatorObj OPENGL_DEPRECATED(10.0, 10.9);
+typedef struct GLUtesselator GLUtriangulatorObj OPENGL_DEPRECATED(10.0, 10.9);
 #endif
 
 #define GLU_TESS_MAX_COORD 1.0e150
 
-extern void gluBeginCurve (GLUnurbs* nurb) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluBeginPolygon (GLUtesselator* tess) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluBeginSurface (GLUnurbs* nurb) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluBeginTrim (GLUnurbs* nurb) OPENGL_DEPRECATED(10_0, 10_9);
+extern void gluBeginCurve (GLUnurbs* nurb) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluBeginPolygon (GLUtesselator* tess) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluBeginSurface (GLUnurbs* nurb) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluBeginTrim (GLUnurbs* nurb) OPENGL_DEPRECATED(10.0, 10.9);
 extern GLint gluBuild1DMipmapLevels (GLenum target, GLint internalFormat, GLsizei width, GLenum format, GLenum type, GLint level, GLint base, GLint max, const void *data) OPENGL_DEPRECATED_MSG(10_2, 10_9, "Use glGenerateMipmap");
 extern GLint gluBuild1DMipmaps (GLenum target, GLint internalFormat, GLsizei width, GLenum format, GLenum type, const void *data) OPENGL_DEPRECATED_MSG(10_0, 10_9, "Use glGenerateMipmap");
 extern GLint gluBuild2DMipmapLevels (GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLenum format, GLenum type, GLint level, GLint base, GLint max, const void *data) OPENGL_DEPRECATED_MSG(10_2, 10_9, "Use glGenerateMipmap");
 extern GLint gluBuild2DMipmaps (GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLenum format, GLenum type, const void *data) OPENGL_DEPRECATED_MSG(10_0, 10_9, "Use glGenerateMipmap");
 extern GLint gluBuild3DMipmapLevels (GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, GLint level, GLint base, GLint max, const void *data) OPENGL_DEPRECATED_MSG(10_2, 10_9, "Use glGenerateMipmap");
 extern GLint gluBuild3DMipmaps (GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, const void *data) OPENGL_DEPRECATED_MSG(10_2, 10_9, "Use glGenerateMipmap");
-extern GLboolean gluCheckExtension (const GLubyte *extName, const GLubyte *extString) OPENGL_DEPRECATED(10_2, 10_9);
-extern void gluCylinder (GLUquadric* quad, GLdouble base, GLdouble top, GLdouble height, GLint slices, GLint stacks) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluDeleteNurbsRenderer (GLUnurbs* nurb) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluDeleteQuadric (GLUquadric* quad) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluDeleteTess (GLUtesselator* tess) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluDisk (GLUquadric* quad, GLdouble inner, GLdouble outer, GLint slices, GLint loops) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluEndCurve (GLUnurbs* nurb) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluEndPolygon (GLUtesselator* tess) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluEndSurface (GLUnurbs* nurb) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluEndTrim (GLUnurbs* nurb) OPENGL_DEPRECATED(10_0, 10_9);
-extern const GLubyte * gluErrorString (GLenum error) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluGetNurbsProperty (GLUnurbs* nurb, GLenum property, GLfloat* data) OPENGL_DEPRECATED(10_0, 10_9);
-extern const GLubyte * gluGetString (GLenum name) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluGetTessProperty (GLUtesselator* tess, GLenum which, GLdouble* data) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluLoadSamplingMatrices (GLUnurbs* nurb, const GLfloat *model, const GLfloat *perspective, const GLint *view) OPENGL_DEPRECATED(10_0, 10_9);
+extern GLboolean gluCheckExtension (const GLubyte *extName, const GLubyte *extString) OPENGL_DEPRECATED(10.2, 10.9);
+extern void gluCylinder (GLUquadric* quad, GLdouble base, GLdouble top, GLdouble height, GLint slices, GLint stacks) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluDeleteNurbsRenderer (GLUnurbs* nurb) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluDeleteQuadric (GLUquadric* quad) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluDeleteTess (GLUtesselator* tess) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluDisk (GLUquadric* quad, GLdouble inner, GLdouble outer, GLint slices, GLint loops) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluEndCurve (GLUnurbs* nurb) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluEndPolygon (GLUtesselator* tess) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluEndSurface (GLUnurbs* nurb) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluEndTrim (GLUnurbs* nurb) OPENGL_DEPRECATED(10.0, 10.9);
+extern const GLubyte * gluErrorString (GLenum error) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluGetNurbsProperty (GLUnurbs* nurb, GLenum property, GLfloat* data) OPENGL_DEPRECATED(10.0, 10.9);
+extern const GLubyte * gluGetString (GLenum name) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluGetTessProperty (GLUtesselator* tess, GLenum which, GLdouble* data) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluLoadSamplingMatrices (GLUnurbs* nurb, const GLfloat *model, const GLfloat *perspective, const GLint *view) OPENGL_DEPRECATED(10.0, 10.9);
 extern void gluLookAt (GLdouble eyeX, GLdouble eyeY, GLdouble eyeZ, GLdouble centerX, GLdouble centerY, GLdouble centerZ, GLdouble upX, GLdouble upY, GLdouble upZ) OPENGL_DEPRECATED_MSG(10_0, 10_9, "Use GLKMatrix4MakeLookAt");
-extern GLUnurbs* gluNewNurbsRenderer (void) OPENGL_DEPRECATED(10_0, 10_9);
-extern GLUquadric* gluNewQuadric (void) OPENGL_DEPRECATED(10_0, 10_9);
-extern GLUtesselator* gluNewTess (void) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluNextContour (GLUtesselator* tess, GLenum type) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluNurbsCallback (GLUnurbs* nurb, GLenum which, GLvoid (*CallBackFunc)()) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluNurbsCallbackData (GLUnurbs* nurb, GLvoid* userData) OPENGL_DEPRECATED(10_2, 10_9);
-extern void gluNurbsCallbackDataEXT (GLUnurbs* nurb, GLvoid* userData) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluNurbsCurve (GLUnurbs* nurb, GLint knotCount, GLfloat *knots, GLint stride, GLfloat *control, GLint order, GLenum type) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluNurbsProperty (GLUnurbs* nurb, GLenum property, GLfloat value) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluNurbsSurface (GLUnurbs* nurb, GLint sKnotCount, GLfloat* sKnots, GLint tKnotCount, GLfloat* tKnots, GLint sStride, GLint tStride, GLfloat* control, GLint sOrder, GLint tOrder, GLenum type) OPENGL_DEPRECATED(10_0, 10_9);
+extern GLUnurbs* gluNewNurbsRenderer (void) OPENGL_DEPRECATED(10.0, 10.9);
+extern GLUquadric* gluNewQuadric (void) OPENGL_DEPRECATED(10.0, 10.9);
+extern GLUtesselator* gluNewTess (void) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluNextContour (GLUtesselator* tess, GLenum type) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluNurbsCallback (GLUnurbs* nurb, GLenum which, GLvoid (*CallBackFunc)()) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluNurbsCallbackData (GLUnurbs* nurb, GLvoid* userData) OPENGL_DEPRECATED(10.2, 10.9);
+extern void gluNurbsCallbackDataEXT (GLUnurbs* nurb, GLvoid* userData) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluNurbsCurve (GLUnurbs* nurb, GLint knotCount, GLfloat *knots, GLint stride, GLfloat *control, GLint order, GLenum type) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluNurbsProperty (GLUnurbs* nurb, GLenum property, GLfloat value) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluNurbsSurface (GLUnurbs* nurb, GLint sKnotCount, GLfloat* sKnots, GLint tKnotCount, GLfloat* tKnots, GLint sStride, GLint tStride, GLfloat* control, GLint sOrder, GLint tOrder, GLenum type) OPENGL_DEPRECATED(10.0, 10.9);
 extern void gluOrtho2D (GLdouble left, GLdouble right, GLdouble bottom, GLdouble top) OPENGL_DEPRECATED_MSG(10_0, 10_9, "Use GLKMatrix4MakeOrtho");
-extern void gluPartialDisk (GLUquadric* quad, GLdouble inner, GLdouble outer, GLint slices, GLint loops, GLdouble start, GLdouble sweep) OPENGL_DEPRECATED(10_0, 10_9);
+extern void gluPartialDisk (GLUquadric* quad, GLdouble inner, GLdouble outer, GLint slices, GLint loops, GLdouble start, GLdouble sweep) OPENGL_DEPRECATED(10.0, 10.9);
 extern void gluPerspective (GLdouble fovy, GLdouble aspect, GLdouble zNear, GLdouble zFar) OPENGL_DEPRECATED_MSG(10_0, 10_9, "Use GLKMatrix4MakePerspective");
-extern void gluPickMatrix (GLdouble x, GLdouble y, GLdouble delX, GLdouble delY, GLint *viewport) OPENGL_DEPRECATED(10_0, 10_9);
+extern void gluPickMatrix (GLdouble x, GLdouble y, GLdouble delX, GLdouble delY, GLint *viewport) OPENGL_DEPRECATED(10.0, 10.9);
 extern GLint gluProject (GLdouble objX, GLdouble objY, GLdouble objZ, const GLdouble *model, const GLdouble *proj, const GLint *view, GLdouble* winX, GLdouble* winY, GLdouble* winZ) OPENGL_DEPRECATED_MSG(10_0, 10_9, "Use GLKMathProject");
-extern void gluPwlCurve (GLUnurbs* nurb, GLint count, GLfloat* data, GLint stride, GLenum type) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluQuadricCallback (GLUquadric* quad, GLenum which, GLvoid (*CallBackFunc)()) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluQuadricDrawStyle (GLUquadric* quad, GLenum draw) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluQuadricNormals (GLUquadric* quad, GLenum normal) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluQuadricOrientation (GLUquadric* quad, GLenum orientation) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluQuadricTexture (GLUquadric* quad, GLboolean texture) OPENGL_DEPRECATED(10_0, 10_9);
-extern GLint gluScaleImage (GLenum format, GLsizei wIn, GLsizei hIn, GLenum typeIn, const void *dataIn, GLsizei wOut, GLsizei hOut, GLenum typeOut, GLvoid* dataOut) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluSphere (GLUquadric* quad, GLdouble radius, GLint slices, GLint stacks) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluTessBeginContour (GLUtesselator* tess) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluTessBeginPolygon (GLUtesselator* tess, GLvoid* data) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluTessCallback (GLUtesselator* tess, GLenum which, GLvoid (*CallBackFunc)()) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluTessEndContour (GLUtesselator* tess) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluTessEndPolygon (GLUtesselator* tess) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluTessNormal (GLUtesselator* tess, GLdouble valueX, GLdouble valueY, GLdouble valueZ) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluTessProperty (GLUtesselator* tess, GLenum which, GLdouble data) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluTessVertex (GLUtesselator* tess, GLdouble *location, GLvoid* data) OPENGL_DEPRECATED(10_0, 10_9);
+extern void gluPwlCurve (GLUnurbs* nurb, GLint count, GLfloat* data, GLint stride, GLenum type) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluQuadricCallback (GLUquadric* quad, GLenum which, GLvoid (*CallBackFunc)()) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluQuadricDrawStyle (GLUquadric* quad, GLenum draw) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluQuadricNormals (GLUquadric* quad, GLenum normal) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluQuadricOrientation (GLUquadric* quad, GLenum orientation) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluQuadricTexture (GLUquadric* quad, GLboolean texture) OPENGL_DEPRECATED(10.0, 10.9);
+extern GLint gluScaleImage (GLenum format, GLsizei wIn, GLsizei hIn, GLenum typeIn, const void *dataIn, GLsizei wOut, GLsizei hOut, GLenum typeOut, GLvoid* dataOut) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluSphere (GLUquadric* quad, GLdouble radius, GLint slices, GLint stacks) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluTessBeginContour (GLUtesselator* tess) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluTessBeginPolygon (GLUtesselator* tess, GLvoid* data) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluTessCallback (GLUtesselator* tess, GLenum which, GLvoid (*CallBackFunc)()) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluTessEndContour (GLUtesselator* tess) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluTessEndPolygon (GLUtesselator* tess) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluTessNormal (GLUtesselator* tess, GLdouble valueX, GLdouble valueY, GLdouble valueZ) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluTessProperty (GLUtesselator* tess, GLenum which, GLdouble data) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluTessVertex (GLUtesselator* tess, GLdouble *location, GLvoid* data) OPENGL_DEPRECATED(10.0, 10.9);
 extern GLint gluUnProject (GLdouble winX, GLdouble winY, GLdouble winZ, const GLdouble *model, const GLdouble *proj, const GLint *view, GLdouble* objX, GLdouble* objY, GLdouble* objZ) OPENGL_DEPRECATED_MSG(10_0, 10_9, "Use GLKMathUnproject");
 extern GLint gluUnProject4 (GLdouble winX, GLdouble winY, GLdouble winZ, GLdouble clipW, const GLdouble *model, const GLdouble *proj, const GLint *view, GLdouble nearPlane, GLdouble farPlane, GLdouble* objX, GLdouble* objY, GLdouble* objZ, GLdouble* objW) OPENGL_DEPRECATED_MSG(10_2, 10_9, "Use GLKMathUnproject");
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gluContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gluContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gluContext.h	2018-02-25 22:20:24.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gluContext.h	2018-05-15 13:11:29.000000000 -0700
@@ -16,33 +16,33 @@
 ** GLU Context routines
 */
 extern GLint gluBuild1DMipmapsCTX(      struct _CGLContextObject *ctx,
-	GLenum target, GLint internalFormat, GLsizei width, GLenum format, GLenum type, const void *data) OPENGL_DEPRECATED(10_0, 10_9);
+	GLenum target, GLint internalFormat, GLsizei width, GLenum format, GLenum type, const void *data) OPENGL_DEPRECATED(10.0, 10.9);
 extern GLint gluBuild2DMipmapsCTX(      struct _CGLContextObject *ctx,
-	GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLenum format, GLenum type, const void *data) OPENGL_DEPRECATED(10_0, 10_9);
+	GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLenum format, GLenum type, const void *data) OPENGL_DEPRECATED(10.0, 10.9);
 extern GLint gluBuild3DMipmapsCTX(      struct _CGLContextObject *ctx,
-	GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, const void *data) OPENGL_DEPRECATED(10_2, 10_9);
+	GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, const void *data) OPENGL_DEPRECATED(10.2, 10.9);
 extern GLint gluBuild1DMipmapLevelsCTX (      struct _CGLContextObject *ctx,
-        GLenum target, GLint internalFormat, GLsizei width, GLenum format, GLenum type, GLint level, GLint base, GLint max, const void *data) OPENGL_DEPRECATED(10_2, 10_9);
+        GLenum target, GLint internalFormat, GLsizei width, GLenum format, GLenum type, GLint level, GLint base, GLint max, const void *data) OPENGL_DEPRECATED(10.2, 10.9);
 extern GLint gluBuild2DMipmapLevelsCTX (      struct _CGLContextObject *ctx,
-        GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLenum format, GLenum type, GLint level, GLint base, GLint max, const void *data) OPENGL_DEPRECATED(10_2, 10_9);
+        GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLenum format, GLenum type, GLint level, GLint base, GLint max, const void *data) OPENGL_DEPRECATED(10.2, 10.9);
 extern GLint gluBuild3DMipmapLevelsCTX (      struct _CGLContextObject *ctx,
-        GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, GLint level, GLint base, GLint max, const void *data) OPENGL_DEPRECATED(10_2, 10_9);
+        GLenum target, GLint internalFormat, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, GLint level, GLint base, GLint max, const void *data) OPENGL_DEPRECATED(10.2, 10.9);
 
 extern void gluLookAtCTX(               struct _CGLContextObject *ctx, GLdouble eyeX, GLdouble eyeY, GLdouble eyeZ,
-	GLdouble centerX, GLdouble centerY, GLdouble centerZ, GLdouble upX, GLdouble upY, GLdouble upZ) OPENGL_DEPRECATED(10_0, 10_9);
-extern GLUnurbs* gluNewNurbsRendererCTX(struct _CGLContextObject *ctx) OPENGL_DEPRECATED(10_0, 10_9);
-extern GLUquadric* gluNewQuadricCTX(    struct _CGLContextObject *ctx) OPENGL_DEPRECATED(10_0, 10_9);
-extern GLUtesselator* gluNewTessCTX(    struct _CGLContextObject *ctx) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluOrtho2DCTX(              struct _CGLContextObject *ctx, GLdouble left, GLdouble right, GLdouble bottom, GLdouble top) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluPerspectiveCTX(          struct _CGLContextObject *ctx, GLdouble fovy, GLdouble aspect, GLdouble zNear, GLdouble zFar) OPENGL_DEPRECATED(10_0, 10_9);
-extern void gluPickMatrixCTX(           struct _CGLContextObject *ctx, GLdouble x, GLdouble y, GLdouble delX, GLdouble delY, GLint *viewport) OPENGL_DEPRECATED(10_0, 10_9);
+	GLdouble centerX, GLdouble centerY, GLdouble centerZ, GLdouble upX, GLdouble upY, GLdouble upZ) OPENGL_DEPRECATED(10.0, 10.9);
+extern GLUnurbs* gluNewNurbsRendererCTX(struct _CGLContextObject *ctx) OPENGL_DEPRECATED(10.0, 10.9);
+extern GLUquadric* gluNewQuadricCTX(    struct _CGLContextObject *ctx) OPENGL_DEPRECATED(10.0, 10.9);
+extern GLUtesselator* gluNewTessCTX(    struct _CGLContextObject *ctx) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluOrtho2DCTX(              struct _CGLContextObject *ctx, GLdouble left, GLdouble right, GLdouble bottom, GLdouble top) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluPerspectiveCTX(          struct _CGLContextObject *ctx, GLdouble fovy, GLdouble aspect, GLdouble zNear, GLdouble zFar) OPENGL_DEPRECATED(10.0, 10.9);
+extern void gluPickMatrixCTX(           struct _CGLContextObject *ctx, GLdouble x, GLdouble y, GLdouble delX, GLdouble delY, GLint *viewport) OPENGL_DEPRECATED(10.0, 10.9);
 extern GLint gluScaleImageCTX(          struct _CGLContextObject *ctx, GLenum format, GLsizei wIn, GLsizei hIn, GLenum typeIn, const void *dataIn,
-	GLsizei wOut, GLsizei hOut, GLenum typeOut, void* dataOut) OPENGL_DEPRECATED(10_0, 10_9);      
+	GLsizei wOut, GLsizei hOut, GLenum typeOut, void* dataOut) OPENGL_DEPRECATED(10.0, 10.9);      
 
-extern void gluCylinderCTX(             struct _CGLContextObject *ctx, GLUquadric *qobj, GLdouble baseRadiusd, GLdouble topRadiusd, GLdouble heightd, GLint slices, GLint stacks) OPENGL_DEPRECATED(10_9, 10_9);
-extern void gluDiskCTX(                 struct _CGLContextObject *ctx, GLUquadric *qobj, GLdouble innerRadiusd, GLdouble outerRadiusd, GLint slices, GLint loops) OPENGL_DEPRECATED(10_9, 10_9);
-extern void gluPartialDiskCTX(          struct _CGLContextObject *ctx, GLUquadric *qobj, GLdouble innerRadiusd, GLdouble outerRadiusd, GLint slices, GLint loops, GLdouble startAngled, GLdouble sweepAngled) OPENGL_DEPRECATED(10_9, 10_9);
-extern void gluSphereCTX(               struct _CGLContextObject *ctx, GLUquadric *qobj, GLdouble radiusd, GLint slices, GLint stacks) OPENGL_DEPRECATED(10_9, 10_9);
+extern void gluCylinderCTX(             struct _CGLContextObject *ctx, GLUquadric *qobj, GLdouble baseRadiusd, GLdouble topRadiusd, GLdouble heightd, GLint slices, GLint stacks) OPENGL_DEPRECATED(10.9, 10.9);
+extern void gluDiskCTX(                 struct _CGLContextObject *ctx, GLUquadric *qobj, GLdouble innerRadiusd, GLdouble outerRadiusd, GLint slices, GLint loops) OPENGL_DEPRECATED(10.9, 10.9);
+extern void gluPartialDiskCTX(          struct _CGLContextObject *ctx, GLUquadric *qobj, GLdouble innerRadiusd, GLdouble outerRadiusd, GLint slices, GLint loops, GLdouble startAngled, GLdouble sweepAngled) OPENGL_DEPRECATED(10.9, 10.9);
+extern void gluSphereCTX(               struct _CGLContextObject *ctx, GLUquadric *qobj, GLdouble radiusd, GLint slices, GLint stacks) OPENGL_DEPRECATED(10.9, 10.9);
 
 #ifdef __cplusplus
 }

```
