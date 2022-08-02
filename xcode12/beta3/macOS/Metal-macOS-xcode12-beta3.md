#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/9569

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	2020-07-01 15:13:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	2020-07-17 06:24:42.000000000 -0400
@@ -35,7 +35,7 @@
      * tracing performance.
      */
     MTLAccelerationStructureUsagePreferFastBuild = (1 << 1),
-} API_AVAILABLE(macos(10.16), ios(14.0));
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
 typedef NS_OPTIONS(NSUInteger, MTLAccelerationStructureGeometryFlags) {
     /**
@@ -53,7 +53,7 @@
      * intersection
      */
     MTLAccelerationStructureGeometryFlagNoDuplicateIntersectionFunctionInvocation = (1 << 1),
-} API_AVAILABLE(macos(10.16), ios(14.0));
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
 typedef NS_OPTIONS(NSUInteger, MTLAccelerationStructureInstanceFlags) {
     /**
@@ -80,13 +80,13 @@
      * @brief Geometry is non-opaque
      */
     MTLAccelerationStructureInstanceFlagNonOpaque = (1 << 3),
-} API_AVAILABLE(macos(10.16), ios(14.0));
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
 /**
  * @brief Base class for acceleration structure descriptors. Do not use this class directly. Use
  * one of the derived classes instead.
  */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLAccelerationStructureDescriptor : NSObject <NSCopying>
 
 @property (nonatomic) MTLAccelerationStructureUsage usage;
@@ -97,7 +97,7 @@
  * @brief Base class for all geometry descriptors. Do not use this class directly. Use one of the derived
  * classes instead.
  */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLAccelerationStructureGeometryDescriptor : NSObject <NSCopying>
 
 @property (nonatomic) NSUInteger intersectionFunctionTableOffset;
@@ -109,7 +109,7 @@
 /**
  * @brief Descriptor for a primitive acceleration structure
  */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLPrimitiveAccelerationStructureDescriptor : MTLAccelerationStructureDescriptor
 
 /**
@@ -124,7 +124,7 @@
 /**
  * @brief Descriptor for triangle geometry
  */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLAccelerationStructureTriangleGeometryDescriptor : MTLAccelerationStructureGeometryDescriptor
 
 /**
@@ -174,7 +174,7 @@
 /**
  * @brief Descriptor for bounding box geometry
  */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLAccelerationStructureBoundingBoxGeometryDescriptor : MTLAccelerationStructureGeometryDescriptor
 
 /**
@@ -206,7 +206,7 @@
 /**
  * @brief Descriptor for an instance acceleration structure
  */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLInstanceAccelerationStructureDescriptor : MTLAccelerationStructureDescriptor
 
 /**
@@ -240,7 +240,7 @@
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLAccelerationStructure <MTLResource>
 
 @property (nonatomic, readonly) NSUInteger size;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureCommandEncoder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureCommandEncoder.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureCommandEncoder.h	2020-07-17 21:41:14.000000000 -0400
@@ -19,7 +19,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLAccelerationStructureCommandEncoder <MTLCommandEncoder>
 
 /*!
@@ -193,7 +193,7 @@
  */
 -(void)sampleCountersInBuffer:(id<MTLCounterSampleBuffer>)sampleBuffer
                 atSampleIndex:(NSUInteger)sampleIndex
-                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(11.0), ios(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2020-07-17 06:24:43.000000000 -0400
@@ -91,12 +91,29 @@
     MTLDataTypeSampler API_AVAILABLE(macos(10.13), ios(11.0)) = 59,
     MTLDataTypePointer API_AVAILABLE(macos(10.13), ios(11.0)) = 60,
 
+    MTLDataTypeR8Unorm         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 62,
+    MTLDataTypeR8Snorm         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 63,
+    MTLDataTypeR16Unorm        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 64,
+    MTLDataTypeR16Snorm        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 65,
+    MTLDataTypeRG8Unorm        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 66,
+    MTLDataTypeRG8Snorm        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 67,
+    MTLDataTypeRG16Unorm       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 68,
+    MTLDataTypeRG16Snorm       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 69,
+    MTLDataTypeRGBA8Unorm      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 70,
+    MTLDataTypeRGBA8Unorm_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 71,
+    MTLDataTypeRGBA8Snorm      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 72,
+    MTLDataTypeRGBA16Unorm     API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 73,
+    MTLDataTypeRGBA16Snorm     API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 74,
+    MTLDataTypeRGB10A2Unorm    API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 75,
+    MTLDataTypeRG11B10Float    API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 76,
+    MTLDataTypeRGB9E5Float     API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 77,
     MTLDataTypeRenderPipeline  API_AVAILABLE(macos(10.14), ios(13.0)) = 78,
+    MTLDataTypeComputePipeline API_AVAILABLE(ios(13.0),macos(11.0)) = 79,
     MTLDataTypeIndirectCommandBuffer   API_AVAILABLE(macos(10.14), ios(12.0)) = 80,
-    MTLDataTypeVisibleFunctionTable API_AVAILABLE(macos(10.16), ios(14.0)) = 115,
-    MTLDataTypeIntersectionFunctionTable API_AVAILABLE(macos(10.16), ios(14.0)) = 116,
-    MTLDataTypePrimitiveAccelerationStructure API_AVAILABLE(macos(10.16), ios(14.0)) = 117,
-    MTLDataTypeInstanceAccelerationStructure API_AVAILABLE(macos(10.16), ios(14.0)) = 118,
+    MTLDataTypeVisibleFunctionTable API_AVAILABLE(macos(11.0), ios(14.0)) = 115,
+    MTLDataTypeIntersectionFunctionTable API_AVAILABLE(macos(11.0), ios(14.0)) = 116,
+    MTLDataTypePrimitiveAccelerationStructure API_AVAILABLE(macos(11.0), ios(14.0)) = 117,
+    MTLDataTypeInstanceAccelerationStructure API_AVAILABLE(macos(11.0), ios(14.0)) = 118,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 @class MTLArgument;
@@ -124,10 +141,12 @@
     MTLArgumentTypeTexture = 2,
     MTLArgumentTypeSampler = 3,
 
-    MTLArgumentTypeVisibleFunctionTable API_AVAILABLE(macos(10.16), ios(14.0)) = 24,
-    MTLArgumentTypePrimitiveAccelerationStructure API_AVAILABLE(macos(10.16), ios(14.0)) = 25,
-    MTLArgumentTypeInstanceAccelerationStructure API_AVAILABLE(macos(10.16), ios(14.0)) = 26,
-    MTLArgumentTypeIntersectionFunctionTable API_AVAILABLE(macos(10.16), ios(14.0)) = 27,
+    MTLArgumentTypeImageblockData API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)     = 16,
+    MTLArgumentTypeImageblock API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)         = 17,
+    MTLArgumentTypeVisibleFunctionTable API_AVAILABLE(macos(11.0), ios(14.0)) = 24,
+    MTLArgumentTypePrimitiveAccelerationStructure API_AVAILABLE(macos(11.0), ios(14.0)) = 25,
+    MTLArgumentTypeInstanceAccelerationStructure API_AVAILABLE(macos(11.0), ios(14.0)) = 26,
+    MTLArgumentTypeIntersectionFunctionTable API_AVAILABLE(macos(11.0), ios(14.0)) = 27,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2020-07-17 21:41:14.000000000 -0400
@@ -119,6 +119,17 @@
  */
 - (void)setRenderPipelineStates:(const id <MTLRenderPipelineState> __nullable [__nonnull])pipelines withRange:(NSRange)range API_AVAILABLE(macos(10.14), macCatalyst(13.0), ios(13.0));
 
+/*!
+ * @method setComputePipelineState:atIndex
+ * @brief Sets a compute pipeline state at a given bind point index
+ */
+- (void)setComputePipelineState:(nullable id <MTLComputePipelineState>)pipeline atIndex:(NSUInteger)index API_AVAILABLE(ios(13.0),macos(11.0));
+
+/*!
+ * @method setComputePipelineStates:withRange
+ * @brief Set an array of compute pipeline states at a given bind point index range
+ */
+- (void)setComputePipelineStates:(const id <MTLComputePipelineState> __nullable [__nonnull])pipelines withRange:(NSRange)range API_AVAILABLE(ios(13.0),macos(11.0));
 
 /*!
  * @method setIndirectCommandBuffer:atIndex
@@ -132,7 +143,7 @@
  */
 - (void)setIndirectCommandBuffers:(const id <MTLIndirectCommandBuffer> __nullable [__nonnull])buffers withRange:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0));
 
-- (void)setAccelerationStructure:(nullable id <MTLAccelerationStructure>)accelerationStructure atIndex:(NSUInteger)index  API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setAccelerationStructure:(nullable id <MTLAccelerationStructure>)accelerationStructure atIndex:(NSUInteger)index  API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  * @method newArgumentEncoderForBufferAtIndex:
@@ -149,25 +160,25 @@
  * @method setVisibleFunctionTable:atIndex:
  * @brief Set a visible function table at the given buffer index
  */
-- (void)setVisibleFunctionTable:(nullable id <MTLVisibleFunctionTable>)visibleFunctionTable atIndex:(NSUInteger)index API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setVisibleFunctionTable:(nullable id <MTLVisibleFunctionTable>)visibleFunctionTable atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  * @method setVisibleFunctionTables:withRange:
  * @brief Set visible function tables at the given buffer index range
  */
-- (void)setVisibleFunctionTables:(const id <MTLVisibleFunctionTable> __nullable [__nonnull])visibleFunctionTables withRange:(NSRange)range API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setVisibleFunctionTables:(const id <MTLVisibleFunctionTable> __nullable [__nonnull])visibleFunctionTables withRange:(NSRange)range API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  * @method setIntersectionFunctionTable:atIndex:
  * @brief Set an intersection function table at the given buffer index
  */
-- (void)setIntersectionFunctionTable:(nullable id <MTLIntersectionFunctionTable>)intersectionFunctionTable atIndex:(NSUInteger)index API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setIntersectionFunctionTable:(nullable id <MTLIntersectionFunctionTable>)intersectionFunctionTable atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  * @method setIntersectionFunctionTables:withRange:
  * @brief Set intersection function tables at the given buffer index range
  */
-- (void)setIntersectionFunctionTables:(const id <MTLIntersectionFunctionTable> __nullable [__nonnull])intersectionFunctionTables withRange:(NSRange)range API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setIntersectionFunctionTables:(const id <MTLIntersectionFunctionTable> __nullable [__nonnull])intersectionFunctionTables withRange:(NSRange)range API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h	2020-07-01 15:09:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h	2020-07-17 21:41:14.000000000 -0400
@@ -10,10 +10,11 @@
 #import <Metal/MTLDevice.h>
 @class MTLComputePipelineDescriptor;
 @class MTLRenderPipelineDescriptor;
+@class MTLTileRenderPipelineDescriptor;
 
 NS_ASSUME_NONNULL_BEGIN
 
-MTL_EXTERN NSErrorDomain const MTLBinaryArchiveDomain API_AVAILABLE(macos(10.16), ios(14.0));
+MTL_EXTERN NSErrorDomain const MTLBinaryArchiveDomain API_AVAILABLE(macos(11.0), ios(14.0));
 
 typedef NS_ENUM(NSUInteger, MTLBinaryArchiveError)
 {
@@ -21,13 +22,13 @@
     MTLBinaryArchiveErrorInvalidFile = 1,
     MTLBinaryArchiveErrorUnexpectedElement = 2,
     MTLBinaryArchiveErrorCompilationFailure = 3,
-} API_AVAILABLE(macos(10.16), ios(14.0));
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @class MTLBinaryArchiveDescriptor
  @abstract A class used to indicate how an archive should be created
  */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLBinaryArchiveDescriptor : NSObject <NSCopying>
 
 /*!
@@ -55,7 +56,7 @@
  Updating a MTLBinaryArchive at runtime in a shipping app configuration is not recommended; such a scenario requires corruption resiliency, careful storage space management and may cache hard-to-reproduce errors.
  These kind of issues are handled transparently by the Metal maintained cache, therefore we recommend that MTLBinaryArchive is populated during development time and shipped as an asset.
  */
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLBinaryArchive <NSObject>
 
 /*!
@@ -89,6 +90,15 @@
 - (BOOL) addRenderPipelineFunctionsWithDescriptor:(MTLRenderPipelineDescriptor*)descriptor error:(NSError**)error;
 
 /*!
+ @method addTileRenderPipelineFunctionsWithDescriptor:error:
+ @abstract Add the function(s) from a tile render pipeline state to the archive.
+ @param descriptor The descriptor from which function(s) will be added.
+ @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLBinaryArchiveDomain domain.
+ @return Whether or not the addition succeeded. Functions referenced multiple times are silently accepted.
+ */
+- (BOOL) addTileRenderPipelineFunctionsWithDescriptor:(MTLTileRenderPipelineDescriptor*)descriptor error:(NSError**)error;
+
+/*!
  @method serializeToURL:error:
  @abstract Write the contents of a MTLBinaryArchive to a file.
  @discussion Persisting the archive to a file allows opening the archive on a subsequent instance of the app, making available the contents without recompiling.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2020-07-01 15:10:17.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2020-07-17 06:24:42.000000000 -0400
@@ -9,6 +9,7 @@
 #import <Metal/MTLDefines.h>
 #import <Metal/MTLTypes.h>
 #import <Metal/MTLCommandEncoder.h>
+#import <Metal/MTLResourceStateCommandEncoder.h>
 #import <Metal/MTLBuffer.h>
 #import <Metal/MTLTexture.h>
 #import <Metal/MTLFence.h>
@@ -30,7 +31,7 @@
     MTLBlitOptionNone                       = 0,
     MTLBlitOptionDepthFromDepthStencil      = 1 << 0,
     MTLBlitOptionStencilFromDepthStencil    = 1 << 1,
-    MTLBlitOptionRowLinearPVRTC API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, macCatalyst) = 1 << 2,
+    MTLBlitOptionRowLinearPVRTC API_AVAILABLE(ios(9.0), macos(11.0), macCatalyst(14.0)) = 1 << 2,
 } API_AVAILABLE(macos(10.11), ios(9.0));
 
 
@@ -159,6 +160,28 @@
 - (void)waitForFence:(id <MTLFence>)fence API_AVAILABLE(macos(10.13), ios(10.0));
 
 
+@optional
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
+            countersBufferOffset:(NSUInteger)countersBufferOffset API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+/*!
+ @method resetTextureAccessCounters:region:mipLevel:slice:type:
+ @abstract Resets tile access counters within specified region
+ */
+-(void) resetTextureAccessCounters:(id<MTLTexture>)texture
+                            region:(MTLRegion)region
+                          mipLevel:(NSUInteger)mipLevel
+                             slice:(NSUInteger)slice API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+@required
 
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h	2020-07-17 06:24:44.000000000 -0400
@@ -2,7 +2,6 @@
 //  MTLBlitPass.h
 //  Metal
 //
-//  Created by Rini Patel on 2/11/20.
 //  Copyright © 2020 Apple, Inc. All rights reserved.
 //
 #import <Foundation/Foundation.h>
@@ -18,7 +17,7 @@
 #define MTLCounterDontSample ((NSUInteger)-1)
 #define MTLMaxBlitPassSampleBuffers 4
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLBlitPassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
 /*!
 @property sampleBuffer
@@ -50,7 +49,7 @@
 @property (nonatomic) NSUInteger endOfEncoderSampleIndex;
 @end
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLBlitPassSampleBufferAttachmentDescriptorArray : NSObject
 /* Individual attachment state access */
 - (MTLBlitPassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
@@ -64,7 +63,7 @@
  @class MTLBlitPassDescriptor
  @abstract MTLBlitPassDescriptor represents a collection of attachments to be used to create a concrete blit command encoder
  */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLBlitPassDescriptor : NSObject <NSCopying>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2020-07-17 21:43:13.000000000 -0400
@@ -20,10 +20,12 @@
 @protocol MTLCommandBuffer;
 @protocol MTLEvent;
 @protocol MTLLogContainer;
+@protocol MTLResourceStateCommandEncoder;
 @protocol MTLAccelerationStructureCommandEncoder;
 @class MTLRenderPassDescriptor;
 @class MTLComputePassDescriptor;
 @class MTLBlitPassDescriptor;
+@class MTLResourceStatePassDescriptor;
 /*!
  @enum MTLCommandBufferStatus
  
@@ -105,14 +107,14 @@
     MTLCommandBufferErrorNotPermitted = 7,
     MTLCommandBufferErrorOutOfMemory = 8,
     MTLCommandBufferErrorInvalidResource = 9,
-    MTLCommandBufferErrorMemoryless API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 10,
+    MTLCommandBufferErrorMemoryless API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 10,
     MTLCommandBufferErrorDeviceRemoved API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios) = 11,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 /*!
  @abstract Key in the userInfo for MTLCommandBufferError NSErrors. Value is an NSArray of MTLCommandBufferEncoderInfo objects in recorded order if an appropriate MTLCommandBufferErrorOption was set, otherwise the key will not exist in the userInfo dictionary.
  */
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 MTL_EXTERN NSErrorUserInfoKey const MTLCommandBufferEncoderInfoErrorKey;
 
 /*!
@@ -122,12 +124,12 @@
  No special error reporting.
  
  @constant MTLCommandBufferErrorOptionEncoderExecutionStatus
- Provide the execution status of the individual encoders within the command buffer. In the event of a command buffer error, populate the `userInfo` dictionary of the command buffer's NSError parameter, see MTLCommandBufferEncoderInfoErrorKey and MTLCommandBufferEncoderInfo. Note that enabling this error reporting option will negatively affect CPU performance, so testing for impact is suggested.
+ Provide the execution status of the individual encoders within the command buffer. In the event of a command buffer error, populate the `userInfo` dictionary of the command buffer's NSError parameter, see MTLCommandBufferEncoderInfoErrorKey and MTLCommandBufferEncoderInfo. Note that enabling this error reporting option may increase CPU, GPU, and/or memory overhead on some platforms; testing for impact is suggested.
  */
-typedef NS_OPTIONS(NSInteger, MTLCommandBufferErrorOption) {
+typedef NS_OPTIONS(NSUInteger, MTLCommandBufferErrorOption) {
     MTLCommandBufferErrorOptionNone = 0,
     MTLCommandBufferErrorOptionEncoderExecutionStatus = 1 << 0,
-} API_AVAILABLE(macos(10.16), ios(14.0));
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @abstract The error states for a Metal command encoder after command buffer execution.
@@ -153,13 +155,13 @@
     MTLCommandEncoderErrorStateAffected = 2,
     MTLCommandEncoderErrorStatePending = 3,
     MTLCommandEncoderErrorStateFaulted = 4,
-} API_AVAILABLE(macos(10.16), ios(14.0));
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @class MTLCommandBufferDescriptor
  @abstract An object that you use to configure new Metal command buffer objects.
 */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLCommandBufferDescriptor : NSObject <NSCopying>
 
 /*!
@@ -179,7 +181,7 @@
 /*!
  @abstract Provides execution status information for a Metal command encoder.
  */
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLCommandBufferEncoderInfo <NSObject>
 
 /*!
@@ -247,7 +249,7 @@
 /*!
  @abstract The set of options configuring the error reporting of the created command buffer.
 */
-@property (readonly) MTLCommandBufferErrorOption errorOptions API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readonly) MTLCommandBufferErrorOption errorOptions API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @property label
@@ -262,7 +264,7 @@
 @property logs
 @abstract Logs generated by the command buffer during execution of the GPU commands. Valid after GPU execution is completed
 */
-@property (readonly) id<MTLLogContainer> logs API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readonly) id<MTLLogContainer> logs API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @property GPUStartTime
@@ -363,13 +365,13 @@
  @method computeCommandEncoderWithDescriptor:
  @abstract returns a compute command endcoder to encode into this command buffer.
  */
-- (nullable id <MTLComputeCommandEncoder>)computeCommandEncoderWithDescriptor:(MTLComputePassDescriptor *)computePassDescriptor API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id <MTLComputeCommandEncoder>)computeCommandEncoderWithDescriptor:(MTLComputePassDescriptor *)computePassDescriptor API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @method blitCommandEncoderWithDescriptor:
  @abstract returns a blit command endcoder to encode into this command buffer.
  */
-- (nullable id <MTLBlitCommandEncoder>)blitCommandEncoderWithDescriptor:(MTLBlitPassDescriptor *)blitPassDescriptor API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id <MTLBlitCommandEncoder>)blitCommandEncoderWithDescriptor:(MTLBlitPassDescriptor *)blitPassDescriptor API_AVAILABLE(macos(11.0), ios(14.0));
 /*!
  @method computeCommandEncoder
  @abstract returns a compute command encoder to encode into this command buffer.
@@ -403,8 +405,10 @@
  */
 - (nullable id <MTLParallelRenderCommandEncoder>)parallelRenderCommandEncoderWithDescriptor:(MTLRenderPassDescriptor *)renderPassDescriptor;
 
+- (nullable id<MTLResourceStateCommandEncoder>) resourceStateCommandEncoder API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+- (nullable id<MTLResourceStateCommandEncoder>) resourceStateCommandEncoderWithDescriptor:(MTLResourceStatePassDescriptor *) resourceStatePassDescriptor API_AVAILABLE(macos(11.0), ios(14.0));
 
-- (nullable id <MTLAccelerationStructureCommandEncoder>)accelerationStructureCommandEncoder API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id <MTLAccelerationStructureCommandEncoder>)accelerationStructureCommandEncoder API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @method pushDebugGroup:
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h	2020-07-17 06:24:43.000000000 -0400
@@ -37,7 +37,7 @@
  @param descriptor The requested properties of the command buffer.
  @abstract Returns a new autoreleased command buffer used to encode work into this queue.
 */
-- (nullable id <MTLCommandBuffer>)commandBufferWithDescriptor:(MTLCommandBufferDescriptor*)descriptor API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id <MTLCommandBuffer>)commandBufferWithDescriptor:(MTLCommandBufferDescriptor*)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2020-07-17 21:43:12.000000000 -0400
@@ -83,32 +83,32 @@
  * @method setVisibleFunctionTable:atBufferIndex:
  * @brief Set a visible function table at the given buffer index
  */
-- (void)setVisibleFunctionTable:(nullable id <MTLVisibleFunctionTable>)visibleFunctionTable atBufferIndex:(NSUInteger)bufferIndex API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setVisibleFunctionTable:(nullable id <MTLVisibleFunctionTable>)visibleFunctionTable atBufferIndex:(NSUInteger)bufferIndex API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  * @method setVisibleFunctionTables:withBufferRange:
  * @brief Set visible function tables at the given buffer index range
  */
-- (void)setVisibleFunctionTables:(const id <MTLVisibleFunctionTable> __nullable [__nonnull])visibleFunctionTables withBufferRange:(NSRange)range API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setVisibleFunctionTables:(const id <MTLVisibleFunctionTable> __nullable [__nonnull])visibleFunctionTables withBufferRange:(NSRange)range API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  * @method setIntersectionFunctionTable:atBufferIndex:
  * @brief Set a visible function table at the given buffer index
  */
-- (void)setIntersectionFunctionTable:(nullable id <MTLIntersectionFunctionTable>)intersectionFunctionTable atBufferIndex:(NSUInteger)bufferIndex API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setIntersectionFunctionTable:(nullable id <MTLIntersectionFunctionTable>)intersectionFunctionTable atBufferIndex:(NSUInteger)bufferIndex API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  * @method setIntersectionFunctionTables:withBufferRange:
  * @brief Set visible function tables at the given buffer index range
  */
-- (void)setIntersectionFunctionTables:(const id <MTLIntersectionFunctionTable> __nullable [__nonnull])intersectionFunctionTables withBufferRange:(NSRange)range API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setIntersectionFunctionTables:(const id <MTLIntersectionFunctionTable> __nullable [__nonnull])intersectionFunctionTables withBufferRange:(NSRange)range API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 /*!
  @method setAccelerationStructure:atBufferIndex:
  @brief Set a global raytracing acceleration structure for all compute kernels at the given buffer bind point index.
  */
-- (void)setAccelerationStructure:(nullable id <MTLAccelerationStructure>)accelerationStructure atBufferIndex:(NSUInteger)bufferIndex API_AVAILABLE(macos(10.16), ios(14.0));
+- (void)setAccelerationStructure:(nullable id <MTLAccelerationStructure>)accelerationStructure atBufferIndex:(NSUInteger)bufferIndex API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @method setTexture:atIndex:
@@ -155,6 +155,11 @@
 
 
 
+/*!
+ @method setImageblockWidth:height:
+ @brief Set imageblock sizes.
+ */
+- (void)setImageblockWidth:(NSUInteger)width height:(NSUInteger)height API_AVAILABLE(ios(11.0), macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
 
 /*
  @method setStageInRegion:region:
@@ -242,6 +247,21 @@
 - (void)useHeaps:(const id <MTLHeap> __nonnull[__nonnull])heaps count:(NSUInteger)count API_AVAILABLE(macos(10.13), ios(11.0));
     
 
+/*!
+ * @method executeCommandsInBuffer:withRange:
+ * @abstract Execute commands in the buffer within the range specified.
+ * @discussion The same indirect command buffer may be executed any number of times within the same encoder.
+ */
+- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandBuffer withRange:(NSRange)executionRange API_AVAILABLE(ios(13.0),macos(11.0));
+
+/*!
+ * @method executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:
+ * @abstract Execute commands in the buffer within the range specified by the indirect range buffer.
+ * @param indirectRangeBuffer An indirect buffer from which the device reads the execution range parameter, as laid out in the MTLIndirectCommandBufferExecutionRange structure.
+ * @param indirectBufferOffset The byte offset within indirectBuffer where the execution range parameter is located. Must be a multiple of 4 bytes.
+ * @discussion The same indirect command buffer may be executed any number of times within the same encoder.
+ */
+- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandbuffer indirectBuffer:(id<MTLBuffer>)indirectRangeBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(ios(13.0),macos(11.0));
 
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h	2020-07-17 06:24:44.000000000 -0400
@@ -2,7 +2,6 @@
 //  MTLComputePass.h
 //  Metal
 //
-//  Created by Rini Patel on 2/10/20.
 //  Copyright © 2020 Apple, Inc. All rights reserved.
 //
 #import <Foundation/Foundation.h>
@@ -19,7 +18,7 @@
 #define MTLCounterDontSample ((NSUInteger)-1)
 #define MTLMaxComputePassSampleBuffers 4
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLComputePassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
 /*!
 @property sampleBuffer
@@ -51,7 +50,7 @@
 @property (nonatomic) NSUInteger endOfEncoderSampleIndex;
 @end
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLComputePassSampleBufferAttachmentDescriptorArray : NSObject
 /* Individual attachment state access */
 - (MTLComputePassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
@@ -65,7 +64,7 @@
  @class MTLComputePassDescriptor
  @abstract MTLComputePassDescriptor represents a collection of attachments to be used to create a concrete compute command encoder
  */
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLComputePassDescriptor : NSObject <NSCopying>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2020-07-17 21:43:13.000000000 -0400
@@ -67,6 +67,12 @@
 @property (readonly) MTLPipelineBufferDescriptorArray *buffers API_AVAILABLE(macos(10.13), ios(11.0));
 
 /*!
+ @property supportIndirectCommandBuffers
+ @abstract This flag makes this pipeline usable with indirect command buffers.
+ */
+@property (readwrite, nonatomic) BOOL supportIndirectCommandBuffers API_AVAILABLE(ios(13.0),macos(11.0));
+
+/*!
  @property insertLibraries
  @abstract The set of MTLDynamicLibrary to use to resolve external symbols before considering symbols from dependent MTLDynamicLibrary.
  @discussion Typical workflows use the libraries property of MTLCompileOptions to record dependent libraries at compile time without having to use insertLibraries.
@@ -74,7 +80,7 @@
  It can also be used to provide dynamic libraries that are dynamically created (for example, from source) that have no stable installName that can be used to automatically load from the file system.
  @see MTLDynamicLibrary
  */
-@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLDynamicLibrary>>* insertLibraries API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLDynamicLibrary>>* insertLibraries API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @property binaryArchives
@@ -82,16 +88,10 @@
  @discussion Accelerate pipeline state creation by providing archives of compiled code such that no compilation needs to happen on the fast path.
  @see MTLBinaryArchive
  */
-@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(11.0), ios(14.0));
 
 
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
@@ -99,7 +99,7 @@
 
 
 @property (nullable, copy, nonatomic) MTLLinkedFunctions *linkedFunctions
-    API_AVAILABLE(macos(10.16), ios(14.0));
+    API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 
@@ -108,14 +108,16 @@
  @abstract This flag makes this pipeline support creating a new pipeline by adding binary functions.
  */
 @property (readwrite, nonatomic) BOOL supportAddingBinaryFunctions
-    API_AVAILABLE(macos(10.16), ios(14.0));
+    API_AVAILABLE(macos(11.0), ios(14.0));
+
 
 /*!
- @property maxStackCallDepth
+ @property maxCallStackDepth
  @abstract The maximum depth of the call stack in stack frames from the kernel. Defaults to 1 additional stack frame.
  */
-@property (readwrite, nonatomic) NSUInteger maxStackCallDepth
-    API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readwrite, nonatomic) NSUInteger maxCallStackDepth
+    API_AVAILABLE(macos(11.0), ios(14.0));
+
 
 
 @end
@@ -156,24 +158,29 @@
 @property (readonly) NSUInteger staticThreadgroupMemoryLength API_AVAILABLE(macos(10.13), ios(11.0));
 
 
+/*!
+ @method imageblockMemoryLengthForDimensions:
+ @brief Returns imageblock memory length for given image block dimensions.
+ */
+- (NSUInteger)imageblockMemoryLengthForDimensions:(MTLSize)imageblockDimensions API_AVAILABLE(ios(11.0), macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
 
 
 /*!
- @property textureWriteRoundingMode
- @abstract Get the rounding mode for writing to floating point textures.
+ @property supportIndirectCommandBuffers
+ @abstract Tells whether this pipeline state is usable through an Indirect Command Buffer.
  */
-@property (readonly) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(ios(13.0),macos(11.0));
 
 
-- (nullable id<MTLFunctionHandle>)functionHandleWithFunction:(id<MTLFunction>)function API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id<MTLFunctionHandle>)functionHandleWithFunction:(id<MTLFunction>)function API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 
-- (nullable id <MTLComputePipelineState>)newComputePipelineStateWithAdditionalBinaryFunctions:(nonnull NSArray<id<MTLFunction>> *)functions error:(__autoreleasing NSError **)error API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id <MTLComputePipelineState>)newComputePipelineStateWithAdditionalBinaryFunctions:(nonnull NSArray<id<MTLFunction>> *)functions error:(__autoreleasing NSError **)error API_AVAILABLE(macos(11.0), ios(14.0));
 
-- (nullable id<MTLVisibleFunctionTable>)newVisibleFunctionTableWithDescriptor:(MTLVisibleFunctionTableDescriptor * __nonnull)descriptor API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id<MTLVisibleFunctionTable>)newVisibleFunctionTableWithDescriptor:(MTLVisibleFunctionTableDescriptor * __nonnull)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
 
-- (nullable id <MTLIntersectionFunctionTable>)newIntersectionFunctionTableWithDescriptor:(MTLIntersectionFunctionTableDescriptor * _Nonnull)descriptor API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id <MTLIntersectionFunctionTable>)newIntersectionFunctionTableWithDescriptor:(MTLIntersectionFunctionTableDescriptor * _Nonnull)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-06-09 23:59:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-07-17 06:24:42.000000000 -0400
@@ -32,6 +32,8 @@
 @protocol MTLRasterizationRateMap;
 @class MTLRasterizationRateLayerDescriptor;
 @class MTLRasterizationRateMapDescriptor;
+@class MTLTileRenderPipelineDescriptor;
+@class MTLTilePipelineColorAttachmentDescriptor;
 @class MTLSamplerDescriptor;
 @class MTLRenderPipelineColorAttachmentDescriptor;
 @class MTLDepthStencilDescriptor;
@@ -146,6 +148,7 @@
     MTLFeatureSet_iOS_GPUFamily2_v5 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, macCatalyst, tvos) = 13,
     MTLFeatureSet_iOS_GPUFamily3_v4 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, macCatalyst, tvos) = 14,
     MTLFeatureSet_iOS_GPUFamily4_v2 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, macCatalyst, tvos) = 15,
+    MTLFeatureSet_iOS_GPUFamily5_v1 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, macCatalyst, tvos) = 16,
 
     MTLFeatureSet_macOS_GPUFamily1_v1 API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macCatalyst) = 10000,
     MTLFeatureSet_OSX_GPUFamily1_v1 API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) = MTLFeatureSet_macOS_GPUFamily1_v1, // deprecated
@@ -167,8 +170,10 @@
     MTLFeatureSet_tvOS_GPUFamily1_v2 API_AVAILABLE(tvos(10.0)) API_UNAVAILABLE(macos, ios) = 30001,
     
     MTLFeatureSet_tvOS_GPUFamily1_v3 API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(macos, ios) = 30002,
+    MTLFeatureSet_tvOS_GPUFamily2_v1 API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(macos, ios) = 30003,
     
     MTLFeatureSet_tvOS_GPUFamily1_v4 API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(macos, ios) = 30004,
+    MTLFeatureSet_tvOS_GPUFamily2_v2 API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(macos, ios) = 30005,
 } API_AVAILABLE(macos(10.11), ios(8.0), tvos(9.0));
 
 typedef NS_ENUM(NSInteger, MTLGPUFamily)
@@ -178,6 +183,7 @@
     MTLGPUFamilyApple3 = 1003,
     MTLGPUFamilyApple4 = 1004,
     MTLGPUFamilyApple5 = 1005,
+    MTLGPUFamilyApple6 = 1006,
     
     MTLGPUFamilyMac1 = 2001,
     MTLGPUFamilyMac2 = 2002,
@@ -211,7 +217,7 @@
     MTLPipelineOptionNone               = 0,
     MTLPipelineOptionArgumentInfo       = 1 << 0,
     MTLPipelineOptionBufferTypeInfo     = 1 << 1,
-    MTLPipelineOptionFailOnBinaryArchiveMiss API_AVAILABLE(macos(10.16), ios(14.0)) = 1 << 2,
+    MTLPipelineOptionFailOnBinaryArchiveMiss API_AVAILABLE(macos(11.0), ios(14.0)) = 1 << 2,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 /*!
@@ -235,17 +241,15 @@
     MTLArgumentBuffersTier2 = 1,
 } API_AVAILABLE(macos(10.13), ios(11.0));
 
-
 /*!
-@enum MTLRoundingMode
-@abstract MTLRoundingMode determines the mode used when converting floating point values from higher precision to lower precision.
-*/
-typedef NS_ENUM(NSInteger, MTLRoundingMode)
+ @enum MTLSparseTextureRegionAlignmentMode
+ @abstract MTLSparseTextureRegionAlignmentMode determines type of alignment used when converting from pixel region to tile region.
+ */
+typedef NS_ENUM(NSUInteger, MTLSparseTextureRegionAlignmentMode)
 {
-    MTLRoundingModeDefault  = 0,    // Represents either RTZ or RTNE based on a particular GPU family support
-    MTLRoundingModeRTZ      = 1,    // Round-to-zero
-    MTLRoundingModeRTNE     = 2,    // Round-to-nearest-even
-} API_AVAILABLE(macos(10.16), ios(14.0));
+    MTLSparseTextureRegionAlignmentModeOutward   = 0,
+    MTLSparseTextureRegionAlignmentModeInward    = 1,
+} API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
 
 /**
  * @brief Describes the memory requirements for an acceleration structure
@@ -293,7 +297,7 @@
     MTLCounterSamplingPointAtDispatchBoundary,
     MTLCounterSamplingPointAtTileDispatchBoundary,
     MTLCounterSamplingPointAtBlitBoundary
-} API_AVAILABLE(macos(10.16), ios(14.0));
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @abstract Represent a memory size and alignment in bytes.
@@ -486,13 +490,40 @@
  */
 @property (readonly, getter=areRasterOrderGroupsSupported) BOOL rasterOrderGroupsSupported API_AVAILABLE(macos(10.13), ios(11.0));
 
+/*!
+ @property supports32BitFloatFiltering
+ @abstract Query device for 32-bit Float texture filtering support. Specifically, R32Float, RG32Float, and RGBA32Float.
+ @return BOOL value. If YES, the device supports filtering 32-bit Float textures. If NO, the device does not.
+ */
+@property(readonly) BOOL supports32BitFloatFiltering API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
+
+/*!
+ @property supports32BitMSAA
+ @abstract Query device for 32-bit MSAA texture support. Specifically, added support for allocating 32-bit Integer format textures (R32Uint, R32Sint, RG32Uint, RG32Sint, RGBA32Uint, and RGBA32Sint) and resolving 32-bit Float format textures (R32Float, RG32Float, and RGBA32Float).
+ @return BOOL value. If YES, the device supports these additional 32-bit MSAA texture capabilities. If NO, the devices does not.
+ */
+@property(readonly) BOOL supports32BitMSAA API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
+
+/*!
+@property supportsQueryTextureLOD
+@abstract Query device for whether it supports the `calculate_clampled_lod` and `calculate_unclamped_lod` Metal shading language functionality.
+@return BOOL value. If YES, the device supports the calculate LOD functionality. If NO, the device does not.
+*/
+@property (readonly) BOOL supportsQueryTextureLOD API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
+
+/*!
+ @property supportsBCTextureCompression
+ @abstract Query device for BC Texture format support
+ @return BOOL value. If YES, the device supports compressed BC Texture formats. If NO, the device does not.
+ */
+ @property (readonly) BOOL supportsBCTextureCompression API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property supportsPullModelInterpolation
  @abstract Query device for pull model interpolation support which allows a fragment shader to compute multiple interpolations (at center, at centroid, at offset, at sample) of a fragment input.
  @return BOOL value. If YES, the device supports pull model interpolation. If NO, the device does not.
  */
-@property(readonly) BOOL supportsPullModelInterpolation API_AVAILABLE(macos(10.16),ios(14.0));
+@property(readonly) BOOL supportsPullModelInterpolation API_AVAILABLE(macos(11.0),ios(14.0));
 
 /*!
  @property barycentricsSupported
@@ -763,6 +794,19 @@
 
 
 /*!
+ @method newRenderPipelineStateWithTileDescriptor:options:reflection:error:
+ @abstract Create and compile a new MTLRenderPipelineState object synchronously given a MTLTileRenderPipelineDescriptor.
+ */
+- (nullable id <MTLRenderPipelineState>)newRenderPipelineStateWithTileDescriptor:(MTLTileRenderPipelineDescriptor*)descriptor options:(MTLPipelineOption)options reflection:(MTLAutoreleasedRenderPipelineReflection * __nullable)reflection error:(__autoreleasing NSError **)error API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+
+/*!
+ @method newRenderPipelineStateWithTileDescriptor:options:completionHandler:
+ @abstract Create and compile a new MTLRenderPipelineState object asynchronously given a MTLTileRenderPipelineDescriptor.
+ */
+- (void)newRenderPipelineStateWithTileDescriptor:(MTLTileRenderPipelineDescriptor *)descriptor options:(MTLPipelineOption)options completionHandler:(MTLNewRenderPipelineStateWithReflectionCompletionHandler)completionHandler API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
  @property maxThreadgroupMemoryLength
  @abstract The maximum threadgroup memory available, in bytes.
  */
@@ -867,8 +911,42 @@
 
 //Keep around to keep building
 
+/*!
+ * @method sparseTileSizeWithTextureType:pixelFormat:sampleCount:
+ * @abstract Returns tile size for sparse texture with given type, pixel format and sample count.
+ */
+-(MTLSize) sparseTileSizeWithTextureType:(MTLTextureType)textureType
+                             pixelFormat:(MTLPixelFormat)pixelFormat
+                             sampleCount:(NSUInteger)sampleCount API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
 
+/*!
+ @property sparseTileSizeInBytes
+ @abstract Returns the number of bytes required to map one sparse texture tile.
+ */
+@property (readonly) NSUInteger sparseTileSizeInBytes API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
 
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
+                       numRegions:(NSUInteger)numRegions API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+/*!
+ * @method convertSparseTileRegions:toPixelRegions:withTileSize:numRegions:
+ * @abstract Convertes region in sparse tiles to region in pixels
+   Tile size can be obtained from tileSizeWithTextureType:pixelFormat:sampleCount: method.
+ */
+-(void) convertSparseTileRegions:(const MTLRegion[_Nonnull])tileRegions
+                  toPixelRegions:(MTLRegion[_Nonnull])pixelRegions
+                    withTileSize:(MTLSize)tileSize
+                      numRegions:(NSUInteger)numRegions API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+@required
 
 
 
@@ -914,7 +992,7 @@
  @param samplingPoint Query index
  @return BOOL value. If YES, the device supports counter sampling at given point.
 */
-- (BOOL)supportsCounterSampling:(MTLCounterSamplingPoint)samplingPoint API_AVAILABLE(macos(10.16), ios(14.0));
+- (BOOL)supportsCounterSampling:(MTLCounterSamplingPoint)samplingPoint API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @property supportsVertexAmplificationCount:
@@ -929,7 +1007,7 @@
  @abstract Query device support for compiling dynamic libraries.
  @return BOOL value. If YES, the device supports compiling dynamic libraries. If NO, the devices does not.
  */
-@property(readonly) BOOL supportsDynamicLibraries API_AVAILABLE(macos(10.16), ios(14.0));
+@property(readonly) BOOL supportsDynamicLibraries API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @method newDynamicLibrary:error:
@@ -939,7 +1017,7 @@
  @param error If an error occurs during creation, this parameter is updated to describe the failure.
  @return On success, the MTLDynamicLibrary containing compiled code. On failure, nil.
  */
-- (nullable id<MTLDynamicLibrary>) newDynamicLibrary:(id<MTLLibrary>)library error:(NSError **) error API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id<MTLDynamicLibrary>) newDynamicLibrary:(id<MTLLibrary>)library error:(NSError **) error API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @method newDynamicLibraryWithURL:error:
@@ -949,7 +1027,7 @@
  @param error If an error occurs during creation, this parameter is updated to describe the failure.
  @return On success, the MTLDynamicLibrary containing compiled code (either loaded or compiled). On failure, nil.
  */
-- (nullable id<MTLDynamicLibrary>) newDynamicLibraryWithURL:(NSURL *)url error:(NSError **) error API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id<MTLDynamicLibrary>) newDynamicLibraryWithURL:(NSURL *)url error:(NSError **) error API_AVAILABLE(macos(11.0), ios(14.0));
 /*!
  @method newBinaryArchiveWithDescriptor:error:
  @abstract Creates a MTLBinaryArchive using the configuration in the descriptor.
@@ -959,17 +1037,16 @@
  @return On success, the created MTLBinaryArchive. On failure, nil.
  */
 - (nullable id<MTLBinaryArchive>) newBinaryArchiveWithDescriptor:(MTLBinaryArchiveDescriptor*)descriptor
-                                                           error:(NSError**)error API_AVAILABLE(macos(10.16), ios(14.0));
+                                                           error:(NSError**)error API_AVAILABLE(macos(11.0), ios(14.0));
 
-@property (readonly) BOOL supportsRaytracing API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readonly) BOOL supportsRaytracing API_AVAILABLE(macos(11.0), ios(14.0));
 
-- (MTLAccelerationStructureSizes)accelerationStructureSizesWithDescriptor:(MTLAccelerationStructureDescriptor *)descriptor API_AVAILABLE(macos(10.16), ios(14.0));
+- (MTLAccelerationStructureSizes)accelerationStructureSizesWithDescriptor:(MTLAccelerationStructureDescriptor *)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
 
-- (nullable id <MTLAccelerationStructure>)newAccelerationStructureWithSize:(NSUInteger)size API_AVAILABLE(macos(10.16), ios(14.0));
-- (nullable id <MTLAccelerationStructure>)newAccelerationStructureWithDescriptor:(MTLAccelerationStructureDescriptor *)descriptor API_AVAILABLE(macos(10.16), ios(14.0));
+- (nullable id <MTLAccelerationStructure>)newAccelerationStructureWithSize:(NSUInteger)size API_AVAILABLE(macos(11.0), ios(14.0));
+- (nullable id <MTLAccelerationStructure>)newAccelerationStructureWithDescriptor:(MTLAccelerationStructureDescriptor *)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
 
-@property (readonly) BOOL supportsFunctionPointers API_AVAILABLE(macos(10.16), ios(14.0));
-@property (readonly) BOOL supportsBinaryFunctionPointers API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readonly) BOOL supportsFunctionPointers API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h	2020-07-17 21:41:13.000000000 -0400
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-MTL_EXTERN NSErrorDomain const MTLDynamicLibraryDomain API_AVAILABLE(macos(10.16), ios(14.0));
+MTL_EXTERN NSErrorDomain const MTLDynamicLibraryDomain API_AVAILABLE(macos(11.0), ios(14.0));
 
 typedef NS_ENUM(NSUInteger, MTLDynamicLibraryError)
 {
@@ -21,7 +21,7 @@
     MTLDynamicLibraryErrorUnresolvedInstallName = 3,
     MTLDynamicLibraryErrorDependencyLoadFailure = 4,
     MTLDynamicLibraryErrorUnsupported = 5,
-} API_AVAILABLE(macos(10.16), ios(14.0));
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @protocol MTLDynamicLibrary
@@ -43,7 +43,7 @@
  If any unresolved symbols remain after searching the set, the creation of the MTLComputePipelineState fails.
  Otherwise, the MTLComputePipelineState creation succeeds, and the set of MTLDynamicLibraries used are retained by the MTLComputePipelineState.
  */
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLDynamicLibrary <NSObject>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h	2020-07-17 06:24:43.000000000 -0400
@@ -21,12 +21,11 @@
     /**
      * @brief Compiles the found function. This enables dynamic linking of this `MTLFunction`.
      * Only supported for `visible` functions.
-     * Note: Requires `supportsBinaryFunctionPointers` support.
      */
-    MTLFunctionOptionCompileToBinary API_AVAILABLE(macos(10.16), ios(14.0)) = 1 << 0,
-} API_AVAILABLE(macos(10.16), ios(14.0));
+    MTLFunctionOptionCompileToBinary API_AVAILABLE(macos(11.0), ios(14.0)) = 1 << 0,
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLFunctionDescriptor : NSObject <NSCopying>
 
 /*!
@@ -62,7 +61,7 @@
 
 @end
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLIntersectionFunctionDescriptor : MTLFunctionDescriptor <NSCopying>
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h	2020-07-17 06:24:43.000000000 -0400
@@ -10,7 +10,7 @@
 #import <Metal/MTLDefines.h>
 #import <Metal/MTLLibrary.h>
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLFunctionHandle <NSObject>
 @property (readonly) MTLFunctionType functionType;
 @property (readonly, nonnull) NSString* name;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h	2020-07-17 06:24:42.000000000 -0400
@@ -13,16 +13,16 @@
 @protocol MTLFunction;
 
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 typedef NS_ENUM(NSUInteger, MTLFunctionLogType) {
     MTLFunctionLogTypeValidation   = 0, /// validation
 };
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLLogContainer <NSFastEnumeration>
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLFunctionLogDebugLocation <NSObject>
 @property (readonly, nullable, nonatomic) NSString* functionName;  // faulting function
 @property (readonly, nullable, nonatomic) NSURL* URL;              // source location
@@ -30,7 +30,7 @@
 @property (readonly, nonatomic) NSUInteger column;                 // column in line
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLFunctionLog <NSObject>
 @property (readonly, nonatomic) MTLFunctionLogType type;
 @property (readonly, nullable, nonatomic) NSString* encoderLabel;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h	2020-07-01 15:10:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h	2020-07-17 06:24:43.000000000 -0400
@@ -30,6 +30,7 @@
 {
     MTLHeapTypeAutomatic = 0,
     MTLHeapTypePlacement = 1,
+    MTLHeapTypeSparse API_AVAILABLE(macos(11.0), macCatalyst(14.0)) = 2 ,
 } API_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2020-07-17 06:24:43.000000000 -0400
@@ -22,6 +22,9 @@
     MTLIndirectCommandTypeDrawPatches         API_UNAVAILABLE(tvos) = (1 << 2),
     MTLIndirectCommandTypeDrawIndexedPatches  API_UNAVAILABLE(tvos) = (1 << 3) ,
 
+    MTLIndirectCommandTypeConcurrentDispatch  API_AVAILABLE(ios(13.0),macos(11.0)) = (1 << 5), /* Dispatch threadgroups with concurrent execution */
+
+     MTLIndirectCommandTypeConcurrentDispatchThreads  API_AVAILABLE(ios(13.0),macos(11.0)) = (1 << 6), /* Dispatch threads with concurrent execution */
 } API_AVAILABLE(macos(10.14), ios(12.0));
 
 
@@ -79,6 +82,11 @@
  */
 @property (readwrite, nonatomic) NSUInteger maxFragmentBufferBindCount;
 
+/*!
+ @absract
+ The maximum bind index of kernel (or tile) argument buffers that can be set per command.
+ */
+@property (readwrite, nonatomic) NSUInteger maxKernelBufferBindCount API_AVAILABLE(ios(13.0),macos(11.0));
 
 
 @end
@@ -92,6 +100,7 @@
 -(void)resetWithRange:(NSRange)range;
 
 - (id <MTLIndirectRenderCommand>)indirectRenderCommandAtIndex:(NSUInteger)commandIndex;
+- (id <MTLIndirectComputeCommand>)indirectComputeCommandAtIndex:(NSUInteger)commandIndex API_AVAILABLE(ios(13.0),macos(11.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2020-07-17 06:24:43.000000000 -0400
@@ -43,6 +43,30 @@
 
 @end
 
+API_AVAILABLE(ios(13.0),macos(11.0))
+@protocol MTLIndirectComputeCommand <NSObject>
+- (void)setComputePipelineState:(id <MTLComputePipelineState>)pipelineState API_AVAILABLE(ios(13.0),macos(11.0));
+
+- (void)setKernelBuffer:(id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index;
+
+
+- (void)concurrentDispatchThreadgroups:(MTLSize)threadgroupsPerGrid
+                 threadsPerThreadgroup:(MTLSize)threadsPerThreadgroup;
+- (void)concurrentDispatchThreads:(MTLSize)threadsPerGrid
+            threadsPerThreadgroup:(MTLSize)threadsPerThreadgroup;
+
+- (void)setBarrier;
+
+- (void)clearBarrier;
+
+- (void)setImageblockWidth:(NSUInteger)width height:(NSUInteger)height API_AVAILABLE(ios(14.0), macos(11.0));
+
+- (void)reset;
+
+
+- (void)setThreadgroupMemoryLength:(NSUInteger)length atIndex:(NSUInteger)index;
+- (void)setStageInRegion:(MTLRegion)region;
+@end
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-07-17 06:24:42.000000000 -0400
@@ -11,14 +11,14 @@
 #import <Metal/MTLResource.h>
 #import <Metal/MTLFunctionHandle.h>
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLIntersectionFunctionTableDescriptor : NSObject
 
 @property (nonatomic) NSUInteger functionCount;
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLIntersectionFunctionTable <MTLResource>
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h	2020-07-01 15:14:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h	2020-07-17 06:24:44.000000000 -0400
@@ -75,8 +75,8 @@
     MTLFunctionTypeVertex = 1,
     MTLFunctionTypeFragment = 2,
     MTLFunctionTypeKernel = 3,
-    MTLFunctionTypeVisible API_AVAILABLE(macos(10.16), ios(14.0)) = 5,
-    MTLFunctionTypeIntersection API_AVAILABLE(macos(10.16), ios(14.0)) = 6,
+    MTLFunctionTypeVisible API_AVAILABLE(macos(11.0), ios(14.0)) = 5,
+    MTLFunctionTypeIntersection API_AVAILABLE(macos(11.0), ios(14.0)) = 6,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 
@@ -173,26 +173,26 @@
  @property options
  @abstract The options this function was created with.
  */
-@property (readonly) MTLFunctionOptions options API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readonly) MTLFunctionOptions options API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 @end
 
 typedef NS_ENUM(NSUInteger, MTLLanguageVersion) {
-
     MTLLanguageVersion1_0 API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, macCatalyst) = (1 << 16),
     MTLLanguageVersion1_1 API_AVAILABLE(macos(10.11), ios(9.0)) = (1 << 16) + 1,
     MTLLanguageVersion1_2 API_AVAILABLE(macos(10.12), ios(10.0)) = (1 << 16) + 2,
     MTLLanguageVersion2_0 API_AVAILABLE(macos(10.13), ios(11.0)) = (2 << 16),
     MTLLanguageVersion2_1 API_AVAILABLE(macos(10.14), ios(12.0)) = (2 << 16) + 1,
     MTLLanguageVersion2_2 API_AVAILABLE(macos(10.15), ios(13.0)) = (2 << 16) + 2,
-    MTLLanguageVersion2_3 API_AVAILABLE(macos(10.16), ios(14.0)) = (2 << 16) + 3,
+    MTLLanguageVersion2_3 API_AVAILABLE(macos(11.0), ios(14.0)) = (2 << 16) + 3,
+
 } API_AVAILABLE(macos(10.11), ios(9.0));
 
 typedef NS_ENUM(NSInteger, MTLLibraryType) {
     MTLLibraryTypeExecutable = 0,
     MTLLibraryTypeDynamic = 1,
-} API_AVAILABLE(macos(10.16), ios(14.0));
+} API_AVAILABLE(macos(11.0), ios(14.0));
 
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
 @interface MTLCompileOptions : NSObject <NSCopying>
@@ -227,7 +227,7 @@
  MTLLibraryType is suitable when the compilation result will instead be used to instantiate a MTLDynamicLibrary.
  MTLDynamicLibrary contains no qualified functions, but it's unqualified functions and variables can be used as an external dependency for compiling other libraries.
 */
-@property (readwrite, nonatomic) MTLLibraryType libraryType API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readwrite, nonatomic) MTLLibraryType libraryType API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @property installName
@@ -244,7 +244,7 @@
  This property is ignored when the type property is not set to MTLLibraryTypeDynamic.
  This propery should not be null if the property type is set to MTLLibraryTypeDynamic: the compilation will fail in that scenario.
  */
-@property (readwrite, nullable, copy, nonatomic) NSString *installName API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readwrite, nullable, copy, nonatomic) NSString *installName API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @property libraries
@@ -253,14 +253,14 @@
  When a function from the resulting MTLLibrary is used (either as an MTLFunction, or as an to create a pipeline state, the embedded install names are used to automatically load the MTLDynamicLibrary instances.
  This property can be null if no libraries should be automatically loaded, either because the MTLLibrary has no external dependencies, or because you will use insertLibraries to specify the libraries to use at pipeline creation time.
 */
-@property (readwrite, nullable, copy, nonatomic) NSArray<id<MTLDynamicLibrary>> *libraries API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readwrite, nullable, copy, nonatomic) NSArray<id<MTLDynamicLibrary>> *libraries API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 /*!
  @property preserveInvariance
  @abstract If YES,  set the compiler to compile shaders to preserve invariance.  The default is false.
  */
-@property (readwrite, nonatomic) BOOL preserveInvariance API_AVAILABLE(macos(10.16), macCatalyst(14.0), ios(13.0));
+@property (readwrite, nonatomic) BOOL preserveInvariance API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
 @end
 
 /*!
@@ -328,14 +328,14 @@
  @abstract Create a new MTLFunction object asynchronously.
  */
 - (void)newFunctionWithDescriptor:(nonnull MTLFunctionDescriptor *)descriptor
-                completionHandler:(void (^)(id<MTLFunction> __nullable function, NSError* __nullable error))completionHandler API_AVAILABLE(macos(10.16), ios(14.0));
+                completionHandler:(void (^)(id<MTLFunction> __nullable function, NSError* __nullable error))completionHandler API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @method newFunctionWithDescriptor:error:
  @abstract Create  a new MTLFunction object synchronously.
  */
 - (nullable id <MTLFunction>)newFunctionWithDescriptor:(nonnull MTLFunctionDescriptor *)descriptor
-                                                 error:(__autoreleasing NSError **)error API_AVAILABLE(macos(10.16), ios(14.0));
+                                                 error:(__autoreleasing NSError **)error API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 
@@ -345,7 +345,7 @@
  */
 - (void)newIntersectionFunctionWithDescriptor:(nonnull MTLIntersectionFunctionDescriptor *)descriptor
                             completionHandler:(void (^)(id<MTLFunction> __nullable function, NSError* __nullable error))completionHandler
-    API_AVAILABLE(macos(10.16), ios(14.0));
+    API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @method newIntersectionFunctionWithDescriptor:error:
@@ -353,7 +353,7 @@
  */
 - (nullable id <MTLFunction>)newIntersectionFunctionWithDescriptor:(nonnull MTLIntersectionFunctionDescriptor *)descriptor
                                                              error:(__autoreleasing NSError **)error
-    API_AVAILABLE(macos(10.16), ios(14.0));
+    API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 
@@ -370,7 +370,7 @@
  Libraries with MTLLibraryTypeDynamic can be used to resolve external references in other MTLLibrary from.
  @see MTLCompileOptions
  */
-@property (readonly) MTLLibraryType type API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readonly) MTLLibraryType type API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @property installName
@@ -378,7 +378,7 @@
  @discussion Always nil if the type of the library is not MTLLibraryTypeDynamic.
  @see MTLCompileOptions
  */
-@property (readonly, nullable) NSString* installName API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readonly, nullable) NSString* installName API_AVAILABLE(macos(11.0), ios(14.0));
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h	2020-07-17 06:24:42.000000000 -0400
@@ -13,7 +13,7 @@
 
 @protocol MTLFunction;
 
-MTL_EXTERN API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXTERN API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLLinkedFunctions : NSObject <NSCopying>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h	2020-07-01 15:09:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h	2020-07-17 21:43:14.000000000 -0400
@@ -18,8 +18,7 @@
     MTLPixelFormatA8Unorm      = 1,
     
     MTLPixelFormatR8Unorm                            = 10,
-    MTLPixelFormatR8Unorm_sRGB API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 11,
-
+    MTLPixelFormatR8Unorm_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 11,
     MTLPixelFormatR8Snorm      = 12,
     MTLPixelFormatR8Uint       = 13,
     MTLPixelFormatR8Sint       = 14,
@@ -33,17 +32,17 @@
     MTLPixelFormatR16Float     = 25,
 
     MTLPixelFormatRG8Unorm                            = 30,
-    MTLPixelFormatRG8Unorm_sRGB API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 31,
+    MTLPixelFormatRG8Unorm_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 31,
     MTLPixelFormatRG8Snorm                            = 32,
     MTLPixelFormatRG8Uint                             = 33,
     MTLPixelFormatRG8Sint                             = 34,
 
     /* Packed 16 bit formats */
     
-    MTLPixelFormatB5G6R5Unorm API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 40,
-    MTLPixelFormatA1BGR5Unorm API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 41,
-    MTLPixelFormatABGR4Unorm  API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 42,
-    MTLPixelFormatBGR5A1Unorm API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 43,
+    MTLPixelFormatB5G6R5Unorm API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 40,
+    MTLPixelFormatA1BGR5Unorm API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 41,
+    MTLPixelFormatABGR4Unorm  API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 42,
+    MTLPixelFormatBGR5A1Unorm API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 43,
 
     /* Normal 32 bit formats */
 
@@ -76,8 +75,8 @@
 
     MTLPixelFormatBGR10A2Unorm  API_AVAILABLE(macos(10.13), ios(11.0)) = 94,
 
-    MTLPixelFormatBGR10_XR      API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 554,
-    MTLPixelFormatBGR10_XR_sRGB API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 555,
+    MTLPixelFormatBGR10_XR      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 554,
+    MTLPixelFormatBGR10_XR_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 555,
 
     /* Normal 64 bit formats */
 
@@ -91,8 +90,8 @@
     MTLPixelFormatRGBA16Sint   = 114,
     MTLPixelFormatRGBA16Float  = 115,
 
-    MTLPixelFormatBGRA10_XR      API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 552,
-    MTLPixelFormatBGRA10_XR_sRGB API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 553,
+    MTLPixelFormatBGRA10_XR      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 552,
+    MTLPixelFormatBGRA10_XR_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 553,
 
     /* Normal 128 bit formats */
 
@@ -123,60 +122,75 @@
     MTLPixelFormatBC7_RGBAUnorm_sRGB    API_AVAILABLE(macos(10.11), macCatalyst(13.0)) API_UNAVAILABLE(ios) = 153,
 
     /* PVRTC */
-    MTLPixelFormatPVRTC_RGB_2BPP        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 160,
-    MTLPixelFormatPVRTC_RGB_2BPP_sRGB   API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 161,
-    MTLPixelFormatPVRTC_RGB_4BPP        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 162,
-    MTLPixelFormatPVRTC_RGB_4BPP_sRGB   API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 163,
-    MTLPixelFormatPVRTC_RGBA_2BPP       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 164,
-    MTLPixelFormatPVRTC_RGBA_2BPP_sRGB  API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 165,
-    MTLPixelFormatPVRTC_RGBA_4BPP       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 166,
-    MTLPixelFormatPVRTC_RGBA_4BPP_sRGB  API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 167,
+    MTLPixelFormatPVRTC_RGB_2BPP        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 160,
+    MTLPixelFormatPVRTC_RGB_2BPP_sRGB   API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 161,
+    MTLPixelFormatPVRTC_RGB_4BPP        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 162,
+    MTLPixelFormatPVRTC_RGB_4BPP_sRGB   API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 163,
+    MTLPixelFormatPVRTC_RGBA_2BPP       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 164,
+    MTLPixelFormatPVRTC_RGBA_2BPP_sRGB  API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 165,
+    MTLPixelFormatPVRTC_RGBA_4BPP       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 166,
+    MTLPixelFormatPVRTC_RGBA_4BPP_sRGB  API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 167,
 
     /* ETC2 */
-    MTLPixelFormatEAC_R11Unorm          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 170,
-    MTLPixelFormatEAC_R11Snorm          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 172,
-    MTLPixelFormatEAC_RG11Unorm         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 174,
-    MTLPixelFormatEAC_RG11Snorm         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 176,
-    MTLPixelFormatEAC_RGBA8             API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 178,
-    MTLPixelFormatEAC_RGBA8_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 179,
-
-    MTLPixelFormatETC2_RGB8             API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 180,
-    MTLPixelFormatETC2_RGB8_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 181,
-    MTLPixelFormatETC2_RGB8A1           API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 182,
-    MTLPixelFormatETC2_RGB8A1_sRGB      API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 183,
+    MTLPixelFormatEAC_R11Unorm          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 170,
+    MTLPixelFormatEAC_R11Snorm          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 172,
+    MTLPixelFormatEAC_RG11Unorm         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 174,
+    MTLPixelFormatEAC_RG11Snorm         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 176,
+    MTLPixelFormatEAC_RGBA8             API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 178,
+    MTLPixelFormatEAC_RGBA8_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 179,
+
+    MTLPixelFormatETC2_RGB8             API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 180,
+    MTLPixelFormatETC2_RGB8_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 181,
+    MTLPixelFormatETC2_RGB8A1           API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 182,
+    MTLPixelFormatETC2_RGB8A1_sRGB      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 183,
 
     /* ASTC */
-    MTLPixelFormatASTC_4x4_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 186,
-    MTLPixelFormatASTC_5x4_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 187,
-    MTLPixelFormatASTC_5x5_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 188,
-    MTLPixelFormatASTC_6x5_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 189,
-    MTLPixelFormatASTC_6x6_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 190,
-    MTLPixelFormatASTC_8x5_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 192,
-    MTLPixelFormatASTC_8x6_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 193,
-    MTLPixelFormatASTC_8x8_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 194,
-    MTLPixelFormatASTC_10x5_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 195,
-    MTLPixelFormatASTC_10x6_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 196,
-    MTLPixelFormatASTC_10x8_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 197,
-    MTLPixelFormatASTC_10x10_sRGB       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 198,
-    MTLPixelFormatASTC_12x10_sRGB       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 199,
-    MTLPixelFormatASTC_12x12_sRGB       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 200,
-
-    MTLPixelFormatASTC_4x4_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 204,
-    MTLPixelFormatASTC_5x4_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 205,
-    MTLPixelFormatASTC_5x5_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 206,
-    MTLPixelFormatASTC_6x5_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 207,
-    MTLPixelFormatASTC_6x6_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 208,
-    MTLPixelFormatASTC_8x5_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 210,
-    MTLPixelFormatASTC_8x6_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 211,
-    MTLPixelFormatASTC_8x8_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 212,
-    MTLPixelFormatASTC_10x5_LDR         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 213,
-    MTLPixelFormatASTC_10x6_LDR         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 214,
-    MTLPixelFormatASTC_10x8_LDR         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 215,
-    MTLPixelFormatASTC_10x10_LDR        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 216,
-    MTLPixelFormatASTC_12x10_LDR        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 217,
-    MTLPixelFormatASTC_12x12_LDR        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 218,
-    
-    
+    MTLPixelFormatASTC_4x4_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 186,
+    MTLPixelFormatASTC_5x4_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 187,
+    MTLPixelFormatASTC_5x5_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 188,
+    MTLPixelFormatASTC_6x5_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 189,
+    MTLPixelFormatASTC_6x6_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 190,
+    MTLPixelFormatASTC_8x5_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 192,
+    MTLPixelFormatASTC_8x6_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 193,
+    MTLPixelFormatASTC_8x8_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 194,
+    MTLPixelFormatASTC_10x5_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 195,
+    MTLPixelFormatASTC_10x6_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 196,
+    MTLPixelFormatASTC_10x8_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 197,
+    MTLPixelFormatASTC_10x10_sRGB       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 198,
+    MTLPixelFormatASTC_12x10_sRGB       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 199,
+    MTLPixelFormatASTC_12x12_sRGB       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 200,
+
+    MTLPixelFormatASTC_4x4_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 204,
+    MTLPixelFormatASTC_5x4_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 205,
+    MTLPixelFormatASTC_5x5_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 206,
+    MTLPixelFormatASTC_6x5_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 207,
+    MTLPixelFormatASTC_6x6_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 208,
+    MTLPixelFormatASTC_8x5_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 210,
+    MTLPixelFormatASTC_8x6_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 211,
+    MTLPixelFormatASTC_8x8_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 212,
+    MTLPixelFormatASTC_10x5_LDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 213,
+    MTLPixelFormatASTC_10x6_LDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 214,
+    MTLPixelFormatASTC_10x8_LDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 215,
+    MTLPixelFormatASTC_10x10_LDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 216,
+    MTLPixelFormatASTC_12x10_LDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 217,
+    MTLPixelFormatASTC_12x12_LDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 218,
+    
+    
+    // ASTC HDR (High Dynamic Range) Formats
+    MTLPixelFormatASTC_4x4_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 222,
+    MTLPixelFormatASTC_5x4_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 223,
+    MTLPixelFormatASTC_5x5_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 224,
+    MTLPixelFormatASTC_6x5_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 225,
+    MTLPixelFormatASTC_6x6_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 226,
+    MTLPixelFormatASTC_8x5_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 228,
+    MTLPixelFormatASTC_8x6_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 229,
+    MTLPixelFormatASTC_8x8_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 230,
+    MTLPixelFormatASTC_10x5_HDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 231,
+    MTLPixelFormatASTC_10x6_HDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 232,
+    MTLPixelFormatASTC_10x8_HDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 233,
+    MTLPixelFormatASTC_10x10_HDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 234,
+    MTLPixelFormatASTC_12x10_HDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 235,
+    MTLPixelFormatASTC_12x12_HDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 236,
     /*!
      @constant MTLPixelFormatGBGR422
      @abstract A pixel format where the red and green channels are subsampled horizontally.  Two pixels are stored in 32 bits, with shared red and blue values, and unique green values.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2020-07-17 06:24:43.000000000 -0400
@@ -525,6 +525,94 @@
 
 -(void)drawIndexedPatches:(NSUInteger)numberOfPatchControlPoints patchIndexBuffer:(nullable id <MTLBuffer>)patchIndexBuffer patchIndexBufferOffset:(NSUInteger)patchIndexBufferOffset controlPointIndexBuffer:(id <MTLBuffer>)controlPointIndexBuffer controlPointIndexBufferOffset:(NSUInteger)controlPointIndexBufferOffset indirectBuffer:(id <MTLBuffer>)indirectBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(macos(10.12), ios(12.0)) API_UNAVAILABLE(tvos);
 
+/*!
+ @property tileWidth:
+ @abstract The width of the tile for this render pass.
+ */
+@property (readonly) NSUInteger tileWidth API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+
+/*!
+ @property tileHeight:
+ @abstract The height of the tile for this render pass.
+ */
+@property (readonly) NSUInteger tileHeight API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/* Tile Resources */
+
+/*!
+ @method setTileBytes:length:atIndex:
+ @brief Set the data (by copy) for a given tile buffer binding point.  This will remove any existing MTLBuffer from the binding point.
+ */
+- (void)setTileBytes:(const void *)bytes length:(NSUInteger)length atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method setTileBuffer:offset:atIndex:
+ @brief Set a global buffer for all tile shaders at the given bind point index.
+ */
+- (void)setTileBuffer:(nullable id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method setTileBufferOffset:atIndex:
+ @brief Set the offset within the current global buffer for all tile shaders at the given bind point index.
+ */
+- (void)setTileBufferOffset:(NSUInteger)offset atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method setTileBuffers:offsets:withRange:
+ @brief Set an array of global buffers for all tile shaders with the given bind point range.
+ */
+- (void)setTileBuffers:(const id <MTLBuffer> __nullable [__nonnull])buffers offsets:(const NSUInteger [__nonnull])offsets withRange:(NSRange)range API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method setTileTexture:atIndex:
+ @brief Set a global texture for all tile shaders at the given bind point index.
+ */
+- (void)setTileTexture:(nullable id <MTLTexture>)texture atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method setTileTextures:withRange:
+ @brief Set an array of global textures for all tile shaders with the given bind point range.
+ */
+- (void)setTileTextures:(const id <MTLTexture> __nullable [__nonnull])textures withRange:(NSRange)range API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method setTileSamplerState:atIndex:
+ @brief Set a global sampler for all tile shaders at the given bind point index.
+ */
+- (void)setTileSamplerState:(nullable id <MTLSamplerState>)sampler atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method setTileSamplerStates:withRange:
+ @brief Set an array of global samplers for all fragment shaders with the given bind point range.
+ */
+- (void)setTileSamplerStates:(const id <MTLSamplerState> __nullable [__nonnull])samplers withRange:(NSRange)range API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method setTileSamplerState:lodMinClamp:lodMaxClamp:atIndex:
+ @brief Set a global sampler for all tile shaders at the given bind point index.
+ */
+- (void)setTileSamplerState:(nullable id <MTLSamplerState>)sampler lodMinClamp:(float)lodMinClamp lodMaxClamp:(float)lodMaxClamp atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+
+/*!
+ @method setTileSamplerStates:lodMinClamps:lodMaxClamps:withRange:
+ @brief Set an array of global samplers for all tile shaders with the given bind point range.
+ */
+- (void)setTileSamplerStates:(const id <MTLSamplerState> __nullable [__nonnull])samplers lodMinClamps:(const float [__nonnull])lodMinClamps lodMaxClamps:(const float [__nonnull])lodMaxClamps withRange:(NSRange)range API_AVAILABLE(ios(11.0), macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method dispatchThreadsPerTile:
+ @brief dispatch threads to perform a mid-render compute operation.
+ */
+- (void)dispatchThreadsPerTile:(MTLSize)threadsPerTile API_AVAILABLE(macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @method setThreadgroupMemoryLength:offset:atIndex:
+ @brief Set the size of the threadgroup memory argument at the given bind point index and offset.
+ */
+- (void)setThreadgroupMemoryLength:(NSUInteger)length offset:(NSUInteger)offset atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
+
 
 /*!
  * @method useResource:usage:
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2020-07-17 21:43:13.000000000 -0400
@@ -220,7 +220,7 @@
 
 @end
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLRenderPassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
 /*!
 @property sampleBuffer
@@ -230,7 +230,7 @@
 If any of the sample indices are specified as MTLCounterDontSample, no sample
 will be taken for that action.
 */
-@property (nullable, nonatomic, retain) id<MTLCounterSampleBuffer> sampleBuffer API_AVAILABLE(macos(10.16), ios(14.0));
+@property (nullable, nonatomic, retain) id<MTLCounterSampleBuffer> sampleBuffer API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @property startOfVertexSampleIndex
@@ -240,7 +240,7 @@
  @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
  this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
  */
-@property (nonatomic) NSUInteger startOfVertexSampleIndex API_AVAILABLE(macos(10.16), ios(14.0));
+@property (nonatomic) NSUInteger startOfVertexSampleIndex API_AVAILABLE(macos(11.0), ios(14.0));
 /*!
  @property endOfVertexSampleIndex
  @abstract The sample index to use to store the sample taken at the end of
@@ -249,7 +249,7 @@
  @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
  this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
  */
-@property (nonatomic) NSUInteger endOfVertexSampleIndex API_AVAILABLE(macos(10.16), ios(14.0));
+@property (nonatomic) NSUInteger endOfVertexSampleIndex API_AVAILABLE(macos(11.0), ios(14.0));
 /*!
  @property startOfFragmentSampleIndex
  @abstract The sample index to use to store the sample taken at the start of
@@ -258,7 +258,7 @@
  @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
  this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
  */
-@property (nonatomic) NSUInteger startOfFragmentSampleIndex API_AVAILABLE(macos(10.16), ios(14.0));
+@property (nonatomic) NSUInteger startOfFragmentSampleIndex API_AVAILABLE(macos(11.0), ios(14.0));
 /*!
  @property endOfFragmentSampleIndex
  @abstract The sample index to use to store the sample taken at the end of
@@ -267,10 +267,10 @@
  @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
  this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
  */
-@property (nonatomic) NSUInteger endOfFragmentSampleIndex API_AVAILABLE(macos(10.16), ios(14.0));
+@property (nonatomic) NSUInteger endOfFragmentSampleIndex API_AVAILABLE(macos(11.0), ios(14.0));
 @end
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLRenderPassSampleBufferAttachmentDescriptorArray : NSObject
 /* Individual attachment state access */
 - (MTLRenderPassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
@@ -312,7 +312,31 @@
 @property (nonatomic) NSUInteger renderTargetArrayLength API_AVAILABLE(macos(10.11), ios(12.0)) API_UNAVAILABLE(tvos);
 
 
+/*!
+ @property imageblockSampleLength:
+ @abstract The per sample size in bytes of the largest explicit imageblock layout in the renderPass.
+ */
+@property (nonatomic) NSUInteger imageblockSampleLength API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @property threadgroupMemoryLength:
+ @abstract The per tile size in bytes of the persistent threadgroup memory allocation.
+ */
+@property (nonatomic) NSUInteger threadgroupMemoryLength API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 
+/*!
+ @property tileWidth:
+ @abstract The width in pixels of the tile.
+ @discssion Defaults to 0. Zero means Metal chooses a width that fits within the local memory.
+ */
+@property (nonatomic) NSUInteger tileWidth API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+/*!
+ @property tileHeight:
+ @abstract The height in pixels of the tile.
+ @discssion Defaults to 0. Zero means Metal chooses a height that fits within the local memory.
+ */
+@property (nonatomic) NSUInteger tileHeight API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 
 /*!
  @property defaultRasterSampleCount:
@@ -363,7 +387,7 @@
  @property sampleBufferAttachments
  @abstract An array of sample buffers and associated sample indices.
  */
-@property (readonly) MTLRenderPassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readonly) MTLRenderPassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments API_AVAILABLE(macos(11.0), ios(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2020-07-17 21:41:13.000000000 -0400
@@ -130,6 +130,7 @@
 
 @property (nullable, readonly) NSArray <MTLArgument *> *vertexArguments;
 @property (nullable, readonly) NSArray <MTLArgument *> *fragmentArguments;
+@property (nullable, readonly) NSArray <MTLArgument *> *tileArguments API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 @end
 
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
@@ -173,18 +174,12 @@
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
  @see MTLBinaryArchive
  */
-@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(10.16), ios(14.0));
+@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @method reset
@@ -206,17 +201,34 @@
 @property (nullable, readonly) NSString *label;
 @property (readonly) id <MTLDevice> device;
 
+/*!
+ @property maxTotalThreadsPerThreadgroup
+ @abstract The maximum total number of threads that can be in a single threadgroup.
+ */
+@property (readonly) NSUInteger maxTotalThreadsPerThreadgroup API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 
+/*!
+ @property threadgroupSizeMatchesTileSize
+ @abstract Returns true when the pipeline state requires a threadgroup size equal to the tile size
+ */
+@property (readonly) BOOL threadgroupSizeMatchesTileSize API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 
 
 
-@property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(macos(10.14), ios(12.0));
+/*!
+ @property imageblockSampleLength
+ @brief Returns imageblock memory length used by a single sample when rendered using this pipeline.
+ */
+@property (readonly) NSUInteger imageblockSampleLength API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 
 /*!
- @property textureWriteRoundingMode
- @abstract Get the rounding mode for writing to floating point textures and render targets.
+ @method imageblockMemoryLengthForDimensions:sampleCount:
+ @brief Returns imageblock memory length for given image block dimensions. Dimensions must be valid tile dimensions.
  */
-@property (readonly) MTLRoundingMode textureWriteRoundingMode API_AVAILABLE(macos(10.16), ios(14.0));
+- (NSUInteger)imageblockMemoryLengthForDimensions:(MTLSize)imageblockDimensions API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
+
+
+@property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(macos(10.14), ios(12.0));
 
 @end
 
@@ -232,5 +244,74 @@
 @end
 
 
+MTL_EXPORT API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)
+@interface MTLTileRenderPipelineColorAttachmentDescriptor : NSObject <NSCopying>
+
+/*! Pixel format.  Defaults to MTLPixelFormatInvalid */
+@property (nonatomic) MTLPixelFormat pixelFormat;
+
+@end
+
+MTL_EXPORT API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)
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
+MTL_EXPORT API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)
+@interface MTLTileRenderPipelineDescriptor : NSObject <NSCopying>
+
+/*!
+ @property label:
+ @abstract The descriptor label.
+ */
+@property (copy, nonatomic, nullable) NSString *label;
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
+@property (readonly) MTLPipelineBufferDescriptorArray *tileBuffers API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0));
+
+/*!
+ @property maxTotalThreadsPerThreadgroup
+ @abstract Optional property. Set the maxTotalThreadsPerThreadgroup. If it is not set, returns zero.
+ */
+@property (readwrite, nonatomic) NSUInteger maxTotalThreadsPerThreadgroup API_AVAILABLE(macos(10.15), ios(12.0));
+
+/*!
+ @property binaryArchives
+ @abstract The set of MTLBinaryArchive to search for compiled code when creating the pipeline state.
+ @discussion Accelerate pipeline state creation by providing archives of compiled code such that no compilation needs to happen on the fast path.
+ @see MTLBinaryArchive
+ */
+@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(11.0), ios(14.0));
+
+- (void)reset;
+
+@end
+
+
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2020-07-17 21:43:14.000000000 -0400
@@ -82,7 +82,7 @@
     MTLStorageModeShared  = 0,
     MTLStorageModeManaged API_AVAILABLE(macos(10.11), macCatalyst(13.0)) API_UNAVAILABLE(ios) = 1,
     MTLStorageModePrivate = 2,
-    MTLStorageModeMemoryless API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 3,
+    MTLStorageModeMemoryless API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 3,
 } API_AVAILABLE(macos(10.11), ios(9.0));
 
 /*!
@@ -171,10 +171,10 @@
     MTLResourceCPUCacheModeDefaultCache  = MTLCPUCacheModeDefaultCache  << MTLResourceCPUCacheModeShift,
     MTLResourceCPUCacheModeWriteCombined = MTLCPUCacheModeWriteCombined << MTLResourceCPUCacheModeShift,
 
-    MTLResourceStorageModeShared     API_AVAILABLE(macos(10.11), ios(9.0))  = MTLStorageModeShared     << MTLResourceStorageModeShift,
-    MTLResourceStorageModeManaged    API_AVAILABLE(macos(10.11), macCatalyst(13.0)) API_UNAVAILABLE(ios)   = MTLStorageModeManaged    << MTLResourceStorageModeShift,
-    MTLResourceStorageModePrivate    API_AVAILABLE(macos(10.11), ios(9.0))  = MTLStorageModePrivate    << MTLResourceStorageModeShift,
-    MTLResourceStorageModeMemoryless API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = MTLStorageModeMemoryless << MTLResourceStorageModeShift,    
+    MTLResourceStorageModeShared API_AVAILABLE(macos(10.11), ios(9.0)) = MTLStorageModeShared << MTLResourceStorageModeShift,
+    MTLResourceStorageModeManaged API_AVAILABLE(macos(10.11), macCatalyst(13.0)) API_UNAVAILABLE(ios) = MTLStorageModeManaged << MTLResourceStorageModeShift,
+    MTLResourceStorageModePrivate API_AVAILABLE(macos(10.11), ios(9.0)) = MTLStorageModePrivate << MTLResourceStorageModeShift,
+    MTLResourceStorageModeMemoryless API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = MTLStorageModeMemoryless << MTLResourceStorageModeShift,
     
     MTLResourceHazardTrackingModeDefault API_AVAILABLE(macos(10.13), ios(10.0)) = MTLHazardTrackingModeDefault << MTLResourceHazardTrackingModeShift,
     MTLResourceHazardTrackingModeUntracked API_AVAILABLE(macos(10.13), ios(10.0)) = MTLHazardTrackingModeUntracked << MTLResourceHazardTrackingModeShift,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h	2020-07-17 06:24:44.000000000 -0400
@@ -0,0 +1,116 @@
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
+#import <Metal/MTLResourceStatePass.h>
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
+typedef NS_ENUM(NSUInteger, MTLSparseTextureMappingMode)
+{
+    MTLSparseTextureMappingModeMap   = 0,
+    MTLSparseTextureMappingModeUnmap = 1,
+} API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+/*!
+ @enum MTLMapIndirectArguments
+ @abstract Structure describing indirect mapping region. This structure is used to populate a buffer for the method  'MTLResourceStateCommandEncoder updateTextureMapping:indirectBuffer:indirectBufferOffset:'
+ @discussion The correct data format for the buffer used in 'MTLResourceStateCommandEncoder updateTextureMapping:indirectBuffer:indirectBufferOffset: is the following:
+ 
+ struct MTLMapIndirectBufferFormat{
+     uint32_t numMappings;
+     MTLMapIndirectArguments mappings[numMappings];
+ }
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
+@optional
+/*!
+ @method updateTextureMappings:regions:mipLevels:slices:numRegions:mode:
+ @abstract Updates multiple regions within a sparse texture.
+ */
+-(void) updateTextureMappings:(id<MTLTexture>) texture
+                         mode:(const MTLSparseTextureMappingMode)mode
+                      regions:(const MTLRegion[_Nonnull])regions
+                    mipLevels:(const NSUInteger[_Nonnull])mipLevels
+                       slices:(const NSUInteger[_Nonnull])slices
+                   numRegions:(NSUInteger)numRegions API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+/*!
+ @method updateTextureMapping:region:mipLevel:slice:mode:
+ @abstract Updates mapping for given sparse texture
+ */
+-(void) updateTextureMapping:(id<MTLTexture>) texture
+                        mode:(const MTLSparseTextureMappingMode)mode
+                      region:(const MTLRegion)region
+                    mipLevel:(const NSUInteger)mipLevel
+                       slice:(const NSUInteger)slice API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+/*!
+ @method updateTextureMapping:indirectBuffer:indirectBufferOffset:
+ @abstract Updates mapping for given sparse texture. Updates are driven via a MTLBuffer with the structure format defined by MTLMapIndirectBufferFormat.
+ 
+  struct MTLMapIndirectBufferFormat{
+      uint32_t numMappings;
+      MTLMapIndirectArguments mappings[numMappings]; 
+  }
+ */
+-(void) updateTextureMapping:(id<MTLTexture>) texture
+                        mode:(const MTLSparseTextureMappingMode)mode
+              indirectBuffer:(id<MTLBuffer>)indirectBuffer
+        indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+/*!
+ @method updateFence:
+ @abstract Update the fence to capture all GPU work so far enqueued by this encoder.
+ @discussion The fence is updated at kernel submission to maintain global order and prevent deadlock.
+ Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
+ */
+- (void)updateFence:(id <MTLFence>)fence API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+/*!
+ @method waitForFence:
+ @abstract Prevent further GPU work until the fence is reached.
+ @discussion The fence is evaluated at kernel submision to maintain global order and prevent deadlock.
+ Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
+ */
+- (void)waitForFence:(id <MTLFence>)fence API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+
+@required
+
+@end
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h	2020-07-17 06:24:43.000000000 -0400
@@ -2,7 +2,6 @@
 //  MTLResourceStatePass.h
 //  Metal
 //
-//  Created by Rini Patel on 2/27/20.
 //  Copyright © 2020 Apple, Inc. All rights reserved.
 //
 
@@ -10,3 +9,79 @@
 #import <Metal/MTLDefines.h>
 
 
+#import <Metal/MTLTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+@protocol MTLDevice;
+
+@protocol MTLCounterSampleBuffer;
+#define MTLCounterDontSample ((NSUInteger)-1)
+#define MTLMaxResourceStatePassSampleBuffers 4
+
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
+@interface MTLResourceStatePassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
+/*!
+@property sampleBuffer
+@abstract The sample buffer to store samples for the resourceState-pass defined samples.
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
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a resourceState pass will fail.
+ */
+@property (nonatomic) NSUInteger startOfEncoderSampleIndex;
+
+/*!
+ @property endOfEncoderSampleIndex
+ @abstract The sample index to use to store the sample taken at the end of
+ Command encoder processing.  Setting the value to MTLCounterDontSample will cause
+ this sample to be omitted.
+ @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
+ this sample index is invalid and must be set to MTLCounterDontSample or creation of a resourceState pass will fail.
+ */
+@property (nonatomic) NSUInteger endOfEncoderSampleIndex;
+
+@end
+
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
+@interface MTLResourceStatePassSampleBufferAttachmentDescriptorArray : NSObject
+/* Individual attachment state access */
+- (MTLResourceStatePassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
+
+/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
+- (void)setObject:(nullable MTLResourceStatePassSampleBufferAttachmentDescriptor *)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
+
+@end
+
+/*!
+ @class MTLResourceStatePassDescriptor
+ @abstract MTLResourceStatePassDescriptor represents a collection of attachments to be used to create a concrete resourceState command encoder
+ */
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
+@interface MTLResourceStatePassDescriptor : NSObject <NSCopying>
+
+/*!
+ @method resourceStatePassDescriptor
+ @abstract Create an autoreleased default frame buffer descriptor
+ */
++ (MTLResourceStatePassDescriptor *)resourceStatePassDescriptor;
+
+
+/*!
+ @property sampleBufferAttachments
+ @abstract An array of sample buffers and associated sample indices.
+ */
+@property (readonly) MTLResourceStatePassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments API_AVAILABLE(macos(11.0), ios(14.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLSampler.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLSampler.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLSampler.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLSampler.h	2020-07-17 21:43:13.000000000 -0400
@@ -174,7 +174,7 @@
  @abstract If YES, an average level of detail will be used when sampling from a texture. If NO, no averaging is performed.
  @discussion lodAverage defaults to NO. This option is a performance hint. An implementation is free to ignore this property.
  */
-@property (nonatomic) BOOL lodAverage API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, macCatalyst);
+@property (nonatomic) BOOL lodAverage API_AVAILABLE(ios(9.0), macos(11.0), macCatalyst(14.0));
 
 /*!
  @property compareFunction
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2020-07-17 06:24:42.000000000 -0400
@@ -371,6 +371,22 @@
  */
 @property (readonly, getter = isFramebufferOnly) BOOL framebufferOnly;
 
+@optional
+/*!
+ @property firstMipmapInTail
+ @abstract For sparse textures this property returns index of first mipmap that is packed in tail.
+ Mapping this mipmap level will map all subsequent mipmap levels.
+ */
+@property (readonly) NSUInteger firstMipmapInTail API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+/*!
+ @property tailSizeInBytes
+ @abstract Amount of memory in bytes required to map sparse texture tail.
+ */
+@property (readonly) NSUInteger tailSizeInBytes API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+
+@property (readonly) BOOL isSparse API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
+@required
 
 /*!
  @property allowGPUOptimizedContents
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	2020-07-17 06:24:43.000000000 -0400
@@ -11,7 +11,7 @@
 #import <Metal/MTLResource.h>
 #import <Metal/MTLFunctionHandle.h>
 
-MTL_EXPORT API_AVAILABLE(macos(10.16), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLVisibleFunctionTableDescriptor : NSObject
 
 /*!
@@ -28,7 +28,7 @@
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @protocol MTLVisibleFunctionTable <MTLResource>
 
 - (void)setFunction:(nullable id <MTLFunctionHandle>)function atIndex:(NSUInteger)index;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-06-09 23:50:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-07-17 02:24:43.000000000 -0400
@@ -222,6 +222,34 @@
   SwiftName: astc_12x10_ldr
 - Name: MTLPixelFormatASTC_12x12_LDR
   SwiftName: astc_12x12_ldr
+- Name: MTLPixelFormatASTC_4x4_HDR          
+  SwiftName: astc_4x4_hdr
+- Name: MTLPixelFormatASTC_5x4_HDR          
+  SwiftName: astc_5x4_hdr
+- Name: MTLPixelFormatASTC_5x5_HDR          
+  SwiftName: astc_5x5_hdr
+- Name: MTLPixelFormatASTC_6x5_HDR          
+  SwiftName: astc_6x5_hdr
+- Name: MTLPixelFormatASTC_6x6_HDR          
+  SwiftName: astc_6x6_hdr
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
@@ -485,6 +513,12 @@
   - Selector: 'computeCommandEncoderWithDispatchType:'
     SwiftName: makeComputeCommandEncoder(dispatchType:)
     MethodKind: Instance
+  - Selector: 'resourceStateCommandEncoder'
+    SwiftName: makeResourceStateCommandEncoder()
+    MethodKind: Instance
+  - Selector: 'resourceStateCommandEncoderWithDescriptor'
+    SwiftName: makeResourceStateCommandEncoder(descriptor:)
+    MethodKind: Instance
   - Selector: 'parallelRenderCommandEncoderWithDescriptor:'
     SwiftName: makeParallelRenderCommandEncoder(descriptor:)
     MethodKind: Instance
@@ -597,6 +631,12 @@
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
@@ -649,6 +689,12 @@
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
@@ -831,6 +877,13 @@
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
@@ -982,6 +1035,39 @@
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
@@ -1097,6 +1183,9 @@
   - Selector: 'resetWithRange:'
     MethodKind: Instance
     SwiftPrivate: true
+  - Selector: 'indirectComputeCommandAtIndex:'
+    SwiftName: indirectComputeCommandAt(_:)
+    MethodKind: Instance
 - Name: MTLIndirectRenderCommand
   Methods:
   - Selector: 'setVertexBuffer:offset:atIndex:'
@@ -1105,6 +1194,17 @@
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
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h	2020-06-09 23:59:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h	2020-07-17 02:24:43.000000000 -0400
@@ -38,6 +38,7 @@
 #import <Metal/MTLFence.h>
 #import <Metal/MTLEvent.h>
 #import <Metal/MTLFunctionLog.h>
+#import <Metal/MTLResourceStateCommandEncoder.h>
 #import <Metal/MTLAccelerationStructureCommandEncoder.h>
 #import <Metal/MTLRasterizationRate.h>
 #import <Metal/MTLDynamicLibrary.h>

```