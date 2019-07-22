#OpenGL.framework

``` diff
diff -ruN /tmp/28951-8561/OpenGL.framework/Headers/gliDispatch.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gliDispatch.h
--- /tmp/28951-8561/OpenGL.framework/Headers/gliDispatch.h	2019-07-22 14:16:41.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gliDispatch.h	2019-06-23 23:49:22.000000000 -0500
@@ -1098,6 +1098,8 @@
 	/* GL_NV_texture_barrier */
 	void (*texture_barrier_NV) (GLIContext ctx);
 
+    /* "GL_APPLE_multi_draw_indirect" */
+    void (*multi_draw_elements_indirect_APPLE) (GLIContext ctx, GLenum mode, GLenum type, const GLvoid *indirect, GLsizei drawcount, GLsizei stride);
 } GLIFunctionDispatch;
 
 

```