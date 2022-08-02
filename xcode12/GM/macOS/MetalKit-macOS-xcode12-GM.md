#MetalKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2020-08-13 13:16:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2020-08-10 13:39:39.000000000 -0400
@@ -48,7 +48,7 @@
  @abstract The MTLDevice used to create Metal objects
  @discussion This must be explicitly set by the application unless it was passed into the initializer. Defaults to nil
   */
-@property (nonatomic, retain, nullable) id <MTLDevice> device;
+@property (nonatomic, nullable) id <MTLDevice> device;
 
 /*!
  @property currentDrawable

```