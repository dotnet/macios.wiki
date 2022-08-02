#MetalKit.framework
https://github.com/xamarin/xamarin-macios/pull/9393

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2020-05-02 22:36:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2020-06-18 10:41:28.000000000 -0400
@@ -48,7 +48,7 @@
  @abstract The MTLDevice used to create Metal objects
  @discussion This must be explicitly set by the application unless it was passed into the initializer. Defaults to nil
   */
-@property (nonatomic, nullable) id <MTLDevice> device;
+@property (nonatomic, retain, nullable) id <MTLDevice> device;
 
 /*!
  @property currentDrawable

```