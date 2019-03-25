#AppKit.framework
##Chris

``` diff
diff -ruN /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h
--- /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2019-02-28 02:10:39.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2019-03-13 00:51:21.000000000 -0400
@@ -213,7 +213,7 @@
 @property (readonly, strong) NSOpenGLPixelFormat *pixelFormat NS_AVAILABLE_MAC(10_10);
 
 /* Drawable management */
-@property (nullable, weak) NSView *view;
+@property (nullable, weak) NSView *view NS_DEPRECATED_MAC(10_0, 10_14);
 - (void)setView:(nullable NSView *)view NS_DEPRECATED_MAC(10_0, 10_14, "Use NSOpenGLView to provide OpenGL content in a Cocoa app.");
 - (void)setFullScreen NS_DEPRECATED_MAC(10_0, 10_7, "Use a fullscreen NSOpenGLView instead");
 
@@ -250,7 +250,7 @@
 
 @end
 
-@interface NSOpenGLContext (NSOpenGLPixelBufer)
+@interface NSOpenGLContext (NSOpenGLPixelBuffer)
 /*
  ** NOTE: PBuffers have been Deprecated as of 10.7.  Use GL_EXT_framebuffer_object instead.
  **
diff -ruN /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h
--- /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h	2019-02-28 02:10:39.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h	2019-03-13 00:51:21.000000000 -0400
@@ -29,12 +29,15 @@
 @property (nullable, strong) NSOpenGLContext *openGLContext;
 - (void)clearGLContext;
 
-- (void)update;		// moved or resized
-- (void)reshape;	// scrolled, moved or resized
+- (void)update NS_REQUIRES_SUPER;		// moved or resized
+- (void)reshape NS_REQUIRES_SUPER;	// scrolled, moved or resized
 
 @property (nullable, strong) NSOpenGLPixelFormat *pixelFormat;
 
-- (void)prepareOpenGL;
+- (void)prepareOpenGL NS_REQUIRES_SUPER;
+
+@property BOOL wantsBestResolutionOpenGLSurface NS_OPENGL_DEPRECATED(10_7, 10_14);
+@property BOOL wantsExtendedDynamicRangeOpenGLSurface NS_OPENGL_DEPRECATED(10_11, 10_14);
 @end
 
 @interface NSView (NSOpenGLSurfaceResolution)
@@ -45,9 +48,8 @@
 
 This property is archived (keyed archiving required).
 
-For testing purposes only, the effect of this property can be overridden globally for all views in a process, using the "NSSurfaceResolution" user default.  If NSSurfaceResolution is set to "Device", all views that have surfaces (including not only OpenGL surfaces, but layer tree render surfaces as well) will be opted into using the best resolution surface for the primary display the view is presented on.  This can be used to quickly assess whether an apps view's are ready for non-1x surfaces.  If NSSurfaceResolution is set to "1x", all views that have surfaces will be opted into using 1x (1 pixel per point) surfaces, independent of the display or backing scale factor.  If NSSurfaceResolution is set to any other value, or no value is present for it, then wantsBestResolutionOpenGLSurface will be consulted as described above for views that perform NSOpenGL rendering, and AppKit will separately determine the appropriate resolution for other surfaces, as also described above.
 */
-@property BOOL wantsBestResolutionOpenGLSurface NS_OPENGL_DEPRECATED(10_7, 10_14);
+@property BOOL wantsBestResolutionOpenGLSurface NS_DEPRECATED_MAC(10_7, 10_14, "Use NSOpenGLView instead.");
 
 @end
 
@@ -55,9 +57,8 @@
 
 /* When set to YES on a view with an attached OpenGL context, the NSScreen in which that views resides may have its maximumExtendedDynamicRangeColorComponentValue increased.  When composited by the Window Server, color values rendered by this OpenGL surface will be clamped to the NSScreen’s maximumExtendedDynamicRangeColorComponentValue rather than 1.0.
  */
-@property BOOL wantsExtendedDynamicRangeOpenGLSurface NS_OPENGL_DEPRECATED(10_11, 10_14);
+@property BOOL wantsExtendedDynamicRangeOpenGLSurface NS_DEPRECATED_MAC(10_11, 10_14, "Use NSOpenGLView instead.");
 
 @end
 
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h
--- /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2019-02-28 02:10:41.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2019-03-13 00:51:22.000000000 -0400
@@ -630,10 +630,11 @@
  */
 APPKIT_EXTERN NSNotificationName NSViewBoundsDidChangeNotification;
 
-/* This notification is sent whenever an NSView that has an attached NSSurface changes size or changes screens (thus potentially changing graphics hardware drivers.)
+
+/* This notification is sent whenever an NSView that has an attached NSOpenGLContext changes size or changes screens (thus potentially changing graphics hardware drivers).
  */
-APPKIT_EXTERN NSNotificationName NSViewGlobalFrameDidChangeNotification;
-    
+APPKIT_EXTERN NSNotificationName NSViewGlobalFrameDidChangeNotification NS_DEPRECATED_MAC(10_0, 10_14, "Use NSOpenGLView instead.");
+
 /* This notification is sent whenever tracking areas should be recalculated for the view.  It is sent after the view receives -updateTrackingAreas.
  */
 APPKIT_EXTERN NSNotificationName NSViewDidUpdateTrackingAreasNotification NS_AVAILABLE_MAC(10_5);

```