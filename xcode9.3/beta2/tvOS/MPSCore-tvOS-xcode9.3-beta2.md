#MPSCore.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h	2018-01-10 22:27:34.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h	2018-01-27 01:56:09.000000000 -0500
@@ -15,5 +15,6 @@
 #import <MPSCore/MPSImage.h>
 #import <MPSCore/MPSKernel.h>
 #import <MPSCore/MPSState.h>
+#import <MPSCore/MPSKeyedUnarchiver.h>
 
 #endif /* MPSCore_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2018-01-10 23:08:56.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2018-01-29 05:15:13.000000000 -0500
@@ -323,6 +323,10 @@
  *              will be used.  If you would like to specify which device to use, subclass the 
  *              NSCoder (NSKeyedUnarchiver, etc.) to conform to MPSDeviceProvider so that 
  *              the device can be gotten from the NSCoder.
+ *
+ *              See MPSKeyedUnarchiver for one implementation of this protocol. It reads files
+ *              prepared with the NSKeyedArchiver and allows you to set the MTLDevice that the
+ *              unarchived objects use.
  */
 @protocol   MPSDeviceProvider
     /*! @abstract   Return the device to use when making MPSKernel subclasses from the NSCoder */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-01-10 22:27:34.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-01-27 02:20:58.000000000 -0500
@@ -105,6 +105,26 @@
 
 @class MPSKernel;
 @class MPSImage;
+typedef NSArray<MPSImage*>  MPSImageBatch;
+
+/*! @abstract raise or lower the readcount of a batch by a set amount
+ *  @discussion     In some circumstances, a MPSImage may appear in a MPSImageBatch
+ *                  multiple times. This is particularly common when the MPSImage serves
+ *                  as an accumulator across the entire batch, such as when accumulating
+ *                  gradients for convolution weight update or batch statistics for
+ *                  batch normalization.  A naive function would then end up incrementing
+ *                  the state multiple times, probably leading to an error.
+ *
+ *                  MPSImageBatchIncrementReadCount() will efficiently increment the readCounts of
+ *                  each object in the batch only once, avoiding this problem. Non-temporary
+ *                  images and images with readCount already 0 will be ignored.
+ *
+ *  @param  batch   The MPSImageBatch to increment
+ *  @param  amount  The value to add to the read count for each unique image in the batch
+ *  @return         The number of different images in the batch
+ */
+NSUInteger MPSImageBatchIncrementReadCount( MPSImageBatch * __nonnull batch, NSInteger amount );
+
 
 /*! @abstract       A class  that allocates new MPSImage or MPSTemporaryImage
  *  @discussion     Sometimes it is prohibitively costly for MPS to figure out how
@@ -382,6 +402,12 @@
  */
 @property (copy, atomic, nullable)  NSString *label;
 
+/*! @abstract   The MPSImage from which this MPSImage was derived. Otherwise nil.
+ *  @discussion This will point to the original image if this image was created using
+ *              -batchRepresentation, -batchRepresentationWithRange: or
+ *              -subImageWithRange:.  */
+@property (readonly, nullable, retain, nonatomic)  MPSImage * parent;
+
 /*!
  *  @abstract   Initialize an empty image object
  *  @param      device              The device that the image will be used. May not be NULL.
@@ -394,6 +420,23 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                        imageDescriptor: (const MPSImageDescriptor * __nonnull) imageDescriptor;
 
+
+/*! @abstract   Use -batchRepresentation or -subImageWithFeatureChannelRange instead
+ *  @discussion Generally, you should call -batchRepresentation or -subImageWithFeatureChannelRange
+ *              instead because they are safer. This is provided so that these interfaces will work
+ *              with your MPSImage subclass.
+ *
+ *  @param  parent  The parent image that owns the texture. It may be a sub-image.
+ *  @param  sliceRange  The range of MTLTexture2dArray slices to be included in the sub-image
+ *  @param  featureChannels The number of feature channels in the new image. The number of images
+ *                          is inferred.
+ *  @return A MPSImage that references a subregion of the texel storage in parent instead of
+ *              using its own storage.  */
+-(nonnull instancetype) initWithParentImage: (MPSImage * __nonnull) parent
+                                 sliceRange: (NSRange) sliceRange
+                            featureChannels: (NSUInteger) featureChannels NS_DESIGNATED_INITIALIZER;
+
+
 /*!
  *  @abstract   Initialize an MPSImage object using Metal texture. Metal texture has been created by
  *              user for specific number of feature channels and number of images.
@@ -429,16 +472,143 @@
  */
 -(nonnull instancetype) init NS_UNAVAILABLE;
 
-/*!
- *  @method         setPurgeableState
- *  @abstract       Set (or query) the purgeability state of a MPSImage
+
+/*! @abstract       Make a representation of a MPSImage (batch) as a MPSImageBatch
+ *  @discussion     Before the MPSImageBatch was introduced, several images could be concatenated
+ *                  into a MPSImage as multiple image slices in a MTLTexture2DArray to make
+ *                  a image batch. If the image contained more than 4 feature channels, then each
+ *                  image would have round_up( feature channels / 4) slices and the total number
+ *                  of slices in the MPSImage would be slices * number of images.
+ *
+ *                  Because many devices can operate on texture arrays of no more than 2048 slices,
+ *                  storage in this format is limited. For example in InceptionV3, 2048 feature
+ *                  channels at its widest point, the largest batch size that can be processed in
+ *                  this way is 4, well under commonly accepted practice for training. Consequently,
+ *                  the older batching style is deprecated and the MPSImageBatch is introduced.
+ *                  It is also easier to manage sub-batches and to concatenate sub-batches for
+ *                  memory management with the MPSImageBatch, so this format is favored going forward.
+ *
+ *                  To facilitate forward migration, this method will prepare an array of MPSImages that
+ *                  each point to the appropriate set of slices in storage for the original image.
+ *                  Since they share storage, writes to the parent will alter the content of the
+ *                  children, and vice versa.
+ *
+ *                  If the original is a temporary image, the result will be a temporary image.
+ *                  It will hold 1 readCount on the original. When the readCount drops to 0, it
+ *                  will decrement the appropriate counter on the parent.
+ *
+ *                  This is a much cheaper form of the slice operator, and should be used instead
+ *                  when the slice operator does not need to operate out of place.
+ *
+ *  @param  subRange  The range of images in the original image from which the batch will be derived.
+ *  @return A MPSImageBatch referencing a subregion of the original batch image.
+ */
+-(MPSImageBatch * __nonnull)  batchRepresentationWithSubRange: (NSRange) subRange;
+ 
+ /*! @abstract    Make a MPSImageBatch that points to the individual images in the MPSImage
+  * @discussion   If the original is a temporary image, the result will be a temporary image.
+  *               It will hold 1 readCount on the original. When the readCount drops to 0, it
+  *               will decrement the appropriate counter on the parent.
+  *  @return A MPSImageBatch aliasing the texel storage in the original batch image */
+-(MPSImageBatch * __nonnull)  batchRepresentation;
+
+/* @abstract    Make a sub-image that points to a subset of feature channels in the original
+ * @discussion  This makes a MPSImage that points to a feature channel subregion within
+ *              the original image. It is a much cheaper form of the slice operator in both
+ *              memory usage and GPU time, and should be used instead when the slice operator
+ *              does not need to operate out of place and the feature channel range is a
+ *              multiple of 4.
+ *
+ *              If the original is a temporary image, the result will be a temporary image.
+ *              It will hold 1 readCount on the original. When the readCount drops to 0, it
+ *              will decrement the appropriate counter on the parent.
+ *
+ * @param       range     A range describing the sub-range within the MPSImage
+ *                        to make the subImage within. The location and length
+ *                        must be multiples of 4. If the length is too big, it
+ *                        will be reduced to fit in the image.
+ */
+-(MPSImage * __nonnull) subImageWithFeatureChannelRange: (NSRange) range;
+ 
+/*! @abstract       Get the number of bytes used to allocate underyling MTLResources
+ *  @discussion     This is the size of the backing store of underlying MTLResources.
+ *                  It does not include all storage used by the object, for example
+ *                  the storage used to hold the MPSImage instantiation and MTLTexture
+ *                  is not included. It only measures the size of the allocation
+ *                  used to hold the texels in the image. This value is subject to
+ *                  change between different devices and operating systems.
+ *
+ *                  Except when -initWithTexture:featureChannels: is used, most
+ *                  MPSImages (including MPSTemporaryImages) are allocated without
+ *                  a backing store. The backing store is allocated lazily when
+ *                  it is needed, typically when the .texture property is called.
+ *                  Consequently, in most cases, it should be inexpensive to make
+ *                  a MPSImage to see how much memory it will need, and release it
+ *                  if it is too large.
+ *
+ *                  This method may fail in certain circumstances, such as when the
+ *                  MPSImage is created with -initWithTexture:featureChannels:, in
+ *                  which case 0 will be returned. 0 will also be returned if
+ *                  it is a sub-image or sub-batch (.parent is not nil).
+ */
+-(NSUInteger)  resourceSize
+    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+
+/*! @abstract       Set (or query) the purgeability state of a MPSImage
  *  @discussion     Usage is per [MTLResource setPurgeableState:], except that the MTLTexture might be
  *                  MPSPurgeableStateAllocationDeferred, which means there is no texture to mark volatile / nonvolatile.
  *                  Attempts to set purgeability on MTLTextures that have not been allocated will be ignored.
  */
 - (MPSPurgeableState)setPurgeableState:(MPSPurgeableState)state;
 
+/*!
+ *  @method         readBytes
+ *  @abstract       Get the values inside MPSImage and put them in the Buffer passed in.
+ *  @param          dataBytes                    The array allocated by the user to be used to put data from MPSImage, the length should be
+ *                                               imageWidth * imageHeight * numberOfFeatureChannels and dataType should be inferred from pixelFormat
+ *                                               defined in the Image Descriptor.
+ *  @param          dataLayout                   The enum tells how to layout MPS data in the buffer.
+ *  @param          bytesPerRow                  Bytes to stride to point to next row(pixel just below current one) in the user buffer.
+ *  @param          featureChannelInfo           information user fills in to write to a set of feature channels in the image
+ *  @param          imageIndex                   Image index in MPSImage to write to.
+ *  @param          region                       region of the MPSImage to read from. A region is a structure with the origin in the Image from which to start
+ *                                               reading values and a size which represents the width and height of the rectangular region to read from.
+ *                                               The z direction denotes the number of images, thus for 1 image, origin.z = 0 and size.depth = 1
+ *  @discussion     Use the enum to set data is coming in with what order. The data type will be determined by the pixelFormat
+ *                  defined in the Image Descriptor.
+ */
+-(void)  readBytes: (void * __nonnull)dataBytes
+        dataLayout: (MPSDataLayout)dataLayout
+       bytesPerRow: (NSUInteger)bytesPerRow
+            region: (MTLRegion)region
+featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
+        imageIndex: (NSUInteger)imageIndex
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+
 
+/*!
+ *  @method         writeBytes
+ *  @abstract       Set the values inside MPSImage with the Buffer passed in.
+ *  @param          dataBytes                    The array allocated by the user to be used to put data from MPSImage, the length should be
+ *                                               imageWidth * imageHeight * numberOfFeatureChannels and dataType should be inferred from pixelFormat
+ *                                               defined in the Image Descriptor.
+ *  @param          dataLayout                   The enum tells how to layout MPS data in the buffer.
+ *  @param          bytesPerRow                  Bytes to stride to point to next row(pixel just below current one) in the user buffer.
+ *  @param          region                       region of the MPSImage to write to. A region is a structure with the origin in the Image from which to start
+ *                                               writing values and a size which represents the width and height of the rectangular region to write in.
+ *                                               The z direction denotes the number of images, thus for 1 image, origin.z = 0 and size.depth = 1
+ *  @param          featureChannelInfo           information user fills in to read from a set of feature channels in the image
+ *  @param          imageIndex                   Image index in MPSImage to write to.
+ *  @discussion     Use the enum to set data is coming in with what order. The data type will be determined by the pixelFormat
+ *                  defined in the Image Descriptor.
+ */
+-(void) writeBytes: (const void * __nonnull)dataBytes
+        dataLayout: (MPSDataLayout)dataLayout
+       bytesPerRow: (NSUInteger)bytesPerRow
+            region: (MTLRegion)region
+featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
+        imageIndex: (NSUInteger)imageIndex
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
 
 /*!
  *  @method         readBytes
@@ -448,6 +618,7 @@
  *                                               defined in the Image Descriptor.
  *  @param          dataLayout                   The enum tells how to layout MPS data in the buffer.
  *  @param          bytesPerRow                  Bytes to stride to point to next row(pixel just below current one) in the user buffer.
+ *  @param          bytesPerImage                Bytes to stride to point to next slice in the user buffer.
  *  @param          featureChannelInfo           information user fills in to write to a set of feature channels in the image
  *  @param          imageIndex                   Image index in MPSImage to write to.
  *  @param          region                       region of the MPSImage to read from. A region is a structure with the origin in the Image from which to start
@@ -459,10 +630,10 @@
 -(void)  readBytes: (void * __nonnull)dataBytes
         dataLayout: (MPSDataLayout)dataLayout
        bytesPerRow: (NSUInteger)bytesPerRow
+     bytesPerImage: (NSUInteger)bytesPerImage
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-
         MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
 
 /*!
@@ -473,6 +644,7 @@
  *                                               defined in the Image Descriptor.
  *  @param          dataLayout                   The enum tells how to layout MPS data in the buffer.
  *  @param          bytesPerRow                  Bytes to stride to point to next row(pixel just below current one) in the user buffer.
+ *  @param          bytesPerImage                Bytes to stride to point to next slice in the user buffer.
  *  @param          region                       region of the MPSImage to write to. A region is a structure with the origin in the Image from which to start
  *                                               writing values and a size which represents the width and height of the rectangular region to write in.
  *                                               The z direction denotes the number of images, thus for 1 image, origin.z = 0 and size.depth = 1
@@ -484,10 +656,12 @@
 -(void) writeBytes: (const void * __nonnull)dataBytes
         dataLayout: (MPSDataLayout)dataLayout
        bytesPerRow: (NSUInteger)bytesPerRow
+     bytesPerImage: (NSUInteger)bytesPerImage
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 
 /*!
  *  @method         readBytes
@@ -522,6 +696,14 @@
         imageIndex: (NSUInteger)imageIndex
         MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
 
+/*! @abstract   Flush the underlying MTLTexture from the device's caches, and invalidate any CPU caches if needed.
+ *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the image's MTLTexture, if any.
+ *              This is necessary for all MTLStorageModeManaged resources. For other resources, including temporary
+ *              resources (these are all MTLStorageModePrivate), and textures that have not yet been allocated, nothing is done.
+ *              It is more efficient to use this method than to attempt to do this yourself with the texture property.
+ *  @param      commandBuffer       The commandbuffer on which to synchronize   */
+-(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 @end
@@ -651,6 +833,29 @@
 +(nonnull instancetype) temporaryImageWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                       textureDescriptor: (const MTLTextureDescriptor * __nonnull) textureDescriptor;
 
+/*!
+ *  @abstract       Low level interface for creating a MPSTemporaryImage using a MTLTextureDescriptor
+ *  @discussion     This function provides access to MTLPixelFormats not typically covered by -initForCommandBuffer:imageDescriptor:
+ *                  The number of images will be inferred from number of slices in the descriptor.arrayLength and
+ *                  the number of feature channels.
+ *
+ *                  The following restrictions apply:
+ *
+ *                      MTLTextureType must be MTLTextureType2D or MTLTextureType2DArray
+ *                      MTLTextureUsage must contain at least one of MTLTextureUsageShaderRead, MTLTextureUsageShaderWrite
+ *                      MTLStorageMode must be MTLStorageModePrivate
+ *
+ *  @param commandBuffer        The command buffer on which the MPSTemporaryImage may be used
+ *  @param textureDescriptor    A texture descriptor describing the MPSTemporaryImage texture
+ *
+ *  @return     A valid MPSTemporaryImage.  The object will be released when the command buffer
+ *              is committed. The underlying texture will become invalid before this time
+ *              due to the action of the readCount property.
+ */
++(nonnull instancetype) temporaryImageWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                      textureDescriptor: (const MTLTextureDescriptor * __nonnull) textureDescriptor
+                                        featureChannels: (NSUInteger) featureChannels
+                            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*!
  *  @abstract       Help MPS decide which allocations to make ahead of time
@@ -707,6 +912,7 @@
 
 @end
 
+
     
 #ifdef __cplusplus
 }   // extern "C"
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2018-01-27 01:56:09.000000000 -0500
@@ -0,0 +1,54 @@
+//
+//  MPSKeyedArchiver.h
+//  MPSCore
+//
+//  Created by Ian Ollmann on 1/23/18.
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#ifndef MPSKeyedArchiver_h
+#define MPSKeyedArchiver_h
+#ifdef __cplusplus
+extern "C" {
+#endif
+    
+#import <MPSCore/MPSCoreTypes.h>
+
+/*! @class MPSKeyedUnarchiver
+ *  @abstract A NSKeyedArchiver that supports the MPSDeviceProvider protocol for MPSKernel decoding */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSKeyedUnarchiver : NSKeyedUnarchiver <MPSDeviceProvider>
+
+/* Common NSKeyedUnarchiver methods */
++ (nullable id)unarchiveObjectWithData: (NSData * __nonnull)data NS_UNAVAILABLE;
++ (nullable id)unarchiveObjectWithData: (NSData *__nonnull)data
+                                device: (__nonnull id <MTLDevice>) device;
++ (nullable id)unarchiveTopLevelObjectWithData:(NSData *__nonnull)data
+                                         error:(NSError * __nullable * __nullable)error NS_UNAVAILABLE;
++ (nullable id)unarchiveTopLevelObjectWithData:(NSData *__nonnull)data
+                                        device: (__nonnull id <MTLDevice>) device
+                                         error:(NSError * __nullable * __nullable)error;
+
++ (nullable id)unarchiveObjectWithFile:(NSString * __nonnull)path NS_UNAVAILABLE;
++ (nullable id)unarchiveObjectWithFile:(NSString * __nonnull)path
+                                device: (__nonnull id <MTLDevice>) device;
+
+- (nullable instancetype)init NS_UNAVAILABLE;
+- (nullable instancetype)initWithDevice: (__nonnull id <MTLDevice>) device;
+
+- (nonnull instancetype)initForReadingWithData:(NSData * __nonnull)data NS_UNAVAILABLE;
+- (nonnull instancetype)initForReadingWithData:(NSData * __nonnull)data
+                                        device: (__nonnull id <MTLDevice>) device;
+
+
+/*! @abstract   Reports which device to use for unarchiving MPSKernels */
+-(__nonnull id <MTLDevice>) mpsMTLDevice;
+@end
+    
+    
+#ifdef __cplusplus
+}
+#endif
+
+
+#endif /* MPSKeyedArchiver_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2018-01-10 23:23:27.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2018-01-27 01:56:09.000000000 -0500
@@ -15,10 +15,67 @@
     
 #import <MPSCore/MPSCoreTypes.h>
  
+@class MPSImage;
+@class MPSKernel;
+@class MPSImageDescriptor;
+    
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSStateResourceList : NSObject
+/*! @abstract Init an empty autoreleased resource list */
++(nonnull instancetype) resourceList;
+
+/*! @abstract Init a resource list with a nil terminated list of MTLTextureDescriptors */
++(nonnull instancetype) resourceListWithTextureDescriptors: (MTLTextureDescriptor *__nonnull) d, ...
+                            NS_REQUIRES_NIL_TERMINATION;
+
+/*! @abstract Init a resource list with a 0 terminated list of Buffer Sizes */
++(nonnull instancetype) resourceListWithBufferSizes: (NSUInteger) firstSize, ...
+                            NS_REQUIRES_NIL_TERMINATION;
+
+/*! @abstract Init an empty list */
+-(nonnull instancetype) init;
+
+/*! @abstract append a texture to the resource list */
+-(void) appendTexture: (MTLTextureDescriptor * __nonnull) descriptor;
+
+/*! @abstract append a buffer to the resource list */
+-(void) appendBuffer: (NSUInteger) size;
+
+@end
+    
+typedef struct MPSStateTextureInfo
+{
+    NSUInteger          width;          // MTLTexture.width
+    NSUInteger          height;         // MTLTexture.height
+    NSUInteger          depth;          // MTLTexture.depth
+    NSUInteger          arrayLength;    // MTLTexture.arrayLength
+    MTLPixelFormat      pixelFormat;    // MTLTexture.pixelFormat
+    MTLTextureType      textureType;    // MTLTexture.textureType
+    MTLTextureUsage     usage;          // MTLTexture.usage
+    
+    NSUInteger          _reserved[4];
+}MPSStateTextureInfo;
+    
+#if defined(DOXYGEN)
+    typedef enum MPSStateResourceType
+#else
+    typedef NS_ENUM(NSUInteger, MPSStateResourceType)
+#endif
+    {
+        MPSStateResourceTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(none)  = 0,
+        MPSStateResourceTypeBuffer          MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  = 1,
+        MPSStateResourceTypeTexture         MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  = 2,
+    }
+#if defined(DOXYGEN)
+    MPSStateResourceType
+#endif
+;
+
+
 /*!
  *  @class          MPSState
  *  @dependency     This depends on Metal Framework
- *  @abstract       An opaque data container for large storage in MPS CNN filters
+ *  @abstract       A semi-opaque data container for large storage in MPS CNN filters
  *  @discussion     Some MPS CNN kernels produce additional information beyond a
  *                  MPSImage. These may be pooling indices where the result came from,
  *                  convolution weights, or other information not contained in the
@@ -62,8 +119,99 @@
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 @interface MPSState : NSObject
 
+/******************************
+ *  States with one resource  *
+ ******************************/
+
+/*! @abstract Create a MPSState holding a temporary MTLBuffer
+ *  @param   cmdBuf     The command buffer against which the temporary resource is allocated
+ *  @param   bufferSize The size of the buffer in bytes
+ */
++(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                             bufferSize: (size_t) bufferSize;
+
+/*! @abstract Create a MPSState holding a temporary MTLTexture
+ *  @param   cmdBuf     The command buffer against which the temporary resource is allocated
+ *  @param   descriptor A descriptor for the new temporary texture
+ */
++(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                      textureDescriptor: (MTLTextureDescriptor * __nonnull) descriptor;
+
+/*! @abstract Create a new autoreleased temporary state object without underlying resource
+    @param cmdBuf  The command buffer with which the temporary resource is associated */
++(nonnull instancetype) temporaryStateWithCommandBuffer:(__nonnull id<MTLCommandBuffer>)cmdBuf;
+
+-(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
+                            bufferSize: (size_t) bufferSize;
+-(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
+                     textureDescriptor: (MTLTextureDescriptor * __nonnull) descriptor;
+
+/*! @abstract Create a MPSState with a non-temporary MTLResource
+ *  @param      resource    A MTLBuffer or MTLTexture. May be nil.  */
+-(nonnull instancetype) initWithResource: (__nullable id <MTLResource>) resource;
 -(nullable instancetype) init NS_UNAVAILABLE;
 
+
+
+/*! @abstract       Initialize a non-temporary state to hold a number of textures and buffers
+ *  @discussion     The allocation of each resource will be deferred  until it is needed.
+ *                  This occurs when -resource or -resourceAtIndex: is called.
+ *  @param          resourceList The list of resources to create. */
+-(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
+                          resourceList: (MPSStateResourceList * __nonnull) resourceList
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @abstract       Initialize a temporary state to hold a number of textures and buffers
+ *  @discussion     The textures occur first in sequence*/
+ +(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                                            resourceList: (MPSStateResourceList * __nonnull) resourceList
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+ 
+/*! @abstract Create a state object with a list of MTLResources
+ *  @discussion     Because MPS prefers deferred allocation of resources
+ *                  your application should use -initWithTextures:bufferSizes:bufferCount:
+ *                  whenever possible. This method is useful for cases when the
+ *                  MTLResources must be initialized by the CPU. */
+-(nonnull instancetype) initWithResources: (NSArray<id <MTLResource>>*__nullable) resources;
+
+
+/*! @abstract   Return the number of MTLResource objects held by the state */
+@property (readonly, nonatomic)  NSUInteger resourceCount;
+
+/*! @abstract   Get the MTLResource at the indicated index
+ *  @discussion  By convention, except where otherwise documented, the MTLResources
+ *               held by the MPSState are private to the MPSState object, owned
+ *               by the MPSState subclass author. If the MPSState subclass
+ *               author is MPS, then the identity (e.g. texture vs. buffer)
+ *               and information contained in the resource should be considered
+ *               implementation dependent. It may change by operating system
+ *               version or device. If you are the author of the subclass then it
+ *               is for your own use, and MPS will not look at it, except perhaps
+ *               so as to pass it to a custom kernel.  Otherwise, the method is made
+ *               available to facilitate debugging and to allow you to write your own
+ *               state objects. Provide accessors to read this information
+ *               in a defined format.
+ *
+ *  @param  index   The index of the MTLResource to retrieve
+ *  @param  allocateMemory  It is very important to avoid allocating memory to hold
+ *               MTLResources until it is absolutely necessary, especially when working
+ *               with temporary MPSStates. When allocateMemory is set to NO and the
+ *               resource has not yet been allocated, nil will be returned instead.
+ *               If you just need information about the resource such as buffer size
+ *               or MTLTexture properties, but not the resource itself, please use
+ *               -bufferSizeAtIndex: or -textureInfoAtIndex: instead, as these will
+ *               not force the creation of the MTLResource.
+ */
+-(__nullable id <MTLResource>) resourceAtIndex: (NSUInteger) index
+                                allocateMemory: (BOOL) allocateMemory;
+
+
+/*******************
+ *   All states    *
+ *******************/
+#pragma mark -
+#pragma mark All MPSStates
+
 /*
  *  @abstract       The number of times temporary data may be read by a MPSCNNKernel
  *                  before its contents become undefined.
@@ -92,6 +240,16 @@
  *                  The Metal API Validation layer will assert if a temporary MPSState is
  *                  deallocated with non-zero readCount to help identify cases when resources
  *                  are not returned promptly.
+ *
+ *                  ReadCount behavior for MPSStateBatches:
+ *                      In some cases, the same state object is used for the entire batch.
+ *                  This is common when the filter needs to accumulate state over an entire
+ *                  batch, such as during weight update for convolution or statistics accumulation
+ *                  in batch normalization. In such cases, the single MPSState accumulator
+ *                  is represented as a MPSStateBatch with batch.count pointers to the same
+ *                  MPSState object.  When MPS decrements the read count on states or images
+ *                  in a batch it only does so on unique objects. Your application should follow
+ *                  the same convention. MPSStateBatchIncrementReadCount() is provided to help you.
  */
 @property (readwrite, nonatomic)  NSUInteger  readCount;
 
@@ -107,7 +265,8 @@
  *                  their reference count reaches 0. (Reference and read counts are different
  *                  things.)  Since the lifetimes of temporary and non-temporary MPSState
  *                  objects vary widely, it can be important to know what sort of state
- *                  object it is so that it can be handled correctly.
+ *                  object it is so that it can be handled correctly.  MPSStates without
+ *                  a resource are not temporary.
  */
 @property (readonly, nonatomic) BOOL    isTemporary;
 
@@ -119,8 +278,185 @@
 @property (nullable, copy, atomic) NSString *label;
 
 
+/*! @abstract Return the buffer size of the MTLBuffer at index or 0 if it is not a MTLBuffer
+ *  @discussion Does not force allocation of the MTLResource */
+-(NSUInteger) bufferSizeAtIndex: (NSUInteger) index;
+
+/*! @abstract Return the texture size {width,height,depth} or {0,0,0} if it is not a MTLTexture
+ *  @discussion Does not force allocation of the MTLResource */
+-(MPSStateTextureInfo) textureInfoAtIndex: (NSUInteger) index;
+
+/*! @abstract Return YES if the resource at index is a buffer
+ *  @discussion Does not force allocation of the MTLResource */
+-(MPSStateResourceType) resourceTypeAtIndex:(NSUInteger) index;
+
+
+/*! @abstract   Flush any copy of MTLResources held by the state from the device's caches, and invalidate any CPU caches if needed.
+ *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the state's MTLResources.
+ *              This is necessary for all MTLStorageModeManaged resources. For other resources, including temporary
+ *              resources (these are all MTLStorageModePrivate), nothing is done.
+ *  @param      commandBuffer       The commandbuffer on which to synchronize   */
+-(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @abstract       Get the number of bytes used to allocate underyling MTLResources
+ *  @discussion     This is the size of the backing store of underlying MTLResources.
+ *                  It does not include all storage used by the object, for example
+ *                  the storage used to hold the MPSState instantiation and MTLTexture
+ *                  or MTLBuffer is not included. It only measures the size of the
+ *                  allocation used to hold the texels in the texture or bytes in the
+ *                  buffer. This value is subject to change between different devices
+ *                  and operating systems.
+ *
+ *                  Except when -initWithResource: is used, most MPSStates are allocated
+ *                  without a backing store. The backing store is allocated lazily when
+ *                  it is needed, typically when the .texture property is called.
+ *                  Consequently, in most cases, it should be inexpensive to make
+ *                  a MPSImage to see how much memory it will need, and release it
+ *                  if it is too large.
+ *
+ *                  This method may fail in certain circumstances, such as when the
+ *                  MPSImage is created with -initWithTexture:featureChannels:, in
+ *                  which case 0 will be returned.
+ */
+-(NSUInteger)  resourceSize
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+
+/*! @abstract       Determine padding and sizing of result images
+ *  @discussion     A MPSState has the opportunity to reconfigure the MPSImageDescriptor
+ *                  used to create the filter result state and set the MPSKernel.offset
+ *                  to the correct value.  By default, the MPSState does not modify the
+ *                  descriptor.
+ *
+ *                  There is a order of operations defined for who may update the descriptor:
+ *
+ *                      1) Default padding code runs based on the MPSNNPaddingMethod in
+ *                          the MPSCNNKernel.padding. This creates the descriptor and
+ *                          picks a starting value for the MPSCNNKernel.offset.
+ *                      2) MPSStates are called in order to apply this function and update
+ *                          the offset.
+ *                      3) The MPSNNPadding custom padding method of the same name is called.
+ *                      4)
+ *
+ *
+ *                  Some code that may prove helpful:
+ *
+ *                  @code
+ *                  const int centeringPolicy = 0;  // When kernelSize is even: 0 pad bottom right. 1 pad top left.    Centers the kernel for even sized kernels.
+ *
+ *                  typedef enum Style{
+ *                      StyleValidOnly = -1,
+ *                      StyleSame = 0,
+ *                      StyleFull = 1
+ *                  }Style;
+ *
+ *                  // Typical destination size in one dimension for forward filters (most filters)
+ *                  static int DestSize( int sourceSize, int stride, int filterWindowSize, Style style ){
+ *                      sourceSize += style * (filterWindowSize - 1);       // adjust how many pixels we are allowed to read
+ *                      return (sourceSize + stride - 1) / stride;          // sourceSize / stride, round up
+ *                  }
+ *
+ *                  // Typical destination size in one dimension for reverse filters (e.g. convolution transpose)
+ *                  static int DestSizeReverse( int sourceSize, int stride, int filterWindowSize, Style style ){
+ *                      return (sourceSize-1) * stride +        // center tap for the last N-1 results. Take stride into account
+ *                              1 +                             // center tap for the first result
+ *                              style * (filterWindowSize-1);   // add or subtract (or ignore) the filter extent
+ *                  }
+ *
+ *                  // Find the MPSOffset in one dimension
+ *                  static int Offset( int sourceSize, int stride, int filterWindowSize, Style style ){
+ *                      // The correction needed to adjust from position of left edge to center per MPSOffset definition
+ *                      int correction = filterWindowSize / 2;
+ *
+ *                      // exit if all we want is to start consuming pixels at the left edge of the image.
+ *                      if( 0 )
+ *                          return correction;
+ *
+ *                      // Center the area consumed in the source image:
+ *                      // Calculate the size of the destination image
+ *                      int destSize = DestSize( sourceSize, stride, filterWindowSize, style ); // use DestSizeReverse here instead as appropriate
+ *
+ *                      // calculate extent of pixels we need to read in source to populate the destination
+ *                      int readSize = (destSize-1) * stride + filterWindowSize;
+ *
+ *                      // calculate number of missing pixels in source
+ *                      int extraSize = readSize - sourceSize;
+ *
+ *                      // number of missing pixels on left side
+ *                      int leftExtraPixels = (extraSize + centeringPolicy) / 2;
+ *
+ *                      // account for the fact that the offset is based on the center pixel, not the left edge
+ *                      return correction - leftExtraPixels;
+ *                  }
+ *                  @endcode
+ *
+ *  @param          sourceImages        The list of source images to be used
+ *  @param          sourceStates        The list of source states to be used
+ *  @param          kernel              The MPSKernel the padding method will be applied to. Set the kernel.offset
+ *  @param          inDescriptor        MPS will prepare a starting guess based on the padding policy (exclusive of
+ *                                      MPSNNPaddingMethodCustom) set for the object. You should adjust the offset
+ *                                      and image size accordingly. It is on an autoreleasepool.
+ *
+ *  @return         The MPSImageDescriptor to use to make a MPSImage to capture the results from the filter.
+ *                  The MPSImageDescriptor is assumed to be on an autoreleasepool. Your method must also set the
+ *                  kernel.offset property.
+ */
+-(MPSImageDescriptor * __nonnull) destinationImageDescriptorForSourceImages: (NSArray <MPSImage *> *__nonnull) sourceImages
+                                                               sourceStates: (NSArray <MPSState *> * __nullable) sourceStates
+                                                                  forKernel: (MPSKernel * __nonnull) kernel
+                                                        suggestedDescriptor: (MPSImageDescriptor * __nonnull) inDescriptor;
+
+
+
+
+/*! @abstract Get the private MTLResource underlying the MPSState
+ *  @discussion  When the state is not directly initialized with a MTLResource,
+ *               the actuall MTLResource creation is deferred. Especially with
+ *               temporary resources, it is important to delay this creation
+ *               as late as possible to avoid increasing the memory footprint.
+ *               The memory is returned for reuse when the readCount = 0. Calling
+ *               the -resource method will force the resource to be allocated,
+ *               so you should not use it lightly, for purposes such as finding
+ *               the MTLPixelFormat of a texture in the state.
+ *
+ *               By convention, except where otherwise documented, the MTLResources
+ *               held by the MPSState are private to the MPSState object, owned
+ *               by the MPSState subclass author. If the MPSState subclass
+ *               author is MPS, then the identity (e.g. texture vs. buffer)
+ *               and information contained in the resource should be considered
+ *               implementation dependent. It may change by operating system
+ *               version or device. If you are the author of the subclass then it
+ *               is for your own use, and MPS will not look at it, except perhaps
+ *               so as to pass it to a custom kernel.  Otherwise, the method is made
+ *               available to facilitate debugging and to allow you to write your own
+ *               state objects.
+ */
+@property (readonly, nonatomic, retain, nullable) id <MTLResource> resource
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -resourceAtIndex:allocateMemory: instead",
+        macos(10.13, 10.13.4), ios(11.0,12.0), tvos(11.0, 12.0));
+
+
 @end
    
+typedef NSArray<MPSState*>  MPSStateBatch;
+    
+/*! @abstract raise or lower the readcount of a batch by a set amount
+ *  @discussion     In some circumstances, a MPSState may appear in a MPSStateBatch
+ *                  multiple times. This is particularly common when the MPSState serves
+ *                  as an accumulator across the entire batch, such as when accumulating
+ *                  gradients for convolution weight update or batch statistics for
+ *                  batch normalization.  A naive function would then end up incrementing
+ *                  the state multiple times, probably leading to an error.
+ *
+ *                  MPSStateBatchIncrementReadCount() will efficiently increment the
+ *                  readCounts of each object in the batch only once, avoiding this problem.
+ *
+ *  @param  batch   The MPSStateBatch to increment
+ *  @param  amount  The value to add to the read count for each unique state in the batch
+ *  @return  The number of different objects in the batch
+ */
+ NSUInteger MPSStateBatchIncrementReadCount( MPSStateBatch * __nullable batch, NSInteger amount );
     
 #ifdef __cplusplus
 }

```