#MPSCore.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-07-12 00:46:47.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-07-28 01:16:25.000000000 -0400
@@ -26,7 +26,7 @@
  *              create one (see MPSImage discussion below)
  */
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
-@interface MPSImageDescriptor : NSObject
+@interface MPSImageDescriptor : NSObject <NSCopying>
 /*! @property   width
  *  @abstract   The width of the CNN image.
  *  @discussion The formal width of the CNN image in pixels.  Default = 1.
@@ -101,6 +101,8 @@
                                             numberOfImages: (NSUInteger)numberOfImages
                                                      usage: (MTLTextureUsage)usage;
 
+-(nonnull instancetype) copyWithZone: (NSZone* __nullable) zone
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
 @end
 
 @class MPSKernel;
@@ -201,6 +203,18 @@
  *
  *              Please see [MPSImage defaultAllocator] and [MPSTemporaryImage defaultAllocator]
  *              for implentations of the protocol already provided by MPS.
+ *
+ *              When considering whether to write your own MPSImageAllocator, you should know
+ *              the existing MPSImage and MPSTemporaryImage default allocators are optimized
+ *              to make image batch allocation much faster than one MPSImage at a time in a loop.
+ *              When possible, it can be better to use the MPS provided allocators and override
+ *              the behavior in a padding policy instead, if the changes can be contained in
+ *              the MPSImageDescriptor. This will help reduce CPU encode time. However, custom
+ *              padding policies can inhibit optimizations in the MPSNNGraph, particularly node
+ *              fusion, resulting in more work for the GPU. In cases where the custom padding method
+ *              does not change filter properties but only adjusts the result image (e.g. adjust result
+ *              feature channel format) then MPSNNPaddingMethodCustomWhitelistForNodeFusion may be
+ *              used to signal that node fusion is acceptable. 
  */
 
 @protocol MPSImageAllocator <NSObject, NSSecureCoding>
@@ -212,6 +226,8 @@
  *  @param          descriptor  A MPSImageDescriptor containing the image format to use.
  *                              This format is the result of your MPSPadding policy.
  *  @param          kernel      The kernel that will overwrite the image returned by the filter.
+ *                              Note that the MPS implementations of this protocol don't need
+ *                              this field. It is provided for your convenience.
  *
  *  @return         A valid MPSImage or MPSTemporaryImage. It will be automatically released when the command buffer completes.
  */
@@ -224,6 +240,25 @@
  - (void)encodeWithCoder:(NSCoder *__nonnull)aCoder;
  - (nullable instancetype)initWithCoder:(NSCoder *__nonnull)aDecoder NS_DESIGNATED_INITIALIZER;
  */
+    
+@optional
+    /*! @abstract   Efficiently create an array of MPSImages with a common descriptor
+     *  @discussion See class description for sample implementation
+     *  @param          cmdBuf      The MTLCommandBuffer on which the image will be initialized.
+     *                              cmdBuf.device encodes the MTLDevice.
+     *  @param          descriptor  A MPSImageDescriptor containing the image format to use.
+     *                              This format is the result of your MPSPadding policy.
+     *  @param          kernel      The kernel that will overwrite the image returned by the filter.
+     *                              Note that the MPS implementations of this protocol don't need
+     *                              this field. It is provided for your convenience.
+     *  @param          count       The number of images in the batch
+     *
+     *  @return         A valid MPSImage or MPSTemporaryImage. It will be automatically released when the command buffer completes.
+     */
+-(MPSImageBatch * __nonnull)  imageBatchForCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                         imageDescriptor: (MPSImageDescriptor * __nonnull) descriptor
+                                                  kernel: (MPSKernel * __nonnull) kernel
+                                                   count: (NSUInteger) count;
 @end
 
 

```