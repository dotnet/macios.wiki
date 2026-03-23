#MetalKit.framework
https://github.com/dotnet/macios/pull/24976

``` diff
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2025-11-09 04:14:04
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2026-02-16 07:09:17
@@ -234,6 +234,13 @@
  */
 - (void)draw;
 
+/*!
+ @property residencySet
+ @abstract Get the view's residency set.
+ @discussion Get the view's residency set. The residency set contains all MTLTextures created by the view. Applications should use this residency set and the residency set of the view's underlying CAMetalLayer to ensure all required MTLTextures are resident before use.
+ */
+@property (nonatomic, nonnull, readonly) id<MTLResidencySet> residencySet API_AVAILABLE(macos(26.4), ios(26.4));
+
 @end
 
 /*!

```