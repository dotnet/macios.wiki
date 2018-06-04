#MPSImage.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h	2018-04-27 18:52:43.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h	2018-05-31 01:41:13.000000000 -0700
@@ -456,4 +456,101 @@
 @end
 
 
+
+/*!
+ *  @class      MPSImageLaplacianPyramid
+ *  @discussion Laplacian pyramid levels are constructed as difference between the current source level and 2x interpolated version of the
+ *              half-resolution source level immediately above it.
+ *
+ *                  LaplacianMipLevel[l] := GaussianMipLevel[l] – Interpolate(GaussianMipLevel[l + 1])
+ *
+ *                  The Interpolate function is the classical 2x signal interpolation procedure applied
+ *                  to all color channels of the source mip-level in both dimensions.
+ *                  It is logically equivalent to the following two-step process :
+ *                      1) Zero-stuffing (sometimes called "upsampling").
+ *                         It is the process of interleaving source pixel values with zero values:
+ *                         dst.at(x, y) := src.at(x, y) if even(x) and even(y) else 0
+ *                      2) Filtering (sometimes called "interpolation").
+ *                         It is the same procedure as implemented by the MPSImageConvolution class,
+ *                         using filter weights provided by the initializer methods inherited from MPSImagePyramid.
+ *
+ *              The source for Laplacian pyramid construction is typically produced
+ *              by the Gaussian pyramid algorithm -- a closely related image processing technique,
+ *              but the Laplacian pyramid construction itself makes no assumptions neither about 
+ *              the data stored in the source texture nor about the interpolation filter weights,
+ *              so Gaussian pyramid is just a conventional name for the source texture.
+ *
+ *              Please refer to the classical "The Laplacian Pyramid as a Compact Image Code" whitepaper 
+ *              by Burt & Anderson, originally published in 532 IEEE TRANSACTIONS ON COMMUNICATIONS, VOL. COM-3l, NO. 4, APRIL 1983
+ *              for more detailed discussion.
+ *
+ *              Since the subtraction operation extends the value range of LaplacianMipLevelRaw
+ *              relative to the value range of GaussianMipLevel (even for the case of
+ *              normalized interpolation filter), in order to avoid unwanted range clamping
+ *              when working with normalized texture types, laplacianBias and laplacianScale class properties
+ *              specify point-wise linear mapping of the LaplacianMipLevelRaw result data
+ *              into the value range of the destination texture :
+ *                  LaplacianRangeScale(pixel, laplacianBias, laplacianScale) := laplacianBias + pixel * laplacianScale,
+ *                  LaplacianMipLevelStored[j]                                := LaplacianRangeScale(LaplacianMipLevel[j], laplacianBias, laplacianScale),
+ *                  with the default values being laplacianBias = 0.0, laplacianScale = 1.0
+ *
+ *              Limitations of the current software revision :
+ *                 1) In-place operation is not supported, e.g. source and destination textures need 
+ *                    to have separate storage and can't be aliased.
+ *                 2) The number of channels, bit depth and resolution of the source and destination textures need to match.
+ *                 3) Values of the offset and clipRect properties are fixed to the defaults provided by MPSUnaryImageKernel 
+ *                    (from which they are inherited), corresponding to no offset applied to the source and unbounded region of interest
+ *                    in every destination mip-level; all updates to these properties are ignored.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+@interface  MPSImageLaplacianPyramid : MPSImagePyramid
+    @property(readwrite, assign, nonatomic, setter = setLaplacianBias:,  getter = getLaplacianBias  ) float laplacianBias;
+    @property(readwrite, assign, nonatomic, setter = setLaplacianScale:, getter = getLaplacianScale ) float laplacianScale;
+@end
+
+
+
+/*
+ *  @class      MPSImageLaplacianPyramidSubtract
+ *  @discussion For each mip-level of the destination, MPSImageLaplacianPyramidSubtract constructs Laplacian pyramid
+ *              according to the procedure specified in the discussion section for MPSImageLaplacianPyramid
+ *
+ *              There needs to be at least as many mip-levels in the destination texture
+ *              as in the source texture less one, which is the exact number of destination mip-levels
+ *              that will be overwritten by MPSImageLaplacianPyramidSubtract, starting from the bottom level. 
+ *              Note that the top mip-level of the source texture still contains data required 
+ *              for reconstruction of the original Gaussian pyramid data, and it is user's responsibility 
+ *              to propagate it around, i.e. via the use of MTLBlitCommandEncoder.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+@interface  MPSImageLaplacianPyramidSubtract : MPSImageLaplacianPyramid
+@end
+
+
+
+/*
+ * @class      MPSImageLaplacianPyramidAdd
+ * @discussion The MPSImageLaplacianPyramidAdd class is responsible for reconstruction of Gaussian pyramid
+ *             from the Laplacian pyramid supplied in the source texture. Mathematically it is the inverse 
+ *             of the process specified in the discussion section for MPSImageLaplacianPyramid.
+ *
+ *             It is an iterative process, starting from the top mip-level and on each iteration feeding off both 
+ *             the LaplacianMipLevel[l] data coming directly from the source and GaussianMipLevel[l + 1] 
+ *             just written to the destination on the previous iteration :
+ *             
+ *                 GaussianMipLevel[l] := LaplacianRangeScale^-1(LaplacianMipLevelStored[l], laplacianBias, laplacianScale) + Interpolate(GaussianMipLevel[l + 1])
+ *
+ *             As initial state for the first iteration only, the data for GaussianMipLevel[l + 1] in the formula above 
+ *             is provided in the LaplacianMipLevel[#top] level. This corresponds to the special handling of the top mip-level of Gaussian pyramid 
+ *             discussed for MPSImageLaplacianPyramidSubtract. Just like for MPSImageLaplacianPyramidSubtract, if the destination texture needs 
+ *             to contain all mip-level of the Gaussian pyramid including the top level, it can be just from the source texture.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+@interface  MPSImageLaplacianPyramidAdd : MPSImageLaplacianPyramid
+@end
+
+
+
+
+
 #endif    /* MPS_MSImageConvolution_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h	2018-04-27 19:13:19.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h	2018-05-31 01:40:37.000000000 -0700
@@ -98,4 +98,84 @@
 
 @end  /* MPSImageCopy */
 
+/*!
+ *  @class      MPSMatrixCopyToImage
+ *  @discussion The MPSMatrixCopyToImage copies matrix data to a MPSImage.
+ *              The operation is the reverse of MPSImageCopyToMatrix.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(13.0), tvos(13.0))
+@interface  MPSMatrixCopyToImage : MPSKernel
+
+/*! @property   sourceMatrixOrigin
+ *
+ *  @discussion The origin, relative to [0, 0] in the source matrix.
+ *              This property is modifiable and defaults
+ *              to [0, 0] at initialization time.  If a different origin is desired
+ *              then this should be modified prior to encoding the kernel.  The z
+ *              value must be 0.
+ */
+@property (readwrite, nonatomic) MTLOrigin sourceMatrixOrigin;
+
+/*! @property   sourceMatrixBatchIndex
+ *
+ *  @discussion The index of the source matrix in the batch.  This property is
+ *              modifiable and defaults to 0 at initialization time.
+ */
+@property (readwrite, nonatomic) NSUInteger sourceMatrixBatchIndex;
+
+/*! @property   dataLayout
+ *  @abstract   The data layout to use
+ *  @discussion Returns the data layout.  When copying from a MPSMatrix to a MPSImage, this
+ *              describes the order in which the image values are to be stored in the buffer associated
+ *              with the MPSMatrix.
+ *              Default: MPSDataLayoutFeatureChannelsxHeightxWidth
+ */
+@property (readonly, nonatomic)  MPSDataLayout dataLayout;
+
+/*!
+ *  @abstract Initialize a MPSMatrixCopyToImage object on a device
+ *  @param    device        The device the kernel will run on
+ *  @param    dataLayout    The data layout
+ *  @return   A valid MPSMatrixCopyToImage object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                            dataLayout: (MPSDataLayout) dataLayout NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSKernel object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract Encode a kernel that copies a MPSMatrix to a MPSImage into a command buffer
+ *            using a MTLComputeCommandEncoder.
+ *  @discussion The kernel copies feature channels from sourceMatrix to the destinationImage.
+ *              The kernel will not begin to execute until
+ *              after the command buffer has been enqueued and committed.
+ *
+ *              NOTE: The sourceMatrix.dataType must match the feature channel data type in destinationImage.
+ *
+ *  @param  commandBuffer       A valid MTLCommandBuffer.
+ *  @param  sourceMatrix        A valid MPSMatrix or MPSTemporaryMatrix object describing the source matrix.
+ *  @param  destinationImage    A valid MPSImage describing the image to copy to.
+ *
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                 sourceMatrix: (nonnull MPSMatrix *) sourceMatrix
+             destinationImage: (nonnull MPSImage *) destinationImage
+MPS_SWIFT_NAME(encode(commandBuffer:sourceMatrix:destinationImage:));
+
+@end  /* MPSMatrixCopyToImage */
+
+
+
 #endif  /* MPSImageCopy.h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h	2018-04-25 16:13:43.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h	2018-05-30 21:11:02.000000000 -0700
@@ -25,7 +25,7 @@
  *  @return     A valid MPSImageEuclideanDistanceTransform object or nil, if failure.
  */
 
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method

```