#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/9569

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h	2020-06-18 10:43:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h	2020-07-01 15:14:32.000000000 -0400
@@ -2,7 +2,6 @@
 //  MTLBlitPass.h
 //  Metal
 //
-//  Created by Rini Patel on 2/11/20.
 //  Copyright © 2020 Apple, Inc. All rights reserved.
 //
 #import <Foundation/Foundation.h>
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2020-06-18 10:43:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2020-07-01 15:14:32.000000000 -0400
@@ -124,9 +124,9 @@
  No special error reporting.
  
  @constant MTLCommandBufferErrorOptionEncoderExecutionStatus
- Provide the execution status of the individual encoders within the command buffer. In the event of a command buffer error, populate the `userInfo` dictionary of the command buffer's NSError parameter, see MTLCommandBufferEncoderInfoErrorKey and MTLCommandBufferEncoderInfo. Note that enabling this error reporting option will negatively affect CPU performance, so testing for impact is suggested.
+ Provide the execution status of the individual encoders within the command buffer. In the event of a command buffer error, populate the `userInfo` dictionary of the command buffer's NSError parameter, see MTLCommandBufferEncoderInfoErrorKey and MTLCommandBufferEncoderInfo. Note that enabling this error reporting option may increase CPU, GPU, and/or memory overhead on some platforms; testing for impact is suggested.
  */
-typedef NS_OPTIONS(NSInteger, MTLCommandBufferErrorOption) {
+typedef NS_OPTIONS(NSUInteger, MTLCommandBufferErrorOption) {
     MTLCommandBufferErrorOptionNone = 0,
     MTLCommandBufferErrorOptionEncoderExecutionStatus = 1 << 0,
 } API_AVAILABLE(macos(10.16), ios(14.0));
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h	2020-06-18 10:43:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h	2020-07-01 15:14:32.000000000 -0400
@@ -2,7 +2,6 @@
 //  MTLComputePass.h
 //  Metal
 //
-//  Created by Rini Patel on 2/10/20.
 //  Copyright © 2020 Apple, Inc. All rights reserved.
 //
 #import <Foundation/Foundation.h>
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2020-06-18 10:43:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2020-07-01 15:13:02.000000000 -0400
@@ -92,12 +92,6 @@
 
 
 /*!
- @property textureWriteRoundingMode
- @abstract Set the rounding mode for writing to floating point textures. It defaults to MTLRoundingModeDefault.
- */
-@property (readwrite, nonatomic) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
-
-/*!
  @method reset
  @abstract Restore all compute pipeline descriptor properties to their default values.
  */
@@ -116,14 +110,16 @@
 @property (readwrite, nonatomic) BOOL supportAddingBinaryFunctions
     API_AVAILABLE(macos(10.16), ios(14.0));
 
+
 /*!
- @property maxStackCallDepth
+ @property maxCallStackDepth
  @abstract The maximum depth of the call stack in stack frames from the kernel. Defaults to 1 additional stack frame.
  */
-@property (readwrite, nonatomic) NSUInteger maxStackCallDepth
+@property (readwrite, nonatomic) NSUInteger maxCallStackDepth
     API_AVAILABLE(macos(10.16), ios(14.0));
 
 
+
 @end
 
 /*!
@@ -175,12 +171,6 @@
  */
 @property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(ios(13.0),macos(10.16));
 
-/*!
- @property textureWriteRoundingMode
- @abstract Get the rounding mode for writing to floating point textures.
- */
-@property (readonly) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
-
 
 - (nullable id<MTLFunctionHandle>)functionHandleWithFunction:(id<MTLFunction>)function API_AVAILABLE(macos(10.16), ios(14.0));
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-06-18 10:43:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-07-01 15:14:31.000000000 -0400
@@ -196,17 +196,6 @@
     MTLSparseTextureRegionAlignmentModeInward    = 1,
 } API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
-/*!
-@enum MTLRoundingMode
-@abstract MTLRoundingMode determines the mode used when converting floating point values from higher precision to lower precision.
-*/
-typedef NS_ENUM(NSInteger, MTLRoundingMode)
-{
-    MTLRoundingModeDefault  = 0,    // Represents either RTZ or RTNE based on a particular GPU family support
-    MTLRoundingModeRTZ      = 1,    // Round-to-zero
-    MTLRoundingModeRTNE     = 2,    // Round-to-nearest-even
-} API_AVAILABLE(macos(10.16), ios(14.0));
-
 /**
  * @brief Describes the memory requirements for an acceleration structure
  */
@@ -922,7 +911,6 @@
 - (nullable id <MTLAccelerationStructure>)newAccelerationStructureWithDescriptor:(MTLAccelerationStructureDescriptor *)descriptor API_AVAILABLE(macos(10.16), ios(14.0));
 
 @property (readonly) BOOL supportsFunctionPointers API_AVAILABLE(macos(10.16), ios(14.0));
-@property (readonly) BOOL supportsBinaryFunctionPointers API_AVAILABLE(macos(10.16), ios(14.0));
 
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h	2020-06-18 10:43:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h	2020-07-01 15:14:31.000000000 -0400
@@ -21,7 +21,6 @@
     /**
      * @brief Compiles the found function. This enables dynamic linking of this `MTLFunction`.
      * Only supported for `visible` functions.
-     * Note: Requires `supportsBinaryFunctionPointers` support.
      */
     MTLFunctionOptionCompileToBinary API_AVAILABLE(macos(10.16), ios(14.0)) = 1 << 0,
 } API_AVAILABLE(macos(10.16), ios(14.0));
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2020-06-18 10:42:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2020-07-01 15:13:01.000000000 -0400
@@ -174,12 +174,6 @@
 @property (readwrite, nonatomic) BOOL supportIndirectCommandBuffers API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
- @property textureWriteRoundingMode
- @abstract Set the rounding mode for writing to floating point textures and render targets. It defaults to MTLRoundingModeDefault.
- */
-@property (readwrite, nonatomic) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
-
-/*!
  @property binaryArchives
  @abstract The set of MTLBinaryArchive to search for compiled code when creating the pipeline state.
  @discussion Accelerate pipeline state creation by providing archives of compiled code such that no compilation needs to happen on the fast path.
@@ -236,12 +230,6 @@
 
 @property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(macos(10.14), ios(12.0));
 
-/*!
- @property textureWriteRoundingMode
- @abstract Get the rounding mode for writing to floating point textures and render targets.
- */
-@property (readonly) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
-
 @end
 
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
@@ -313,12 +301,6 @@
 @property (readwrite, nonatomic) NSUInteger maxTotalThreadsPerThreadgroup API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
- @property textureWriteRoundingMode
- @abstract Set the rounding mode for writing to floating point textures. It defaults to MTLRoundingModeDefault.
- */
-@property (readwrite, nonatomic) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
-
-/*!
  @property binaryArchives
  @abstract The set of MTLBinaryArchive to search for compiled code when creating the pipeline state.
  @discussion Accelerate pipeline state creation by providing archives of compiled code such that no compilation needs to happen on the fast path.
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h	2020-06-18 10:43:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h	2020-07-01 15:14:31.000000000 -0400
@@ -2,7 +2,6 @@
 //  MTLResourceStatePass.h
 //  Metal
 //
-//  Created by Rini Patel on 2/27/20.
 //  Copyright © 2020 Apple, Inc. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-06-18 04:00:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-07-01 06:11:46.000000000 -0400
@@ -626,6 +626,12 @@
   - Selector: 'setAccelerationStructure:atBufferIndex:'
     SwiftName: setAccelerationStructure(_:bufferIndex:)
     MethodKind: Instance
+  - Selector: 'executeCommandsInBuffer:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:'
+    MethodKind: Instance
+    SwiftPrivate: true
 - Name: MTLComputePipelineState
   Methods:
   - Selector: 'functionHandleWithFunction:'
@@ -866,6 +872,13 @@
   - Selector: 'setIndirectCommandBuffers:withRange:'
     MethodKind: Instance
     SwiftPrivate: true
+  - Selector: 'setComputePipelineState:atIndex:'
+    SwiftName: setComputePipelineState(_:index:)
+    MethodKind: Instance
+  - Selector: 'setComputePipelineStates:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+
   - Selector: 'setAccelerationStructure:atIndex:'
     SwiftName: setAccelerationStructure(_:index:)
     MethodKind: Instance
@@ -1160,6 +1173,9 @@
   - Selector: 'resetWithRange:'
     MethodKind: Instance
     SwiftPrivate: true
+  - Selector: 'indirectComputeCommandAtIndex:'
+    SwiftName: indirectComputeCommandAt(_:)
+    MethodKind: Instance
 - Name: MTLIndirectRenderCommand
   Methods:
   - Selector: 'setVertexBuffer:offset:atIndex:'
@@ -1168,6 +1184,17 @@
   - Selector: 'setFragmentBuffer:offset:atIndex:'
     SwiftName: setFragmentBuffer(_:offset:at:)
     MethodKind: Instance
+- Name: MTLIndirectComputeCommand
+  Methods:
+  - Selector: 'setKernelBuffer:offset:atIndex:'
+    SwiftName: setKernelBuffer(_:offset:at:)
+    MethodKind: Instance
+  - Selector: 'setThreadgroupMemoryLength:atIndex:'
+    SwiftName: setThreadgroupMemoryLength(_:index:)
+    MethodKind: Instance
+  - Selector: 'setStageInRegion:'
+    SwiftName: setStageInRegion(_:)
+    MethodKind: Instance
 - Name: MTLCounterSampleBuffer
   Methods:
   - Selector: 'resolveCounterRange:'

```