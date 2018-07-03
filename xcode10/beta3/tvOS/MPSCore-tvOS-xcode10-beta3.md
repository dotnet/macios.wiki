#MPSCore.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-06-14 00:57:16.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-06-25 14:25:40.000000000 -0400
@@ -124,16 +124,28 @@
  *  @return         The number of different images in the batch
  */
 NSUInteger MPSImageBatchIncrementReadCount( MPSImageBatch * __nonnull batch, NSInteger amount )
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
-/*! @abstract Call [MTLBlitEncoder synchronizeResource:] on unique resources */
+/*! @abstract Call [MTLBlitEncoder synchronizeResource:] on unique resources*/
 void MPSImageBatchSynchronize( MPSImageBatch * __nonnull batch, __nonnull id <MTLCommandBuffer> cmdBuf )
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
-/*! @abstract Call [MTLBlitEncoder resourceSize] on unique resources and return sum*/
+/*! @abstract Call [MTLBlitEncoder resourceSize] on unique resources and return sum */
 NSUInteger MPSImageBatchResourceSize( MPSImageBatch * __nonnull batch )
     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
 
+/*! @abstract   Iterate over unique images in the batch
+ *  @discussion This function looks only at image address to determine uniqueness.
+ *              The same texture stored in different MPSImages would be considered not unique.
+ *  @param      batch           The image batch
+ *  @param      iteratorBlock   Callback block to execute once for each unique image.
+ *                              Return a value greater than NSIntegerMin to terminate early.
+ *                              The index gives the first position in the batch where the image appears.
+ *                              Behavior is undefined if MPSImageBatchIterate is called recursively on the same images.
+ *  @return     The value returned by the iterator block for the last image on which it ran */
+NSInteger MPSImageBatchIterate( MPSImageBatch * __nonnull batch,
+                                NSInteger (^__nonnull iteratorBlock)( MPSImage * __nonnull image, NSUInteger index ) )
+    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
 
 /*! @abstract       A class  that allocates new MPSImage or MPSTemporaryImage
  *  @discussion     Sometimes it is prohibitively costly for MPS to figure out how

```