#MPSCore.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h	2018-01-04 19:53:52.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h	2018-01-29 05:15:13.000000000 -0500
@@ -15,5 +15,6 @@
 #import <MPSCore/MPSImage.h>
 #import <MPSCore/MPSKernel.h>
 #import <MPSCore/MPSState.h>
+#import <MPSCore/MPSKeyedUnarchiver.h>
 
 #endif /* MPSCore_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2018-01-10 23:08:56.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2018-01-29 05:15:13.000000000 -0500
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
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-01-04 19:53:52.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-01-27 02:20:58.000000000 -0500
@@ -107,6 +107,24 @@
 @class MPSImage;
 typedef NSArray<MPSImage*>  MPSImageBatch;
 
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
@@ -565,9 +583,9 @@
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-
         MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
 
+
 /*!
  *  @method         writeBytes
  *  @abstract       Set the values inside MPSImage with the Buffer passed in.
@@ -599,6 +617,59 @@
  *                                               imageWidth * imageHeight * numberOfFeatureChannels and dataType should be inferred from pixelFormat
  *                                               defined in the Image Descriptor.
  *  @param          dataLayout                   The enum tells how to layout MPS data in the buffer.
+ *  @param          bytesPerRow                  Bytes to stride to point to next row(pixel just below current one) in the user buffer.
+ *  @param          bytesPerImage                Bytes to stride to point to next slice in the user buffer.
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
+     bytesPerImage: (NSUInteger)bytesPerImage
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
+ *  @param          bytesPerImage                Bytes to stride to point to next slice in the user buffer.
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
+     bytesPerImage: (NSUInteger)bytesPerImage
+            region: (MTLRegion)region
+featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
+        imageIndex: (NSUInteger)imageIndex
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+
+/*!
+ *  @method         readBytes
+ *  @abstract       Get the values inside MPSImage and put them in the Buffer passed in.
+ *  @param          dataBytes                    The array allocated by the user to be used to put data from MPSImage, the length should be
+ *                                               imageWidth * imageHeight * numberOfFeatureChannels and dataType should be inferred from pixelFormat
+ *                                               defined in the Image Descriptor.
+ *  @param          dataLayout                   The enum tells how to layout MPS data in the buffer.
  *  @param          imageIndex                   Image index in MPSImage to read from.
  *  @discussion     Use the enum to set data is coming in with what order. The data type will be determined by the pixelFormat
  *                  defined in the Image Descriptor. Region is full image, buffer width and height is same as MPSImage width and height.
@@ -632,7 +703,7 @@
  *              It is more efficient to use this method than to attempt to do this yourself with the texture property.
  *  @param      commandBuffer       The commandbuffer on which to synchronize   */
 -(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 @end
@@ -784,7 +855,7 @@
 +(nonnull instancetype) temporaryImageWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                       textureDescriptor: (const MTLTextureDescriptor * __nonnull) textureDescriptor
                                         featureChannels: (NSUInteger) featureChannels
-                            MPS_AVAILABLE_STARTING(macos(10.13.4));
+                            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*!
  *  @abstract       Help MPS decide which allocations to make ahead of time
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2018-01-29 05:15:13.000000000 -0500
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
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2018-01-04 19:53:52.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2018-01-27 01:56:09.000000000 -0500
@@ -19,7 +19,7 @@
 @class MPSKernel;
 @class MPSImageDescriptor;
     
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSStateResourceList : NSObject
 /*! @abstract Init an empty autoreleased resource list */
 +(nonnull instancetype) resourceList;
@@ -62,9 +62,9 @@
     typedef NS_ENUM(NSUInteger, MPSStateResourceType)
 #endif
     {
-        MPSStateResourceTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4)) MPS_SWIFT_NAME(none)  = 0,
-        MPSStateResourceTypeBuffer          MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4))  = 1,
-        MPSStateResourceTypeTexture         MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4))  = 2,
+        MPSStateResourceTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(none)  = 0,
+        MPSStateResourceTypeBuffer          MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  = 1,
+        MPSStateResourceTypeTexture         MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  = 2,
     }
 #if defined(DOXYGEN)
     MPSStateResourceType
@@ -158,12 +158,14 @@
  *                  This occurs when -resource or -resourceAtIndex: is called.
  *  @param          resourceList The list of resources to create. */
 -(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
-                          resourceList: (MPSStateResourceList * __nonnull) resourceList;
+                          resourceList: (MPSStateResourceList * __nonnull) resourceList
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract       Initialize a temporary state to hold a number of textures and buffers
  *  @discussion     The textures occur first in sequence*/
  +(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-                                            resourceList: (MPSStateResourceList * __nonnull) resourceList;
+                                            resourceList: (MPSStateResourceList * __nonnull) resourceList
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
  
 /*! @abstract Create a state object with a list of MTLResources
  *  @discussion     Because MPS prefers deferred allocation of resources
@@ -238,6 +240,16 @@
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
 
@@ -284,7 +296,8 @@
  *              This is necessary for all MTLStorageModeManaged resources. For other resources, including temporary
  *              resources (these are all MTLStorageModePrivate), nothing is done.
  *  @param      commandBuffer       The commandbuffer on which to synchronize   */
--(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer;
+-(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract       Get the number of bytes used to allocate underyling MTLResources
  *  @discussion     This is the size of the backing store of underlying MTLResources.
@@ -307,13 +320,13 @@
  *                  which case 0 will be returned.
  */
 -(NSUInteger)  resourceSize
-        MPS_AVAILABLE_STARTING( macos(10.13.4));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 /*! @abstract       Determine padding and sizing of result images
  *  @discussion     A MPSState has the opportunity to reconfigure the MPSImageDescriptor
  *                  used to create the filter result state and set the MPSKernel.offset
- *                  to the correct value.  By default, the MPSNNState does not modify the
+ *                  to the correct value.  By default, the MPSState does not modify the
  *                  descriptor.
  *
  *                  There is a order of operations defined for who may update the descriptor:
@@ -428,6 +441,23 @@
    
 typedef NSArray<MPSState*>  MPSStateBatch;
     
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
+    
 #ifdef __cplusplus
 }
 #endif

```