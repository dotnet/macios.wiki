#Metal.framework
## Alex [WIP]

To be commited:
https://github.com/dalexsoto/xamarin-macios/commit/4419c737ffdb97130d5233c40e125035cfbff7f5


``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2019-11-07 12:17:23.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2020-02-03 03:28:45.000000000 -0500
@@ -202,6 +202,15 @@
 */
 - (void)presentDrawable:(id <MTLDrawable>)drawable atTime:(CFTimeInterval)presentationTime;
 
+/*!
+ @method presentDrawable:afterMinimumDuration:
+ @abstract Add a drawable present for a specific host time that allows previous frame to be on screen for at least duration time.
+ @param drawable The drawable to be presented
+ @param duration The minimum time that previous frame should be displayed. The time is double preceision floating point in the unit of seconds.
+ @discussion The difference of this API versus presentDrawable:atTime is that this API defers calculation of the presentation time until the previous frame's actual presentation time is known, thus to be able to maintain a more consistent and stable frame time. This also provides an easy way to set frame rate.
+    The submission thread will be lock stepped with present call been serviced by window server 
+ */
+- (void)presentDrawable:(id <MTLDrawable>)drawable afterMinimumDuration:(CFTimeInterval)duration API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
 
 /*!
  @method waitUntilScheduled
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-11-07 12:17:23.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-02-03 03:28:45.000000000 -0500
@@ -29,6 +29,9 @@
 @protocol MTLHeap;
 @protocol MTLFence;
 @protocol MTLArgumentEncoder;
+@protocol MTLRasterizationRateMap;
+@class MTLRasterizationRateLayerDescriptor;
+@class MTLRasterizationRateMapDescriptor;
 @class MTLSamplerDescriptor;
 @class MTLRenderPipelineColorAttachmentDescriptor;
 @class MTLDepthStencilDescriptor;
@@ -715,6 +718,21 @@
 - (nullable id <MTLArgumentEncoder>)newArgumentEncoderWithArguments:(NSArray <MTLArgumentDescriptor *> *)arguments API_AVAILABLE(macos(10.13), ios(11.0));
 
 
+/*!
+ @method supportsRasterizationRateMapWithLayerCount:
+ @abstract Query device for variable rasterization rate support with the given number of layers.
+ @param layerCount The number of layers for which to query device support.
+ @return YES if the device supports creation of rendering using a MTLRasterizationRateMap with the given number of layers.
+ */
+-(BOOL)supportsRasterizationRateMapWithLayerCount:(NSUInteger)layerCount API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4));
+
+/*!
+ @method newRasterizationRateMapWithDescriptor:
+ @abstract Creates a new variable rasterization rate map with the given descriptor.
+ @discussion If '[self supportsRasterizationRateMapWithLayerCount:descriptor.layerCount]' returns NO, or descriptor.screenSize describes an empty region, the result will always be nil.
+ @return A MTLRasterizationRateMap instance that can be used for rendering on this MTLDevice, or nil if the device does not support the combination of parameters stored in the descriptor.
+ */
+-(nullable id<MTLRasterizationRateMap>)newRasterizationRateMapWithDescriptor:(MTLRasterizationRateMapDescriptor*)descriptor API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4));
 
 /*!
  * @method newIndirectCommandBufferWithDescriptor:maxCommandCount:options
@@ -804,6 +822,13 @@
            gpuTimestamp:(NSUInteger *)gpuTimestamp
     API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
+/*!
+ @property supportsVertexAmplificationCount:
+ @abstract Query device for vertex amplification support.
+ @param count The amplification count to check
+ @return BOOL value. If YES, the device supports vertex amplification with the given count. If NO, the device does not.
+ */
+- (BOOL)supportsVertexAmplificationCount:(NSUInteger)count API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4));
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h	2019-10-17 19:48:47.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h	2020-02-03 03:28:45.000000000 -0500
@@ -31,6 +31,32 @@
 /* Present this drawable at the given host time */
 - (void)presentAtTime:(CFTimeInterval)presentationTime;
 
+/*!
+ @method presentAfterMinimumDuration
+ @abstract Present this drawable while setting a minimum duration in seconds before allowing this drawable to appear on the display.
+ @param duration Duration in seconds before this drawable is allowed to appear on the display
+ */
+- (void)presentAfterMinimumDuration:(CFTimeInterval)duration API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
+
+/*!
+ @method addPresentedHandler
+ @abstract Add a block to be called when this drawable is presented on screen.
+ */
+- (void)addPresentedHandler:(MTLDrawablePresentedHandler)block API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
+
+/*!
+ @property presentedTime
+ @abstract The host time that this drawable was presented on screen.
+ @discussion Returns 0 if a frame has not been presented or has been skipped.
+ */
+@property(nonatomic, readonly) CFTimeInterval presentedTime API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
+
+/*!
+ @property drawableID
+ @abstract The monotonically incremented ID for all MTLDrawable objects created from the same CAMetalLayer object.
+  @discussion The value starts from 0.
+*/
+@property (nonatomic, readonly) NSUInteger drawableID API_AVAILABLE(macos(10.15.4), ios(10.3), macCatalyst(13.4));
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRasterizationRate.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRasterizationRate.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRasterizationRate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRasterizationRate.h	2020-02-03 03:28:45.000000000 -0500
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
+MTL_EXPORT API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4))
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
+MTL_EXPORT API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4))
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
+MTL_EXPORT API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4))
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
+MTL_EXPORT API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4))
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
+API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4))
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
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2019-11-07 12:17:23.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2020-02-03 03:28:45.000000000 -0500
@@ -83,6 +83,10 @@
     uint32_t baseInstance;
 } MTLDrawIndexedPrimitivesIndirectArguments;
 
+typedef struct {
+    uint32_t viewportArrayIndexOffset;
+    uint32_t renderTargetArrayIndexOffset;
+} MTLVertexAmplificationViewMapping API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4));
 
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
+- (void)setVertexAmplificationCount:(NSUInteger)count viewMappings:(nullable const MTLVertexAmplificationViewMapping *)viewMappings API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4));
 
 /*!
  @method setCullMode:
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2019-11-07 12:17:23.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2020-02-03 03:28:45.000000000 -0500
@@ -10,6 +10,7 @@
 
 
 
+@protocol MTLRasterizationRateMap;
 
 #import <Metal/MTLTypes.h>
 
@@ -292,6 +293,12 @@
 - (NSUInteger)getSamplePositions:(MTLSamplePosition * _Nullable)positions count:(NSUInteger)count API_AVAILABLE(macos(10.13), ios(11.0));
 
 
+/*!
+ @property rasterizationRateMap
+ @abstract The variable rasterization rate map to use when rendering this pass, or nil to not use variable rasterization rate.
+ @discussion The default value is nil. Enabling variable rasterization rate allows for decreasing the rasterization rate in unimportant regions of screen space.
+ */
+@property (nullable, nonatomic, strong) id<MTLRasterizationRateMap> rasterizationRateMap API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4));
 
 
 @end
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2019-11-04 22:52:29.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2020-02-03 03:28:45.000000000 -0500
@@ -150,6 +150,7 @@
 @property (readwrite, nonatomic, getter = isRasterizationEnabled) BOOL rasterizationEnabled;
 
 
+@property (readwrite, nonatomic) NSUInteger maxVertexAmplificationCount API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4));
 
 @property (readonly) MTLRenderPipelineColorAttachmentDescriptorArray *colorAttachments;
 
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTypes.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTypes.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTypes.h	2019-10-17 19:48:47.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTypes.h	2020-01-27 02:11:27.000000000 -0500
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
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2019-10-17 19:43:32.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-01-27 02:08:46.000000000 -0500
@@ -362,6 +362,37 @@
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
@@ -643,6 +674,12 @@
   - Selector: 'newIndirectCommandBufferWithDescriptor:maxCommandCount:options:'
     SwiftName: makeIndirectCommandBuffer(descriptor:maxCommandCount:options:)
     MethodKind: Instance
+  - Selector: 'newRasterizationRateMapWithDescriptor:'
+    MethodKind: Instance
+    SwiftName: makeRasterizationRateMap(descriptor:)
+  - Selector: 'supportsRasterizationRateMapWithLayerCount:'
+    MethodKind: Instance
+    SwiftName: supportsRasterizationRateMap(layerCount:)
   - Selector: 'newCounterSampleBufferWithDescriptor:error:'
     SwiftName: makeCounterSampleBuffer(descriptor:)
     MethodKind: Instance
@@ -750,6 +787,24 @@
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
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h	2019-10-17 19:48:47.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h	2020-01-27 02:11:27.000000000 -0500
@@ -34,3 +34,4 @@
 #import <Metal/MTLIndirectCommandEncoder.h>
 #import <Metal/MTLFence.h>
 #import <Metal/MTLEvent.h>
+#import <Metal/MTLRasterizationRate.h>

```