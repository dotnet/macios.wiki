# MetalKit.framework
https://github.com/xamarin/xamarin-macios/pull/6956

``` diff
diff -ruN /tmp/70810-24984/MetalKit.framework/Headers/MTKView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h
--- /tmp/70810-24984/MetalKit.framework/Headers/MTKView.h	2019-06-05 16:45:21.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2019-05-18 18:58:09.000000000 -0700
@@ -168,6 +167,21 @@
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