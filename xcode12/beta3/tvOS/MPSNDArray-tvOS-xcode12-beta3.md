#MPSNDArray.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h	2020-07-01 15:11:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNDArray.framework/Headers/MPSNDArrayKernel.h	2020-07-17 06:23:13.000000000 -0400
@@ -26,19 +26,19 @@
  *              each dimension.
  *  @param      sourceIndex   The index of the source MPSNDArray to which the list of offsets is applied */
 -(MPSNDArrayOffsets) offsetsAtSourceIndex: (NSUInteger) sourceIndex
-           MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+           MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   The edge mode used for each source NDArray
  *  @param      sourceIndex   The index of the source image
  *  @return     The MPSImageEdgeMode for that image */
 -(MPSImageEdgeMode) edgeModeAtSourceIndex: (NSUInteger) sourceIndex
-          MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+          MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   Get the diameters of the point spread function (PSF) in each dimension
  *  @param      sourceIndex     The MPSNDArrayMultiaryKernel source NDArray to which the kernel will be applied
  *  @return     A list of kernel diameters in each dimension */
 -(MPSNDArraySizes) kernelSizesForSourceIndex: (NSUInteger) sourceIndex
-          MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+          MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   Return the downsampling ratio for the kernel in each dimension
  *  @discussion If the filter is a "backwards" filter such as a gradient filter
@@ -48,13 +48,13 @@
  *  @return     The strides from one destination sample to the next in each
  *              dimension of the corresponding source NDArray   */
 -(MPSNDArrayOffsets) stridesForSourceIndex: (NSUInteger) sourceIndex
-         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   Get the kernel dilation rate for each dimension
  *  @param      sourceIndex The index of the source image for which this applies
  *  @return     The kernel dilation rate for each dimension. */
 -(MPSNDArraySizes) dilationRatesForSourceIndex: (NSUInteger) sourceIndex
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @abstract   Method to allocate the result image for -encodeToCommandBuffer:sourceImage:
  *  @discussion Default: MPSTemporaryImage.defaultAllocator  */
@@ -221,21 +221,21 @@
  *             Default: 0,0,0...
  */
 @property (readonly, nonatomic)  MPSNDArrayOffsets offsets
-              MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+              MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  edgeMode
  *  @abstract  The edge mode used for a source NDArray
  *             Default: MPSImageEdgeModeZero
  */
 @property (readonly, nonatomic)  MPSImageEdgeMode edgeMode
-              MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+              MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  kernelSizes
  *  @abstract  The diameters of the point spread function in each dimension for a source NDArray
  *             Default: 1
  */
 @property (readonly, nonatomic)  MPSNDArraySizes kernelSizes
-             MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+             MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  kernelStrides
  *  @abstract  If the filter is a "backwards" filter such as a gradient filter
@@ -244,14 +244,14 @@
  *             Default: 1
  */
 @property (readonly, nonatomic)  MPSNDArrayOffsets strides
-            MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  dilationRate
  *  @abstract  The stride in each dimension from one PSF tap to an adjacent
  *             PSF tap. Default: 1
  */
 @property (readonly, nonatomic)  MPSNDArraySizes dilationRates
-            MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
@@ -360,21 +360,21 @@
  *             Default: 0,0,0...
  */
 @property (readonly, nonatomic)  MPSNDArrayOffsets primaryOffsets
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  primaryEdgeMode
  *  @abstract  The edge mode used for a source NDArray
  *             Default: MPSImageEdgeModeZero
  */
 @property (readonly, nonatomic)  MPSImageEdgeMode primaryEdgeMode
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  primaryKernelSizes
  *  @abstract  The diameters of the point spread function in each dimension for a source NDArray
  *             Default: 1
  */
 @property (readonly, nonatomic)  MPSNDArraySizes primaryKernelSizes
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  primaryStrides
  *  @abstract  If the filter is a "backwards" filter such as a gradient filter
@@ -383,14 +383,14 @@
  *             Default: 1
  */
 @property (readonly, nonatomic)  MPSNDArrayOffsets primaryStrides
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  primaryDilationRate
  *  @abstract  The stride in each dimension from one PSF tap to an adjacent
  *             PSF tap. Default: 1
  */
 @property (readonly, nonatomic)  MPSNDArraySizes primaryDilationRates
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 
 /*! @property  secondaryOffsets
@@ -402,21 +402,21 @@
  *             Default: 0,0,0...
  */
 @property (readonly, nonatomic)  MPSNDArrayOffsets secondaryOffsets
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  secondaryEdgeMode
  *  @abstract  The edge mode used for a source NDArray
  *             Default: MPSImageEdgeModeZero
  */
 @property (readonly, nonatomic)  MPSImageEdgeMode secondaryEdgeMode
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  secondaryKernelSizes
  *  @abstract  The diameters of the point spread function in each dimension for a source NDArray
  *             Default: 1
  */
 @property (readonly, nonatomic)  MPSNDArraySizes secondaryKernelSizes
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  secondaryStrides
  *  @abstract  If the filter is a "backwards" filter such as a gradient filter
@@ -425,14 +425,14 @@
  *             Default: 1
  */
 @property (readonly, nonatomic)  MPSNDArrayOffsets secondaryStrides
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 /*! @property  secondaryDilationRate
  *  @abstract  The stride in each dimension from one PSF tap to an adjacent
  *             PSF tap. Default: 1
  */
 @property (readonly, nonatomic)  MPSNDArraySizes secondaryDilationRates
-                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 10.16), ios(13.0, 14.0), tvos(13.0, 14.0));
+                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use derived filter properties", macos(10.15, 11.0), ios(13.0, 14.0), tvos(13.0, 14.0));
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 

```