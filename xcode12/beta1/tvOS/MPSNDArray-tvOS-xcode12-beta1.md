#MPSNDArray.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h	2020-03-06 13:50:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGather.h	2020-06-18 10:49:57.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNDArrayGather.h
 //  MPSNDArray
 //
-//  Created by Justin Voo on 1/22/19.
+//  Created on 1/22/19.
 //  Copyright © 2019 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h	2020-03-06 13:50:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayGradientState.h	2020-06-18 10:49:57.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNDArrayGradientState.h
 //  MPS
 //
-//  Created by Dhruv Saksena on 1/3/19.
+//  Created on 1/3/19.
 //  Copyright © 2019 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h	2020-03-06 13:50:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h	2020-06-18 10:44:53.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNDArrayMultiaryKernel.h
 //  MPSNDArray
 //
-//  Created by Ian Ollmann on 12/20/18.
+//  Created on 12/20/18.
 //  Copyright © 2018 Apple. All rights reserved.
 //
 
@@ -25,17 +25,20 @@
  *              a convolution kernel) then this is the center of that region, rounded down, for
  *              each dimension.
  *  @param      sourceIndex   The index of the source MPSNDArray to which the list of offsets is applied */
--(MPSNDArrayOffsets) offsetsAtSourceIndex: (NSUInteger) sourceIndex;
+-(MPSNDArrayOffsets) offsetsAtSourceIndex: (NSUInteger) sourceIndex
+           MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   The edge mode used for each source NDArray
  *  @param      sourceIndex   The index of the source image
  *  @return     The MPSImageEdgeMode for that image */
--(MPSImageEdgeMode) edgeModeAtSourceIndex: (NSUInteger) sourceIndex;
+-(MPSImageEdgeMode) edgeModeAtSourceIndex: (NSUInteger) sourceIndex
+          MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   Get the diameters of the point spread function (PSF) in each dimension
  *  @param      sourceIndex     The MPSNDArrayMultiaryKernel source NDArray to which the kernel will be applied
  *  @return     A list of kernel diameters in each dimension */
--(MPSNDArraySizes) kernelSizesForSourceIndex: (NSUInteger) sourceIndex;
+-(MPSNDArraySizes) kernelSizesForSourceIndex: (NSUInteger) sourceIndex
+          MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   Return the downsampling ratio for the kernel in each dimension
  *  @discussion If the filter is a "backwards" filter such as a gradient filter
@@ -44,12 +47,14 @@
  *  @param      sourceIndex The index of the source for which the strides apply
  *  @return     The strides from one destination sample to the next in each
  *              dimension of the corresponding source NDArray   */
--(MPSNDArrayOffsets) stridesForSourceIndex: (NSUInteger) sourceIndex;
+-(MPSNDArrayOffsets) stridesForSourceIndex: (NSUInteger) sourceIndex
+         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   Get the kernel dilation rate for each dimension
  *  @param      sourceIndex The index of the source image for which this applies
  *  @return     The kernel dilation rate for each dimension. */
--(MPSNDArraySizes) dilationRatesForSourceIndex: (NSUInteger) sourceIndex;
+-(MPSNDArraySizes) dilationRatesForSourceIndex: (NSUInteger) sourceIndex
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   Method to allocate the result image for -encodeToCommandBuffer:sourceImage:
  *  @discussion Default: MPSTemporaryImage.defaultAllocator  */
@@ -215,19 +220,22 @@
  *             each dimension.
  *             Default: 0,0,0...
  */
-@property (readonly, nonatomic)  MPSNDArrayOffsets offsets;
+@property (readonly, nonatomic)  MPSNDArrayOffsets offsets
+              MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  edgeMode
  *  @abstract  The edge mode used for a source NDArray
  *             Default: MPSImageEdgeModeZero
  */
-@property (readonly, nonatomic)  MPSImageEdgeMode edgeMode;
+@property (readonly, nonatomic)  MPSImageEdgeMode edgeMode
+              MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  kernelSizes
  *  @abstract  The diameters of the point spread function in each dimension for a source NDArray
  *             Default: 1
  */
-@property (readonly, nonatomic)  MPSNDArraySizes kernelSizes;
+@property (readonly, nonatomic)  MPSNDArraySizes kernelSizes
+             MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  kernelStrides
  *  @abstract  If the filter is a "backwards" filter such as a gradient filter
@@ -235,13 +243,15 @@
  *             zeros are inserted in the result.
  *             Default: 1
  */
-@property (readonly, nonatomic)  MPSNDArrayOffsets strides;
+@property (readonly, nonatomic)  MPSNDArrayOffsets strides
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  dilationRate
  *  @abstract  The stride in each dimension from one PSF tap to an adjacent
  *             PSF tap. Default: 1
  */
-@property (readonly, nonatomic)  MPSNDArraySizes dilationRates;
+@property (readonly, nonatomic)  MPSNDArraySizes dilationRates
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
@@ -349,19 +359,22 @@
  *             each dimension.
  *             Default: 0,0,0...
  */
-@property (readonly, nonatomic)  MPSNDArrayOffsets primaryOffsets;
+@property (readonly, nonatomic)  MPSNDArrayOffsets primaryOffsets
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  primaryEdgeMode
  *  @abstract  The edge mode used for a source NDArray
  *             Default: MPSImageEdgeModeZero
  */
-@property (readonly, nonatomic)  MPSImageEdgeMode primaryEdgeMode;
+@property (readonly, nonatomic)  MPSImageEdgeMode primaryEdgeMode
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  primaryKernelSizes
  *  @abstract  The diameters of the point spread function in each dimension for a source NDArray
  *             Default: 1
  */
-@property (readonly, nonatomic)  MPSNDArraySizes primaryKernelSizes;
+@property (readonly, nonatomic)  MPSNDArraySizes primaryKernelSizes
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  primaryStrides
  *  @abstract  If the filter is a "backwards" filter such as a gradient filter
@@ -369,13 +382,15 @@
  *             zeros are inserted in the result.
  *             Default: 1
  */
-@property (readonly, nonatomic)  MPSNDArrayOffsets primaryStrides;
+@property (readonly, nonatomic)  MPSNDArrayOffsets primaryStrides
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  primaryDilationRate
  *  @abstract  The stride in each dimension from one PSF tap to an adjacent
  *             PSF tap. Default: 1
  */
-@property (readonly, nonatomic)  MPSNDArraySizes primaryDilationRates;
+@property (readonly, nonatomic)  MPSNDArraySizes primaryDilationRates
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 
 /*! @property  secondaryOffsets
@@ -386,19 +401,22 @@
  *             each dimension.
  *             Default: 0,0,0...
  */
-@property (readonly, nonatomic)  MPSNDArrayOffsets secondaryOffsets;
+@property (readonly, nonatomic)  MPSNDArrayOffsets secondaryOffsets
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  secondaryEdgeMode
  *  @abstract  The edge mode used for a source NDArray
  *             Default: MPSImageEdgeModeZero
  */
-@property (readonly, nonatomic)  MPSImageEdgeMode secondaryEdgeMode;
+@property (readonly, nonatomic)  MPSImageEdgeMode secondaryEdgeMode
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  secondaryKernelSizes
  *  @abstract  The diameters of the point spread function in each dimension for a source NDArray
  *             Default: 1
  */
-@property (readonly, nonatomic)  MPSNDArraySizes secondaryKernelSizes;
+@property (readonly, nonatomic)  MPSNDArraySizes secondaryKernelSizes
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  secondaryStrides
  *  @abstract  If the filter is a "backwards" filter such as a gradient filter
@@ -406,13 +424,15 @@
  *             zeros are inserted in the result.
  *             Default: 1
  */
-@property (readonly, nonatomic)  MPSNDArrayOffsets secondaryStrides;
+@property (readonly, nonatomic)  MPSNDArrayOffsets secondaryStrides
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  secondaryDilationRate
  *  @abstract  The stride in each dimension from one PSF tap to an adjacent
  *             PSF tap. Default: 1
  */
-@property (readonly, nonatomic)  MPSNDArraySizes secondaryDilationRates;
+@property (readonly, nonatomic)  MPSNDArraySizes secondaryDilationRates
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h	2020-03-06 13:50:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayStridedSlice.h	2020-06-18 10:49:57.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNDArrayStridedSlice.h
 //  MPS
 //
-//  Created by Justin Voo on 1/10/19.
+//  Created on 1/10/19.
 //  Copyright © 2019 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayTypes.h	2020-03-06 13:47:52.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayTypes.h	2020-06-18 10:46:57.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNDArrayTypes.h
 //  MPS
 //
-//  Created by Ian Ollmann on 12/20/18.
+//  Created on 12/20/18.
 //  Copyright © 2018 Apple. All rights reserved.
 //
 

```