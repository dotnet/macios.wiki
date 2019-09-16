#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/7007

``` diff
diff -ruN /tmp/20144-16294/Metal.framework/Headers/MTLDevice.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /tmp/20144-16294/Metal.framework/Headers/MTLDevice.h	2019-07-17 15:21:15.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-07-11 18:42:20.000000000 -0400
@@ -130,7 +130,6 @@
     MTLFeatureSet_iOS_GPUFamily2_v5 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, uikitformac, tvos) = 13,
     MTLFeatureSet_iOS_GPUFamily3_v4 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, uikitformac, tvos) = 14,
     MTLFeatureSet_iOS_GPUFamily4_v2 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, uikitformac, tvos) = 15,
-    
 
     MTLFeatureSet_macOS_GPUFamily1_v1 API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) API_UNAVAILABLE(uikitformac) = 10000,
     MTLFeatureSet_OSX_GPUFamily1_v1 API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) = MTLFeatureSet_macOS_GPUFamily1_v1, // deprecated
@@ -175,11 +174,6 @@
     MTLGPUFamilyiOSMac2 = 4002,
 } API_AVAILABLE(macos(10.15), ios(13.0));
 
-typedef NS_ENUM(NSInteger, MTLSoftwareVersion)
-{
-    MTLSoftwareVersion3_0 = 0x00030000,
-} API_AVAILABLE(macos(10.15), ios(13.0));
-
 /*!
  @enum MTLDeviceLocation
  @abstract Specifies the location of the GPU on macOS
@@ -665,12 +659,6 @@
 - (BOOL)supportsFamily:(MTLGPUFamily)gpuFamily API_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
- @method supportsVersion
- @abstract Returns TRUE if the Metal version is supported by this MTLDevice.
- */
-- (BOOL)supportsVersion:(MTLSoftwareVersion)version API_AVAILABLE(macos(10.15), ios(13.0));
-
-/*!
  @method supportsTextureSampleCount:
  @brief Query device if it support textures with a given sampleCount.
  @return BOOL value. If YES, device supports the given sampleCount for textures. If NO, device does not support the given sampleCount.

```