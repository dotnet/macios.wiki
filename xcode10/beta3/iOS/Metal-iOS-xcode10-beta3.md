#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/4562

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2018-06-14 00:57:16.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2018-06-29 12:41:49.000000000 -0400
@@ -109,7 +109,6 @@
  * @method setRenderPipelineState:atIndex
  * @brief Sets a render pipeline state at a given bind point index
  */
-
 - (void)setRenderPipelineState:(nullable id <MTLRenderPipelineState>)pipeline atIndex:(NSUInteger)index API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios);
 
 /*!
@@ -131,9 +130,6 @@
  */
 - (void)setIndirectCommandBuffers:(const id <MTLIndirectCommandBuffer> __nullable [__nonnull])buffers withRange:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0));
 
-
-@required
-
 /*!
  * @method newArgumentEncoderForBufferAtIndex:
  * @brief Returns a pointer to a new MTLArgumentEncoder that can be used to encode the an argument buffer
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2018-06-14 08:49:37.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2018-06-29 12:41:49.000000000 -0400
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
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2018-06-14 08:49:37.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2018-06-29 10:30:49.000000000 -0400
@@ -27,7 +27,7 @@
 typedef struct {
 	uint32_t  stageInOrigin[3];
 	uint32_t  stageInSize[3];
-} MTLStageInRegionIndirectArguments API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos);
+} MTLStageInRegionIndirectArguments API_AVAILABLE(macos(10.14), ios(12.0));
 
 
 
@@ -163,16 +163,16 @@
 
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
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h	2018-06-14 08:49:37.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h	2018-06-29 10:30:49.000000000 -0400
@@ -9,7 +9,6 @@
 #import <TargetConditionals.h>
 
 #define MTL_EXPORT __attribute__((visibility ("default")))
-
 #ifdef __cplusplus
 #define MTL_EXTERN extern "C" MTL_EXPORT
 #else
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2018-06-14 08:49:37.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2018-06-29 10:30:49.000000000 -0400
@@ -85,10 +85,10 @@
     MTLFeatureSet_iOS_GPUFamily3_v3 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, tvos) = 10,
     MTLFeatureSet_iOS_GPUFamily4_v1 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, tvos) = 11,
     
-    MTLFeatureSet_iOS_GPUFamily1_v5 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 15,
-    MTLFeatureSet_iOS_GPUFamily2_v5 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 16,
-    MTLFeatureSet_iOS_GPUFamily3_v4 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 17,
-    MTLFeatureSet_iOS_GPUFamily4_v2 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 18,
+    MTLFeatureSet_iOS_GPUFamily1_v5 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 12,
+    MTLFeatureSet_iOS_GPUFamily2_v5 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 13,
+    MTLFeatureSet_iOS_GPUFamily3_v4 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 14,
+    MTLFeatureSet_iOS_GPUFamily4_v2 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, tvos) = 15,
     
 
     MTLFeatureSet_macOS_GPUFamily1_v1 API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) = 10000,
@@ -534,9 +534,8 @@
  @method minimumTextureBufferAlignmentForPixelFormat:
  @abstract Returns the minimum alignment required for offset and rowBytes when creating a texture buffer from a buffer.
  */
-@optional
-- (NSUInteger)minimumTextureBufferAlignmentForPixelFormat:(MTLPixelFormat)format API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos);
-@required
+- (NSUInteger)minimumTextureBufferAlignmentForPixelFormat:(MTLPixelFormat)format API_AVAILABLE(macos(10.14), ios(12.0));
+
 
 /*!
  @method newRenderPipelineStateWithTileDescriptor:options:reflection:error:
@@ -590,6 +589,14 @@
 
 
 
+/*!
+ * @method newIndirectCommandBufferWithDescriptor:maxCommandCount:options
+ * @abstract Creates a new indirect command buffer with the given descriptor and count.
+ * @param descriptor The descriptor encodes the maximum logical stride of each command.
+ * @param maxCount The maximum number of commands that this buffer can contain.
+ * @param options The options for the indirect command buffer.
+ * @discussion The returned buffer can be safely executed without first encoding into (but is wasteful).
+ */
 - (nullable id <MTLIndirectCommandBuffer>)newIndirectCommandBufferWithDescriptor:(MTLIndirectCommandBufferDescriptor*)descriptor maxCommandCount:(NSUInteger)maxCount options:(MTLResourceOptions)options API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2018-06-14 08:49:38.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2018-06-29 10:30:49.000000000 -0400
@@ -65,6 +65,7 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0))
 @protocol MTLIndirectCommandBuffer <MTLResource>
 
 @property (readonly) NSUInteger size;
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2018-06-14 08:49:38.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2018-06-29 10:30:49.000000000 -0400
@@ -13,8 +13,7 @@
 
 /*
  @abstract
- Protocol describing the CPU-based render indirect command
- Comments in progress
+ Describes a CPU-recorded indirect render command
  */
 API_AVAILABLE(macos(10.14), ios(12.0))
 @protocol MTLIndirectRenderCommand <NSObject>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h	2018-06-14 08:50:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h	2018-06-29 12:41:22.000000000 -0400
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
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2018-06-14 08:49:38.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2018-06-29 10:31:26.000000000 -0400
@@ -478,15 +478,15 @@
 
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
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2018-06-09 22:32:55.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2018-06-26 00:53:54.000000000 -0400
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
@@ -413,14 +422,9 @@
   - Selector: 'computeCommandEncoder'
     SwiftName: makeComputeCommandEncoder()
     MethodKind: Instance
-#if MTL_SUPPORT_CONCURRENT_COMMAND_ENCODER
   - Selector: 'computeCommandEncoderWithDispatchType:'
     SwiftName: makeComputeCommandEncoder(dispatchType:)
     MethodKind: Instance
-#endif
-  - Selector: 'computeCommandEncoderWithParallelExecution'
-    SwiftName: makeComputeCommandEncoderWithParallelExecution()
-    MethodKind: Instance
   - Selector: 'parallelRenderCommandEncoderWithDescriptor:'
     SwiftName: makeParallelRenderCommandEncoder(descriptor:)
     MethodKind: Instance
@@ -620,6 +624,9 @@
   - Selector: 'newSharedEventWithHandle:'
     SwiftName: makeSharedEvent(handle:)
     MethodKind: Instance
+  - Selector: 'newIndirectCommandBufferWithDescriptor:maxCommandCount:options:'
+    SwiftName: makeIndirectCommandBuffer(descriptor:maxCommandCount:options:)
+    MethodKind: Instance
 - Name: MTLDrawable
   Methods:
   - Selector: 'presentAtTime:'
@@ -673,6 +680,18 @@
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
@@ -883,6 +902,12 @@
     MethodKind: Instance
     SwiftName: __memoryBarrier(resources:count:after:before:)
     SwiftPrivate: true
+  - Selector: 'executeCommandsInBuffer:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:'
+    MethodKind: Instance
+    SwiftPrivate: true
 - Name: MTLSharedEvent
   Methods:
   - Selector: 'newSharedEventHandle'
@@ -906,7 +931,22 @@
     SwiftName: makeSharedTextureHandle()
     MethodKind: Instance
   Properties:
-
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
@@ -938,6 +978,8 @@
     - Selector: 'fillBuffer:range:value:'
       SwiftName: fill(buffer:range:value:)
       MethodKind: Instance
+   
+
   - Name: MTLBuffer
     Methods:
     - Selector: 'newTextureWithDescriptor:offset:bytesPerRow:'
@@ -1137,6 +1179,18 @@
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