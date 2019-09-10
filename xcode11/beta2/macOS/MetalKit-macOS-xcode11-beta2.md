# MetalKit.framework
https://github.com/xamarin/xamarin-macios/pull/6956

``` diff
diff -ruN /tmp/62023-8627/MetalKit.framework/Headers/MTKView.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h
--- /tmp/62023-8627/MetalKit.framework/Headers/MTKView.h	2019-06-17 14:07:16.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2019-06-08 18:10:50.000000000 -0400
@@ -65,6 +65,21 @@
 @property (nonatomic) BOOL framebufferOnly;
 
 /*!
+ @property depthStencilAttachmentTextureUsage
+ @abstract The usage flags set on the depth attachment.
+ @discussion This property controls the texture usage flags set on the MTKView's depth-stencil attachment on creation.  This value defaults to MTLTextureUsageUnknown. The recommended value for most applications is MTLTextureUsageRenderTarget. Changing this value re-creates the depth attachment, but any data currently in the depth attachment will be lost.
+ */
+@property (nonatomic) MTLTextureUsage depthStencilAttachmentTextureUsage API_AVAILABLE(macos(10.15), ios(13.0));
+
+/*!
+ @property multisampleColorAttachmentTextureUsage
+ @abstract The texture usage flags for the multisample color attachment.
+ @discussion This property controls the texture usage flags set on the the multisample color attachment attachment.  This value defaults to MTLTextureUsageUnknown. The recommended value for most applications is MTLTextureUsageRenderTarget. Changing this value re-creates the multisample color attachment, but any data currently in the multisample color attachment will be lost.
+ */
+@property (nonatomic) MTLTextureUsage multisampleColorAttachmentTextureUsage API_AVAILABLE(macos(10.15), ios(13.0));
+
+
+/*!
  @property presentsWithTransaction
  @abstract If the layer should be presented synchronously
  @discussion Defaults to NO. When NO, changes to the layer's render buffer appear on-screen asynchronously to normal layer updates. When YES, changes to the MTL content are sent to the screen via the standard CATransaction mechanisms.

```