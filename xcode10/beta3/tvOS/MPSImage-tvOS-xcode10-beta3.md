#MPSImage.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h	2018-06-14 00:57:17.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h	2018-06-29 10:30:50.000000000 -0400
@@ -130,9 +130,120 @@
  */
 -(size_t) histogramSizeForSourceFormat: (MTLPixelFormat) sourceFormat;
 
-
 @end  /* MPSImageHistogram */
 
+
+/*!
+ *  @brief      Specifies information to compute the normalized histogram for channels of an image.
+ */
+typedef struct
+{
+    NSUInteger      numberOfHistogramEntries;   /**<  Specifies the number of histogram entries, or "bins" for each channel.  For example, if you want 256 histogram bins then numberOfHistogramEntries must be set to 256.  The value stored in each histogram bin is a 32-bit unsigned integer.  The size of the histogram buffer in which these bins will be stored should be >= numberOfHistogramEntries * sizeof(uint32_t) * number of channels in the image. numberOfHistogramEntries must be a power of 2 and is a minimum of 256 bins.   */
+    BOOL            histogramForAlpha;          /**<  Specifies whether the histogram for the alpha channel should be computed or not. */
+} MPSImageNormalizedHistogramInfo;
+
+
+/*!
+ *  @class      MPSImageNormalizedHistogram
+ *  @discussion The MPSImageNormalizedHistogram computes the normalized histogram of an image.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+@interface  MPSImageNormalizedHistogram : MPSKernel
+
+/*! @property   clipRectSource
+ *  @abstract   The source rectangle to use when reading data.
+ *  @discussion A MTLRegion that indicates which part of the source to read. If the clipRectSource does not lie
+ *              completely within the source image, the intersection of the image bounds and clipRectSource will
+ *              be used. The clipRectSource replaces the MPSUnaryImageKernel offset parameter for this filter.
+ *              The latter is ignored.   Default: MPSRectNoClip, use the entire source texture.
+ */
+@property (readwrite, nonatomic) MTLRegion clipRectSource;
+
+/*! @property   zeroHistogram
+ *  @abstract   Zero-initalize the histogram results
+ *  @discussion Indicates that the memory region in which the histogram results are to be written in the
+ *              histogram buffer are to be zero-initialized or not. Default: YES.
+ */
+@property (readwrite, nonatomic) BOOL zeroHistogram;
+
+/*! @property   histogramInfo
+ *  @abstract   Return a structure describing the histogram content
+ *  @discussion Returns a MPSImageNormalizedHistogramInfo structure describing the format of the
+ *              histogram.
+ */
+@property (readonly, nonatomic)  MPSImageNormalizedHistogramInfo histogramInfo;
+
+/*!
+ *  @abstract Specifies information to compute the histogram for channels of an image.
+ *  @param    device            The device the filter will run on
+ *  @param    histogramInfo     Pointer to the MPSNormalizedHistogramInfo struct
+ *  @return     A valid MPSImageNormalizedHistogram object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                         histogramInfo: (const MPSImageNormalizedHistogramInfo * __nonnull) histogramInfo     NS_DESIGNATED_INITIALIZER;
+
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
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+
+/*!
+ *  @abstract Encode the filter to a command buffer using a MTLComputeCommandEncoder.
+ *  @discussion The filter will not begin to execute until after the command
+ *  buffer has been enqueued and committed.
+ *
+ *
+ *  @param  commandBuffer           A valid MTLCommandBuffer.
+ *  @param  source                  A valid MTLTexture containing the source image for the filter
+ *  @param  minmaxTexture           A valid MTLTexture in which the min/max pixel values from source will be returned
+ *  @param  histogram               A valid MTLBuffer to receive the histogram results.
+ *  @param  histogramOffset         Byte offset into histogram buffer at which to write the histogram results. Must be a multiple of 32 bytes.
+ *                                  The histogram results / channel are stored together.  The number of channels for which
+ *                                  histogram results are stored is determined by the number of channels in the image.
+ *                                  If histogramInfo.histogramForAlpha is false and the source image is RGBA then only histogram
+ *                                  results for RGB channels are stored.
+ *
+ *                                  The histogram results are stored in the histogram buffer as follows:
+ *                                      - histogram results for the R channel for all bins followed by
+ *                                      - histogram results for the G channel for all bins followed by
+ *                                      - histogram results for the B channel for all bins followed by
+ *                                      - histogram results for the A channel for all bins
+ *
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                sourceTexture: (nonnull id <MTLTexture>) source
+                minmaxTexture: (nonnull id <MTLTexture>) minmaxTexture
+                    histogram: (nonnull id <MTLBuffer>) histogram
+              histogramOffset: (NSUInteger) histogramOffset;
+
+
+/*!
+ *  @abstract   The amount of space in the output MTLBuffer the histogram will take up.
+ *  @discussion This convenience function calculates the minimum amount of space
+ *              needed in the output histogram for the results.  The MTLBuffer should
+ *              be at least this length, longer if histogramOffset is non-zero.
+ *  @param      sourceFormat      The MTLPixelFormat of the source image. This is
+ *                                the source parameter of -encodeToCommandBuffer:
+ *                                sourceTexture:histogram:histogramOffset
+ *  @return     The number of bytes needed to store the result histograms.
+ */
+-(size_t) histogramSizeForSourceFormat: (MTLPixelFormat) sourceFormat;
+
+@end  /* MPSImageNormalizedHistogram */
+
+
 /*!
  *  @class      MPSImageHistogramEqualization
  *  @discussion The MPSImageHistogramEqualization performs equalizes the histogram of an image.

```