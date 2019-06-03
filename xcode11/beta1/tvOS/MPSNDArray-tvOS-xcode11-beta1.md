#MPSNDArray.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArray.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArray.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArray.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArray.h	2019-06-02 01:37:59.000000000 -0400
@@ -0,0 +1,12 @@
+/*!
+ *  @header MPSNDArray.h
+ *  @framework MPSNDArray
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#import <MPSNDArray/MPSNDArrayKernel.h>
+#import <MPSNDArray/MPSNDArrayGradientState.h>
+#import <MPSNDArray/MPSNDArrayMatrixMultiplication.h>
+#import <MPSNDArray/MPSNDArrayStridedSlice.h>
+#import <MPSNDArray/MPSNDArrayGather.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h	2019-06-02 01:41:24.000000000 -0400
@@ -0,0 +1,66 @@
+//
+//  MPSNDArrayGather.h
+//  MPSNDArray
+//
+//  Created by Justin Voo on 1/22/19.
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#ifndef MPSNDArrayGather_h
+#define MPSNDArrayGather_h
+
+#import <MPSNDArray/MPSNDArrayKernel.h>
+#import <MPSNDArray/MPSNDArrayGradientState.h>
+
+/*! @class  A state created to record a MPSNDArrayGather kernel properties
+ *          at the time an -encode call was made.
+ *
+ *          Must be created with the appropriate MPSNDArray kernel method, for example:
+ *
+ *          MPSNDArrayGather* gather = [[MPSNDArrayGather alloc] initWithDevice: device];
+ *          MPSNDArrayGatherGradientState* state = [gather resultStateForSourceArrays:...];
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArrayGatherGradientState : MPSNDArrayGradientState
+@end
+
+/*!
+ *  @class      MPSNDArrayGather
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ *  @abstract   Applies a gather operation along a given axis.  The encoded primary source array
+ *              contains the data and the secondary array is a 1-D MPSNDArray containing the
+ *              indices.
+ *
+ *                  For each dimension other than axis
+ *                      result[i] = source[i]; 0 <= i < array slice length along dimension
+ *                  Along the specified axis
+ *                      result[i] = source[indices[i]]; 0 <= i < number of indices
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface MPSNDArrayGather : MPSNDArrayBinaryKernel
+
+/*! @property  axis
+ *  @abstract  The axis along which to apply the gather operation.
+ *              Defaults to zero.
+ */
+@property (readwrite, nonatomic)  NSUInteger axis;
+
+@end    // MPSNDArrayGather
+
+/*!
+ *  @class      MPSNDArrayGatherGradient
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ *  @abstract   Applies the gradient operation corresponding to a forward gather operation.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface MPSNDArrayGatherGradient : MPSNDArrayBinaryPrimaryGradientKernel
+
+@end    // MPSNDArrayGatherGradient
+
+#endif /* MPSNDArrayGather_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h	2019-06-02 01:41:24.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  MPSNDArrayGradientState.h
+//  MPS
+//
+//  Created by Dhruv Saksena on 1/3/19.
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#ifndef MPSNDArrayGradientState_h
+#define MPSNDArrayGradientState_h
+
+#include <MPSCore/MPSState.h>
+
+@class MPSNDArrayMultiaryKernel;
+@class MPSNDArrayMultiaryGradientKernel;
+
+/*! @class  A state created to record a MPSCNNKernel properties
+ *          at the time an -encode call was made. The contents are opaque.
+ *
+ *          Gradient states must be created with [MPSCNNKernel resultStateForSourceImage:sourceStates:destinationImage:]
+ *          or analogous interfaces.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArrayGradientState : MPSState
+
+@end
+
+
+#endif /* MPSNDArrayGradientState_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h	2019-06-01 16:49:34.000000000 -0400
@@ -0,0 +1,555 @@
+//
+//  MPSNDArrayMultiaryKernel.h
+//  MPSNDArray
+//
+//  Created by Ian Ollmann on 12/20/18.
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#ifndef MPSNDArrayKernel_h
+#define MPSNDArrayKernel_h
+
+#include <MPSCore/MPSKernel.h>
+#include <MPSCore/MPSNDArray.h>
+#include <MPSCore/MPSState.h>
+#include <MPSNDArray/MPSNDArrayTypes.h>
+
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArrayMultiaryBase : MPSKernel
+
+/*! @abstract   Read offsets to use when addressing a source NDArray
+ *  @discussion The coordinate of the position read from this source array which is
+ *              used to calculate the result value at [0,0,0,....]
+ *              If the position read is actually a contiguous region (e.g. the area covered by
+ *              a convolution kernel) then this is the center of that region, rounded down, for
+ *              each dimension.
+ *  @param      sourceIndex   The index of the source MPSNDArray to which the list of offsets is applied */
+-(MPSNDArrayOffsets) offsetsAtSourceIndex: (NSUInteger) sourceIndex;
+
+/*! @abstract   The edge mode used for each source NDArray
+ *  @param      sourceIndex   The index of the source image
+ *  @return     The MPSImageEdgeMode for that image */
+-(MPSImageEdgeMode) edgeModeAtSourceIndex: (NSUInteger) sourceIndex;
+
+/*! @abstract   Get the diameters of the point spread function (PSF) in each dimension
+ *  @param      sourceIndex     The MPSNDArrayMultiaryKernel source NDArray to which the kernel will be applied
+ *  @return     A list of kernel diameters in each dimension */
+-(MPSNDArraySizes) kernelSizesForSourceIndex: (NSUInteger) sourceIndex;
+
+/*! @abstract   Return the downsampling ratio for the kernel in each dimension
+ *  @discussion If the filter is a "backwards" filter such as a gradient filter
+ *              or convolution transpose, then this is the upsampling ratio and
+ *              zeros are inserted in the result.
+ *  @param      sourceIndex The index of the source for which the strides apply
+ *  @return     The strides from one destination sample to the next in each
+ *              dimension of the corresponding source NDArray   */
+-(MPSNDArrayOffsets) stridesForSourceIndex: (NSUInteger) sourceIndex;
+
+/*! @abstract   Get the kernel dilation rate for each dimension
+ *  @param      sourceIndex The index of the source image for which this applies
+ *  @return     The kernel dilation rate for each dimension. */
+-(MPSNDArraySizes) dilationRatesForSourceIndex: (NSUInteger) sourceIndex;
+
+/*! @abstract   Method to allocate the result image for -encodeToCommandBuffer:sourceImage:
+ *  @discussion Default: MPSTemporaryImage.defaultAllocator  */
+@property (readwrite, nonatomic, retain, nonnull) id <MPSNDArrayAllocator> destinationArrayAllocator;
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+
+/*! @abstract   Initialize a MPSNDArrayMultiaryKernel
+ *  @param      device  The device on which the kernel will run
+ *  @param      count   The maximum number of NDArrays read by the kernel
+ *  @return     A valid MPSNDArrayMultiaryKernel, or nil if allocation failure. */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) count NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract   Initialize a MPSNDArrayMultiaryKernel from a NSCoder
+ *  @param      coder   The NSCoder that contains the serialized object
+ *  @param      device  The device on which the kernel will run
+ *  @return     A valid MPSNDArrayMultiaryKernel, or nil if allocation failure. */
+-(nonnull instancetype) initWithCoder: (NSCoder*__nonnull) coder
+                               device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract   Initialize a MPSNDArrayMultiaryKernel from a NSCoder
+ *  @param      coder   The NSCoder that contains the serialized object */
+-(void) encodeWithCoder: (NSCoder * __nonnull) coder;
+
+/*! @abstract   Create a copy with
+ *  @param      zone    The NSZone in which to allocate the MPSNDArrayMultiaryKernel object
+ *  @param      device  The device on which the new kernel will run. Pass nil for same device.
+ *  @return     A valid MPSNDArrayMultiaryKernel, or nil if allocation failure. */
+-(nonnull instancetype) copyWithZone: (NSZone*__nullable) zone
+                              device: (nullable id <MTLDevice>) device;
+
+-(MPSState * __nullable) resultStateForSourceArrays: (NSArray <MPSNDArray *> * __nonnull) sourceArrays
+                                       sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                   destinationArray: (MPSNDArray *__nonnull) destinationArray;
+
+/*! @abstract   Return a descriptor suitable for allocating a NSArray to receive the result
+ *  @discussion The object properties (kernelSize, offsets, edgeMode, etc.) should be properly
+ *              configured as if the -encode call was about to be made, before this method is
+ *              called. Those properties may affect the results.
+ *  @param      sources     The list of sources passed into the -encode call
+ *  @param      state       The source state object, if any passed to the -encode call
+ *  @return     a valid MPSNDArrayDescriptor that may be used to create a MPSNDArray to used to
+ *              hold the results of this kernel.    */
+-(MPSNDArrayDescriptor * __nonnull) destinationArrayDescriptorForSourceArrays: (NSArray <MPSNDArray*> * __nonnull)  sources
+                                                                  sourceState: (MPSState * __nullable) state;
+
+@end
+
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArrayMultiaryKernel : MPSNDArrayMultiaryBase
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) count NS_DESIGNATED_INITIALIZER;
+
+/* NSSecureCoding support */
+-(nonnull instancetype) initWithCoder: (NSCoder*__nonnull) coder
+                               device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+// Inference encode calls
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      sourceArrays    The list of sources for the filter in a NSArray.
+ *                              Ordering to be defined by subclass
+ *  @result     A newly allocated MPSNDArray that will contain the result of the calculation
+ *              when the command buffer completes successfully. */
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                   sourceArrays: (NSArray <MPSNDArray *> * __nonnull) sourceArrays;
+
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      sourceArrays    The list of sources for the filter in a NSArray.
+ *                              Ordering to be defined by subclass
+ *  @param      destination     The NDArray to receive the result */
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                 sourceArrays: (NSArray <MPSNDArray *> * __nonnull) sourceArrays
+             destinationArray: (MPSNDArray *__nonnull) destination;
+
+
+// Forward training encode calls
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      sourceArrays    The list of sources for the filter in a NSArray.
+ *                              Ordering to be defined by subclass
+ *  @param      outGradientState If non-nil, the address output gradient state is written to this address
+ *  @param      outputStateIsTemporary  If YES, the state if any will be allocated to contain temporary textures and buffers as needed
+ *  @result     A newly allocated MPSNDArray that will contain the result of the calculation
+ *              when the command buffer completes successfully. */
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                   sourceArrays: (NSArray <MPSNDArray *> * __nonnull) sourceArrays
+                                    resultState: (MPSState * __nullable * __nullable) outGradientState
+                         outputStateIsTemporary: (BOOL) outputStateIsTemporary;
+
+
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      sourceArrays    The list of sources for the filter in a NSArray.
+ *                              Ordering to be defined by subclass
+ *  @param      outGradientState The output gradient state to record the operation for later use by gradient
+ *  @param      destination     A destination array to contain the result of the calculation
+ *              when the command buffer completes successfully. */
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                 sourceArrays: (NSArray <MPSNDArray *> * __nonnull) sourceArrays
+                  resultState: (MPSState * __nullable) outGradientState
+             destinationArray: (MPSNDArray * __nonnull) destination;
+
+@end
+
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArrayMultiaryGradientKernel : MPSNDArrayMultiaryBase
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) count NS_UNAVAILABLE;
+
+/* NSSecureCoding support */
+-(nonnull instancetype) initWithCoder: (NSCoder*__nonnull) coder
+                               device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract   Initialize a MPSNDArrayMultiaryKernel
+ *  @param      device                The device on which the kernel will run
+ *  @param      count                 The maximum number of NDArrays read by the kernel
+ *  @param      sourceGradientIndex   The source index for which gradient will be calculated
+ *  @return     A valid MPSNDArrayMultiaryKernel, or nil if allocation failure. */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) count
+                   sourceGradientIndex: (NSUInteger) sourceGradientIndex NS_DESIGNATED_INITIALIZER;
+
+//RFC:  While this design is nice as it allows the same set of source arrays to
+//      be used for forward and gradient passees, it causes a problem for the
+//      getters and setters of properties like offset, kernel size, etc.
+//      There is currently no way to manually set this information for the gradient.
+//      This may not be viewed as a problem as this information is automatically
+//      set by the gradient state.
+
+// Gradient encode methods
+// Inference encode calls.
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                   sourceArrays: (NSArray <MPSNDArray *> * __nonnull) sources
+                                 sourceGradient: (MPSNDArray * __nonnull) gradient
+                                  gradientState: (MPSState * __nonnull) state;
+
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                 sourceArrays: (NSArray <MPSNDArray *> * __nonnull) sources
+               sourceGradient: (MPSNDArray * __nonnull) gradient
+                gradientState: (MPSState * __nonnull) state
+             destinationArray: (MPSNDArray *__nonnull) destination;
+
+@end
+
+
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArrayUnaryKernel : MPSNDArrayMultiaryKernel
+
+/*! @property  offsets
+ *  @abstract  The coordinate of the position read from this source array which is
+ *             used to calculate the result value at [0,0,0,....]
+ *             If the position read is actually a contiguous region (e.g. the area covered by
+ *             a convolution kernel) then this is the center of that region, rounded down, for
+ *             each dimension.
+ *             Default: 0,0,0...
+ */
+@property (readonly, nonatomic)  MPSNDArrayOffsets offsets;
+
+/*! @property  edgeMode
+ *  @abstract  The edge mode used for a source NDArray
+ *             Default: MPSImageEdgeModeZero
+ */
+@property (readonly, nonatomic)  MPSImageEdgeMode edgeMode;
+
+/*! @property  kernelSizes
+ *  @abstract  The diameters of the point spread function in each dimension for a source NDArray
+ *             Default: 1
+ */
+@property (readonly, nonatomic)  MPSNDArraySizes kernelSizes;
+
+/*! @property  kernelStrides
+ *  @abstract  If the filter is a "backwards" filter such as a gradient filter
+ *             or convolution transpose, then this is the upsampling ratio and
+ *             zeros are inserted in the result.
+ *             Default: 1
+ */
+@property (readonly, nonatomic)  MPSNDArrayOffsets strides;
+
+/*! @property  dilationRate
+ *  @abstract  The stride in each dimension from one PSF tap to an adjacent
+ *             PSF tap. Default: 1
+ */
+@property (readonly, nonatomic)  MPSNDArraySizes dilationRates;
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) count NS_UNAVAILABLE;
+
+/* NSSecureCoding support */
+-(nonnull instancetype) initWithCoder: (NSCoder*__nonnull) coder
+                               device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+// Inference encode calls
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      sourceArray     The source for the filter in an NSArray.
+ *  @result     A newly allocated MPSNDArray that will contain the result of the calculation
+ *              when the command buffer completes successfully. */
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                    sourceArray: (MPSNDArray *__nonnull) sourceArray;
+
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      sourceArray     The source for the filter in an NSArray.
+ *  @param      destination     The NDArray to receive the result */
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                  sourceArray: (MPSNDArray *__nonnull) sourceArray
+             destinationArray: (MPSNDArray *__nonnull) destination;
+
+
+// Forward training encode calls
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      sourceArray     The source for the filter in an NSArray.
+ *  @param      outGradientState If non-nil, the address output gradient state is written to this address
+ *  @param      outputStateIsTemporary  If YES, the state if any will be allocated to contain temporary textures and buffers as needed
+ *  @result     A newly allocated MPSNDArray that will contain the result of the calculation
+ *              when the command buffer completes successfully. */
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                    sourceArray: (MPSNDArray *__nonnull) sourceArray
+                                    resultState: (MPSState * __nullable * __nullable) outGradientState
+                         outputStateIsTemporary: (BOOL) outputStateIsTemporary;
+
+
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      sourceArray     The source for the filter in an NSArray.
+ *  @param      outGradientState The output gradient state to record the operation for later use by gradient
+ *  @param      destination     A destination array to contain the result of the calculation
+ *              when the command buffer completes successfully. */
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                  sourceArray: (MPSNDArray *__nonnull) sourceArray
+                  resultState: (MPSState * __nullable) outGradientState
+             destinationArray: (MPSNDArray * __nonnull) destination;
+
+@end
+
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArrayUnaryGradientKernel : MPSNDArrayMultiaryGradientKernel
+
+//RFC:  While this design is nice as it allows the same set of source arrays to
+//      be used for forward and gradient passees, it causes a problem for the
+//      getters and setters of properties like offset, kernel size, etc.
+//      There is currently no way to manually set this information for the gradient.
+//      This may not be viewed as a problem as this information is automatically
+//      set by the gradient state.
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) count
+                   sourceGradientIndex: (NSUInteger) sourceGradientIndex NS_UNAVAILABLE;
+
+/* NSSecureCoding support */
+-(nonnull instancetype) initWithCoder: (NSCoder*__nonnull) coder
+                               device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+// Gradient encode methods
+// Inference encode calls.
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                    sourceArray: (MPSNDArray *__nonnull) sourceArray
+                                 sourceGradient: (MPSNDArray * __nonnull) gradient
+                                  gradientState: (MPSState * __nonnull) state;
+
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                  sourceArray: (MPSNDArray *__nonnull) sourceArray
+               sourceGradient: (MPSNDArray * __nonnull) gradient
+                gradientState: (MPSState * __nonnull) state
+             destinationArray: (MPSNDArray *__nonnull) destination;
+
+@end
+
+
+
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArrayBinaryKernel : MPSNDArrayMultiaryKernel
+
+/*! @property  primaryOffsets
+ *  @abstract  The coordinate of the position read from this source array which is
+ *             used to calculate the result value at [0,0,0,....]
+ *             If the position read is actually a contiguous region (e.g. the area covered by
+ *             a convolution kernel) then this is the center of that region, rounded down, for
+ *             each dimension.
+ *             Default: 0,0,0...
+ */
+@property (readonly, nonatomic)  MPSNDArrayOffsets primaryOffsets;
+
+/*! @property  primaryEdgeMode
+ *  @abstract  The edge mode used for a source NDArray
+ *             Default: MPSImageEdgeModeZero
+ */
+@property (readonly, nonatomic)  MPSImageEdgeMode primaryEdgeMode;
+
+/*! @property  primaryKernelSizes
+ *  @abstract  The diameters of the point spread function in each dimension for a source NDArray
+ *             Default: 1
+ */
+@property (readonly, nonatomic)  MPSNDArraySizes primaryKernelSizes;
+
+/*! @property  primaryStrides
+ *  @abstract  If the filter is a "backwards" filter such as a gradient filter
+ *             or convolution transpose, then this is the upsampling ratio and
+ *             zeros are inserted in the result.
+ *             Default: 1
+ */
+@property (readonly, nonatomic)  MPSNDArrayOffsets primaryStrides;
+
+/*! @property  primaryDilationRate
+ *  @abstract  The stride in each dimension from one PSF tap to an adjacent
+ *             PSF tap. Default: 1
+ */
+@property (readonly, nonatomic)  MPSNDArraySizes primaryDilationRates;
+
+
+/*! @property  secondaryOffsets
+ *  @abstract  The coordinate of the position read from this source array which is
+ *             used to calculate the result value at [0,0,0,....]
+ *             If the position read is actually a contiguous region (e.g. the area covered by
+ *             a convolution kernel) then this is the center of that region, rounded down, for
+ *             each dimension.
+ *             Default: 0,0,0...
+ */
+@property (readonly, nonatomic)  MPSNDArrayOffsets secondaryOffsets;
+
+/*! @property  secondaryEdgeMode
+ *  @abstract  The edge mode used for a source NDArray
+ *             Default: MPSImageEdgeModeZero
+ */
+@property (readonly, nonatomic)  MPSImageEdgeMode secondaryEdgeMode;
+
+/*! @property  secondaryKernelSizes
+ *  @abstract  The diameters of the point spread function in each dimension for a source NDArray
+ *             Default: 1
+ */
+@property (readonly, nonatomic)  MPSNDArraySizes secondaryKernelSizes;
+
+/*! @property  secondaryStrides
+ *  @abstract  If the filter is a "backwards" filter such as a gradient filter
+ *             or convolution transpose, then this is the upsampling ratio and
+ *             zeros are inserted in the result.
+ *             Default: 1
+ */
+@property (readonly, nonatomic)  MPSNDArrayOffsets secondaryStrides;
+
+/*! @property  secondaryDilationRate
+ *  @abstract  The stride in each dimension from one PSF tap to an adjacent
+ *             PSF tap. Default: 1
+ */
+@property (readonly, nonatomic)  MPSNDArraySizes secondaryDilationRates;
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) count NS_UNAVAILABLE;
+
+/* NSSecureCoding support */
+-(nonnull instancetype) initWithCoder: (NSCoder*__nonnull) coder
+                               device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+// Inference encode calls
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf                 The command buffer into which to encode the kernel
+ *  @param      primarySourceArray     The primary source for the filter in an NSArray.
+ *  @param      secondarySourceArray   The secondary source for the filter in an NSArray.
+ *  @result     A newly allocated MPSNDArray that will contain the result of the calculation
+ *              when the command buffer completes successfully. */
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                             primarySourceArray: (MPSNDArray *__nonnull) primarySourceArray
+                           secondarySourceArray: (MPSNDArray *__nonnull) secondarySourceArray;
+
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      primarySourceArray     The primary source for the filter in an NSArray.
+ *  @param      secondarySourceArray   The secondary source for the filter in an NSArray.
+ *  @param      destination     The NDArray to receive the result */
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+           primarySourceArray: (MPSNDArray *__nonnull) primarySourceArray
+         secondarySourceArray: (MPSNDArray *__nonnull) secondarySourceArray
+             destinationArray: (MPSNDArray *__nonnull) destination;
+
+
+// Forward training encode calls
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      primarySourceArray     The primary source for the filter in an NSArray.
+ *  @param      secondarySourceArray   The secondary source for the filter in an NSArray.
+ *  @param      outGradientState If non-nil, the address output gradient state is written to this address
+ *  @param      outputStateIsTemporary  If YES, the state if any will be allocated to contain temporary textures and buffers as needed
+ *  @result     A newly allocated MPSNDArray that will contain the result of the calculation
+ *              when the command buffer completes successfully. */
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                             primarySourceArray: (MPSNDArray *__nonnull) primarySourceArray
+                           secondarySourceArray: (MPSNDArray *__nonnull) secondarySourceArray
+                                    resultState: (MPSState * __nullable * __nullable) outGradientState
+                         outputStateIsTemporary: (BOOL) outputStateIsTemporary;
+
+
+/*! @abstract   Encode a simple inference NDArray kernel and return a NDArray to hold the result
+ *  @param      cmdBuf          The command buffer into which to encode the kernel
+ *  @param      primarySourceArray     The primary source for the filter in an NSArray.
+ *  @param      secondarySourceArray   The secondary source for the filter in an NSArray.
+ *  @param      outGradientState The output gradient state to record the operation for later use by gradient
+ *  @param      destination     A destination array to contain the result of the calculation
+ *              when the command buffer completes successfully. */
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+           primarySourceArray: (MPSNDArray *__nonnull) primarySourceArray
+         secondarySourceArray: (MPSNDArray *__nonnull) secondarySourceArray
+                  resultState: (MPSState * __nullable) outGradientState
+             destinationArray: (MPSNDArray * __nonnull) destination;
+
+@end
+
+
+/*!
+ *  @class      MPSNDArrayDivisionPrimaryGradient
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface MPSNDArrayBinaryPrimaryGradientKernel : MPSNDArrayMultiaryGradientKernel
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) count
+                   sourceGradientIndex: (NSUInteger) sourceGradientIndex NS_UNAVAILABLE;
+
+-(nonnull instancetype) initWithDevice:(id<MTLDevice> _Nonnull)device NS_DESIGNATED_INITIALIZER;
+
+/* NSSecureCoding support */
+-(nonnull instancetype) initWithCoder: (NSCoder*__nonnull) coder
+                               device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+// Gradient encode methods
+// Inference encode calls.
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                             primarySourceArray: (MPSNDArray *__nonnull) primarySourceArray
+                           secondarySourceArray: (MPSNDArray *__nonnull) secondarySourceArray
+                                 sourceGradient: (MPSNDArray * __nonnull) gradient
+                                  gradientState: (MPSState * __nonnull) state;
+
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+           primarySourceArray: (MPSNDArray *__nonnull) primarySourceArray
+         secondarySourceArray: (MPSNDArray *__nonnull) secondarySourceArray
+               sourceGradient: (MPSNDArray * __nonnull) gradient
+                gradientState: (MPSState * __nonnull) state
+             destinationArray: (MPSNDArray *__nonnull) destination;
+
+@end    // MPSNDArrayDivisionPrimaryGradient
+
+/*!
+ *  @class      MPSNDArrayDivisionSecondaryGradient
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface MPSNDArrayBinarySecondaryGradientKernel : MPSNDArrayMultiaryGradientKernel
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) count
+                   sourceGradientIndex: (NSUInteger) sourceGradientIndex NS_UNAVAILABLE;
+
+-(nonnull instancetype) initWithDevice:(id<MTLDevice> _Nonnull)device NS_DESIGNATED_INITIALIZER;
+
+/* NSSecureCoding support */
+-(nonnull instancetype) initWithCoder: (NSCoder*__nonnull) coder
+                               device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+// Gradient encode methods
+// Inference encode calls.
+-(MPSNDArray * __nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                             primarySourceArray: (MPSNDArray *__nonnull) primarySourceArray
+                           secondarySourceArray: (MPSNDArray *__nonnull) secondarySourceArray
+                                 sourceGradient: (MPSNDArray * __nonnull) gradient
+                                  gradientState: (MPSState * __nonnull) state;
+
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+           primarySourceArray: (MPSNDArray *__nonnull) primarySourceArray
+         secondarySourceArray: (MPSNDArray *__nonnull) secondarySourceArray
+               sourceGradient: (MPSNDArray * __nonnull) gradient
+                gradientState: (MPSState * __nonnull) state
+             destinationArray: (MPSNDArray *__nonnull) destination;
+
+@end    // MPSNDArrayDivisionSecondaryGradient
+
+
+#endif /* MPSNDArrayKernel_h */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayMatrixMultiplication.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayMatrixMultiplication.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayMatrixMultiplication.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayMatrixMultiplication.h	2019-06-02 01:41:24.000000000 -0400
@@ -0,0 +1,59 @@
+/*!
+ *  @header MPSNDArrayMatrixMultiplication.h
+ *  @framework MetalPerformanceShaders.framework
+ *
+ *  @copyright Copyright (c) 2016 Apple Inc. All rights reserved.
+ *  @abstract MetalPerformanceShaders filter base classes
+ */
+#ifndef MPSNDArrayMatrixMultiplication_h
+#define MPSNDArrayMatrixMultiplication_h
+
+#import <MPSCore/MPSKernel.h>
+#import <MPSMatrix/MPSMatrixTypes.h>
+#import <MPSCore/MPSNDArray.h>
+#import <MPSNDArray/MPSNDArrayKernel.h>
+
+/*!
+ *  @class      MPSNDArrayMatrixMultiplication
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ *  @abstract   A matrix multiplication kernel operating on MPSNDArray objects.
+ *
+ *  @discussion A MPSNDArrayMatrixMultiplication object computes, for each 2-D matrix within
+ *              a 4-D MPSNDArray object:
+ *
+ *                  D = alpha * A * B + beta * C
+ *
+ *              A, B, C, and D are matrices which are represented by objects stored
+ *              in the two most major dimensions of the MPSNDArray. alpha and beta
+ *              are scalar values (of the same data type as values of D and C) which
+ *              are applied as shown above.
+ *
+ *              If an input's 3rd or 4th dimension is 1 its data will be broadcast as
+ *              appropriate to the remaining input's 3rd or 4th dimension respectively.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface MPSNDArrayMatrixMultiplication : MPSNDArrayMultiaryKernel
+
+/*! @property   alpha
+ *
+ *  @discussion The scale factor to apply to the product.  Specified in double
+ *              precision.  Will be converted to the appropriate precision in the
+ *              implementation subject to rounding and/or clamping as necessary.
+ *              Defaults to 1.0 at initialization time.
+ */
+@property (readwrite, nonatomic) double alpha;
+
+/*! @property   beta
+ *
+ *  @discussion The scale factor to apply to the addend if available.  Specified in double
+ *              precision.  Will be converted to the appropriate precision in the
+ *              implementation subject to rounding and/or clamping as necessary.
+ *              Defaults to 1.0 at initialization time.
+ */
+@property (readwrite, nonatomic) double beta;
+
+@end    // MPSNDArrayMatrixMultiplication
+
+#endif /* MPSNDArrayMatrixMultiplication_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h	2019-06-02 01:41:24.000000000 -0400
@@ -0,0 +1,45 @@
+//
+//  MPSNDArrayStridedSlice.h
+//  MPS
+//
+//  Created by Justin Voo on 1/10/19.
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#ifndef MPSNDArrayStridedSlice_h
+#define MPSNDArrayStridedSlice_h
+
+#import <MPSNDArray/MPSNDArrayKernel.h>
+
+/*!
+ *  @class      MPSNDStridedSlice
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ *  @abstract   Extracts a subset of the source array using the specified slice strides.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface MPSNDArrayStridedSlice : MPSNDArrayUnaryKernel
+
+/*! @property  strides
+ *  @abstract  The strides to use when slicing the input array.
+ */
+@property (readwrite, nonatomic)  MPSNDArrayOffsets strides;
+
+@end    // MPSNDArrayStridedSlice
+
+/*!
+ *  @class      MPSNDStridedSliceGradient
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ *  @abstract   Perform the gradient operation corresponding to a strided slice.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface MPSNDArrayStridedSliceGradient : MPSNDArrayUnaryGradientKernel
+
+@end    // MPSNDArrayStridedSliceGradient
+
+#endif /* MPSNDArrayStridedSlice_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayTypes.h	2019-06-02 01:37:59.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  MPSNDArrayTypes.h
+//  MPS
+//
+//  Created by Ian Ollmann on 12/20/18.
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#ifndef MPSNDArrayTypes_h
+#define MPSNDArrayTypes_h
+
+typedef struct
+{
+    NSInteger dimensions[16];
+}MPSNDArrayOffsets;
+
+typedef struct
+{
+    NSUInteger dimensions[16];
+}MPSNDArraySizes;
+
+#endif /* MPSNDArrayTypes_h */

```