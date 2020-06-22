#MPSCore.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h	2020-03-06 13:50:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h	2020-06-18 10:49:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCommandBuffer.h
 //  MPSCore
 //
-//  Created by Ian Ollmann on 4/15/19.
+//  Created on 4/15/19.
 //  Copyright © 2019 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2020-03-06 13:50:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2020-06-18 10:44:45.000000000 -0400
@@ -213,8 +213,8 @@
  *                                          Normalized values have range [0, 1.0] if unsigned and [-1,1] if signed.
  *                                          SNORM_TYPE_MIN is interpreted as SNORM_TYPE_MIN+1 per standard Metal rules.
  *
- *  @constant   MSPDataTypeFloat32      32-bit floating point (single-precision).
- *  @constant   MSPDataTypeFloat16      16-bit floating point (half-precision).  (IEEE-754-2008 float16 exchange format)
+ *  @constant   MPSDataTypeFloat32      32-bit floating point (single-precision).
+ *  @constant   MPSDataTypeFloat16      16-bit floating point (half-precision).  (IEEE-754-2008 float16 exchange format)
  *  @constant   MPSDataTypeInt8         Signed 8-bit integer.
  *  @constant   MPSDataTypeInt16        Signed 16-bit integer.
  *  @constant   MPSDataTypeUInt8        Unsigned 8-bit integer. Not normalized
@@ -419,6 +419,16 @@
     -(id <MTLDevice>) mpsMTLDevice;
 @end
 
+/*! An array of NSNumbers where dimension lengths provided by the user goes from slowest moving to fastest moving dimension.
+ *  This is same order as MLMultiArray in coreML and most frameworks in Python.
+ *  @code
+ *  A shape @[5, 4, 2] would mean fastest moving 0th dimension is one with size 2,
+ *  1st dimension is size 4 finally slowest moving 2nd dimension is size 5.
+ *  @endcode
+ */
+typedef NSArray<NSNumber*> MPSShape;
+
+
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSFunctionConstantIndices.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSFunctionConstantIndices.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSFunctionConstantIndices.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSFunctionConstantIndices.h	2020-06-18 10:46:50.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  MPSFunctionConstantIndices.h
+//  MPSCore
+//
+//  Created on 12/13/19.
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#ifndef MPSFunctionConstantIndices_h
+#define MPSFunctionConstantIndices_h
+
+#define MPSDeviceCapsIndex                            127                     // unavailable to user
+#define MPSFunctionConstantIndex                      (MPSDeviceCapsIndex-1)  // unavailable to user
+#define MPSBatchSizeIndex                             (MPSDeviceCapsIndex-2)  // unavailable to user
+#define MPSUserConstantIndex                          (MPSDeviceCapsIndex-3)  // unavailable to user
+#define MPSNDArrayConstantIndex                       (MPSDeviceCapsIndex-4)  // unavailable to user
+#define MPSFunctionConstantIndexReserved              (MPSDeviceCapsIndex-5)  // unavailable to user
+#define MPSUserAvailableFunctionConstantStartIndex    (MPSDeviceCapsIndex-8)  // first index availble to user
+
+
+#endif /* MPSFunctionConstantIndices_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h	2020-03-03 00:03:26.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h	2020-06-18 10:46:50.000000000 -0400
@@ -2,30 +2,54 @@
 //  MPSKernelTypes.h
 //  MPSCore
 //
-//  Created by Ian Ollmann on 9/25/17.
+//  Created on 9/25/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
 #ifndef MPSKernelTypes_h
 #define MPSKernelTypes_h    1
 
-#define MPSFunctionConstantIndex                127
-#define MPSBatchSizeIndex                       126
-#define MPSUserConstantIndex                    125
-#define MPSNDArrayConstantIndex                 124
-
-// maxium number of bind points when array of texture can consume when reading from it.
-#if defined(__METAL_MACOS__) || MPS_TARGET_MAC || (defined (__i386__) || defined(__x86_64__))
-#    define MPSMaxTextures                      128
+#if defined(__METAL_VERSION__)
+  #include "MPSFunctionConstantIndices.h"
 #else
-#    define MPSMaxTextures                      32
+  #include <MPSCore/MPSFunctionConstantIndices.h>
 #endif
 
-// is array of texture writable.
-#if defined(__METAL_MACOS__) || MPS_TARGET_MAC
-#define MPSIsArrayOfTexturesWritable 1
-#else
-#define MPSIsArrayOfTexturesWritable 0
+typedef enum : uint32_t
+{
+    MPSDeviceCapsNull                           = 0,
+    MPSDeviceSupportsReadableArrayOfTextures    = 1 << 0,
+    MPSDeviceSupportsWritableArrayOfTextures    = 1 << 1,
+    MPSDeviceSupportsReadWriteTextures          = 1 << 2,
+    MPSDeviceSupportsSimdgroupBarrier           = 1 << 3,
+    MPSDeviceSupportsQuadShuffle                = 1 << 4,
+    MPSDeviceSupportsSimdShuffle                = 1 << 5,
+    MPSDeviceSupportsSimdReduction              = 1 << 6,
+    MPSDeviceSupportsFloat32Filtering           = 1 << 7,
+    MPSDeviceSupportsNorm16BicubicFiltering     = 1 << 8,
+    MPSDeviceSupportsFloat16BicubicFiltering    = 1 << 9,
+    MPSDeviceIsAppleDevice                      = 1 << 10,
+    
+} MPSDeviceCapsValues;
+
+typedef uint32_t MPSDeviceCaps;
+
+#if defined(__METAL_VERSION__)
+
+constant uint kMPSDeviceCaps [[function_constant(MPSDeviceCapsIndex)]];
+constant bool kMPSDeviceSupportsReadableArrayOfTextures = (kMPSDeviceCaps & MPSDeviceSupportsReadableArrayOfTextures) != 0;
+constant bool kMPSDeviceSupportsWritableArrayOfTextures = (kMPSDeviceCaps & MPSDeviceSupportsWritableArrayOfTextures) != 0;
+constant bool kMPSDeviceSupportsReadWriteTextures = (kMPSDeviceCaps & MPSDeviceSupportsReadWriteTextures) != 0;
+constant bool kMPSDeviceSupportsSimdgroupBarrier = (kMPSDeviceCaps & MPSDeviceSupportsSimdgroupBarrier) != 0;
+constant bool kMPSDeviceSupportsQuadShuffle = (kMPSDeviceCaps & MPSDeviceSupportsQuadShuffle) != 0;
+constant bool kMPSDeviceSupportsSimdShuffle = (kMPSDeviceCaps & MPSDeviceSupportsSimdShuffle) != 0;
+constant bool kMPSDeviceSupportsSimdReduction = (kMPSDeviceCaps & MPSDeviceSupportsSimdReduction) != 0;
+constant bool kMPSDeviceSupportsFloat32Filtering = (kMPSDeviceCaps & MPSDeviceSupportsFloat32Filtering) != 0;
+constant bool kMPSDeviceIsAppleDevice  = (kMPSDeviceCaps & MPSDeviceIsAppleDevice)  != 0;
+constant bool kMPSDeviceSupportsNorm16BicubicFiltering = (kMPSDeviceCaps & MPSDeviceSupportsNorm16BicubicFiltering) != 0;
+constant bool kMPSDeviceSupportsFloat16BicubicFiltering = (kMPSDeviceCaps & MPSDeviceSupportsFloat16BicubicFiltering) != 0;
+
+
 #endif
 
 typedef enum
@@ -161,7 +185,6 @@
 constant MPSImageType  kMPSSrc3TextureType = MPSImageType((kMPSConstant >> 3*MPSImageType_bitCount) & MPSImageType_mask);
 constant MPSImageType  kMPSSrc4TextureType = MPSImageType((kMPSConstant >> 4*MPSImageType_bitCount) & MPSImageType_mask);
 
-
 // Decompose a ushort3 globalID on a grid {width, height, feature_channel_slice_count * batch_image_count}
 // into a ushort3 {x, y, feature_channel} and a uniform<ushort> batch_image_id.
 //
@@ -220,9 +243,6 @@
     };
 }
 
-
-
-
 // BFloat16 is typically not supported directly by hardware. Consequently,
 // it is aliased on top of some other type such as uint16, unorm16, or float16.
 // While uint16 is the cheapes way to do this -- bits do not change when it is loaded,
@@ -512,25 +532,19 @@
     private:
         thread texture2d<_type, access::write> &                            _img;
         thread texture2d_array<_type, access::write> &                      _imgA;
-#if (MPSIsArrayOfTexturesWritable)
-        array_ref<texture2d<_type, access::write>>                          _Aimg;
-        array_ref<texture2d_array<_type, access::write>>                    _AimgA;
-#endif
+        array_ref<texture2d<_type, access::write>>                          _Aimg [[function_constant(kMPSDeviceSupportsWritableArrayOfTextures)]];
+        array_ref<texture2d_array<_type, access::write>>                    _AimgA [[function_constant(kMPSDeviceSupportsWritableArrayOfTextures)]];
         const int                                                           _texType;
         constant MPSCustomKernelInfo &                                      _info;
     
     public:
         _MPSDestImage(thread texture2d<_type, access::write> & img,
                       thread texture2d_array<_type, access::write> & imgA,
-#if (MPSIsArrayOfTexturesWritable)
-                      array_ref<texture2d<_type, access::write>> Aimg,
-                      array_ref<texture2d_array<_type, access::write>> AimgA,
-#endif
+                      array_ref<texture2d<_type, access::write>> Aimg [[function_constant(kMPSDeviceSupportsWritableArrayOfTextures)]],
+                      array_ref<texture2d_array<_type, access::write>> AimgA [[function_constant(kMPSDeviceSupportsWritableArrayOfTextures)]],
                       const int texType,
                       constant MPSCustomKernelInfo &info ) : _img(img), _imgA(imgA),
-#if (MPSIsArrayOfTexturesWritable)
                                                              _Aimg(Aimg), _AimgA(AimgA),
-#endif
                                                              _texType(texType), _info(info) { }
     
     // image metadata
@@ -552,21 +566,22 @@
     __attribute__((__always_inline__)) void    write( _type4 v, uint2 where, uint slice, uniform<uint> image );
 };
 
-#if (MPSIsArrayOfTexturesWritable)
-#   define __MPS_DEST_TEX_TYPE_SELECT( _2d, _2da, _a2d, _a2da )     \
-            switch(_texType & MPSImageType_typeMask){               \
-                case MPSImageType2d: return (_2d);                  \
-                case MPSImageType2d_array: return (_2da);           \
-                case MPSImageTypeArray2d: return (_a2d);            \
-                case MPSImageTypeArray2d_array: return (_a2da);     \
-                default: return (_2d);                              \
-    }
-#else
-#   define __MPS_DEST_TEX_TYPE_SELECT( _2d, _2da, _a2d, _a2da )                         \
+#define __MPS_DEST_TEX_TYPE_SELECT( _2d, _2da, _a2d, _a2da )                            \
+    if( kMPSDeviceSupportsWritableArrayOfTextures )                                      \
+    {                                                                                   \
+        switch(_texType & MPSImageType_typeMask)                                        \
+        {                                                                               \
+            case MPSImageType2d: return (_2d);                                          \
+            case MPSImageType2d_array: return (_2da);                                   \
+            case MPSImageTypeArray2d: return (_a2d);                                    \
+            case MPSImageTypeArray2d_array: return (_a2da);                             \
+            default: return (_2d);                                                      \
+        }                                                                               \
+    }                                                                                   \
+    else                                                                                \
     {                                                                                   \
         return ((_texType & MPSImageType_typeMask) == MPSImageType2d) ? (_2d) : (_2da); \
     }
-#endif
 
 
 //ushort  get_width(uint imageIndex = 0) const;
@@ -638,7 +653,6 @@
 
 #   define __MPS_SRC_IMAGE_PARAMS(_name, _index)     _name, _name##A, A##_name, A##_name##A, kMPSSrc##_index##TextureType, _name##Info
 
-#if (MPSIsArrayOfTexturesWritable)
 #   define __MPS_DEST_IMAGE_ARG( _name, _type  )                                                                                                                \
         texture2d<_type, access::write>  _name  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2d)]],                                         \
         texture2d_array<_type, access::write>  _name ## A  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2dArray)]],                         \
@@ -647,14 +661,6 @@
         constant MPSCustomKernelInfo & _name ## Info [[buffer(MPSCustomKernelIndexDestIndex)]]
 
 #   define __MPS_DEST_IMAGE_PARAMS(_name)     _name, _name##A, A##_name, A##_name##A, kMPSDestTextureType, _name ## Info
-#else
-#   define __MPS_DEST_IMAGE_ARG( _name, _type  )                                                                                            \
-        texture2d<_type, access::write>  _name  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2d)]],                     \
-        texture2d_array<_type, access::write>  _name ## A  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2dArray)]],     \
-        constant MPSCustomKernelInfo & _name ## Info [[buffer(MPSCustomKernelIndexDestIndex)]]
-
-#   define __MPS_DEST_IMAGE_PARAMS(_name)     _name, _name##A, kMPSDestTextureType, _name ## Info
-#endif
 
 #define GET_GLOBALID_DIVISOR(_name)  ((_name ## Info).idiv)
 
@@ -805,23 +811,27 @@
 }MPSCustomKernelArgumentCount;
 
 /*! @abstract  maximum allowed batch size   */
-static inline unsigned long MPSGetCustomKernelMaxBatchSize( MPSCustomKernelArgumentCount  c ){ return (MPSMaxTextures - c.broadcastTextureCount) / (1 + c.sourceTextureCount);}
+static inline unsigned long MPSGetCustomKernelMaxBatchSize( MPSCustomKernelArgumentCount  c,
+                                                            unsigned long MPSMaxTextures )
+        {
+            return (MPSMaxTextures - c.broadcastTextureCount) / (1 + c.sourceTextureCount);
+        }
 
 /*! @abstract  The index of the first destination texture argument   */
 static inline unsigned long MPSGetCustomKernelBatchedDestinationIndex( MPSCustomKernelArgumentCount c ){ return 0;}
 
 /*! @abstract  The index of the ith batched source texture argument  */
-static inline unsigned long MPSGetCustomKernelBatchedSourceIndex( MPSCustomKernelArgumentCount c, unsigned long sourceIndex )
+static inline unsigned long MPSGetCustomKernelBatchedSourceIndex( MPSCustomKernelArgumentCount c, unsigned long sourceIndex, unsigned long MPSMaxTextures )
 {
-    unsigned long maxBatchSize = MPSGetCustomKernelMaxBatchSize(c);
+    unsigned long maxBatchSize = MPSGetCustomKernelMaxBatchSize(c, MPSMaxTextures);
     return (sourceIndex+1) * maxBatchSize;
 }
 
 /*! @abstract The index of the ith non-batched source texture argument.
  *  @discussion  A non-batched source is one that is shared for all items in a batch   */
-static inline unsigned long MPSGetCustomKernelBroadcastSourceIndex( MPSCustomKernelArgumentCount c, unsigned long sourceIndex )
+static inline unsigned long MPSGetCustomKernelBroadcastSourceIndex( MPSCustomKernelArgumentCount c, unsigned long sourceIndex, unsigned long MPSMaxTextures )
 {
-    unsigned long maxBatchSize = MPSGetCustomKernelMaxBatchSize(c);
+    unsigned long maxBatchSize = MPSGetCustomKernelMaxBatchSize(c, MPSMaxTextures);
     return (c.sourceTextureCount+1) * maxBatchSize + sourceIndex;
 }
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2020-03-07 11:19:24.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2020-06-18 10:49:54.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSKeyedUnarchiver.h
 //  MPSCore
 //
-//  Created by Ian Ollmann on 1/23/18.
+//  Created on 1/23/18.
 //  Copyright © 2018 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h	2020-03-06 13:50:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h	2020-06-18 10:49:55.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrix.h
 //  MPS
 //
-//  Created by Ian Ollmann on 9/4/18.
+//  Created on 9/4/18.
 //  Copyright © 2018 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h	2020-03-06 13:50:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h	2020-06-18 10:44:50.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNDArray.h
 //  MPSCore
 //
-//  Created by Ian Ollmann on 11/16/18.
+//  Created on 11/16/18.
 //  Copyright © 2018 Apple. All rights reserved.
 //
 
@@ -55,7 +55,7 @@
  *
  *                 Default:  NSRange(0, lengthOfDimension(i))
  *
- *  @param         subRange                 The region of the slice
+ *  @param         subRange                 The region of the slice, start value is wrt dimensionLength of the NDArray.
  *  @param         dimensionIndex           The index of the dimension. Must be < numberOfDimensions */
 -(void)      sliceDimension: (NSUInteger) dimensionIndex
                withSubrange: (MPSDimensionSlice) subRange;
@@ -330,7 +330,7 @@
  *  @param      cmdBuf      The command buffer on which to encode the operation
  *  @param      buffer      The destination to read from
  *  @param      sourceDataType  The source data type.
- *  @param      offset      The byte offset to where the {0,0,0...}th element will be written
+ *  @param      offset      The byte offset in the buffer from where the {0,0,0...}th element is to be read.
  *  @param      rowStrides  An optional array of (numberOfDimensions-1) byte counts which describe
  *                          the byte offset from position 0 of the respective dimension to position 1.  */
 -(void) importDataWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2020-03-06 13:50:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2020-06-18 10:44:50.000000000 -0400
@@ -2,18 +2,18 @@
 //  MPSState.h
 //  MPS
 //
-//  Created by Ian Ollmann on 10/17/16.
+//  Created on 10/17/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
 #ifndef MPSState_h
 #define MPSState_h
 
+#import <MPSCore/MPSCoreTypes.h>
+
 #ifdef __cplusplus
 extern "C" {
 #endif
-    
-#import <MPSCore/MPSCoreTypes.h>
  
 @class MPSImage;
 @class MPSKernel;

```