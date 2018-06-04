#MPSRayIntersector.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h	2018-05-30 21:11:03.000000000 -0700
@@ -0,0 +1,459 @@
+/*!
+ *  @header MPSAccelerationStructure.h
+ *  @framework MPSRayIntersector
+ *  @description  MPSRayIntersector acceleration structure interface.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSAccelerationStructure_h
+#define MPSAccelerationStructure_h
+
+#import <MPSCore/MPSCoreTypes.h>
+#import <MPSCore/MPSKernel.h>
+
+#import <MPSRayIntersector/MPSRayIntersectorTypes.h>
+
+@class MPSAccelerationStructure;
+@class MPSAccelerationStructureGroup;
+
+/**
+ * @brief A block of code invoked when an operation on an MPSAccelerationStructure is completed
+ */
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+typedef void (^MPSAccelerationStructureCompletionHandler)(MPSAccelerationStructure * _Nullable);
+
+/**
+ * @brief Options describing how an acceleration structure will be used
+ */
+typedef NS_OPTIONS(NSUInteger, MPSAccelerationStructureUsage) {
+    /**
+     * @brief No usage options specified
+     */
+    MPSAccelerationStructureUsageNone = 0,
+
+    /**
+     * @brief Enable support for refitting the acceleration structure after it has been built.
+     * This option may reduce raytracing performance so do not use it unless the acceleration
+     * structure will be refit.
+     */
+    MPSAccelerationStructureUsageRefit = 1,
+
+    /**
+     * @brief Option indicating that the acceleration structure will be rebuilt frequently. In this
+     * case, the acceleration structure may choose a higher performance but lower quality
+     * acceleration structure construction algorithm. This option may reduce raytracing performance
+     * performance so do not use it unless reduced acceleration structure build time is
+     * worth reduced raytracing performance. This option may be useful if, for example, the user
+     * is interactively editing a live view of the scene.
+     */
+    MPSAccelerationStructureUsageFrequentRebuild = 2,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/**
+ * @brief Possible values of the acceleration structure status property
+ */
+typedef NS_ENUM(NSUInteger, MPSAccelerationStructureStatus) {
+    /**
+     * @brief The acceleration structure has not been built yet
+     */
+    MPSAccelerationStructureStatusUnbuilt = 0,
+
+    /**
+     * @brief The acceleration structure has finished building
+     */
+    MPSAccelerationStructureStatusBuilt = 1
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/**
+ * @brief A data structure built over geometry used to acceleration ray tracing
+ *
+ * @discussion Do not use this base class directly. Use one of the derived classes instead.
+ * The general pattern for creating an acceleration structure is as follows. First, create the
+ * acceleration structure:
+ *
+ *     @code
+ *     MPSTriangleAccelerationStructure *accelerationStructure = nil;
+ *     accelerationStructure = [[MPSTriangleAccelerationStructure alloc] initWithDevice:device];
+ *     @endcode
+ *
+ * Then, assign values to the acceleration structure's properties:
+ *
+ *     @code
+ *     accelerationStructure.vertexBuffer = vertexBuffer;
+ *     accelerationStructure.triangleCount = triangleCount;
+ *     @endcode
+ *
+ * Finally, the acceleration structure must be built:
+ *
+ *     @code
+ *     [accelerationStructure rebuild];
+ *     @endcode
+ *
+ * The acceleration structure can then be used to encode ray intersection tests with an
+ * MPSRayIntersector:
+ *
+ *     @code
+ *     [raytracer encodeIntersectionToCommandBuffer:commandBuffer
+ *                                 intersectionType:MPSIntersectionTypeNearest
+ *                                        rayBuffer:rayBuffer
+ *                                  rayBufferOffset:0
+ *                               intersectionBuffer:intersectionBuffer
+ *                         intersectionBufferOffset:0
+ *                                         rayCount:rayCount
+ *                            accelerationStructure:accelerationStructure];
+ *     @endcode
+ *
+ * Asynchronous Acceleration Structure Builds: Rebuilding an acceleration structure is an expensive
+ * operation. Note that there is also a method to rebuild the acceleration structure asynchronously
+ * to avoid blocking the main thread.
+ *
+ *     @code
+ *     [accelerationStructure rebuildWithCompletionHandler:^(MPSAccelerationStructure *accel) {
+ *         // Kick off ray intersection work
+ *     }];
+ *     @endcode
+ *
+ * Streaming Geometry Updates: It is generally safe to change buffer properties such as the vertex
+ * buffer after intersection tests have been encoded into a command buffer, but the contents of
+ * those buffers cannot be safely changed by the CPU until the command buffer has finished
+ * executing on the GPU. It is also not safe to rebuild the acceleration structure until the
+ * command buffer has completed.
+ *
+ * If the CPU needs to stream geometry updates to the GPU, ensure the vertex and other buffers are
+ * double or triple buffered.
+ *
+ *     @code
+ *     #define MAX_ASYNC_OPERATIONS 3
+ *
+ *     // Initialization:
+ *
+ *     // Create a semaphore with the maximum number of asynchronous operations in flight
+ *     dispatch_semaphore_t asyncOperationSemaphore = dispatch_semaphore_create(MAX_ASYNC_OPERATIONS);
+ *
+ *     // Create an acceleration structure for each vertex buffer range
+ *     NSMutableArray *accelerationStructures = [NSMutableArray array];
+ *
+ *     NSUInteger vertexBufferLength = sizeof(float3) * vertexCount * MAX_ASYNC_OPERATIONS;
+ *     id <MTLBuffer> vertexBuffer = [device newBufferWithLength:vertexBufferLength
+ *                                                       options:MTLResourceStorageModeManaged];
+ *
+ *     for (NSUInteger i = 0; i < MAX_ASYNC_OPERATIONS; i++) {
+ *         MPSTriangleAccelerationStructure *accel = nil;
+ *         accel = [[MPSTriangleAccelerationStructure alloc] initWithDevice:device];
+ *
+ *         // Configure acceleration structure
+ *         accel.vertexBuffer = vertexBuffer;
+ *         accel.vertexBufferOffset = i * sizeof(float3) * vertexCount;
+ *
+ *         [accelerationStructures addObject:accel];
+ *     }
+ *
+ *     NSUInteger asyncOperationIndex = 0;
+ *
+ *     // Encode intersection testing:
+ *
+ *     // Wait until there is a free acceleration structure
+ *     dispatch_semaphore_wait(asyncOperationSemaphore, DISPATCH_TIME_FOREVER);
+ *
+ *     MPSTriangleAccelerationStructure *accel = accelerationStructures[asyncOperationIndex];
+ *     asyncOperationIndex = (asyncOperationIndex + 1) % MAX_ASYNC_OPERATIONS;
+ *
+ *     float3 *vertices = (float3 *)((uint8_t *)vertexBuffer.contents + accel.vertexBufferOffset);
+ *     // Update vertices
+ *     [vertexBuffer didModifyRange:NSMakeRange(accel.vertexBufferOffset, sizeof(float3) * vertexCount)];
+ *
+ *     // Rebuild the acceleration structure
+ *     [accel rebuild];
+ *
+ *     // Encode actual intersection work
+ *     [raytracer encodeIntersectionToCommandBuffer:commandBuffer
+ *                                 intersectionType:MPSIntersectionTypeNearest
+ *                                        rayBuffer:rayBuffer
+ *                                  rayBufferOffset:rayBufferOffset
+ *                               intersectionBuffer:intersectionBuffer
+ *                         intersectionBufferOffset:intersectionBufferOffset
+ *                                         rayCount:rayCount
+ *                            accelerationStructure:accel];
+ *
+ *     // Register a completion handler to run when the GPU finishes executing
+ *     [commandBuffer addCompletedHandler:^(id <MTLCommandBuffer> commandBuffer) {
+ *         Intersection *intersections = (Intersection *)((uint8_t *)intersectionBuffer.contents +
+ *             intersectionBufferOffset);
+ *
+ *         // Process intersections
+ *
+ *         // Signal that the acceleration structure is now available for reuse
+ *         dispatch_semaphore_signal(asyncOperationSemaphore);
+ *     }];
+ *
+ *     // Commit the command buffer to allow the GPU to start executing
+ *     [commandBuffer commit];
+ *     @endcode
+ *
+ * Refitting acceleration structures: If geometry has only moved slightly and not added or removed
+ * from the scene, it can be much faster to refit the existing topology of an acceleration
+ * structure to the new geometry than to rebuild the acceleration structure from scratch. Refitting
+ * can also be pipelined with other GPU work such as intersection testing. If the geometry is
+ * transformed entirely on the GPU, it is not necessary to use double or triple buffering. For
+ * example:
+ *
+ *     @code
+ *     id <MTLCommandBuffer> commandBuffer = [commandQueue commandBuffer];
+ *
+ *     id <MTLComputeCommandEncoder> encoder = [commandBuffer computeCommandEncoder];
+ *
+ *     [encoder setBuffer:untransformedVertexBuffer offset:0 atIndex:0];
+ *
+ *     [encoder setBuffer:accelerationStructure.vertexBuffer
+ *                 offset:accelerationStructure.vertexBufferOffset
+ *                atIndex:1];
+ *
+ *     [encoder setBuffer:transformationMatrices offset:0 atIndex:2];
+ *
+ *     [encoder setComputePipelineState:transformVerticesPipeline];
+ *
+ *     [encoder dispatchThreads:MTLSizeMake(accelerationStructure.triangleCount * 3, 1, 1)
+ *        threadsPerThreadgroup:MTLSizeMake(64, 1, 1)];
+ *
+ *     [encoder endEncoding];
+ *
+ *     [accelerationStructure encodeRefitToCommandBuffer:commandBuffer];
+ *
+ *     [commandBuffer commit];
+ *     @endcode
+ * 
+ * Serializing Acceleration Structures: Instead of rebuilding acceleration structures from scratch
+ * they can be built offline, serialized, and reloaded at runtime using the NSSecureCoding
+ * protocol:
+ *
+ *     @code
+ *     // Build time:
+ *     NSError *error = nil;
+ *     NSData *data = [NSKeyedArchiver archivedDataWithRootObject:accel
+ *                                          requiringSecureCoding:YES
+ *                                                          error:&error];
+ *        
+ *     if (!data)
+ *         NSLog(@"Error archiving MPSAccelerationStructure: %@",
+ *             error.localizedDescription);
+ *
+ *     // Runtime:
+ *     MPSTriangleAccelerationStructure *accel;
+ *     accel = [NSKeyedUnarchiver unarchivedObjectOfClass:[MPSTriangleAccelerationStructure class]
+ *                                               fromData:data
+ *                                                  error:&error];
+ *
+ *     if (!accel)
+ *         NSLog(@"Error unarchiving MPSAccelerationStructure: %@",
+ *             error.localizedDescription);
+ *     @endcode
+ *
+ * Copying Acceleration Structures: Acceleration structures can be copied using the NSCopying
+ * protocol, even to a different Metal device. This can be used for multi-GPU raytracing. Buffer
+ * properties are not copied to the new acceleration structure. These buffers must instead be
+ * copied to the new Metal device and assigned to the new acceleration structure. For example:
+ *
+ *     @code
+ *     MPSTriangleAccelerationStructure *copy = [accelerationStructure copyWithZone:nil
+ *                                                                           device:newDevice];
+ *
+ *     copy.vertexBuffer = [self copyBuffer:accelerationStructure.vertexBuffer
+ *                               withDevice:newDevice];
+ *     @endcode
+ *
+ * Performance Guidelines:
+ *
+ *     - Provide accurate acceleration structure hints: if an acceleration structure does not
+ *       require support for refitting, a higher quality construction algorithm can be used.
+ *       However, if an acceleration structure must be rebuilt frequently, a lower quality
+ *       but higher performance construction algorithm can be used.
+ *
+ *     - Consider refitting existing acceleration structures rather than rebuilding them from
+ *       scratch. This is typically much faster and can result in a reasonably high quality
+ *       tree if the geometry has not been modified dramatically. Refitting can also be pipelined
+ *       with other GPU work. If objects have been added to or removed from the scene, it is
+ *       typically necessary to rebuild the acceleration structure rather than refit it.
+ *
+ *     - Rebuild acceleration structures asynchronously when possible to avoid blocking the main
+ *       thread. Consider presenting a UI indicating that work is happening in the background while
+ *       allowing the user to consider interacting with your application.
+ *
+ *     - If you need to mix intersection testing with acceleration structure builds (e.g. if the
+ *       user is interactively editing the scene while rendering or if objects are moving
+ *       significantly) consider allocating two independent acceleration structures that refer to
+ *       two copies of the scene data. Then, asynchronously rebuild one acceleration structure
+ *       while the other one is used for rendering. Once the rebuild has completed, swap the
+ *       acceleration structures. The intermediate frames could be filled by refitting the
+ *       rendering acceleration structure until the rebuilt acceleration structure is ready.
+ *
+ *     - When running in Xcode, disable "Enable Backtrace Recording" in your scheme settings.
+ *       Enabling this setting can significantly increase acceleration structure build time.
+ *
+ * Thread Safety: MPSAccelerationStructures are generally not thread safe. Changing properties
+ * and rebuilding acceleration structures from multiple threads result in undefined behavior.
+ * However, it is safe to encode intersection tests with a single acceleration structure
+ * from multiple threads as long as each thread uses its own MPSRayIntersector.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSAccelerationStructure : MPSKernel <NSSecureCoding, NSCopying>
+
+/**
+ * @brief The group this acceleration structure was created with
+ */
+@property (nonatomic, readonly) MPSAccelerationStructureGroup * _Nonnull group;
+
+/**
+ * @brief The bounding box fully enclosing the geometry this acceleration structure was built over.
+ *
+ * @discussion The value of this property is not available until the acceleration structure
+ * has finished rebuilding or refitting
+ */
+@property (nonatomic, readonly) MPSAxisAlignedBoundingBox boundingBox;
+
+/**
+ * @brief Status indicating whether the acceleration structure has finished building
+ */
+@property (nonatomic, readonly) MPSAccelerationStructureStatus status;
+
+/**
+ * @brief Acceleration structure usage options. Changes to this property require rebuilding the
+ * acceleration structure. Defaults to MPSAccelerationStructureUsageNone.
+ */
+@property (nonatomic) MPSAccelerationStructureUsage usage;
+
+- (nonnull instancetype)init NS_UNAVAILABLE;
+
+/**
+ * @brief Initialize the acceleration structure with a Metal device
+ */
+- (nonnull instancetype)initWithDevice:(nonnull id <MTLDevice>)device NS_DESIGNATED_INITIALIZER;
+
+/**
+ * @brief Initialize the acceleration structure with an NSCoder and a Metal device. Buffer
+ * properties such as the vertex buffer, instance buffer, etc. are set to nil. Encode and decode
+ * these buffers along with the acceleration structure instead.
+ */
+- (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>)device NS_DESIGNATED_INITIALIZER;
+
+/**
+ * @brief Initialize the acceleration structure with an acceleration structure group, if the
+ * acceleration structure will be used in an instance hierarchy.
+ *
+ * @discussion The Metal device is determined from the acceleration structure group. All
+ * acceleration structures in the instance hierarchy must share the same group.
+ */
+- (nonnull instancetype)initWithGroup:(MPSAccelerationStructureGroup * _Nonnull)group
+      NS_DESIGNATED_INITIALIZER;
+
+/**
+ * @brief Initialize the acceleration structure with an NSCoder and an acceleration structure
+ * group, if the acceleration structure will be used in an instance hierarchy. All acceleration
+ * structures in the instance hierarchy must share the same group. Buffer properties such as the
+ * vertex buffer, instance buffer, etc. are set to nil. Encode and decode these buffers along with
+ * the acceleration structure instead.
+ */
+- (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder
+                                 group:(nonnull MPSAccelerationStructureGroup *)group
+                                 NS_DESIGNATED_INITIALIZER;
+
+/**
+ * @brief Rebuild the acceleration structure
+ *
+ * @discussion This method must be called before any intersection tests can be scheduled with this
+ * acceleration structure. Before calling this method, fill out the properties of the acceleration
+ * structure such as vertex buffer, instance buffer, etc. The acceleration structure should be
+ * rebuilt when its contents (e.g. vertices in a triangle acceleration structure) have been
+ * modified significantly and must be rebuilt when properties such as triangle count,
+ * vertex stride, etc. have changed. When the contents of the acceleration structure have only been
+ * modified slightly, it may be cheaper to refit the acceleration structure instead.
+ *
+ * This method blocks until the acceleration structure has been rebuilt. Until the rebuild has
+ * completed, the acceleration structure cannot be copied, encoded with NSSecureCoding, rebuilt, or
+ * refit. Before this method can be called, any pending GPU writes to the vertex buffer, index
+ * buffer, etc. must be completed (and, for managed buffers, synchronized). Any prior intersection
+ * tests must also be completed before the acceleration structure can be rebuilt.
+ */
+- (void)rebuild;
+
+/**
+ * @brief Rebuild the acceleration structure asynchronously
+ *
+ * @discussion This method must be called before any intersection tests can be scheduled with this
+ * acceleration structure. Before calling this method, fill out the properties of the acceleration
+ * structure such as vertex buffer, instance buffer, etc. The acceleration structure should be
+ * rebuilt when its contents (e.g. vertices in a triangle acceleration structure) have been
+ * modified significantly and must be rebuilt when properties such as triangle count,
+ * vertex stride, etc. have changed. When the contents of the acceleration structure have only been
+ * modified slightly, it may be cheaper to refit the acceleration structure instead.
+ *
+ * Until the rebuild has completed, the acceleration structure cannot be copied, encoded with
+ * NSSecureCoding, rebuilt, or refit. Before this method can be called, any pending GPU writes to
+ * the vertex buffer, index buffer, etc. must be completed (and, for managed buffers,
+ * synchronized). Any prior intersection tests must also be completed before the acceleration
+ * structure can be rebuilt.
+ */
+- (void)rebuildWithCompletionHandler:(nonnull MPSAccelerationStructureCompletionHandler)completionHandler;
+
+/**
+ * @brief Refit the existing acceleration structure to new data
+ *
+ * @discussion This method is used to refit the acceleration structure to new vertex data,
+ * index data, instance data, etc. while preserving the existing acceleration structure topology.
+ * This is typically much faster than a full rebuild of the acceleration structure. Refitting can
+ * also be pipelined with other GPU work such as ray intersection.
+ *
+ * Until the command buffer has completed, the acceleration structure cannot be copied,
+ * encoded with NSSecureCoding, or rebuilt. Changes to properties such as the triangle count or
+ * instance might not be reflected. These changes require that the acceleration structure be
+ * rebuilt instead. The acceleration structure must be rebuilt at least once before this method can
+ * be called.
+ */
+- (void)encodeRefitToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+    MPS_SWIFT_NAME(encodeRefit(commandBuffer:));
+
+/**
+ * @brief Create a a copy of this acceleration structure
+ *
+ * @discussion The acceleration structure may be copied to a different Metal device. Buffer
+ * properties of the acceleration structure such as the vertex buffer, instance, buffer, etc. are
+ * set to nil. Copy these buffers to new Metal device and assign them to the new acceleration
+ * structure instead. Do not copy the acceleration structure until any prior refit or rebuild
+ * operations have completed.
+ *
+ * @param zone   This parameter is ignored. Memory zones are no longer used by Objective-C.
+ * @param device New Metal device
+ */
+- (nonnull instancetype)copyWithZone:(nullable NSZone *)zone
+                              device:(nullable id <MTLDevice>)device;
+
+/**
+ * @brief Create a a copy of this acceleration structure
+ *
+ * @discussion The acceleration structure may be copied with a different acceleration structure
+ * group. Buffer properties of the acceleration structure such as the vertex buffer, instance
+ * buffer, etc. are set to nil. Copy these buffers with the new Metal device and assign them to
+ * the new acceleration structure instead. Do not copy the acceleration structure until any prior
+ * refit or rebuild operations have completed.
+ *
+ * @param zone  This parameter is ignored. Memory zones are no longer used by Objective-C.
+ * @param group New acceleration structure group
+ */
+- (nonnull instancetype)copyWithZone:(nullable NSZone *)zone
+                               group:(nonnull MPSAccelerationStructureGroup *)group;
+
+/**
+ * @brief Encode the acceleration structure with an NSCoder
+ *
+ * @discussion Buffer properties such as the vertex buffer, index buffer, etc. are not be encoded.
+ * Encode and decode these buffers along with the acceleration structure instead. Do not encode
+ * the acceleration structure until any prior refit or rebuild operations have completed.
+ *
+ * @param coder An archiver object
+ */
+- (void)encodeWithCoder:(NSCoder * __nonnull)coder;
+
+@end
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h	2018-05-30 21:11:03.000000000 -0700
@@ -0,0 +1,39 @@
+/*!
+ *  @header MPSAccelerationStructureGroup.h
+ *  @framework MPSRayIntersector
+ *  @description  MPSRayIntersector acceleration structure group interface.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSAccelerationStructureGroup_h
+#define MPSAccelerationStructureGroup_h
+
+#import <MPSCore/MPSKernel.h>
+
+/**
+ * @brief A group of acceleration structures which may be used together in an instance acceleration
+ * structure.
+ *
+ * @discussion All acceleration structures in an instance acceleration structures must be created
+ * with the same group, although they do not all need to be used in the same instance acceleration
+ * structure. The acceleration structures in a group share internal GPU memory allocations, so
+ * the total number and size of acceleration structures that can be created with the same group is
+ * limited by the Metal device's buffer size limits. Therefore, do not group acceleration
+ * structures unless they are likely to be used in the same instance acceleration structure.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSAccelerationStructureGroup : NSObject
+
+/**
+ * @brief The Metal device this acceleration structure group was created with
+ */
+@property (nonatomic, readonly) id <MTLDevice> _Nonnull device;
+
+- (nonnull instancetype)init NS_UNAVAILABLE;
+
+- (nonnull instancetype)initWithDevice:(id <MTLDevice> _Nonnull)device;
+
+@end
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	2018-05-31 01:40:37.000000000 -0700
@@ -0,0 +1,205 @@
+/*!
+ *  @header MPSInstanceAccelerationStructure.h
+ *  @framework MPSRayIntersector
+ *  @description  MPSRayIntersector instance acceleration structure interface.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSInstanceAccelerationStructure_h
+#define MPSInstanceAccelerationStructure_h
+
+#import <MPSRayIntersector/MPSAccelerationStructure.h>
+
+@class MPSAccelerationStructureGroup;
+@class MPSTriangleAccelerationStructure;
+
+/**
+ * @brief Instance transformation type options
+ */
+typedef NS_ENUM(NSUInteger, MPSTransformType) {
+    /**
+     * @brief Instance transformations are represented by a 4x4 column major matrix of 32 bit
+     * floats
+     */
+    MPSTransformTypeFloat4x4 = 0,
+
+    /**
+     * @brief All instances have the identity transformation (no transformation). This can be used
+     * to compose multiple triangle acceleration structures in an instance acceleration structure
+     * without the cost of transforming instances. For example, geometry can be divided into
+     * static and dynamic triangle acceleration structures which can be rebuilt and refit
+     * independently.
+     */
+    MPSTransformTypeIdentity = 1
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/**
+ * @brief An acceleration structure built over instances of other acceleration structures
+ *
+ * @discussion Instancing can be used to reduce memory usage in scenes that contain many copies
+ * of the same object(s) or to combine multiple acceleration structures such as a static and
+ * dynamic acceleration structure into a two-level instance hierarchy.
+ *
+ * The typical pattern for creating an instance acceleration structure is as follows. First,
+ * create individual bottom-level acceleration structures. Then assign these acceleration
+ * structures to the accelerationStructures property of an instance acceleration structure.
+ *
+ * All of the acceleration structures in the instance hierarchy must share the same
+ * MPSAccelerationStructureGroup. Furthermore, all of the bottom-level acceleration structures
+ * must share the same vertex buffer, index buffer, etc. although they may have different offsets
+ * within those buffers.
+ *
+ *     @code
+ *     MPSAccelerationStructureGroup *group = nil;
+ *     group = [[MPSAccelerationStructureGroup alloc] initWithDevice:device];
+ *
+ *     MPSInstanceAccelerationStructure *instanceAccel = nil;
+ *     instanceAccel = [[MPSInstanceAccelerationStructure alloc] initWithGroup:group];
+ *
+ *     NSMutableArray *accelerationStructures = [NSMutableArray array];
+ *     instanceAccel.accelerationStructures = accelerationStructures;
+ *
+ *     instanceAccel.instanceCount = instanceCount;
+ *
+ *     for (ObjectType *objectType in objectTypes) {
+ *         MPSTriangleAccelerationStructure *triAccel = nil;
+ *         triAccel = [[MPSTriangleAccelerationStructure alloc] initWithGroup:group];
+ *
+ *         triAccel.vertexBuffer = objectType.vertexBuffer;
+ *         triAccel.vertexBufferOffset = objectType.vertexBufferOffset;
+ *         triAccel.triangleCount = objectType.triangleCount;
+ *
+ *         [triAccel rebuild];
+ *
+ *         [accelerationStructures addObject:triAccel];
+ *     }
+ *     @endcode
+ *
+ * Next, create a buffer containing the acceleration structure index for each instance, and
+ * another acceleration structure containing the transformation matrix for each instance:
+ *
+ *     @code
+ *     NSUInteger accelerationStructureIndexBufferLength = sizeof(uint32_t) * instanceCount;
+ *    
+ *     id <MTLBuffer> accelerationStructureIndexBuffer =
+ *         [device newBufferWithLength:accelerationStructureIndexBufferLength
+ *                             options:MTLResourceStorageModeManaged];
+ *    
+ *     memcpy(accelerationStructureIndexBuffer.contents, instances,
+ *         accelerationStructureIndexBufferLength);
+ *     [accelerationStructureIndexBuffer
+ *         didModifyRange:NSMakeRange(0, accelerationStructureIndexBufferLength)];
+ *    
+ *     instanceAccel.accelerationStructureIndexBuffer = accelerationStructureIndexBuffer;
+ *
+ *     // Similar for transformation matrix buffer
+ *     @endcode
+ *
+ * Finally, rebuild the instance acceleration structure:
+ *
+ *     @code
+ *     [instanceAccel rebuild];
+ *     @endcode
+ *
+ * Refitting and Rebuilding Bottom-Level Acceleration Structures: when a bottom level acceleration
+ * structure is rebuild or refit, its' bounding box may change. Therefore, the instance
+ * acceleration structure also needs to be rebuilt or refit.
+ *
+ * Copying and Serializing Instance Acceleration Structures: When an instance acceleration
+ * structure is copied or serialized, the bottom level acceleration structures are not copied or
+ * serialized. These must be copied or serialized along with the instance acceleration structure
+ * and assigned to the new instance acceleration structure. This also applies to buffer properties
+ * such as the instance buffer, transformation buffer, etc.
+ *
+ * Performance Guidelines:
+ *
+ *     - Use instancing to reduce memory usage: if there are many copies of the same object(s) in
+ *       a scene, using instances of the same object can reduce memory usage and acceleration
+ *       structure build time. Rebuilding or refitting the top level acceleration structure can
+ *       also be much faster than rebuilding a large single level acceleration structure.
+ *
+ *     - Consider flattening your instance hierarchy into a single acceleration structure if the
+ *       increased memory usage and acceleration structure build time are not a concern.
+ *       Intersecting a two level acceleration structure can have a significant performance cost so
+ *       only use it when necessary. Which technique to use depends on the scene and use case. For
+ *       example, in a rendering application, it may be best to use an instance hierarchy for
+ *       interactive scene editing and preview and flattening the instance hierarchy for the final
+ *       render. For smaller scenes, it may also be sufficient to refit a flattened acceleration
+ *       structure rather than rebuilding an instance hierarchy.
+ *
+ *     - If there is only a single object in the scene, intersect its acceleration structure
+ *       directly instead of using an instance hierarchy.
+ *
+ *     - Consider dividing objects into static and dynamic acceleration structures. If dynamic
+ *       objects require the acceleration structure to be rebuilt frequently, create a high quality
+ *       static acceleration structure and a lower quality but faster to build dynamic acceleration
+ *       structure. These two acceleration structures can then be combined with a two level
+ *       acceleration structure. Use MPSTransformTypeIdentity to reduce the overhead of this
+ *       technique. Whether this technique is more efficient than rebuilding the entire
+ *       acceleration structure depends on the scene.
+ *
+ * See MPSAccelerationStructure for more information
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSInstanceAccelerationStructure : MPSAccelerationStructure
+
+/**
+ * @brief Acceleration structures available for use in this instance acceleration structure. Each
+ * instance must provide an index into this array in the instance buffer as well as a
+ * transformation matrix in the transform buffer. All acceleration structures must share a single
+ * vertex buffer, optional index buffer, and optional mask buffer, though they may have different
+ * offsets within each buffer, and all acceleration structures must share the same acceleration
+ * structure group. If a triangle acceleration structure is rebuilt or refit, the instance
+ * acceleration structure must subsequently be rebuilt or refit.
+ */
+@property (nonatomic, retain) NSArray <MPSTriangleAccelerationStructure *> * _Nullable accelerationStructures;
+
+/**
+ * @brief Buffer containing the 32 bit unsigned integer index into the acceleration structure array
+ * for each instance
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable accelerationStructureIndexBuffer;
+
+/**
+ * @brief Offset, in bytes, into the instance buffer. Defaults to 0 bytes. Must be aligned to 4
+ * bytes.
+ */
+@property (nonatomic) NSUInteger accelerationStructureIndexBufferOffset;
+
+/**
+ * @brief Buffer containing one column major matrix_float4x4 transformation matrix per instance
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable transformBuffer;
+
+/**
+ * @brief Offset, in bytes, into the transform buffer. Defaults to 0 bytes. Must be aligned to the
+ * stride of the transform type.
+ */
+@property (nonatomic) NSUInteger transformBufferOffset;
+
+/**
+ * @brief Instance transform type. Defaults to MPSTransformTypeFloat4x4. Changes to this property
+ * require rebuilding the acceleration structure.
+ */
+@property (nonatomic) MPSTransformType transformType;
+
+/**
+ * @brief Mask buffer containing one uint32_t mask per instance. May be nil.
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable maskBuffer;
+
+/**
+ * @brief Offset, in bytes, into the mask buffer. Defaults to 0 bytes. Must be aligned to 4 bytes.
+ */
+@property (nonatomic) NSUInteger maskBufferOffset;
+
+/**
+ * @brief Number of instances. Changes to this property require rebuilding the acceleration
+ * structure.
+ */
+@property (nonatomic) NSUInteger instanceCount;
+
+@end
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h	2018-05-31 01:40:37.000000000 -0700
@@ -0,0 +1,663 @@
+/*!
+ *  @header MPSRayIntersector.h
+ *  @framework MPSRayIntersector
+ *  @description  This header is the public entrypoint into the MPSRayIntersector subframework
+ *                of MetalPerformanceShaders.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSRayIntersector_h
+#define MPSRayIntersector_h
+
+#import <MPSRayIntersector/MPSAccelerationStructureGroup.h>
+#import <MPSRayIntersector/MPSTriangleAccelerationStructure.h>
+#import <MPSRayIntersector/MPSInstanceAccelerationStructure.h>
+
+/**
+ * @brief Options for the MPSRayIntersector intersection type property
+ */
+typedef NS_ENUM(NSUInteger, MPSIntersectionType) {
+    /**
+     * @brief Find the closest intersection to the ray's origin along the ray direction. This is
+     * potentially slower than MPSIntersectionTypeAny but is well suited to primary visibility
+     * rays.
+     */
+    MPSIntersectionTypeNearest = 0,
+
+    /**
+     * @brief Find any intersection along the ray direction. This is potentially faster than
+     * MPSIntersectionTypeNearest and is well suited to shadow and occlusion rays.
+     */
+    MPSIntersectionTypeAny = 1,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/**
+ * @brief Options for the MPSRayIntersector triangle intersection test type property
+ */
+typedef NS_ENUM(NSUInteger, MPSIntersectionTestType) {
+    /**
+     * @brief Use the default ray/triangle intersection test
+     */
+    MPSIntersectionTestTypeDefault = 0,
+
+    /**
+     * @brief Use a watertight ray/triangle intersection test which avoids gaps along shared
+     * triangle edges. Shared vertices may still have gaps. This intersection test may be slower
+     * than MPSIntersectionTestTypeDefault.
+     */
+    MPSIntersectionTestTypeWatertight = 1,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/**
+ * @brief Options for the MPSRayIntersector ray mask options property
+ */
+typedef NS_OPTIONS(NSUInteger, MPSRayMaskOptions) {
+    /**
+     * @brief Disable primitive and instance masks
+     */
+    MPSRayMaskOptionNone = 0,
+
+    /**
+     * @brief Enable primitive masks
+     */
+    MPSRayMaskOptionPrimitive = 1,
+
+    /**
+     * @brief Enable instance masks
+     */
+    MPSRayMaskOptionInstance = 2,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/**
+ * @brief Options for the MPSRayIntersector ray data type property
+ */
+typedef NS_ENUM(NSUInteger, MPSRayDataType) {
+    /**
+     * @brief Use the MPSRayOriginDirection struct type
+     */
+    MPSRayDataTypeOriginDirection = 0,
+
+    /**
+     * @brief Use the MPSRayOriginMinDistanceDirectionMaxDistance struct type
+     */
+    MPSRayDataTypeOriginMinDistanceDirectionMaxDistance = 1,
+
+    /**
+     * @brief Use the MPSRayOriginMaxDistanceDirectionMask struct type
+     */
+    MPSRayDataTypeOriginMaskDirectionMaxDistance = 2,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/**
+ * @brief Intersection data type options
+ */
+typedef NS_ENUM(NSUInteger, MPSIntersectionDataType) {
+    /**
+     * @brief Use the MPSIntersectionDistance struct type
+     */
+    MPSIntersectionDataTypeDistance = 0,
+
+    /**
+     * @brief Use the MPSIntersectionDistancePrimitiveIndex struct type
+     */
+    MPSIntersectionDataTypeDistancePrimitiveIndex = 1,
+
+    /**
+     * @brief Use the MPSIntersectionDistancePrimitiveIndexCoordinates struct type
+     */
+    MPSIntersectionDataTypeDistancePrimitiveIndexCoordinates = 2,
+
+    /**
+     * @brief Use the DistancePrimitiveIndexInstanceIndex struct type
+     */
+    MPSIntersectionDataTypeDistancePrimitiveIndexInstanceIndex = 3,
+
+    /**
+     * @brief Use the DistancePrimitiveIndexInstanceIndexCoordinates struct type
+     */
+    MPSIntersectionDataTypeDistancePrimitiveIndexInstanceIndexCoordinates = 4,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/**
+ * @class MPSRayIntersector
+ * @brief Performs intersection tests between rays and the geometry in an MPSAccelerationStructure
+ *
+ * @discussion An MPSRayIntersector is used to schedule intersection tests between rays and geometry
+ * into an MTLCommandBuffer. First, create a raytracer with a Metal device. Then, configure the
+ * properties of the raytracer:
+ *
+ *     @code
+ *     id <MTLDevice> device = MTLCreateSystemDefaultDevice();
+ *     id <MTLCommandQueue> commandQueue = [device newCommandQueue];
+ *  
+ *     MPSRayIntersector *raytracer = [[MPSRayIntersector alloc] initWithDevice:device];
+ *
+ *     // Configure raytracer properties
+ *     @endcode
+ *
+ * Before scheduling intersection tests, an MPSAccelerationStructure must be created. The
+ * acceleration structure is built over geometry and is used to accelerate intersection testing.
+ * For example, to create a triangle acceleration structure, allocate an
+ * MPSTriangleAccelerationStructure object. Then, configure the properties of the acceleration
+ * structure. For example, triangle acceleration structures require a vertex buffer and a triangle
+ * count:
+ *
+ *     @code
+ *     MPSTriangleAccelerationStructure *accelerationStructure = 
+ *         [[MPSTriangleAccelerationStructure alloc] initWithDevice:device];
+ *  
+ *     accelerationStructure.vertexBuffer = vertexBuffer;
+ *     accelerationStructure.triangleCount = triangleCount;
+ *     @endcode
+ *
+ * Acceleration structures must be built at least once before they are used for intersection
+ * testing, and must be rebuilt when the geometry changes. Rebuilding an acceleration structure
+ * is a time consuming operation, so an asynchronous version of this method is also available.
+ *
+ *     @code
+ *     [accelerationStructure rebuild];
+ *     @endcode
+ *
+ * The raytracer is then used to schedule intersection tests into an MTLCommandBuffer. Rays
+ * are provided in batches through a Metal buffer, and intersection results are returned through
+ * another Metal buffer in the same order, one intersection per ray.
+ *
+ * If the rays were generated on the CPU:
+ *
+ *     @code
+ *     typedef MPSRayOriginDirection Ray;
+ *     typedef MPSIntersectionDistancePrimitiveIndexCoordinates Intersection;
+ *
+ *     // Create a buffer to hold the rays
+ *     id <MTLBuffer> rayBuffer = [device newBufferWithLength:sizeof(Ray) * rayCount options:0];
+ *
+ *     // Copy the rays into the ray buffer
+ *     memcpy(rayBuffer.contents, rays, sizeof(Ray) * rayCount);
+ *  
+ *     // Create a buffer to hold the intersections
+ *     id <MTLBuffer> intersectionBuffer = [device newBufferWithLength:sizeof(Intersection) * rayCount
+ *                                                             options:0];
+ *     @endcode
+ *
+ * Finally, the intersection testing is encoded into an MTLCommandBuffer. There are two
+ * intersection types. The "nearest" intersection type returns the closest intersection along each
+ * ray. The "any" intersection type returns immediately when the first intersection is found. The
+ * "any" intersection type is useful for determining whether a point is visible from another point
+ * for, e.g., shadow rays or ambient occlusion rays and is typically much faster than the "nearest"
+ * intersection type.
+ * 
+ *     @code
+ *     id <MTLCommandBuffer> commandBuffer = [commandQueue commandBuffer];
+ *  
+ *     [raytracer encodeIntersectionToCommandBuffer:commandBuffer
+ *                                 intersectionType:MPSIntersectionTypeNearest
+ *                                        rayBuffer:rayBuffer
+ *                                  rayBufferOffset:0
+ *                               intersectionBuffer:intersectionBuffer
+ *                         intersectionBufferOffset:0
+ *                                         rayCount:rayCount
+ *                            accelerationStructure:accelerationStructure];
+ *
+ *     [commandBuffer commit];
+ *     @endcode
+ *
+ * The intersection results are not available until the command buffer has finished executing
+ * on the GPU. It is not safe for the CPU to write or read the contents of the ray buffer,
+ * intersection buffer, vertex buffer, etc. until the command buffer has finished executing.
+ * Use the waitUntilCompleted or addCompletedHandler methods of the MTLCommandBuffer to block
+ * the CPU until the GPU has finished executing. Then retrieve the intersection results
+ * from the intersection buffer:
+ *
+ *     @code
+ *     [commandBuffer waitUntilCompleted];
+ *
+ *     Intersection *intersections = (Intersection *)intersectionBuffer.contents;
+ *     @endcode
+ *
+ * The intersection result struct includes a distance field, which is positive when an
+ * intersection has been found or negative when there is no intersection. When using the "nearest"
+ * intersection type, the intersection point is the ray origin plus the ray direction multiplied
+ * by the intersection distance. The intersection result struct may also return the intersected
+ * primitive/triangle index, barycentric coordinates, and the instance index when using instancing.
+ * These additional fields are not valid if there is no intersection. Only the intersection
+ * distance field is valid for the "any" intersection type, and the distance is either a negative
+ * or positive value to indicate an intersection or miss. It does not necessarily contain the
+ * actual intersection distance when using the "any" intersection type.
+ *
+ * Asynchronous Raytracing: Copying rays and intersections to and from the CPU is expensive.
+ * Furthermore, generating rays and consuming intersections on the CPU causes the CPU and GPU to
+ * block each other. If the CPU must generate rays and consume intersections, it is better
+ * to add an asynchronous completion handler to the MTLCommandBuffer. The CPU can then proceed
+ * to do other useful work and will be notified when the GPU has finished executing. Use double
+ * or triple buffered ray and intersection buffers to avoid race conditions such as the CPU
+ * overwriting data the GPU may be reading. Then the CPU can safely write to one range of the
+ * buffer while the GPU reads from another range of the buffer. Once the GPU is done 
+ * executing, the CPU and GPU can advance to the next range of the buffer. This method can be
+ * implemented using a completion handler and a semaphore:
+ *
+ *     @code
+ *     #define MAX_ASYNC_OPERATIONS 3
+ *
+ *     // Initialization:
+ *
+ *     // Create a semaphore with the maximum number of asynchronous operations in flight
+ *     dispatch_semaphore_t asyncOperationSemaphore = dispatch_semaphore_create(MAX_ASYNC_OPERATIONS);
+ *
+ *     // Create a ray and intersection buffer large enough for the maximum number of operations
+ *     id <MTLBuffer> rayBuffer =
+ *         [device newBufferWithLength:sizeof(Ray) * rayCount * MAX_ASYNC_OPERATIONS
+ *                             options:0];
+ *
+ *     id <MTLBuffer> intersectionBuffer =
+ *         [device newBufferWithLength:sizeof(Intersection) * rayCount * MAX_ASYNC_OPERATIONS
+ *                             options:0];
+ *
+ *     NSUInteger asyncOperationIndex = 0;
+ *
+ *     // Encode intersection testing:
+ *
+ *     // Wait until there is a free buffer range
+ *     dispatch_semaphore_wait(asyncOperationSemaphore, DISPATCH_TIME_FOREVER);
+ *
+ *     // Copy rays into ray buffer
+ *     NSUInteger rayBufferOffset = sizeof(Ray) * rayCount * asyncOperationIndex;
+ *     NSUInteger intersectionBufferOffset = sizeof(Intersection) * rayCount * asyncOperationIndex;
+ *
+ *     memcpy((uint8_t *)rayBuffer.contents + rayBufferOffset, rays, sizeof(Ray) * rayCount);
+ *
+ *     // Advance the async operation index
+ *     asyncOperationIndex = (asyncOperationIndex + 1) % MAX_ASYNC_OPERATIONS;
+ *
+ *     // Create a command buffer
+ *     id <MTLCommandBuffer> commandBuffer = [commandQueue commandBuffer];
+ *
+ *     // Encode actual intersection work
+ *     [raytracer encodeIntersectionToCommandBuffer:commandBuffer
+ *                                 intersectionType:MPSIntersectionTypeNearest
+ *                                        rayBuffer:rayBuffer
+ *                                  rayBufferOffset:rayBufferOffset
+ *                               intersectionBuffer:intersectionBuffer
+ *                         intersectionBufferOffset:intersectionBufferOffset
+ *                                         rayCount:rayCount
+ *                            accelerationStructure:accelerationStructure];
+ *
+ *     // Register a completion handler to run when the GPU finishes executing
+ *     [commandBuffer addCompletedHandler:^(id <MTLCommandBuffer> commandBuffer) {
+ *         Intersection *intersections = (Intersection *)((uint8_t *)intersectionBuffer.contents +
+ *             intersectionBufferOffset);
+ *
+ *         // Process intersections
+ *
+ *         // Signal that the ray and intersection buffer ranges are now available for reuse
+ *         dispatch_semaphore_signal(asyncOperationSemaphore);
+ *     }];
+ *
+ *     // Commit the command buffer to allow the GPU to start executing
+ *     [commandBuffer commit];
+ *     @endcode
+ *
+ * GPU Driven Raytracing: Pipelining CPU and GPU work with asynchronous raytracing is better than
+ * allowing the CPU and GPU block each other, but it is even better to produce rays and consume
+ * intersections entirely on the GPU. This avoids the need to copy rays and intersections to and
+ * from the GPU and avoids any kind of CPU/GPU synchronization. To do this, encode compute kernels
+ * before and after intersection testing. By processing rays in parallel, the compute kernels may
+ * also be able to generate and consume rays faster than the CPU. The ray generation kernel
+ * typically produces rays according to some camera model, and the intersection consumption kernel
+ * typically updates the output buffer or texture according to some shading model.
+ *
+ * Since the rays and intersections will never leave the GPU, store them in private Metal buffers
+ * that are allocated in GPU memory rather than system memory. Because the ray generation,
+ * intersection testing, and intersection consumption kernels are pipelined on the GPU, there
+ * is no need to double or triple buffer the ray or intersection buffers, which saves memory.
+ *
+ *     @code
+ *     id <MTLBuffer> rayBuffer =
+ *         [device newBufferWithLength:sizeof(Ray) * rayCount
+ *                             options:MTLResourceStorageModePrivate];
+ *     id <MTLBuffer> intersectionBuffer =
+ *         [device newBufferWithLength:sizeof(Intersection) * rayCount
+ *                             options:MTLResourceStorageModePrivate];
+ *
+ *     id <MTLCommandBuffer> commandBuffer = [commandQueue commandBuffer];
+ *
+ *     // Generate rays
+ *     id <MTLComputeCommandEncoder> encoder = [commandBuffer computeCommandEncoder];
+ *
+ *     [encoder setBuffer:rayBuffer offset:0 atIndex:0];
+ *     [encoder setBytes:&uniformData length:sizeof(uniformData) atIndex:1];
+ *
+ *     [encoder setComputePipelineState:cameraPipeline];
+ *
+ *     [encoder dispatchThreads:MTLSizeMake(rayCount, 1, 1)
+ *        threadsPerThreadgroup:MTLSizeMake(64, 1, 1)];
+ *
+ *     [encoder endEncoding];
+ *
+ *     [raytracer encodeIntersectionToCommandBuffer:commandBuffer
+ *                                 intersectionType:MPSIntersectionTypeNearest
+ *                                        rayBuffer:rayBuffer
+ *                                  rayBufferOffset:0
+ *                               intersectionBuffer:intersectionBuffer
+ *                         intersectionBufferOffset:0
+ *                                         rayCount:rayCount
+ *                            accelerationStructure:accelerationStructure];
+ *
+ *     // Perform shading at intersections and update framebuffer texture
+ *     encoder = [commandBuffer computeCommandEncoder];
+ *
+ *     [encoder setBuffer:rayBuffer offset:0 atIndex:0];
+ *     [encoder setBuffer:intersectionBuffer offset:0 atIndex:1];
+ *     [encoder setBytes:&uniformData length:sizeof(uniformData) atIndex:2];
+ *
+ *     [encoder setTexture:framebufferTexture atIndex:0];
+ *
+ *     [encoder setComputePipelineState:shadingPipeline];
+ *
+ *     [encoder dispatchThreads:MTLSizeMake(rayCount, 1, 1)
+ *        threadsPerThreadgroup:MTLSizeMake(64, 1, 1)];
+ *
+ *     [encoder endEncoding];
+ *
+ *     [commandBuffer commit];
+ *     @endcode
+ *
+ * Note that the intersection consumption kernel can in turn produce new rays that can be passed
+ * back to the MPSRayIntersector. This technique can be used to implement iterative techniques such as
+ * progressive path tracing without leaving the GPU. For example, the shading kernel in the example
+ * above could produce both a secondary ray that will be passed back to the raytracer in the
+ * next iteration as well as a shadow ray that will be used to sample the direct lighting. A
+ * final kernel can consume the shadow ray intersections to accumulate lighting contributions
+ * into the framebuffer.
+ *
+ * There is an alternative version of the intersection test encoding method that does not accept
+ * a literal ray count. The ray count is instead fetched indirectly by the GPU. For example,
+ * this can be combined with a parallel reduction on the GPU to compact the ray buffer after each
+ * iteration as rays bounce out of the scene or are absorbed. Alternatively, setting the maximum
+ * distance of a ray to a negative number indicates that the ray has become inactive and causes the
+ * raytracer to ignore the ray.
+ *
+ *     @code
+ *     [raytracer encodeIntersectionToCommandBuffer:commandBuffer
+ *                                 intersectionType:MPSIntersectionTypeNearest
+ *                                        rayBuffer:rayBuffer
+ *                                  rayBufferOffset:0
+ *                               intersectionBuffer:intersectionBuffer
+ *                         intersectionBufferOffset:0
+ *                                   rayCountBuffer:rayCountBuffer
+ *                             rayCountBufferOffset:0
+ *                            accelerationStructure:accelerationStructure];
+ *     @endcode
+ *     
+ * Multi-GPU Raytracing: to implement multi-GPU raytracing, create the MPSRayIntersector and
+ * MPSAccelerationStructure objects first with one Metal device and copy them to the other Metal
+ * device(s). The raytracing process can then proceed independently on each GPU. For example,
+ * divide the output image into tiles or slices that are rendered independently. Then composite
+ * finished tiles or slices back together on one GPU and present the output image to the screen.
+ * The workload should be distributed across GPUs according to their performance to avoid a more
+ * powerful GPU idly waiting for a less powerful GPU to finish.
+ *
+ * Acceleration Structure Serialization: MPSAccelerationStructure objects can be serialized
+ * and deserialized using the NSSecureCoding protocol. This can be used to build acceleration
+ * structures offline and reload them at runtime rather than building them from scratch.
+ *
+ * Performance Guidelines:
+ *
+ *     - For vertex buffers, ray buffers, intersection buffers, etc., use private or managed
+ *       buffers rather than shared buffers when possible on discrete memory GPU architectures as
+ *       they are much faster than fetching data over the PCIe bus. If the CPU only writes once
+ *       to a ray buffer once and reads once from the intersection buffer, then a shared buffer may
+ *       be acceptable and avoids extra copies to and from the GPU. However, it is generally
+ *       preferable to generate and consume rays and intersections on the GPU instead, in which
+ *       case a private buffer should be used. Vertex data is typically static and reused many
+ *       times so it should be stored in private or managed buffers.
+ *
+ *     - If the CPU must generate and consume rays and intersections, use double or triple
+ *       buffering as described above. This avoids the CPU and GPU mutually blocking each other.
+ *
+ *     - In general, disable any unused features such as ray masks, backface culling,
+ *       etc. Enabling extra features increases the number of instructions and register usage of
+ *       the ray intersection kernel(s), reducing intersection performance. For example, it may be
+ *       more efficient to compute barycentric coordinates in your intersection consumption
+ *       kernel rather getting them from the raytracer. Use of an index buffer may also reduce
+ *       performance, so consider disabling the index buffer if there is enough memory available.
+ *
+ *     - Try to submit rays in large batches. This amortizes the costs involved in dispatching
+ *       work to the GPU and also allows the GPU to perform more effective latency hiding.
+ *       Use the recommendedMinimumRayBatchSizeForRayCount method to get an estimate of the
+ *       minimum recommended ray batch size. For this reason, small images or sample counts
+ *       may not perform as well as large images or sample counts. Note, however, that submitting
+ *       rays in very large batches can reduce the responsiveness of the system because the GPU
+ *       will be busy for long periods. Experiment to find a balance between raytracing throughput
+ *       and system responsiveness.
+ *
+ *     - When possible, organize rays within a batch for spatial locality. Rays that originate
+ *       at nearby points or are oriented in similar directions tend to access the same
+ *       locations in memory and can therefore make more effective use of the GPU's caches.
+ *       For example, the camera rays associated with nearby pixels in the output image will likely
+ *       originate at the same point and travel in very similar directions. Therefore, divide the
+ *       output image into small tiles (e.g., 8x8). Rather than laying out all of the rays in the
+ *       ray buffer in scanline order, first lay out the ray in scanline order within each tile,
+ *       then lay out the tiles in scanline order or according to some space filling curve.
+ *
+ *     - Be careful not to introduce NANs and INFs into your rays, as these can cause false
+ *       positives when intersecting the rays against geometry bounding boxes. This can
+ *       significantly degrade raytracing performance as the ray is tested against many more
+ *       acceleration structure nodes than necessary.
+ *
+ *     - If CPU encode time is an issue, disable Metal API validation and enable
+ *       MPSKernelOptionsSkipAPIValidation.
+ *
+ *     - Choose the minimal ray and intersection data types for your use case. Loading and storing
+ *       extra values such as ray masks or triangle indices can reduce raytracing performance, so
+ *       use a simpler data type if they are not needed. For example, camera rays typically have no
+ *       need for a maximum distance field, while shadow rays do.
+ *
+ *     - Use MPSIntersectionTestTypeAny when possible: this is typically much faster than
+ *       MPSIntersectionTestTypeNearest and can be used when you only need to check for binary
+ *       visibility between two points such as shadow and ambient occlusion rays. Combine this
+ *       with MPSRayDataTypeDistance to minimize memory bandwidth usage.
+ *
+ *     - Try to keep the geometry, textures, ray buffers, etc. within the Metal device's
+ *       recommended working set size. Paging data into GPU memory can significantly reduce
+ *       raytracing performance.
+ *
+ *     - Changes to MPSRayIntersector properties can trigger internal pipeline compilations when
+ *       intersection tests are next encoded. If you need to avoid hitches due to pipeline
+ *       compilation, encode a small ray intersection with each raytracer configuration you will
+ *       use at encode-time. This creates and caches the corresponding pipelines.
+ *
+ * See MPSAccelerationStructure and MPSInstanceAccelerationStructure for more performance
+ * guidelines.
+ *
+ * Thread Safety: MPSRayIntersectors are generally not thread safe: changing properties and encoding
+ * intersection tests from multiple threads result in undefined behavior. Instead, multiple
+ * threads should copy or create their own MPSRayIntersectors.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSRayIntersector : MPSKernel <NSSecureCoding, NSCopying>
+
+/**
+ * @brief Whether to ignore intersections between rays and back-facing or front-facing triangles.
+ * Defaults to MTLCullModeNone.
+ *
+ * @discussion A triangle is back-facing if its normal points in the same direction as a ray and
+ * front-facing if its normal points in the opposite direction as a ray. If the cull mode is set to
+ * MTLCullModeBack, then back-facing triangles which be ignored. If the cull mode is set to
+ * MTLCullModeFront, then front-facing triangles will be ignored. Otherwise, if the cull mode is
+ * set to MTLCullModeNone, no triangles will be ignored. The front and back faces can be swapped
+ * using the frontFacingWinding property.
+ *
+ * Backface culling is necessary for some scenes but can reduce raytracing performance.
+ */
+@property (nonatomic) MTLCullMode cullMode;
+
+/**
+ * @brief Winding order used to determine which direction a triangle's normal points when back face
+ * or front face culling is enabled. Defaults to MTLWindingClockwise.
+ *
+ * @discussion If the front face winding is set to MTLWindingClockwise, the triangle normal is
+ * considered to point towards the direction where the vertices are in clockwise order when
+ * viewed from that direction. Otherwise, if the front facing winding is set to
+ * MTLWindingCounterClockwise, the triangle normal is considered to point in the opposite
+ * direction.
+ */
+@property (nonatomic) MTLWinding frontFacingWinding;
+
+/**
+ * @brief Ray/triangle intersection test type. Defaults to MPSIntersectionTestTypeDefault.
+ */
+@property (nonatomic) MPSIntersectionTestType intersectionTestType;
+
+/**
+ * @brief Whether to enable primitive and instance masks. Defaults to MPSRayMaskOptionNone.
+ *
+ * @discussion If MPSRayMaskOptionPrimitive or MPSRayMaskOptionInstance is enabled, each ray and
+ * primitive and/or instance is associated with a 32 bit unsigned integer mask. Before checking
+ * for intersection between a ray and a primitive or instance, the corresponding masks are
+ * logically AND-ed together. If the result is zero, the intersection is skipped.
+ *
+ * This can be used to make certain primitives or instances invisible to certain rays. For example,
+ * objects can be grouped into layers and their visibility can be toggled by modifying the ray
+ * masks rather than removing the objects from the scene and rebuilding the acceleration structure.
+ * Alternatively, certain objects can be prevented from casting shadows by making them invisible to
+ * shadow rays.
+ *
+ * Enabling this option may reduce raytracing performance.
+ */
+@property (nonatomic) MPSRayMaskOptions rayMaskOptions;
+
+/**
+ * @brief Offset, in bytes, between consecutive rays in the ray buffer. Defaults to 0, indicating
+ * that the rays are packed according to their natural aligned size.
+ *
+ * @discussion This can be used to skip past any additional per-ray data that may be stored
+ * alongside the MPSRay struct such as the current radiance along the ray or the source pixel
+ * coordinates. Must be aligned to the alignment of the ray data type.
+ */
+@property (nonatomic) NSUInteger rayStride;
+
+/**
+ * @brief Offset, in bytes, between consecutive intersections in the intersection buffer. Defaults
+ * to 0, indicating that the intersections are packed according to their natural aligned size.
+ *
+ * @discussion This can be used to skip past any additional per-intersection that which may be
+ * stored alongside the MPSRayIntersection struct such as the surface normal at the point
+ * of intersection. Must be aligned to the alignment of the intersection data type.
+ */
+@property (nonatomic) NSUInteger intersectionStride;
+
+/**
+ * @brief Ray data type. Defaults to MPSRayDataTypeOriginDirection.
+ */
+@property (nonatomic) MPSRayDataType rayDataType;
+
+/**
+ * @brief Intersection data type. Defaults to
+ * MPSIntersectionDataTypeDistancePrimitiveIndexCoordinates.
+ */
+@property (nonatomic) MPSIntersectionDataType intersectionDataType;
+
+- (nonnull instancetype)init NS_UNAVAILABLE;
+
+/**
+ * @brief Initialize the raytracer with a Metal device
+ */
+- (nonnull instancetype)initWithDevice:(nonnull id <MTLDevice>)device NS_DESIGNATED_INITIALIZER;
+
+/**
+ * @brief Initialize the raytracer with an NSCoder and a Metal device
+ */
+- (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>)device NS_DESIGNATED_INITIALIZER;
+
+/**
+ * @brief Copy the raytracer with a Metal device
+ *
+ * @param zone   The NSZone in which to allocate the object
+ * @param device The Metal device for the new MPSRayIntersector
+ *
+ * @return A pointer to a copy of this MPSRayIntersector
+ */
+- (nonnull instancetype)copyWithZone:(nullable NSZone *)zone
+                              device:(nullable id <MTLDevice>)device;
+
+/**
+ * @brief Get the recommended minimum number of rays to submit for intersection in one batch
+ *
+ * @discussion In order to keep the system responsive, and to limit the amount of memory allocated
+ * to ray and intersection buffers, it may be desirable to divide the rays to be intersected
+ * against an acceleration structure into smaller batches. However, submitting too few rays in a
+ * batch reduces GPU utilization and performance. This method provides a recommended minimum
+ * number of rays to submit in any given batch. For example, for a 1920x1080 image, this method may
+ * recommend that the image be divided into 512x512 tiles. The actual recommendation varies per
+ * device and total ray count.
+ *
+ * @param rayCount The total number of rays to be submitted
+ *
+ * @return The recommended minimum ray batch size
+ */
+- (NSUInteger)recommendedMinimumRayBatchSizeForRayCount:(NSUInteger)rayCount
+    MPS_SWIFT_NAME(recommendedMinimumRayBatchSize(rayCount:));
+
+- (void)encodeWithCoder:(NSCoder * __nonnull)coder;
+
+/**
+ * @brief Schedule intersection tests between rays and an acceleration structure
+ *
+ * @param commandBuffer            Command buffer to schedule intersection testing in
+ * @param intersectionType         Which type of intersection to test for
+ * @param rayBuffer                Buffer containing rays to intersect against the acceleration
+ *                                 structure
+ * @param rayBufferOffset          Offset, in bytes, into the ray buffer. Must be a multiple of
+ *                                 the ray stride.
+ * @param intersectionBuffer       Buffer to store intersection in. Intersections are stored in
+ *                                 the same order as the ray buffer, one intersection per ray.
+ * @param intersectionBufferOffset Offset, in bytes, into the intersection buffer. Must be a
+ *                                 multiple of the intersection stride.
+ * @param rayCount                 Number of rays
+ * @param accelerationStructure    Acceleration structure to test against
+ */
+- (void)encodeIntersectionToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                         intersectionType:(MPSIntersectionType)intersectionType
+                                rayBuffer:(nonnull id <MTLBuffer>)rayBuffer
+                          rayBufferOffset:(NSUInteger)rayBufferOffset
+                       intersectionBuffer:(nonnull id <MTLBuffer>)intersectionBuffer
+                 intersectionBufferOffset:(NSUInteger)intersectionBufferOffset
+                                 rayCount:(NSUInteger)rayCount
+                    accelerationStructure:(nonnull MPSAccelerationStructure *)accelerationStructure
+    MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayBuffer:rayBufferOffset:intersectionBuffer:intersectionBufferOffset:rayCount:accelerationStructure:));
+
+/**
+ * @brief Schedule intersection tests between rays and an acceleration structure with a ray count
+ * provided in a buffer
+ *
+ * @param commandBuffer            Command buffer to schedule intersection testing in
+ * @param intersectionType         Which type of intersection to test for
+ * @param rayBuffer                Buffer containing rays to intersect against the acceleration
+ *                                 structure
+ * @param rayBufferOffset          Offset, in bytes, into the ray buffer. Must be a multiple of
+ *                                 the ray stride.
+ * @param intersectionBuffer       Buffer to store intersection in. Intersections are stored in
+ *                                 the same order as the ray buffer, one intersection per ray.
+ * @param intersectionBufferOffset Offset, in bytes, into the intersection buffer. Must be a
+ *                                 multiple of the intersection stride.
+ * @param rayCountBuffer           Buffer containing number of rays as a 32 bit unsigned integer
+ * @param rayCountBufferOffset     Offset, in bytes, into the ray count buffer. Must be a multiple
+ *                                 of 4 bytes.
+ * @param accelerationStructure    Acceleration structure to test against
+ */
+- (void)encodeIntersectionToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                         intersectionType:(MPSIntersectionType)intersectionType
+                                rayBuffer:(nonnull id <MTLBuffer>)rayBuffer
+                          rayBufferOffset:(NSUInteger)rayBufferOffset
+                       intersectionBuffer:(nonnull id <MTLBuffer>)intersectionBuffer
+                 intersectionBufferOffset:(NSUInteger)intersectionBufferOffset
+                           rayCountBuffer:(nonnull id <MTLBuffer>)rayCountBuffer
+                     rayCountBufferOffset:(NSUInteger)rayCountBufferOffset
+                    accelerationStructure:(nonnull MPSAccelerationStructure *)accelerationStructure
+                    MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayBuffer:rayBufferOffset:intersectionBuffer:intersectionBufferOffset:rayCountBuffer:rayCountBufferOffset:accelerationStructure:));
+
+@end
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-05-31 01:40:37.000000000 -0700
@@ -0,0 +1,282 @@
+/*!
+ *  @header MPSRayIntersectorTypes.h
+ *  @framework MPSRayIntersector.framework
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ *
+ *  @discussion MPSRayIntersector type definitions shared between the host and device.
+ */
+
+#ifndef MPSRayIntersectorTypes_h
+#define MPSRayIntersectorTypes_h
+
+#ifdef __METAL_VERSION__
+#include <metal_stdlib>
+
+using namespace metal;
+
+typedef packed_float3 MPSPackedFloat3;
+#else
+#import <Metal/Metal.h>
+#import <simd/simd.h>
+#import <MPSCore/MPSCoreTypes.h>
+
+typedef struct _MPSPackedFloat3 {
+    union {
+        struct {
+            float x;
+            float y;
+            float z;
+        };
+        float elements[3];
+    };
+
+#ifdef __cplusplus
+    _MPSPackedFloat3()
+        : x(0.0f), y(0.0f), z(0.0f)
+    {
+    }
+
+    _MPSPackedFloat3(float x, float y, float z)
+        : x(x), y(y), z(z)
+    {
+    }
+
+    _MPSPackedFloat3(vector_float3 xyz)
+        : x(xyz.x), y(xyz.y), z(xyz.z)
+    {
+    }
+
+    operator vector_float3() const {
+        return (vector_float3){ x, y, z };
+    }
+
+    float & operator[](int idx) {
+        return elements[idx];
+    }
+
+    const float & operator[](int idx) const {
+        return elements[idx];
+    }
+#endif
+} MPSPackedFloat3;
+#endif
+
+/**
+ * @brief An axis aligned bounding box with a min and max point
+ */
+typedef struct _MPSAxisAlignedBoundingBox {
+    /**
+     * @brief Minimum point
+     */
+    vector_float3 min;
+
+    /**
+     * @brief Maximum point
+     */
+    vector_float3 max;
+
+#ifdef __cplusplus
+    _MPSAxisAlignedBoundingBox()
+        : min(INFINITY),
+          max(-INFINITY)
+    {
+    }
+
+    _MPSAxisAlignedBoundingBox(vector_float3 min, vector_float3 max)
+        : min(min),
+          max(max)
+    {
+    }
+#endif
+} MPSAxisAlignedBoundingBox;
+
+/**
+ * @brief Represents a 3D ray with an origin and a direction
+ */
+typedef struct {
+    /**
+     * @brief Ray origin
+     */
+    vector_float3 origin;
+
+    /**
+     * @brief Ray direction. Does not need to be normalized.
+     */
+    vector_float3 direction;
+} MPSRayOriginDirection;
+
+/**
+ * @brief Represents a 3D ray with an origin, a direction, and an intersection
+ * distance range from the origin
+ */
+typedef struct {
+    /**
+     * @brief Ray origin
+     */
+    MPSPackedFloat3 origin;
+
+    /**
+     * @brief Minimum intersection distance from the origin along the ray direction
+     */
+    float minDistance;
+
+    /**
+     * @brief Ray direction. Does not need to be normalized.
+     */
+    MPSPackedFloat3 direction;
+
+    /**
+     * @brief Maximum intersection distance from the origin along the ray direction. May be
+     * infinite. May be less than zero, in which case the intersection test is skipped.
+     */
+    float maxDistance;
+} MPSRayOriginMinDistanceDirectionMaxDistance;
+
+/**
+ * @brief Represents a 3D ray with an origin, a direction, and a mask to filter out intersections
+ */
+typedef struct {
+    /**
+     * @brief Ray origin
+     */
+    MPSPackedFloat3 origin;
+
+    /**
+     * @brief Ray mask which is bitwise AND-ed with instance and primitive masks to filter out
+     * intersections
+     */
+    unsigned int mask;
+
+    /**
+     * @brief Ray direction. Does not need to be normalized.
+     */
+    MPSPackedFloat3 direction;
+
+    /**
+     * @brief Maximum intersection distance from the origin along the ray direction. May be
+     * infinite. May be less than zero, in which case the intersection test is skipped.
+     */
+    float maxDistance;
+} MPSRayOriginMaskDirectionMaxDistance;
+
+/**
+ * @brief Returned intersection result which contains the distance from the ray origin to the
+ * intersection point
+ */
+typedef struct {
+    /**
+     * @brief Distance from the ray origin to the intersection point along the ray direction
+     * vector such that intersection = ray.origin + ray.direction * distance. Is negative if
+     * there is no intersection. If the intersection type is MPSIntersectionTypeAny, is
+     * a positive value for a hit or a negative value for a miss.
+     */
+    float distance;
+} MPSIntersectionDistance;
+
+/**
+ * @brief Intersection result which contains the distance from the ray origin to the
+ * intersection point and the index of the intersected primitive
+ */
+typedef struct {
+    /**
+     * @brief Distance from the ray origin to the intersection point along the ray direction
+     * vector such that intersection = ray.origin + ray.direction * distance. Is negative if
+     * there is no intersection. If the intersection type is MPSIntersectionTypeAny, is
+     * a positive value for a hit or a negative value for a miss.
+     */
+    float distance;
+
+    /**
+     * @brief Index of the intersected primitive. Undefined if the ray does not intersect
+     * a primitive.
+     */
+    int primitiveIndex;
+} MPSIntersectionDistancePrimitiveIndex;
+
+/**
+ * @brief Intersection result which contains the distance from the ray origin to the intersection
+ * point, the index of the intersected primitive, and the first two barycentric coordinates of
+ * the intersection point.
+ */
+typedef struct {
+    /**
+     * @brief Distance from the ray origin to the intersection point along the ray direction
+     * vector such that intersection = ray.origin + ray.direction * distance. Is negative if
+     * there is no intersection. If the intersection type is MPSIntersectionTypeAny, is
+     * a positive value for a hit or a negative value for a miss.
+     */
+    float distance;
+
+    /**
+     * @brief Index of the intersected primitive. Undefined if the ray does not intersect
+     * a primitive.
+     */
+    int primitiveIndex;
+
+    /**
+     * @brief The first two barycentric coordinates U and V of the intersection point. The
+     * third coordinate W = 1 - U - V. Undefined if the ray does not intersect a primitive.
+     */
+    vector_float2 coordinates;
+} MPSIntersectionDistancePrimitiveIndexCoordinates;
+
+/**
+ * @brief Intersection result which contains the distance from the ray origin to the intersection
+ * point, the index of the intersected primitive, and the index of the intersected instance.
+ */
+typedef struct {
+    /**
+     * @brief Distance from the ray origin to the intersection point along the ray direction
+     * vector such that intersection = ray.origin + ray.direction * distance. Is negative if
+     * there is no intersection. If the intersection type is MPSIntersectionTypeAny, is
+     * a positive value for a hit or a negative value for a miss.
+     */
+    float distance;
+
+    /**
+     * @brief Index of the intersected primitive. Undefined if the ray does not intersect
+     * a primitive.
+     */
+    int primitiveIndex;
+
+    /**
+     * @brief Index of the intersected instance. Undefined if the ray does not intersect a
+     * primitive or if the acceleration structure is not an instance acceleration structure.
+     */
+    int instanceIndex;
+} MPSIntersectionDistancePrimitiveIndexInstanceIndex;
+
+/**
+ * @brief Intersection result which contains the distance from the ray origin to the intersection
+ * point, the index of the intersected primitive, the index of the intersected instance, and the
+ * first two barycentric coordinates of the intersection point.
+ */
+typedef struct {
+    /**
+     * @brief Distance from the ray origin to the intersection point along the ray direction
+     * vector such that intersection = ray.origin + ray.direction * distance. Is negative if
+     * there is no intersection. If the intersection type is MPSIntersectionTypeAny, is
+     * a positive value for a hit or a negative value for a miss.
+     */
+    float distance;
+
+    /**
+     * @brief Index of the intersected primitive. Undefined if the ray does not intersect
+     * a primitive.
+     */
+    int primitiveIndex;
+
+    /**
+     * @brief Index of the intersected instance. Undefined if the ray does not intersect a
+     * primitive or if the acceleration structure is not an instance acceleration structure.
+     */
+    int instanceIndex;
+
+    /**
+     * @brief The first two barycentric coordinates U and V of the intersection point. The
+     * third coordinate W = 1 - U - V. Undefined if the ray does not intersect a primitive.
+     */
+    vector_float2 coordinates;
+} MPSIntersectionDistancePrimitiveIndexInstanceIndexCoordinates;
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	2018-05-30 21:11:03.000000000 -0700
@@ -0,0 +1,84 @@
+/*!
+ *  @header MPSTriangleAccelerationStructure.h
+ *  @framework MPSRayIntersector
+ *  @description  MPSRayIntersector triangle acceleration structure interface.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSTriangleAccelerationStructure_h
+#define MPSTriangleAccelerationStructure_h
+
+#import <MPSRayIntersector/MPSAccelerationStructure.h>
+
+/**
+ * @brief An acceleration structure built over triangles
+ *
+ * @discussion See MPSAccelerationStructure for more information
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSTriangleAccelerationStructure : MPSAccelerationStructure
+
+/**
+ * @brief Vertex buffer containing vertex data encoded as one vector_float3 per vertex. Note that
+ * this is a 16 byte aligned type. A vertex buffer must be provided before the acceleration
+ * structure is built. Degenerate (zero or negative area) triangles are ignored during
+ * acceleration structure construction. This can be used to pad triangle indices if needed.
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable vertexBuffer;
+
+/**
+ * @brief Offset, in bytes, into the vertex buffer. Defaults to 0 bytes. Must be aligned to 16
+ * bytes.
+ */
+@property (nonatomic) NSUInteger vertexBufferOffset;
+
+/**
+ * @brief Offset, in bytes, between consecutive vertices in the vertex buffer. Defaults to 0 bytes,
+ * indicating that the vertices are packed according to their natural aligned size of 16 bytes.
+ *
+ * @discussion This can be used to skip past any additional per-vertex data which may be stored
+ * alongside the position such as the vertex normal and texture coordinates. Must be a multiple of
+ * 16 bytes. Changes to this property require rebuilding the acceleration structure.
+ */
+@property (nonatomic) NSUInteger vertexStride;
+
+/**
+ * @brief Index buffer containing index data encoded as uint32_t per index. Each index references
+ * a vertex in the vertex buffer. May be nil.
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable indexBuffer;
+
+/**
+ * @brief Index type. Defaults to MPSDataTypeUInt32. Only MPSDataTypeUInt16 and MPSDataTypeUInt32
+ * are supported.
+ */
+@property (nonatomic) MPSDataType indexType;
+
+/**
+ * @brief Offset, in bytes, into the index buffer. Defaults to 0 bytes. Must be aligned to a
+ * multiple of the index type. Changes to this property require rebuilding the acceleration
+ * structure.
+ */
+@property (nonatomic) NSUInteger indexBufferOffset;
+
+/**
+ * @brief Mask buffer containing one uint32_t mask per triangle. May be nil. Otherwise, the mask
+ * type must be specified on the MPSRayIntersector with which it is used.
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable maskBuffer;
+
+/**
+ * @brief Offset, in bytes, into the mask buffer. Defaults to 0 bytes. Must be aligned to 4 bytes.
+ */
+@property (nonatomic) NSUInteger maskBufferOffset;
+
+/**
+ * @brief Number of triangles. Changes to this property require rebuilding the acceleration
+ * structure.
+ */
+@property (nonatomic) NSUInteger triangleCount;
+
+@end
+
+#endif

```