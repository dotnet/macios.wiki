#Metal.framework

``` diff
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2017-08-08 21:43:42.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2017-08-05 00:31:50.000000000 -0400
@@ -92,6 +92,22 @@
     MTLDataTypeSampler NS_ENUM_AVAILABLE(10_13, 11_0) = 59,
     MTLDataTypePointer NS_ENUM_AVAILABLE(10_13, 11_0) = 60,
 
+    MTLDataTypeR8Unorm         NS_ENUM_AVAILABLE(NA, 11_0) = 62,
+    MTLDataTypeR8Snorm         NS_ENUM_AVAILABLE(NA, 11_0) = 63,
+    MTLDataTypeR16Unorm        NS_ENUM_AVAILABLE(NA, 11_0) = 64,
+    MTLDataTypeR16Snorm        NS_ENUM_AVAILABLE(NA, 11_0) = 65,
+    MTLDataTypeRG8Unorm        NS_ENUM_AVAILABLE(NA, 11_0) = 66,
+    MTLDataTypeRG8Snorm        NS_ENUM_AVAILABLE(NA, 11_0) = 67,
+    MTLDataTypeRG16Unorm       NS_ENUM_AVAILABLE(NA, 11_0) = 68,
+    MTLDataTypeRG16Snorm       NS_ENUM_AVAILABLE(NA, 11_0) = 69,
+    MTLDataTypeRGBA8Unorm      NS_ENUM_AVAILABLE(NA, 11_0) = 70,
+    MTLDataTypeRGBA8Unorm_sRGB NS_ENUM_AVAILABLE(NA, 11_0) = 71,
+    MTLDataTypeRGBA8Snorm      NS_ENUM_AVAILABLE(NA, 11_0) = 72,
+    MTLDataTypeRGBA16Unorm     NS_ENUM_AVAILABLE(NA, 11_0) = 73,
+    MTLDataTypeRGBA16Snorm     NS_ENUM_AVAILABLE(NA, 11_0) = 74,
+    MTLDataTypeRGB10A2Unorm    NS_ENUM_AVAILABLE(NA, 11_0) = 75,
+    MTLDataTypeRG11B10Float    NS_ENUM_AVAILABLE(NA, 11_0) = 76,
+    MTLDataTypeRGB9E5Float     NS_ENUM_AVAILABLE(NA, 11_0) = 77,
 } NS_ENUM_AVAILABLE(10_11, 8_0);
 
 @class MTLArgument;
@@ -119,6 +135,8 @@
     MTLArgumentTypeTexture = 2,
     MTLArgumentTypeSampler = 3,
 
+    MTLArgumentTypeImageblockData NS_ENUM_AVAILABLE_IOS(11_0)     = 16,
+    MTLArgumentTypeImageblock NS_ENUM_AVAILABLE_IOS(11_0)         = 17,
 
 } NS_ENUM_AVAILABLE(10_11, 8_0);
 
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2017-08-08 20:41:58.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2017-08-05 00:31:51.000000000 -0400
@@ -106,6 +106,11 @@
 
 
 
+/*!
+ @method setImageblockWidth:height:
+ @brief Set imageblock sizes.
+ */
+- (void)setImageblockWidth:(NSUInteger)width height:(NSUInteger)height NS_AVAILABLE_IOS(11_0);
 
 /*
  @method setStageInRegion:region:
@@ -127,6 +132,12 @@
  */
 - (void)dispatchThreadgroupsWithIndirectBuffer:(id <MTLBuffer>)indirectBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset threadsPerThreadgroup:(MTLSize)threadsPerThreadgroup NS_AVAILABLE(10_11, 9_0);
 
+/*
+ @method dispatchThreads:threadsPerThreadgroup:
+ @abstract Enqueue a compute function dispatch using an arbitrarily-sized grid.
+ @discussion threadsPerGrid does not have to be a multiple of the  threadGroup size
+ */
+- (void)dispatchThreads:(MTLSize)threadsPerGrid threadsPerThreadgroup:(MTLSize)threadsPerThreadgroup NS_AVAILABLE(10_13, 11_0);
 
 /*!
  @method updateFence:
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2017-08-08 19:50:57.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2017-08-05 00:31:51.000000000 -0400
@@ -98,6 +98,11 @@
 @property (readonly) NSUInteger staticThreadgroupMemoryLength NS_AVAILABLE(10_13, 11_0);
 
 
+/*!
+ @method imageblockMemoryLengthForDimensions:
+ @brief Returns imageblock memory length for given image block dimensions.
+ */
+- (NSUInteger)imageblockMemoryLengthForDimensions:(MTLSize)imageblockDimensions NS_AVAILABLE_IOS(11_0);
 
 @end
 
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2017-08-08 21:43:43.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2017-08-05 00:31:51.000000000 -0400
@@ -28,6 +28,8 @@
 @protocol MTLHeap;
 @protocol MTLFence;
 @protocol MTLArgumentEncoder;
+@class MTLTileRenderPipelineDescriptor;
+@class MTLTilePipelineColorAttachmentDescriptor;
 @class MTLSamplerDescriptor;
 @class MTLRenderPipelineColorAttachmentDescriptor;
 @class MTLDepthStencilDescriptor;
@@ -74,6 +76,7 @@
     MTLFeatureSet_iOS_GPUFamily1_v4 NS_ENUM_AVAILABLE_IOS(11_0) __TVOS_UNAVAILABLE = 8,
     MTLFeatureSet_iOS_GPUFamily2_v4 NS_ENUM_AVAILABLE_IOS(11_0) __TVOS_UNAVAILABLE = 9,
     MTLFeatureSet_iOS_GPUFamily3_v3 NS_ENUM_AVAILABLE_IOS(11_0) __TVOS_UNAVAILABLE = 10,
+    MTLFeatureSet_iOS_GPUFamily4_v1 NS_ENUM_AVAILABLE_IOS(10_0) __TVOS_UNAVAILABLE = 11,
 
     MTLFeatureSet_macOS_GPUFamily1_v1 NS_ENUM_AVAILABLE_MAC(10_11) = 10000,
     MTLFeatureSet_OSX_GPUFamily1_v1 NS_ENUM_AVAILABLE_MAC(10_11) = MTLFeatureSet_macOS_GPUFamily1_v1, // deprecated
@@ -505,6 +508,21 @@
  */
 - (NSUInteger)minimumLinearTextureAlignmentForPixelFormat:(MTLPixelFormat)format NS_AVAILABLE(10_13, 10_0);
 
+
+/*!
+ @method newRenderPipelineStateWithTileDescriptor:options:reflection:error:
+ @abstract Create and compile a new MTLRenderPipelineState object synchronously given a MTLTileRenderPipelineDescriptor.
+ */
+- (nullable id <MTLRenderPipelineState>)newRenderPipelineStateWithTileDescriptor:(MTLTileRenderPipelineDescriptor*)descriptor options:(MTLPipelineOption)options reflection:(MTLAutoreleasedRenderPipelineReflection * __nullable)reflection error:(__autoreleasing NSError **)error NS_AVAILABLE_IOS(11_0);
+
+
+/*!
+ @method newRenderPipelineStateWithTileDescriptor:options:completionHandler:
+ @abstract Create and compile a new MTLRenderPipelineState object asynchronously given a MTLTileRenderPipelineDescriptor.
+ */
+- (void)newRenderPipelineStateWithTileDescriptor:(MTLTileRenderPipelineDescriptor *)descriptor options:(MTLPipelineOption)options completionHandler:(MTLNewRenderPipelineStateWithReflectionCompletionHandler)completionHandler NS_AVAILABLE_IOS(11_0);
+
+
 /*!
  @property maxThreadgroupMemoryLength
  @abstract The maximum threadgroup memory available, in bytes.
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2017-08-08 21:43:44.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2017-08-05 00:31:51.000000000 -0400
@@ -510,6 +510,92 @@
 
 -(void)drawIndexedPatches:(NSUInteger)numberOfPatchControlPoints patchIndexBuffer:(nullable id <MTLBuffer>)patchIndexBuffer patchIndexBufferOffset:(NSUInteger)patchIndexBufferOffset controlPointIndexBuffer:(id <MTLBuffer>)controlPointIndexBuffer controlPointIndexBufferOffset:(NSUInteger)controlPointIndexBufferOffset indirectBuffer:(id <MTLBuffer>)indirectBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset NS_AVAILABLE(10_12, NA);
 
+/*!
+ @property tileWidth:
+ @abstract The width of the tile for this render pass.
+ */
+@property (readonly) NSUInteger tileWidth NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @property tileHeight:
+ @abstract The height of the tile for this render pass.
+ */
+@property (readonly) NSUInteger tileHeight NS_AVAILABLE_IOS(11_0);
+
+/* Tile Resources */
+
+/*!
+ @method setTileBytes:length:atIndex:
+ @brief Set the data (by copy) for a given tile buffer binding point.  This will remove any existing MTLBuffer from the binding point.
+ */
+- (void)setTileBytes:(const void *)bytes length:(NSUInteger)length atIndex:(NSUInteger)index NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method setTileBuffer:offset:atIndex:
+ @brief Set a global buffer for all tile shaders at the given bind point index.
+ */
+- (void)setTileBuffer:(nullable id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method setTileBufferOffset:atIndex:
+ @brief Set the offset within the current global buffer for all tile shaders at the given bind point index.
+ */
+- (void)setTileBufferOffset:(NSUInteger)offset atIndex:(NSUInteger)index NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method setTileBuffers:offsets:withRange:
+ @brief Set an array of global buffers for all tile shaders with the given bind point range.
+ */
+- (void)setTileBuffers:(const id <MTLBuffer> __nullable [__nonnull])buffers offsets:(const NSUInteger [__nonnull])offsets withRange:(NSRange)range NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method setTileTexture:atIndex:
+ @brief Set a global texture for all tile shaders at the given bind point index.
+ */
+- (void)setTileTexture:(nullable id <MTLTexture>)texture atIndex:(NSUInteger)index NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method setTileTextures:withRange:
+ @brief Set an array of global textures for all tile shaders with the given bind point range.
+ */
+- (void)setTileTextures:(const id <MTLTexture> __nullable [__nonnull])textures withRange:(NSRange)range NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method setTileSamplerState:atIndex:
+ @brief Set a global sampler for all tile shaders at the given bind point index.
+ */
+- (void)setTileSamplerState:(nullable id <MTLSamplerState>)sampler atIndex:(NSUInteger)index NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method setTileSamplerStates:withRange:
+ @brief Set an array of global samplers for all fragment shaders with the given bind point range.
+ */
+- (void)setTileSamplerStates:(const id <MTLSamplerState> __nullable [__nonnull])samplers withRange:(NSRange)range NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method setTileSamplerState:lodMinClamp:lodMaxClamp:atIndex:
+ @brief Set a global sampler for all tile shaders at the given bind point index.
+ */
+- (void)setTileSamplerState:(nullable id <MTLSamplerState>)sampler lodMinClamp:(float)lodMinClamp lodMaxClamp:(float)lodMaxClamp atIndex:(NSUInteger)index NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method setTileSamplerStates:lodMinClamps:lodMaxClamps:withRange:
+ @brief Set an array of global samplers for all tile shaders with the given bind point range.
+ */
+- (void)setTileSamplerStates:(const id <MTLSamplerState> __nullable [__nonnull])samplers lodMinClamps:(const float [__nonnull])lodMinClamps lodMaxClamps:(const float [__nonnull])lodMaxClamps withRange:(NSRange)range;
+
+/*!
+ @method dispatchThreadsPerTile:
+ @brief dispatch threads to perform a mid-render compute operation.
+ */
+- (void)dispatchThreadsPerTile:(MTLSize)threadsPerTile;
+
+/*!
+ @method setThreadgroupMemoryLength:offset:atIndex:
+ @brief Set the size of the threadgroup memory argument at the given bind point index and offset.
+ */
+- (void)setThreadgroupMemoryLength:(NSUInteger)length offset:(NSUInteger)offset atIndex:(NSUInteger)index;
+
 
 /*!
  * @method useResource:usage:
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2017-08-08 19:50:57.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2017-08-05 00:31:51.000000000 -0400
@@ -223,6 +223,56 @@
 @property (nonatomic) NSUInteger renderTargetArrayLength NS_AVAILABLE(10_11, NA);
 
 
+/*!
+ @property imageblockSampleLength:
+ @abstract The per sample size in bytes of the largest explicit imageblock layout in the renderPass.
+ */
+@property (nonatomic) NSUInteger imageblockSampleLength NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @property threadgroupMemoryLength:
+ @abstract The per tile size in bytes of the persistent threadgroup memory allocation.
+ */
+@property (nonatomic) NSUInteger threadgroupMemoryLength NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @property tileWidth:
+ @abstract The width in pixels of the tile.
+ @discssion Defaults to 0. Zero means Metal chooses a width that fits within the local memory.
+ */
+@property (nonatomic) NSUInteger tileWidth NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @property tileHeight:
+ @abstract The height in pixels of the tile.
+ @discssion Defaults to 0. Zero means Metal chooses a height that fits within the local memory.
+ */
+@property (nonatomic) NSUInteger tileHeight NS_AVAILABLE_IOS(11_0);
+
+
+@property (nonatomic) NSUInteger defaultSampleCount NS_DEPRECATED_IOS(11_0, 11_0);
+
+/*!
+ @property defaultRasterSampleCount:
+ @abstract The raster sample count for the render pass when no attachments are given.
+ */
+@property (nonatomic) NSUInteger defaultRasterSampleCount NS_AVAILABLE_IOS(11_0);
+
+
+
+/*!
+ @property renderTargetWidth:
+ @abstract The width in pixels to constain the render target to.
+ @discssion Defaults to 0. If non-zero the value must be smaller than or equal to the minimum width of all attachments.
+ */
+@property (nonatomic) NSUInteger renderTargetWidth NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @property renderTargetHeight:
+ @abstract The height in pixels to constain the render target to.
+ @discssion Defaults to 0. If non-zero the value must be smaller than or equal to the minimum height of all attachments.
+ */
+@property (nonatomic) NSUInteger renderTargetHeight NS_AVAILABLE_IOS(11_0);
 
 
 
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2017-08-14 19:24:59.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2017-08-05 00:31:51.000000000 -0400
@@ -130,6 +130,7 @@
 
 @property (nullable, readonly) NSArray <MTLArgument *> *vertexArguments;
 @property (nullable, readonly) NSArray <MTLArgument *> *fragmentArguments;
+@property (nullable, readonly) NSArray <MTLArgument *> *tileArguments NS_AVAILABLE_IOS(11_0);
 @end
 
 NS_CLASS_AVAILABLE(10_11, 8_0)
@@ -189,9 +190,32 @@
 @property (nullable, readonly) NSString *label;
 @property (readonly) id <MTLDevice> device;
 
+/*!
+ @property maxTotalThreadsPerThreadgroup
+ @abstract The maximum total number of threads that can be in a single threadgroup.
+ */
+@property (readonly) NSUInteger maxTotalThreadsPerThreadgroup NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @property threadgroupSizeMatchesTileSize
+ @abstract Returns true when the pipeline state requires a threadgroup size equal to the tile size
+ */
+@property (readonly) BOOL threadgroupSizeMatchesTileSize NS_AVAILABLE_IOS(11_0);
 
 
 
+/*!
+ @property imageblockSampleLength
+ @brief Returns imageblock memory length used by a single sample when rendered using this pipeline.
+ */
+@property (readonly) NSUInteger imageblockSampleLength NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method imageblockMemoryLengthForDimensions:sampleCount:
+ @brief Returns imageblock memory length for given image block dimensions. Dimensions must be valid tile dimensions.
+ */
+- (NSUInteger)imageblockMemoryLengthForDimensions:(MTLSize)imageblockDimensions NS_AVAILABLE_IOS(11_0);
+
 @end
 
 NS_CLASS_AVAILABLE(10_11, 8_0)
@@ -206,5 +230,60 @@
 @end
 
 
+NS_CLASS_AVAILABLE_IOS(11_0)
+@interface MTLTileRenderPipelineColorAttachmentDescriptor : NSObject <NSCopying>
+
+/*! Pixel format.  Defaults to MTLPixelFormatInvalid */
+@property (nonatomic) MTLPixelFormat pixelFormat;
+
+@end
+
+NS_CLASS_AVAILABLE_IOS(11_0)
+@interface MTLTileRenderPipelineColorAttachmentDescriptorArray : NSObject
+
+/* Individual tile attachment state access */
+- (MTLTileRenderPipelineColorAttachmentDescriptor*)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
+
+/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
+- (void)setObject:(MTLTileRenderPipelineColorAttachmentDescriptor*)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
+
+@end
+
+NS_CLASS_AVAILABLE_IOS(11_0)
+@interface MTLTileRenderPipelineDescriptor : NSObject <NSCopying>
+
+/*!
+ @property label:
+ @abstract The descriptor label.
+ */
+@property (copy, nonatomic) NSString *label;
+
+/*!
+ @property tileFunction:
+ @abstract  The kernel or fragment function that serves as the tile shader for this pipeline.
+ @discussion Both kernel-based and fragment-based tile pipelines dispatches will barrier against previous
+ draws and other dispatches. Kernel-based pipelines will wait until all prior access to the tile completes.
+ Fragment-based pipelines will only wait until all prior access to the fragment's location completes.
+ */
+@property (readwrite, nonatomic, strong) id <MTLFunction> tileFunction;
+
+/* Rasterization and visibility state */
+@property (readwrite, nonatomic) NSUInteger rasterSampleCount;
+@property (readonly) MTLTileRenderPipelineColorAttachmentDescriptorArray *colorAttachments;
+
+/*!
+ @property threadgroupSizeMatchesTileSize:
+ @abstract Whether all threadgroups associated with this pipeline will cover tiles entirely.
+ @discussion Metal can optimize code generation for this case.
+ */
+@property (readwrite, nonatomic) BOOL threadgroupSizeMatchesTileSize;
+
+@property (readonly) MTLPipelineBufferDescriptorArray *tileBuffers NS_AVAILABLE_IOS(11_0);
+
+- (void)reset;
+
+@end
+
+
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2017-08-08 19:50:58.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2017-08-05 00:31:52.000000000 -0400
@@ -27,7 +27,7 @@
     MTLTextureType2DArray = 3,
     MTLTextureType2DMultisample = 4,
     MTLTextureTypeCube = 5,
-    MTLTextureTypeCubeArray NS_AVAILABLE_MAC(10_11) = 6,
+    MTLTextureTypeCubeArray NS_AVAILABLE(10_11, 11_0) = 6,
     MTLTextureType3D = 7,
 } NS_ENUM_AVAILABLE(10_11, 8_0);
 
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2017-08-08 21:43:44.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2017-08-05 00:31:52.000000000 -0400
@@ -395,6 +395,9 @@
   - Selector: 'computeCommandEncoder'
     SwiftName: makeComputeCommandEncoder()
     MethodKind: Instance
+  - Selector: 'computeCommandEncoderWithParallelExecution'
+    SwiftName: makeComputeCommandEncoderWithParallelExecution()
+    MethodKind: Instance
   - Selector: 'parallelRenderCommandEncoderWithDescriptor:'
     SwiftName: makeParallelRenderCommandEncoder(descriptor:)
     MethodKind: Instance
@@ -503,6 +506,12 @@
   - Selector: 'newRenderPipelineStateWithDescriptor:options:reflection:error:'
     SwiftName: makeRenderPipelineState(descriptor:options:reflection:)
     MethodKind: Instance
+  - Selector: 'newRenderPipelineStateWithTileDescriptor:options:reflection:error:'
+    SwiftName: makeRenderPipelineState(tileDescriptor:options:reflection:)
+    MethodKind: Instance
+  - Selector: 'newRenderPipelineStateWithTileDescriptor:options:completionHandler:'
+    SwiftName: makeRenderPipelineState(tileDescriptor:options:completionHandler:)
+    MethodKind: Instance
   - Selector: 'newComputePipelineStateWithFunction:completionHandler:'
     SwiftName: makeComputePipelineState(function:completionHandler:)
     MethodKind: Instance
@@ -729,6 +738,39 @@
   - Selector: 'setColorStoreActionOptions:atIndex:'
     SwiftName: setColorStoreActionOptions(_:index:)
     MethodKind: Instance
+  - Selector: 'setTileBytes:length:atIndex:'
+    SwiftName: setTileBytes(_:length:index:)
+    MethodKind: Instance
+  - Selector: 'setTileBuffer:offset:atIndex:'
+    SwiftName: setTileBuffer(_:offset:index:)
+    MethodKind: Instance
+  - Selector: 'setTileBufferOffset:atIndex:'
+    SwiftName: setTileBufferOffset(_:index:)
+    MethodKind: Instance
+  - Selector: 'setTileTexture:atIndex:'
+    SwiftName: setTileTexture(_:index:)
+    MethodKind: Instance
+  - Selector: 'setTileSamplerState:atIndex:'
+    SwiftName: setTileSamplerState(_:index:)
+    MethodKind: Instance
+  - Selector: 'setTileSamplerState:lodMinClamp:lodMaxClamp:atIndex:'
+    SwiftName: setTileSamplerState(_:lodMinClamp:lodMaxClamp:index:)
+    MethodKind: Instance
+  - Selector: 'setThreadgroupMemoryLength:offset:atIndex:'
+    SwiftName: setThreadgroupMemoryLength(_:offset:index:)
+    MethodKind: Instance
+  - Selector: 'setTileBuffers:offsets:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'setTileTextures:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'setTileSamplerStates:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'setTileSamplerStates:lodMinClamps:lodMaxClamps:withRange:'
+    MethodKind: Instance
+    SwiftPrivate: true
   - Selector: 'setBlendColorRed:green:blue:alpha:'
     SwiftName: setBlendColor(red:green:blue:alpha:)
     MethodKind: Instance

```