#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/7007

``` diff
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLBlitCommandEncoder.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h
--- /tmp/930-3028/Metal.framework/Headers/MTLBlitCommandEncoder.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2019-09-03 21:30:17.000000000 -0400
@@ -9,6 +9,7 @@
 #import <Metal/MTLDefines.h>
 #import <Metal/MTLTypes.h>
 #import <Metal/MTLCommandEncoder.h>
+#import <Metal/MTLResourceStateCommandEncoder.h>
 #import <Metal/MTLBuffer.h>
 #import <Metal/MTLTexture.h>
 #import <Metal/MTLFence.h>
@@ -158,6 +159,26 @@
 - (void)waitForFence:(id <MTLFence>)fence API_AVAILABLE(macos(10.13), ios(10.0));
 
 
+/*!
+ @method getTextureAccessCounters:region:mipLevel:slice:type:resetCounters:countersBuffer:countersBufferOffset
+ @abstract Copies tile access counters within specified region into provided buffer
+ */
+-(void) getTextureAccessCounters:(id<MTLTexture>)texture
+                          region:(MTLRegion)region
+                        mipLevel:(NSUInteger)mipLevel
+                           slice:(NSUInteger)slice
+                   resetCounters:(BOOL)resetCounters
+                  countersBuffer:(id<MTLBuffer>)countersBuffer
+            countersBufferOffset:(NSUInteger)countersBufferOffset API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
+ @method resetTextureAccessCounters:region:mipLevel:slice:type:
+ @abstract Resets tile access counters within specified region
+ */
+-(void) resetTextureAccessCounters:(id<MTLTexture>)texture
+                            region:(MTLRegion)region
+                          mipLevel:(NSUInteger)mipLevel
+                             slice:(NSUInteger)slice API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 
 
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /tmp/930-3028/Metal.framework/Headers/MTLCommandBuffer.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2019-09-03 21:30:17.000000000 -0400
@@ -19,6 +19,7 @@
 @protocol MTLDrawable;
 @protocol MTLCommandBuffer;
 @protocol MTLEvent;
+@protocol MTLResourceStateCommandEncoder;
 @class MTLRenderPassDescriptor;
 
 /*!
@@ -287,6 +288,7 @@
  */
 - (nullable id <MTLParallelRenderCommandEncoder>)parallelRenderCommandEncoderWithDescriptor:(MTLRenderPassDescriptor *)renderPassDescriptor;
 
+- (nullable id<MTLResourceStateCommandEncoder>) resourceStateCommandEncoder API_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
  @method pushDebugGroup:
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLDevice.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /tmp/930-3028/Metal.framework/Headers/MTLDevice.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-09-03 21:30:23.000000000 -0400
@@ -28,6 +28,9 @@
 @protocol MTLHeap;
 @protocol MTLFence;
 @protocol MTLArgumentEncoder;
+@protocol MTLRasterizationRateMap;
+@class MTLRasterizationRateLayerDescriptor;
+@class MTLRasterizationRateMapDescriptor;
 @class MTLTileRenderPipelineDescriptor;
 @class MTLTilePipelineColorAttachmentDescriptor;
 @class MTLSamplerDescriptor;
@@ -123,6 +126,7 @@
     MTLGPUFamilyApple3 = 1003,
     MTLGPUFamilyApple4 = 1004,
     MTLGPUFamilyApple5 = 1005,
+    MTLGPUFamilyApple6 = 1006,
     
     MTLGPUFamilyMac1 = 2001,
     MTLGPUFamilyMac2 = 2002,
@@ -169,6 +173,15 @@
     MTLArgumentBuffersTier2 = 1,
 } API_AVAILABLE(macos(10.13), ios(11.0));
 
+/*!
+ @enum MTLSparseTextureRegionAlignmentMode
+ @abstract MTLSparseTextureRegionAlignmentMode determines type of alignment used when converting from pixel region to tile region.
+ */
+typedef NS_OPTIONS(NSUInteger, MTLSparseTextureRegionAlignmentMode)
+{
+    MTLSparseTextureRegionAlignmentModeOutward   = 0,
+    MTLSparseTextureRegionAlignmentModeInward = 0x1,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  @abstract Represent a memory size and alignment in bytes.
@@ -646,6 +659,21 @@
 - (nullable id <MTLArgumentEncoder>)newArgumentEncoderWithArguments:(NSArray <MTLArgumentDescriptor *> *)arguments API_AVAILABLE(macos(10.13), ios(11.0));
 
 
+/*!
+ @method supportsRasterizationRateMapWithLayerCount:
+ @abstract Query device for variable rasterization rate support with the given number of layers.
+ @param layerCount The number of layers for which to query device support.
+ @return YES if the device supports creation of rendering using a MTLRasterizationRateMap with the given number of layers.
+ */
+-(BOOL)supportsRasterizationRateMapWithLayerCount:(NSUInteger)layerCount API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
+ @method newRasterizationRateMapWithDescriptor:
+ @abstract Creates a new variable rasterization rate map with the given descriptor.
+ @discussion If '[self supportsRasterizationRateMapWithLayerCount:descriptor.layerCount]' returns NO, or descriptor.screenSize describes an empty region, the result will always be nil.
+ @return A MTLRasterizationRateMap instance that can be used for rendering on this MTLDevice, or nil if the device does not support the combination of parameters stored in the descriptor.
+ */
+-(nullable id<MTLRasterizationRateMap>)newRasterizationRateMapWithDescriptor:(MTLRasterizationRateMapDescriptor*)descriptor API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  * @method newIndirectCommandBufferWithDescriptor:maxCommandCount:options
@@ -680,14 +708,55 @@
 
 //Keep around to keep building
 
+/*!
+ * @method sparseTileSizeWithTextureType:pixelFormat:sampleCount:
+ * @abstract Returns tile size for sparse texture with given type, pixel format and sample count.
+ */
+-(MTLSize) sparseTileSizeWithTextureType:(MTLTextureType)textureType
+                             pixelFormat:(MTLPixelFormat)pixelFormat
+                             sampleCount:(NSUInteger)sampleCount API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
+/*!
+ @property sparseTileSizeInBytes
+ @abstract Returns the number of bytes required to map one sparse texture tile.
+ */
+@property (readonly) NSUInteger sparseTileSizeInBytes API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
+@optional
+/*!
+ * @method convertSparsePixelRegions:toTileRegions:withTileSize:alignmentMode:numRegions:
+ * @abstract Converts regions in pixels to regions in sparse tiles using specified alignment mode.
+   Tile size can be obtained from tileSizeWithTextureType:pixelFormat:sampleCount: method.
+ */
+-(void) convertSparsePixelRegions:(const MTLRegion[_Nonnull])pixelRegions
+                    toTileRegions:(MTLRegion[_Nonnull])tileRegions
+                     withTileSize:(MTLSize)tileSize
+                    alignmentMode:(MTLSparseTextureRegionAlignmentMode)mode
+                       numRegions:(NSUInteger)numRegions API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
+ * @method convertSparseTileRegions:toPixelRegions:withTileSize:numRegions:
+ * @abstract Convertes region in sparse tiles to region in pixels
+   Tile size can be obtained from tileSizeWithTextureType:pixelFormat:sampleCount: method.
+ */
+-(void) convertSparseTileRegions:(const MTLRegion[_Nonnull])tileRegions
+                  toPixelRegions:(MTLRegion[_Nonnull])pixelRegions
+                    withTileSize:(MTLSize)tileSize
+                      numRegions:(NSUInteger)numRegions API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+@required
 
 
 
 @property (readonly) NSUInteger maxBufferLength API_AVAILABLE(macos(10.14), ios(12.0));
 
 
+/*!
+ @property supportsVertexAmplificationCount:
+ @abstract Query device for vertex amplification support.
+ @param count The amplification count to check
+ @return BOOL value. If YES, the device supports vertex amplification with the given count. If NO, the device does not.
+ */
+- (BOOL)supportsVertexAmplificationCount:(NSUInteger)count API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLHeap.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h
--- /tmp/930-3028/Metal.framework/Headers/MTLHeap.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h	2019-09-03 21:26:25.000000000 -0400
@@ -30,6 +30,7 @@
 {
     MTLHeapTypeAutomatic = 0,
     MTLHeapTypePlacement = 1,
+    MTLHeapTypeSparse    = 2,
 } API_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLPixelFormat.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h
--- /tmp/930-3028/Metal.framework/Headers/MTLPixelFormat.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h	2019-09-03 21:30:23.000000000 -0400
@@ -177,6 +177,21 @@
     MTLPixelFormatASTC_12x12_LDR        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 218,
     
     
+    // ASTC HDR (High Dynamic Range) Formats
+    MTLPixelFormatASTC_4x4_HDR          API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 222,
+    MTLPixelFormatASTC_5x4_HDR          API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 223,
+    MTLPixelFormatASTC_5x5_HDR          API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 224,
+    MTLPixelFormatASTC_6x5_HDR          API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 225,
+    MTLPixelFormatASTC_6x6_HDR          API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 226,
+    MTLPixelFormatASTC_8x5_HDR          API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 228,
+    MTLPixelFormatASTC_8x6_HDR          API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 229,
+    MTLPixelFormatASTC_8x8_HDR          API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 230,
+    MTLPixelFormatASTC_10x5_HDR         API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 231,
+    MTLPixelFormatASTC_10x6_HDR         API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 232,
+    MTLPixelFormatASTC_10x8_HDR         API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 233,
+    MTLPixelFormatASTC_10x10_HDR        API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 234,
+    MTLPixelFormatASTC_12x10_HDR        API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 235,
+    MTLPixelFormatASTC_12x12_HDR        API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst) = 236,
     /*!
      @constant MTLPixelFormatGBGR422
      @abstract A pixel format where the red and green channels are subsampled horizontally.  Two pixels are stored in 32 bits, with shared red and blue values, and unique green values.
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLRasterizationRate.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRasterizationRate.h
--- /tmp/930-3028/Metal.framework/Headers/MTLRasterizationRate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRasterizationRate.h	2019-09-03 21:30:23.000000000 -0400
@@ -0,0 +1,308 @@
+//
+//  MTLRasterizationRate.h
+//  Metal
+//
+//  Copyright (c) 2018 Apple, Inc. All rights reserved.
+//
+//  Support for variable rasterization rate
+
+#import <Metal/MTLDevice.h>
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @interface MTLRasterizationRateSampleArray
+ @abstract A helper object for convient access to samples stored in an array.
+ */
+MTL_EXPORT API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst)
+@interface MTLRasterizationRateSampleArray : NSObject
+
+/*!
+ @method objectAtIndexedSubscript:
+ @abstract Retrieves the sample value at the specified index.
+ @return NSNumber instance describing the value of the sample at the specified index, or 0 if the index is out of range.
+ */
+- (NSNumber*)objectAtIndexedSubscript:(NSUInteger)index;
+
+/*!
+ @method setObject:atIndexedSubscript:
+ @abstract Stores a sample value at the specified index.
+ @discussion The value will be converted to a single precision floating point value.
+ */
+- (void)setObject:(NSNumber*)value atIndexedSubscript:(NSUInteger)index;
+@end
+
+/*!
+ @interface MTLRasterizationRateLayerDescriptor
+ @abstract Describes the minimum rasterization rate screen space using two piecewise linear functions.
+ @discussion The two piecewise linear function (PLF) describe the desired rasterization quality on the horizontal and vertical axis separately.
+ Each quality sample in the PLF is stored in an array as single precision floating point value between 0 (lowest quality) and 1 (highest quality).
+ The first sample in the array describes the quality at the top (vertical) or left (horizontal) edge of screen space.
+ The last sample in the array describes the quality at the bottom (vertical) or right (horizontal) edge of screen space.
+ All other samples are spaced equidistant in screen space.
+ MTLRasterizationRateLayerDescriptor instances will be stored inside a MTLRasterizationRateMapDescriptor which in turn is compiled by MTLDevice into a MTLRasterizationRateMap.
+ Because MTLDevice may not support the requested granularity, the provided samples may be rounded up (towards higher quality) during compilation.
+ */
+MTL_EXPORT API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst)
+@interface MTLRasterizationRateLayerDescriptor : NSObject <NSCopying>
+
+/*!
+ @method init
+ @abstract Do not use, instead use initWithNumSamples:
+ */
+- (instancetype)init API_UNAVAILABLE(macos, ios);
+
+/*!
+ @method initWithSampleCount:
+ @abstract Initialize a descriptor for a layer with the given number of quality samples on the horizontal and vertical axis.
+ @param sampleCount The width and height components are the number of samples on the horizontal and vertical axis respectively. The depth component is ignored.
+ @discussion All values are initialized to zero.
+ */
+- (instancetype)initWithSampleCount:(MTLSize)sampleCount NS_DESIGNATED_INITIALIZER;
+
+/*!
+ @method initWithSampleCount:horizontal:vertical:
+ @abstract Initialize a descriptor for a layer with the given number of quality samples on the horizontal and vertical axis.
+ @param sampleCount The width and height components are the number of samples on the horizontal and vertical axis respectively. The depth component is ignored.
+ @param horizontal The initial sample values on the horizontal axis. Must point to an array of sampleCount.width elements, of which the values will be copied into the MTLRasterizationRateLayerDescriptor.
+ @param vertical The initial sample values on the vertical axis. Must point to an array of sampleCount.height elements, of which the values will be copied into the MTLRasterizationRateLayerDescriptor.
+ @discussion Use initWithSampleCount: to initialize with zeroes instead.
+ */
+- (instancetype)initWithSampleCount:(MTLSize)sampleCount horizontal:(const float *)horizontal vertical:(const float *)vertical;
+
+/*!
+ @property sampleCount
+ @return The number of quality samples that this descriptor contains, for the horizontal and vertical axis. The depth component of the returned MTLSize is always 0.
+ */
+@property (readonly, nonatomic) MTLSize sampleCount;
+
+/*!
+ @property horizontalSampleStorage
+ @abstract Provide direct access to the quality samples stored in the descriptor.
+ @return Pointer to the (mutable) storage array for samples on the horizontal axis.
+ @discussion The returned pointer points to the first element of an array of sampleCount.width elements.
+ */
+@property (readonly, nonatomic) float* horizontalSampleStorage;
+
+/*!
+ @property verticalSampleStorage
+ @abstract Provide direct access to the quality samples stored in the descriptor.
+ @return Pointer to the (mutable) storage array for samples on the vertical axis.
+ @discussion The returned pointer points to the first element of an array of sampleCount.height elements.
+ */
+@property (readonly, nonatomic) float* verticalSampleStorage;
+
+/*!
+ @property horizontal
+ @abstract Provide convenient bounds-checked access to the quality samples stored in the descriptor.
+ @return Returns a syntactic sugar helper to get or set sample values on the horizontal axis.
+ */
+@property (readonly, nonatomic) MTLRasterizationRateSampleArray* horizontal;
+
+/*!
+ @property vertical
+ @abstract Provide convenient bounds-checked access to the quality samples stored in the descriptor.
+ @return Returns a syntactic sugar helper to get or set sample values on the vertical axis.
+ */
+@property (readonly, nonatomic) MTLRasterizationRateSampleArray* vertical;
+@end
+
+/*!
+ @interface MTLRasterizationRateLayerArray
+ @abstract Mutable array of MTLRasterizationRateLayerDescriptor
+ */
+MTL_EXPORT API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst)
+@interface MTLRasterizationRateLayerArray : NSObject
+
+/*!
+ @method objectAtIndexedSubscript:
+ @return The MTLRasterizationRateLayerDescriptor instance for the given layerIndex, or nil if no instance hasn't been set for this index.
+ @discussion Use setObject:atIndexedSubscript: to set the layer
+ */
+- (MTLRasterizationRateLayerDescriptor* _Nullable)objectAtIndexedSubscript:(NSUInteger)layerIndex;
+
+/*!
+ @method setObject:atIndexedSubscript:
+ @abstract Sets the MTLRasterizationRateLayerDescriptor instance for the given layerIndex.
+ @discussion The previous instance at this index will be overwritten.
+ */
+- (void)setObject:(MTLRasterizationRateLayerDescriptor* _Nullable)layer atIndexedSubscript:(NSUInteger)layerIndex;
+
+@end
+
+/*!
+ @interface MTLRasterizationRateMapDescriptor
+ @abstract Describes a MTLRasterizationRateMap containing an arbitrary number of MTLRasterizationRateLayerDescriptor instances.
+ @discussion An MTLRasterizationRateMapDescriptor is compiled into an MTLRasterizationRateMap using MTLDevice.
+ */
+MTL_EXPORT API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst)
+@interface MTLRasterizationRateMapDescriptor : NSObject <NSCopying>
+
+/*!
+ @method rasterizationRateMapDescriptorWithScreenSize:
+ @abstract Convenience descriptor creation function without layers
+ @param screenSize The dimensions, in screen space pixels, of the region where variable rasterization is applied. The depth component of MTLSize is ignored.
+ @return A descriptor containing no layers. Add or remove layers using setObject:atIndexedSubscript:.
+ */
++ (MTLRasterizationRateMapDescriptor*)rasterizationRateMapDescriptorWithScreenSize:(MTLSize)screenSize;
+
+/*!
+ @method rasterizationRateMapDescriptorWithScreenSize:layer:
+ @abstract Convenience descriptor creation function for a single layer.
+ @param screenSize The dimensions, in screen space pixels, of the region where variable rasterization is applied. The depth component of MTLSize is ignored.
+ @param layer The single layer describing how the rasterization rate varies in screen space
+ @return A descriptor containing a single layer. Add or remove layers using setObject:atIndexedSubscript:.
+ */
++ (MTLRasterizationRateMapDescriptor*)rasterizationRateMapDescriptorWithScreenSize:(MTLSize)screenSize layer:(MTLRasterizationRateLayerDescriptor * _Nonnull)layer;
+
+/*!
+ @method rasterizationRateMapDescriptorWithScreenSize:layerCount:layers:
+ @abstract Convenience descriptor creation function for an arbitrary amount of layers stored in a C-array.
+ @param screenSize The dimensions, in screen space pixels, of the region where variable rasterization is applied. The depth component of MTLSize is ignored.
+ @param layerCount The number of layers in the descriptor.
+ @param layers An array of pointers to layer descriptors. The array must contain layerCount non-null pointers to MTLRasterizationRateLayerDescriptor instances.
+ @return A descriptor containing all the specified layers. Add or remove layers using setObject:atIndexedSubscript:.
+ @discussion The function copies the array of pointers internally, the caller need not keep the array alive after creating the descriptor.
+ */
++ (MTLRasterizationRateMapDescriptor*)rasterizationRateMapDescriptorWithScreenSize:(MTLSize)screenSize layerCount:(NSUInteger)layerCount layers:(MTLRasterizationRateLayerDescriptor * const  _Nonnull * _Nonnull)layers;
+
+/*!
+ @method layerAtIndex:
+ @return The MTLRasterizationRateLayerDescriptor instance for the given layerIndex, or nil if no instance hasn't been set for this index.
+ @discussion Use setLayer:atIndex: to add or set the layer.
+ Identical to "layers[layerIndex]".
+ */
+- (MTLRasterizationRateLayerDescriptor* _Nullable)layerAtIndex:(NSUInteger)layerIndex;
+
+/*!
+ @method setLayer:atIndex:
+ @abstract Sets the MTLRasterizationRateLayerDescriptor instance for the given layerIndex.
+ @discussion The previous instance at the index, if any, will be overwritten.
+ Set nil to an index to remove the layer at that index from the descriptor.
+ Identical to "layers[layerIndex] = layer".
+ */
+- (void)setLayer:(MTLRasterizationRateLayerDescriptor* _Nullable)layer atIndex:(NSUInteger)layerIndex;
+
+/*!
+ @property layers
+ @return A modifiable array of layers
+ @discussion Accesses the layers currently stored in the descriptor.
+ Syntactic sugar around "layerAtIndex:" and "setLayer:atIndex:"
+ */
+@property (nonatomic, readonly) MTLRasterizationRateLayerArray* layers;
+
+/*!
+ @property screenSize
+ @return The dimensions, in screen space pixels, of the region where variable rasterization is applied.
+ @discussion The region always has its origin at [0, 0].
+ The depth component of MTLSize is ignored.
+ */
+@property (nonatomic) MTLSize screenSize;
+
+/*!
+ @property label
+ @abstract A string to help identify this object.
+ @discussion The default value is nil.
+ */
+@property (nullable, copy, nonatomic) NSString* label;
+
+/*!
+ @property layerCount
+ @return The number of subsequent non-nil layer instances stored in the descriptor, starting at index 0.
+ @discussion This property is modified by setting new layer instances using setLayer:atIndex: or assigning to layers[X]
+ */
+@property (nonatomic, readonly) NSUInteger layerCount;
+
+@end
+
+/*!
+ @protocol MTLRasterizationRateMap
+ @abstract Compiled read-only object that determines how variable rasterization rate is applied when rendering.
+ @discussion A variable rasterization rate map is compiled by MTLDevice from a MTLRasterizationRateMapDescriptor containing one or more MTLRasterizationRateLayerDescriptor.
+ During compilation, the quality samples provided in the MTLRasterizationRateLayerDescriptor may be rounded up to the nearest supported value or granularity, depending on hardware support.
+ However, the compilation will never round values down, so the actual rasterization will always happen at a quality level matching or exceeding the provided quality samples.
+ During rasterization using the MTLRasterizationRateMap the screen space rendering is stored in a smaller area of the framebuffer, such that lower quality regions will not occupy as many texels as higher quality regions.
+ The quality will never exceed 1:1 in any region of screen space.
+ Because a smaller area of the framebuffer is populated, less fragment shader invocations are required to render content, and less bandwidth is consumed to store the shaded values.
+ Use a rasterization rate map to reduce rendering quality in less-important or less-sampled regions of the framebuffer, such as the periphery of a VR/AR display or a far-away cascade of a shadow map.
+ */
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst)
+@protocol MTLRasterizationRateMap <NSObject>
+
+/*!
+ @property device
+ @return The device on which the rasterization rate map was created
+ */
+@property (readonly) id<MTLDevice> device;
+
+/*!
+ @property label
+ @abstract A string to help identify this object.
+ */
+@property (nullable, readonly) NSString *label;
+
+/*!
+ @property screenSize
+ @return The dimensions, in screen space pixels, of the region where variable rasterization is applied.
+ @discussion The region always has its origin at [0, 0].
+ The depth component of the returned MTLSize is always 0.
+ */
+@property (readonly) MTLSize screenSize;
+
+/*!
+ @property physicalGranularity
+ @return The granularity, in physical pixels, at which variable rasterization rate varies.
+ @discussion Rendering algorithms that use binning or tiling in screen space may want to determine the screen space bin size using this value.
+ The depth component of the returned MTLSize is always 0.
+ */
+@property (readonly) MTLSize physicalGranularity;
+
+/*!
+ @property layerCount
+ @return The number of different configured layers in the rasterization map.
+ @discussion Different render-target layers may target different variable rasterization configurations.
+ The rasterization rate layer for a primitive is selected on the [[render_target_layer_index]].
+ */
+@property (readonly) NSUInteger layerCount;
+
+/*!
+ @property parameterBufferSizeAndAlign
+ @abstract Returns the size and alignment requirements of the parameter buffer for this rate map.
+ @discussion The parameter data can be copied into a buffer with this size and alignment using copyParameterDataToBuffer:offset:
+ */
+@property (readonly) MTLSizeAndAlign parameterBufferSizeAndAlign;
+
+/*!
+ @method copyParameterDataToBuffer:offset:
+ @abstract Copy the parameter data into the provided buffer at the provided offset.
+ @discussion The buffer must have storageMode MTLStorageModeShared, and a size of at least parameterBufferSizeAndAlign.size + offset.
+ The specified offset must be a multiple of parameterBufferSize.align.
+ The buffer can be bound to a shader stage to map screen space to physical fragment space, or vice versa.
+ */
+- (void)copyParameterDataToBuffer:(id<MTLBuffer>)buffer offset:(NSUInteger)offset;
+
+/*!
+ @method getPhysicalSizeForLayer:
+ @abstract The dimensions, in physical fragments, of the area in the render target where variable rasterization is applied
+ @discussion Different configured layers may have a different rasterization rate and may have different size after rendering.
+ The rasterization rate layer for a primitive is selected on the [[render_target_layer_index]].
+ */
+- (MTLSize)physicalSizeForLayer:(NSUInteger)layerIndex;
+
+/*!
+ @method mapScreenToPhysicalCoordinates:forLayer:
+ @abstract Computes where an offset relative to the top-left of screen space, in screen space pixels, would end up in the framebuffer, in physical fragments.
+ The returned value is less-or-equal the input value because the rasterization quality never exceeds 1:1 in any region.
+ */
+- (MTLCoordinate2D)mapScreenToPhysicalCoordinates:(MTLCoordinate2D)screenCoordinates
+                                         forLayer:(NSUInteger)layerIndex;
+
+/*!
+ @method mapPhysicalToScreenCoordinates:forLayer:
+ @abstract Computes where an offset relative to the top-left of the framebuffer, in physical pixels, would end up in screen space, in screen space pixels.
+ The returned value is greater-or-equal the input value because the rasterization quality never exceeds 1:1 in any region.
+ */
+- (MTLCoordinate2D)mapPhysicalToScreenCoordinates:(MTLCoordinate2D)physicalCoordinates
+                                         forLayer:(NSUInteger)layerIndex;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLRenderCommandEncoder.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h
--- /tmp/930-3028/Metal.framework/Headers/MTLRenderCommandEncoder.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2019-09-03 21:30:17.000000000 -0400
@@ -83,6 +83,10 @@
     uint32_t baseInstance;
 } MTLDrawIndexedPrimitivesIndirectArguments;
 
+typedef struct {
+    uint32_t viewportArrayIndexOffset;
+    uint32_t renderTargetArrayIndexOffset;
+} MTLVertexAmplificationViewMapping API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 typedef struct {
     uint32_t patchCount;
@@ -209,6 +213,14 @@
  */
 - (void)setFrontFacingWinding:(MTLWinding)frontFacingWinding;
 
+/*!
+ @method setVertexAmplificationCount:
+ @brief Specifies the vertex amplification count and associated view mappings for each amplification ID.
+ @param count the amplification count. The maximum value is currently 2.
+ @param viewMappings an array of mapping elements.
+ @discussion Each mapping element describes how to route the corresponding amplification ID to a specific viewport and render target array index by using offsets from the base array index provided by the [[render_target_array_index]] and/or [[viewport_array_index]] output attributes in the vertex shader. This allows a modicum of programmability for each amplified vertex to be routed to a different [[render_target_array_index]] and [[viewport_array_index]] even though these attribytes cannot be amplified themselves.
+ */
+- (void)setVertexAmplificationCount:(NSUInteger)count viewMappings:(nullable const MTLVertexAmplificationViewMapping *)viewMappings API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  @method setCullMode:
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLRenderPass.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h
--- /tmp/930-3028/Metal.framework/Headers/MTLRenderPass.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2019-09-03 21:30:17.000000000 -0400
@@ -10,6 +10,7 @@
 
 
 
+@protocol MTLRasterizationRateMap;
 
 #import <Metal/MTLTypes.h>
 
@@ -313,6 +314,12 @@
 - (NSUInteger)getSamplePositions:(MTLSamplePosition * _Nullable)positions count:(NSUInteger)count API_AVAILABLE(macos(10.13), ios(11.0));
 
 
+/*!
+ @property rasterizationRateMap
+ @abstract The variable rasterization rate map to use when rendering this pass, or nil to not use variable rasterization rate.
+ @discussion The default value is nil. Enabling variable rasterization rate allows for decreasing the rasterization rate in unimportant regions of screen space.
+ */
+@property (nullable, nonatomic, strong) id<MTLRasterizationRateMap> rasterizationRateMap API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 
 @end
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLRenderPipeline.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h
--- /tmp/930-3028/Metal.framework/Headers/MTLRenderPipeline.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2019-09-03 21:30:23.000000000 -0400
@@ -151,6 +151,7 @@
 @property (readwrite, nonatomic, getter = isRasterizationEnabled) BOOL rasterizationEnabled;
 
 
+@property (readwrite, nonatomic) NSUInteger maxVertexAmplificationCount API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 @property (readonly) MTLRenderPipelineColorAttachmentDescriptorArray *colorAttachments;
 
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLResourceStateCommandEncoder.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h
--- /tmp/930-3028/Metal.framework/Headers/MTLResourceStateCommandEncoder.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h	2019-09-03 21:30:23.000000000 -0400
@@ -0,0 +1,124 @@
+//
+//  MTLResourceStateCommandEncoder.h
+//  Metal
+//
+//  Created by kpiddington on 9/7/18.
+//  Copyright © 2018 Apple, Inc. All rights reserved.
+
+
+#import <Foundation/Foundation.h>
+#import <Metal/MTLDefines.h>
+#import <Metal/MTLTypes.h>
+#import <Metal/MTLCommandEncoder.h>
+#import <Metal/MTLTexture.h>
+#import <Metal/MTLFence.h>
+
+NS_ASSUME_NONNULL_BEGIN
+/*!
+ @header MTLResourceStateCommandEncoder
+ @discussion Header file for MTLResourceStateCommandEncoder
+ */
+
+
+/*!
+ @enum MTLSparseTextureMappingMode
+ @abstract Type of mapping operation for sparse texture
+ */
+typedef NS_OPTIONS(NSUInteger, MTLSparseTextureMappingMode)
+{
+    MTLSparseTextureMappingModeMap= 0,
+    MTLSparseTextureMappingModeUnmap = 0x1,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
+ @enum MTLMapIndirectArguments
+ @abstract Structure describing indirect mapping region.
+ Correct layout of indirect mapping buffer:
+ 
+ uint32_t numMappings;
+ MTLMapIndirectArguments mappings[numMappings];
+ 
+ */
+typedef struct {
+    uint32_t regionOriginX;
+    uint32_t regionOriginY;
+    uint32_t regionOriginZ;
+    uint32_t regionSizeWidth;
+    uint32_t regionSizeHeight;
+    uint32_t regionSizeDepth;
+    uint32_t mipMapLevel;
+    uint32_t sliceId;
+} MTLMapIndirectArguments;
+
+API_AVAILABLE(macos(10.15), ios(13.0))
+@protocol MTLResourceStateCommandEncoder <MTLCommandEncoder>
+
+
+/*!
+ @method updateTextureMappings:regions:mipLevels:slices:numRegions:mode:
+ @abstract Updates multiple regions within a sparse texture.
+ */
+-(void) updateTextureMappings:(id<MTLTexture>) texture
+                         mode:(const MTLSparseTextureMappingMode)mode
+                      regions:(const MTLRegion[_Nonnull])regions
+                    mipLevels:(const NSUInteger[_Nonnull])mipLevels
+                       slices:(const NSUInteger[_Nonnull])slices
+                   numRegions:(NSUInteger)numRegions API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
+ @method updateTextureMapping:region:mipLevel:slice:mode:
+ @abstract Updates mapping for given sparse texture
+ */
+-(void) updateTextureMapping:(id<MTLTexture>) texture
+                        mode:(const MTLSparseTextureMappingMode)mode
+                      region:(const MTLRegion)region
+                    mipLevel:(const NSUInteger)mipLevel
+                       slice:(const NSUInteger)slice API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
+ @method updateTextureMapping:indirectBuffer:indirectBufferOffset:
+ @abstract Updates mapping for given sparse texture. Updates are driven via a MTLBuffer with the structure format defined by MTLMapIndirectBufferFormat:
+ @TODO: Should we expose these in the header for CPU generation?
+  struct {
+      uint32_t regionOriginX;
+      uint32_t regionOriginY;
+      uint32_t regionOriginZ;
+      uint32_t regionSizeWidth;
+      uint32_t regionSizeHeight;
+      uint32_t regionSizeDepth;
+      uint32_t mipMapLevel;
+      uint32_t sliceId;
+  } MTLMapIndirectArguments;
+  
+  struct MTLMapIndirectBufferFormat{
+      uint32_t numMappings;
+      MTLMapIndirectArguments mappings[numMappings]; 
+  }
+
+ */
+-(void) updateTextureMapping:(id<MTLTexture>) texture
+                        mode:(const MTLSparseTextureMappingMode)mode
+              indirectBuffer:(id<MTLBuffer>)indirectBuffer
+        indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
+ @method updateFence:
+ @abstract Update the fence to capture all GPU work so far enqueued by this encoder.
+ @discussion The fence is updated at kernel submission to maintain global order and prevent deadlock.
+ Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
+ */
+- (void)updateFence:(id <MTLFence>)fence API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
+ @method waitForFence:
+ @abstract Prevent further GPU work until the fence is reached.
+ @discussion The fence is evaluated at kernel submision to maintain global order and prevent deadlock.
+ Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
+ */
+- (void)waitForFence:(id <MTLFence>)fence API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+
+
+@end
+NS_ASSUME_NONNULL_END
+
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLTexture.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h
--- /tmp/930-3028/Metal.framework/Headers/MTLTexture.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2019-09-03 21:30:23.000000000 -0400
@@ -373,6 +373,21 @@
 
 
 /*!
+ @property firstMipmapInTail
+ @abstract For sparse textures this property returns index of first mipmap that is packed in tail.
+ Mapping this mipmap level will map all subsequent mipmap levels.
+ */
+@property (readonly) NSUInteger firstMipmapInTail API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
+ @property tailSizeInBytes
+ @abstract Amount of memory in bytes required to map sparse texture tail.
+ */
+@property (readonly) NSUInteger tailSizeInBytes API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+@property (readonly) BOOL isSparse API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/*!
  @property allowGPUOptimizedContents
  @abstract Allow GPU-optimization for the contents texture. The default value is true.
  @discussion Useful for opting-out of GPU-optimization when implicit optimization (e.g. RT writes) is regressing CPU-read-back performance. See the documentation for optimizeContentsForGPUAccess: and optimizeContentsForCPUAccess: APIs.
diff -ruN /tmp/930-3028/Metal.framework/Headers/MTLTypes.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTypes.h
--- /tmp/930-3028/Metal.framework/Headers/MTLTypes.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTypes.h	2019-09-03 21:29:38.000000000 -0400
@@ -86,3 +86,19 @@
     return position;
 }
 
+/*!
+ @typedef MTLCoordinate2D
+ @abstract A floating point coordinate in an abstract 2D space.
+ Refer to location of use for concrete information on the space in which the coordinate exists.
+ */
+typedef MTLSamplePosition MTLCoordinate2D;
+
+/*!
+ @function MTLCoordinate2DMake
+ @abstract Convenience function to create a 2D coordinate from 2 values.
+ */
+MTL_INLINE MTLCoordinate2D MTLCoordinate2DMake(float x, float y)
+{
+    MTLCoordinate2D result = {x, y};
+    return result;
+} 
diff -ruN /tmp/930-3028/Metal.framework/Headers/Metal.apinotes /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /tmp/930-3028/Metal.framework/Headers/Metal.apinotes	2019-07-31 00:05:32.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2019-08-06 00:35:54.000000000 -0400
@@ -216,6 +216,34 @@
   SwiftName: astc_12x10_ldr
 - Name: MTLPixelFormatASTC_12x12_LDR
   SwiftName: astc_12x12_ldr
+- Name: MTLPixelFormatASTC_4x4_HDR          
+  SwiftName: astc_4x4_hdr
+- Name: MTLPixelFormatASTC_5x4_HDR          
+  SwiftName: astc_5x4_hdr
+- Name: MTLPixelFormatASTC_5x5_HDR          
+  SwiftName: astc_5x6_hdr
+- Name: MTLPixelFormatASTC_6x5_HDR          
+  SwiftName: astc_6x5_hdr
+- Name: MTLPixelFormatASTC_6x6_HDR          
+  SwiftName: astc_6x5_hdr
+- Name: MTLPixelFormatASTC_8x5_HDR          
+  SwiftName: astc_8x5_hdr
+- Name: MTLPixelFormatASTC_8x6_HDR          
+  SwiftName: astc_8x6_hdr
+- Name: MTLPixelFormatASTC_8x8_HDR          
+  SwiftName: astc_8x8_hdr
+- Name: MTLPixelFormatASTC_10x5_HDR         
+  SwiftName: astc_10x5_hdr
+- Name: MTLPixelFormatASTC_10x6_HDR         
+  SwiftName: astc_10x6_hdr
+- Name: MTLPixelFormatASTC_10x8_HDR         
+  SwiftName: astc_10x8_hdr
+- Name: MTLPixelFormatASTC_10x10_HDR        
+  SwiftName: astc_10x10_hdr
+- Name: MTLPixelFormatASTC_12x10_HDR        
+  SwiftName: astc_12x10_hdr
+- Name: MTLPixelFormatASTC_12x12_HDR        
+  SwiftName: astc_12x12_hdr
 - Name: MTLTessellationControlPointIndexTypeUInt16
   SwiftName: uint16
 - Name: MTLTessellationControlPointIndexTypeUInt32
@@ -360,6 +388,37 @@
   - Selector: 'getSamplePositions:count:'
     MethodKind: Instance
     SwiftPrivate: true
+- Name: MTLRasterizationRateMapDescriptor
+  Methods:
+  - Selector: 'rasterizationRateMapDescriptorWithScreenSize:layerCount:layers:'
+    MethodKind: Class
+    SwiftPrivate: true
+  - Selector: 'rasterizationRateMapDescriptorWithScreenSize:layer:'
+    MethodKind: Class
+    SwiftPrivate: true
+  - Selector: 'rasterizationRateMapDescriptorWithScreenSize:'
+    MethodKind: Class
+    SwiftPrivate: true
+- Name: MTLRasterizationRateLayerDescriptor
+  Methods:
+  - Selector: 'initWithSampleCount:horizontal:vertical:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  Properties:
+  - Name: 'horizontalSampleStorage'
+    PropertyKind: Instance
+    SwiftPrivate: true
+  - Name: 'verticalSampleStorage'
+    PropertyKind: Instance
+    SwiftPrivate: true
+- Name: MTLRasterizationRateSampleArray
+  Methods:
+  - Selector: 'objectAtIndexedSubscript:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'setObject:atIndexedSubscript:'
+    MethodKind: Instance
+    SwiftPrivate: true
 Protocols:
 - Name: MTLBlitCommandEncoder
   Methods:
@@ -633,6 +692,12 @@
   - Selector: 'newIndirectCommandBufferWithDescriptor:maxCommandCount:options:'
     SwiftName: makeIndirectCommandBuffer(descriptor:maxCommandCount:options:)
     MethodKind: Instance
+  - Selector: 'newRasterizationRateMapWithDescriptor:'
+    MethodKind: Instance
+    SwiftName: makeRasterizationRateMap(descriptor:)
+  - Selector: 'supportsRasterizationRateMapWithLayerCount:'
+    MethodKind: Instance
+    SwiftName: supportsRasterizationRateMap(layerCount:)
 - Name: MTLDrawable
   Methods:
   - Selector: 'presentAtTime:'
@@ -734,6 +799,24 @@
   - Selector: 'setColorStoreActionOptions:atIndex:'
     SwiftName: setColorStoreActionOptions(_:index:)
     MethodKind: Instance
+- Name: MTLRasterizationRateMap
+  Properties:
+  - Name: 'parameterBufferSizeAndAlign'
+    PropertyKind: Instance
+    SwiftName: parameterDataSizeAndAlign
+  Methods:
+  - Selector: 'copyParameterDataToBuffer:offset:'
+    MethodKind: Instance
+    SwiftName: copyParameterData(buffer:offset:)
+  - Selector: 'physicalSizeForLayer:'
+    MethodKind: Instance
+    SwiftName: physicalSize(layer:)
+  - Selector: 'mapScreenToPhysicalCoordinates:forLayer:'
+    MethodKind: Instance
+    SwiftName: physicalCoordinates(screenCoordinates:layer:)
+  - Selector: 'mapPhysicalToScreenCoordinates:forLayer:'
+    MethodKind: Instance
+    SwiftName: screenCoordinates(physicalCoordinates:layer:)
 - Name: MTLRenderCommandEncoder
   Methods:
   - Selector: 'setViewports:count:'
diff -ruN /tmp/930-3028/Metal.framework/Headers/Metal.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h
--- /tmp/930-3028/Metal.framework/Headers/Metal.h	2019-09-10 16:29:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h	2019-09-03 21:29:39.000000000 -0400
@@ -33,3 +33,5 @@
 #import <Metal/MTLIndirectCommandEncoder.h>
 #import <Metal/MTLFence.h>
 #import <Metal/MTLEvent.h>
+#import <Metal/MTLResourceStateCommandEncoder.h>
+#import <Metal/MTLRasterizationRate.h>

```