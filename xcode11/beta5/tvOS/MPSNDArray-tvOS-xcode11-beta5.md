#MPSNDArray.framework

``` diff
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h	2019-07-25 17:56:57.000000000 -0400
@@ -20,7 +20,7 @@
  *          MPSNDArrayGather* gather = [[MPSNDArrayGather alloc] initWithDevice: device];
  *          MPSNDArrayGatherGradientState* state = [gather resultStateForSourceArrays:...];
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArrayGatherGradientState : MPSNDArrayGradientState
 @end
 
@@ -39,7 +39,7 @@
  *                      result[i] = source[indices[i]]; 0 <= i < number of indices
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface MPSNDArrayGather : MPSNDArrayBinaryKernel
 
 /*! @property  axis
@@ -58,7 +58,7 @@
  *  @abstract   Applies the gradient operation corresponding to a forward gather operation.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface MPSNDArrayGatherGradient : MPSNDArrayBinaryPrimaryGradientKernel
 
 @end    // MPSNDArrayGatherGradient
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h	2019-07-25 17:56:57.000000000 -0400
@@ -20,7 +20,7 @@
  *          Gradient states must be created with [MPSCNNKernel resultStateForSourceImage:sourceStates:destinationImage:]
  *          or analogous interfaces.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArrayGradientState : MPSState
 
 @end
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h	2019-07-25 17:47:37.000000000 -0400
@@ -15,7 +15,7 @@
 #include <MPSNDArray/MPSNDArrayTypes.h>
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArrayMultiaryBase : MPSKernel
 
 /*! @abstract   Read offsets to use when addressing a source NDArray
@@ -101,7 +101,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArrayMultiaryKernel : MPSNDArrayMultiaryBase
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
@@ -161,7 +161,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArrayMultiaryGradientKernel : MPSNDArrayMultiaryBase
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
@@ -204,7 +204,7 @@
 
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArrayUnaryKernel : MPSNDArrayMultiaryKernel
 
 /*! @property  offsets
@@ -299,7 +299,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArrayUnaryGradientKernel : MPSNDArrayMultiaryGradientKernel
 
 //RFC:  While this design is nice as it allows the same set of source arrays to
@@ -338,7 +338,7 @@
 
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNDArrayBinaryKernel : MPSNDArrayMultiaryKernel
 
 /*! @property  primaryOffsets
@@ -484,7 +484,7 @@
  *  @dependency This depends on Metal.framework.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface MPSNDArrayBinaryPrimaryGradientKernel : MPSNDArrayMultiaryGradientKernel
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
@@ -520,7 +520,7 @@
  *  @dependency This depends on Metal.framework.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface MPSNDArrayBinarySecondaryGradientKernel : MPSNDArrayMultiaryGradientKernel
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayMatrixMultiplication.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayMatrixMultiplication.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayMatrixMultiplication.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayMatrixMultiplication.h	2019-07-25 17:56:57.000000000 -0400
@@ -33,7 +33,7 @@
  *              If an input's 3rd or 4th dimension is 1 its data will be broadcast as
  *              appropriate to the remaining input's 3rd or 4th dimension respectively.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface MPSNDArrayMatrixMultiplication : MPSNDArrayMultiaryKernel
 
 /*! @property   alpha
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h	2019-07-25 17:56:57.000000000 -0400
@@ -19,7 +19,7 @@
  *  @abstract   Extracts a subset of the source array using the specified slice strides.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface MPSNDArrayStridedSlice : MPSNDArrayUnaryKernel
 
 /*! @property  strides
@@ -37,7 +37,7 @@
  *  @abstract   Perform the gradient operation corresponding to a strided slice.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface MPSNDArrayStridedSliceGradient : MPSNDArrayUnaryGradientKernel
 
 @end    // MPSNDArrayStridedSliceGradient

```