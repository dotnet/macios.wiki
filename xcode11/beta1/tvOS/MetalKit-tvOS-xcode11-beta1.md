#MetalKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2019-06-01 16:39:24.000000000 -0400
@@ -11,7 +11,6 @@
 #import <UIKit/UIKit.h>
 
 #import <QuartzCore/CAMetalLayer.h>
-
 #import <Metal/Metal.h>
 
 @protocol MTKViewDelegate;
@@ -66,6 +65,21 @@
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
@@ -168,6 +182,21 @@
  */
 @property (nonatomic) CGSize drawableSize;
 
+
+/*!
+ @property preferredDrawableSize
+ @abstract The preferred drawable size reported by the backing NSView to match a NSView's native resolution.
+ @discussion this value can be observed via key-value observation to determine if the current native drawable size has changed.
+ */
+@property (nonatomic, readonly) CGSize preferredDrawableSize API_AVAILABLE(macos(10.15));
+
+/*!
+ @property preferredDevice
+ @abstract The preferred device is updated per-frame by the system in order to identify the most efficient GPU for presentation (e.g. the one being used for compositing).
+ @discussion This value is determined by the underlying CAMetalLayer and this property is a convenience accessor for it.
+ */
+@property(nullable, readonly) id<MTLDevice> preferredDevice API_AVAILABLE(macos(10.15), ios(13.0));
+
 /*!
  @property paused
  @abstract Controls whether the draw methods should countinue at preferredFramesPerSecond

```