#MPSImage.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h	2018-07-12 00:46:47.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h	2018-07-21 18:45:49.000000000 -0400
@@ -17,7 +17,7 @@
  */
 typedef struct
 {
-    NSUInteger      numberOfHistogramEntries;   /**<  Specifies the number of histogram entries, or "bins" for each channel.  For example, if you want 256 histogram bins then numberOfHistogramEntries must be set to 256.  The value stored in each histogram bin is a 32-bit unsigned integer.  The size of the histogram buffer in which these bins will be stored should be >= numberOfHistogramEntries * sizeof(uint32_t) * number of channels in the image. numberOfHistogramEntries must be a power of 2 and is a minimum of 256 bins.   */
+    NSUInteger      numberOfHistogramEntries;   /**<  Specifies the number of histogram entries, or "bins" for each channel.  For example, if you want 256 histogram bins then numberOfHistogramEntries must be set to 256.  The value stored in each histogram bin is a 32-bit unsigned integer.  The size of the histogram buffer in which these bins will be stored should be >= numberOfHistogramEntries * sizeof(uint32_t) * number of channels in the image. numberOfHistogramEntries must be a power of 2.   */
     BOOL            histogramForAlpha;          /**<  Specifies whether the histogram for the alpha channel should be computed or not. */
     vector_float4   minPixelValue;              /**<  Specifies the minimum pixel value.  Any pixel value less than this will be clipped to this value (for the purposes of histogram calculation), and assigned to the first histogram entry. This minimum value is applied to each of the four channels separately. */
     vector_float4   maxPixelValue;              /**<  Specifies the maximum pixel value.  Any pixel value greater than this will be clipped to this value (for the purposes of histogram calculation), and assigned to the last histogram entry. This maximum value is applied to each of the four channels separately. */
@@ -134,19 +134,12 @@
 
 
 /*!
- *  @brief      Specifies information to compute the normalized histogram for channels of an image.
- */
-typedef struct
-{
-    NSUInteger      numberOfHistogramEntries;   /**<  Specifies the number of histogram entries, or "bins" for each channel.  For example, if you want 256 histogram bins then numberOfHistogramEntries must be set to 256.  The value stored in each histogram bin is a 32-bit unsigned integer.  The size of the histogram buffer in which these bins will be stored should be >= numberOfHistogramEntries * sizeof(uint32_t) * number of channels in the image. numberOfHistogramEntries must be a power of 2 and is a minimum of 256 bins.   */
-    BOOL            histogramForAlpha;          /**<  Specifies whether the histogram for the alpha channel should be computed or not. */
-} MPSImageNormalizedHistogramInfo;
-
-
-/*!
  *  @class      MPSImageNormalizedHistogram
  *  @discussion The MPSImageNormalizedHistogram computes the normalized histogram of an image.
- *
+ *              The minimum and maximum pixel values for a given region of an image are first computed.
+ *              The max(computed minimum pixel value, MPSImageHistogramInfo.minPixelValue) and the
+ *              min(computed maximum pixel value, MPSImageHistogramInfo.maxPixelValue) are used to
+ *              compute the normalized histogram.
  */
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
 @interface  MPSImageNormalizedHistogram : MPSKernel
@@ -169,20 +162,20 @@
 
 /*! @property   histogramInfo
  *  @abstract   Return a structure describing the histogram content
- *  @discussion Returns a MPSImageNormalizedHistogramInfo structure describing the format of the
+ *  @discussion Returns a MPSImageHistogramInfo structure describing the format of the
  *              histogram.
  */
-@property (readonly, nonatomic)  MPSImageNormalizedHistogramInfo histogramInfo;
+@property (readonly, nonatomic)  MPSImageHistogramInfo histogramInfo;
 
 /*!
  *  @abstract Specifies information to compute the histogram for channels of an image.
  *  @param    device            The device the filter will run on
- *  @param    histogramInfo     Pointer to the MPSNormalizedHistogramInfo struct
+ *  @param    histogramInfo     Pointer to the MPSImageHistogramInfo struct
  *  @return     A valid MPSImageNormalizedHistogram object or nil, if failure.
  */
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                         histogramInfo: (const MPSImageNormalizedHistogramInfo * __nonnull) histogramInfo     NS_DESIGNATED_INITIALIZER;
+                         histogramInfo: (const MPSImageHistogramInfo * __nonnull) histogramInfo     NS_DESIGNATED_INITIALIZER;
 
 
 /*! @abstract NSSecureCoding compatability

```