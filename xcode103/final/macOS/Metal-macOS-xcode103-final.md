#Metal.framework

``` diff
diff -ruN /tmp/28951-8561/Metal.framework/Headers/MTLDevice.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /tmp/28951-8561/Metal.framework/Headers/MTLDevice.h	2019-07-22 14:16:39.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-06-23 23:37:55.000000000 -0500
@@ -155,6 +155,7 @@
     MTLFeatureSet_tvOS_GPUFamily1_v4 API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos) = 30004,
 } API_AVAILABLE(macos(10.11), ios(8.0)) API_AVAILABLE(tvos(9.0));
 
+
 /*!
  @enum MTLPipelineOption
  @abstract Controls the creation of the pipeline
@@ -320,6 +321,7 @@
  performance penalty. */
 @property (readonly) uint64_t recommendedMaxWorkingSetSize API_AVAILABLE(macos(10.12)) API_UNAVAILABLE(ios);
 
+
 /*!
  @property depth24Stencil8PixelFormatSupported
  @abstract If YES, device supports MTLPixelFormatDepth24Unorm_Stencil8.
diff -ruN /tmp/28951-8561/Metal.framework/Headers/MTLTexture.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h
--- /tmp/28951-8561/Metal.framework/Headers/MTLTexture.h	2019-07-22 14:16:39.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2019-06-23 23:37:56.000000000 -0500
@@ -34,7 +34,7 @@
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 
-API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios)
+MTL_EXPORT API_AVAILABLE(macos(10.14))
 @interface MTLSharedTextureHandle : NSObject <NSSecureCoding>
 {
     struct MTLSharedTextureHandlePrivate *_priv;

```