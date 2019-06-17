#MPSCore.framework

``` diff
diff -ruN /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h
--- /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2019-06-17 14:07:53.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2019-06-14 04:58:17.000000000 -0400
@@ -272,7 +272,7 @@
     typedef NS_OPTIONS(NSUInteger, MPSAliasingStrategy)
 #endif
     {
-        MPSAliasingStrategyDefault  MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) MPS_SWIFT_NAME( Default ) = 0,
+        MPSAliasingStrategyDefault  MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) MPS_SWIFT_NAME( default ) = 0,
 
         /* should new object alias the old one? */
         MPSAliasingStrategyDontCare = MPSAliasingStrategyDefault,
diff -ruN /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h
--- /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2019-06-17 14:07:53.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2019-06-13 05:46:56.000000000 -0400
@@ -285,7 +285,7 @@
     MPSPurgeableStateNonVolatile        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateNonVolatile,
     MPSPurgeableStateVolatile           MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateVolatile,
     MPSPurgeableStateEmpty              MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateEmpty,
-} API_AVAILABLE(macos(10.11), ios(8.0))
+} NS_ENUM_AVAILABLE(10_11, 8_0)
 #if defined(DOXYGEN)
     MPSPurgeableState
 #endif
@@ -301,7 +301,7 @@
     MPSDataLayoutHeightxWidthxFeatureChannels MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(HeightxWidthxFeatureChannels) = 0,
     // output as order [imageNum][numberOfFeatureChannels][imageHeight][imageWidth]
     MPSDataLayoutFeatureChannelsxHeightxWidth MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = 1,
-} API_AVAILABLE(macos(10.13), ios(11.0))
+} NS_ENUM_AVAILABLE(10_13, 11_0)
 #if defined(DOXYGEN)
     MPSDataLayout
 #endif
diff -ruN /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h
--- /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h	2019-06-17 14:07:53.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h	2019-06-08 16:34:04.000000000 -0400
@@ -14,12 +14,19 @@
 #define MPSUserConstantIndex                    125
 #define MPSNDArrayConstantIndex                 124
 
+// maxium number of bind points when array of texture can consume when reading from it.
 #if defined(__METAL_MACOS__) || MPS_TARGET_MAC || (defined (__i386__) || defined(__x86_64__))
 #    define MPSMaxTextures                      128
 #else
 #    define MPSMaxTextures                      32
 #endif
 
+// is array of texture writable.
+#if defined(__METAL_MACOS__) || MPS_TARGET_MAC
+#define MPSIsArrayOfTexturesWritable 1
+#else
+#define MPSIsArrayOfTexturesWritable 0
+#endif
 
 typedef enum
 {
@@ -505,7 +512,7 @@
     private:
         thread texture2d<_type, access::write> &                            _img;
         thread texture2d_array<_type, access::write> &                      _imgA;
-#if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
+#if (MPSIsArrayOfTexturesWritable)
         array_ref<texture2d<_type, access::write>>                          _Aimg;
         array_ref<texture2d_array<_type, access::write>>                    _AimgA;
 #endif
@@ -515,13 +522,13 @@
     public:
         _MPSDestImage(thread texture2d<_type, access::write> & img,
                       thread texture2d_array<_type, access::write> & imgA,
-#if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
+#if (MPSIsArrayOfTexturesWritable)
                       array_ref<texture2d<_type, access::write>> Aimg,
                       array_ref<texture2d_array<_type, access::write>> AimgA,
 #endif
                       const int texType,
                       constant MPSCustomKernelInfo &info ) : _img(img), _imgA(imgA),
-#if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
+#if (MPSIsArrayOfTexturesWritable)
                                                              _Aimg(Aimg), _AimgA(AimgA),
 #endif
                                                              _texType(texType), _info(info) { }
@@ -545,7 +552,7 @@
     __attribute__((__always_inline__)) void    write( _type4 v, uint2 where, uint slice, uniform<uint> image );
 };
 
-#if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
+#if (MPSIsArrayOfTexturesWritable)
 #   define __MPS_DEST_TEX_TYPE_SELECT( _2d, _2da, _a2d, _a2da )     \
             switch(_texType & MPSImageType_typeMask){               \
                 case MPSImageType2d: return (_2d);                  \
@@ -631,8 +638,7 @@
 
 #   define __MPS_SRC_IMAGE_PARAMS(_name, _index)     _name, _name##A, A##_name, A##_name##A, kMPSSrc##_index##TextureType, _name##Info
 
-#if defined(__METAL_MACOS__)
-//  macOS:  use texture arrays
+#if (MPSIsArrayOfTexturesWritable)
 #   define __MPS_DEST_IMAGE_ARG( _name, _type  )                                                                                                                \
         texture2d<_type, access::write>  _name  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2d)]],                                         \
         texture2d_array<_type, access::write>  _name ## A  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2dArray)]],                         \
@@ -642,7 +648,6 @@
 
 #   define __MPS_DEST_IMAGE_PARAMS(_name)     _name, _name##A, A##_name, A##_name##A, kMPSDestTextureType, _name ## Info
 #else
-//  not macOS: writable texture arrays are not a feature
 #   define __MPS_DEST_IMAGE_ARG( _name, _type  )                                                                                            \
         texture2d<_type, access::write>  _name  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2d)]],                     \
         texture2d_array<_type, access::write>  _name ## A  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2dArray)]],     \

```