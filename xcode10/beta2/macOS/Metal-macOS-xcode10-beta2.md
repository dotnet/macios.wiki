#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/4562

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2018-05-31 00:11:28.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2018-06-14 00:57:16.000000000 -0400
@@ -92,8 +92,7 @@
     MTLDataTypeSampler API_AVAILABLE(macos(10.13), ios(11.0)) = 59,
     MTLDataTypePointer API_AVAILABLE(macos(10.13), ios(11.0)) = 60,
 
-    MTLDataTypeRenderPipeline  API_AVAILABLE(macos(10.14), ios(12.0)) = 78,
-    MTLDataTypeComputePipeline API_AVAILABLE(macos(10.14), ios(12.0)) = 79,
+    MTLDataTypeRenderPipeline  API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios) = 78,
     MTLDataTypeIndirectCommandBuffer   API_AVAILABLE(macos(10.14), ios(12.0)) = 80,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2018-05-18 13:18:04.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2018-06-12 02:39:47.000000000 -0400
@@ -109,30 +109,26 @@
  * @method setRenderPipelineState:atIndex
  * @brief Sets a render pipeline state at a given bind point index
  */
-
-- (void)setRenderPipelineState:(nullable id <MTLRenderPipelineState>)pipeline atIndex:(NSUInteger)index;
+- (void)setRenderPipelineState:(nullable id <MTLRenderPipelineState>)pipeline atIndex:(NSUInteger)index API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios);
 
 /*!
  * @method setRenderPipelineStates:withRange
  * @brief Set an array of render pipeline states at a given bind point index range
  */
-- (void)setRenderPipelineStates:(const id <MTLRenderPipelineState> __nullable [__nonnull])pipelines withRange:(NSRange)range;
+- (void)setRenderPipelineStates:(const id <MTLRenderPipelineState> __nullable [__nonnull])pipelines withRange:(NSRange)range API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios);
 
 
 /*!
- * @method setComputePipelineState:atIndex
- * @brief Sets a compute pipeline state at a given bind point index
+ * @method setIndirectCommandBuffer:atIndex
+ * @brief Sets an indirect command buffer at a given bind point index
  */
-- (void)setIndirectCommandBuffer:(nullable id <MTLIndirectCommandBuffer>)indirectCommandBuffer atIndex:(NSUInteger)index;
+- (void)setIndirectCommandBuffer:(nullable id <MTLIndirectCommandBuffer>)indirectCommandBuffer atIndex:(NSUInteger)index API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
- * @method setBuffers:offsets:withRange:
- * @brief Set an array of buffers at the given bind point index range.
+ * @method setIndirectCommandBuffers:withRange:
+ * @brief Set an array of indirect command buffers at the given bind point index range.
  */
-- (void)setIndirectCommandBuffers:(const id <MTLIndirectCommandBuffer> __nullable [__nonnull])buffers withRange:(NSRange)range;
-
-
-@required
+- (void)setIndirectCommandBuffers:(const id <MTLIndirectCommandBuffer> __nullable [__nonnull])buffers withRange:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
  * @method newArgumentEncoderForBufferAtIndex:
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2018-05-31 04:40:36.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2018-06-12 02:39:47.000000000 -0400
@@ -110,16 +110,16 @@
 
 /*!
  @method updateFence:
- @abstract Update the event to capture all GPU work so far enqueued by this encoder.
- @discussion The event is updated at kernel submission to maintain global order and prevent deadlock.
+ @abstract Update the fence to capture all GPU work so far enqueued by this encoder.
+ @discussion The fence is updated at kernel submission to maintain global order and prevent deadlock.
  Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
  */
 - (void)updateFence:(id <MTLFence>)fence API_AVAILABLE(macos(10.13), ios(10.0));
 
 /*!
  @method waitForFence:
- @abstract Prevent further GPU work until the event is reached.
- @discussion The event is evaluated at kernel submision to maintain global order and prevent deadlock.
+ @abstract Prevent further GPU work until the fence is reached.
+ @discussion The fence is evaluated at kernel submision to maintain global order and prevent deadlock.
  Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
  */
 - (void)waitForFence:(id <MTLFence>)fence API_AVAILABLE(macos(10.13), ios(10.0));
@@ -154,7 +154,7 @@
  @method resetCommandsInBuffer:buffer:withRange:
  @abstract reset commands in a indirect command buffer using the GPU
  */
-- (void) resetCommandsInBuffer: (id<MTLIndirectCommandBuffer>)buffer withRange:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0));;
+- (void) resetCommandsInBuffer: (id<MTLIndirectCommandBuffer>)buffer withRange:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
  @method copyIndirectCommandBuffer:source:sourceRange:destination:destinationIndex
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2018-05-18 13:18:04.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2018-06-12 02:39:47.000000000 -0400
@@ -27,7 +27,7 @@
 typedef struct {
 	uint32_t  stageInOrigin[3];
 	uint32_t  stageInSize[3];
-} MTLStageInRegionIndirectArguments API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios);
+} MTLStageInRegionIndirectArguments API_AVAILABLE(macos(10.14), ios(12.0));
 
 
 
@@ -158,16 +158,16 @@
 
 /*!
  @method updateFence:
- @abstract Update the event to capture all GPU work so far enqueued by this encoder.
- @discussion The event is updated at kernel submission to maintain global order and prevent deadlock.
+ @abstract Update the fence to capture all GPU work so far enqueued by this encoder.
+ @discussion The fence is updated at kernel submission to maintain global order and prevent deadlock.
  Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
  */
 - (void)updateFence:(id <MTLFence>)fence API_AVAILABLE(macos(10.13), ios(10.0));
 
 /*!
  @method waitForFence:
- @abstract Prevent further GPU work until the event is reached.
- @discussion The event is evaluated at kernel submision to maintain global order and prevent deadlock.
+ @abstract Prevent further GPU work until the fence is reached.
+ @discussion The fence is evaluated at kernel submision to maintain global order and prevent deadlock.
  Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
  */
 - (void)waitForFence:(id <MTLFence>)fence API_AVAILABLE(macos(10.13), ios(10.0));
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h	2018-05-18 13:18:04.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h	2018-06-12 02:39:47.000000000 -0400
@@ -9,7 +9,6 @@
 #import <TargetConditionals.h>
 
 #define MTL_EXPORT __attribute__((visibility ("default")))
-
 #ifdef __cplusplus
 #define MTL_EXTERN extern "C" MTL_EXPORT
 #else
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2018-05-18 13:18:04.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2018-06-12 02:39:47.000000000 -0400
@@ -124,6 +124,12 @@
     MTLFeatureSet_iOS_GPUFamily2_v4 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, tvos) = 9,
     MTLFeatureSet_iOS_GPUFamily3_v3 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, tvos) = 10,
     MTLFeatureSet_iOS_GPUFamily4_v1 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, tvos) = 11,
+    
+    MTLFeatureSet_iOS_GPUFamily1_v5 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 12,
+    MTLFeatureSet_iOS_GPUFamily2_v5 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 13,
+    MTLFeatureSet_iOS_GPUFamily3_v4 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 14,
+    MTLFeatureSet_iOS_GPUFamily4_v2 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 15,
+    
 
     MTLFeatureSet_macOS_GPUFamily1_v1 API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) = 10000,
     MTLFeatureSet_OSX_GPUFamily1_v1 API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) = MTLFeatureSet_macOS_GPUFamily1_v1, // deprecated
@@ -141,10 +147,12 @@
 
     MTLFeatureSet_tvOS_GPUFamily1_v1 API_AVAILABLE(tvos(9.0)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos) = 30000,
     MTLFeatureSet_TVOS_GPUFamily1_v1 API_AVAILABLE(tvos(9.0)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos) = MTLFeatureSet_tvOS_GPUFamily1_v1, // deprecated
-
+    
     MTLFeatureSet_tvOS_GPUFamily1_v2 API_AVAILABLE(tvos(10.0)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos) = 30001,
-
+    
     MTLFeatureSet_tvOS_GPUFamily1_v3 API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos) = 30002,
+    
+    MTLFeatureSet_tvOS_GPUFamily1_v4 API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos) = 30004,
 } API_AVAILABLE(macos(10.11), ios(8.0)) API_AVAILABLE(tvos(9.0));
 
 /*!
@@ -587,9 +595,8 @@
  @method minimumTextureBufferAlignmentForPixelFormat:
  @abstract Returns the minimum alignment required for offset and rowBytes when creating a texture buffer from a buffer.
  */
-@optional
-- (NSUInteger)minimumTextureBufferAlignmentForPixelFormat:(MTLPixelFormat)format API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios);
-@required
+- (NSUInteger)minimumTextureBufferAlignmentForPixelFormat:(MTLPixelFormat)format API_AVAILABLE(macos(10.14), ios(12.0));
+
 
 /*!
  @property maxThreadgroupMemoryLength
@@ -630,25 +637,33 @@
 
 
 
-- (nullable id <MTLIndirectCommandBuffer>)newIndirectCommandBufferWithDescriptor:(MTLIndirectCommandBufferDescriptor*)descriptor maxCommandCount:(NSUInteger)maxCount options:(MTLResourceOptions)options;
+/*!
+ * @method newIndirectCommandBufferWithDescriptor:maxCommandCount:options
+ * @abstract Creates a new indirect command buffer with the given descriptor and count.
+ * @param descriptor The descriptor encodes the maximum logical stride of each command.
+ * @param maxCount The maximum number of commands that this buffer can contain.
+ * @param options The options for the indirect command buffer.
+ * @discussion The returned buffer can be safely executed without first encoding into (but is wasteful).
+ */
+- (nullable id <MTLIndirectCommandBuffer>)newIndirectCommandBufferWithDescriptor:(MTLIndirectCommandBufferDescriptor*)descriptor maxCommandCount:(NSUInteger)maxCount options:(MTLResourceOptions)options API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
  @method newEvent
  @abstract Returns a new single-device non-shareable Metal event object
 */
-- (nullable id <MTLEvent>)newEvent;
+- (nullable id <MTLEvent>)newEvent API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
  @method newSharedEvent
  @abstract Returns a shareable multi-device event.
  */
-- (nullable id <MTLSharedEvent>)newSharedEvent;
+- (nullable id <MTLSharedEvent>)newSharedEvent API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
  @method newSharedEventWithHandle
  @abstract Creates a shareable multi-device event from an existing shared event handle.
 */
-- (nullable id <MTLSharedEvent>)newSharedEventWithHandle:(MTLSharedEventHandle *)sharedEventHandle;
+- (nullable id <MTLSharedEvent>)newSharedEventWithHandle:(MTLSharedEventHandle *)sharedEventHandle API_AVAILABLE(macos(10.14), ios(12.0));
 
 
 
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2018-05-18 13:18:04.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2018-06-12 02:39:47.000000000 -0400
@@ -18,8 +18,8 @@
     MTLIndirectCommandTypeDraw                = (1 << 0),
     MTLIndirectCommandTypeDrawIndexed         = (1 << 1),
     MTLIndirectCommandTypeDrawPatches         = (1 << 2),
-    MTLIndirectCommandTypeDrawIndexedPatches  = (1 << 3),
-};
+    MTLIndirectCommandTypeDrawIndexedPatches  = (1 << 3) ,
+} API_AVAILABLE(macos(10.14), ios(12.0));
 
 
 
@@ -42,7 +42,7 @@
  @abstract
  Whether the render or compute pipeline are inherited from the encoder
  */
-@property (readwrite, nonatomic) BOOL inheritPipelineState;
+@property (readwrite, nonatomic) BOOL inheritPipelineState API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios);
 
 /*!
  @abstract
@@ -67,9 +67,13 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0))
 @protocol MTLIndirectCommandBuffer <MTLResource>
 
 @property (readonly) NSUInteger size;
 
+-(void)resetWithRange:(NSRange)range;
+
 - (id <MTLIndirectRenderCommand>)indirectRenderCommandAtIndex:(NSUInteger)commandIndex;
+
 @end
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2018-05-18 13:18:04.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2018-06-12 02:39:47.000000000 -0400
@@ -13,29 +13,21 @@
 
 /*
  @abstract
- Protocol describing the CPU-based render indirect command
- Comments in progress
+ Describes a CPU-recorded indirect render command
  */
 API_AVAILABLE(macos(10.14), ios(12.0))
 @protocol MTLIndirectRenderCommand <NSObject>
-- (void)setRenderPipelineState:(id <MTLRenderPipelineState>)pipelineState;
+- (void)setRenderPipelineState:(id <MTLRenderPipelineState>)pipelineState API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios);
 
 - (void)setVertexBuffer:(id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index;
 - (void)setFragmentBuffer:(id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index;
-- (void)drawPatches:(NSUInteger)numberOfPatchControlPoints patchStart:(NSUInteger)patchStart patchCount:(NSUInteger)patchCount patchIndexBuffer:(nullable id <MTLBuffer>)patchIndexBuffer
-patchIndexBufferOffset:(NSUInteger)patchIndexBufferOffset instanceCount:(NSUInteger)instanceCount baseInstance:(NSUInteger)baseInstance
-tessellationFactorBuffer:(id <MTLBuffer>)buffer tessellationFactorBufferOffset:(NSUInteger)offset tessellationFactorBufferInstanceStride:(NSUInteger)instanceStride tessellationFactorBufferScale:(float)scale;
+
 
 - (void)        drawPatches:(NSUInteger)numberOfPatchControlPoints patchStart:(NSUInteger)patchStart patchCount:(NSUInteger)patchCount patchIndexBuffer:(nullable id <MTLBuffer>)patchIndexBuffer
      patchIndexBufferOffset:(NSUInteger)patchIndexBufferOffset instanceCount:(NSUInteger)instanceCount baseInstance:(NSUInteger)baseInstance
    tessellationFactorBuffer:(id <MTLBuffer>)buffer tessellationFactorBufferOffset:(NSUInteger)offset tessellationFactorBufferInstanceStride:(NSUInteger)instanceStride;
 
-- (void)drawIndexedPatches:(NSUInteger)numberOfPatchControlPoints  patchStart:(NSUInteger)patchStart patchCount:(NSUInteger)patchCount patchIndexBuffer:(nullable id <MTLBuffer>)patchIndexBuffer
-    patchIndexBufferOffset:(NSUInteger)patchIndexBufferOffset controlPointIndexBuffer:(id <MTLBuffer>)controlPointIndexBuffer
-controlPointIndexBufferOffset:(NSUInteger)controlPointIndexBufferOffset instanceCount:(NSUInteger)instanceCount
-              baseInstance:(NSUInteger)baseInstance tessellationFactorBuffer:(id <MTLBuffer>)buffer
-tessellationFactorBufferOffset:(NSUInteger)offset tessellationFactorBufferInstanceStride:(NSUInteger)instanceStride
-tessellationFactorBufferScale:(float)scale;
+
 
 - (void)drawIndexedPatches:(NSUInteger)numberOfPatchControlPoints  patchStart:(NSUInteger)patchStart patchCount:(NSUInteger)patchCount patchIndexBuffer:(nullable id <MTLBuffer>)patchIndexBuffer
     patchIndexBufferOffset:(NSUInteger)patchIndexBufferOffset controlPointIndexBuffer:(id <MTLBuffer>)controlPointIndexBuffer
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h	2018-05-31 04:40:36.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h	2018-06-12 02:39:47.000000000 -0400
@@ -8,10 +8,6 @@
 #import <Foundation/Foundation.h>
 #import <Metal/MTLDefines.h>
 
-
-//The values in the MTLPixelFormat enum should be kept below 4096.
-//If any value >= 4096 is ever used, MTLSerializedFragmentData in MTLCompiler.h will need to be updated.
-
 NS_ASSUME_NONNULL_BEGIN
 typedef NS_ENUM(NSUInteger, MTLPixelFormat)
 {
@@ -67,7 +63,6 @@
     MTLPixelFormatRGBA8Uint       = 73,
     MTLPixelFormatRGBA8Sint       = 74,
     
-    MTLPixelFormatBGRX8Unorm API_AVAILABLE(macos(10.14), ios(12.0)) = 75,
     
     MTLPixelFormatBGRA8Unorm      = 80,
     MTLPixelFormatBGRA8Unorm_sRGB = 81,
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2018-05-18 13:18:04.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2018-06-12 02:39:47.000000000 -0400
@@ -488,15 +488,15 @@
 
 /*!
  @method updateFence:afterStages:
- @abstract Update the event to capture all GPU work so far enqueued by this encoder for the given stages.
- @discussion Unlike <st>updateFence:</st>, this method will update the event when the given stage(s) complete, allowing for commands to overlap in execution.
+ @abstract Update the fence to capture all GPU work so far enqueued by this encoder for the given stages.
+ @discussion Unlike <st>updateFence:</st>, this method will update the fence when the given stage(s) complete, allowing for commands to overlap in execution.
  On iOS, render command encoder fence updates are always delayed until the end of the encoder.
  */
 - (void)updateFence:(id <MTLFence>)fence afterStages:(MTLRenderStages)stages API_AVAILABLE(macos(10.13), ios(10.0));
 
 /*!
  @method waitForFence:beforeStages:
- @abstract Prevent further GPU work until the event is reached for the given stages.
+ @abstract Prevent further GPU work until the fence is reached for the given stages.
  @discussion Unlike <st>waitForFence:</st>, this method will only block commands assoicated with the given stage(s), allowing for commands to overlap in execution.
  On iOS, render command encoder fence waits always occur the beginning of the encoder.
  */
@@ -555,14 +555,14 @@
  * @abstract Execute  commands in the range executionRange within the given buffer.
  * @discussion The same indirect command buffer may be executed any number of times within the same encoder.
  */
-- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandBuffer withRange:(NSRange)executionRange;
+- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandBuffer withRange:(NSRange)executionRange API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
  * @method executeCommandsInBuffer:buffer:indirectRangeBuffer:indirectBufferOffset:
  * @abstract Execute the commands in the given indirect range
  * @discussion The same indirect command buffer may be executed any number of times within the same encoder.
  */
-- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandbuffer indirectBuffer:(id<MTLBuffer>)indirectRangeBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset;
+- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandbuffer indirectBuffer:(id<MTLBuffer>)indirectRangeBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios);
 
 
 /*!
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2018-05-18 13:15:33.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2018-06-12 02:36:19.000000000 -0400
@@ -390,6 +390,15 @@
   - Selector: 'optimizeContentsForCPUAccess:slice:level:'
     SwiftName: optimizeContentsForCPUAccess(texture:slice:level:)
     MethodKind: Instance
+  - Selector: 'resetCommandsInBuffer:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'copyIndirectCommandBuffer:sourceRange:destination:destinationIndex:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'optimizeIndirectCommandBuffer:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
 - Name: MTLBuffer
   Methods:
   - Selector: 'newTextureWithDescriptor:offset:bytesPerRow:'
@@ -401,6 +410,7 @@
   - Selector: 'addDebugMarker:range:'
     MethodKind: Instance
     SwiftPrivate: true
+  Properties:
 - Name: MTLCommandBuffer
   Methods:
   - Selector: 'blitCommandEncoder'
@@ -412,14 +422,18 @@
   - Selector: 'computeCommandEncoder'
     SwiftName: makeComputeCommandEncoder()
     MethodKind: Instance
-#if MTL_SUPPORT_CONCURRENT_COMMAND_ENCODER
   - Selector: 'computeCommandEncoderWithDispatchType:'
     SwiftName: makeComputeCommandEncoder(dispatchType:)
     MethodKind: Instance
-#endif
   - Selector: 'parallelRenderCommandEncoderWithDescriptor:'
     SwiftName: makeParallelRenderCommandEncoder(descriptor:)
     MethodKind: Instance
+  - Selector: 'encodeWaitForEvent:value:'
+    SwiftName: encodeWaitForEvent(_:value:)
+    MethodKind: Instance
+  - Selector: 'encodeSignalEvent:value:'
+    SwiftName: encodeSignalEvent(_:value:)
+    MethodKind: Instance
 - Name: MTLCommandQueue
   Methods:
   - Selector: 'commandBuffer'
@@ -595,6 +609,24 @@
   - Selector: 'newArgumentEncoderWithArguments:'
     SwiftName: makeArgumentEncoder(arguments:)
     MethodKind: Instance
+  - Selector: 'newEvent'
+    SwiftName: makeEvent()
+    MethodKind: Instance
+  - Selector: 'newSharedEvent'
+    SwiftName: 'makeSharedEvent()'
+    MethodKind: Instance
+  - Selector: 'newSharedEventWithHandle:'
+    SwiftName: makeSharedEvent(handle:)
+    MethodKind: Instance
+  - Selector: 'newSharedTextureWithDescriptor:'
+    SwiftName: makeSharedTexture(descriptor:)
+    MethodKind: Instance
+  - Selector: 'newSharedTextureWithHandle:'
+    SwiftName: makeSharedTexture(handle:)
+    MethodKind: Instance
+  - Selector: 'newIndirectCommandBufferWithDescriptor:maxCommandCount:options:'
+    SwiftName: makeIndirectCommandBuffer(descriptor:maxCommandCount:options:)
+    MethodKind: Instance
 - Name: MTLDrawable
   Methods:
   - Selector: 'presentAtTime:'
@@ -648,6 +680,18 @@
   - Selector: 'setSamplerStates:withRange:'
     MethodKind: Instance
     SwiftPrivate: true
+  - Selector: 'setRenderPipelineState:atIndex:'
+    SwiftName: setRenderPipelineState(_:index:)
+    MethodKind: Instance
+  - Selector: 'setRenderPipelineStates:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'setIndirectCommandBuffer:atIndex:'
+    SwiftName: setIndirectCommandBuffer(_:index:)
+    MethodKind: Instance
+  - Selector: 'setIndirectCommandBuffers:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
 - Name: MTLLibrary
   Methods:
   - Selector: 'newFunctionWithName:'
@@ -825,6 +869,17 @@
     MethodKind: Instance
     SwiftName: __memoryBarrier(resources:count:after:before:)
     SwiftPrivate: true
+  - Selector: 'executeCommandsInBuffer:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:'
+    MethodKind: Instance
+    SwiftPrivate: true
+- Name: MTLSharedEvent
+  Methods:
+  - Selector: 'newSharedEventHandle'
+    SwiftName: makeSharedEventHandle()
+    MethodKind: Instance
 - Name: MTLTexture
   Methods:
   - Selector: 'newTextureViewWithPixelFormat:'
@@ -839,7 +894,26 @@
   - Selector: 'replaceRegion:mipmapLevel:slice:withBytes:bytesPerRow:bytesPerImage:'
     SwiftName: replace(region:mipmapLevel:slice:withBytes:bytesPerRow:bytesPerImage:)
     MethodKind: Instance
-
+  - Selector: 'newSharedTextureHandle'
+    SwiftName: makeSharedTextureHandle()
+    MethodKind: Instance
+  Properties:
+- Name: MTLIndirectCommandBuffer
+  Methods:
+  - Selector: 'indirectRenderCommandAtIndex:'
+    SwiftName: indirectRenderCommandAt(_:)
+    MethodKind: Instance
+  - Selector: 'resetWithRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+- Name: MTLIndirectRenderCommand
+  Methods:
+  - Selector: 'setVertexBuffer:offset:atIndex:'
+    SwiftName: setVertexBuffer(_:offset:at:)
+    MethodKind: Instance
+  - Selector: 'setFragmentBuffer:offset:atIndex:'
+    SwiftName: setFragmentBuffer(_:offset:at:)
+    MethodKind: Instance
 SwiftVersions:
 - Version: 3
   Functions:
@@ -871,6 +945,8 @@
     - Selector: 'fillBuffer:range:value:'
       SwiftName: fill(buffer:range:value:)
       MethodKind: Instance
+   
+
   - Name: MTLBuffer
     Methods:
     - Selector: 'newTextureWithDescriptor:offset:bytesPerRow:'
@@ -1070,6 +1146,18 @@
     - Selector: 'setSamplerStates:withRange:'
       MethodKind: Instance
       SwiftPrivate: false
+    - Selector: 'setRenderPipelineState:atIndex:'
+      SwiftName: setRenderPipelineState(_:index:)
+      MethodKind: Instance
+    - Selector: 'setRenderPipelineStates:withRange:'
+      MethodKind: Instance
+      SwiftPrivate: true
+    - Selector: 'setIndirectCommandBuffer:atIndex:'
+      SwiftName: setIndirectCommandBuffer(_:index:)
+      MethodKind: Instance
+    - Selector: 'setIndirectCommandBuffers:withRange:'
+      MethodKind: Instance
+      SwiftPrivate: true
   - Name: MTLParallelRenderCommandEncoder
     Methods:
     - Selector: 'renderCommandEncoder'

```