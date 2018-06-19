#MPSImage.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h	2018-05-31 04:40:37.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h	2018-06-10 22:22:54.000000000 -0400
@@ -94,7 +94,34 @@
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                   sourceImage: (nonnull MPSImage *) sourceImage
             destinationMatrix: (nonnull MPSMatrix *) destinationMatrix
-        MPS_SWIFT_NAME(encode(commandBuffer:sourceTexture:destinationMatrix:));
+        MPS_SWIFT_NAME(encode(commandBuffer:sourceImage:destinationMatrix:));
+
+/*!
+ *  @abstract Encode a kernel that copies a MPSImageBatch to a MPSMatrix into a command buffer
+ *            using a MTLComputeCommandEncoder.
+ *  @discussion The kernel copies feature channels from sourceImage to the buffer
+ *              associated with destinationMatrix.  The kernel will not begin to execute until
+ *              after the command buffer has been enqueued and committed.
+ *              Each image will be copied to its own row in the matrix, starting with row
+ *              destinationMatrixOrigin.x.
+ *
+ *              NOTE: The destinationMatrix.dataType must match the feature channel data type in sourceImage.
+ *              NOTE: All the images in the source batch should be of the same size and have numberOfImages = 1.
+ *
+ *
+ *  @param  commandBuffer       A valid MTLCommandBuffer.
+ *  @param  sourceImages        A valid MPSImageBatch describing the images to copy from.
+ *  @param  destinationMatrix   A valid MPSMatrix or MPSTemporaryMatrix object describing the matrix to copy to.
+ *
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (nonnull MPSImageBatch *) sourceImages
+                 destinationMatrix: (nonnull MPSMatrix *) destinationMatrix
+    MPS_SWIFT_NAME(encodeBatch(commandBuffer:sourceImages:destinationMatrix:))
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+
+
 
 @end  /* MPSImageCopy */
 
@@ -104,7 +131,7 @@
  *              The operation is the reverse of MPSImageCopyToMatrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
 @interface  MPSMatrixCopyToImage : MPSKernel
 
 /*! @property   sourceMatrixOrigin
@@ -174,6 +201,34 @@
              destinationImage: (nonnull MPSImage *) destinationImage
 MPS_SWIFT_NAME(encode(commandBuffer:sourceMatrix:destinationImage:));
 
+
+/*!
+ *  @abstract Encode a kernel that copies a MPSMatrix to a MPSImageBatch into a command buffer
+ *            using a MTLComputeCommandEncoder.
+ *  @discussion The kernel copies feature channels from sourceImage to the buffer
+ *              associated with destinationMatrix.  The kernel will not begin to execute until
+ *              after the command buffer has been enqueued and committed.
+ *              Each image will be copied to its own row in the matrix, starting with row
+ *              destinationMatrixOrigin.x.
+ *
+ *              NOTE: The destinationMatrix.dataType must match the feature channel data type in sourceImage.
+ *              NOTE: All the images in the source batch should be of the same size and have numberOfImages = 1.
+ *
+ *
+ *  @param  commandBuffer       A valid MTLCommandBuffer.
+ *  @param  sourceMatrix        A valid MPSMatrix or MPSTemporaryMatrix object describing the source matrix.
+ *  @param  destinationImages   A valid MPSImageBatch describing the images to copy to.
+ *
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceMatrix: (nonnull MPSMatrix *) sourceMatrix
+                 destinationImages: (nonnull MPSImageBatch *) destinationImages
+MPS_SWIFT_NAME(encodeBatch(commandBuffer:sourceMatrix:destinationImages:))
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+
+
+
 @end  /* MPSMatrixCopyToImage */
 
 

```