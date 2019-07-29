#MPSCore.framework

``` diff
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h	2019-07-25 17:47:35.000000000 -0400
@@ -29,7 +29,7 @@
  *              NOTE: It is advisable to release MPSPredicate objects promptly as they take a reference
  *              to a MTLBuffer object and therefore can keep the memory allocated for long periods of time.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSPredicate :  NSObject
 
 /*! @property predicateBuffer
@@ -120,7 +120,7 @@
  *              therefore it is advisable to make the lifetime of this object as short as possible as is the
  *              case for all command buffers.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCommandBuffer : NSObject <MTLCommandBuffer>
 
 /*! @property   commandBuffer
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2019-07-25 17:47:35.000000000 -0400
@@ -77,7 +77,7 @@
 #endif
 {
     /*! Use default options */
-    MPSKernelOptionsNone                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0)) MPS_SWIFT_NAME(none) = 0U,
+    MPSKernelOptionsNone                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), macCatalyst(13.0), tvos(9.0)) MPS_SWIFT_NAME(none) = 0U,
     
     /*! Most MPS functions will sanity check their arguments. This has a small but
      *  non-zero CPU cost. Setting the MPSKernelOptionsSkipAPIValidation will skip these checks.
@@ -86,7 +86,7 @@
      *  if the requested operation can not be completed for some reason. Most error states
      *  will be passed through to Metal which may do nothing or abort the program if Metal
      *  API validation is turned on. */
-    MPSKernelOptionsSkipAPIValidation            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))  = 1U << 0,
+    MPSKernelOptionsSkipAPIValidation            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), macCatalyst(13.0), tvos(9.0))  = 1U << 0,
     
     /*! When possible, MPSKernels use a higher precision data representation internally than
      *  the destination storage format to avoid excessive accumulation of computational
@@ -96,7 +96,7 @@
      *  internally when it feels that a less precise result would yield better performance.
      *  The expected performance win is often small, perhaps 0-20%. When enabled, the
      *  precision of the result may vary by hardware and operating system. */
-    MPSKernelOptionsAllowReducedPrecision        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))  = 1U << 1,
+    MPSKernelOptionsAllowReducedPrecision        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), macCatalyst(13.0), tvos(9.0))  = 1U << 1,
     
     /*! Some MPSKernels may automatically split up the work internally into multiple tiles.
      *  This improves performance on larger textures and reduces the amount of memory needed by
@@ -105,12 +105,12 @@
      *  one another causing MPS to subdivide your tiles for its own use inefficiently. Pass
      *  MPSKernelOptionsDisableInternalTiling to force MPS to process your data tile as a
      *  single chunk.   */
-    MPSKernelOptionsDisableInternalTiling        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = 1U << 2,
+    MPSKernelOptionsDisableInternalTiling        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = 1U << 2,
     
     /*! Enabling this bit will cause various -encode... methods to call MTLCommandEncoder
      *  push/popDebugGroup.  The debug string will be drawn from MPSKernel.label, if any
      *  or the name of the class otherwise. */
-    MPSKernelOptionsInsertDebugGroups            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = 1U << 3,
+    MPSKernelOptionsInsertDebugGroups            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = 1U << 3,
 
     /*! Some parts of MPS can provide debug commentary and tuning advice when run.
      *  Setting this bit to 1 will cause the commentary to be emitted to stderr. Otherwise,
@@ -121,7 +121,7 @@
      *  @code
      *    llvm>  po  <MPS object pointer>
      *  @endcode */
-    MPSKernelOptionsVerbose                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = 1U << 4,
+    MPSKernelOptionsVerbose                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) = 1U << 4,
     
 };
     
@@ -137,22 +137,22 @@
 {
     /*! Out of bound pixels are (0,0,0,1) for image with pixel format without alpha channel
      *  and (0,0,0,0) for image with pixel format that has an alpha channel */
-    MPSImageEdgeModeZero                MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0)) MPS_SWIFT_NAME(zero)  = 0,
+    MPSImageEdgeModeZero                MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(9.0), macCatalyst(13.0), tvos(9.0)) MPS_SWIFT_NAME(zero)  = 0,
     
     /*! Out of bound pixels are clamped to nearest edge pixel */
-    MPSImageEdgeModeClamp               MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))  = 1,
+    MPSImageEdgeModeClamp               MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(9.0), macCatalyst(13.0), tvos(9.0))  = 1,
 
     /*! Out of bound pixels are mirrored wrt. the nearest edge pixel center - ie. the edge of the image is not repeated.
      *  NOTE: The only filter that currently supports this mode is @ref MPSNNPad - using this with other filters results in undefined behavior. */
-    MPSImageEdgeModeMirror              MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1)),
+    MPSImageEdgeModeMirror              MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1)),
 
     /*! Out of bound pixels are mirrored wrt. the nearest edge pixel nearest border - ie. the edge of the image is repeated.
      *  NOTE: The only filter that currently supports this mode is @ref MPSNNPad - using this with other filters results in undefined behavior. */
-    MPSImageEdgeModeMirrorWithEdge      MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1)),
+    MPSImageEdgeModeMirrorWithEdge      MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1)),
 
     /*! Out of bound pixels are filled with a constant value defined by the filter.
      *  NOTE: The only filter that currently supports this mode is @ref MPSNNPad - using this with other filters results in undefined behavior. */
-    MPSImageEdgeModeConstant            MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1)),
+    MPSImageEdgeModeConstant            MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1)),
 }
 #if defined(DOXYGEN)
     MPSImageEdgeMode
@@ -179,25 +179,25 @@
 {
     /*! No format. This can mean  according to context invalid format or any format.  In the
         latter case, it is an invitation to MPS to pick a format. */
-    MPSImageFeatureChannelFormatNone        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) MPS_SWIFT_NAME(none)  = 0,
+    MPSImageFeatureChannelFormatNone        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) MPS_SWIFT_NAME(none)  = 0,
     
     /*! uint8_t with value [0,255] encoding [0,1.0] */
-    MPSImageFeatureChannelFormatUnorm8      MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = 1,
+    MPSImageFeatureChannelFormatUnorm8      MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))   = 1,
     
     /*! uint16_t with value [0,65535] encoding [0,1.0] */
-    MPSImageFeatureChannelFormatUnorm16     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))  = 2,
+    MPSImageFeatureChannelFormatUnorm16     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))  = 2,
     
     /*! IEEE-754 16-bit floating-point value. "half precision" Representable normal range is +-[2**-14, 65504], 0, Infinity, NaN. 11 bits of precision + exponent. */
-    MPSImageFeatureChannelFormatFloat16     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))  = 3,
+    MPSImageFeatureChannelFormatFloat16     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))  = 3,
     
     /*! IEEE-754 32-bit floating-point value.  "single precision" (standard float type in C) 24 bits of precision + exponent */
-    MPSImageFeatureChannelFormatFloat32     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))  = 4,
+    MPSImageFeatureChannelFormatFloat32     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))  = 4,
     
     /*! Reserved for later expansion*/
-    MPSImageFeatureChannelFormat_reserved0  MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))  = 5,
+    MPSImageFeatureChannelFormat_reserved0  MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))  = 5,
 
     /* Always last */
-    MPSImageFeatureChannelFormatCount        MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+    MPSImageFeatureChannelFormatCount        MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 }
 #if defined(DOXYGEN)
     MPSImageFeatureChannelFormat
@@ -229,28 +229,28 @@
     typedef NS_ENUM(uint32_t, MPSDataType)
 #endif
 {
-    MPSDataTypeInvalid MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) MPS_SWIFT_NAME(invalid) = 0,
+    MPSDataTypeInvalid MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) MPS_SWIFT_NAME(invalid) = 0,
     
-    MPSDataTypeFloatBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = 0x10000000,
-    MPSDataTypeFloat32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MPSDataTypeFloatBit | 32,
-    MPSDataTypeFloat16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = MPSDataTypeFloatBit | 16,
+    MPSDataTypeFloatBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = 0x10000000,
+    MPSDataTypeFloat32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = MPSDataTypeFloatBit | 32,
+    MPSDataTypeFloat16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) = MPSDataTypeFloatBit | 16,
     
     // signed integers
-    MPSDataTypeSignedBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = 0x20000000,
+    MPSDataTypeSignedBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = 0x20000000,
     MPSDataTypeIntBit DEPRECATED_ATTRIBUTE = MPSDataTypeSignedBit,
-    MPSDataTypeInt8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = MPSDataTypeSignedBit | 8,
-    MPSDataTypeInt16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = MPSDataTypeSignedBit | 16,
-    MPSDataTypeInt32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = MPSDataTypeSignedBit | 32,
+    MPSDataTypeInt8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))   = MPSDataTypeSignedBit | 8,
+    MPSDataTypeInt16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))   = MPSDataTypeSignedBit | 16,
+    MPSDataTypeInt32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))   = MPSDataTypeSignedBit | 32,
 
     // unsigned integers. Range: [0, UTYPE_MAX]
-    MPSDataTypeUInt8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = 8,
-    MPSDataTypeUInt16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = 16,
-    MPSDataTypeUInt32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = 32,
+    MPSDataTypeUInt8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))   = 8,
+    MPSDataTypeUInt16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))   = 16,
+    MPSDataTypeUInt32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))   = 32,
 
     // unsigned normalized  (see for example Metal's unorm8 and unorm16 pixel formats). Range: [0, 1.0]
-    MPSDataTypeNormalizedBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))   = 0x40000000,
-    MPSDataTypeUnorm1   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = MPSDataTypeNormalizedBit | 1,
-    MPSDataTypeUnorm8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = MPSDataTypeNormalizedBit | 8,
+    MPSDataTypeNormalizedBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))   = 0x40000000,
+    MPSDataTypeUnorm1   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) = MPSDataTypeNormalizedBit | 1,
+    MPSDataTypeUnorm8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) = MPSDataTypeNormalizedBit | 8,
 }
 #if defined(DOXYGEN)
     MPSDataType
@@ -272,17 +272,17 @@
     typedef NS_OPTIONS(NSUInteger, MPSAliasingStrategy)
 #endif
     {
-        MPSAliasingStrategyDefault  MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) MPS_SWIFT_NAME( default ) = 0,
+        MPSAliasingStrategyDefault  MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) MPS_SWIFT_NAME( default ) = 0,
 
         /* should new object alias the old one? */
         MPSAliasingStrategyDontCare = MPSAliasingStrategyDefault,
-        MPSAliasingStrategyShallAlias MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 1UL << 0,
-        MPSAliasingStrategyShallNotAlias MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 1UL << 1,
+        MPSAliasingStrategyShallAlias MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) = 1UL << 0,
+        MPSAliasingStrategyShallNotAlias MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) = 1UL << 1,
         MPSAliasingStrategyAliasingReserved = MPSAliasingStrategyShallAlias | MPSAliasingStrategyShallNotAlias,
 
         /* If they don't alias, should new object use temporary memory or not? */
-        MPSAliasingStrategyPreferTemporaryMemory MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 1UL << 2,                                ///< The view must alias the original.  Typical usage for views used for destination slicing.
-        MPSAliasingStrategyPreferNonTemporaryMemory MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 1UL << 3,                                ///< The view must alias the original.  Typical usage for views used for destination slicing.
+        MPSAliasingStrategyPreferTemporaryMemory MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) = 1UL << 2,                                ///< The view must alias the original.  Typical usage for views used for destination slicing.
+        MPSAliasingStrategyPreferNonTemporaryMemory MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) = 1UL << 3,                                ///< The view must alias the original.  Typical usage for views used for destination slicing.
     }
 #if defined(DOXYGEN)
     MPSAliasingStrategy
@@ -400,7 +400,7 @@
  *              This is the default clipping rectangle or the input extent for MPSKernels.
  */
 extern const MTLRegion  MPSRectNoClip
-    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
     
 /*! @abstract   A way of extending a NSCoder to enable the setting of MTLDevice for unarchived objects
  *  @discussion When a object is initialized by a NSCoder, it calls -initWithCoder:, which is 
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2019-07-25 17:55:28.000000000 -0400
@@ -25,7 +25,7 @@
  *  @abstract   A MPSImageDescriptor object describes a attributes of MPSImage and is used to
  *              create one (see MPSImage discussion below)
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSImageDescriptor : NSObject <NSCopying>
 /*! @property   width
  *  @abstract   The width of the CNN image.
@@ -102,7 +102,7 @@
                                                      usage: (MTLTextureUsage)usage;
 
 -(nonnull instancetype) copyWithZone: (NSZone* __nullable) zone
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 @end
 
 @class MPSKernel;
@@ -135,15 +135,15 @@
  *  @return         The number of different images in the batch
  */
 NSUInteger MPSImageBatchIncrementReadCount( MPSImageBatch * __nonnull batch, NSInteger amount )
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract Call [MTLBlitEncoder synchronizeResource:] on unique resources*/
 void MPSImageBatchSynchronize( MPSImageBatch * __nonnull batch, __nonnull id <MTLCommandBuffer> cmdBuf )
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract Call [MTLBlitEncoder resourceSize] on unique resources and return sum */
 NSUInteger MPSImageBatchResourceSize( MPSImageBatch * __nonnull batch )
-    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*! @abstract   Iterate over unique images in the batch
  *  @discussion This function looks only at image address to determine uniqueness.
@@ -157,7 +157,7 @@
  *  @return     The value returned by the iterator block for the last image on which it ran */
 NSInteger MPSImageBatchIterate( MPSImageBatch * __nonnull batch,
                                 NSInteger (^__nonnull iteratorBlock)( MPSImage * __nonnull image, NSUInteger index ) )
-    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /*! @abstract       A class  that allocates new MPSImage or MPSTemporaryImage
  *  @discussion     Sometimes it is prohibitively costly for MPS to figure out how
@@ -279,13 +279,13 @@
     typedef NS_ENUM(NSUInteger, MPSPurgeableState)
 #endif
 {
-    MPSPurgeableStateAllocationDeferred MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) MPS_SWIFT_NAME(allocationDeferred) = 0,                // The buffer hasn't been allocated yet. Attempts to set purgeability will be ignored.
-    MPSPurgeableStateKeepCurrent        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateKeepCurrent,
+    MPSPurgeableStateAllocationDeferred MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) MPS_SWIFT_NAME(allocationDeferred) = 0,                // The buffer hasn't been allocated yet. Attempts to set purgeability will be ignored.
+    MPSPurgeableStateKeepCurrent        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = MTLPurgeableStateKeepCurrent,
     
-    MPSPurgeableStateNonVolatile        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateNonVolatile,
-    MPSPurgeableStateVolatile           MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateVolatile,
-    MPSPurgeableStateEmpty              MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateEmpty,
-} API_AVAILABLE(macos(10.11), ios(8.0))
+    MPSPurgeableStateNonVolatile        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = MTLPurgeableStateNonVolatile,
+    MPSPurgeableStateVolatile           MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = MTLPurgeableStateVolatile,
+    MPSPurgeableStateEmpty              MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = MTLPurgeableStateEmpty,
+} NS_ENUM_AVAILABLE(10_11, 8_0)
 #if defined(DOXYGEN)
     MPSPurgeableState
 #endif
@@ -298,10 +298,10 @@
 #endif
 {
     // output as order [imageNum][imageHeight][imageWidth][numberOfFeatureChannels]
-    MPSDataLayoutHeightxWidthxFeatureChannels MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(HeightxWidthxFeatureChannels) = 0,
+    MPSDataLayoutHeightxWidthxFeatureChannels MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(HeightxWidthxFeatureChannels) = 0,
     // output as order [imageNum][numberOfFeatureChannels][imageHeight][imageWidth]
-    MPSDataLayoutFeatureChannelsxHeightxWidth MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = 1,
-} API_AVAILABLE(macos(10.13), ios(11.0))
+    MPSDataLayoutFeatureChannelsxHeightxWidth MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) = 1,
+} NS_ENUM_AVAILABLE(10_13, 11_0)
 #if defined(DOXYGEN)
     MPSDataLayout
 #endif
@@ -385,7 +385,7 @@
  *              Most MPSImages of 4 or fewer feature channels can generate quicklooks output in
  *              Xcode for easy visualization of image data in the object. MPSTemporaryImages can not.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSImage :  NSObject
 
 /*!     Get a well known MPSImageAllocator that makes MPSImages */
@@ -626,7 +626,7 @@
  *                  it is a sub-image or sub-batch (.parent is not nil).
  */
 -(NSUInteger)  resourceSize
-    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*! @abstract       Set (or query) the purgeability state of a MPSImage
  *  @discussion     Usage is per [MTLResource setPurgeableState:], except that the MTLTexture might be
@@ -657,7 +657,7 @@
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 /*! @abstract       Set the values inside MPSImage with the Buffer passed in.
@@ -682,7 +682,7 @@
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*! @abstract       Set the values inside MPSImage with the Buffer passed in.
  *  @param          dataBytes                    The array allocated by the user to be used to put data from MPSImage, the length should be
@@ -710,7 +710,7 @@
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+        MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 
 /*!
@@ -747,7 +747,7 @@
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*!
  *  @method         writeBytes
@@ -780,7 +780,7 @@
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 /*!
@@ -797,7 +797,7 @@
 -(void) readBytes: (void * __nonnull)dataBytes
        dataLayout: (MPSDataLayout)dataLayout
        imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 /*!
@@ -814,7 +814,7 @@
 -(void) writeBytes: (const void * __nonnull)dataBytes
         dataLayout: (MPSDataLayout)dataLayout
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*! @abstract   Flush the underlying MTLTexture from the device's caches, and invalidate any CPU caches if needed.
  *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the image's MTLTexture, if any.
@@ -823,7 +823,7 @@
  *              It is more efficient to use this method than to attempt to do this yourself with the texture property.
  *  @param      commandBuffer       The commandbuffer on which to synchronize   */
 -(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 @end
@@ -925,7 +925,7 @@
  *
  *              MPSTemporaryImages can otherwise be used wherever MPSImages are used.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSTemporaryImage : MPSImage
 
 /*!     Get a well known MPSImageAllocator that makes MPSTemporaryImages */
@@ -991,7 +991,7 @@
 +(nonnull instancetype) temporaryImageWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                       textureDescriptor: (const MTLTextureDescriptor * __nonnull) textureDescriptor
                                         featureChannels: (NSUInteger) featureChannels
-                            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract       Help MPS decide which allocations to make ahead of time
  *  @discussion     The texture cache that underlies the MPSTemporaryImage can automatically allocate new storage as
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernel.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernel.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernel.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernel.h	2019-07-25 17:56:55.000000000 -0400
@@ -78,7 +78,7 @@
  *              to add this method.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), macCatalyst(13.0), tvos(9.0))
 @interface MPSKernel  : NSObject <NSCopying, NSSecureCoding>
 
 /****************
@@ -161,7 +161,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 @end
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2019-07-25 17:55:28.000000000 -0400
@@ -16,7 +16,7 @@
 
 /*! @class MPSKeyedUnarchiver
  *  @abstract A NSKeyedArchiver that supports the MPSDeviceProvider protocol for MPSKernel decoding */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSKeyedUnarchiver : NSKeyedUnarchiver <MPSDeviceProvider>
 
 /* Common NSKeyedUnarchiver methods */
@@ -24,18 +24,18 @@
                                 fromData:(NSData * __nonnull)data
                                   device: (__nonnull id <MTLDevice>) device
                                    error:(NSError * __nullable * __nullable)error
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 + (nullable id)unarchivedObjectOfClass:(__nonnull Class)cls
                               fromData:(NSData * __nonnull)data
                                 device: (__nonnull id <MTLDevice>) device
                                  error:(NSError * __nullable * __nullable)error
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 - (nonnull instancetype)initForReadingFromData: (NSData * __nonnull)data
                                         device: (__nonnull id <MTLDevice>) device
                                          error: (NSError * __nullable * __nullable)error
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*! @abstract   Reports which device to use for unarchiving MPSKernels */
 -(__nonnull id <MTLDevice>) mpsMTLDevice;
@@ -56,27 +56,27 @@
 + (nullable id)unarchiveObjectWithData: (NSData * __nonnull)data NS_UNAVAILABLE;
 + (nullable id)unarchiveObjectWithData: (NSData *__nonnull)data
                                 device: (__nonnull id <MTLDevice>) device
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(macCatalyst);
 + (nullable id)unarchiveTopLevelObjectWithData:(NSData *__nonnull)data
                                          error:(NSError * __nullable * __nullable)error NS_UNAVAILABLE;
 + (nullable id)unarchiveTopLevelObjectWithData:(NSData *__nonnull)data
                                         device: (__nonnull id <MTLDevice>) device
                                          error:(NSError * __nullable * __nullable)error
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 + (nullable id)unarchiveObjectWithFile:(NSString * __nonnull)path NS_UNAVAILABLE;
 - (nonnull instancetype)initForReadingWithData:(NSData * __nonnull)data NS_UNAVAILABLE;
 
 + (nullable id)unarchiveObjectWithFile:(NSString * __nonnull)path
                                 device: (__nonnull id <MTLDevice>) device
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 - (nullable instancetype)initWithDevice: (__nonnull id <MTLDevice>) device
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 - (nonnull instancetype)initForReadingWithData:(NSData * __nonnull)data
                                         device: (__nonnull id <MTLDevice>) device
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 @end
     
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h	2019-07-25 17:47:28.000000000 -0400
@@ -18,7 +18,7 @@
  *              an array of 2-dimensional matrices.  All storage is assumed to be in
  *              "matrix-major".  See the description for MPSMatrix for further details.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSMatrixDescriptor: NSObject
 
 /*! @property   rows
@@ -34,7 +34,7 @@
 /*! @property   matrices
  *  @discussion The number of matrices.
  */
-@property (readonly, nonatomic) NSUInteger matrices MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+@property (readonly, nonatomic) NSUInteger matrices MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*! @property   dataType
  *  @discussion The type of the data which makes up the values of the matrix.
@@ -51,7 +51,7 @@
  *  @discussion The stride, in bytes, between corresponding elements of
  *              consecutive matrices.  Must be a multiple of rowBytes.
  */
-@property (readonly, nonatomic) NSUInteger matrixBytes MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+@property (readonly, nonatomic) NSUInteger matrixBytes MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Create a MPSMatrixDescriptor with the specified dimensions and data type.
@@ -76,13 +76,13 @@
                                                 rowBytes: (NSUInteger)              rowBytes
                                                 dataType: (MPSDataType)             dataType
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use matrixDescriptorWithRows:columns:rowBytes:dataType instead.",
-                                      ios(10.0, 11.0), tvos(10.0, 11.0)) MPS_UNAVAILABLE(uikitformac);
+                                      ios(10.0, 11.0), tvos(10.0, 11.0)) MPS_UNAVAILABLE(macCatalyst);
 
 +(__nonnull instancetype) matrixDescriptorWithRows: (NSUInteger)              rows
                                            columns: (NSUInteger)              columns
                                           rowBytes: (NSUInteger)              rowBytes
                                           dataType: (MPSDataType)             dataType
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 /*!
  *  @abstract   Create a MPSMatrixDescriptor with the specified dimensions and data type.
  *
@@ -111,7 +111,7 @@
                                           rowBytes: (NSUInteger)              rowBytes
                                        matrixBytes: (NSUInteger)              matrixBytes
                                           dataType: (MPSDataType)             dataType
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 /*!
  *  @abstract   Return the recommended row stride, in bytes, for a given number of
  *              columns.
@@ -130,11 +130,11 @@
 +(size_t) rowBytesFromColumns: (NSUInteger) columns
                      dataType: (MPSDataType) dataType
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use rowBytesForColumns:dataType instead.",
-                                      ios(10.0, 11.0), tvos(10.0, 11.0)) MPS_UNAVAILABLE(uikitformac);
+                                      ios(10.0, 11.0), tvos(10.0, 11.0)) MPS_UNAVAILABLE(macCatalyst);
 
 +(size_t) rowBytesForColumns:   (NSUInteger) columns
                     dataType:   (MPSDataType) dataType
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 @end // MPSMatrixDescriptor
 
 /*!
@@ -146,7 +146,7 @@
  *              an array of 1-dimensional vectors.  All vectors are stored as
  *              contiguous arrays of data.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSVectorDescriptor: NSObject
 
 /*! @property   length
@@ -242,7 +242,7 @@
  *
  *               Where matrixBytes is a multiple of rowBytes at least equal to rows * rowBytes.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSMatrix: NSObject
 
 /*! @property   device
@@ -263,7 +263,7 @@
 /*! @property   matrices
  *  @discussion The number of matrices in the MPSMatrix.
  */
-@property (readonly, nonatomic) NSUInteger matrices MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+@property (readonly, nonatomic) NSUInteger matrices MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*! @property   dataType
  *  @discussion The type of the MPSMatrix data.
@@ -280,7 +280,7 @@
  *  @discussion The stride, in bytes, between corresponding elements of
  *              consecutive matrices.
  */
-@property (readonly, nonatomic) NSUInteger matrixBytes MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+@property (readonly, nonatomic) NSUInteger matrixBytes MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*! @property   data
  *  @discussion An MTLBuffer to store the data.
@@ -323,7 +323,7 @@
 -(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
                                 offset: (NSUInteger) offset
                             descriptor: (nonnull MPSMatrixDescriptor*) descriptor
-MPS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13));
+MPS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13));
 
 /*! @abstract   Initialize a MPSMatrix object with a descriptor. Allocate the buffer.
  *  @param      device      The device with which it will be used
@@ -351,7 +351,7 @@
  *              It is more efficient to use this method than to attempt to do this yourself with the data property.
  *  @param      commandBuffer       The commandbuffer on which to synchronize   */
 -(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract       Get the number of bytes used to allocate underyling MTLResources
  *  @discussion     This is the size of the backing store of underlying MTLResources.
@@ -373,7 +373,7 @@
  *                  such cases, 0 will be returned.
  */
 -(NSUInteger)  resourceSize
-MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 @end // MPSMatrix
 
@@ -386,7 +386,7 @@
  *              for its values.  Some MPSMatrixKernel objects operate on MPSVector objects
  *              for convenience.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSVector: NSObject
 
 /*! @property   device
@@ -455,7 +455,7 @@
 -(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
                                 offset: (NSUInteger) offset
                             descriptor: (nonnull MPSVectorDescriptor*) descriptor
-MPS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13));
+MPS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13));
 
 /*! @abstract   Initialize a lazily backed MPSVector object with a descriptor
  *  @param      device      The device with which it will be used
@@ -469,7 +469,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                             descriptor: (MPSVectorDescriptor * __nonnull) descriptor
-MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*
  * Use the above initialization methods instead.
@@ -484,7 +484,7 @@
  *              It is more efficient to use this method than to attempt to do this yourself with the data property.
  *  @param      commandBuffer       The commandbuffer on which to synchronize   */
 -(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract       Get the number of bytes used to allocate underyling MTLResources
  *  @discussion     This is the size of the backing store of underlying MTLResources.
@@ -506,7 +506,7 @@
  *                  such cases, 0 will be returned.
  */
 -(NSUInteger)  resourceSize
-MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 @end // MPSVector
 
@@ -514,7 +514,7 @@
  *  @discussion It may alias one or more other MPSTemporaryMatrices. Undesired data destruction
  *              due to aliasing is avoided using the readCount property.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSTemporaryMatrix : MPSMatrix
 
 /*!
@@ -584,7 +584,7 @@
  *  @discussion It may alias one or more other MPSTemporaryVector objects. Undesired data destruction
  *              due to aliasing is avoided using the readCount property.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSTemporaryVector : MPSVector
 /*!
  *  @abstract   Initialize a MPSTemporaryVector for use on a MTLCommandBuffer
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h	2019-07-25 17:47:35.000000000 -0400
@@ -23,7 +23,7 @@
  *  @dependency This depends on Metal.framework
  *  @abstract   A MPSNDArrayDescriptor object describes a attributes of MPSNDArray and is used to
  *              create one (see MPSNDArray discussion below) */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArrayDescriptor : NSObject
 
 /*! @abstract  Data Type of the MPSNDArray elements
@@ -210,7 +210,7 @@
  *              to force a physical repacking use MPSAliasingStrategyShallNotAlias. To avoid confusion with aliased NDArrays
  *              the parent property is provided.  MPSNDArrays that alias share a common ancestor.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArray : NSObject
 
 /*!     Get a well known <MPSNDArrayAllocator> that makes standard MTLBuffers */
@@ -411,7 +411,7 @@
  *              are not read or written to by the CPU or needed in other command buffers should be
  *              MPSTemporaryNDArray. This will greatly reduce time spent allocating new memory, reduce memory usage
  *              and help improve memory locality. */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSTemporaryNDArray : MPSNDArray
 
 /*!     Get a well known <MPSNDArrayAllocator> that makes temporary MTLBuffers */
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2019-07-25 17:55:28.000000000 -0400
@@ -19,7 +19,7 @@
 @class MPSKernel;
 @class MPSImageDescriptor;
     
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSStateResourceList : NSObject
 /*! @abstract Init an empty autoreleased resource list */
 +(nonnull instancetype) resourceList;
@@ -62,9 +62,9 @@
     typedef NS_ENUM(NSUInteger, MPSStateResourceType)
 #endif
     {
-        MPSStateResourceTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(none)  = 0,
-        MPSStateResourceTypeBuffer          MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  = 1,
-        MPSStateResourceTypeTexture         MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  = 2,
+        MPSStateResourceTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) MPS_SWIFT_NAME(none)  = 0,
+        MPSStateResourceTypeBuffer          MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))  = 1,
+        MPSStateResourceTypeTexture         MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))  = 2,
     }
 #if defined(DOXYGEN)
     MPSStateResourceType
@@ -137,7 +137,7 @@
  *                  blit encoder, -synchronizeResource: can not encounter this problem because temporary
  *                  images and states live in GPU private memory and can not be read by the CPU.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSState : NSObject
 
 /******************************
@@ -180,13 +180,13 @@
  *  @param          resourceList The list of resources to create. */
 -(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
                           resourceList: (MPSStateResourceList * __nonnull) resourceList
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract       Initialize a temporary state to hold a number of textures and buffers
  *  @discussion     The textures occur first in sequence*/
  +(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                                             resourceList: (MPSStateResourceList * __nonnull) resourceList
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
  
 /*! @abstract Create a state object with a list of MTLResources
  *  @discussion     Because MPS prefers deferred allocation of resources
@@ -318,7 +318,7 @@
  *              resources (these are all MTLStorageModePrivate), nothing is done.
  *  @param      commandBuffer       The commandbuffer on which to synchronize   */
 -(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract       Get the number of bytes used to allocate underyling MTLResources
  *  @discussion     This is the size of the backing store of underlying MTLResources.
@@ -341,7 +341,7 @@
  *                  which case 0 will be returned.
  */
 -(NSUInteger)  resourceSize
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 /*! @abstract       Determine padding and sizing of result images
@@ -455,7 +455,7 @@
  */
 @property (readonly, nonatomic, retain, nullable) id <MTLResource> resource
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -resourceAtIndex:allocateMemory: instead",
-        macos(10.13, 10.13.4), ios(11.0,12.0), tvos(11.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+        macos(10.13, 10.13.4), ios(11.0,12.0), tvos(11.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 
 @end
@@ -478,15 +478,15 @@
  *  @return  The number of different objects in the batch
  */
 NSUInteger MPSStateBatchIncrementReadCount( MPSStateBatch * __nullable batch, NSInteger amount )
-     MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+     MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
     
 /*! @abstract Call [MTLBlitEncoder synchronizeResource:] on unique resources */
 void MPSStateBatchSynchronize( MPSStateBatch * __nonnull batch, __nonnull id <MTLCommandBuffer> cmdBuf )
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract Call [MTLBlitEncoder resourceSize] on unique resources */
 NSUInteger MPSStateBatchResourceSize( MPSStateBatch * __nullable batch )
-    MPS_AVAILABLE_STARTING( macos(10.14.0), ios(12.0), uikitformac(13.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING( macos(10.14.0), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 #ifdef __cplusplus
 }

```