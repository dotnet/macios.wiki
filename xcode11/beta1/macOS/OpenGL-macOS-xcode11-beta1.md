#OpenGL.framework

``` diff
diff -ruN /tmp/59329-18111/OpenGL.framework/Headers/gliDispatch.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gliDispatch.h
--- /tmp/59329-18111/OpenGL.framework/Headers/gliDispatch.h	2019-06-05 16:02:01.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework/Headers/gliDispatch.h	2019-05-18 18:37:32.000000000 -0700
@@ -1098,6 +1098,8 @@
 	/* GL_NV_texture_barrier */
 	void (*texture_barrier_NV) (GLIContext ctx);
 
+    /* "GL_APPLE_multi_draw_indirect" */
+    void (*multi_draw_elements_indirect_APPLE) (GLIContext ctx, GLenum mode, GLenum type, const GLvoid *indirect, GLsizei drawcount, GLsizei stride);
 } GLIFunctionDispatch;
 
 

```