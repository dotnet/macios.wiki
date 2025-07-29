#MetalKit.framework
https://github.com/dotnet/macios/pull/23419

``` diff
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2025-04-19 03:01:08
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2025-05-23 07:32:41
@@ -161,6 +161,15 @@
  */
 @property (nonatomic, readonly, nullable) MTLRenderPassDescriptor *currentRenderPassDescriptor;
 
+#if !TARGET_OS_SIMULATOR
+/*!
+ @property currentMTL4RenderPassDescriptor
+ @abstract A render pass descriptor generated from the currentDrawable's texture and the view's depth, stencil, and sample buffers and clear values.
+ @discussion This is a convience property.  The view does not use this descriptor and there is no requirement for an app to use this descriptor.
+ */
+@property (nonatomic, readonly, nullable) MTL4RenderPassDescriptor *currentMTL4RenderPassDescriptor API_AVAILABLE(macos(26.0), ios(26.0));
+#endif
+
 /*!
  @property preferredFramesPerSecond
  @abstract The rate you want the view to redraw its contents.

```