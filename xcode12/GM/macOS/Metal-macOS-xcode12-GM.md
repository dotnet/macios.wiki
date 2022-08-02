#Metal.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,266 +0,0 @@
-//
-//  MTLAccelerationStructure.h
-//  Metal
-//
-//  Copyright (c) 2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <Metal/MTLDefines.h>
-#import <Metal/MTLTypes.h>
-#import <Metal/MTLArgument.h>
-#import <Metal/MTLStageInputOutputDescriptor.h>
-#import <Metal/MTLRenderCommandEncoder.h>
-#import <Metal/MTLAccelerationStructureTypes.h>
-#import <Metal/MTLResource.h>
-
-
-@protocol MTLBuffer;
-@protocol MTLAccelerationStructure;
-
-typedef NS_OPTIONS(NSUInteger, MTLAccelerationStructureUsage) {
-    /**
-     * @brief Default usage
-     */
-    MTLAccelerationStructureUsageNone = 0,
-    
-    /**
-     * @brief Enable refitting for this acceleration structure. Note that this may reduce
-     * acceleration structure quality.
-     */
-    MTLAccelerationStructureUsageRefit = (1 << 0),
-   
-    /**
-     * @brief Prefer building this acceleration structure quickly at the cost of reduced ray
-     * tracing performance.
-     */
-    MTLAccelerationStructureUsagePreferFastBuild = (1 << 1),
-} API_AVAILABLE(macos(11.0), ios(14.0));
-
-typedef NS_OPTIONS(unsigned int, MTLAccelerationStructureInstanceOptions) {
-    /**
-     * @brief No options
-     */
-    MTLAccelerationStructureInstanceOptionNone = 0,
-
-    /**
-     * @brief Disable triangle back or front face culling
-     */
-    MTLAccelerationStructureInstanceOptionDisableTriangleCulling = (1 << 0),
-
-    /**
-     * @brief Disable triangle back or front face culling
-     */
-    MTLAccelerationStructureInstanceOptionTriangleFrontFacingWindingCounterClockwise = (1 << 1),
-
-    /**
-     * @brief Geometry is opaque
-     */
-    MTLAccelerationStructureInstanceOptionOpaque = (1 << 2),
-
-    /**
-     * @brief Geometry is non-opaque
-     */
-    MTLAccelerationStructureInstanceOptionNonOpaque = (1 << 3),
-} API_AVAILABLE(macos(11.0), ios(14.0));
-
-/**
- * @brief Base class for acceleration structure descriptors. Do not use this class directly. Use
- * one of the derived classes instead.
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLAccelerationStructureDescriptor : NSObject <NSCopying>
-
-@property (nonatomic) MTLAccelerationStructureUsage usage;
-
-@end
-
-/**
- * @brief Base class for all geometry descriptors. Do not use this class directly. Use one of the derived
- * classes instead.
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLAccelerationStructureGeometryDescriptor : NSObject <NSCopying>
-
-@property (nonatomic) NSUInteger intersectionFunctionTableOffset;
-
-/**
- * @brief Whether the geometry is opaque
- */
-@property (nonatomic) BOOL opaque;
-
-/**
- * @brief Whether intersection functions may be invoked more than once per ray/primitive
- * intersection. Defaults to YES.
- */
-@property (nonatomic) BOOL allowDuplicateIntersectionFunctionInvocation;
-
-@end
-
-/**
- * @brief Descriptor for a primitive acceleration structure
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLPrimitiveAccelerationStructureDescriptor : MTLAccelerationStructureDescriptor
-
-/**
- * @brief Array of geometry descriptors
- */
-@property (nonatomic, retain) NSArray <MTLAccelerationStructureGeometryDescriptor *> * _Nullable geometryDescriptors;
-
-+ (_Nonnull instancetype)descriptor;
-
-@end
-
-/**
- * @brief Descriptor for triangle geometry
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLAccelerationStructureTriangleGeometryDescriptor : MTLAccelerationStructureGeometryDescriptor
-
-/**
- * @brief Vertex buffer containing triangle vertices. Each vertex must consist of three 32-bit floats
- * encoding X, Y, and Z position. Must not be nil.
- */
-@property (nonatomic, retain) id <MTLBuffer> _Nullable vertexBuffer;
-
-/**
- * @brief Vertex buffer offset. Must be a multiple of the vertex stride and must be aligned to the
- * platform's buffer offset alignment.
- */
-@property (nonatomic) NSUInteger vertexBufferOffset;
-
-/**
- * @brief Stride, in bytes, between vertices in the vertex buffer. Must be at least 12 bytes and must be a
- * multiple of 4 bytes. Defaults to 12 bytes.
- */
-@property (nonatomic) NSUInteger vertexStride;
-
-/**
- * Optional index buffer containing references to vertices in the vertex buffer. May be nil.
- */
-@property (nonatomic, retain) id <MTLBuffer> _Nullable indexBuffer;
-
-/**
- * @brief Index buffer offset. Must be a multiple of the index data type size and must be aligned to both
- * the index data type's alignment and the platform's buffer offset alignment.
- */
-@property (nonatomic) NSUInteger indexBufferOffset;
-
-/**
- * @brief Index type
- */
-@property (nonatomic) MTLIndexType indexType;
-
-/**
- * @brief Number of triangles
- */
-@property (nonatomic) NSUInteger triangleCount;
-
-+ (_Nonnull instancetype)descriptor;
-
-@end
-
-/**
- * @brief Descriptor for bounding box geometry
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLAccelerationStructureBoundingBoxGeometryDescriptor : MTLAccelerationStructureGeometryDescriptor
-
-/**
- * @brief Bounding box buffer containing MTLAxisAlignedBoundingBoxes. Must not be nil.
- */
-@property (nonatomic, retain) id <MTLBuffer> _Nullable boundingBoxBuffer;
-
-/**
- * @brief Bounding box buffer offset. Must be a multiple of the bounding box stride and must be
- * aligned to the platform's buffer offset alignment.
- */
-@property (nonatomic) NSUInteger boundingBoxBufferOffset;
-
-/**
- * @brief Stride, in bytes, between bounding boxes in the bounding box buffer. Must be at least 24
- * bytes and must be a multiple of 4 bytes. Defaults to 24 bytes.
- */
-@property (nonatomic) NSUInteger boundingBoxStride;
-
-/**
- * @brief Number of bounding boxes
- */
-@property (nonatomic) NSUInteger boundingBoxCount;
-
-+ (_Nonnull instancetype)descriptor;
-
-@end
-
-typedef struct {
-    /**
-     * @brief Transformation matrix describing how to transform the bottom-level acceleration structure.
-     */
-    MTLPackedFloat4x3 transformationMatrix;
-
-    /**
-     * @brief Instance options
-     */
-    MTLAccelerationStructureInstanceOptions options;
-    
-    /**
-     * @brief Instance mask used to ignore geometry during ray tracing
-     */
-    unsigned int mask;
-
-    /**
-     * @brief Used to index into intersection function tables
-     */
-    unsigned int intersectionFunctionTableOffset;
-    
-    /**
-     * @brief Acceleration structure index to use for this instance
-     */
-    unsigned int accelerationStructureIndex;
-} MTLAccelerationStructureInstanceDescriptor;
-
-/**
- * @brief Descriptor for an instance acceleration structure
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLInstanceAccelerationStructureDescriptor : MTLAccelerationStructureDescriptor
-
-/**
- * @brief Buffer containing MTLAccelerationStructureInstanceDescriptors
- */
-@property (nonatomic, retain) id <MTLBuffer> _Nullable instanceDescriptorBuffer;
-
-/**
- * @brief Offset into the instance descriptor buffer. Must be a multiple of 64 bytes and must be
- * aligned to the platform's buffer offset alignment.
- */
-@property (nonatomic) NSUInteger instanceDescriptorBufferOffset;
-
-/**
- * @brief Stride, in bytes, between instance descriptors in the instance descriptor buffer. Must
- * be at least 64 bytes and must be a multiple of 4 bytes. Defaults to 64 bytes.
- */
-@property (nonatomic) NSUInteger instanceDescriptorStride;
-
-/**
- * @brief Number of instance descriptors
- */
-@property (nonatomic) NSUInteger instanceCount;
-
-/**
- * @brief Acceleration structures to be instanced
- */
-@property (nonatomic, retain) NSArray <id <MTLAccelerationStructure>> * _Nullable instancedAccelerationStructures;
-
-+ (_Nonnull instancetype)descriptor;
-
-@end
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLAccelerationStructure <MTLResource>
-
-@property (nonatomic, readonly) NSUInteger size;
-
-@end
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureCommandEncoder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureCommandEncoder.h	2020-08-21 13:01:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureCommandEncoder.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,201 +0,0 @@
-//
-//  MTLAccelerationStructureCommandEncoder.h
-//  Metal
-//
-//  Created by atatarinov on 12/3/19.
-//  Copyright © 2019 Apple, Inc. All rights reserved.
-
-
-#import <Foundation/Foundation.h>
-#import <Metal/MTLDefines.h>
-#import <Metal/MTLTypes.h>
-#import <Metal/MTLBuffer.h>
-#import <Metal/MTLArgument.h>
-#import <Metal/MTLCommandEncoder.h>
-#import <Metal/MTLFence.h>
-#import <Metal/MTLCommandBuffer.h>
-#import <Metal/MTLAccelerationStructure.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLAccelerationStructureCommandEncoder <MTLCommandEncoder>
-
-/*!
- * @brief Encode an acceleration structure build into the command buffer. All bottom-level acceleration
- * structure builds must have completed before a top-level acceleration structure build may begin. Note
- * that this requires the use of fences and multiple acceleration structure encoders if the acceleration
- * structures are allocated from heaps. The resulting acceleration structure will not retain any
- * references to the input vertex buffer, instance buffer, etc.
- *
- * The acceleration structure build will not be completed until the command buffer has been committed
- * and finished executing. However, it is safe to encode ray tracing work against the acceleration
- * structure as long as the command buffers are scheduled and synchronized such that the command buffer
- * will have completed by the time the ray tracing starts.
- *
- * The acceleration structure and scratch buffer must be at least the size returned by the
- * [MTLDevice accelerationStructureSizesWithDescriptor:] query.
- *
- * @param accelerationStructure Acceleration structure storage to build into
- * @param descriptor            Object describing the acceleration structure to build
- * @param scratchBuffer         Scratch buffer to use while building the acceleration structure. The
- *                              contents may be overwritten and are undefined after the build has
- *                              started/completed.
- * @param scratchBufferOffset   Offset into the scratch buffer
- */
-- (void)buildAccelerationStructure:(id <MTLAccelerationStructure>)accelerationStructure
-                        descriptor:(MTLAccelerationStructureDescriptor *)descriptor
-                     scratchBuffer:(id <MTLBuffer>)scratchBuffer
-               scratchBufferOffset:(NSUInteger)scratchBufferOffset;
-
-/*!
- * @brief Encode an acceleration structure refit into the command buffer. Refitting can be used to
- * update the acceleration structure when geometry changes and is much faster than rebuilding from
- * scratch. However, the quality of the acceleration structure and the subsequent ray tracing
- * performance will degrade depending on how much the geometry changes.
- * 
- * Refitting can not be used after certain changes, such as adding or removing geometry. Acceleration
- * structures can be refit in place by specifying the same source and destination acceleration structures
- * or by providing a nil destination acceleration structure. If the source and destination acceleration
- * structures are not the same, they must not overlap in memory.
- *
- * The destination acceleration structure must be at least as large as the source acceleration structure,
- * unless the source acceleration structure has been compacted, in which case the destination acceleration
- * structure must be at least as large as the compacted size of the source acceleration structure.
- *
- * The scratch buffer must be at least the size returned by the accelerationStructureSizesWithDescriptor
- * method of the MTLDevice.
- *
- * @param descriptor                       Object describing the acceleration structure to build
- * @param sourceAccelerationStructure      Acceleration structure to copy from
- * @param destinationAccelerationStructure Acceleration structure to copy to
- * @param scratchBuffer                    Scratch buffer to use while refitting the acceleration
- *                                         structure. The contents may be overwritten and are undefined
- *                                         after the refit has started/completed.
- * @param scratchBufferOffset              Offset into the scratch buffer.
- */
-- (void)refitAccelerationStructure:(id <MTLAccelerationStructure>)sourceAccelerationStructure
-                        descriptor:(MTLAccelerationStructureDescriptor *)descriptor
-                       destination:(nullable id <MTLAccelerationStructure>)destinationAccelerationStructure
-                     scratchBuffer:(id <MTLBuffer>)scratchBuffer
-               scratchBufferOffset:(NSUInteger)scratchBufferOffset;
-
-/*!
- * @brief Copy an acceleration structure. The source and destination acceleration structures must not
- * overlap in memory. If this is a top level acceleration structure, references to bottom level
- * acceleration structures will be preserved.
- *
- * The destination acceleration structure must be at least as large as the source acceleration structure,
- * unless the source acceleration structure has been compacted, in which case the destination acceleration
- * structure must be at least as large as the compacted size of the source acceleration structure.
- *
- * @param sourceAccelerationStructure      Acceleration structure to copy from
- * @param destinationAccelerationStructure Acceleration structure to copy to
- */
-- (void)copyAccelerationStructure:(id <MTLAccelerationStructure>)sourceAccelerationStructure
-          toAccelerationStructure:(id <MTLAccelerationStructure>)destinationAccelerationStructure;
-
-/*!
- * @brief Compute the compacted size for an acceleration structure and write it into a buffer.
- *
- * This size is potentially smaller than the source acceleration structure. To perform compaction,
- * read this size from the buffer once the command buffer has completed and use it to allocate a
- * smaller acceleration structure. Then create another encoder and call the 
- * copyAndCompactAccelerationStructure method.
- *
- * @param accelerationStructure Source acceleration structure
- * @param buffer                Destination size buffer. The compacted size will be written as a 32 bit
- *                              unsigned integer representing the compacted size in bytes.
- * @param offset                Offset into the size buffer
- */
-- (void)writeCompactedAccelerationStructureSize:(id <MTLAccelerationStructure>)accelerationStructure
-                                       toBuffer:(id <MTLBuffer>)buffer
-                                         offset:(NSUInteger)offset;
-
-/*!
- * @brief Copy and compact an acceleration structure. The source and destination acceleration structures
- * must not overlap in memory. If this is a top level acceleration structure, references to bottom level
- * acceleration structures will be preserved.
- *
- * The destination acceleration structure must be at least as large as the compacted size of the source
- * acceleration structure, which is computed by the writeCompactedAccelerationStructureSize method.
- *
- * @param sourceAccelerationStructure      Acceleration structure to copy and compact
- * @param destinationAccelerationStructure Acceleration structure to copy to
- */
-- (void)copyAndCompactAccelerationStructure:(id <MTLAccelerationStructure>)sourceAccelerationStructure
-                    toAccelerationStructure:(id <MTLAccelerationStructure>)destinationAccelerationStructure;
-
- /*!
- @method updateFence:
- @abstract Update the fence to capture all GPU work so far enqueued by this encoder.
- @discussion The fence is updated at kernel submission to maintain global order and prevent deadlock.
- Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
- */
-- (void)updateFence:(id <MTLFence>)fence;
-
-/*!
- @method waitForFence:
- @abstract Prevent further GPU work until the fence is reached.
- @discussion The fence is evaluated at kernel submision to maintain global order and prevent deadlock.
- Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
- */
-- (void)waitForFence:(id <MTLFence>)fence;
-
-/*!
- * @method useResource:usage:
- * @abstract Declare that a resource may be accessed by the command encoder through an argument buffer
- * 
- * @discussion For tracked MTLResources, this method protects against data hazards. This method must be called before encoding any dispatch commands which may access the resource through an argument buffer.
- * @warning Prior to iOS 13, macOS 10.15, this method does not protect against data hazards. If you are deploying to older versions of macOS or iOS, use fences to ensure data hazards are resolved.
- */
-- (void)useResource:(id <MTLResource>)resource usage:(MTLResourceUsage)usage;
-
-/*!
- * @method useResources:count:usage:
- * @abstract Declare that an array of resources may be accessed through an argument buffer by the command encoder
- * @discussion For tracked MTL Resources, this method protects against data hazards. This method must be called before encoding any dispatch commands which may access the resources through an argument buffer.
- * @warning Prior to iOS 13, macOS 10.15, this method does not protect against data hazards. If you are deploying to older versions of macOS or iOS, use fences to ensure data hazards are resolved.
- */
-- (void)useResources:(const id <MTLResource> __nonnull[__nonnull])resources count:(NSUInteger)count usage:(MTLResourceUsage)usage;
-
-/*!
- * @method useHeap:
- * @abstract Declare that the resources allocated from a heap may be accessed as readonly by the render pass through an argument buffer
- * @discussion For tracked MTLHeaps, this method protects against data hazards. This method must be called before encoding any dispatch commands which may access the resources allocated from the heap through an argument buffer. This method may cause all of the color attachments allocated from the heap to become decompressed. Therefore, it is recommended that the useResource:usage: or useResources:count:usage: methods be used for color attachments instead, with a minimal (i.e. read-only) usage.
- * @warning Prior to iOS 13, macOS 10.15, this method does not protect against data hazards. If you are deploying to older versions of macOS or iOS, use fences to ensure data hazards are resolved.
- */
-- (void)useHeap:(id <MTLHeap>)heap;
-
-/*!
- * @method useHeaps:count:
- * @abstract Declare that the resources allocated from an array of heaps may be accessed as readonly by the render pass through an argument buffer
- * @discussion For tracked MTLHeaps, this method protects against data hazards. This method must be called before encoding any dispatch commands which may access the resources allocated from the heaps through an argument buffer. This method may cause all of the color attachments allocated from the heaps to become decompressed. Therefore, it is recommended that the useResource:usage: or useResources:count:usage: methods be used for color attachments instead, with a minimal (i.e. read-only) usage.
- * @warning Prior to iOS 13, macOS 10.15, this method does not protect against data hazards. If you are deploying to older versions of macOS or iOS, use fences to ensure data hazards are resolved.
- */
-- (void)useHeaps:(const id <MTLHeap> __nonnull[__nonnull])heaps count:(NSUInteger)count;
-
-/*!
- @method sampleCountersInBuffer:atSampleIndex:withBarrier:
- @abstract Sample hardware counters at this point in the compute encoder and
- store the counter sample into the sample buffer at the specified index.
- @param sampleBuffer The sample buffer to sample into
- @param sampleIndex The index into the counter buffer to write the sample
- @param barrier Insert a barrier before taking the sample.  Passing
- YES will ensure that all work encoded before this operation in the encoder is
- complete but does not isolate the work with respect to other encoders.  Passing
- NO will allow the sample to be taken concurrently with other operations in this
- encoder.
- In general, passing YES will lead to more repeatable counter results but
- may negatively impact performance.  Passing NO will generally be higher performance
- but counter results may not be repeatable.
- */
--(void)sampleCountersInBuffer:(id<MTLCounterSampleBuffer>)sampleBuffer
-                atSampleIndex:(NSUInteger)sampleIndex
-                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(11.0), ios(14.0));
-
-@end
-
-NS_ASSUME_NONNULL_END
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h	2020-08-13 09:33:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,116 +0,0 @@
-#ifdef __METAL_VERSION__
-#import <metal_stdlib>
-
-typedef metal::packed_float3 MTLPackedFloat3;
-#else
-#include <math.h>
-
-typedef struct _MTLPackedFloat3 {
-    union {
-        struct {
-            float x;
-            float y;
-            float z;
-        };
-        float elements[3];
-    };
-
-#ifdef __cplusplus
-    _MTLPackedFloat3()
-        : x(0.0f), y(0.0f), z(0.0f)
-    {
-    }
-
-    _MTLPackedFloat3(float x, float y, float z)
-        : x(x), y(y), z(z)
-    {
-    }
-
-    float & operator[](int idx) {
-        return elements[idx];
-    }
-
-    const float & operator[](int idx) const {
-        return elements[idx];
-    }
-#endif
-} MTLPackedFloat3;
-#endif
-
-typedef struct _MTLPackedFloat4x3 {
-    MTLPackedFloat3 columns[4];
-
-#ifdef __cplusplus
-    _MTLPackedFloat4x3() {
-        columns[0] = MTLPackedFloat3(1.0f, 0.0f, 0.0f);
-        columns[1] = MTLPackedFloat3(0.0f, 1.0f, 0.0f);
-        columns[2] = MTLPackedFloat3(0.0f, 0.0f, 1.0f);
-        columns[3] = MTLPackedFloat3(0.0f, 0.0f, 0.0f);
-    }
-    
-#ifndef __METAL_VERSION__
-    MTLPackedFloat3 & operator[](int idx) {
-        return columns[idx];
-    }
-
-    const MTLPackedFloat3 & operator[](int idx) const {
-        return columns[idx];
-    }
-#else
-    thread MTLPackedFloat3 & operator[](int idx) thread {
-        return columns[idx];
-    }
-
-    const thread MTLPackedFloat3 & operator[](int idx) const thread {
-        return columns[idx];
-    }
-
-    device MTLPackedFloat3 & operator[](int idx) device {
-        return columns[idx];
-    }
-
-    const device MTLPackedFloat3 & operator[](int idx) const device {
-        return columns[idx];
-    }
-
-    const constant MTLPackedFloat3 & operator[](int idx) const constant {
-        return columns[idx];
-    }
-#endif
-#endif
-} MTLPackedFloat4x3;
-
-/**
- * @brief An axis aligned bounding box with a min and max point
- */
-typedef struct _MTLAxisAlignedBoundingBox {
-    /**
-     * @brief Minimum point
-     */
-    MTLPackedFloat3 min;
-
-    /**
-     * @brief Maximum point
-     */
-    MTLPackedFloat3 max;
-
-#ifdef __cplusplus
-    _MTLAxisAlignedBoundingBox()
-        : min(INFINITY, INFINITY, INFINITY),
-          max(-INFINITY, -INFINITY, -INFINITY)
-    {
-    }
-
-    _MTLAxisAlignedBoundingBox(MTLPackedFloat3 p)
-        : min(p),
-          max(p)
-    {
-    }
-
-    _MTLAxisAlignedBoundingBox(MTLPackedFloat3 min, MTLPackedFloat3 max)
-        : min(min),
-          max(max)
-    {
-    }
-#endif
-} MTLAxisAlignedBoundingBox;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2020-08-10 13:41:24.000000000 -0400
@@ -91,29 +91,8 @@
     MTLDataTypeSampler API_AVAILABLE(macos(10.13), ios(11.0)) = 59,
     MTLDataTypePointer API_AVAILABLE(macos(10.13), ios(11.0)) = 60,
 
-    MTLDataTypeR8Unorm         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 62,
-    MTLDataTypeR8Snorm         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 63,
-    MTLDataTypeR16Unorm        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 64,
-    MTLDataTypeR16Snorm        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 65,
-    MTLDataTypeRG8Unorm        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 66,
-    MTLDataTypeRG8Snorm        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 67,
-    MTLDataTypeRG16Unorm       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 68,
-    MTLDataTypeRG16Snorm       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 69,
-    MTLDataTypeRGBA8Unorm      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 70,
-    MTLDataTypeRGBA8Unorm_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 71,
-    MTLDataTypeRGBA8Snorm      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 72,
-    MTLDataTypeRGBA16Unorm     API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 73,
-    MTLDataTypeRGBA16Snorm     API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 74,
-    MTLDataTypeRGB10A2Unorm    API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 75,
-    MTLDataTypeRG11B10Float    API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 76,
-    MTLDataTypeRGB9E5Float     API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos) = 77,
     MTLDataTypeRenderPipeline  API_AVAILABLE(macos(10.14), ios(13.0)) = 78,
-    MTLDataTypeComputePipeline API_AVAILABLE(ios(13.0),macos(11.0)) = 79,
     MTLDataTypeIndirectCommandBuffer   API_AVAILABLE(macos(10.14), ios(12.0)) = 80,
-    MTLDataTypeVisibleFunctionTable API_AVAILABLE(macos(11.0), ios(14.0)) = 115,
-    MTLDataTypeIntersectionFunctionTable API_AVAILABLE(macos(11.0), ios(14.0)) = 116,
-    MTLDataTypePrimitiveAccelerationStructure API_AVAILABLE(macos(11.0), ios(14.0)) = 117,
-    MTLDataTypeInstanceAccelerationStructure API_AVAILABLE(macos(11.0), ios(14.0)) = 118,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 @class MTLArgument;
@@ -141,12 +120,6 @@
     MTLArgumentTypeTexture = 2,
     MTLArgumentTypeSampler = 3,
 
-    MTLArgumentTypeImageblockData API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)     = 16,
-    MTLArgumentTypeImageblock API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)         = 17,
-    MTLArgumentTypeVisibleFunctionTable API_AVAILABLE(macos(11.0), ios(14.0)) = 24,
-    MTLArgumentTypePrimitiveAccelerationStructure API_AVAILABLE(macos(11.0), ios(14.0)) = 25,
-    MTLArgumentTypeInstanceAccelerationStructure API_AVAILABLE(macos(11.0), ios(14.0)) = 26,
-    MTLArgumentTypeIntersectionFunctionTable API_AVAILABLE(macos(11.0), ios(14.0)) = 27,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2020-08-21 13:01:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2020-08-10 13:41:24.000000000 -0400
@@ -16,9 +16,7 @@
 @protocol MTLRenderPipelineState;
 @protocol MTLComputePipelineState;
 @protocol MTLIndirectCommandBuffer;
-@protocol MTLVisibleFunctionTable;
-@protocol MTLAccelerationStructure;
-@protocol MTLIntersectionFunctionTable;
+
 
 /*!
  * @protocol MTLArgumentEncoder
@@ -111,25 +109,14 @@
  * @method setRenderPipelineState:atIndex
  * @brief Sets a render pipeline state at a given bind point index
  */
-- (void)setRenderPipelineState:(nullable id <MTLRenderPipelineState>)pipeline atIndex:(NSUInteger)index API_AVAILABLE(macos(10.14), macCatalyst(13.0), ios(13.0));
+- (void)setRenderPipelineState:(nullable id <MTLRenderPipelineState>)pipeline atIndex:(NSUInteger)index API_AVAILABLE(macos(10.14), macCatalyst(13.0)) API_UNAVAILABLE(ios);
 
 /*!
  * @method setRenderPipelineStates:withRange
  * @brief Set an array of render pipeline states at a given bind point index range
  */
-- (void)setRenderPipelineStates:(const id <MTLRenderPipelineState> __nullable [__nonnull])pipelines withRange:(NSRange)range API_AVAILABLE(macos(10.14), macCatalyst(13.0), ios(13.0));
-
-/*!
- * @method setComputePipelineState:atIndex
- * @brief Sets a compute pipeline state at a given bind point index
- */
-- (void)setComputePipelineState:(nullable id <MTLComputePipelineState>)pipeline atIndex:(NSUInteger)index API_AVAILABLE(ios(13.0),macos(11.0));
+- (void)setRenderPipelineStates:(const id <MTLRenderPipelineState> __nullable [__nonnull])pipelines withRange:(NSRange)range API_AVAILABLE(macos(10.14), macCatalyst(13.0)) API_UNAVAILABLE(ios);
 
-/*!
- * @method setComputePipelineStates:withRange
- * @brief Set an array of compute pipeline states at a given bind point index range
- */
-- (void)setComputePipelineStates:(const id <MTLComputePipelineState> __nullable [__nonnull])pipelines withRange:(NSRange)range API_AVAILABLE(ios(13.0),macos(11.0));
 
 /*!
  * @method setIndirectCommandBuffer:atIndex
@@ -143,8 +130,6 @@
  */
 - (void)setIndirectCommandBuffers:(const id <MTLIndirectCommandBuffer> __nullable [__nonnull])buffers withRange:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0));
 
-- (void)setAccelerationStructure:(nullable id <MTLAccelerationStructure>)accelerationStructure atIndex:(NSUInteger)index  API_AVAILABLE(macos(11.0), ios(14.0));
-
 /*!
  * @method newArgumentEncoderForBufferAtIndex:
  * @brief Returns a pointer to a new MTLArgumentEncoder that can be used to encode the an argument buffer
@@ -153,35 +138,6 @@
  */
 - (nullable id<MTLArgumentEncoder>)newArgumentEncoderForBufferAtIndex:(NSUInteger)index API_AVAILABLE(macos(10.13), ios(11.0));
 
-
-
-
-/*!
- * @method setVisibleFunctionTable:atIndex:
- * @brief Set a visible function table at the given buffer index
- */
-- (void)setVisibleFunctionTable:(nullable id <MTLVisibleFunctionTable>)visibleFunctionTable atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- * @method setVisibleFunctionTables:withRange:
- * @brief Set visible function tables at the given buffer index range
- */
-- (void)setVisibleFunctionTables:(const id <MTLVisibleFunctionTable> __nullable [__nonnull])visibleFunctionTables withRange:(NSRange)range API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- * @method setIntersectionFunctionTable:atIndex:
- * @brief Set an intersection function table at the given buffer index
- */
-- (void)setIntersectionFunctionTable:(nullable id <MTLIntersectionFunctionTable>)intersectionFunctionTable atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- * @method setIntersectionFunctionTables:withRange:
- * @brief Set intersection function tables at the given buffer index range
- */
-- (void)setIntersectionFunctionTables:(const id <MTLIntersectionFunctionTable> __nullable [__nonnull])intersectionFunctionTables withRange:(NSRange)range API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBinaryArchive.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,113 +0,0 @@
-//
-//  MTLBinaryArchive.h
-//  Metal
-//
-//  Copyright (c) 2020 Apple Inc. All rights reserved.
-//
-
-
-#import <Metal/MTLDefines.h>
-#import <Metal/MTLDevice.h>
-@class MTLComputePipelineDescriptor;
-@class MTLRenderPipelineDescriptor;
-@class MTLTileRenderPipelineDescriptor;
-
-NS_ASSUME_NONNULL_BEGIN
-
-MTL_EXTERN NSErrorDomain const MTLBinaryArchiveDomain API_AVAILABLE(macos(11.0), ios(14.0));
-
-typedef NS_ENUM(NSUInteger, MTLBinaryArchiveError)
-{
-    MTLBinaryArchiveErrorNone = 0,
-    MTLBinaryArchiveErrorInvalidFile = 1,
-    MTLBinaryArchiveErrorUnexpectedElement = 2,
-    MTLBinaryArchiveErrorCompilationFailure = 3,
-} API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @class MTLBinaryArchiveDescriptor
- @abstract A class used to indicate how an archive should be created
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLBinaryArchiveDescriptor : NSObject <NSCopying>
-
-/*!
- @property url
- @abstract The file URL from which to open a MTLBinaryArchive, or nil to create an empty MTLBinaryArchive.
- */
-@property (readwrite, nullable, nonatomic, copy) NSURL *url;
-
-@end
-
-/*!
- @protocol MTLBinaryArchive
- @abstract A container of pipeline state descriptors and their associated compiled code.
- @discussion A MTLBinaryArchive allows to persist compiled pipeline state objects for a device, which can be used to skip recompilation on a subsequent run of the app.
- One or more archives may be supplied in the descriptor of a pipeline state, allowing the device to attempt to look up compiled code in them before performing compilation.
- If no archives are provided, or no archives contain the requested content, the pipeline state is created by compiling the code as usual.
- Note that software updates of the OS or device drivers may cause the archive to become outdated, causing the lookup to fail and the usual path performing on-demand compilation is taken.
- A MTLBinaryArchive is populated by adding functions from pipeline state descriptors to it, indicating which compiled code should be persisted in the archive.
- Once all desired pipeline state descriptors have been added, use serializeToURL:error: to write the contents for the current device to disk.
- MTLBinaryArchive files generated for multiple different devices can be combined using the "lipo" tool into a single archive, which can then be shipped with the application.
- It is possible to maintain different archive files for different contexts; for example each level in a game may use a different cache object.
- Note: Metal maintains a separate cache of pipeline states on behalf of each app that contains all compiled code; this cache is populated as compilation occurs.
- This cache will automatically accelerate pipeline state creation after a pipeline is created for the first time.
- Use MTLBinaryArchive to augment that cache by accelerating pipeline state creation even on the first run of an app.
- Updating a MTLBinaryArchive at runtime in a shipping app configuration is not recommended; such a scenario requires corruption resiliency, careful storage space management and may cache hard-to-reproduce errors.
- These kind of issues are handled transparently by the Metal maintained cache, therefore we recommend that MTLBinaryArchive is populated during development time and shipped as an asset.
- */
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLBinaryArchive <NSObject>
-
-/*!
- @property label
- @abstract A string to help identify this object.
- */
-@property (nullable, copy, atomic) NSString *label;
-
-/*!
- @property device
- @abstract The device this resource was created against.  This resource can only be used with this device.
- */
-@property (readonly) id<MTLDevice> device;
-
-/*!
- @method addComputePipelineFunctionsWithDescriptor:error:
- @abstract Add the function(s) from a compute pipeline state to the archive.
- @param descriptor The descriptor from which function(s) will be added.
- @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLBinaryArchiveDomain domain.
- @return Whether or not the addition succeeded. Functions referenced multiple times are silently accepted.
- */
-- (BOOL) addComputePipelineFunctionsWithDescriptor:(MTLComputePipelineDescriptor*)descriptor error:(NSError**)error;
-
-/*!
- @method addRenderPipelineFunctionsWithDescriptor:error:
- @abstract Add the function(s) from a render pipeline state to the archive.
- @param descriptor The descriptor from which function(s) will be added.
- @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLBinaryArchiveDomain domain.
- @return Whether or not the addition succeeded. Functions referenced multiple times are silently accepted.
- */
-- (BOOL) addRenderPipelineFunctionsWithDescriptor:(MTLRenderPipelineDescriptor*)descriptor error:(NSError**)error;
-
-/*!
- @method addTileRenderPipelineFunctionsWithDescriptor:error:
- @abstract Add the function(s) from a tile render pipeline state to the archive.
- @param descriptor The descriptor from which function(s) will be added.
- @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLBinaryArchiveDomain domain.
- @return Whether or not the addition succeeded. Functions referenced multiple times are silently accepted.
- */
-- (BOOL) addTileRenderPipelineFunctionsWithDescriptor:(MTLTileRenderPipelineDescriptor*)descriptor error:(NSError**)error;
-
-/*!
- @method serializeToURL:error:
- @abstract Write the contents of a MTLBinaryArchive to a file.
- @discussion Persisting the archive to a file allows opening the archive on a subsequent instance of the app, making available the contents without recompiling.
- @param url The file URL to which to write the file
- @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLBinaryArchiveDomain domain. Other possible errors can be file access or I/O related.
- @return Whether or not the writing the file succeeded.
- */
-- (BOOL) serializeToURL:(NSURL*)url error:(NSError**)error;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitCommandEncoder.h	2020-08-10 13:41:23.000000000 -0400
@@ -9,12 +9,10 @@
 #import <Metal/MTLDefines.h>
 #import <Metal/MTLTypes.h>
 #import <Metal/MTLCommandEncoder.h>
-#import <Metal/MTLResourceStateCommandEncoder.h>
 #import <Metal/MTLBuffer.h>
 #import <Metal/MTLTexture.h>
 #import <Metal/MTLFence.h>
 #import <Metal/MTLRenderPass.h>
-#import <Metal/MTLBlitPass.h>
 
 NS_ASSUME_NONNULL_BEGIN
 /*!
@@ -31,7 +29,7 @@
     MTLBlitOptionNone                       = 0,
     MTLBlitOptionDepthFromDepthStencil      = 1 << 0,
     MTLBlitOptionStencilFromDepthStencil    = 1 << 1,
-    MTLBlitOptionRowLinearPVRTC API_AVAILABLE(ios(9.0), macos(11.0), macCatalyst(14.0)) = 1 << 2,
+    MTLBlitOptionRowLinearPVRTC API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, macCatalyst) = 1 << 2,
 } API_AVAILABLE(macos(10.11), ios(9.0));
 
 
@@ -160,28 +158,6 @@
 - (void)waitForFence:(id <MTLFence>)fence API_AVAILABLE(macos(10.13), ios(10.0));
 
 
-@optional
-/*!
- @method getTextureAccessCounters:region:mipLevel:slice:type:resetCounters:countersBuffer:countersBufferOffset
- @abstract Copies tile access counters within specified region into provided buffer
- */
--(void) getTextureAccessCounters:(id<MTLTexture>)texture
-                          region:(MTLRegion)region
-                        mipLevel:(NSUInteger)mipLevel
-                           slice:(NSUInteger)slice
-                   resetCounters:(BOOL)resetCounters
-                  countersBuffer:(id<MTLBuffer>)countersBuffer
-            countersBufferOffset:(NSUInteger)countersBufferOffset API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-/*!
- @method resetTextureAccessCounters:region:mipLevel:slice:type:
- @abstract Resets tile access counters within specified region
- */
--(void) resetTextureAccessCounters:(id<MTLTexture>)texture
-                            region:(MTLRegion)region
-                          mipLevel:(NSUInteger)mipLevel
-                             slice:(NSUInteger)slice API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-@required
 
 
 
@@ -244,12 +220,10 @@
  In general, passing YES will lead to more repeatable counter results but
  may negatively impact performance.  Passing NO will generally be higher performance
  but counter results may not be repeatable.
- @discussion On devices where MTLCounterSamplingPointAtBlitBoundary is unsupported,
- this method is not available and will generate an error if called.
  */
 -(void)sampleCountersInBuffer:(id<MTLCounterSampleBuffer>)sampleBuffer
                 atSampleIndex:(NSUInteger)sampleIndex
-                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.15), ios(14.0));
+                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @method resolveCounters:inRange:destinationBuffer:destinationOffset:
@@ -265,6 +239,6 @@
 -(void)resolveCounters:(id<MTLCounterSampleBuffer>)sampleBuffer
                inRange:(NSRange)range
      destinationBuffer:(id<MTLBuffer>)destinationBuffer
-     destinationOffset:(NSUInteger)destinationOffset API_AVAILABLE(macos(10.15), ios(14.0));
+     destinationOffset:(NSUInteger)destinationOffset API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h	2020-08-13 13:18:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBlitPass.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,84 +0,0 @@
-//
-//  MTLBlitPass.h
-//  Metal
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-#import <Foundation/Foundation.h>
-#import <Metal/MTLDefines.h>
-
-
-#import <Metal/MTLTypes.h>
-
-NS_ASSUME_NONNULL_BEGIN
-@protocol MTLDevice;
-
-@protocol MTLCounterSampleBuffer;
-#define MTLCounterDontSample ((NSUInteger)-1)
-#define MTLMaxBlitPassSampleBuffers 4
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLBlitPassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
-/*!
-@property sampleBuffer
-@abstract The sample buffer to store samples for the blit-pass defined samples.
-If sampleBuffer is non-nil, the sample indices will be used to store samples into
-the sample buffer.  If no sample buffer is provided, no samples will be taken.
-If any of the sample indices are specified as MTLCounterDontSample, no sample
-will be taken for that action.
-*/
-@property (nullable, nonatomic, retain) id<MTLCounterSampleBuffer> sampleBuffer;
-
-/*!
- @property startOfEncoderSampleIndex
- @abstract The sample index to use to store the sample taken at the start of
- command encoder processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a blit pass will fail.
- */
-@property (nonatomic) NSUInteger startOfEncoderSampleIndex;
-/*!
- @property endOfEncoderSampleIndex
- @abstract The sample index to use to store the sample taken at the end of
- Command encoder processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a blit pass will fail.
- */
-@property (nonatomic) NSUInteger endOfEncoderSampleIndex;
-@end
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLBlitPassSampleBufferAttachmentDescriptorArray : NSObject
-/* Individual attachment state access */
-- (MTLBlitPassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
-
-/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
-- (void)setObject:(nullable MTLBlitPassSampleBufferAttachmentDescriptor *)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
-
-@end
-
-/*!
- @class MTLBlitPassDescriptor
- @abstract MTLBlitPassDescriptor represents a collection of attachments to be used to create a concrete blit command encoder
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLBlitPassDescriptor : NSObject <NSCopying>
-
-/*!
- @method blitPassDescriptor
- @abstract Create an autoreleased default frame buffer descriptor
- */
-+ (MTLBlitPassDescriptor *)blitPassDescriptor;
-
-
-/*!
- @property sampleBufferAttachments
- @abstract An array of sample buffers and associated sample indices.
- */
-@property (readonly) MTLBlitPassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h	2020-08-21 12:57:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h	2020-08-10 13:41:23.000000000 -0400
@@ -39,6 +39,12 @@
 
 MTL_EXTERN API_AVAILABLE(macos(10.15), ios(13.0))
 @interface MTLCaptureDescriptor: NSObject <NSCopying>
+{
+@private
+    id _captureObject;
+    MTLCaptureDestination _destination;
+    NSURL *_outputURL;
+}
 
 /**
     @brief The object that is captured.
@@ -65,6 +71,11 @@
 
 MTL_EXTERN API_AVAILABLE(macos(10.13), ios(11.0))
 @interface MTLCaptureManager : NSObject
+{
+@private
+    BOOL _isCapturing;
+    id<MTLCaptureScope> _defaultCaptureScope;
+}
 
 /** Retrieves the shared capture manager for this process. There is only one capture manager per process.
     The capture manager allows the user to create capture scopes and trigger captures from code.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2020-08-21 13:01:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2020-08-10 13:41:23.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <Metal/MTLDefines.h>
-    
+
 NS_ASSUME_NONNULL_BEGIN
 @protocol MTLDevice;
 @protocol MTLCommandQueue;
@@ -19,13 +19,8 @@
 @protocol MTLDrawable;
 @protocol MTLCommandBuffer;
 @protocol MTLEvent;
-@protocol MTLLogContainer;
-@protocol MTLResourceStateCommandEncoder;
-@protocol MTLAccelerationStructureCommandEncoder;
 @class MTLRenderPassDescriptor;
-@class MTLComputePassDescriptor;
-@class MTLBlitPassDescriptor;
-@class MTLResourceStatePassDescriptor;
+
 /*!
  @enum MTLCommandBufferStatus
  
@@ -107,101 +102,10 @@
     MTLCommandBufferErrorNotPermitted = 7,
     MTLCommandBufferErrorOutOfMemory = 8,
     MTLCommandBufferErrorInvalidResource = 9,
-    MTLCommandBufferErrorMemoryless API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 10,
+    MTLCommandBufferErrorMemoryless API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 10,
     MTLCommandBufferErrorDeviceRemoved API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios) = 11,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
-/*!
- @abstract Key in the userInfo for MTLCommandBufferError NSErrors. Value is an NSArray of MTLCommandBufferEncoderInfo objects in recorded order if an appropriate MTLCommandBufferErrorOption was set, otherwise the key will not exist in the userInfo dictionary.
- */
-API_AVAILABLE(macos(11.0), ios(14.0))
-MTL_EXTERN NSErrorUserInfoKey const MTLCommandBufferEncoderInfoErrorKey;
-
-/*!
- @abstract Options for controlling the error reporting for Metal command buffer objects.
- 
- @constant MTLCommandBufferErrorOptionNone
- No special error reporting.
- 
- @constant MTLCommandBufferErrorOptionEncoderExecutionStatus
- Provide the execution status of the individual encoders within the command buffer. In the event of a command buffer error, populate the `userInfo` dictionary of the command buffer's NSError parameter, see MTLCommandBufferEncoderInfoErrorKey and MTLCommandBufferEncoderInfo. Note that enabling this error reporting option may increase CPU, GPU, and/or memory overhead on some platforms; testing for impact is suggested.
- */
-typedef NS_OPTIONS(NSUInteger, MTLCommandBufferErrorOption) {
-    MTLCommandBufferErrorOptionNone = 0,
-    MTLCommandBufferErrorOptionEncoderExecutionStatus = 1 << 0,
-} API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @abstract The error states for a Metal command encoder after command buffer execution.
- 
- @constant MTLCommandEncoderErrorStateUnknown
- The state of the commands associated with the encoder is unknown (the error information was likely not requested).
- 
- @constant MTLCommandEncoderErrorStateCompleted
- The commands associated with the encoder were completed.
- 
- @constant MTLCommandEncoderErrorStateAffected
- The commands associated with the encoder were affected by an error, which may or may not have been caused by the commands themselves, and failed to execute in full.
- 
- @constant MTLCommandEncoderErrorStatePending
- The commands associated with the encoder never started execution.
- 
- @constant MTLCommandEncoderErrorStateFaulted
- The commands associated with the encoder caused an error.
- */
-typedef NS_ENUM(NSInteger, MTLCommandEncoderErrorState) {
-    MTLCommandEncoderErrorStateUnknown = 0,
-    MTLCommandEncoderErrorStateCompleted = 1,
-    MTLCommandEncoderErrorStateAffected = 2,
-    MTLCommandEncoderErrorStatePending = 3,
-    MTLCommandEncoderErrorStateFaulted = 4,
-} API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @class MTLCommandBufferDescriptor
- @abstract An object that you use to configure new Metal command buffer objects.
-*/
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLCommandBufferDescriptor : NSObject <NSCopying>
-
-/*!
- @property retainedReferences
- @abstract If YES, the created command buffer holds strong references to objects needed for it to execute. If NO, the created command buffer does not hold strong references to objects needed for it to execute.
-*/
-@property (readwrite, nonatomic) BOOL retainedReferences;
-
-/*!
- @property errorOptions
- @abstract A set of options to influence the error reporting of the created command buffer. See MTLCommandBufferErrorOption.
-*/
-@property (readwrite, nonatomic) MTLCommandBufferErrorOption errorOptions;
-
-@end // MTLCommandBufferDescriptor
-
-/*!
- @abstract Provides execution status information for a Metal command encoder.
- */
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLCommandBufferEncoderInfo <NSObject>
-
-/*!
- @abstract The debug label given to the associated Metal command encoder at command buffer submission.
-*/
-@property (readonly, nonatomic) NSString* label;
-
-/*!
- @abstract The debug signposts inserted into the associated Metal command encoder.
-*/
-@property (readonly, nonatomic) NSArray<NSString*>* debugSignposts;
-
-/*!
- @abstract The error state of the associated Metal command encoder.
-*/
-@property (readonly, nonatomic) MTLCommandEncoderErrorState errorState;
-
-@end // MTLCommandBufferEncoderInfo
-
-
 typedef void (^MTLCommandBufferHandler)(id <MTLCommandBuffer>);
 
 /*!
@@ -247,11 +151,6 @@
 @property (readonly) BOOL retainedReferences;
 
 /*!
- @abstract The set of options configuring the error reporting of the created command buffer.
-*/
-@property (readonly) MTLCommandBufferErrorOption errorOptions API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
  @property label
  @abstract A string to help identify this object.
  */
@@ -261,12 +160,6 @@
 @property (readonly) CFTimeInterval kernelEndTime API_AVAILABLE(macos(10.15), macCatalyst(13.0), ios(10.3));
 
 /*!
-@property logs
-@abstract Logs generated by the command buffer during execution of the GPU commands. Valid after GPU execution is completed
-*/
-@property (readonly) id<MTLLogContainer> logs API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
  @property GPUStartTime
  @abstract The host time in seconds that GPU starts executing this command buffer. Returns zero if it has not started. This usually can be called in command buffer completion handler.
  */
@@ -362,17 +255,6 @@
 - (nullable id <MTLRenderCommandEncoder>)renderCommandEncoderWithDescriptor:(MTLRenderPassDescriptor *)renderPassDescriptor;
 
 /*!
- @method computeCommandEncoderWithDescriptor:
- @abstract returns a compute command endcoder to encode into this command buffer.
- */
-- (nullable id <MTLComputeCommandEncoder>)computeCommandEncoderWithDescriptor:(MTLComputePassDescriptor *)computePassDescriptor API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @method blitCommandEncoderWithDescriptor:
- @abstract returns a blit command endcoder to encode into this command buffer.
- */
-- (nullable id <MTLBlitCommandEncoder>)blitCommandEncoderWithDescriptor:(MTLBlitPassDescriptor *)blitPassDescriptor API_AVAILABLE(macos(11.0), ios(14.0));
-/*!
  @method computeCommandEncoder
  @abstract returns a compute command encoder to encode into this command buffer.
  */
@@ -405,10 +287,6 @@
  */
 - (nullable id <MTLParallelRenderCommandEncoder>)parallelRenderCommandEncoderWithDescriptor:(MTLRenderPassDescriptor *)renderPassDescriptor;
 
-- (nullable id<MTLResourceStateCommandEncoder>) resourceStateCommandEncoder API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-- (nullable id<MTLResourceStateCommandEncoder>) resourceStateCommandEncoderWithDescriptor:(MTLResourceStatePassDescriptor *) resourceStatePassDescriptor API_AVAILABLE(macos(11.0), ios(14.0));
-
-- (nullable id <MTLAccelerationStructureCommandEncoder>)accelerationStructureCommandEncoder API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @method pushDebugGroup:
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandQueue.h	2020-08-10 13:41:24.000000000 -0400
@@ -32,13 +32,6 @@
 */
 - (nullable id <MTLCommandBuffer>)commandBuffer;
 
-/*!
- @method commandBufferWithDescriptor
- @param descriptor The requested properties of the command buffer.
- @abstract Returns a new autoreleased command buffer used to encode work into this queue.
-*/
-- (nullable id <MTLCommandBuffer>)commandBufferWithDescriptor:(MTLCommandBufferDescriptor*)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
-
 
 /*!
  @method commandBufferWithUnretainedReferences
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2020-08-21 13:01:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputeCommandEncoder.h	2020-08-10 13:41:23.000000000 -0400
@@ -11,7 +11,6 @@
 #import <Metal/MTLCommandEncoder.h>
 #import <Metal/MTLTexture.h>
 #import <Metal/MTLCommandBuffer.h>
-#import <Metal/MTLComputePass.h>
 #import <Metal/MTLFence.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -21,9 +20,6 @@
 @protocol MTLTexture;
 @protocol MTLComputePipelineState;
 @protocol MTLResource;
-@protocol MTLVisibleFunctionTable;
-@protocol MTLAccelerationStructure;
-
 typedef struct {
     uint32_t threadgroupsPerGrid[3];
 } MTLDispatchThreadgroupsIndirectArguments;
@@ -77,39 +73,6 @@
  */
 - (void)setBuffers:(const id <MTLBuffer> __nullable [__nonnull])buffers offsets:(const NSUInteger [__nonnull])offsets withRange:(NSRange)range;
 
-
-
-/*!
- * @method setVisibleFunctionTable:atBufferIndex:
- * @brief Set a visible function table at the given buffer index
- */
-- (void)setVisibleFunctionTable:(nullable id <MTLVisibleFunctionTable>)visibleFunctionTable atBufferIndex:(NSUInteger)bufferIndex API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- * @method setVisibleFunctionTables:withBufferRange:
- * @brief Set visible function tables at the given buffer index range
- */
-- (void)setVisibleFunctionTables:(const id <MTLVisibleFunctionTable> __nullable [__nonnull])visibleFunctionTables withBufferRange:(NSRange)range API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- * @method setIntersectionFunctionTable:atBufferIndex:
- * @brief Set a visible function table at the given buffer index
- */
-- (void)setIntersectionFunctionTable:(nullable id <MTLIntersectionFunctionTable>)intersectionFunctionTable atBufferIndex:(NSUInteger)bufferIndex API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- * @method setIntersectionFunctionTables:withBufferRange:
- * @brief Set visible function tables at the given buffer index range
- */
-- (void)setIntersectionFunctionTables:(const id <MTLIntersectionFunctionTable> __nullable [__nonnull])intersectionFunctionTables withBufferRange:(NSRange)range API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-/*!
- @method setAccelerationStructure:atBufferIndex:
- @brief Set a global raytracing acceleration structure for all compute kernels at the given buffer bind point index.
- */
-- (void)setAccelerationStructure:(nullable id <MTLAccelerationStructure>)accelerationStructure atBufferIndex:(NSUInteger)bufferIndex API_AVAILABLE(macos(11.0), ios(14.0));
-
 /*!
  @method setTexture:atIndex:
  @brief Set a global texture for all compute kernels at the given bind point index.
@@ -155,11 +118,6 @@
 
 
 
-/*!
- @method setImageblockWidth:height:
- @brief Set imageblock sizes.
- */
-- (void)setImageblockWidth:(NSUInteger)width height:(NSUInteger)height API_AVAILABLE(ios(11.0), macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
 
 /*
  @method setStageInRegion:region:
@@ -247,21 +205,6 @@
 - (void)useHeaps:(const id <MTLHeap> __nonnull[__nonnull])heaps count:(NSUInteger)count API_AVAILABLE(macos(10.13), ios(11.0));
     
 
-/*!
- * @method executeCommandsInBuffer:withRange:
- * @abstract Execute commands in the buffer within the range specified.
- * @discussion The same indirect command buffer may be executed any number of times within the same encoder.
- */
-- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandBuffer withRange:(NSRange)executionRange API_AVAILABLE(ios(13.0),macos(11.0));
-
-/*!
- * @method executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:
- * @abstract Execute commands in the buffer within the range specified by the indirect range buffer.
- * @param indirectRangeBuffer An indirect buffer from which the device reads the execution range parameter, as laid out in the MTLIndirectCommandBufferExecutionRange structure.
- * @param indirectBufferOffset The byte offset within indirectBuffer where the execution range parameter is located. Must be a multiple of 4 bytes.
- * @discussion The same indirect command buffer may be executed any number of times within the same encoder.
- */
-- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandbuffer indirectBuffer:(id<MTLBuffer>)indirectRangeBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(ios(13.0),macos(11.0));
 
 
 
@@ -293,12 +236,10 @@
  In general, passing YES will lead to more repeatable counter results but
  may negatively impact performance.  Passing NO will generally be higher performance
  but counter results may not be repeatable.
- @discussion On devices where MTLCounterSamplingPointAtDispatchBoundary is unsupported,
- this method is not available and will generate an error if called.
  */
 -(void)sampleCountersInBuffer:(id<MTLCounterSampleBuffer>)sampleBuffer
                 atSampleIndex:(NSUInteger)sampleIndex
-                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.15), ios(14.0));
+                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h	2020-08-13 13:18:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePass.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,91 +0,0 @@
-//
-//  MTLComputePass.h
-//  Metal
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-#import <Foundation/Foundation.h>
-#import <Metal/MTLDefines.h>
-
-
-
-#import <Metal/MTLTypes.h>
-#import <Metal/MTLCommandBuffer.h>
-NS_ASSUME_NONNULL_BEGIN
-@protocol MTLDevice;
-
-@protocol MTLCounterSampleBuffer;
-#define MTLCounterDontSample ((NSUInteger)-1)
-#define MTLMaxComputePassSampleBuffers 4
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLComputePassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
-/*!
-@property sampleBuffer
-@abstract The sample buffer to store samples for the compute-pass defined samples.
-If sampleBuffer is non-nil, the sample indices will be used to store samples into
-the sample buffer.  If no sample buffer is provided, no samples will be taken.
-If any of the sample indices are specified as MTLCounterDontSample, no sample
-will be taken for that action.
-*/
-@property (nullable, nonatomic, retain) id<MTLCounterSampleBuffer> sampleBuffer;
-
-/*!
- @property startOfEncoderSampleIndex
- @abstract The sample index to use to store the sample taken at the start of
- command encoder processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a compute pass will fail.
- */
-@property (nonatomic) NSUInteger startOfEncoderSampleIndex;
-/*!
- @property endOfEncoderSampleIndex
- @abstract The sample index to use to store the sample taken at the end of
- command encoder processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a compute pass will fail.
- */
-@property (nonatomic) NSUInteger endOfEncoderSampleIndex;
-@end
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLComputePassSampleBufferAttachmentDescriptorArray : NSObject
-/* Individual attachment state access */
-- (MTLComputePassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
-
-/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
-- (void)setObject:(nullable MTLComputePassSampleBufferAttachmentDescriptor *)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
-
-@end
-
-/*!
- @class MTLComputePassDescriptor
- @abstract MTLComputePassDescriptor represents a collection of attachments to be used to create a concrete compute command encoder
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLComputePassDescriptor : NSObject <NSCopying>
-
-/*!
- @method computePassDescriptor
- @abstract Create an autoreleased default frame buffer descriptor
- */
-+ (MTLComputePassDescriptor *)computePassDescriptor;
-
-/*!
- @property dispatchType
- @abstract The dispatch type of the compute command encoder.
- */
-@property (nonatomic) MTLDispatchType dispatchType;
-
-/*!
- @property sampleBufferAttachments
- @abstract An array of sample buffers and associated sample indices.
- */
-@property (readonly) MTLComputePassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments;
-
-@end
-
-NS_ASSUME_NONNULL_END
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLComputePipeline.h	2020-08-10 13:41:24.000000000 -0400
@@ -10,12 +10,6 @@
 #import <Metal/MTLArgument.h>
 #import <Metal/MTLStageInputOutputDescriptor.h>
 #import <Metal/MTLPipeline.h>
-
-#import <Metal/MTLLinkedFunctions.h>
-@protocol MTLFunctionHandle;
-
-@protocol MTLDynamicLibrary;
-
 NS_ASSUME_NONNULL_BEGIN
 
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
@@ -67,59 +61,11 @@
 @property (readonly) MTLPipelineBufferDescriptorArray *buffers API_AVAILABLE(macos(10.13), ios(11.0));
 
 /*!
- @property supportIndirectCommandBuffers
- @abstract This flag makes this pipeline usable with indirect command buffers.
- */
-@property (readwrite, nonatomic) BOOL supportIndirectCommandBuffers API_AVAILABLE(ios(13.0),macos(11.0));
-
-/*!
- @property insertLibraries
- @abstract The set of MTLDynamicLibrary to use to resolve external symbols before considering symbols from dependent MTLDynamicLibrary.
- @discussion Typical workflows use the libraries property of MTLCompileOptions to record dependent libraries at compile time without having to use insertLibraries.
- This property can be used to override symbols from dependent libraries for experimentation or evaluating alternative implementations.
- It can also be used to provide dynamic libraries that are dynamically created (for example, from source) that have no stable installName that can be used to automatically load from the file system.
- @see MTLDynamicLibrary
- */
-@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLDynamicLibrary>>* insertLibraries API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @property binaryArchives
- @abstract The set of MTLBinaryArchive to search for compiled code when creating the pipeline state.
- @discussion Accelerate pipeline state creation by providing archives of compiled code such that no compilation needs to happen on the fast path.
- @see MTLBinaryArchive
- */
-@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-/*!
  @method reset
  @abstract Restore all compute pipeline descriptor properties to their default values.
  */
 - (void)reset;
 
-
-@property (nullable, copy, nonatomic) MTLLinkedFunctions *linkedFunctions
-    API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-
-/*!
- @property supportAddingBinaryFunctions
- @abstract This flag makes this pipeline support creating a new pipeline by adding binary functions.
- */
-@property (readwrite, nonatomic) BOOL supportAddingBinaryFunctions
-    API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-/*!
- @property maxCallStackDepth
- @abstract The maximum depth of the call stack in stack frames from the kernel. Defaults to 1 additional stack frame.
- */
-@property (readwrite, nonatomic) NSUInteger maxCallStackDepth
-    API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-
 @end
 
 /*!
@@ -158,29 +104,6 @@
 @property (readonly) NSUInteger staticThreadgroupMemoryLength API_AVAILABLE(macos(10.13), ios(11.0));
 
 
-/*!
- @method imageblockMemoryLengthForDimensions:
- @brief Returns imageblock memory length for given image block dimensions.
- */
-- (NSUInteger)imageblockMemoryLengthForDimensions:(MTLSize)imageblockDimensions API_AVAILABLE(ios(11.0), macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
-
-
-/*!
- @property supportIndirectCommandBuffers
- @abstract Tells whether this pipeline state is usable through an Indirect Command Buffer.
- */
-@property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(ios(13.0),macos(11.0));
-
-
-- (nullable id<MTLFunctionHandle>)functionHandleWithFunction:(id<MTLFunction>)function API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-
-- (nullable id <MTLComputePipelineState>)newComputePipelineStateWithAdditionalBinaryFunctions:(nonnull NSArray<id<MTLFunction>> *)functions error:(__autoreleasing NSError **)error API_AVAILABLE(macos(11.0), ios(14.0));
-
-- (nullable id<MTLVisibleFunctionTable>)newVisibleFunctionTableWithDescriptor:(MTLVisibleFunctionTableDescriptor * __nonnull)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
-
-- (nullable id <MTLIntersectionFunctionTable>)newIntersectionFunctionTableWithDescriptor:(MTLIntersectionFunctionTableDescriptor * _Nonnull)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
 
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCounters.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCounters.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCounters.h	2020-08-21 13:05:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCounters.h	2020-08-10 13:41:24.000000000 -0400
@@ -38,22 +38,22 @@
  @constant MTLCommonCounterFragmentCycles The amount of cycles the fragment shader was running.
  @constant MTLCommonCounterRenderTargetWriteCycles The amount of cycles spent writing to the render targets.
  */
-typedef NSString * const MTLCommonCounter NS_TYPED_ENUM API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterTimestamp API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterTessellationInputPatches API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterVertexInvocations API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterPostTessellationVertexInvocations API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterClipperInvocations API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterClipperPrimitivesOut API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterFragmentInvocations API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterFragmentsPassed API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterComputeKernelInvocations API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterTotalCycles API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterVertexCycles API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterTessellationCycles API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterPostTessellationVertexCycles API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterFragmentCycles API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounter MTLCommonCounterRenderTargetWriteCycles API_AVAILABLE(macos(10.15), ios(14.0));
+typedef NSString * const MTLCommonCounter NS_TYPED_ENUM API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterTimestamp API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterTessellationInputPatches API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterVertexInvocations API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterPostTessellationVertexInvocations API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterClipperInvocations API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterClipperPrimitivesOut API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterFragmentInvocations API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterFragmentsPassed API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterComputeKernelInvocations API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterTotalCycles API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterVertexCycles API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterTessellationCycles API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterPostTessellationVertexCycles API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterFragmentCycles API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounter MTLCommonCounterRenderTargetWriteCycles API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @enum MTLCommonCounterSet
@@ -64,15 +64,15 @@
  @constant MTLCommonCounterSetStageUtilization A counter set containing utilization per stage.
  @constant MTLCommonCounterSetStatistic A counter set containing various statistics.
  */
-typedef NSString * const MTLCommonCounterSet NS_TYPED_ENUM API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounterSet MTLCommonCounterSetTimestamp API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounterSet MTLCommonCounterSetStageUtilization API_AVAILABLE(macos(10.15), ios(14.0));
-MTL_EXTERN MTLCommonCounterSet MTLCommonCounterSetStatistic API_AVAILABLE(macos(10.15), ios(14.0));
+typedef NSString * const MTLCommonCounterSet NS_TYPED_ENUM API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounterSet MTLCommonCounterSetTimestamp API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounterSet MTLCommonCounterSetStageUtilization API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+MTL_EXTERN MTLCommonCounterSet MTLCommonCounterSetStatistic API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 typedef struct
 {
     uint64_t timestamp;
-} MTLCounterResultTimestamp API_AVAILABLE(macos(10.15), ios(14.0));
+} MTLCounterResultTimestamp API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 typedef struct
 {
@@ -82,7 +82,7 @@
     uint64_t postTessellationVertexCycles;
     uint64_t fragmentCycles;
     uint64_t renderTargetCycles;
-} MTLCounterResultStageUtilization API_AVAILABLE(macos(10.15), ios(14.0));
+} MTLCounterResultStageUtilization API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 typedef struct
 {
@@ -94,15 +94,15 @@
     uint64_t fragmentInvocations;
     uint64_t fragmentsPassed;
     uint64_t computeKernelInvocations;
-} MTLCounterResultStatistic API_AVAILABLE(macos(10.15), ios(14.0));
+} MTLCounterResultStatistic API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @protocol MTLCounter
  @abstract A descriptor for a single counter.
  */
-MTL_EXPORT API_AVAILABLE(macos(10.15), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios)
 @protocol MTLCounter <NSObject>
-@property (readonly, copy) NSString *name API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readonly, copy) NSString *name API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 @end
 
 /*!
@@ -110,12 +110,12 @@
  @abstract A collection of MTLCounters that the device can capture in
  a single pass.
  */
-MTL_EXPORT API_AVAILABLE(macos(10.15), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios)
 @protocol MTLCounterSet <NSObject>
 /*!
  @property name The name of the counter set.
  */
-@property (readonly, copy) NSString *name API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readonly, copy) NSString *name API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property counters The set of counters captured by the counter set.
@@ -125,7 +125,7 @@
  they appear in the corresponding resolved counter structure.  Instead
  MTLCounterErrorValue will be written in the resolved buffer.
  */
-@property (readonly, copy) NSArray<id<MTLCounter>>* counters API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readonly, copy) NSArray<id<MTLCounter>>* counters API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 @end
 
@@ -133,27 +133,27 @@
  @interface MTLCounterSampleBufferDescriptor
  @abstract Object to represent the counter state.
  */
-MTL_EXPORT API_AVAILABLE(macos(10.15), ios(14.0))
+MTL_EXPORT API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios)
 @interface MTLCounterSampleBufferDescriptor : NSObject <NSCopying>
 /*!
  @property counterSet The counterset to be sampled for this counter sample buffer
  */
-@property (nullable, readwrite, retain) id<MTLCounterSet> counterSet API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readwrite, retain) id<MTLCounterSet> counterSet API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 /*!
  @property label A label to identify the sample buffer in debugging tools.
  */
-@property (readwrite, copy) NSString *label API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readwrite, copy) NSString *label API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 /*!
  @property storageMode The storage mode for the sample buffer.  Only
  MTLStorageModeShared and MTLStorageModePrivate may be used.
  */
-@property (readwrite) MTLStorageMode storageMode API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readwrite) MTLStorageMode storageMode API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property sampleCount The number of samples that may be stored in the
  counter sample buffer.
  */
-@property (readwrite) NSUInteger sampleCount API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readwrite) NSUInteger sampleCount API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 @end
 
 /*!
@@ -161,23 +161,23 @@
  @abstract The Counter Sample Buffer contains opaque counter samples as well
  as state needed to request a sample from the API.
  */
-API_AVAILABLE(macos(10.15), ios(14.0))
+API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios)
 @protocol MTLCounterSampleBuffer <NSObject>
 /*!
  @property device The device that created the sample buffer.  It is only valid
  to use the sample buffer with this device.
  */
-@property (readonly) id<MTLDevice> device API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readonly) id<MTLDevice> device API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property label The label for the sample buffer.  This is set by the label
  property of the descriptor that is used to create the sample buffer.
  */
-@property (readonly) NSString *label API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readonly) NSString *label API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 /*!
  @property sampleCount The number of samples that may be stored in this sample buffer.
  */
-@property (readonly) NSUInteger sampleCount API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readonly) NSUInteger sampleCount API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @method resolveCounterRange:
@@ -190,14 +190,14 @@
  MTLCounterErrorValue.
  */
 -(nullable NSData *)resolveCounterRange:(NSRange)range
-    API_AVAILABLE(macos(10.15), ios(14.0));
+    API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 @end
 
 /*!
  @constant MTLCounterErrorDomain
  @abstract NSErrors raised when creating a counter sample buffer.
  */
-API_AVAILABLE(macos(10.15), ios(14.0))
+API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios)
 MTL_EXTERN NSErrorDomain const MTLCounterErrorDomain;
 
 /*!
@@ -205,18 +205,14 @@
  @constant MTLCounterSampleBufferErrorOutOfMemory
  There wasn't enough memory available to allocate the counter sample buffer.
  
- @constant MTLCounterSampleBufferErrorInvalid
- Invalid parameter passed while creating counter sample buffer.
-
  @constant MTLCounterSampleBufferErrorInternal
  There was some other error in allocating the counter sample buffer.
  */
 typedef NS_ENUM(NSInteger, MTLCounterSampleBufferError)
 {
     MTLCounterSampleBufferErrorOutOfMemory,
-    MTLCounterSampleBufferErrorInvalid,
     MTLCounterSampleBufferErrorInternal,
-} API_AVAILABLE(macos(10.15), ios(14.0));
+} API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h	2020-08-13 09:33:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDefines.h	2020-07-01 13:31:32.000000000 -0400
@@ -9,8 +9,6 @@
 #import <TargetConditionals.h>
 
 #define MTL_EXPORT __attribute__((visibility ("default")))
-#define MTL_INTERN __attribute__((visibility ("hidden")))
-
 #ifdef __cplusplus
 #define MTL_EXTERN extern "C" MTL_EXPORT
 #else
@@ -18,9 +16,9 @@
 #endif
 
 #ifdef __cplusplus
-#define MTL_EXTERN_NO_EXPORT extern "C" MTL_INTERN
+#define MTL_EXTERN_NO_EXPORT extern "C"
 #else
-#define MTL_EXTERN_NO_EXPORT extern MTL_INTERN
+#define MTL_EXTERN_NO_EXPORT extern
 #endif
 
 /* Definition of 'MTL_INLINE'. */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-08-10 13:41:23.000000000 -0400
@@ -32,8 +32,6 @@
 @protocol MTLRasterizationRateMap;
 @class MTLRasterizationRateLayerDescriptor;
 @class MTLRasterizationRateMapDescriptor;
-@class MTLTileRenderPipelineDescriptor;
-@class MTLTilePipelineColorAttachmentDescriptor;
 @class MTLSamplerDescriptor;
 @class MTLRenderPipelineColorAttachmentDescriptor;
 @class MTLDepthStencilDescriptor;
@@ -41,8 +39,6 @@
 @class MTLCompileOptions;
 @class MTLRenderPipelineDescriptor;
 @class MTLRenderPassDescriptor;
-@class MTLComputePassDescriptor;
-@class MTLBlitPassDescriptor;
 @class MTLRenderPipelineReflection;
 @class MTLComputePipelineDescriptor;
 @class MTLComputePipelineReflection;
@@ -56,16 +52,6 @@
 @protocol MTLEvent;
 @protocol MTLSharedEvent;
 @class MTLSharedEventHandle;
-@protocol MTLDynamicLibrary;
-@protocol MTLBinaryArchive;
-@class MTLBinaryArchiveDescriptor;
-@class MTLAccelerationStructureDescriptor;
-@protocol MTLAccelerationStructure;
-@protocol MTLFunctionHandle;
-@protocol MTLVisibleFunctionTable;
-@class MTLVisibleFunctionTableDescriptor;
-@protocol MTLIntersectionFunctionTable;
-@class MTLIntersectionFunctionTableDescriptor;
 
 /*!
  @brief Returns a reference to the preferred system default Metal device.
@@ -117,9 +103,8 @@
  @brief Returns an NSArray of the current set of available Metal devices and installs a notification handler
  to be notified of any further changes (additions, removals, etc.).  The observer return value is retained by Metal and may be
  passed to MTLRemoveDeviceObserver() if the application no longer wishes to receive notifications.
- @note The observer out parameter is returned with a +1 retain count in addition to the retain mentioned above.
 */
-MTL_EXTERN NSArray <id<MTLDevice>> *MTLCopyAllDevicesWithObserver(id <NSObject> __nullable __strong * __nonnull observer, MTLDeviceNotificationHandler handler) API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios) NS_RETURNS_RETAINED;
+MTL_EXTERN NSArray <id<MTLDevice>> *MTLCopyAllDevicesWithObserver(id <NSObject> __nullable * __nonnull observer, MTLDeviceNotificationHandler handler) API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios) NS_RETURNS_RETAINED;
 
 /*!
  @brief Removes a previously installed observer for device change notifications.
@@ -148,7 +133,6 @@
     MTLFeatureSet_iOS_GPUFamily2_v5 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, macCatalyst, tvos) = 13,
     MTLFeatureSet_iOS_GPUFamily3_v4 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, macCatalyst, tvos) = 14,
     MTLFeatureSet_iOS_GPUFamily4_v2 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, macCatalyst, tvos) = 15,
-    MTLFeatureSet_iOS_GPUFamily5_v1 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, macCatalyst, tvos) = 16,
 
     MTLFeatureSet_macOS_GPUFamily1_v1 API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macCatalyst) = 10000,
     MTLFeatureSet_OSX_GPUFamily1_v1 API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) = MTLFeatureSet_macOS_GPUFamily1_v1, // deprecated
@@ -170,10 +154,8 @@
     MTLFeatureSet_tvOS_GPUFamily1_v2 API_AVAILABLE(tvos(10.0)) API_UNAVAILABLE(macos, ios) = 30001,
     
     MTLFeatureSet_tvOS_GPUFamily1_v3 API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(macos, ios) = 30002,
-    MTLFeatureSet_tvOS_GPUFamily2_v1 API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(macos, ios) = 30003,
     
     MTLFeatureSet_tvOS_GPUFamily1_v4 API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(macos, ios) = 30004,
-    MTLFeatureSet_tvOS_GPUFamily2_v2 API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(macos, ios) = 30005,
 } API_AVAILABLE(macos(10.11), ios(8.0), tvos(9.0));
 
 typedef NS_ENUM(NSInteger, MTLGPUFamily)
@@ -183,7 +165,6 @@
     MTLGPUFamilyApple3 = 1003,
     MTLGPUFamilyApple4 = 1004,
     MTLGPUFamilyApple5 = 1005,
-    MTLGPUFamilyApple6 = 1006,
     
     MTLGPUFamilyMac1 = 2001,
     MTLGPUFamilyMac2 = 2002,
@@ -217,7 +198,7 @@
     MTLPipelineOptionNone               = 0,
     MTLPipelineOptionArgumentInfo       = 1 << 0,
     MTLPipelineOptionBufferTypeInfo     = 1 << 1,
-    MTLPipelineOptionFailOnBinaryArchiveMiss API_AVAILABLE(macos(11.0), ios(14.0)) = 1 << 2,
+    
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 /*!
@@ -241,63 +222,6 @@
     MTLArgumentBuffersTier2 = 1,
 } API_AVAILABLE(macos(10.13), ios(11.0));
 
-/*!
- @enum MTLSparseTextureRegionAlignmentMode
- @abstract MTLSparseTextureRegionAlignmentMode determines type of alignment used when converting from pixel region to tile region.
- */
-typedef NS_ENUM(NSUInteger, MTLSparseTextureRegionAlignmentMode)
-{
-    MTLSparseTextureRegionAlignmentModeOutward   = 0,
-    MTLSparseTextureRegionAlignmentModeInward    = 1,
-} API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-/**
- * @brief Describes the memory requirements for an acceleration structure
- */
-typedef struct {
-    /**
-     * @brief The required size, in bytes, of the built acceleration structure
-     */
-    NSUInteger accelerationStructureSize;
-    
-    /**
-     * @brief The required size, in bytes, of the scratch buffer used to build the acceleration structure
-     */
-    NSUInteger buildScratchBufferSize;
-    
-    /**
-     * @brief The required size, in bytes, of the scratch buffer used to refit the acceleration structure
-     */
-    NSUInteger refitScratchBufferSize;
-} MTLAccelerationStructureSizes;
-
-/*!
- @enum MTLCounterSamplingPoint
- @abstract MTLCounterSamplingPoint determines type of sampling points that are supported on given device.
-
- @constant MTLCounterSamplingPointAtStageBoundary
- Counter sampling points at render, compute, and blit command encoder stage boundary are supported.
-
- @constant MTLCounterSamplingPointAtDrawBoundary
- Counter sampling at draw boundary is supported, render encoder method sampleCountersInBuffer can be used for sampling.
-
- @constant MTLCounterSamplingPointAtDispatchBoundary
- Counter sampling at compute dispatch boundary is supported, compute encoder method sampleCountersInBuffer can be used for sampling.
-
- @constant MTLCounterSamplingPointAtTileDispatchBoundary
- Counter sampling at tile shader dispatch boundary is supported.
-
- @constant MTLCounterSamplingPointAtBlitBoundary
- Counter sampling at blit boundary is supported, blit encoder method sampleCountersInBuffer can be used for sampling.
-*/
-typedef NS_ENUM(NSUInteger, MTLCounterSamplingPoint)
-{
-    MTLCounterSamplingPointAtStageBoundary,
-    MTLCounterSamplingPointAtDrawBoundary,
-    MTLCounterSamplingPointAtDispatchBoundary,
-    MTLCounterSamplingPointAtTileDispatchBoundary,
-    MTLCounterSamplingPointAtBlitBoundary
-} API_AVAILABLE(macos(11.0), ios(14.0));
 
 /*!
  @abstract Represent a memory size and alignment in bytes.
@@ -490,40 +414,7 @@
  */
 @property (readonly, getter=areRasterOrderGroupsSupported) BOOL rasterOrderGroupsSupported API_AVAILABLE(macos(10.13), ios(11.0));
 
-/*!
- @property supports32BitFloatFiltering
- @abstract Query device for 32-bit Float texture filtering support. Specifically, R32Float, RG32Float, and RGBA32Float.
- @return BOOL value. If YES, the device supports filtering 32-bit Float textures. If NO, the device does not.
- */
-@property(readonly) BOOL supports32BitFloatFiltering API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
-/*!
- @property supports32BitMSAA
- @abstract Query device for 32-bit MSAA texture support. Specifically, added support for allocating 32-bit Integer format textures (R32Uint, R32Sint, RG32Uint, RG32Sint, RGBA32Uint, and RGBA32Sint) and resolving 32-bit Float format textures (R32Float, RG32Float, and RGBA32Float).
- @return BOOL value. If YES, the device supports these additional 32-bit MSAA texture capabilities. If NO, the devices does not.
- */
-@property(readonly) BOOL supports32BitMSAA API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
-
-/*!
-@property supportsQueryTextureLOD
-@abstract Query device for whether it supports the `calculate_clampled_lod` and `calculate_unclamped_lod` Metal shading language functionality.
-@return BOOL value. If YES, the device supports the calculate LOD functionality. If NO, the device does not.
-*/
-@property (readonly) BOOL supportsQueryTextureLOD API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
-
-/*!
- @property supportsBCTextureCompression
- @abstract Query device for BC Texture format support
- @return BOOL value. If YES, the device supports compressed BC Texture formats. If NO, the device does not.
- */
- @property (readonly) BOOL supportsBCTextureCompression API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
-
-/*!
- @property supportsPullModelInterpolation
- @abstract Query device for pull model interpolation support which allows a fragment shader to compute multiple interpolations (at center, at centroid, at offset, at sample) of a fragment input.
- @return BOOL value. If YES, the device supports pull model interpolation. If NO, the device does not.
- */
-@property(readonly) BOOL supportsPullModelInterpolation API_AVAILABLE(macos(11.0),ios(14.0));
 
 /*!
  @property barycentricsSupported
@@ -531,12 +422,9 @@
  @return BOOL value. If YES, the device barycentric coordinates
  */
 @property(readonly, getter=areBarycentricCoordsSupported) BOOL barycentricCoordsSupported API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
-/*!
- @property supportsShaderBarycentricCoordinates
- @abstract Query device for Barycentric Coordinates support.
- @return BOOL value. If YES, the device supports barycentric coordinates. If NO, the device does not.
- */
- @property (readonly) BOOL supportsShaderBarycentricCoordinates API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+
+@property (readonly) BOOL supportsShaderBarycentricCoordinates API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+
 
 /*!
  @property currentAllocatedSize
@@ -794,19 +682,6 @@
 
 
 /*!
- @method newRenderPipelineStateWithTileDescriptor:options:reflection:error:
- @abstract Create and compile a new MTLRenderPipelineState object synchronously given a MTLTileRenderPipelineDescriptor.
- */
-- (nullable id <MTLRenderPipelineState>)newRenderPipelineStateWithTileDescriptor:(MTLTileRenderPipelineDescriptor*)descriptor options:(MTLPipelineOption)options reflection:(MTLAutoreleasedRenderPipelineReflection * __nullable)reflection error:(__autoreleasing NSError **)error API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-
-/*!
- @method newRenderPipelineStateWithTileDescriptor:options:completionHandler:
- @abstract Create and compile a new MTLRenderPipelineState object asynchronously given a MTLTileRenderPipelineDescriptor.
- */
-- (void)newRenderPipelineStateWithTileDescriptor:(MTLTileRenderPipelineDescriptor *)descriptor options:(MTLPipelineOption)options completionHandler:(MTLNewRenderPipelineStateWithReflectionCompletionHandler)completionHandler API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
  @property maxThreadgroupMemoryLength
  @abstract The maximum threadgroup memory available, in bytes.
  */
@@ -911,42 +786,8 @@
 
 //Keep around to keep building
 
-/*!
- * @method sparseTileSizeWithTextureType:pixelFormat:sampleCount:
- * @abstract Returns tile size for sparse texture with given type, pixel format and sample count.
- */
--(MTLSize) sparseTileSizeWithTextureType:(MTLTextureType)textureType
-                             pixelFormat:(MTLPixelFormat)pixelFormat
-                             sampleCount:(NSUInteger)sampleCount API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-/*!
- @property sparseTileSizeInBytes
- @abstract Returns the number of bytes required to map one sparse texture tile.
- */
-@property (readonly) NSUInteger sparseTileSizeInBytes API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
 
-@optional
-/*!
- * @method convertSparsePixelRegions:toTileRegions:withTileSize:alignmentMode:numRegions:
- * @abstract Converts regions in pixels to regions in sparse tiles using specified alignment mode.
-   Tile size can be obtained from tileSizeWithTextureType:pixelFormat:sampleCount: method.
- */
--(void) convertSparsePixelRegions:(const MTLRegion[_Nonnull])pixelRegions
-                    toTileRegions:(MTLRegion[_Nonnull])tileRegions
-                     withTileSize:(MTLSize)tileSize
-                    alignmentMode:(MTLSparseTextureRegionAlignmentMode)mode
-                       numRegions:(NSUInteger)numRegions API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
 
-/*!
- * @method convertSparseTileRegions:toPixelRegions:withTileSize:numRegions:
- * @abstract Convertes region in sparse tiles to region in pixels
-   Tile size can be obtained from tileSizeWithTextureType:pixelFormat:sampleCount: method.
- */
--(void) convertSparseTileRegions:(const MTLRegion[_Nonnull])tileRegions
-                  toPixelRegions:(MTLRegion[_Nonnull])pixelRegions
-                    withTileSize:(MTLSize)tileSize
-                      numRegions:(NSUInteger)numRegions API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-@required
 
 
 
@@ -956,7 +797,7 @@
  @property counterSets
  @abstract Returns the set of Counter Sets exposed by the device.
  */
-@property (readonly, nullable) NSArray<id<MTLCounterSet>>* counterSets API_AVAILABLE(macos(10.15), ios(14.0));
+@property (readonly, nullable) NSArray<id<MTLCounterSet>>* counterSets API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 
 /*!
@@ -969,30 +810,17 @@
  */
 - (nullable id<MTLCounterSampleBuffer>) newCounterSampleBufferWithDescriptor:(MTLCounterSampleBufferDescriptor*)descriptor
                                                               error:(NSError**)error
-    API_AVAILABLE(macos(10.15), ios(14.0));
+    API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
-#if defined(MTL_TIMESTAMP_AS_NSUINTEGER) && MTL_TIMESTAMP_AS_NSUINTEGER
-typedef NSUInteger MTLTimestamp;
-#else
-typedef uint64_t MTLTimestamp;
-#endif
 /*!
  @method sampleTimestamps:gpuTimestamp:
  @abstract Sample the CPU and GPU timestamps as closely as possible.
  @param cpuTimestamp The timestamp on the CPU
  @param gpuTimestamp The timestamp on the GPU
  */
--(void)sampleTimestamps:(MTLTimestamp *)cpuTimestamp
-           gpuTimestamp:(MTLTimestamp *)gpuTimestamp
-    API_AVAILABLE(macos(10.15), ios(14.0));
-
-/*!
- @method supportsCounterSampling:
- @abstract Query device for counter sampling points support.
- @param samplingPoint Query index
- @return BOOL value. If YES, the device supports counter sampling at given point.
-*/
-- (BOOL)supportsCounterSampling:(MTLCounterSamplingPoint)samplingPoint API_AVAILABLE(macos(11.0), ios(14.0));
+-(void)sampleTimestamps:(NSUInteger *)cpuTimestamp
+           gpuTimestamp:(NSUInteger *)gpuTimestamp
+    API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property supportsVertexAmplificationCount:
@@ -1002,52 +830,5 @@
  */
 - (BOOL)supportsVertexAmplificationCount:(NSUInteger)count API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4));
 
-/*!
- @property supportsDynamicLibraries
- @abstract Query device support for compiling dynamic libraries.
- @return BOOL value. If YES, the device supports compiling dynamic libraries. If NO, the devices does not.
- */
-@property(readonly) BOOL supportsDynamicLibraries API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @method newDynamicLibrary:error:
- @abstract Creates a MTLDynamicLibrary by compiling the code in a MTLLibrary.
- @see MTLDynamicLibrary
- @param library The MTLLibrary from which to compile code. This library must have .type set to MTLLibraryTypeDynamic.
- @param error If an error occurs during creation, this parameter is updated to describe the failure.
- @return On success, the MTLDynamicLibrary containing compiled code. On failure, nil.
- */
-- (nullable id<MTLDynamicLibrary>) newDynamicLibrary:(id<MTLLibrary>)library error:(NSError **) error API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @method newDynamicLibraryWithURL:error:
- @abstract Creates a MTLDynamicLibrary by loading compiled code from a file.
- @see MTLDynamicLibrary
- @param url The file URL from which to load. If the file contains no compiled code for this device, compilation is attempted as with newDynamicLibrary:error:
- @param error If an error occurs during creation, this parameter is updated to describe the failure.
- @return On success, the MTLDynamicLibrary containing compiled code (either loaded or compiled). On failure, nil.
- */
-- (nullable id<MTLDynamicLibrary>) newDynamicLibraryWithURL:(NSURL *)url error:(NSError **) error API_AVAILABLE(macos(11.0), ios(14.0));
-/*!
- @method newBinaryArchiveWithDescriptor:error:
- @abstract Creates a MTLBinaryArchive using the configuration in the descriptor.
- @see MTLBinaryArchive
- @param descriptor The descriptor for the configuration of the binary archive to create.
- @param error If an error occurs during creation, this parameter is updated to describe the failure.
- @return On success, the created MTLBinaryArchive. On failure, nil.
- */
-- (nullable id<MTLBinaryArchive>) newBinaryArchiveWithDescriptor:(MTLBinaryArchiveDescriptor*)descriptor
-                                                           error:(NSError**)error API_AVAILABLE(macos(11.0), ios(14.0));
-
-@property (readonly) BOOL supportsRaytracing API_AVAILABLE(macos(11.0), ios(14.0));
-
-- (MTLAccelerationStructureSizes)accelerationStructureSizesWithDescriptor:(MTLAccelerationStructureDescriptor *)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
-
-- (nullable id <MTLAccelerationStructure>)newAccelerationStructureWithSize:(NSUInteger)size API_AVAILABLE(macos(11.0), ios(14.0));
-- (nullable id <MTLAccelerationStructure>)newAccelerationStructureWithDescriptor:(MTLAccelerationStructureDescriptor *)descriptor API_AVAILABLE(macos(11.0), ios(14.0));
-
-@property (readonly) BOOL supportsFunctionPointers API_AVAILABLE(macos(11.0), ios(14.0));
-
-
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h	2020-08-21 13:05:30.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDynamicLibrary.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,81 +0,0 @@
-//
-//  MTLDynamicLibrary_Private.h
-//  Metal
-//
-//  Copyright (c) 2020 Apple Inc. All rights reserved.
-//
-
-
-#import <Metal/MTLDefines.h>
-#import <Metal/MTLDevice.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-MTL_EXTERN NSErrorDomain const MTLDynamicLibraryDomain API_AVAILABLE(macos(11.0), ios(14.0));
-
-typedef NS_ENUM(NSUInteger, MTLDynamicLibraryError)
-{
-    MTLDynamicLibraryErrorNone = 0,
-    MTLDynamicLibraryErrorInvalidFile = 1,
-    MTLDynamicLibraryErrorCompilationFailure = 2,
-    MTLDynamicLibraryErrorUnresolvedInstallName = 3,
-    MTLDynamicLibraryErrorDependencyLoadFailure = 4,
-    MTLDynamicLibraryErrorUnsupported = 5,
-} API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @protocol MTLDynamicLibrary
- @abstract A container for the binary representation of code compiled for a MTLDevice.
- @discussion MTLDynamicLibrary can be created in two ways:
- 1) MTLDevice newDynamicLibrary:error:
- This method takes an MTLLibrary (which has .type set to MTLLibraryTypeDynamic) and then compiles the code in the MTLLibrary for the current device.
- 2) MTLDevice newDynamicLibraryWithURL:error
- This method loads from a file a previously serialized MTLDynamicLibrary. If the dynamic library containg compiled code for the current device, that code is loaded.
- Otherwise, as a fallback, the MTLLibrary contents used to create the MTLDynamicLibrary are compiled for the current device similar to path #1 above.
- This path may also be taken if the driver for the current device has been updated or has otherwise become incompatible with the compiled code.
- Either way, if a MTLDynamicLibrary is successfully created, it contains compiled code for the current device.
- That code may be used via MTLComputePipelineDescriptor .insertLibraries to allow the code to be loaded into a MTLComputePipelineState
- It may also be used as an argument to MTLCompileOptions .libraries so that another MTLLibrary is linked against the code in this MTLDynamicLibrary.
- Such library dependencies are encoded into the resulting MTLLibrary by embedding the install name of the MTLDynamicLibrary.
- When creating a MTLComputePipelineState from a function in that MTLLibrary, the embedded install names are used to load MTLDynamicLibrary instances via path #2 (possibly falling back to #1 as well).
- If an embedded install name could not be used to load a MTLDynamicLibrary from the path indicated by the install name, the creation of the MTLComputePipelineState fails.
- The set of both the implictly loaded MTLDynamicLibrary and the MTLDynamicLibrary specified with .insertLibraries are used to resolve any unresolved symbols in the source MTLLibrary (or in other MTLDynamicLibrary).
- If any unresolved symbols remain after searching the set, the creation of the MTLComputePipelineState fails.
- Otherwise, the MTLComputePipelineState creation succeeds, and the set of MTLDynamicLibraries used are retained by the MTLComputePipelineState.
- */
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLDynamicLibrary <NSObject>
-
-/*!
- @property label
- @abstract A string to help identify this object.
- */
-@property (nullable, copy, atomic) NSString *label;
-
-/*!
- @property device
- @abstract The device this resource was created against.  This resource can only be used with this device.
- */
-@property (readonly) id<MTLDevice> device;
-
-/*!
- @property installName
- @abstract The installName of this dynamic library. Can not be nil.
- */
-@property (readonly) NSString *installName;
-
-/*!
- @method serializeToURL:error:
- @abstract Writes the contents of the MTLDynamicLibrary to a file.
- @discussion On success, the file will contain a representation of the MTLLibrary from which the MTLDynamicLibrary was originally created, as well as the compiled code for the current device.
- Such files may be combined with offline tools to contain the compiled code for multiple devices.
- If this MTLDynamicLibrary was created from a file that contained compiled code for multiple devices, the compiled code for all other devices is not written (since only compiled code for the current device was loaded).
- @param url The file URL to which to write the content of the dynamic library. It the URL does not refer to a file, the function fails.
- @param error If the function fails, this will be set to describe the failure. This can be (but is not required to be) an error from the MTLDynamicLibraryDomain domain. Other possible errors can be file access or I/O related.
- @return Whether or not the writing the file succeeded.
- */
-- (BOOL) serializeToURL:(NSURL *)url error:(NSError **)error;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionDescriptor.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,68 +0,0 @@
-//
-//  MTLFunctionDescriptor.h
-//  Metal
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-
-#import <Foundation/Foundation.h>
-#import <Metal/MTLDefines.h>
-#import <Metal/MTLArgument.h>
-#import <Metal/MTLFunctionConstantValues.h>
-
-
-typedef NS_OPTIONS(NSUInteger, MTLFunctionOptions) {
-    /**
-     * @brief Default usage
-     */
-    MTLFunctionOptionNone = 0,
-    
-    /**
-     * @brief Compiles the found function. This enables dynamic linking of this `MTLFunction`.
-     * Only supported for `visible` functions.
-     */
-    MTLFunctionOptionCompileToBinary API_AVAILABLE(macos(11.0), ios(14.0)) = 1 << 0,
-} API_AVAILABLE(macos(11.0), ios(14.0));
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLFunctionDescriptor : NSObject <NSCopying>
-
-/*!
- @method functionDescriptor
- @abstract Create an autoreleased function descriptor
- */
-+ (nonnull MTLFunctionDescriptor *)functionDescriptor;
-
-/*!
-* @property name
-* @abstract The name of the `visible` function to find.
-*/
-@property (nullable, copy, nonatomic) NSString *name;
-
-/*!
-* @property specializedName
-* @abstract An optional new name for a `visible` function to allow reuse with different specializations.
-*/
-@property (nullable, copy, nonatomic) NSString *specializedName;
-
-/*!
-* @property constantValues
-* @abstract The set of constant values assigned to the function constants. Compilation fails if you do not provide valid constant values for all required function constants.
-*/
-@property (nullable, nonatomic, copy) MTLFunctionConstantValues *constantValues;
-
-/*!
-* @property options
-* @abstract The options to use for this new `MTLFunction`.
-*/
-@property (nonatomic) MTLFunctionOptions options;
-
-
-@end
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLIntersectionFunctionDescriptor : MTLFunctionDescriptor <NSCopying>
-
-@end
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionHandle.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,21 +0,0 @@
-//
-//  MTLFunctionHandle.h
-//  Framework
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-
-#import <Foundation/Foundation.h>
-#import <Metal/MTLDefines.h>
-#import <Metal/MTLLibrary.h>
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLFunctionHandle <NSObject>
-@property (readonly) MTLFunctionType functionType;
-@property (readonly, nonnull) NSString* name;
-@property (readonly, nonnull) id<MTLDevice> device;
-@end
-
-#import <Metal/MTLVisibleFunctionTable.h>
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLFunctionLog.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,44 +0,0 @@
-//
-//  MTLFunctionLog.h
-//  Metal
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-#ifndef MTLFunctionLog_h
-#define MTLFunctionLog_h
-
-#import <Metal/MTLTypes.h>
-
-@protocol MTLFunction;
-
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-typedef NS_ENUM(NSUInteger, MTLFunctionLogType) {
-    MTLFunctionLogTypeValidation   = 0, /// validation
-};
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLLogContainer <NSFastEnumeration>
-@end
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLFunctionLogDebugLocation <NSObject>
-@property (readonly, nullable, nonatomic) NSString* functionName;  // faulting function
-@property (readonly, nullable, nonatomic) NSURL* URL;              // source location
-@property (readonly, nonatomic) NSUInteger line;                   // line number
-@property (readonly, nonatomic) NSUInteger column;                 // column in line
-@end
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLFunctionLog <NSObject>
-@property (readonly, nonatomic) MTLFunctionLogType type;
-@property (readonly, nullable, nonatomic) NSString* encoderLabel;
-@property (readonly, nullable, nonatomic) id<MTLFunction> function;
-@property (readonly, nullable, nonatomic) id<MTLFunctionLogDebugLocation> debugLocation;
-@end
-
-
-
-
-#endif /* MTLFunctionLog_h */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h	2020-08-10 13:41:24.000000000 -0400
@@ -30,7 +30,6 @@
 {
     MTLHeapTypeAutomatic = 0,
     MTLHeapTypePlacement = 1,
-    MTLHeapTypeSparse API_AVAILABLE(macos(11.0), macCatalyst(14.0)) = 2 ,
 } API_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2020-08-10 13:41:24.000000000 -0400
@@ -22,9 +22,6 @@
     MTLIndirectCommandTypeDrawPatches         API_UNAVAILABLE(tvos) = (1 << 2),
     MTLIndirectCommandTypeDrawIndexedPatches  API_UNAVAILABLE(tvos) = (1 << 3) ,
 
-    MTLIndirectCommandTypeConcurrentDispatch  API_AVAILABLE(ios(13.0),macos(11.0)) = (1 << 5), /* Dispatch threadgroups with concurrent execution */
-
-     MTLIndirectCommandTypeConcurrentDispatchThreads  API_AVAILABLE(ios(13.0),macos(11.0)) = (1 << 6), /* Dispatch threads with concurrent execution */
 } API_AVAILABLE(macos(10.14), ios(12.0));
 
 
@@ -35,9 +32,9 @@
 {
     uint32_t location;
     uint32_t length;
-}  MTLIndirectCommandBufferExecutionRange API_AVAILABLE(macos(10.14), macCatalyst(13.0), ios(13.0));
+}  MTLIndirectCommandBufferExecutionRange API_AVAILABLE(macos(10.14), macCatalyst(13.0)) API_UNAVAILABLE(ios);
 
-MTL_INLINE MTLIndirectCommandBufferExecutionRange MTLIndirectCommandBufferExecutionRangeMake(uint32_t location, uint32_t length) API_AVAILABLE(macos(10.14), macCatalyst(13.0), ios(13.0))
+MTL_INLINE MTLIndirectCommandBufferExecutionRange MTLIndirectCommandBufferExecutionRangeMake(uint32_t location, uint32_t length) API_AVAILABLE(macos(10.14), macCatalyst(13.0)) API_UNAVAILABLE(ios)
 {
     MTLIndirectCommandBufferExecutionRange icbRange = {location, length};
     return icbRange;
@@ -48,7 +45,7 @@
  Describes the limits and features that can be used in an indirect command
  */
 MTL_EXPORT API_AVAILABLE(macos(10.14), ios(12.0))
-@interface MTLIndirectCommandBufferDescriptor : NSObject <NSCopying>
+@interface MTLIndirectCommandBufferDescriptor : NSObject
 
 /*!
  @abstract
@@ -82,11 +79,6 @@
  */
 @property (readwrite, nonatomic) NSUInteger maxFragmentBufferBindCount;
 
-/*!
- @absract
- The maximum bind index of kernel (or tile) argument buffers that can be set per command.
- */
-@property (readwrite, nonatomic) NSUInteger maxKernelBufferBindCount API_AVAILABLE(ios(13.0),macos(11.0));
 
 
 @end
@@ -100,7 +92,6 @@
 -(void)resetWithRange:(NSRange)range;
 
 - (id <MTLIndirectRenderCommand>)indirectRenderCommandAtIndex:(NSUInteger)commandIndex;
-- (id <MTLIndirectComputeCommand>)indirectComputeCommandAtIndex:(NSUInteger)commandIndex API_AVAILABLE(ios(13.0),macos(11.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2020-08-10 13:41:24.000000000 -0400
@@ -17,7 +17,7 @@
  */
 API_AVAILABLE(macos(10.14), ios(12.0))
 @protocol MTLIndirectRenderCommand <NSObject>
-- (void)setRenderPipelineState:(id <MTLRenderPipelineState>)pipelineState API_AVAILABLE(macos(10.14), macCatalyst(13.0), ios(13.0));
+- (void)setRenderPipelineState:(id <MTLRenderPipelineState>)pipelineState API_AVAILABLE(macos(10.14), macCatalyst(13.0)) API_UNAVAILABLE(ios);
 
 - (void)setVertexBuffer:(id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index;
 - (void)setFragmentBuffer:(id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index;
@@ -43,30 +43,6 @@
 
 @end
 
-API_AVAILABLE(ios(13.0),macos(11.0))
-@protocol MTLIndirectComputeCommand <NSObject>
-- (void)setComputePipelineState:(id <MTLComputePipelineState>)pipelineState API_AVAILABLE(ios(13.0),macos(11.0));
-
-- (void)setKernelBuffer:(id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index;
-
-
-- (void)concurrentDispatchThreadgroups:(MTLSize)threadgroupsPerGrid
-                 threadsPerThreadgroup:(MTLSize)threadsPerThreadgroup;
-- (void)concurrentDispatchThreads:(MTLSize)threadsPerGrid
-            threadsPerThreadgroup:(MTLSize)threadsPerThreadgroup;
-
-- (void)setBarrier;
-
-- (void)clearBarrier;
-
-- (void)setImageblockWidth:(NSUInteger)width height:(NSUInteger)height API_AVAILABLE(ios(14.0), macos(11.0));
-
-- (void)reset;
-
-
-- (void)setThreadgroupMemoryLength:(NSUInteger)length atIndex:(NSUInteger)index;
-- (void)setStageInRegion:(MTLRegion)region;
-@end
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,96 +0,0 @@
-//
-//  MTLIntersectionFunctionTable.h
-//  Framework
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-#import <Metal/MTLDefines.h>
-
-
-#import <Metal/MTLResource.h>
-#import <Metal/MTLFunctionHandle.h>
-
-/**
- * @brief Signature defining what data is provided to an intersection function. The signature
- * must match across the shading language declaration of the intersection function table,
- * intersection functions in the table, and the intersector using the table.
- */
-typedef NS_OPTIONS(NSUInteger, MTLIntersectionFunctionSignature) {
-	/**
-	 * @Brief No signature
-	 */
-	MTLIntersectionFunctionSignatureNone = 0,
-
-	/**
-	 * @brief The intersection functions are entitled to read the built-in instance_id as described in
-	 * the Metal Shading Language Guide.
-	 */
-	MTLIntersectionFunctionSignatureInstancing = (1 << 0),
-
-	/**
-	 * @brief The triangle intersection functions are entitled to to read the built-in barycentric_coord
-	 * and front_facing as described in the Metal Shading Language Guide.
-	 */
-	MTLIntersectionFunctionSignatureTriangleData = (1 << 1),
-
-	/**
-	 * @brief The intersection functions are entitled to query world_space_origin and
-	 * world_space_direction as described in the Metal Shading Language Guide.
-	 */
-	MTLIntersectionFunctionSignatureWorldSpaceData = (1 << 2)
-} MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0));
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLIntersectionFunctionTableDescriptor : NSObject
-
-/*!
- @method intersectionFunctionTableDescriptor
- @abstract Create an autoreleased intersection function table descriptor
- */
-+ (nonnull MTLIntersectionFunctionTableDescriptor *)intersectionFunctionTableDescriptor;
-
-/*!
-* @property functionCount
-* @abstract The number of functions in the table.
-*/
-@property (nonatomic) NSUInteger functionCount;
-
-@end
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLIntersectionFunctionTable <MTLResource>
-
-
-- (void)setBuffer:(nullable id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index;
-- (void)setBuffers:(const id <MTLBuffer> __nullable [__nonnull])buffers offsets:(const NSUInteger [__nonnull])offsets withRange:(NSRange)range;
-
-
-- (void)setFunction:(nullable id <MTLFunctionHandle>)function atIndex:(NSUInteger)index;
-- (void)setFunctions:(const id <MTLFunctionHandle> __nullable [__nonnull])functions withRange:(NSRange)range;
-
-/*
- * @brief Initialize the function at the given index with a triangle intersection function
- * with the given signature which always accepts ray/triangle intersections. If this method is
- * not called and an intersection function is not otherwise set at the given index,
- * ray/triangle intersections will be ignored if a call to the function at the given index
- * would be required. Ray/triangle intersections are always accepted if an intersection
- * function table is not provided.
- */
-- (void)setOpaqueTriangleIntersectionFunctionWithSignature:(MTLIntersectionFunctionSignature)signature atIndex:(NSUInteger)index;
-
-/*
- * @brief Initialize the function at the given range with a triangle intersection function
- * with the given signature which always accepts ray/triangle intersections. If this method is
- * not called and an intersection function is not otherwise set at an index in the given range,
- * ray/triangle intersections will be ignored if a call to the function at that index
- * would be required. Ray/triangle intersections are always accepted if an intersection
- * function table is not provided.
- */
-- (void)setOpaqueTriangleIntersectionFunctionWithSignature:(MTLIntersectionFunctionSignature)signature withRange:(NSRange)range;
-
-- (void)setVisibleFunctionTable:(nullable id <MTLVisibleFunctionTable>)functionTable atBufferIndex:(NSUInteger)bufferIndex;
-- (void)setVisibleFunctionTables:(const id <MTLVisibleFunctionTable> __nullable [__nonnull])functionTables withBufferRange:(NSRange)bufferRange;
-
-@end
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h	2020-08-10 13:41:24.000000000 -0400
@@ -11,16 +11,12 @@
 #import <Metal/MTLArgument.h>
 
 
-#import <Metal/MTLFunctionDescriptor.h>
-
 NS_ASSUME_NONNULL_BEGIN
 @protocol MTLDevice;
 @protocol MTLFunction;
 @protocol MTLLibrary;
 @class MTLCompileOptions;
 @class MTLFunctionConstantValues;
-@class MTLIntersectionFunctionDescriptor;
-@protocol MTLDynamicLibrary;
 
 
 @protocol MTLArgumentEncoder;
@@ -75,8 +71,6 @@
     MTLFunctionTypeVertex = 1,
     MTLFunctionTypeFragment = 2,
     MTLFunctionTypeKernel = 3,
-    MTLFunctionTypeVisible API_AVAILABLE(macos(11.0), ios(14.0)) = 5,
-    MTLFunctionTypeIntersection API_AVAILABLE(macos(11.0), ios(14.0)) = 6,
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 
@@ -96,7 +90,7 @@
 
 /*!
  @protocol MTLFunction
- @abstract A handle to intermediate code used as inputs for either a MTLComputePipelineState or a MTLRenderPipelineState.
+ @abstract A handle to to intermediate code used as inputs for either a MTLComputePipelineState or a MTLRenderPipelineState.
  @discussion MTLFunction is a single vertex shader, fragment shader, or compute function.  A Function can only be used with the device that it was created against.
 */
 API_AVAILABLE(macos(10.11), ios(8.0))
@@ -168,32 +162,18 @@
                                                                   reflection:(MTLAutoreleasedArgument * __nullable)reflection API_AVAILABLE(macos(10.13), ios(11.0));
 
 
-
-/*!
- @property options
- @abstract The options this function was created with.
- */
-@property (readonly) MTLFunctionOptions options API_AVAILABLE(macos(11.0), ios(14.0));
-
-
 @end
 
 typedef NS_ENUM(NSUInteger, MTLLanguageVersion) {
+
     MTLLanguageVersion1_0 API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, macCatalyst) = (1 << 16),
     MTLLanguageVersion1_1 API_AVAILABLE(macos(10.11), ios(9.0)) = (1 << 16) + 1,
     MTLLanguageVersion1_2 API_AVAILABLE(macos(10.12), ios(10.0)) = (1 << 16) + 2,
     MTLLanguageVersion2_0 API_AVAILABLE(macos(10.13), ios(11.0)) = (2 << 16),
     MTLLanguageVersion2_1 API_AVAILABLE(macos(10.14), ios(12.0)) = (2 << 16) + 1,
     MTLLanguageVersion2_2 API_AVAILABLE(macos(10.15), ios(13.0)) = (2 << 16) + 2,
-    MTLLanguageVersion2_3 API_AVAILABLE(macos(11.0), ios(14.0)) = (2 << 16) + 3,
-
 } API_AVAILABLE(macos(10.11), ios(9.0));
 
-typedef NS_ENUM(NSInteger, MTLLibraryType) {
-    MTLLibraryTypeExecutable = 0,
-    MTLLibraryTypeDynamic = 1,
-} API_AVAILABLE(macos(11.0), ios(14.0));
-
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
 @interface MTLCompileOptions : NSObject <NSCopying>
 
@@ -220,47 +200,6 @@
  */
 @property (readwrite, nonatomic) MTLLanguageVersion languageVersion API_AVAILABLE(macos(10.11), ios(9.0));
 
-/*!
- @property type
- @abstract Which type the library should be compiled as. The default value is MTLLibraryTypeExecutable.
- @discussion MTLLibraryTypeExecutable is suitable to build a library of "kernel", "vertex" and "fragment" qualified functions.
- MTLLibraryType is suitable when the compilation result will instead be used to instantiate a MTLDynamicLibrary.
- MTLDynamicLibrary contains no qualified functions, but it's unqualified functions and variables can be used as an external dependency for compiling other libraries.
-*/
-@property (readwrite, nonatomic) MTLLibraryType libraryType API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @property installName
- @abstract The install name of this dynamic library.
- @discussion The install name is used when a pipeline state is created that depends, directly or indirectly, on a dynamic library.
- The installName is embedded into any other MTLLibrary that links against the compilation result.
- This property should be set such that the dynamic library can be found in the file system at the time a pipeline state is created.
- Specify one of:
- - an absolute path to a file from which the dynamic library can be loaded, or
- - a path relative to @executable_path, where @executable_path is substituted with the directory name from which the MTLLibrary containing the MTLFunction entrypoint used to create the pipeline state is loaded, or
- - a path relative to @loader_path, where @loader_path is substituted with the directory name from which the MTLLibrary with the reference to this installName embedded is loaded.
- The first is appropriate for MTLDynamicLibrary written to the file-system using its serializeToURL:error: method on the current device.
- The others are appropriate when the MTLDynamicLibrary is installed as part of a bundle or app, where the absolute path is not known.
- This property is ignored when the type property is not set to MTLLibraryTypeDynamic.
- This propery should not be null if the property type is set to MTLLibraryTypeDynamic: the compilation will fail in that scenario.
- */
-@property (readwrite, nullable, copy, nonatomic) NSString *installName API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @property libraries
- @abstract A set of MTLDynamicLibrary instances to link against.
- The installName of the provided MTLDynamicLibrary is embedded into the compilation result.
- When a function from the resulting MTLLibrary is used (either as an MTLFunction, or as an to create a pipeline state, the embedded install names are used to automatically load the MTLDynamicLibrary instances.
- This property can be null if no libraries should be automatically loaded, either because the MTLLibrary has no external dependencies, or because you will use insertLibraries to specify the libraries to use at pipeline creation time.
-*/
-@property (readwrite, nullable, copy, nonatomic) NSArray<id<MTLDynamicLibrary>> *libraries API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-/*!
- @property preserveInvariance
- @abstract If YES,  set the compiler to compile shaders to preserve invariance.  The default is false.
- */
-@property (readwrite, nonatomic) BOOL preserveInvariance API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
 @end
 
 /*!
@@ -322,63 +261,11 @@
 - (void) newFunctionWithName:(NSString *)name constantValues:(MTLFunctionConstantValues *)constantValues
 			completionHandler:(void (^)(id<MTLFunction> __nullable function, NSError* __nullable error))completionHandler API_AVAILABLE(macos(10.12), ios(10.0));
 
-
-/*!
- @method newFunctionWithDescriptor:completionHandler:
- @abstract Create a new MTLFunction object asynchronously.
- */
-- (void)newFunctionWithDescriptor:(nonnull MTLFunctionDescriptor *)descriptor
-                completionHandler:(void (^)(id<MTLFunction> __nullable function, NSError* __nullable error))completionHandler API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @method newFunctionWithDescriptor:error:
- @abstract Create  a new MTLFunction object synchronously.
- */
-- (nullable id <MTLFunction>)newFunctionWithDescriptor:(nonnull MTLFunctionDescriptor *)descriptor
-                                                 error:(__autoreleasing NSError **)error API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-
-/*!
- @method newIntersectionFunctionWithDescriptor:completionHandler:
- @abstract Create a new MTLFunction object asynchronously.
- */
-- (void)newIntersectionFunctionWithDescriptor:(nonnull MTLIntersectionFunctionDescriptor *)descriptor
-                            completionHandler:(void (^)(id<MTLFunction> __nullable function, NSError* __nullable error))completionHandler
-    API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @method newIntersectionFunctionWithDescriptor:error:
- @abstract Create  a new MTLFunction object synchronously.
- */
-- (nullable id <MTLFunction>)newIntersectionFunctionWithDescriptor:(nonnull MTLIntersectionFunctionDescriptor *)descriptor
-                                                             error:(__autoreleasing NSError **)error
-    API_AVAILABLE(macos(11.0), ios(14.0));
-
-
-
 /*!
  @property functionNames
  @abstract The array contains NSString objects, with the name of each function in library.
  */
 @property (readonly) NSArray <NSString *> *functionNames;
 
-/*!
- @property type
- @abstract The library type provided when this MTLLibrary was created.
- Libraries with MTLLibraryTypeExecutable can be used to obtain MTLFunction from.
- Libraries with MTLLibraryTypeDynamic can be used to resolve external references in other MTLLibrary from.
- @see MTLCompileOptions
- */
-@property (readonly) MTLLibraryType type API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @property installName
- @abstract The installName provided when this MTLLibrary was created.
- @discussion Always nil if the type of the library is not MTLLibraryTypeDynamic.
- @see MTLCompileOptions
- */
-@property (readonly, nullable) NSString* installName API_AVAILABLE(macos(11.0), ios(14.0));
-
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLinkedFunctions.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,45 +0,0 @@
-//
-//  MTLLinkedFunctions.h
-//  Metal
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-#import <Metal/MTLDefines.h>
-
-
-#import <Foundation/Foundation.h>
-
-
-@protocol MTLFunction;
-
-MTL_EXTERN API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLLinkedFunctions : NSObject <NSCopying>
-
-/*!
- @method linkedFunctions
- @abstract Create an autoreleased MTLLinkedFunctions object.
- */
-+ (nonnull MTLLinkedFunctions *)linkedFunctions;
-
-/*!
-* @property functions
-* @abstract The array of functions to be AIR linked.
-*/
-@property (readwrite, nonatomic, copy, nullable) NSArray<id<MTLFunction>> *functions;
-
-
-/*!
-* @property binaryFunctions
-* @abstract The array of functions compiled to binary to be linked.
-*/
-@property (readwrite, nonatomic, copy, nullable) NSArray<id<MTLFunction>> *binaryFunctions;
-
-/*!
-* @property groups
-* @abstract Groups of functions, grouped to match callsites in the shader code.
-*/
-@property (readwrite, nonatomic, copy, nullable) NSDictionary<NSString*, NSArray<id<MTLFunction>>*> *groups;
-
-@end
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPipeline.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPipeline.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPipeline.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPipeline.h	2020-08-10 13:41:24.000000000 -0400
@@ -22,7 +22,6 @@
     MTLMutabilityImmutable = 2,
 } API_AVAILABLE(macos(10.13), ios(11.0));
 
-
 MTL_EXPORT API_AVAILABLE(macos(10.13), ios(11.0))
 @interface MTLPipelineBufferDescriptor : NSObject <NSCopying>
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h	2020-08-21 12:57:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLPixelFormat.h	2020-08-10 13:41:24.000000000 -0400
@@ -18,7 +18,8 @@
     MTLPixelFormatA8Unorm      = 1,
     
     MTLPixelFormatR8Unorm                            = 10,
-    MTLPixelFormatR8Unorm_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 11,
+    MTLPixelFormatR8Unorm_sRGB API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 11,
+
     MTLPixelFormatR8Snorm      = 12,
     MTLPixelFormatR8Uint       = 13,
     MTLPixelFormatR8Sint       = 14,
@@ -32,17 +33,17 @@
     MTLPixelFormatR16Float     = 25,
 
     MTLPixelFormatRG8Unorm                            = 30,
-    MTLPixelFormatRG8Unorm_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 31,
+    MTLPixelFormatRG8Unorm_sRGB API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 31,
     MTLPixelFormatRG8Snorm                            = 32,
     MTLPixelFormatRG8Uint                             = 33,
     MTLPixelFormatRG8Sint                             = 34,
 
     /* Packed 16 bit formats */
     
-    MTLPixelFormatB5G6R5Unorm API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 40,
-    MTLPixelFormatA1BGR5Unorm API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 41,
-    MTLPixelFormatABGR4Unorm  API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 42,
-    MTLPixelFormatBGR5A1Unorm API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 43,
+    MTLPixelFormatB5G6R5Unorm API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 40,
+    MTLPixelFormatA1BGR5Unorm API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 41,
+    MTLPixelFormatABGR4Unorm  API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 42,
+    MTLPixelFormatBGR5A1Unorm API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 43,
 
     /* Normal 32 bit formats */
 
@@ -75,8 +76,8 @@
 
     MTLPixelFormatBGR10A2Unorm  API_AVAILABLE(macos(10.13), ios(11.0)) = 94,
 
-    MTLPixelFormatBGR10_XR      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 554,
-    MTLPixelFormatBGR10_XR_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 555,
+    MTLPixelFormatBGR10_XR      API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 554,
+    MTLPixelFormatBGR10_XR_sRGB API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 555,
 
     /* Normal 64 bit formats */
 
@@ -90,8 +91,8 @@
     MTLPixelFormatRGBA16Sint   = 114,
     MTLPixelFormatRGBA16Float  = 115,
 
-    MTLPixelFormatBGRA10_XR      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 552,
-    MTLPixelFormatBGRA10_XR_sRGB API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 553,
+    MTLPixelFormatBGRA10_XR      API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 552,
+    MTLPixelFormatBGRA10_XR_sRGB API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 553,
 
     /* Normal 128 bit formats */
 
@@ -122,75 +123,60 @@
     MTLPixelFormatBC7_RGBAUnorm_sRGB    API_AVAILABLE(macos(10.11), macCatalyst(13.0)) API_UNAVAILABLE(ios) = 153,
 
     /* PVRTC */
-    MTLPixelFormatPVRTC_RGB_2BPP        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 160,
-    MTLPixelFormatPVRTC_RGB_2BPP_sRGB   API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 161,
-    MTLPixelFormatPVRTC_RGB_4BPP        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 162,
-    MTLPixelFormatPVRTC_RGB_4BPP_sRGB   API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 163,
-    MTLPixelFormatPVRTC_RGBA_2BPP       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 164,
-    MTLPixelFormatPVRTC_RGBA_2BPP_sRGB  API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 165,
-    MTLPixelFormatPVRTC_RGBA_4BPP       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 166,
-    MTLPixelFormatPVRTC_RGBA_4BPP_sRGB  API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 167,
+    MTLPixelFormatPVRTC_RGB_2BPP        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 160,
+    MTLPixelFormatPVRTC_RGB_2BPP_sRGB   API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 161,
+    MTLPixelFormatPVRTC_RGB_4BPP        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 162,
+    MTLPixelFormatPVRTC_RGB_4BPP_sRGB   API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 163,
+    MTLPixelFormatPVRTC_RGBA_2BPP       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 164,
+    MTLPixelFormatPVRTC_RGBA_2BPP_sRGB  API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 165,
+    MTLPixelFormatPVRTC_RGBA_4BPP       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 166,
+    MTLPixelFormatPVRTC_RGBA_4BPP_sRGB  API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 167,
 
     /* ETC2 */
-    MTLPixelFormatEAC_R11Unorm          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 170,
-    MTLPixelFormatEAC_R11Snorm          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 172,
-    MTLPixelFormatEAC_RG11Unorm         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 174,
-    MTLPixelFormatEAC_RG11Snorm         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 176,
-    MTLPixelFormatEAC_RGBA8             API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 178,
-    MTLPixelFormatEAC_RGBA8_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 179,
-
-    MTLPixelFormatETC2_RGB8             API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 180,
-    MTLPixelFormatETC2_RGB8_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 181,
-    MTLPixelFormatETC2_RGB8A1           API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 182,
-    MTLPixelFormatETC2_RGB8A1_sRGB      API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 183,
+    MTLPixelFormatEAC_R11Unorm          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 170,
+    MTLPixelFormatEAC_R11Snorm          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 172,
+    MTLPixelFormatEAC_RG11Unorm         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 174,
+    MTLPixelFormatEAC_RG11Snorm         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 176,
+    MTLPixelFormatEAC_RGBA8             API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 178,
+    MTLPixelFormatEAC_RGBA8_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 179,
+
+    MTLPixelFormatETC2_RGB8             API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 180,
+    MTLPixelFormatETC2_RGB8_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 181,
+    MTLPixelFormatETC2_RGB8A1           API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 182,
+    MTLPixelFormatETC2_RGB8A1_sRGB      API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 183,
 
     /* ASTC */
-    MTLPixelFormatASTC_4x4_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 186,
-    MTLPixelFormatASTC_5x4_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 187,
-    MTLPixelFormatASTC_5x5_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 188,
-    MTLPixelFormatASTC_6x5_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 189,
-    MTLPixelFormatASTC_6x6_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 190,
-    MTLPixelFormatASTC_8x5_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 192,
-    MTLPixelFormatASTC_8x6_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 193,
-    MTLPixelFormatASTC_8x8_sRGB         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 194,
-    MTLPixelFormatASTC_10x5_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 195,
-    MTLPixelFormatASTC_10x6_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 196,
-    MTLPixelFormatASTC_10x8_sRGB        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 197,
-    MTLPixelFormatASTC_10x10_sRGB       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 198,
-    MTLPixelFormatASTC_12x10_sRGB       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 199,
-    MTLPixelFormatASTC_12x12_sRGB       API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 200,
-
-    MTLPixelFormatASTC_4x4_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 204,
-    MTLPixelFormatASTC_5x4_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 205,
-    MTLPixelFormatASTC_5x5_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 206,
-    MTLPixelFormatASTC_6x5_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 207,
-    MTLPixelFormatASTC_6x6_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 208,
-    MTLPixelFormatASTC_8x5_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 210,
-    MTLPixelFormatASTC_8x6_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 211,
-    MTLPixelFormatASTC_8x8_LDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 212,
-    MTLPixelFormatASTC_10x5_LDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 213,
-    MTLPixelFormatASTC_10x6_LDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 214,
-    MTLPixelFormatASTC_10x8_LDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 215,
-    MTLPixelFormatASTC_10x10_LDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 216,
-    MTLPixelFormatASTC_12x10_LDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 217,
-    MTLPixelFormatASTC_12x12_LDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(8.0)) = 218,
-    
-    
-    // ASTC HDR (High Dynamic Range) Formats
-    MTLPixelFormatASTC_4x4_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 222,
-    MTLPixelFormatASTC_5x4_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 223,
-    MTLPixelFormatASTC_5x5_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 224,
-    MTLPixelFormatASTC_6x5_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 225,
-    MTLPixelFormatASTC_6x6_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 226,
-    MTLPixelFormatASTC_8x5_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 228,
-    MTLPixelFormatASTC_8x6_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 229,
-    MTLPixelFormatASTC_8x8_HDR          API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 230,
-    MTLPixelFormatASTC_10x5_HDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 231,
-    MTLPixelFormatASTC_10x6_HDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 232,
-    MTLPixelFormatASTC_10x8_HDR         API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 233,
-    MTLPixelFormatASTC_10x10_HDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 234,
-    MTLPixelFormatASTC_12x10_HDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 235,
-    MTLPixelFormatASTC_12x12_HDR        API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0)) = 236,
+    MTLPixelFormatASTC_4x4_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 186,
+    MTLPixelFormatASTC_5x4_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 187,
+    MTLPixelFormatASTC_5x5_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 188,
+    MTLPixelFormatASTC_6x5_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 189,
+    MTLPixelFormatASTC_6x6_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 190,
+    MTLPixelFormatASTC_8x5_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 192,
+    MTLPixelFormatASTC_8x6_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 193,
+    MTLPixelFormatASTC_8x8_sRGB         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 194,
+    MTLPixelFormatASTC_10x5_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 195,
+    MTLPixelFormatASTC_10x6_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 196,
+    MTLPixelFormatASTC_10x8_sRGB        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 197,
+    MTLPixelFormatASTC_10x10_sRGB       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 198,
+    MTLPixelFormatASTC_12x10_sRGB       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 199,
+    MTLPixelFormatASTC_12x12_sRGB       API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 200,
+
+    MTLPixelFormatASTC_4x4_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 204,
+    MTLPixelFormatASTC_5x4_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 205,
+    MTLPixelFormatASTC_5x5_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 206,
+    MTLPixelFormatASTC_6x5_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 207,
+    MTLPixelFormatASTC_6x6_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 208,
+    MTLPixelFormatASTC_8x5_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 210,
+    MTLPixelFormatASTC_8x6_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 211,
+    MTLPixelFormatASTC_8x8_LDR          API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 212,
+    MTLPixelFormatASTC_10x5_LDR         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 213,
+    MTLPixelFormatASTC_10x6_LDR         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 214,
+    MTLPixelFormatASTC_10x8_LDR         API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 215,
+    MTLPixelFormatASTC_10x10_LDR        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 216,
+    MTLPixelFormatASTC_12x10_LDR        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 217,
+    MTLPixelFormatASTC_12x12_LDR        API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) = 218,
+    
+    
     /*!
      @constant MTLPixelFormatGBGR422
      @abstract A pixel format where the red and green channels are subsampled horizontally.  Two pixels are stored in 32 bits, with shared red and blue values, and unique green values.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2020-08-21 13:01:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderCommandEncoder.h	2020-08-10 13:41:23.000000000 -0400
@@ -525,94 +525,6 @@
 
 -(void)drawIndexedPatches:(NSUInteger)numberOfPatchControlPoints patchIndexBuffer:(nullable id <MTLBuffer>)patchIndexBuffer patchIndexBufferOffset:(NSUInteger)patchIndexBufferOffset controlPointIndexBuffer:(id <MTLBuffer>)controlPointIndexBuffer controlPointIndexBufferOffset:(NSUInteger)controlPointIndexBufferOffset indirectBuffer:(id <MTLBuffer>)indirectBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(macos(10.12), ios(12.0)) API_UNAVAILABLE(tvos);
 
-/*!
- @property tileWidth:
- @abstract The width of the tile for this render pass.
- */
-@property (readonly) NSUInteger tileWidth API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-
-/*!
- @property tileHeight:
- @abstract The height of the tile for this render pass.
- */
-@property (readonly) NSUInteger tileHeight API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/* Tile Resources */
-
-/*!
- @method setTileBytes:length:atIndex:
- @brief Set the data (by copy) for a given tile buffer binding point.  This will remove any existing MTLBuffer from the binding point.
- */
-- (void)setTileBytes:(const void *)bytes length:(NSUInteger)length atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method setTileBuffer:offset:atIndex:
- @brief Set a global buffer for all tile shaders at the given bind point index.
- */
-- (void)setTileBuffer:(nullable id <MTLBuffer>)buffer offset:(NSUInteger)offset atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method setTileBufferOffset:atIndex:
- @brief Set the offset within the current global buffer for all tile shaders at the given bind point index.
- */
-- (void)setTileBufferOffset:(NSUInteger)offset atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method setTileBuffers:offsets:withRange:
- @brief Set an array of global buffers for all tile shaders with the given bind point range.
- */
-- (void)setTileBuffers:(const id <MTLBuffer> __nullable [__nonnull])buffers offsets:(const NSUInteger [__nonnull])offsets withRange:(NSRange)range API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method setTileTexture:atIndex:
- @brief Set a global texture for all tile shaders at the given bind point index.
- */
-- (void)setTileTexture:(nullable id <MTLTexture>)texture atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method setTileTextures:withRange:
- @brief Set an array of global textures for all tile shaders with the given bind point range.
- */
-- (void)setTileTextures:(const id <MTLTexture> __nullable [__nonnull])textures withRange:(NSRange)range API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method setTileSamplerState:atIndex:
- @brief Set a global sampler for all tile shaders at the given bind point index.
- */
-- (void)setTileSamplerState:(nullable id <MTLSamplerState>)sampler atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method setTileSamplerStates:withRange:
- @brief Set an array of global samplers for all fragment shaders with the given bind point range.
- */
-- (void)setTileSamplerStates:(const id <MTLSamplerState> __nullable [__nonnull])samplers withRange:(NSRange)range API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method setTileSamplerState:lodMinClamp:lodMaxClamp:atIndex:
- @brief Set a global sampler for all tile shaders at the given bind point index.
- */
-- (void)setTileSamplerState:(nullable id <MTLSamplerState>)sampler lodMinClamp:(float)lodMinClamp lodMaxClamp:(float)lodMaxClamp atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-
-/*!
- @method setTileSamplerStates:lodMinClamps:lodMaxClamps:withRange:
- @brief Set an array of global samplers for all tile shaders with the given bind point range.
- */
-- (void)setTileSamplerStates:(const id <MTLSamplerState> __nullable [__nonnull])samplers lodMinClamps:(const float [__nonnull])lodMinClamps lodMaxClamps:(const float [__nonnull])lodMaxClamps withRange:(NSRange)range API_AVAILABLE(ios(11.0), macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method dispatchThreadsPerTile:
- @brief dispatch threads to perform a mid-render compute operation.
- */
-- (void)dispatchThreadsPerTile:(MTLSize)threadsPerTile API_AVAILABLE(macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method setThreadgroupMemoryLength:offset:atIndex:
- @brief Set the size of the threadgroup memory argument at the given bind point index and offset.
- */
-- (void)setThreadgroupMemoryLength:(NSUInteger)length offset:(NSUInteger)offset atIndex:(NSUInteger)index API_AVAILABLE(macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(tvos);
-
 
 /*!
  * @method useResource:usage:
@@ -697,7 +609,7 @@
  * @param indirectBufferOffset The byte offset within indirectBuffer where the execution range parameter is located. Must be a multiple of 4 bytes.
  * @discussion The same indirect command buffer may be executed any number of times within the same encoder.
  */
-- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandbuffer indirectBuffer:(id<MTLBuffer>)indirectRangeBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(macos(10.14), macCatalyst(13.0), ios(13.0));
+- (void)executeCommandsInBuffer:(id<MTLIndirectCommandBuffer>)indirectCommandbuffer indirectBuffer:(id<MTLBuffer>)indirectRangeBuffer indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(macos(10.14), macCatalyst(13.0)) API_UNAVAILABLE(ios);
 
 
 /*!
@@ -733,6 +645,6 @@
  */
 -(void)sampleCountersInBuffer:(id<MTLCounterSampleBuffer>)sampleBuffer
                 atSampleIndex:(NSUInteger)sampleIndex
-                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.15), ios(14.0));
+                  withBarrier:(BOOL)barrier API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2020-08-21 13:01:43.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2020-08-10 13:41:24.000000000 -0400
@@ -220,65 +220,6 @@
 
 @end
 
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLRenderPassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
-/*!
-@property sampleBuffer
-@abstract The sample buffer to store samples for the render-pass defined samples.
-If sampleBuffer is non-nil, the sample indices will be used to store samples into
-the sample buffer.  If no sample buffer is provided, no samples will be taken.
-If any of the sample indices are specified as MTLCounterDontSample, no sample
-will be taken for that action.
-*/
-@property (nullable, nonatomic, retain) id<MTLCounterSampleBuffer> sampleBuffer API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
- @property startOfVertexSampleIndex
- @abstract The sample index to use to store the sample taken at the start of
- vertex processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
- */
-@property (nonatomic) NSUInteger startOfVertexSampleIndex API_AVAILABLE(macos(11.0), ios(14.0));
-/*!
- @property endOfVertexSampleIndex
- @abstract The sample index to use to store the sample taken at the end of
- vertex processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
- */
-@property (nonatomic) NSUInteger endOfVertexSampleIndex API_AVAILABLE(macos(11.0), ios(14.0));
-/*!
- @property startOfFragmentSampleIndex
- @abstract The sample index to use to store the sample taken at the start of
- fragment processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
- */
-@property (nonatomic) NSUInteger startOfFragmentSampleIndex API_AVAILABLE(macos(11.0), ios(14.0));
-/*!
- @property endOfFragmentSampleIndex
- @abstract The sample index to use to store the sample taken at the end of
- fragment processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a render pass will fail.
- */
-@property (nonatomic) NSUInteger endOfFragmentSampleIndex API_AVAILABLE(macos(11.0), ios(14.0));
-@end
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLRenderPassSampleBufferAttachmentDescriptorArray : NSObject
-/* Individual attachment state access */
-- (MTLRenderPassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
-
-/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
-- (void)setObject:(nullable MTLRenderPassSampleBufferAttachmentDescriptor *)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
-
-@end
 
 /*!
  @class MTLRenderPassDescriptor
@@ -312,31 +253,7 @@
 @property (nonatomic) NSUInteger renderTargetArrayLength API_AVAILABLE(macos(10.11), ios(12.0)) API_UNAVAILABLE(tvos);
 
 
-/*!
- @property imageblockSampleLength:
- @abstract The per sample size in bytes of the largest explicit imageblock layout in the renderPass.
- */
-@property (nonatomic) NSUInteger imageblockSampleLength API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 
-/*!
- @property threadgroupMemoryLength:
- @abstract The per tile size in bytes of the persistent threadgroup memory allocation.
- */
-@property (nonatomic) NSUInteger threadgroupMemoryLength API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @property tileWidth:
- @abstract The width in pixels of the tile.
- @discssion Defaults to 0. Zero means Metal chooses a width that fits within the local memory.
- */
-@property (nonatomic) NSUInteger tileWidth API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @property tileHeight:
- @abstract The height in pixels of the tile.
- @discssion Defaults to 0. Zero means Metal chooses a height that fits within the local memory.
- */
-@property (nonatomic) NSUInteger tileHeight API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 
 /*!
  @property defaultRasterSampleCount:
@@ -383,11 +300,6 @@
  */
 @property (nullable, nonatomic, strong) id<MTLRasterizationRateMap> rasterizationRateMap API_AVAILABLE(macos(10.15.4), ios(13.0), macCatalyst(13.4));
 
-/*!
- @property sampleBufferAttachments
- @abstract An array of sample buffers and associated sample indices.
- */
-@property (readonly) MTLRenderPassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments API_AVAILABLE(macos(11.0), ios(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2020-08-21 12:57:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2020-08-10 13:41:23.000000000 -0400
@@ -130,7 +130,6 @@
 
 @property (nullable, readonly) NSArray <MTLArgument *> *vertexArguments;
 @property (nullable, readonly) NSArray <MTLArgument *> *fragmentArguments;
-@property (nullable, readonly) NSArray <MTLArgument *> *tileArguments API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 @end
 
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
@@ -174,14 +173,6 @@
 @property (readwrite, nonatomic) BOOL supportIndirectCommandBuffers API_AVAILABLE(macos(10.14), ios(12.0));
 
 /*!
- @property binaryArchives
- @abstract The set of MTLBinaryArchive to search for compiled code when creating the pipeline state.
- @discussion Accelerate pipeline state creation by providing archives of compiled code such that no compilation needs to happen on the fast path.
- @see MTLBinaryArchive
- */
-@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*!
  @method reset
  @abstract Restore all pipeline descriptor properties to their default values.
  */
@@ -201,33 +192,10 @@
 @property (nullable, readonly) NSString *label;
 @property (readonly) id <MTLDevice> device;
 
-/*!
- @property maxTotalThreadsPerThreadgroup
- @abstract The maximum total number of threads that can be in a single threadgroup.
- */
-@property (readonly) NSUInteger maxTotalThreadsPerThreadgroup API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 
-/*!
- @property threadgroupSizeMatchesTileSize
- @abstract Returns true when the pipeline state requires a threadgroup size equal to the tile size
- */
-@property (readonly) BOOL threadgroupSizeMatchesTileSize API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
 
 
 
-/*!
- @property imageblockSampleLength
- @brief Returns imageblock memory length used by a single sample when rendered using this pipeline.
- */
-@property (readonly) NSUInteger imageblockSampleLength API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-/*!
- @method imageblockMemoryLengthForDimensions:sampleCount:
- @brief Returns imageblock memory length for given image block dimensions. Dimensions must be valid tile dimensions.
- */
-- (NSUInteger)imageblockMemoryLengthForDimensions:(MTLSize)imageblockDimensions API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos);
-
-
 @property (readonly) BOOL supportIndirectCommandBuffers API_AVAILABLE(macos(10.14), ios(12.0));
 
 @end
@@ -244,74 +212,5 @@
 @end
 
 
-MTL_EXPORT API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)
-@interface MTLTileRenderPipelineColorAttachmentDescriptor : NSObject <NSCopying>
-
-/*! Pixel format.  Defaults to MTLPixelFormatInvalid */
-@property (nonatomic) MTLPixelFormat pixelFormat;
-
-@end
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)
-@interface MTLTileRenderPipelineColorAttachmentDescriptorArray : NSObject
-
-/* Individual tile attachment state access */
-- (MTLTileRenderPipelineColorAttachmentDescriptor*)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
-
-/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
-- (void)setObject:(MTLTileRenderPipelineColorAttachmentDescriptor*)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
-
-@end
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0)) API_UNAVAILABLE(tvos)
-@interface MTLTileRenderPipelineDescriptor : NSObject <NSCopying>
-
-/*!
- @property label:
- @abstract The descriptor label.
- */
-@property (copy, nonatomic, nullable) NSString *label;
-
-/*!
- @property tileFunction:
- @abstract  The kernel or fragment function that serves as the tile shader for this pipeline.
- @discussion Both kernel-based and fragment-based tile pipelines dispatches will barrier against previous
- draws and other dispatches. Kernel-based pipelines will wait until all prior access to the tile completes.
- Fragment-based pipelines will only wait until all prior access to the fragment's location completes.
- */
-@property (readwrite, nonatomic, strong) id <MTLFunction> tileFunction;
-
-/* Rasterization and visibility state */
-@property (readwrite, nonatomic) NSUInteger rasterSampleCount;
-@property (readonly) MTLTileRenderPipelineColorAttachmentDescriptorArray *colorAttachments;
-
-/*!
- @property threadgroupSizeMatchesTileSize:
- @abstract Whether all threadgroups associated with this pipeline will cover tiles entirely.
- @discussion Metal can optimize code generation for this case.
- */
-@property (readwrite, nonatomic) BOOL threadgroupSizeMatchesTileSize;
-
-@property (readonly) MTLPipelineBufferDescriptorArray *tileBuffers API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(11.0));
-
-/*!
- @property maxTotalThreadsPerThreadgroup
- @abstract Optional property. Set the maxTotalThreadsPerThreadgroup. If it is not set, returns zero.
- */
-@property (readwrite, nonatomic) NSUInteger maxTotalThreadsPerThreadgroup API_AVAILABLE(macos(10.15), ios(12.0));
-
-/*!
- @property binaryArchives
- @abstract The set of MTLBinaryArchive to search for compiled code when creating the pipeline state.
- @discussion Accelerate pipeline state creation by providing archives of compiled code such that no compilation needs to happen on the fast path.
- @see MTLBinaryArchive
- */
-@property (readwrite, nullable, nonatomic, copy) NSArray<id<MTLBinaryArchive>> *binaryArchives API_AVAILABLE(macos(11.0), ios(14.0));
-
-- (void)reset;
-
-@end
-
-
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2020-08-21 13:01:43.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2020-08-10 13:41:24.000000000 -0400
@@ -82,7 +82,7 @@
     MTLStorageModeShared  = 0,
     MTLStorageModeManaged API_AVAILABLE(macos(10.11), macCatalyst(13.0)) API_UNAVAILABLE(ios) = 1,
     MTLStorageModePrivate = 2,
-    MTLStorageModeMemoryless API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = 3,
+    MTLStorageModeMemoryless API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = 3,
 } API_AVAILABLE(macos(10.11), ios(9.0));
 
 /*!
@@ -171,10 +171,10 @@
     MTLResourceCPUCacheModeDefaultCache  = MTLCPUCacheModeDefaultCache  << MTLResourceCPUCacheModeShift,
     MTLResourceCPUCacheModeWriteCombined = MTLCPUCacheModeWriteCombined << MTLResourceCPUCacheModeShift,
 
-    MTLResourceStorageModeShared API_AVAILABLE(macos(10.11), ios(9.0)) = MTLStorageModeShared << MTLResourceStorageModeShift,
-    MTLResourceStorageModeManaged API_AVAILABLE(macos(10.11), macCatalyst(13.0)) API_UNAVAILABLE(ios) = MTLStorageModeManaged << MTLResourceStorageModeShift,
-    MTLResourceStorageModePrivate API_AVAILABLE(macos(10.11), ios(9.0)) = MTLStorageModePrivate << MTLResourceStorageModeShift,
-    MTLResourceStorageModeMemoryless API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(10.0)) = MTLStorageModeMemoryless << MTLResourceStorageModeShift,
+    MTLResourceStorageModeShared     API_AVAILABLE(macos(10.11), ios(9.0))  = MTLStorageModeShared     << MTLResourceStorageModeShift,
+    MTLResourceStorageModeManaged    API_AVAILABLE(macos(10.11), macCatalyst(13.0)) API_UNAVAILABLE(ios)   = MTLStorageModeManaged    << MTLResourceStorageModeShift,
+    MTLResourceStorageModePrivate    API_AVAILABLE(macos(10.11), ios(9.0))  = MTLStorageModePrivate    << MTLResourceStorageModeShift,
+    MTLResourceStorageModeMemoryless API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) = MTLStorageModeMemoryless << MTLResourceStorageModeShift,    
     
     MTLResourceHazardTrackingModeDefault API_AVAILABLE(macos(10.13), ios(10.0)) = MTLHazardTrackingModeDefault << MTLResourceHazardTrackingModeShift,
     MTLResourceHazardTrackingModeUntracked API_AVAILABLE(macos(10.13), ios(10.0)) = MTLHazardTrackingModeUntracked << MTLResourceHazardTrackingModeShift,
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,116 +0,0 @@
-//
-//  MTLResourceStateCommandEncoder.h
-//  Metal
-//
-//  Created by kpiddington on 9/7/18.
-//  Copyright © 2018 Apple, Inc. All rights reserved.
-
-
-#import <Foundation/Foundation.h>
-#import <Metal/MTLDefines.h>
-#import <Metal/MTLTypes.h>
-#import <Metal/MTLCommandEncoder.h>
-#import <Metal/MTLTexture.h>
-#import <Metal/MTLFence.h>
-#import <Metal/MTLResourceStatePass.h>
-
-NS_ASSUME_NONNULL_BEGIN
-/*!
- @header MTLResourceStateCommandEncoder
- @discussion Header file for MTLResourceStateCommandEncoder
- */
-
-
-/*!
- @enum MTLSparseTextureMappingMode
- @abstract Type of mapping operation for sparse texture
- */
-typedef NS_ENUM(NSUInteger, MTLSparseTextureMappingMode)
-{
-    MTLSparseTextureMappingModeMap   = 0,
-    MTLSparseTextureMappingModeUnmap = 1,
-} API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-/*!
- @enum MTLMapIndirectArguments
- @abstract Structure describing indirect mapping region. This structure is used to populate a buffer for the method  'MTLResourceStateCommandEncoder updateTextureMapping:indirectBuffer:indirectBufferOffset:'
- @discussion The correct data format for the buffer used in 'MTLResourceStateCommandEncoder updateTextureMapping:indirectBuffer:indirectBufferOffset: is the following:
- 
- struct MTLMapIndirectBufferFormat{
-     uint32_t numMappings;
-     MTLMapIndirectArguments mappings[numMappings];
- }
- */
-typedef struct {
-    uint32_t regionOriginX;
-    uint32_t regionOriginY;
-    uint32_t regionOriginZ;
-    uint32_t regionSizeWidth;
-    uint32_t regionSizeHeight;
-    uint32_t regionSizeDepth;
-    uint32_t mipMapLevel;
-    uint32_t sliceId;
-} MTLMapIndirectArguments;
-
-API_AVAILABLE(macos(10.15), ios(13.0))
-@protocol MTLResourceStateCommandEncoder <MTLCommandEncoder>
-
-
-@optional
-/*!
- @method updateTextureMappings:regions:mipLevels:slices:numRegions:mode:
- @abstract Updates multiple regions within a sparse texture.
- */
--(void) updateTextureMappings:(id<MTLTexture>) texture
-                         mode:(const MTLSparseTextureMappingMode)mode
-                      regions:(const MTLRegion[_Nonnull])regions
-                    mipLevels:(const NSUInteger[_Nonnull])mipLevels
-                       slices:(const NSUInteger[_Nonnull])slices
-                   numRegions:(NSUInteger)numRegions API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-/*!
- @method updateTextureMapping:region:mipLevel:slice:mode:
- @abstract Updates mapping for given sparse texture
- */
--(void) updateTextureMapping:(id<MTLTexture>) texture
-                        mode:(const MTLSparseTextureMappingMode)mode
-                      region:(const MTLRegion)region
-                    mipLevel:(const NSUInteger)mipLevel
-                       slice:(const NSUInteger)slice API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-/*!
- @method updateTextureMapping:indirectBuffer:indirectBufferOffset:
- @abstract Updates mapping for given sparse texture. Updates are driven via a MTLBuffer with the structure format defined by MTLMapIndirectBufferFormat.
- 
-  struct MTLMapIndirectBufferFormat{
-      uint32_t numMappings;
-      MTLMapIndirectArguments mappings[numMappings]; 
-  }
- */
--(void) updateTextureMapping:(id<MTLTexture>) texture
-                        mode:(const MTLSparseTextureMappingMode)mode
-              indirectBuffer:(id<MTLBuffer>)indirectBuffer
-        indirectBufferOffset:(NSUInteger)indirectBufferOffset API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-/*!
- @method updateFence:
- @abstract Update the fence to capture all GPU work so far enqueued by this encoder.
- @discussion The fence is updated at kernel submission to maintain global order and prevent deadlock.
- Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
- */
-- (void)updateFence:(id <MTLFence>)fence API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-/*!
- @method waitForFence:
- @abstract Prevent further GPU work until the fence is reached.
- @discussion The fence is evaluated at kernel submision to maintain global order and prevent deadlock.
- Drivers may delay fence updates until the end of the encoder. Drivers may also wait on fences at the beginning of an encoder. It is therefore illegal to wait on a fence after it has been updated in the same encoder.
- */
-- (void)waitForFence:(id <MTLFence>)fence API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-
-@required
-
-@end
-NS_ASSUME_NONNULL_END
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStatePass.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,87 +0,0 @@
-//
-//  MTLResourceStatePass.h
-//  Metal
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <Metal/MTLDefines.h>
-
-
-#import <Metal/MTLTypes.h>
-
-NS_ASSUME_NONNULL_BEGIN
-@protocol MTLDevice;
-
-@protocol MTLCounterSampleBuffer;
-#define MTLCounterDontSample ((NSUInteger)-1)
-#define MTLMaxResourceStatePassSampleBuffers 4
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLResourceStatePassSampleBufferAttachmentDescriptor : NSObject<NSCopying>
-/*!
-@property sampleBuffer
-@abstract The sample buffer to store samples for the resourceState-pass defined samples.
-If sampleBuffer is non-nil, the sample indices will be used to store samples into
-the sample buffer.  If no sample buffer is provided, no samples will be taken.
-If any of the sample indices are specified as MTLCounterDontSample, no sample
-will be taken for that action.
-*/
-@property (nullable, nonatomic, retain) id<MTLCounterSampleBuffer> sampleBuffer;
-
-/*!
- @property startOfEncoderSampleIndex
- @abstract The sample index to use to store the sample taken at the start of
- command encoder processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a resourceState pass will fail.
- */
-@property (nonatomic) NSUInteger startOfEncoderSampleIndex;
-
-/*!
- @property endOfEncoderSampleIndex
- @abstract The sample index to use to store the sample taken at the end of
- Command encoder processing.  Setting the value to MTLCounterDontSample will cause
- this sample to be omitted.
- @discussion On devices where MTLCounterSamplingPointAtStageBoundary is unsupported,
- this sample index is invalid and must be set to MTLCounterDontSample or creation of a resourceState pass will fail.
- */
-@property (nonatomic) NSUInteger endOfEncoderSampleIndex;
-
-@end
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLResourceStatePassSampleBufferAttachmentDescriptorArray : NSObject
-/* Individual attachment state access */
-- (MTLResourceStatePassSampleBufferAttachmentDescriptor *)objectAtIndexedSubscript:(NSUInteger)attachmentIndex;
-
-/* This always uses 'copy' semantics.  It is safe to set the attachment state at any legal index to nil, which resets that attachment descriptor state to default vaules. */
-- (void)setObject:(nullable MTLResourceStatePassSampleBufferAttachmentDescriptor *)attachment atIndexedSubscript:(NSUInteger)attachmentIndex;
-
-@end
-
-/*!
- @class MTLResourceStatePassDescriptor
- @abstract MTLResourceStatePassDescriptor represents a collection of attachments to be used to create a concrete resourceState command encoder
- */
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLResourceStatePassDescriptor : NSObject <NSCopying>
-
-/*!
- @method resourceStatePassDescriptor
- @abstract Create an autoreleased default frame buffer descriptor
- */
-+ (MTLResourceStatePassDescriptor *)resourceStatePassDescriptor;
-
-
-/*!
- @property sampleBufferAttachments
- @abstract An array of sample buffers and associated sample indices.
- */
-@property (readonly) MTLResourceStatePassSampleBufferAttachmentDescriptorArray * sampleBufferAttachments API_AVAILABLE(macos(11.0), ios(14.0));
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLSampler.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLSampler.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLSampler.h	2020-08-21 13:07:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLSampler.h	2020-08-10 13:41:24.000000000 -0400
@@ -174,7 +174,7 @@
  @abstract If YES, an average level of detail will be used when sampling from a texture. If NO, no averaging is performed.
  @discussion lodAverage defaults to NO. This option is a performance hint. An implementation is free to ignore this property.
  */
-@property (nonatomic) BOOL lodAverage API_AVAILABLE(ios(9.0), macos(11.0), macCatalyst(14.0));
+@property (nonatomic) BOOL lodAverage API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  @property compareFunction
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2020-08-10 13:41:23.000000000 -0400
@@ -371,22 +371,6 @@
  */
 @property (readonly, getter = isFramebufferOnly) BOOL framebufferOnly;
 
-@optional
-/*!
- @property firstMipmapInTail
- @abstract For sparse textures this property returns index of first mipmap that is packed in tail.
- Mapping this mipmap level will map all subsequent mipmap levels.
- */
-@property (readonly) NSUInteger firstMipmapInTail API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-/*!
- @property tailSizeInBytes
- @abstract Amount of memory in bytes required to map sparse texture tail.
- */
-@property (readonly) NSUInteger tailSizeInBytes API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-
-@property (readonly) BOOL isSparse API_AVAILABLE(macos(11.0), macCatalyst(14.0), ios(13.0));
-@required
 
 /*!
  @property allowGPUOptimizedContents
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,39 +0,0 @@
-//
-//  MTLVisibleFunctionTable.h
-//  Framework
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-#import <Metal/MTLDefines.h>
-
-
-#import <Metal/MTLResource.h>
-#import <Metal/MTLFunctionHandle.h>
-
-MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLVisibleFunctionTableDescriptor : NSObject
-
-/*!
- @method visibleFunctionTableDescriptor
- @abstract Create an autoreleased visible function table descriptor
- */
-+ (nonnull MTLVisibleFunctionTableDescriptor *)visibleFunctionTableDescriptor;
-
-/*!
-* @property functionCount
-* @abstract The number of functions in the table.
-*/
-@property (nonatomic) NSUInteger functionCount;
-
-@end
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@protocol MTLVisibleFunctionTable <MTLResource>
-
-- (void)setFunction:(nullable id <MTLFunctionHandle>)function atIndex:(NSUInteger)index;
-
-- (void)setFunctions:(const id <MTLFunctionHandle> __nullable [__nonnull])functions withRange:(NSRange)range;
-
-@end
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-08-13 09:33:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-07-01 13:28:37.000000000 -0400
@@ -7,10 +7,6 @@
   NSErrorDomain: MTLLibraryErrorDomain
 - Name: MTLCounterSampleBufferError
   NSErrorDomain: MTLCounterErrorDomain
-- Name: MTLDynamicLibraryError
-  NSErrorDomain: MTLDynamicLibraryDomain
-- Name: MTLBinaryArchiveError
-  NSErrorDomain: MTLBinaryArchiveDomain
 Globals:
 - Name: MTLDeviceWasAddedNotification
   SwiftName: wasAdded
@@ -222,34 +218,6 @@
   SwiftName: astc_12x10_ldr
 - Name: MTLPixelFormatASTC_12x12_LDR
   SwiftName: astc_12x12_ldr
-- Name: MTLPixelFormatASTC_4x4_HDR          
-  SwiftName: astc_4x4_hdr
-- Name: MTLPixelFormatASTC_5x4_HDR          
-  SwiftName: astc_5x4_hdr
-- Name: MTLPixelFormatASTC_5x5_HDR          
-  SwiftName: astc_5x5_hdr
-- Name: MTLPixelFormatASTC_6x5_HDR          
-  SwiftName: astc_6x5_hdr
-- Name: MTLPixelFormatASTC_6x6_HDR          
-  SwiftName: astc_6x6_hdr
-- Name: MTLPixelFormatASTC_8x5_HDR          
-  SwiftName: astc_8x5_hdr
-- Name: MTLPixelFormatASTC_8x6_HDR          
-  SwiftName: astc_8x6_hdr
-- Name: MTLPixelFormatASTC_8x8_HDR          
-  SwiftName: astc_8x8_hdr
-- Name: MTLPixelFormatASTC_10x5_HDR         
-  SwiftName: astc_10x5_hdr
-- Name: MTLPixelFormatASTC_10x6_HDR         
-  SwiftName: astc_10x6_hdr
-- Name: MTLPixelFormatASTC_10x8_HDR         
-  SwiftName: astc_10x8_hdr
-- Name: MTLPixelFormatASTC_10x10_HDR        
-  SwiftName: astc_10x10_hdr
-- Name: MTLPixelFormatASTC_12x10_HDR        
-  SwiftName: astc_12x10_hdr
-- Name: MTLPixelFormatASTC_12x12_HDR        
-  SwiftName: astc_12x12_hdr
 - Name: MTLTessellationControlPointIndexTypeUInt16
   SwiftName: uint16
 - Name: MTLTessellationControlPointIndexTypeUInt32
@@ -365,11 +333,6 @@
   - Selector: 'startCaptureWithScope:'
     SwiftName: startCapture(scope:)
     MethodKind: Instance
-- Name: MTLDynamicLibrary
-  Methods:
-  - Selector: 'serializeToURL:error:'
-    SwiftName: serialize(url:)
-    MethodKind: Instance
 - Name: MTLFunctionConstantValues
   Methods:
   - Selector: 'setConstantValue:type:atIndex:'
@@ -430,7 +393,6 @@
   - Selector: 'setObject:atIndexedSubscript:'
     MethodKind: Instance
     SwiftPrivate: true
-
 Protocols:
 - Name: MTLBlitCommandEncoder
   Methods:
@@ -504,38 +466,18 @@
   - Selector: 'computeCommandEncoder'
     SwiftName: makeComputeCommandEncoder()
     MethodKind: Instance
-  - Selector: 'computeCommandEncoderWithDescriptor:'
-    SwiftName: makeComputeCommandEncoder(descriptor:)
-    MethodKind: Instance
-  - Selector: 'blitCommandEncoderWithDescriptor:'
-    SwiftName: makeBlitCommandEncoder(descriptor:)
-    MethodKind: Instance
   - Selector: 'computeCommandEncoderWithDispatchType:'
     SwiftName: makeComputeCommandEncoder(dispatchType:)
     MethodKind: Instance
-  - Selector: 'resourceStateCommandEncoder'
-    SwiftName: makeResourceStateCommandEncoder()
-    MethodKind: Instance
-  - Selector: 'resourceStateCommandEncoderWithDescriptor'
-    SwiftName: makeResourceStateCommandEncoder(descriptor:)
-    MethodKind: Instance
   - Selector: 'parallelRenderCommandEncoderWithDescriptor:'
     SwiftName: makeParallelRenderCommandEncoder(descriptor:)
     MethodKind: Instance
-  - Selector: 'accelerationStructureCommandEncoder'
-    SwiftName: makeAccelerationStructureCommandEncoder()
-    MethodKind: Instance
   - Selector: 'encodeWaitForEvent:value:'
     SwiftName: encodeWaitForEvent(_:value:)
     MethodKind: Instance
   - Selector: 'encodeSignalEvent:value:'
     SwiftName: encodeSignalEvent(_:value:)
     MethodKind: Instance
-  Properties:
-  - Name: logs
-    SwiftName: __logs
-- Name: MTLLogContainer
-  SwiftName: __MTLLogContainer
 - Name: MTLCommandQueue
   Methods:
   - Selector: 'commandBuffer'
@@ -544,9 +486,6 @@
   - Selector: 'commandBufferWithUnretainedReferences'
     SwiftName: makeCommandBufferWithUnretainedReferences()
     MethodKind: Instance
-  - Selector: 'commandBufferWithDescriptor:'
-    SwiftName: makeCommandBuffer(descriptor:)
-    MethodKind: Instance
 - Name: MTLComputeCommandEncoder
   Methods:
   - Selector: 'setBytes:length:atIndex:'
@@ -616,41 +555,6 @@
   - Selector: 'sampleCountersInBuffer:atSampleIndex:withBarrier:'
     MethodKind: Instance
     SwiftName: sampleCounters(sampleBuffer:sampleIndex:barrier:)
-  - Selector: 'setVisibleFunctionTable:atBufferIndex:'
-    SwiftName: setVisibleFunctionTable(_:bufferIndex:)
-    MethodKind: Instance
-  - Selector: 'setVisibleFunctionTables:withBufferRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'setIntersectionFunctionTable:atBufferIndex:'
-    SwiftName: setIntersectionFunctionTable(_:bufferIndex:)
-    MethodKind: Instance
-  - Selector: 'setIntersectionFunctionTables:withBufferRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'setAccelerationStructure:atBufferIndex:'
-    SwiftName: setAccelerationStructure(_:bufferIndex:)
-    MethodKind: Instance
-  - Selector: 'executeCommandsInBuffer:withRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:'
-    MethodKind: Instance
-    SwiftPrivate: true
-- Name: MTLComputePipelineState
-  Methods:
-  - Selector: 'functionHandleWithFunction:'
-    SwiftName: functionHandle(function:)
-    MethodKind: Instance
-  - Selector: 'newComputePipelineStateWithAdditionalBinaryFunctions:error:'
-    SwiftName: makeComputePipelineStateWithAdditionalBinaryFunctions(functions:)
-    MethodKind: Instance
-  - Selector: 'newVisibleFunctionTableWithDescriptor:'
-    SwiftName: makeVisibleFunctionTable(descriptor:)
-    MethodKind: Instance
-  - Selector: 'newIntersectionFunctionTableWithDescriptor:'
-    SwiftName: makeIntersectionFunctionTable(descriptor:)
-    MethodKind: Instance
 - Name: MTLDevice
   Methods:
   - Selector: 'getDefaultSamplePositions:count:'
@@ -689,12 +593,6 @@
   - Selector: 'newRenderPipelineStateWithDescriptor:options:reflection:error:'
     SwiftName: makeRenderPipelineState(descriptor:options:reflection:)
     MethodKind: Instance
-  - Selector: 'newRenderPipelineStateWithTileDescriptor:options:reflection:error:'
-    SwiftName: makeRenderPipelineState(tileDescriptor:options:reflection:)
-    MethodKind: Instance
-  - Selector: 'newRenderPipelineStateWithTileDescriptor:options:completionHandler:'
-    SwiftName: makeRenderPipelineState(tileDescriptor:options:completionHandler:)
-    MethodKind: Instance
   - Selector: 'newComputePipelineStateWithFunction:completionHandler:'
     SwiftName: makeComputePipelineState(function:completionHandler:)
     MethodKind: Instance
@@ -788,24 +686,6 @@
   - Selector: 'sampleTimestamps:gpuTimestamp:'
     MethodKind: Instance
     SwiftPrivate: true
-  - Selector: 'newDynamicLibrary:error:'
-    SwiftName: makeDynamicLibrary(library:)
-    MethodKind: Instance
-  - Selector: 'newDynamicLibraryWithURL:error:'
-    SwiftName: makeDynamicLibrary(url:)
-    MethodKind: Instance
-  - Selector: 'newBinaryArchiveWithDescriptor:error:'
-    SwiftName: makeBinaryArchive(descriptor:)
-    MethodKind: Instance
-  - Selector: 'accelerationStructureSizesWithDescriptor:'
-    SwiftName: accelerationStructureSizes(descriptor:)
-    MethodKind: Instance
-  - Selector: 'newAccelerationStructureWithSize:'
-    SwiftName: makeAccelerationStructure(size:)
-    MethodKind: Instance
-  - Selector: 'newAccelerationStructureWithDescriptor:'
-    SwiftName: makeAccelerationStructure(descriptor:)
-    MethodKind: Instance
 - Name: MTLDrawable
   Methods:
   - Selector: 'presentAtTime:'
@@ -877,30 +757,6 @@
   - Selector: 'setIndirectCommandBuffers:withRange:'
     MethodKind: Instance
     SwiftPrivate: true
-  - Selector: 'setComputePipelineState:atIndex:'
-    SwiftName: setComputePipelineState(_:index:)
-    MethodKind: Instance
-  - Selector: 'setComputePipelineStates:withRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-
-  - Selector: 'setAccelerationStructure:atIndex:'
-    SwiftName: setAccelerationStructure(_:index:)
-    MethodKind: Instance
-  - Selector: 'setVisibleFunctionTable:atIndex:'
-    SwiftName: setVisibleFunctionTable(_:index:)
-    MethodKind: Instance
-  - Selector: 'setVisibleFunctionTables:withRange:'
-    SwiftName: __setVisibleFunctionTables(_:withBufferRange:)
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'setIntersectionFunctionTable:atIndex:'
-    SwiftName: setIntersectionFunctionTable(_:index:)
-    MethodKind: Instance
-  - Selector: 'setIntersectionFunctionTables:withRange:'
-    SwiftName: __setIntersectionFunctionTables(_:withBufferRange:)
-    MethodKind: Instance
-    SwiftPrivate: true
 - Name: MTLLibrary
   Methods:
   - Selector: 'newFunctionWithName:'
@@ -912,18 +768,6 @@
   - Selector: 'newFunctionWithName:constantValues:error:'
     SwiftName: makeFunction(name:constantValues:)
     MethodKind: Instance
-  - Selector: 'newFunctionWithDescriptor:error:'
-    SwiftName: makeFunction(descriptor:)
-    MethodKind: Instance
-  - Selector: 'newFunctionWithDescriptor:completionHandler:'
-    SwiftName: makeFunction(descriptor:completionHandler:)
-    MethodKind: Instance
-  - Selector: 'newIntersectionFunctionWithDescriptor:error:'
-    SwiftName: makeIntersectionFunction(descriptor:)
-    MethodKind: Instance
-  - Selector: 'newIntersectionFunctionWithDescriptor:completionHandler:'
-    SwiftName: makeIntersectionFunction(descriptor:completionHandler:)
-    MethodKind: Instance
 - Name: MTLFunction
   Methods:
   - Selector: 'newArgumentEncoderWithBufferIndex:'
@@ -1035,39 +879,6 @@
   - Selector: 'setColorStoreActionOptions:atIndex:'
     SwiftName: setColorStoreActionOptions(_:index:)
     MethodKind: Instance
-  - Selector: 'setTileBytes:length:atIndex:'
-    SwiftName: setTileBytes(_:length:index:)
-    MethodKind: Instance
-  - Selector: 'setTileBuffer:offset:atIndex:'
-    SwiftName: setTileBuffer(_:offset:index:)
-    MethodKind: Instance
-  - Selector: 'setTileBufferOffset:atIndex:'
-    SwiftName: setTileBufferOffset(_:index:)
-    MethodKind: Instance
-  - Selector: 'setTileTexture:atIndex:'
-    SwiftName: setTileTexture(_:index:)
-    MethodKind: Instance
-  - Selector: 'setTileSamplerState:atIndex:'
-    SwiftName: setTileSamplerState(_:index:)
-    MethodKind: Instance
-  - Selector: 'setTileSamplerState:lodMinClamp:lodMaxClamp:atIndex:'
-    SwiftName: setTileSamplerState(_:lodMinClamp:lodMaxClamp:index:)
-    MethodKind: Instance
-  - Selector: 'setThreadgroupMemoryLength:offset:atIndex:'
-    SwiftName: setThreadgroupMemoryLength(_:offset:index:)
-    MethodKind: Instance
-  - Selector: 'setTileBuffers:offsets:withRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'setTileTextures:withRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'setTileSamplerStates:withRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'setTileSamplerStates:lodMinClamps:lodMaxClamps:withRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
   - Selector: 'setBlendColorRed:green:blue:alpha:'
     SwiftName: setBlendColor(red:green:blue:alpha:)
     MethodKind: Instance
@@ -1183,9 +994,6 @@
   - Selector: 'resetWithRange:'
     MethodKind: Instance
     SwiftPrivate: true
-  - Selector: 'indirectComputeCommandAtIndex:'
-    SwiftName: indirectComputeCommandAt(_:)
-    MethodKind: Instance
 - Name: MTLIndirectRenderCommand
   Methods:
   - Selector: 'setVertexBuffer:offset:atIndex:'
@@ -1194,106 +1002,11 @@
   - Selector: 'setFragmentBuffer:offset:atIndex:'
     SwiftName: setFragmentBuffer(_:offset:at:)
     MethodKind: Instance
-- Name: MTLIndirectComputeCommand
-  Methods:
-  - Selector: 'setKernelBuffer:offset:atIndex:'
-    SwiftName: setKernelBuffer(_:offset:at:)
-    MethodKind: Instance
-  - Selector: 'setThreadgroupMemoryLength:atIndex:'
-    SwiftName: setThreadgroupMemoryLength(_:index:)
-    MethodKind: Instance
-  - Selector: 'setStageInRegion:'
-    SwiftName: setStageInRegion(_:)
-    MethodKind: Instance
 - Name: MTLCounterSampleBuffer
   Methods:
   - Selector: 'resolveCounterRange:'
     MethodKind: Instance
     SwiftPrivate: true
-- Name: MTLVisibleFunctionTable
-  Methods:
-  - Selector: 'setFunction:atIndex:'
-    SwiftName: setFunction(_:index:)
-    MethodKind: Instance
-  - Selector: 'setFunctions:withRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-- Name: MTLIntersectionFunctionTable
-  Methods:
-  - Selector: 'setFunction:atIndex:'
-    SwiftName: setFunction(_:index:)
-    MethodKind: Instance
-  - Selector: 'setFunctions:withRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'setBuffer:offset:atIndex:'
-    SwiftName: setBuffer(_:offset:index:)
-    MethodKind: Instance
-  - Selector: 'setBuffers:offsets:withRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'setVisibleFunctionTable:atBufferIndex:'
-    SwiftName: setVisibleFunctionTable(_:bufferIndex:)
-    MethodKind: Instance
-  - Selector: 'setVisibleFunctionTables:withBufferRange:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'setOpaqueTriangleIntersectionFunctionWithSignature:atIndex:'
-    SwiftName: setOpaqueTriangleIntersectionFunction(signature:index:)
-    MethodKind: Instance
-  - Selector: 'setOpaqueTriangleIntersectionFunctionWithSignature:withRange:'
-    SwiftName: setOpaqueTriangleIntersectionFunction(signature:range:)
-    MethodKind: Instance
-- Name: MTLAccelerationStructureCommandEncoder
-  Methods:
-  - Selector: 'buildAccelerationStructure:descriptor:scratchBuffer:scratchBufferOffset:'
-    SwiftName: build(accelerationStructure:descriptor:scratchBuffer:scratchBufferOffset:)
-    MethodKind: Instance
-  - Selector: 'refitAccelerationStructure:descriptor:destination:scratchBuffer:scratchBufferOffset:'
-    SwiftName: refit(sourceAccelerationStructure:descriptor:destinationAccelerationStructure:scratchBuffer:scratchBufferOffset:)
-    MethodKind: Instance
-  - Selector: 'copyAccelerationStructure:toAccelerationStructure:'
-    SwiftName: copy(sourceAccelerationStructure:destinationAccelerationStructure:)
-    MethodKind: Instance
-  - Selector: 'writeCompactedAccelerationStructureSize:toBuffer:offset:'
-    SwiftName: writeCompactedSize(accelerationStructure:buffer:offset:)
-    MethodKind: Instance
-  - Selector: 'copyAndCompactAccelerationStructure:toAccelerationStructure:'
-    SwiftName: copyAndCompact(sourceAccelerationStructure:destinationAccelerationStructure:)
-    MethodKind: Instance
-  - Selector: 'updateFence:'
-    SwiftName: updateFence(_:)
-    MethodKind: Instance
-  - Selector: 'waitForFence:'
-    SwiftName: waitForFence(_:)
-    MethodKind: Instance
-  - Selector: 'useResource:usage:'
-    SwiftName: useResource(_:usage:)
-    MethodKind: Instance
-  - Selector: 'useResources:count:usage:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'useHeap:'
-    SwiftName: useHeap(_:)
-    MethodKind: Instance
-  - Selector: 'useHeaps:count:'
-    MethodKind: Instance
-    SwiftPrivate: true
-  - Selector: 'sampleCountersInBuffer:atSampleIndex:withBarrier:'
-    MethodKind: Instance
-    SwiftName: sampleCounters(sampleBuffer:sampleIndex:barrier:)
-- Name: MTLBinaryArchive
-  Methods:
-  - Selector: 'addComputePipelineFunctionsWithDescriptor:error:'
-    SwiftName: addComputePipelineFunctions(descriptor:)
-    MethodKind: Instance
-  - Selector: 'addRenderPipelineFunctionsWithDescriptor:error:'
-    SwiftName: addRenderPipelineFunctions(descriptor:)
-    MethodKind: Instance
-  - Selector: 'addTileRenderPipelineFunctionsWithDescriptor:error:'
-    SwiftName: addTileRenderPipelineFunctions(descriptor:)
-    MethodKind: Instance
-
 SwiftVersions:
 - Version: 3
   Functions:
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h	2020-08-13 09:33:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.h	2020-07-01 13:31:32.000000000 -0400
@@ -17,9 +17,6 @@
 #import <Metal/MTLDepthStencil.h>
 #import <Metal/MTLDrawable.h>
 #import <Metal/MTLRenderPass.h>
-#import <Metal/MTLComputePass.h>
-#import <Metal/MTLBlitPass.h>
-#import <Metal/MTLResourceStatePass.h>
 #import <Metal/MTLComputePipeline.h>
 #import <Metal/MTLLibrary.h>
 #import <Metal/MTLPixelFormat.h>
@@ -37,14 +34,4 @@
 #import <Metal/MTLIndirectCommandEncoder.h>
 #import <Metal/MTLFence.h>
 #import <Metal/MTLEvent.h>
-#import <Metal/MTLFunctionLog.h>
-#import <Metal/MTLResourceStateCommandEncoder.h>
-#import <Metal/MTLAccelerationStructureCommandEncoder.h>
 #import <Metal/MTLRasterizationRate.h>
-#import <Metal/MTLDynamicLibrary.h>
-#import <Metal/MTLFunctionDescriptor.h>
-#import <Metal/MTLLinkedFunctions.h>
-#import <Metal/MTLFunctionHandle.h>
-#import <Metal/MTLVisibleFunctionTable.h>
-#import <Metal/MTLBinaryArchive.h>
-#import <Metal/MTLIntersectionFunctionTable.h>
\ No newline at end of file

```