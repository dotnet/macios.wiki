#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/9569

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2020-03-06 13:48:41.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2020-06-18 10:48:57.000000000 -0400
@@ -92,7 +92,7 @@
     MTLDataTypePointer API_AVAILABLE(macos(10.13), ios(11.0)) = 60,
 
     MTLDataTypeRenderPipeline  API_AVAILABLE(macos(10.14), ios(13.0)) = 78,
-    MTLDataTypeComputePipeline API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos) = 79,
+    MTLDataTypeComputePipeline API_AVAILABLE(ios(13.0),macos(10.16)) = 79,
     MTLDataTypeIndirectCommandBuffer   API_AVAILABLE(macos(10.14), ios(12.0)) = 80,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2020-03-06 13:50:50.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2020-06-18 10:48:57.000000000 -0400
@@ -17,7 +17,6 @@
 @protocol MTLComputePipelineState;
 @protocol MTLIndirectCommandBuffer;
 
-
 /*!
  * @protocol MTLArgumentEncoder
  * @discussion MTLArgumentEncoder encodes buffer, texture, sampler, and constant data into a buffer.
@@ -121,13 +120,13 @@
  * @method setComputePipelineState:atIndex
  * @brief Sets a compute pipeline state at a given bind point index
  */
-- (void)setComputePipelineState:(nullable id <MTLComputePipelineState>)pipeline atIndex:(NSUInteger)index API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos);
+- (void)setComputePipelineState:(nullable id <MTLComputePipelineState>)pipeline atIndex:(NSUInteger)index API_AVAILABLE(ios(13.0),macos(10.16));
 
 /*!
  * @method setComputePipelineStates:withRange
  * @brief Set an array of compute pipeline states at a given bind point index range
  */
-- (void)setComputePipelineStates:(const id <MTLComputePipelineState> __nullable [__nonnull])pipelines withRange:(NSRange)range API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos);
+- (void)setComputePipelineStates:(const id <MTLComputePipelineState> __nullable [__nonnull])pipelines withRange:(NSRange)range API_AVAILABLE(ios(13.0),macos(10.16));
 
 /*!
  * @method setIndirectCommandBuffer:atIndex
@@ -141,6 +140,7 @@
  */
 - (void)setIndirectCommandBuffers:(const id <MTLIndirectCommandBuffer> __nullable [__nonnull])buffers withRange:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0));
 
+
 /*!
  * @method newArgumentEncoderForBufferAtIndex:
  * @brief Returns a pointer to a new MTLArgumentEncoder that can be used to encode the an argument buffer
@@ -149,6 +149,10 @@
  */
 - (nullable id<MTLArgumentEncoder>)newArgumentEncoderForBufferAtIndex:(NSUInteger)index API_AVAILABLE(macos(10.13), ios(11.0));
 
+
+
+
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h	2020-06-18 10:48:57.000000000 -0400
@@ -0,0 +1,103 @@
+//
+//  MTLBinaryArchive.h
+//  Metal
+//
+//  Copyright (c) 2020 Apple Inc. All rights reserved.
+//
+
+
+#import <Metal/MTLDefines.h>
+#import <Metal/MTLDevice.h>
+@class MTLComputePipelineDescriptor;
+@class MTLRenderPipelineDescriptor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+MTL_EXTERN NSErrorDomain const MTLBinaryArchiveDomain API_AVAILABLE(macos(10.16), ios(14.0));
+
+typedef NS_ENUM(NSUInteger, MTLBinaryArchiveError)
+{
+    MTLBinaryArchiveErrorNone = 0,
+    MTLBinaryArchiveErrorInvalidFile = 1,
+    MTLBinaryArchiveErrorUnexpectedElement = 2,
+    MTLBinaryArchiveErrorCompilationFailure = 3,
+} API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @class MTLBinaryArchiveDescriptor
+ @abstract A class used to indicate how an archive should be created
+ */
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLBinaryArchiveDescriptor : NSObject <NSCopying>
+
+/*!
+ @property url
+ @abstract The file URL from which to open a MTLBinaryArchive, or nil to create an empty MTLBinaryArchive.
+ */
+@property (readwrite, nullable, nonatomic, copy) NSURL *url;
+
+@end
+
+/*!
+ @protocol MTLBinaryArchive
+ @abstract A container of pipeline state descriptors and their associated compiled code.
+ @discussion A MTLBinaryArchive allows to persist compiled pipeline state objects for a device, which can be used to skip recompilation on a subsequent run of the app.
+ One or more archives may be supplied in the descriptor of a pipeline state, allowing the device to attempt to look up compiled code in them before performing compilation.
+ If no archives are provided, or no archives contain the requested content, the pipeline state is created by compiling the code as usual.
+ Note that software updates of the OS or device drivers may cause the archive to become outdated, causing the lookup to fail and the usual path performing on-demand compilation is taken.
+ A MTLBinaryArchive is populated by adding functions from pipeline state descriptors to it, indicating which compiled code should be persisted in the archive.
+ Once all desired pipeline state descriptors have been added, use serializeToURL:error: to write the contents for the current device to disk.
+ MTLBinaryArchive files generated for multiple different devices can be combined using the "lipo" tool into a single archive, which can then be shipped with the application.
+ It is possible to maintain different archive files for different contexts; for example each level in a game may use a different cache object.
+ Note: Metal maintains a separate cache of pipeline states on behalf of each app that contains all compiled code; this cache is populated as compilation occurs.
+ This cache will automatically accelerate pipeline state creation after a pipeline is created for the first time.
+ Use MTLBinaryArchive to augment that cache by accelerating pipeline state creation even on the first run of an app.
+ Updating a MTLBinaryArchive at runtime in a shipping app configuration is not recommended; such a scenario requires corruption resiliency, careful storage space management and may cache hard-to-reproduce errors.
+ These kind of issues are handled transparently by the Metal maintained cache, therefore we recommend that MTLBinaryArchive is populated during development time and shipped as an asset.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0))
+@protocol MTLBinaryArchive <NSObject>
+
+/*!
+ @property label
+ @abstract A string to help identify this object.
+ */
+@property (nullable, copy, atomic) NSString *label;
+
+/*!
+ @property device
+ @abstract The device this resource was created against.  This resource can only be used with this device.
+ */
+@property (readonly) id<MTLDevice> device;
+
+/*!
+ @method addComputePipelineFunctionsWithDescriptor:error:
+ @abstract Add the function(s) from a compute pipeline state to the archive.
+ @param descriptor The descriptor from which function(s) will be added.
+ @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLBinaryArchiveDomain domain.
+ @return Whether or not the addition succeeded. Functions referenced multiple times are silently accepted.
+ */
+- (BOOL) addComputePipelineFunctionsWithDescriptor:(MTLComputePipelineDescriptor*)descriptor error:(NSError**)error;
+
+/*!
+ @method addRenderPipelineFunctionsWithDescriptor:error:
+ @abstract Add the function(s) from a render pipeline state to the archive.
+ @param descriptor The descriptor from which function(s) will be added.
+ @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLBinaryArchiveDomain domain.
+ @return Whether or not the addition succeeded. Functions referenced multiple times are silently accepted.
+ */
+- (BOOL) addRenderPipelineFunctionsWithDescriptor:(MTLRenderPipelineDescriptor*)descriptor error:(NSError**)error;
+
+/*!
+ @method serializeToURL:error:
+ @abstract Write the contents of a MTLBinaryArchive to a file.
+ @discussion Persisting the archive to a file allows opening the archive on a subsequent instance of the app, making available the contents without recompiling.
+ @param url The file URL to which to write the file
+ @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLBinaryArchiveDomain domain. Other possible errors can be file access or I/O related.
+ @return Whether or not the writing the file succeeded.
+ */
+- (BOOL) serializeToURL:(NSURL*)url error:(NSError**)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2020-03-06 13:50:50.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2020-06-18 10:48:56.000000000 -0400
@@ -13,6 +13,7 @@
 #import <Metal/MTLTexture.h>
 #import <Metal/MTLFence.h>
 #import <Metal/MTLRenderPass.h>
+#import <Metal/MTLBlitPass.h>
 
 NS_ASSUME_NONNULL_BEGIN
 /*!
@@ -206,5 +207,41 @@
 - (void)optimizeIndirectCommandBuffer:(id <MTLIndirectCommandBuffer>)indirectCommandBuffer withRange:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0));
 
 
+/*!
+ @method sampleCountersInBuffer:atSampleIndex:withBarrier:
+ @abstract Sample hardware counters at this point in the blit encoder and
+ store the counter sample into the sample buffer at the specified index.
+ @param sampleBuffer The sample buffer to sample into
+ @param sampleIndex The index into the counter buffer to write the sample.
+ @param barrier Insert a barrier before taking the sample.  Passing
+ YES will ensure that all work encoded before this operation in the encoder is
+ complete but does not isolate the work with respect to other encoders.  Passing
+ NO will allow the sample to be taken concurrently with other operations in this
+ encoder.
+ In general, passing YES will lead to more repeatable counter results but
+ may negatively impact performance.  Passing NO will generally be higher performance
+ but counter results may not be repeatable.
+ @discussion On devices where MTLCounterSamplingPointAtBlitBoundary is unsupported,
+ this method is not available and will generate an error if called.
+ */
+-(void)sampleCountersInBuffer:(id<MTLCounterSampleBuffer>)sampleBuffer
+                atSampleIndex:(NSUInteger)sampleIndex
+                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.15), ios(14.0));
+
+/*!
+ @method resolveCounters:inRange:destinationBuffer:destinationOffset:
+ @param sampleBuffer The sample buffer to resolve.
+ @param range The range of indices to resolve.
+ @param destinationBuffer The buffer to resolve values into.
+ @param destinationOffset The offset to begin writing values out to.  This must be a multiple of
+ the minimum constant buffer alignment.
+ @abstract Resolve the counters from the raw buffer to a processed buffer.
+ @discussion Samples that encountered an error during resolve will be set to
+ MTLCounterErrorValue.
+ */
+-(void)resolveCounters:(id<MTLCounterSampleBuffer>)sampleBuffer
+               inRange:(NSRange)range
+     destinationBuffer:(id<MTLBuffer>)destinationBuffer
+     destinationOffset:(NSUInteger)destinationOffset API_AVAILABLE(macos(10.15), ios(14.0));
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h	2020-06-18 10:47:31.000000000 -0400
@@ -0,0 +1,85 @@
+//
+//  MTLBlitPass.h
+//  Metal
+//
+//  Created by Rini Patel on 2/11/20.
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+#import <Foundation/Foundation.h>
+#import <Metal/MTLDefines.h>
+
+
+#import <Metal/MTLTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+@protocol MTLDevice;
+
+@protocol MTLCounterSampleBuffer;
+#define MTLCounterDontSample ((NSUInteger)-1)
+#define MTLMaxBlitPassSampleBuffers 4
+
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLBlitPassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
+/*!
+@property sampleBuffer
+@abstract The sample buffer to store samples for the blit-pass defined samples.
+If sampleBuffer is non-nil, the sample indices will be used to store samples into
+the sample buffer.  If no sample buffer is provided, no samples will be taken.
+If any of the sample indices are specified as MTLCounterDontSample, no sample
+will be taken for that action.
+*/
+@property (nullable, nonatomic, retain) id<MTLCounterSampleBuffer> sampleBuffer;
+
+/*!
+ @property startOfEncoderSampleIndex
+ @abstract The sample index to use to store the sample taken at the start of
+ command encoder processing.  Setting the value to MTLCounterDontSample will cause
+ this sample to be omitted.
+ @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a blit pass will fail.
+ */
+@property (nonatomic) NSUInteger startOfEncoderSampleIndex;
+/*!
+ @property endOfEncoderSampleIndex
+ @abstract The sample index to use to store the sample taken at the end of
+ Command encoder processing.  Setting the value to MTLCounterDontSample will cause
+ this sample to be omitted.
+ @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a blit pass will fail.
+ */
+@property (nonatomic) NSUInteger endOfEncoderSampleIndex;
+@end
+
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLBlitPassSampleBufferAttachmentDescriptorArray : NSObject
+/* Individual attachment state access */
+- (MTLBlitPassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
+
+/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
+- (void)setObject:(nullable MTLBlitPassSampleBufferAttachmentDescriptor *)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
+
+@end
+
+/*!
+ @class MTLBlitPassDescriptor
+ @abstract MTLBlitPassDescriptor represents a collection of attachments to be used to create a concrete blit command encoder
+ */
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLBlitPassDescriptor : NSObject <NSCopying>
+
+/*!
+ @method blitPassDescriptor
+ @abstract Create an autoreleased default frame buffer descriptor
+ */
++ (MTLBlitPassDescriptor *)blitPassDescriptor;
+
+
+/*!
+ @property sampleBufferAttachments
+ @abstract An array of sample buffers and associated sample indices.
+ */
+@property (readonly) MTLBlitPassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h	2020-05-02 22:41:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h	2020-06-09 23:59:24.000000000 -0400
@@ -39,12 +39,6 @@
 
 MTL_EXTERN API_AVAILABLE(macos(10.15), ios(13.0))
 @interface MTLCaptureDescriptor: NSObject <NSCopying>
-{
-@private
-    id _captureObject;
-    MTLCaptureDestination _destination;
-    NSURL *_outputURL;
-}
 
 /**
     @brief The object that is captured.
@@ -71,11 +65,6 @@
 
 MTL_EXTERN API_AVAILABLE(macos(10.13), ios(11.0))
 @interface MTLCaptureManager : NSObject
-{
-@private
-    BOOL _isCapturing;
-    id<MTLCaptureScope> _defaultCaptureScope;
-}
 
 /** Retrieves the shared capture manager for this process. There is only one capture manager per process.
     The capture manager allows the user to create capture scopes and trigger captures from code.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2020-03-06 13:50:50.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2020-06-18 10:47:30.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <Metal/MTLDefines.h>
-
+    
 NS_ASSUME_NONNULL_BEGIN
 @protocol MTLDevice;
 @protocol MTLCommandQueue;
@@ -19,8 +19,10 @@
 @protocol MTLDrawable;
 @protocol MTLCommandBuffer;
 @protocol MTLEvent;
+@protocol MTLLogContainer;
 @class MTLRenderPassDescriptor;
-
+@class MTLComputePassDescriptor;
+@class MTLBlitPassDescriptor;
 /*!
  @enum MTLCommandBufferStatus
  
@@ -106,6 +108,97 @@
     MTLCommandBufferErrorDeviceRemoved API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios) = 11,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
+/*!
+ @abstract Key in the userInfo for MTLCommandBufferError NSErrors. Value is an NSArray of MTLCommandBufferEncoderInfo objects in recorded order if an appropriate MTLCommandBufferErrorOption was set, otherwise the key will not exist in the userInfo dictionary.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXTERN NSErrorUserInfoKey const MTLCommandBufferEncoderInfoErrorKey;
+
+/*!
+ @abstract Options for controlling the error reporting for Metal command buffer objects.
+ 
+ @constant MTLCommandBufferErrorOptionNone
+ No special error reporting.
+ 
+ @constant MTLCommandBufferErrorOptionEncoderExecutionStatus
+ Provide the execution status of the individual encoders within the command buffer. In the event of a command buffer error, populate the `userInfo` dictionary of the command buffer's NSError parameter, see MTLCommandBufferEncoderInfoErrorKey and MTLCommandBufferEncoderInfo. Note that enabling this error reporting option will negatively affect CPU performance, so testing for impact is suggested.
+ */
+typedef NS_OPTIONS(NSInteger, MTLCommandBufferErrorOption) {
+    MTLCommandBufferErrorOptionNone = 0,
+    MTLCommandBufferErrorOptionEncoderExecutionStatus = 1 << 0,
+} API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @abstract The error states for a Metal command encoder after command buffer execution.
+ 
+ @constant MTLCommandEncoderErrorStateUnknown
+ The state of the commands associated with the encoder is unknown (the error information was likely not requested).
+ 
+ @constant MTLCommandEncoderErrorStateCompleted
+ The commands associated with the encoder were completed.
+ 
+ @constant MTLCommandEncoderErrorStateAffected
+ The commands associated with the encoder were affected by an error, which may or may not have been caused by the commands themselves, and failed to execute in full.
+ 
+ @constant MTLCommandEncoderErrorStatePending
+ The commands associated with the encoder never started execution.
+ 
+ @constant MTLCommandEncoderErrorStateFaulted
+ The commands associated with the encoder caused an error.
+ */
+typedef NS_ENUM(NSInteger, MTLCommandEncoderErrorState) {
+    MTLCommandEncoderErrorStateUnknown = 0,
+    MTLCommandEncoderErrorStateCompleted = 1,
+    MTLCommandEncoderErrorStateAffected = 2,
+    MTLCommandEncoderErrorStatePending = 3,
+    MTLCommandEncoderErrorStateFaulted = 4,
+} API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @class MTLCommandBufferDescriptor
+ @abstract An object that you use to configure new Metal command buffer objects.
+*/
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLCommandBufferDescriptor : NSObject <NSCopying>
+
+/*!
+ @property retainedReferences
+ @abstract If YES, the created command buffer holds strong references to objects needed for it to execute. If NO, the created command buffer does not hold strong references to objects needed for it to execute.
+*/
+@property (readwrite, nonatomic) BOOL retainedReferences;
+
+/*!
+ @property errorOptions
+ @abstract A set of options to influence the error reporting of the created command buffer. See MTLCommandBufferErrorOption.
+*/
+@property (readwrite, nonatomic) MTLCommandBufferErrorOption errorOptions;
+
+@end // MTLCommandBufferDescriptor
+
+/*!
+ @abstract Provides execution status information for a Metal command encoder.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0))
+@protocol MTLCommandBufferEncoderInfo <NSObject>
+
+/*!
+ @abstract The debug label given to the associated Metal command encoder at command buffer submission.
+*/
+@property (readonly, nonatomic) NSString* label;
+
+/*!
+ @abstract The debug signposts inserted into the associated Metal command encoder.
+*/
+@property (readonly, nonatomic) NSArray<NSString*>* debugSignposts;
+
+/*!
+ @abstract The error state of the associated Metal command encoder.
+*/
+@property (readonly, nonatomic) MTLCommandEncoderErrorState errorState;
+
+@end // MTLCommandBufferEncoderInfo
+
+
 typedef void (^MTLCommandBufferHandler)(id <MTLCommandBuffer>);
 
 /*!
@@ -151,6 +244,11 @@
 @property (readonly) BOOL retainedReferences;
 
 /*!
+ @abstract The set of options configuring the error reporting of the created command buffer.
+*/
+@property (readonly) MTLCommandBufferErrorOption errorOptions API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
  @property label
  @abstract A string to help identify this object.
  */
@@ -160,6 +258,12 @@
 @property (readonly) CFTimeInterval kernelEndTime API_AVAILABLE(macos(10.15), macCatalyst(13.0), ios(10.3));
 
 /*!
+@property logs
+@abstract Logs generated by the command buffer during execution of the GPU commands. Valid after GPU execution is completed
+*/
+@property (readonly) id<MTLLogContainer> logs API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
  @property GPUStartTime
  @abstract The host time in seconds that GPU starts executing this command buffer. Returns zero if it has not started. This usually can be called in command buffer completion handler.
  */
@@ -210,7 +314,7 @@
  @discussion The difference of this API versus presentDrawable:atTime is that this API defers calculation of the presentation time until the previous frame's actual presentation time is known, thus to be able to maintain a more consistent and stable frame time. This also provides an easy way to set frame rate.
     The submission thread will be lock stepped with present call been serviced by window server 
  */
-- (void)presentDrawable:(id <MTLDrawable>)drawable afterMinimumDuration:(CFTimeInterval)duration;
+- (void)presentDrawable:(id <MTLDrawable>)drawable afterMinimumDuration:(CFTimeInterval)duration API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
 
 /*!
  @method waitUntilScheduled
@@ -255,6 +359,17 @@
 - (nullable id <MTLRenderCommandEncoder>)renderCommandEncoderWithDescriptor:(MTLRenderPassDescriptor *)renderPassDescriptor;
 
 /*!
+ @method computeCommandEncoderWithDescriptor:
+ @abstract returns a compute command endcoder to encode into this command buffer.
+ */
+- (nullable id <MTLComputeCommandEncoder>)computeCommandEncoderWithDescriptor:(MTLComputePassDescriptor *)computePassDescriptor API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @method blitCommandEncoderWithDescriptor:
+ @abstract returns a blit command endcoder to encode into this command buffer.
+ */
+- (nullable id <MTLBlitCommandEncoder>)blitCommandEncoderWithDescriptor:(MTLBlitPassDescriptor *)blitPassDescriptor API_AVAILABLE(macos(10.16), ios(14.0));
+/*!
  @method computeCommandEncoder
  @abstract returns a compute command encoder to encode into this command buffer.
  */
@@ -288,6 +403,7 @@
 - (nullable id <MTLParallelRenderCommandEncoder>)parallelRenderCommandEncoderWithDescriptor:(MTLRenderPassDescriptor *)renderPassDescriptor;
 
 
+
 /*!
  @method pushDebugGroup:
  @abstract Push a new named string onto a stack of string labels.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h	2020-03-06 13:48:41.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h	2020-06-18 10:47:31.000000000 -0400
@@ -32,6 +32,13 @@
 */
 - (nullable id <MTLCommandBuffer>)commandBuffer;
 
+/*!
+ @method commandBufferWithDescriptor
+ @param descriptor The requested properties of the command buffer.
+ @abstract Returns a new autoreleased command buffer used to encode work into this queue.
+*/
+- (nullable id <MTLCommandBuffer>)commandBufferWithDescriptor:(MTLCommandBufferDescriptor*)descriptor API_AVAILABLE(macos(10.16), ios(14.0));
+
 
 /*!
  @method commandBufferWithUnretainedReferences
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2020-03-06 13:48:41.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2020-06-18 10:48:56.000000000 -0400
@@ -11,6 +11,7 @@
 #import <Metal/MTLCommandEncoder.h>
 #import <Metal/MTLTexture.h>
 #import <Metal/MTLCommandBuffer.h>
+#import <Metal/MTLComputePass.h>
 #import <Metal/MTLFence.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -20,6 +21,7 @@
 @protocol MTLTexture;
 @protocol MTLComputePipelineState;
 @protocol MTLResource;
+
 typedef struct {
     uint32_t threadgroupsPerGrid[3];
 } MTLDispatchThreadgroupsIndirectArguments;
@@ -73,6 +75,9 @@
  */
 - (void)setBuffers:(const id <MTLBuffer> __nullable [__nonnull])buffers offsets:(const NSUInteger [__nonnull])offsets withRange:(NSRange)range;
 
+
+
+
 /*!
  @method setTexture:atIndex:
  @brief Set a global texture for all compute kernels at the given bind point index.
@@ -204,7 +209,7 @@
  * @abstract Execute commands in the buffer within the range specified.
  * @discussion The same indirect command buffer may be executed any number of times within the same encoder.
  */
-- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandBuffer withRange:(NSRange)executionRange API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos);
+- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandBuffer withRange:(NSRange)executionRange API_AVAILABLE(ios(13.0),macos(10.16));
 
 /*!
  * @method executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:
@@ -213,7 +218,7 @@
  * @param indirectBufferOffset The byte offset within indirectBuffer where the execution range parameter is located. Must be a multiple of 4 bytes.
  * @discussion The same indirect command buffer may be executed any number of times within the same encoder.
  */
-- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandbuffer indirectBuffer:(id<MTLBuffer>)indirectRangeBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos);
+- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandbuffer indirectBuffer:(id<MTLBuffer>)indirectRangeBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(ios(13.0),macos(10.16));
 
 
 
@@ -231,6 +236,26 @@
  */
 - (void)memoryBarrierWithResources:(const id<MTLResource> __nonnull [__nonnull])resources count:(NSUInteger)count API_AVAILABLE(macos(10.14), ios(12.0));
 
+/*!
+ @method sampleCountersInBuffer:atSampleIndex:withBarrier:
+ @abstract Sample hardware counters at this point in the compute encoder and
+ store the counter sample into the sample buffer at the specified index.
+ @param sampleBuffer The sample buffer to sample into
+ @param sampleIndex The index into the counter buffer to write the sample
+ @param barrier Insert a barrier before taking the sample.  Passing
+ YES will ensure that all work encoded before this operation in the encoder is
+ complete but does not isolate the work with respect to other encoders.  Passing
+ NO will allow the sample to be taken concurrently with other operations in this
+ encoder.
+ In general, passing YES will lead to more repeatable counter results but
+ may negatively impact performance.  Passing NO will generally be higher performance
+ but counter results may not be repeatable.
+ @discussion On devices where MTLCounterSamplingPointAtDispatchBoundary is unsupported,
+ this method is not available and will generate an error if called.
+ */
+-(void)sampleCountersInBuffer:(id<MTLCounterSampleBuffer>)sampleBuffer
+                atSampleIndex:(NSUInteger)sampleIndex
+                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.15), ios(14.0));
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h	2020-06-18 10:47:31.000000000 -0400
@@ -0,0 +1,92 @@
+//
+//  MTLComputePass.h
+//  Metal
+//
+//  Created by Rini Patel on 2/10/20.
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+#import <Foundation/Foundation.h>
+#import <Metal/MTLDefines.h>
+
+
+
+#import <Metal/MTLTypes.h>
+#import <Metal/MTLCommandBuffer.h>
+NS_ASSUME_NONNULL_BEGIN
+@protocol MTLDevice;
+
+@protocol MTLCounterSampleBuffer;
+#define MTLCounterDontSample ((NSUInteger)-1)
+#define MTLMaxComputePassSampleBuffers 4
+
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLComputePassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
+/*!
+@property sampleBuffer
+@abstract The sample buffer to store samples for the compute-pass defined samples.
+If sampleBuffer is non-nil, the sample indices will be used to store samples into
+the sample buffer.  If no sample buffer is provided, no samples will be taken.
+If any of the sample indices are specified as MTLCounterDontSample, no sample
+will be taken for that action.
+*/
+@property (nullable, nonatomic, retain) id<MTLCounterSampleBuffer> sampleBuffer;
+
+/*!
+ @property startOfEncoderSampleIndex
+ @abstract The sample index to use to store the sample taken at the start of
+ command encoder processing.  Setting the value to MTLCounterDontSample will cause
+ this sample to be omitted.
+ @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a compute pass will fail.
+ */
+@property (nonatomic) NSUInteger startOfEncoderSampleIndex;
+/*!
+ @property endOfEncoderSampleIndex
+ @abstract The sample index to use to store the sample taken at the end of
+ command encoder processing.  Setting the value to MTLCounterDontSample will cause
+ this sample to be omitted.
+ @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a compute pass will fail.
+ */
+@property (nonatomic) NSUInteger endOfEncoderSampleIndex;
+@end
+
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLComputePassSampleBufferAttachmentDescriptorArray : NSObject
+/* Individual attachment state access */
+- (MTLComputePassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
+
+/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
+- (void)setObject:(nullable MTLComputePassSampleBufferAttachmentDescriptor *)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
+
+@end
+
+/*!
+ @class MTLComputePassDescriptor
+ @abstract MTLComputePassDescriptor represents a collection of attachments to be used to create a concrete compute command encoder
+ */
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLComputePassDescriptor : NSObject <NSCopying>
+
+/*!
+ @method computePassDescriptor
+ @abstract Create an autoreleased default frame buffer descriptor
+ */
++ (MTLComputePassDescriptor *)computePassDescriptor;
+
+/*!
+ @property dispatchType
+ @abstract The dispatch type of the compute command encoder.
+ */
+@property (nonatomic) MTLDispatchType dispatchType;
+
+/*!
+ @property sampleBufferAttachments
+ @abstract An array of sample buffers and associated sample indices.
+ */
+@property (readonly) MTLComputePassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2020-03-06 13:48:41.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2020-06-18 10:48:57.000000000 -0400
@@ -10,6 +10,12 @@
 #import <Metal/MTLArgument.h>
 #import <Metal/MTLStageInputOutputDescriptor.h>
 #import <Metal/MTLPipeline.h>
+
+#import <Metal/MTLLinkedFunctions.h>
+@protocol MTLFunctionHandle;
+
+@protocol MTLDynamicLibrary;
+
 NS_ASSUME_NONNULL_BEGIN
 
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
@@ -64,13 +70,45 @@
  @property supportIndirectCommandBuffers
  @abstract This flag makes this pipeline usable with indirect command buffers.
  */
-@property (readwrite, nonatomic) BOOL supportIndirectCommandBuffers API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos);
+@property (readwrite, nonatomic) BOOL supportIndirectCommandBuffers API_AVAILABLE(ios(13.0),macos(10.16));
+
+/*!
+ @property insertLibraries
+ @abstract The set of MTLDynamicLibrary to use to resolve external symbols before considering symbols from dependent MTLDynamicLibrary.
+ @discussion Typical workflows use the libraries property of MTLCompileOptions to record dependent libraries at compile time without having to use insertLibraries.
+ This property can be used to override symbols from dependent libraries for experimentation or evaluating alternative implementations.
+ It can also be used to provide dynamic libraries that are dynamically created (for example, from source) that have no stable installName that can be used to automatically load from the file system.
+ @see MTLDynamicLibrary
+ */
+@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLDynamicLibrary>>* insertLibraries API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @property binaryArchives
+ @abstract The set of MTLBinaryArchive to search for compiled code when creating the pipeline state.
+ @discussion Accelerate pipeline state creation by providing archives of compiled code such that no compilation needs to happen on the fast path.
+ @see MTLBinaryArchive
+ */
+@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(10.16), ios(14.0));
+
+
+/*!
+ @property textureWriteRoundingMode
+ @abstract Set the rounding mode for writing to floating point textures. It defaults to MTLRoundingModeDefault.
+ */
+@property (readwrite, nonatomic) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
+
 /*!
  @method reset
  @abstract Restore all compute pipeline descriptor properties to their default values.
  */
 - (void)reset;
 
+
+@property (nullable, copy, nonatomic) MTLLinkedFunctions *linkedFunctions
+    API_AVAILABLE(macos(10.16), ios(14.0));
+
+
+
 @end
 
 /*!
@@ -115,7 +153,14 @@
  @property supportIndirectCommandBuffers
  @abstract Tells whether this pipeline state is usable through an Indirect Command Buffer.
  */
-@property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos);
+@property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(ios(13.0),macos(10.16));
+
+/*!
+ @property textureWriteRoundingMode
+ @abstract Get the rounding mode for writing to floating point textures.
+ */
+@property (readonly) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
+
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCounters.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCounters.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCounters.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCounters.h	2020-06-18 10:43:41.000000000 -0400
@@ -0,0 +1,224 @@
+//
+//  MTLCounters.h
+//  Metal
+//
+//  Copyright (c) 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MTLCounters_h
+#define MTLCounters_h
+
+#import <Foundation/Foundation.h>
+#import <Metal/MTLDefines.h>
+#import <Metal/MTLResource.h>
+
+@protocol MTLDevice;
+
+NS_ASSUME_NONNULL_BEGIN
+
+#define MTLCounterErrorValue ((uint64_t)-1)
+
+/*!
+ @enum MTLCommonCounter
+ @abstract Common counters that, when present, are expected to have similar meanings across
+ different implementations.
+ @constant MTLCommonCounterTimestamp The GPU time when the sample is taken.
+ @constant MTLCommonCounterTessellationInputPatches The number of patches input to the tessellator.
+ @constant MTLCommonCounterVertexInvocations The number of times the vertex shader was invoked.
+ @constant MTLCommonCounterPostTessellationVertexInvocations The number of times the post tessellation vertex shader was invoked.
+ @constant MTLCommonCounterClipperInvocations The number of primitives passed to the clipper.
+ @constant MTLCommonCounterClipperPrimitivesOut The number of primitives output from the clipper.
+ @constant MTLCommonCounterFragmentInvocations The number of times the fragment shader was invoked.
+ @constant MTLCommonCounterFragmentsPassed The number of fragments that passed Depth, Stencil, and Scissor tests.
+ @constant MTLCommonCounterComputeKernelInvocations The number of times the computer kernel was invoked.
+ @constant MTLCommonCounterTotalCycles The total number of cycles.
+ @constant MTLCommonCounterVertexCycles The amount of cycles the vertex shader was running.
+ @constant MTLCommonCounterTessellationCycles The amount of cycles spent in the tessellator.
+ @constant MTLCommonCounterPostTessellationVertexCycles The amount of cycles the post tessellation vertex shader was running.
+ @constant MTLCommonCounterFragmentCycles The amount of cycles the fragment shader was running.
+ @constant MTLCommonCounterRenderTargetWriteCycles The amount of cycles spent writing to the render targets.
+ */
+typedef NSString * const MTLCommonCounter NS_TYPED_ENUM API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterTimestamp API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterTessellationInputPatches API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterVertexInvocations API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterPostTessellationVertexInvocations API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterClipperInvocations API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterClipperPrimitivesOut API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterFragmentInvocations API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterFragmentsPassed API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterComputeKernelInvocations API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterTotalCycles API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterVertexCycles API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterTessellationCycles API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterPostTessellationVertexCycles API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterFragmentCycles API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounter MTLCommonCounterRenderTargetWriteCycles API_AVAILABLE(macos(10.15), ios(14.0));
+
+/*!
+ @enum MTLCommonCounterSet
+ @abstract Common counter set names.
+ @discussion Each of these common counter sets has a defined structure type.  Implementations
+ may omit some of the counters from these sets.
+ @constant MTLCommonCounterSetTimestamp A counter set containing only the timestamp.
+ @constant MTLCommonCounterSetStageUtilization A counter set containing utilization per stage.
+ @constant MTLCommonCounterSetStatistic A counter set containing various statistics.
+ */
+typedef NSString * const MTLCommonCounterSet NS_TYPED_ENUM API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounterSet MTLCommonCounterSetTimestamp API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounterSet MTLCommonCounterSetStageUtilization API_AVAILABLE(macos(10.15), ios(14.0));
+MTL_EXTERN MTLCommonCounterSet MTLCommonCounterSetStatistic API_AVAILABLE(macos(10.15), ios(14.0));
+
+typedef struct
+{
+    uint64_t timestamp;
+} MTLCounterResultTimestamp API_AVAILABLE(macos(10.15), ios(14.0));
+
+typedef struct
+{
+    uint64_t totalCycles;
+    uint64_t vertexCycles;
+    uint64_t tessellationCycles;
+    uint64_t postTessellationVertexCycles;
+    uint64_t fragmentCycles;
+    uint64_t renderTargetCycles;
+} MTLCounterResultStageUtilization API_AVAILABLE(macos(10.15), ios(14.0));
+
+typedef struct
+{
+    uint64_t tessellationInputPatches;
+    uint64_t vertexInvocations;
+    uint64_t postTessellationVertexInvocations;
+    uint64_t clipperInvocations;
+    uint64_t clipperPrimitivesOut;
+    uint64_t fragmentInvocations;
+    uint64_t fragmentsPassed;
+    uint64_t computeKernelInvocations;
+} MTLCounterResultStatistic API_AVAILABLE(macos(10.15), ios(14.0));
+
+/*!
+ @protocol MTLCounter
+ @abstract A descriptor for a single counter.
+ */
+MTL_EXPORT API_AVAILABLE(macos(10.15), ios(14.0))
+@protocol MTLCounter <NSObject>
+@property (readonly, copy) NSString *name API_AVAILABLE(macos(10.15), ios(14.0));
+@end
+
+/*!
+ @protocol MTLCounterSet
+ @abstract A collection of MTLCounters that the device can capture in
+ a single pass.
+ */
+MTL_EXPORT API_AVAILABLE(macos(10.15), ios(14.0))
+@protocol MTLCounterSet <NSObject>
+/*!
+ @property name The name of the counter set.
+ */
+@property (readonly, copy) NSString *name API_AVAILABLE(macos(10.15), ios(14.0));
+
+/*!
+ @property counters The set of counters captured by the counter set.
+ @discussion The counters array contains all the counters that will be written
+ when a counter sample is collected.  Counters that do not appear in this array
+ will not be written to the resolved buffer when the samples are resolved, even if
+ they appear in the corresponding resolved counter structure.  Instead
+ MTLCounterErrorValue will be written in the resolved buffer.
+ */
+@property (readonly, copy) NSArray<id<MTLCounter>>* counters API_AVAILABLE(macos(10.15), ios(14.0));
+
+@end
+
+/*!
+ @interface MTLCounterSampleBufferDescriptor
+ @abstract Object to represent the counter state.
+ */
+MTL_EXPORT API_AVAILABLE(macos(10.15), ios(14.0))
+@interface MTLCounterSampleBufferDescriptor : NSObject <NSCopying>
+/*!
+ @property counterSet The counterset to be sampled for this counter sample buffer
+ */
+@property (nullable, readwrite, retain) id<MTLCounterSet> counterSet API_AVAILABLE(macos(10.15), ios(14.0));
+/*!
+ @property label A label to identify the sample buffer in debugging tools.
+ */
+@property (readwrite, copy) NSString *label API_AVAILABLE(macos(10.15), ios(14.0));
+/*!
+ @property storageMode The storage mode for the sample buffer.  Only
+ MTLStorageModeShared and MTLStorageModePrivate may be used.
+ */
+@property (readwrite) MTLStorageMode storageMode API_AVAILABLE(macos(10.15), ios(14.0));
+
+/*!
+ @property sampleCount The number of samples that may be stored in the
+ counter sample buffer.
+ */
+@property (readwrite) NSUInteger sampleCount API_AVAILABLE(macos(10.15), ios(14.0));
+@end
+
+/*!
+ @protocol MTLCounterSampleBuffer
+ @abstract The Counter Sample Buffer contains opaque counter samples as well
+ as state needed to request a sample from the API.
+ */
+API_AVAILABLE(macos(10.15), ios(14.0))
+@protocol MTLCounterSampleBuffer <NSObject>
+/*!
+ @property device The device that created the sample buffer.  It is only valid
+ to use the sample buffer with this device.
+ */
+@property (readonly) id<MTLDevice> device API_AVAILABLE(macos(10.15), ios(14.0));
+
+/*!
+ @property label The label for the sample buffer.  This is set by the label
+ property of the descriptor that is used to create the sample buffer.
+ */
+@property (readonly) NSString *label API_AVAILABLE(macos(10.15), ios(14.0));
+/*!
+ @property sampleCount The number of samples that may be stored in this sample buffer.
+ */
+@property (readonly) NSUInteger sampleCount API_AVAILABLE(macos(10.15), ios(14.0));
+
+/*!
+ @method resolveCounterRange:
+ @abstract Resolve the counters from the sample buffer to an NSData containing
+ the counter values.  This may only be used with sample buffers that have
+ MTLStorageModeShared.
+ @param range The range of indices in the sample buffer to resolve.
+ @return The resolved samples.
+ @discussion Samples that encountered an error during resolve will be set to
+ MTLCounterErrorValue.
+ */
+-(nullable NSData *)resolveCounterRange:(NSRange)range
+    API_AVAILABLE(macos(10.15), ios(14.0));
+@end
+
+/*!
+ @constant MTLCounterErrorDomain
+ @abstract NSErrors raised when creating a counter sample buffer.
+ */
+API_AVAILABLE(macos(10.15), ios(14.0))
+MTL_EXTERN NSErrorDomain const MTLCounterErrorDomain;
+
+/*!
+ @enum MTLCounterSampleBufferError
+ @constant MTLCounterSampleBufferErrorOutOfMemory
+ There wasn't enough memory available to allocate the counter sample buffer.
+ 
+ @constant MTLCounterSampleBufferErrorInvalid
+ Invalid parameter passed while creating counter sample buffer.
+
+ @constant MTLCounterSampleBufferErrorInternal
+ There was some other error in allocating the counter sample buffer.
+ */
+typedef NS_ENUM(NSInteger, MTLCounterSampleBufferError)
+{
+    MTLCounterSampleBufferErrorOutOfMemory,
+    MTLCounterSampleBufferErrorInvalid,
+    MTLCounterSampleBufferErrorInternal,
+} API_AVAILABLE(macos(10.15), ios(14.0));
+
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MTLCounters_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h	2020-03-06 13:48:41.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h	2020-06-18 10:47:30.000000000 -0400
@@ -9,6 +9,8 @@
 #import <TargetConditionals.h>
 
 #define MTL_EXPORT __attribute__((visibility ("default")))
+#define MTL_INTERN __attribute__((visibility ("hidden")))
+
 #ifdef __cplusplus
 #define MTL_EXTERN extern "C" MTL_EXPORT
 #else
@@ -16,9 +18,9 @@
 #endif
 
 #ifdef __cplusplus
-#define MTL_EXTERN_NO_EXPORT extern "C"
+#define MTL_EXTERN_NO_EXPORT extern "C" MTL_INTERN
 #else
-#define MTL_EXTERN_NO_EXPORT extern
+#define MTL_EXTERN_NO_EXPORT extern MTL_INTERN
 #endif
 
 /* Definition of 'MTL_INLINE'. */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-03-06 13:50:47.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-06-18 10:47:30.000000000 -0400
@@ -13,6 +13,7 @@
 #import <Metal/MTLResource.h>
 #import <Metal/MTLLibrary.h>
 #import <IOSurface/IOSurfaceRef.h>
+#import <Metal/MTLCounters.h>
 
 NS_ASSUME_NONNULL_BEGIN
 @protocol MTLCommandQueue;
@@ -35,6 +36,8 @@
 @class MTLCompileOptions;
 @class MTLRenderPipelineDescriptor;
 @class MTLRenderPassDescriptor;
+@class MTLComputePassDescriptor;
+@class MTLBlitPassDescriptor;
 @class MTLRenderPipelineReflection;
 @class MTLComputePipelineDescriptor;
 @class MTLComputePipelineReflection;
@@ -48,6 +51,9 @@
 @protocol MTLEvent;
 @protocol MTLSharedEvent;
 @class MTLSharedEventHandle;
+@protocol MTLDynamicLibrary;
+@protocol MTLBinaryArchive;
+@class MTLBinaryArchiveDescriptor;
 
 /*!
  @brief Returns a reference to the preferred system default Metal device.
@@ -144,7 +150,7 @@
     MTLPipelineOptionNone               = 0,
     MTLPipelineOptionArgumentInfo       = 1 << 0,
     MTLPipelineOptionBufferTypeInfo     = 1 << 1,
-    
+    MTLPipelineOptionFailOnBinaryArchiveMiss API_AVAILABLE(macos(10.16), ios(14.0)) = 1 << 2,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 /*!
@@ -170,6 +176,46 @@
 
 
 /*!
+@enum MTLRoundingMode
+@abstract MTLRoundingMode determines the mode used when converting floating point values from higher precision to lower precision.
+*/
+typedef NS_ENUM(NSInteger, MTLRoundingMode)
+{
+    MTLRoundingModeDefault  = 0,    // Represents either RTZ or RTNE based on a particular GPU family support
+    MTLRoundingModeRTZ      = 1,    // Round-to-zero
+    MTLRoundingModeRTNE     = 2,    // Round-to-nearest-even
+} API_AVAILABLE(macos(10.16), ios(14.0));
+
+
+/*!
+ @enum MTLCounterSamplingPoint
+ @abstract MTLCounterSamplingPoint determines type of sampling points that are supported on given device.
+
+ @constant MTLCounterSamplingPointAtStageBoundary
+ Counter sampling points at render, compute, and blit command encoder stage boundary are supported.
+
+ @constant MTLCounterSamplingPointAtDrawBoundary
+ Counter sampling at draw boundary is supported, render encoder method sampleCountersInBuffer can be used for sampling.
+
+ @constant MTLCounterSamplingPointAtDispatchBoundary
+ Counter sampling at compute dispatch boundary is supported, compute encoder method sampleCountersInBuffer can be used for sampling.
+
+ @constant MTLCounterSamplingPointAtTileDispatchBoundary
+ Counter sampling at tile shader dispatch boundary is supported.
+
+ @constant MTLCounterSamplingPointAtBlitBoundary
+ Counter sampling at blit boundary is supported, blit encoder method sampleCountersInBuffer can be used for sampling.
+*/
+typedef NS_ENUM(NSUInteger, MTLCounterSamplingPoint)
+{
+    MTLCounterSamplingPointAtStageBoundary,
+    MTLCounterSamplingPointAtDrawBoundary,
+    MTLCounterSamplingPointAtDispatchBoundary,
+    MTLCounterSamplingPointAtTileDispatchBoundary,
+    MTLCounterSamplingPointAtBlitBoundary
+} API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
  @abstract Represent a memory size and alignment in bytes.
  */
 typedef struct {
@@ -338,6 +384,12 @@
 @property (readonly, getter=areRasterOrderGroupsSupported) BOOL rasterOrderGroupsSupported API_AVAILABLE(macos(10.13), ios(11.0));
 
 
+/*!
+ @property supportsPullModelInterpolation
+ @abstract Query device for pull model interpolation support which allows a fragment shader to compute multiple interpolations (at center, at centroid, at offset, at sample) of a fragment input.
+ @return BOOL value. If YES, the device supports pull model interpolation. If NO, the device does not.
+ */
+@property(readonly) BOOL supportsPullModelInterpolation API_AVAILABLE(macos(10.16),ios(14.0));
 
 
 /*!
@@ -673,6 +725,87 @@
 
 @property (readonly) NSUInteger maxBufferLength API_AVAILABLE(macos(10.14), ios(12.0));
 
+/*!
+ @property counterSets
+ @abstract Returns the set of Counter Sets exposed by the device.
+ */
+@property (readonly, nullable) NSArray<id<MTLCounterSet>>* counterSets API_AVAILABLE(macos(10.15), ios(14.0));
+
+
+/*!
+ @method newCounterSampleBufferWithDescriptor:error:
+ @abstract Given a counter sample buffer descriptor, allocate a new counter
+ sample buffer.
+ This may return nil if the counters may not all be collected simultaneously.
+ @param descriptor The descriptor to create a sample buffer for
+ @param error An error return on failure.
+ */
+- (nullable id<MTLCounterSampleBuffer>) newCounterSampleBufferWithDescriptor:(MTLCounterSampleBufferDescriptor*)descriptor
+                                                              error:(NSError**)error
+    API_AVAILABLE(macos(10.15), ios(14.0));
+
+#if defined(MTL_TIMESTAMP_AS_NSUINTEGER) && MTL_TIMESTAMP_AS_NSUINTEGER
+typedef NSUInteger MTLTimestamp;
+#else
+typedef uint64_t MTLTimestamp;
+#endif
+/*!
+ @method sampleTimestamps:gpuTimestamp:
+ @abstract Sample the CPU and GPU timestamps as closely as possible.
+ @param cpuTimestamp The timestamp on the CPU
+ @param gpuTimestamp The timestamp on the GPU
+ */
+-(void)sampleTimestamps:(MTLTimestamp *)cpuTimestamp
+           gpuTimestamp:(MTLTimestamp *)gpuTimestamp
+    API_AVAILABLE(macos(10.15), ios(14.0));
+
+/*!
+ @method supportsCounterSampling:
+ @abstract Query device for counter sampling points support.
+ @param samplingPoint Query index
+ @return BOOL value. If YES, the device supports counter sampling at given point.
+*/
+- (BOOL)supportsCounterSampling:(MTLCounterSamplingPoint)samplingPoint API_AVAILABLE(macos(10.16), ios(14.0));
+
+
+/*!
+ @property supportsDynamicLibraries
+ @abstract Query device support for compiling dynamic libraries.
+ @return BOOL value. If YES, the device supports compiling dynamic libraries. If NO, the devices does not.
+ */
+@property(readonly) BOOL supportsDynamicLibraries API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @method newDynamicLibrary:error:
+ @abstract Creates a MTLDynamicLibrary by compiling the code in a MTLLibrary.
+ @see MTLDynamicLibrary
+ @param library The MTLLibrary from which to compile code. This library must have .type set to MTLLibraryTypeDynamic.
+ @param error If an error occurs during creation, this parameter is updated to describe the failure.
+ @return On success, the MTLDynamicLibrary containing compiled code. On failure, nil.
+ */
+- (nullable id<MTLDynamicLibrary>) newDynamicLibrary:(id<MTLLibrary>)library error:(NSError **) error API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @method newDynamicLibraryWithURL:error:
+ @abstract Creates a MTLDynamicLibrary by loading compiled code from a file.
+ @see MTLDynamicLibrary
+ @param url The file URL from which to load. If the file contains no compiled code for this device, compilation is attempted as with newDynamicLibrary:error:
+ @param error If an error occurs during creation, this parameter is updated to describe the failure.
+ @return On success, the MTLDynamicLibrary containing compiled code (either loaded or compiled). On failure, nil.
+ */
+- (nullable id<MTLDynamicLibrary>) newDynamicLibraryWithURL:(NSURL *)url error:(NSError **) error API_AVAILABLE(macos(10.16), ios(14.0));
+/*!
+ @method newBinaryArchiveWithDescriptor:error:
+ @abstract Creates a MTLBinaryArchive using the configuration in the descriptor.
+ @see MTLBinaryArchive
+ @param descriptor The descriptor for the configuration of the binary archive to create.
+ @param error If an error occurs during creation, this parameter is updated to describe the failure.
+ @return On success, the created MTLBinaryArchive. On failure, nil.
+ */
+- (nullable id<MTLBinaryArchive>) newBinaryArchiveWithDescriptor:(MTLBinaryArchiveDescriptor*)descriptor
+                                                           error:(NSError**)error API_AVAILABLE(macos(10.16), ios(14.0));
+
+
 
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h	2020-03-06 13:50:47.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h	2020-06-18 10:47:30.000000000 -0400
@@ -36,27 +36,27 @@
  @abstract Present this drawable while setting a minimum duration in seconds before allowing this drawable to appear on the display.
  @param duration Duration in seconds before this drawable is allowed to appear on the display
  */
-- (void)presentAfterMinimumDuration:(CFTimeInterval)duration API_AVAILABLE(ios(10.3)) API_UNAVAILABLE(macos, macCatalyst);
+- (void)presentAfterMinimumDuration:(CFTimeInterval)duration API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
 
 /*!
  @method addPresentedHandler
  @abstract Add a block to be called when this drawable is presented on screen.
  */
-- (void)addPresentedHandler:(MTLDrawablePresentedHandler)block API_AVAILABLE(ios(10.3)) API_UNAVAILABLE(macos, macCatalyst);
+- (void)addPresentedHandler:(MTLDrawablePresentedHandler)block API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
 
 /*!
  @property presentedTime
  @abstract The host time that this drawable was presented on screen.
  @discussion Returns 0 if a frame has not been presented or has been skipped.
  */
-@property(nonatomic, readonly) CFTimeInterval presentedTime API_AVAILABLE(ios(10.3)) API_UNAVAILABLE(macos, macCatalyst);
+@property(nonatomic, readonly) CFTimeInterval presentedTime API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
 
 /*!
  @property drawableID
  @abstract The monotonically incremented ID for all MTLDrawable objects created from the same CAMetalLayer object.
   @discussion The value starts from 0.
 */
-@property (nonatomic, readonly) NSUInteger drawableID API_AVAILABLE(ios(10.3)) API_UNAVAILABLE(macos, macCatalyst);
+@property (nonatomic, readonly) NSUInteger drawableID API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h	2020-06-09 23:59:24.000000000 -0400
@@ -0,0 +1,81 @@
+//
+//  MTLDynamicLibrary_Private.h
+//  Metal
+//
+//  Copyright (c) 2020 Apple Inc. All rights reserved.
+//
+
+
+#import <Metal/MTLDefines.h>
+#import <Metal/MTLDevice.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+MTL_EXTERN NSErrorDomain const MTLDynamicLibraryDomain API_AVAILABLE(macos(10.16), ios(14.0));
+
+typedef NS_ENUM(NSUInteger, MTLDynamicLibraryError)
+{
+    MTLDynamicLibraryErrorNone = 0,
+    MTLDynamicLibraryErrorInvalidFile = 1,
+    MTLDynamicLibraryErrorCompilationFailure = 2,
+    MTLDynamicLibraryErrorUnresolvedInstallName = 3,
+    MTLDynamicLibraryErrorDependencyLoadFailure = 4,
+    MTLDynamicLibraryErrorUnsupported = 5,
+} API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @protocol MTLDynamicLibrary
+ @abstract A container for the binary representation of code compiled for a MTLDevice.
+ @discussion MTLDynamicLibrary can be created in two ways:
+ 1) MTLDevice newDynamicLibrary:error:
+ This method takes an MTLLibrary (which has .type set to MTLLibraryTypeDynamic) and then compiles the code in the MTLLibrary for the current device.
+ 2) MTLDevice newDynamicLibraryWithURL:error
+ This method loads from a file a previously serialized MTLDynamicLibrary. If the dynamic library containg compiled code for the current device, that code is loaded.
+ Otherwise, as a fallback, the MTLLibrary contents used to create the MTLDynamicLibrary are compiled for the current device similar to path #1 above.
+ This path may also be taken if the driver for the current device has been updated or has otherwise become incompatible with the compiled code.
+ Either way, if a MTLDynamicLibrary is successfully created, it contains compiled code for the current device.
+ That code may be used via MTLComputePipelineDescriptor .insertLibraries to allow the code to be loaded into a MTLComputePipelineState
+ It may also be used as an argument to MTLCompileOptions .libraries so that another MTLLibrary is linked against the code in this MTLDynamicLibrary.
+ Such library dependencies are encoded into the resulting MTLLibrary by embedding the install name of the MTLDynamicLibrary.
+ When creating a MTLComputePipelineState from a function in that MTLLibrary, the embedded install names are used to load MTLDynamicLibrary instances via path #2 (possibly falling back to #1 as well).
+ If an embedded install name could not be used to load a MTLDynamicLibrary from the path indicated by the install name, the creation of the MTLComputePipelineState fails.
+ The set of both the implictly loaded MTLDynamicLibrary and the MTLDynamicLibrary specified with .insertLibraries are used to resolve any unresolved symbols in the source MTLLibrary (or in other MTLDynamicLibrary).
+ If any unresolved symbols remain after searching the set, the creation of the MTLComputePipelineState fails.
+ Otherwise, the MTLComputePipelineState creation succeeds, and the set of MTLDynamicLibraries used are retained by the MTLComputePipelineState.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0))
+@protocol MTLDynamicLibrary <NSObject>
+
+/*!
+ @property label
+ @abstract A string to help identify this object.
+ */
+@property (nullable, copy, atomic) NSString *label;
+
+/*!
+ @property device
+ @abstract The device this resource was created against.  This resource can only be used with this device.
+ */
+@property (readonly) id<MTLDevice> device;
+
+/*!
+ @property installName
+ @abstract The installName of this dynamic library. Can not be nil.
+ */
+@property (readonly) NSString *installName;
+
+/*!
+ @method serializeToURL:error:
+ @abstract Writes the contents of the MTLDynamicLibrary to a file.
+ @discussion On success, the file will contain a representation of the MTLLibrary from which the MTLDynamicLibrary was originally created, as well as the compiled code for the current device.
+ Such files may be combined with offline tools to contain the compiled code for multiple devices.
+ If this MTLDynamicLibrary was created from a file that contained compiled code for multiple devices, the compiled code for all other devices is not written (since only compiled code for the current device was loaded).
+ @param url The file URL to which to write the content of the dynamic library. It the URL does not refer to a file, the function fails.
+ @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLDynamicLibraryDomain domain. Other possible errors can be file access or I/O related.
+ @return Whether or not the writing the file succeeded.
+ */
+- (BOOL) serializeToURL:(NSURL *)url error:(NSError **)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h	2020-06-18 10:47:30.000000000 -0400
@@ -0,0 +1,59 @@
+//
+//  MTLFunctionDescriptor.h
+//  Metal
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+
+#import <Foundation/Foundation.h>
+#import <Metal/MTLDefines.h>
+#import <Metal/MTLArgument.h>
+#import <Metal/MTLFunctionConstantValues.h>
+
+
+typedef NS_OPTIONS(NSUInteger, MTLFunctionOptions) {
+    /**
+     * @brief Default usage
+     */
+    MTLFunctionOptionNone = 0,
+    
+} API_AVAILABLE(macos(10.16), ios(14.0));
+
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLFunctionDescriptor : NSObject <NSCopying>
+
+/*!
+ @method functionDescriptor
+ @abstract Create an autoreleased function descriptor
+ */
++ (nonnull MTLFunctionDescriptor *)functionDescriptor;
+
+/*!
+* @property name
+* @abstract The name of the `visible` function to find.
+*/
+@property (nullable, copy, nonatomic) NSString *name;
+
+/*!
+* @property specializedName
+* @abstract An optional new name for a `visible` function to allow reuse with different specializations.
+*/
+@property (nullable, copy, nonatomic) NSString *specializedName;
+
+/*!
+* @property constantValues
+* @abstract The set of constant values assigned to the function constants. Compilation fails if you do not provide valid constant values for all required function constants.
+*/
+@property (nullable, nonatomic, copy) MTLFunctionConstantValues *constantValues;
+
+/*!
+* @property options
+* @abstract The options to use for this new `MTLFunction`.
+*/
+@property (nonatomic) MTLFunctionOptions options;
+
+
+@end
+
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h	2020-06-18 10:47:30.000000000 -0400
@@ -0,0 +1,7 @@
+//
+//  MTLFunctionHandle.h
+//  Framework
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h	2020-06-18 10:47:30.000000000 -0400
@@ -0,0 +1,44 @@
+//
+//  MTLFunctionLog.h
+//  Metal
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#ifndef MTLFunctionLog_h
+#define MTLFunctionLog_h
+
+#import <Metal/MTLTypes.h>
+
+@protocol MTLFunction;
+
+
+API_AVAILABLE(macos(10.16), ios(14.0))
+typedef NS_ENUM(NSUInteger, MTLFunctionLogType) {
+    MTLFunctionLogTypeValidation   = 0, /// validation
+};
+
+API_AVAILABLE(macos(10.16), ios(14.0))
+@protocol MTLLogContainer <NSFastEnumeration>
+@end
+
+API_AVAILABLE(macos(10.16), ios(14.0))
+@protocol MTLFunctionLogDebugLocation <NSObject>
+@property (readonly, nullable, nonatomic) NSString* functionName;  // faulting function
+@property (readonly, nullable, nonatomic) NSURL* URL;              // source location
+@property (readonly, nonatomic) NSUInteger line;                   // line number
+@property (readonly, nonatomic) NSUInteger column;                 // column in line
+@end
+
+API_AVAILABLE(macos(10.16), ios(14.0))
+@protocol MTLFunctionLog <NSObject>
+@property (readonly, nonatomic) MTLFunctionLogType type;
+@property (readonly, nullable, nonatomic) NSString* encoderLabel;
+@property (readonly, nullable, nonatomic) id<MTLFunction> function;
+@property (readonly, nullable, nonatomic) id<MTLFunctionLogDebugLocation> debugLocation;
+@end
+
+
+
+
+#endif /* MTLFunctionLog_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2020-03-06 13:50:47.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2020-06-18 10:47:30.000000000 -0400
@@ -20,8 +20,9 @@
     MTLIndirectCommandTypeDraw                = (1 << 0),
     MTLIndirectCommandTypeDrawIndexed         = (1 << 1),
 
-    MTLIndirectCommandTypeConcurrentDispatch  API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos) = (1 << 5), /* Dispatch threadgroups with concurrent execution */
-     MTLIndirectCommandTypeConcurrentDispatchThreads  API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos) = (1 << 6), /* Dispatch threads with concurrent execution */
+    MTLIndirectCommandTypeConcurrentDispatch  API_AVAILABLE(ios(13.0),macos(10.16)) = (1 << 5), /* Dispatch threadgroups with concurrent execution */
+
+     MTLIndirectCommandTypeConcurrentDispatchThreads  API_AVAILABLE(ios(13.0),macos(10.16)) = (1 << 6), /* Dispatch threads with concurrent execution */
 } API_AVAILABLE(macos(10.14), ios(12.0));
 
 
@@ -45,7 +46,7 @@
  Describes the limits and features that can be used in an indirect command
  */
 MTL_EXPORT API_AVAILABLE(macos(10.14), ios(12.0))
-@interface MTLIndirectCommandBufferDescriptor : NSObject
+@interface MTLIndirectCommandBufferDescriptor : NSObject <NSCopying>
 
 /*!
  @abstract
@@ -83,7 +84,7 @@
  @absract
  The maximum bind index of kernel (or tile) argument buffers that can be set per command.
  */
-@property (readwrite, nonatomic) NSUInteger maxKernelBufferBindCount API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos);
+@property (readwrite, nonatomic) NSUInteger maxKernelBufferBindCount API_AVAILABLE(ios(13.0),macos(10.16));
 
 
 @end
@@ -97,7 +98,7 @@
 -(void)resetWithRange:(NSRange)range;
 
 - (id <MTLIndirectRenderCommand>)indirectRenderCommandAtIndex:(NSUInteger)commandIndex;
-- (id <MTLIndirectComputeCommand>)indirectComputeCommandAtIndex:(NSUInteger)commandIndex API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos);
+- (id <MTLIndirectComputeCommand>)indirectComputeCommandAtIndex:(NSUInteger)commandIndex API_AVAILABLE(ios(13.0),macos(10.16));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2020-03-06 13:50:47.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2020-06-18 10:47:30.000000000 -0400
@@ -31,9 +31,9 @@
 
 @end
 
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0),macos(10.16))
 @protocol MTLIndirectComputeCommand <NSObject>
-- (void)setComputePipelineState:(id <MTLComputePipelineState>)pipelineState API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos);
+- (void)setComputePipelineState:(id <MTLComputePipelineState>)pipelineState API_AVAILABLE(ios(13.0),macos(10.16));
 
 - (void)setKernelBuffer:(id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index;
 
@@ -47,6 +47,7 @@
 
 - (void)clearBarrier;
 
+- (void)setImageblockWidth:(NSUInteger)width height:(NSUInteger)height API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 - (void)reset;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-06-18 10:47:30.000000000 -0400
@@ -0,0 +1,9 @@
+//
+//  MTLIntersectionFunctionTable.h
+//  Framework
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Metal/MTLDefines.h>
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h	2020-03-06 13:50:50.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h	2020-06-18 10:48:57.000000000 -0400
@@ -11,12 +11,15 @@
 #import <Metal/MTLArgument.h>
 
 
+#import <Metal/MTLFunctionDescriptor.h>
+
 NS_ASSUME_NONNULL_BEGIN
 @protocol MTLDevice;
 @protocol MTLFunction;
 @protocol MTLLibrary;
 @class MTLCompileOptions;
 @class MTLFunctionConstantValues;
+@protocol MTLDynamicLibrary;
 
 
 @protocol MTLArgumentEncoder;
@@ -71,6 +74,7 @@
     MTLFunctionTypeVertex = 1,
     MTLFunctionTypeFragment = 2,
     MTLFunctionTypeKernel = 3,
+    MTLFunctionTypeVisible API_AVAILABLE(macos(10.16), ios(14.0)) = 5,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 
@@ -90,7 +94,7 @@
 
 /*!
  @protocol MTLFunction
- @abstract A handle to to intermediate code used as inputs for either a MTLComputePipelineState or a MTLRenderPipelineState.
+ @abstract A handle to intermediate code used as inputs for either a MTLComputePipelineState or a MTLRenderPipelineState.
  @discussion MTLFunction is a single vertex shader, fragment shader, or compute function.  A Function can only be used with the device that it was created against.
 */
 API_AVAILABLE(macos(10.11), ios(8.0))
@@ -162,6 +166,7 @@
                                                                   reflection:(MTLAutoreleasedArgument * __nullable)reflection API_AVAILABLE(macos(10.13), ios(11.0));
 
 
+
 @end
 
 typedef NS_ENUM(NSUInteger, MTLLanguageVersion) {
@@ -172,8 +177,14 @@
     MTLLanguageVersion2_0 API_AVAILABLE(macos(10.13), ios(11.0)) = (2 << 16),
     MTLLanguageVersion2_1 API_AVAILABLE(macos(10.14), ios(12.0)) = (2 << 16) + 1,
     MTLLanguageVersion2_2 API_AVAILABLE(macos(10.15), ios(13.0)) = (2 << 16) + 2,
+    MTLLanguageVersion2_3 API_AVAILABLE(macos(10.16), ios(14.0)) = (2 << 16) + 3,
 } API_AVAILABLE(macos(10.11), ios(9.0));
 
+typedef NS_ENUM(NSInteger, MTLLibraryType) {
+    MTLLibraryTypeExecutable = 0,
+    MTLLibraryTypeDynamic = 1,
+} API_AVAILABLE(macos(10.16), ios(14.0));
+
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
 @interface MTLCompileOptions : NSObject <NSCopying>
 
@@ -200,6 +211,47 @@
  */
 @property (readwrite, nonatomic) MTLLanguageVersion languageVersion API_AVAILABLE(macos(10.11), ios(9.0));
 
+/*!
+ @property type
+ @abstract Which type the library should be compiled as. The default value is MTLLibraryTypeExecutable.
+ @discussion MTLLibraryTypeExecutable is suitable to build a library of "kernel", "vertex" and "fragment" qualified functions.
+ MTLLibraryType is suitable when the compilation result will instead be used to instantiate a MTLDynamicLibrary.
+ MTLDynamicLibrary contains no qualified functions, but it's unqualified functions and variables can be used as an external dependency for compiling other libraries.
+*/
+@property (readwrite, nonatomic) MTLLibraryType libraryType API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @property installName
+ @abstract The install name of this dynamic library.
+ @discussion The install name is used when a pipeline state is created that depends, directly or indirectly, on a dynamic library.
+ The installName is embedded into any other MTLLibrary that links against the compilation result.
+ This property should be set such that the dynamic library can be found in the file system at the time a pipeline state is created.
+ Specify one of:
+ - an absolute path to a file from which the dynamic library can be loaded, or
+ - a path relative to @executable_path, where @executable_path is substituted with the directory name from which the MTLLibrary containing the MTLFunction entrypoint used to create the pipeline state is loaded, or
+ - a path relative to @loader_path, where @loader_path is substituted with the directory name from which the MTLLibrary with the reference to this installName embedded is loaded.
+ The first is appropriate for MTLDynamicLibrary written to the file-system using its serializeToURL:error: method on the current device.
+ The others are appropriate when the MTLDynamicLibrary is installed as part of a bundle or app, where the absolute path is not known.
+ This property is ignored when the type property is not set to MTLLibraryTypeDynamic.
+ This propery should not be null if the property type is set to MTLLibraryTypeDynamic: the compilation will fail in that scenario.
+ */
+@property (readwrite, nullable, copy, nonatomic) NSString *installName API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @property libraries
+ @abstract A set of MTLDynamicLibrary instances to link against.
+ The installName of the provided MTLDynamicLibrary is embedded into the compilation result.
+ When a function from the resulting MTLLibrary is used (either as an MTLFunction, or as an to create a pipeline state, the embedded install names are used to automatically load the MTLDynamicLibrary instances.
+ This property can be null if no libraries should be automatically loaded, either because the MTLLibrary has no external dependencies, or because you will use insertLibraries to specify the libraries to use at pipeline creation time.
+*/
+@property (readwrite, nullable, copy, nonatomic) NSArray<id<MTLDynamicLibrary>> *libraries API_AVAILABLE(macos(10.16), ios(14.0));
+
+
+/*!
+ @property preserveInvariance
+ @abstract If YES,  set the compiler to compile shaders to preserve invariance.  The default is false.
+ */
+@property (readwrite, nonatomic) BOOL preserveInvariance API_AVAILABLE(macos(10.16), macCatalyst(14.0), ios(13.0));
 @end
 
 /*!
@@ -261,11 +313,46 @@
 - (void) newFunctionWithName:(NSString *)name constantValues:(MTLFunctionConstantValues *)constantValues
 			completionHandler:(void (^)(id<MTLFunction> __nullable function, NSError* __nullable error))completionHandler API_AVAILABLE(macos(10.12), ios(10.0));
 
+
+/*!
+ @method newFunctionWithDescriptor:completionHandler:
+ @abstract Create a new MTLFunction object asynchronously.
+ */
+- (void)newFunctionWithDescriptor:(nonnull MTLFunctionDescriptor *)descriptor
+                completionHandler:(void (^)(id<MTLFunction> __nullable function, NSError* __nullable error))completionHandler API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @method newFunctionWithDescriptor:error:
+ @abstract Create  a new MTLFunction object synchronously.
+ */
+- (nullable id <MTLFunction>)newFunctionWithDescriptor:(nonnull MTLFunctionDescriptor *)descriptor
+                                                 error:(__autoreleasing NSError **)error API_AVAILABLE(macos(10.16), ios(14.0));
+
+
+
+
 /*!
  @property functionNames
  @abstract The array contains NSString objects, with the name of each function in library.
  */
 @property (readonly) NSArray <NSString *> *functionNames;
 
+/*!
+ @property type
+ @abstract The library type provided when this MTLLibrary was created.
+ Libraries with MTLLibraryTypeExecutable can be used to obtain MTLFunction from.
+ Libraries with MTLLibraryTypeDynamic can be used to resolve external references in other MTLLibrary from.
+ @see MTLCompileOptions
+ */
+@property (readonly) MTLLibraryType type API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @property installName
+ @abstract The installName provided when this MTLLibrary was created.
+ @discussion Always nil if the type of the library is not MTLLibraryTypeDynamic.
+ @see MTLCompileOptions
+ */
+@property (readonly, nullable) NSString* installName API_AVAILABLE(macos(10.16), ios(14.0));
+
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h	2020-06-18 10:47:30.000000000 -0400
@@ -0,0 +1,40 @@
+//
+//  MTLLinkedFunctions.h
+//  Metal
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Metal/MTLDefines.h>
+
+
+#import <Foundation/Foundation.h>
+
+
+@protocol MTLFunction;
+
+MTL_EXTERN API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLLinkedFunctions : NSObject <NSCopying>
+
+/*!
+ @method linkedFunctions
+ @abstract Create an autoreleased MTLLinkedFunctions object.
+ */
++ (nonnull MTLLinkedFunctions *)linkedFunctions;
+
+/*!
+* @property functions
+* @abstract The array of functions to be AIR linked.
+*/
+@property (readwrite, nonatomic, copy, nullable) NSArray<id<MTLFunction>> *functions;
+
+
+
+/*!
+* @property groups
+* @abstract Groups of functions, grouped to match callsites in the shader code.
+*/
+@property (readwrite, nonatomic, copy, nullable) NSDictionary<NSString*, NSArray<id<MTLFunction>>*> *groups;
+
+@end
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPipeline.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPipeline.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPipeline.h	2020-03-06 13:48:41.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPipeline.h	2020-06-18 10:47:30.000000000 -0400
@@ -22,6 +22,7 @@
     MTLMutabilityImmutable = 2,
 } API_AVAILABLE(macos(10.13), ios(11.0));
 
+
 MTL_EXPORT API_AVAILABLE(macos(10.13), ios(11.0))
 @interface MTLPipelineBufferDescriptor : NSObject <NSCopying>
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2020-03-06 13:50:47.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2020-06-18 10:47:30.000000000 -0400
@@ -604,5 +604,23 @@
 
 
 
+/*!
+ @method sampleCountersInBuffer:atSampleIndex:withBarrier:
+ @abstract Sample hardware counters at this point in the render encoder and
+ store the counter sample into the sample buffer at the specified index.
+ @param sampleBuffer The sample buffer to sample into
+ @param sampleIndex The index into the counter buffer to write the sample.
+ @param barrier Insert a barrier before taking the sample.  Passing
+ YES will ensure that all work encoded before this operation in the encoder is
+ complete but does not isolate the work with respect to other encoders.  Passing
+ NO will allow the sample to be taken concurrently with other operations in this
+ encoder.
+ In general, passing YES will lead to more repeatable counter results but
+ may negatively impact performance.  Passing NO will generally be higher performance
+ but counter results may not be repeatable.
+ */
+-(void)sampleCountersInBuffer:(id<MTLCounterSampleBuffer>)sampleBuffer
+                atSampleIndex:(NSUInteger)sampleIndex
+                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.15), ios(14.0));
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2020-03-06 13:50:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2020-06-18 10:48:57.000000000 -0400
@@ -16,6 +16,9 @@
 NS_ASSUME_NONNULL_BEGIN
 @protocol MTLDevice;
 
+@protocol MTLCounterSampleBuffer;
+#define MTLCounterDontSample ((NSUInteger)-1)
+#define MTLMaxRenderPassSampleBuffers 4
 
 typedef NS_ENUM(NSUInteger, MTLLoadAction) {
     MTLLoadActionDontCare = 0,
@@ -192,6 +195,65 @@
 
 @end
 
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLRenderPassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
+/*!
+@property sampleBuffer
+@abstract The sample buffer to store samples for the render-pass defined samples.
+If sampleBuffer is non-nil, the sample indices will be used to store samples into
+the sample buffer.  If no sample buffer is provided, no samples will be taken.
+If any of the sample indices are specified as MTLCounterDontSample, no sample
+will be taken for that action.
+*/
+@property (nullable, nonatomic, retain) id<MTLCounterSampleBuffer> sampleBuffer API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @property startOfVertexSampleIndex
+ @abstract The sample index to use to store the sample taken at the start of
+ vertex processing.  Setting the value to MTLCounterDontSample will cause
+ this sample to be omitted.
+ @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
+ */
+@property (nonatomic) NSUInteger startOfVertexSampleIndex API_AVAILABLE(macos(10.16), ios(14.0));
+/*!
+ @property endOfVertexSampleIndex
+ @abstract The sample index to use to store the sample taken at the end of
+ vertex processing.  Setting the value to MTLCounterDontSample will cause
+ this sample to be omitted.
+ @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
+ */
+@property (nonatomic) NSUInteger endOfVertexSampleIndex API_AVAILABLE(macos(10.16), ios(14.0));
+/*!
+ @property startOfFragmentSampleIndex
+ @abstract The sample index to use to store the sample taken at the start of
+ fragment processing.  Setting the value to MTLCounterDontSample will cause
+ this sample to be omitted.
+ @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
+ */
+@property (nonatomic) NSUInteger startOfFragmentSampleIndex API_AVAILABLE(macos(10.16), ios(14.0));
+/*!
+ @property endOfFragmentSampleIndex
+ @abstract The sample index to use to store the sample taken at the end of
+ fragment processing.  Setting the value to MTLCounterDontSample will cause
+ this sample to be omitted.
+ @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
+ */
+@property (nonatomic) NSUInteger endOfFragmentSampleIndex API_AVAILABLE(macos(10.16), ios(14.0));
+@end
+
+MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+@interface MTLRenderPassSampleBufferAttachmentDescriptorArray : NSObject
+/* Individual attachment state access */
+- (MTLRenderPassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
+
+/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
+- (void)setObject:(nullable MTLRenderPassSampleBufferAttachmentDescriptor *)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
+
+@end
 
 /*!
  @class MTLRenderPassDescriptor
@@ -248,6 +310,11 @@
 
 
 
+/*!
+ @property sampleBufferAttachments
+ @abstract An array of sample buffers and associated sample indices.
+ */
+@property (readonly) MTLRenderPassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments API_AVAILABLE(macos(10.16), ios(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2020-03-06 13:48:41.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2020-06-18 10:48:57.000000000 -0400
@@ -172,6 +172,20 @@
 @property (readwrite, nonatomic) BOOL supportIndirectCommandBuffers API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
+ @property textureWriteRoundingMode
+ @abstract Set the rounding mode for writing to floating point textures and render targets. It defaults to MTLRoundingModeDefault.
+ */
+@property (readwrite, nonatomic) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
+ @property binaryArchives
+ @abstract The set of MTLBinaryArchive to search for compiled code when creating the pipeline state.
+ @discussion Accelerate pipeline state creation by providing archives of compiled code such that no compilation needs to happen on the fast path.
+ @see MTLBinaryArchive
+ */
+@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(10.16), ios(14.0));
+
+/*!
  @method reset
  @abstract Restore all pipeline descriptor properties to their default values.
  */
@@ -197,6 +211,12 @@
 
 @property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(macos(10.14), ios(12.0));
 
+/*!
+ @property textureWriteRoundingMode
+ @abstract Get the rounding mode for writing to floating point textures and render targets.
+ */
+@property (readonly) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
+
 @end
 
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h	2020-06-18 10:47:30.000000000 -0400
@@ -0,0 +1,12 @@
+//
+//  MTLResourceStatePass.h
+//  Metal
+//
+//  Created by Rini Patel on 2/27/20.
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Metal/MTLDefines.h>
+
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	2020-06-18 10:47:30.000000000 -0400
@@ -0,0 +1,9 @@
+//
+//  MTLVisibleFunctionTable.h
+//  Framework
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Metal/MTLDefines.h>
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-02-22 18:46:05.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-06-18 03:05:56.000000000 -0400
@@ -5,6 +5,12 @@
   NSErrorDomain: MTLCommandBufferErrorDomain
 - Name: MTLLibraryError
   NSErrorDomain: MTLLibraryErrorDomain
+- Name: MTLCounterSampleBufferError
+  NSErrorDomain: MTLCounterErrorDomain
+- Name: MTLDynamicLibraryError
+  NSErrorDomain: MTLDynamicLibraryDomain
+- Name: MTLBinaryArchiveError
+  NSErrorDomain: MTLBinaryArchiveDomain
 Globals:
 - Name: MTLDeviceWasAddedNotification
   SwiftName: wasAdded
@@ -331,6 +337,11 @@
   - Selector: 'startCaptureWithScope:'
     SwiftName: startCapture(scope:)
     MethodKind: Instance
+- Name: MTLDynamicLibrary
+  Methods:
+  - Selector: 'serializeToURL:error:'
+    SwiftName: serialize(url:)
+    MethodKind: Instance
 - Name: MTLFunctionConstantValues
   Methods:
   - Selector: 'setConstantValue:type:atIndex:'
@@ -360,6 +371,7 @@
   - Selector: 'getSamplePositions:count:'
     MethodKind: Instance
     SwiftPrivate: true
+
 Protocols:
 - Name: MTLBlitCommandEncoder
   Methods:
@@ -399,6 +411,12 @@
   - Selector: 'optimizeIndirectCommandBuffer:withRange:'
     MethodKind: Instance
     SwiftPrivate: true
+  - Selector: 'resolveCounters:inRange:destinationBuffer:destinationOffset:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'sampleCountersInBuffer:atSampleIndex:withBarrier:'
+    MethodKind: Instance
+    SwiftName: sampleCounters(sampleBuffer:sampleIndex:barrier:)
 - Name: MTLBuffer
   Methods:
   - Selector: 'newTextureWithDescriptor:offset:bytesPerRow:'
@@ -422,6 +440,12 @@
   - Selector: 'computeCommandEncoder'
     SwiftName: makeComputeCommandEncoder()
     MethodKind: Instance
+  - Selector: 'computeCommandEncoderWithDescriptor:'
+    SwiftName: makeComputeCommandEncoder(descriptor:)
+    MethodKind: Instance
+  - Selector: 'blitCommandEncoderWithDescriptor:'
+    SwiftName: makeBlitCommandEncoder(descriptor:)
+    MethodKind: Instance
   - Selector: 'computeCommandEncoderWithDispatchType:'
     SwiftName: makeComputeCommandEncoder(dispatchType:)
     MethodKind: Instance
@@ -434,6 +458,11 @@
   - Selector: 'encodeSignalEvent:value:'
     SwiftName: encodeSignalEvent(_:value:)
     MethodKind: Instance
+  Properties:
+  - Name: logs
+    SwiftName: __logs
+- Name: MTLLogContainer
+  SwiftName: __MTLLogContainer
 - Name: MTLCommandQueue
   Methods:
   - Selector: 'commandBuffer'
@@ -442,6 +471,9 @@
   - Selector: 'commandBufferWithUnretainedReferences'
     SwiftName: makeCommandBufferWithUnretainedReferences()
     MethodKind: Instance
+  - Selector: 'commandBufferWithDescriptor:'
+    SwiftName: makeCommandBuffer(descriptor:)
+    MethodKind: Instance
 - Name: MTLComputeCommandEncoder
   Methods:
   - Selector: 'setBytes:length:atIndex:'
@@ -508,6 +540,11 @@
     MethodKind: Instance
     SwiftName: __memoryBarrier(resources:count:)
     SwiftPrivate: true
+  - Selector: 'sampleCountersInBuffer:atSampleIndex:withBarrier:'
+    MethodKind: Instance
+    SwiftName: sampleCounters(sampleBuffer:sampleIndex:barrier:)
+- Name: MTLComputePipelineState
+  Methods:
 - Name: MTLDevice
   Methods:
   - Selector: 'getDefaultSamplePositions:count:'
@@ -627,6 +664,21 @@
   - Selector: 'newIndirectCommandBufferWithDescriptor:maxCommandCount:options:'
     SwiftName: makeIndirectCommandBuffer(descriptor:maxCommandCount:options:)
     MethodKind: Instance
+  - Selector: 'newCounterSampleBufferWithDescriptor:error:'
+    SwiftName: makeCounterSampleBuffer(descriptor:)
+    MethodKind: Instance
+  - Selector: 'sampleTimestamps:gpuTimestamp:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'newDynamicLibrary:error:'
+    SwiftName: makeDynamicLibrary(library:)
+    MethodKind: Instance
+  - Selector: 'newDynamicLibraryWithURL:error:'
+    SwiftName: makeDynamicLibrary(url:)
+    MethodKind: Instance
+  - Selector: 'newBinaryArchiveWithDescriptor:error:'
+    SwiftName: makeBinaryArchive(descriptor:)
+    MethodKind: Instance
 - Name: MTLDrawable
   Methods:
   - Selector: 'presentAtTime:'
@@ -709,6 +761,12 @@
   - Selector: 'newFunctionWithName:constantValues:error:'
     SwiftName: makeFunction(name:constantValues:)
     MethodKind: Instance
+  - Selector: 'newFunctionWithDescriptor:error:'
+    SwiftName: makeFunction(descriptor:)
+    MethodKind: Instance
+  - Selector: 'newFunctionWithDescriptor:completionHandler:'
+    SwiftName: makeFunction(descriptor:completionHandler:)
+    MethodKind: Instance
 - Name: MTLFunction
   Methods:
   - Selector: 'newArgumentEncoderWithBufferIndex:'
@@ -875,6 +933,9 @@
   - Selector: 'executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:'
     MethodKind: Instance
     SwiftPrivate: true
+  - Selector: 'sampleCountersInBuffer:atSampleIndex:withBarrier:'
+    MethodKind: Instance
+    SwiftName: sampleCounters(sampleBuffer:sampleIndex:barrier:)
 - Name: MTLSharedEvent
   Methods:
   - Selector: 'newSharedEventHandle'
@@ -917,6 +978,26 @@
   - Selector: 'setFragmentBuffer:offset:atIndex:'
     SwiftName: setFragmentBuffer(_:offset:at:)
     MethodKind: Instance
+- Name: MTLCounterSampleBuffer
+  Methods:
+  - Selector: 'resolveCounterRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'sampleCountersInBuffer:atSampleIndex:withBarrier:'
+    MethodKind: Instance
+    SwiftName: sampleCounters(sampleBuffer:sampleIndex:barrier:)
+- Name: MTLBinaryArchive
+  Methods:
+  - Selector: 'addComputePipelineFunctionsWithDescriptor:error:'
+    SwiftName: addComputePipelineFunctions(descriptor:)
+    MethodKind: Instance
+  - Selector: 'addRenderPipelineFunctionsWithDescriptor:error:'
+    SwiftName: addRenderPipelineFunctions(descriptor:)
+    MethodKind: Instance
+  - Selector: 'addTileRenderPipelineFunctionsWithDescriptor:error:'
+    SwiftName: addTileRenderPipelineFunctions(descriptor:)
+    MethodKind: Instance
+
 SwiftVersions:
 - Version: 3
   Functions:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h	2020-03-06 13:48:41.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h	2020-06-18 10:47:31.000000000 -0400
@@ -12,10 +12,14 @@
 #import <Metal/MTLCommandBuffer.h>
 #import <Metal/MTLComputeCommandEncoder.h>
 #import <Metal/MTLCommandQueue.h>
+#import <Metal/MTLCounters.h>
 #import <Metal/MTLDevice.h>
 #import <Metal/MTLDepthStencil.h>
 #import <Metal/MTLDrawable.h>
 #import <Metal/MTLRenderPass.h>
+#import <Metal/MTLComputePass.h>
+#import <Metal/MTLBlitPass.h>
+#import <Metal/MTLResourceStatePass.h>
 #import <Metal/MTLComputePipeline.h>
 #import <Metal/MTLLibrary.h>
 #import <Metal/MTLPixelFormat.h>
@@ -33,3 +37,11 @@
 #import <Metal/MTLIndirectCommandEncoder.h>
 #import <Metal/MTLFence.h>
 #import <Metal/MTLEvent.h>
+#import <Metal/MTLFunctionLog.h>
+#import <Metal/MTLDynamicLibrary.h>
+#import <Metal/MTLFunctionDescriptor.h>
+#import <Metal/MTLLinkedFunctions.h>
+#import <Metal/MTLFunctionHandle.h>
+#import <Metal/MTLVisibleFunctionTable.h>
+#import <Metal/MTLBinaryArchive.h>
+#import <Metal/MTLIntersectionFunctionTable.h>
\ No newline at end of file

```