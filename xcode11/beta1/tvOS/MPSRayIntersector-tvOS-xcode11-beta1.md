#MPSRayIntersector.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h	2019-06-01 16:44:13.000000000 -0400
@@ -20,7 +20,7 @@
 /**
  * @brief A block of code invoked when an operation on an MPSAccelerationStructure is completed
  */
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 typedef void (^MPSAccelerationStructureCompletionHandler)(MPSAccelerationStructure * _Nullable);
 
 /**
@@ -48,7 +48,23 @@
      * is interactively editing a live view of the scene.
      */
     MPSAccelerationStructureUsageFrequentRebuild = 2,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+    /**
+     * @brief Prefer building the acceleration structure on the GPU. By default, the acceleration
+     * structure will be built on the GPU when possible. However, in some cases such as very small
+     * triangle counts, the acceleration structure may be built on the CPU. This option will force
+     * the acceleration structure to be always be built on the GPU whenever possible.
+     */
+    MPSAccelerationStructureUsagePreferGPUBuild MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 4,
+
+    /**
+     * @brief Prefer building the acceleration structure on the CPU. By default, the acceleration
+     * structure will be built on the GPU when possible, which is typically much faster than
+     * building on the CPU. However, in some cases it may be preferable to build on the CPU such as
+     * to avoid framerate hitches when the GPU is rendering the user interface.
+     */
+    MPSAccelerationStructureUsagePreferCPUBuild  MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 8,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /**
  * @brief Possible values of the acceleration structure status property
@@ -63,10 +79,10 @@
      * @brief The acceleration structure has finished building
      */
     MPSAccelerationStructureStatusBuilt = 1
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /**
- * @brief A data structure built over geometry used to acceleration ray tracing
+ * @brief A data structure built over geometry used to accelerate ray tracing
  *
  * @discussion Do not use this base class directly. Use one of the derived classes instead.
  * The general pattern for creating an acceleration structure is as follows. First, create the
@@ -290,12 +306,20 @@
  *     - When running in Xcode, disable "Enable Backtrace Recording" in your scheme settings.
  *       Enabling this setting can significantly increase acceleration structure build time.
  *
+ *     - Consider using quadrilaterals instead of triangles to represent your geometry.
+ *       The cost of intersecting a quadrilateral is typically less than the cost of intersecting
+ *       two triangles, so quadrilaterals can improve performance. Quadrilaterals also typically
+ *       require 30-40% less memory than triangles including vertex data and internal buffers
+ *       allocated by the acceleration structure. Whether quadrilaterals improve or hurt
+ *       performance can depend on the geometry and ray distribution, so you should choose
+ *       whichever performs better for your application.
+ *
  * Thread Safety: MPSAccelerationStructures are generally not thread safe. Changing properties
  * and rebuilding acceleration structures from multiple threads result in undefined behavior.
  * However, it is safe to encode intersection tests with a single acceleration structure
  * from multiple threads as long as each thread uses its own MPSRayIntersector.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSAccelerationStructure : MPSKernel <NSSecureCoding, NSCopying>
 
 /**
@@ -406,7 +430,7 @@
  *
  * Until the command buffer has completed, the acceleration structure cannot be copied,
  * encoded with NSSecureCoding, or rebuilt. Changes to properties such as the triangle count or
- * instance might not be reflected. These changes require that the acceleration structure be
+ * instance count might not be reflected. These changes require that the acceleration structure be
  * rebuilt instead. The acceleration structure must be rebuilt at least once before this method can
  * be called.
  */
@@ -418,7 +442,7 @@
  *
  * @discussion The acceleration structure may be copied to a different Metal device. Buffer
  * properties of the acceleration structure such as the vertex buffer, instance, buffer, etc. are
- * set to nil. Copy these buffers to new Metal device and assign them to the new acceleration
+ * set to nil. Copy these buffers to the new Metal device and assign them to the new acceleration
  * structure instead. Do not copy the acceleration structure until any prior refit or rebuild
  * operations have completed.
  *
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h	2019-06-02 01:41:23.000000000 -0400
@@ -22,7 +22,7 @@
  * limited by the Metal device's buffer size limits. Therefore, do not group acceleration
  * structures unless they are likely to be used in the same instance acceleration structure.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSAccelerationStructureGroup : NSObject
 
 /**
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	2018-10-19 17:06:04.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	2019-06-01 16:44:13.000000000 -0400
@@ -12,7 +12,7 @@
 #import <MPSRayIntersector/MPSAccelerationStructure.h>
 
 @class MPSAccelerationStructureGroup;
-@class MPSTriangleAccelerationStructure;
+@class MPSPolygonAccelerationStructure;
 
 /**
  * @brief Instance transformation type options
@@ -26,13 +26,13 @@
 
     /**
      * @brief All instances have the identity transformation (no transformation). This can be used
-     * to compose multiple triangle acceleration structures in an instance acceleration structure
+     * to compose multiple polygon acceleration structures in an instance acceleration structure
      * without the cost of transforming instances. For example, geometry can be divided into
-     * static and dynamic triangle acceleration structures which can be rebuilt and refit
+     * static and dynamic polygon acceleration structures which can be rebuilt and refit
      * independently.
      */
     MPSTransformTypeIdentity = 1
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /**
  * @brief An acceleration structure built over instances of other acceleration structures
@@ -141,7 +141,7 @@
  *
  * See MPSAccelerationStructure for more information
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSInstanceAccelerationStructure : MPSAccelerationStructure
 
 /**
@@ -150,10 +150,10 @@
  * transformation matrix in the transform buffer. All acceleration structures must share a single
  * vertex buffer, optional index buffer, and optional mask buffer, though they may have different
  * offsets within each buffer, and all acceleration structures must share the same acceleration
- * structure group. If a triangle acceleration structure is rebuilt or refit, the instance
+ * structure group. If a polygon acceleration structure is rebuilt or refit, the instance
  * acceleration structure must subsequently be rebuilt or refit.
  */
-@property (nonatomic, retain) NSArray <MPSTriangleAccelerationStructure *> * _Nullable accelerationStructures;
+@property (nonatomic, retain) NSArray <MPSPolygonAccelerationStructure *> * _Nullable accelerationStructures;
 
 /**
  * @brief Buffer containing the 32 bit unsigned integer index into the acceleration structure array
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonAccelerationStructure.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonAccelerationStructure.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonAccelerationStructure.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonAccelerationStructure.h	2019-06-02 01:41:23.000000000 -0400
@@ -0,0 +1,162 @@
+/*!
+ *  @header MPSPolygonAccelerationStructure.h
+ *  @framework MPSRayIntersector
+ *  @description  MPSRayIntersector polygon acceleration structure interface.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSPolygonAccelerationStructure_h
+#define MPSPolygonAccelerationStructure_h
+
+#import <MPSRayIntersector/MPSAccelerationStructure.h>
+#import <MPSRayIntersector/MPSPolygonBuffer.h>
+
+typedef NS_ENUM(NSUInteger, MPSPolygonType) {
+    /**
+     * @brief Triangles with three vertices
+     */
+    MPSPolygonTypeTriangle = 0,
+
+    /**
+     * @brief Quadrilaterals with four vertices
+     */
+    MPSPolygonTypeQuadrilateral = 1,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+/**
+ * @brief An acceleration structure built over polygonal shapes
+ *
+ * @discussion See MPSAccelerationStructure for more information
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSPolygonAccelerationStructure : MPSAccelerationStructure
+
+/**
+ * @brief The type of polygon. Defaults to MPSPolygonTypeTriangle. Changes to this property require
+ * rebuilding the acceleration structure.
+ */
+@property (nonatomic) MPSPolygonType polygonType;
+
+/**
+ * @brief Offset, in bytes, between consecutive vertices in the vertex buffer. Defaults to 0 bytes,
+ * indicating that the vertices are packed according to the natural alignment of the vector_float3
+ * type: 16 bytes.
+ *
+ * @discussion This can be used to skip past any additional per-vertex data which may be stored
+ * alongside the position such as the vertex normal and texture coordinates. Must be a multiple of
+ * 4 bytes, and must be at least 12 bytes. Changes to this property require rebuilding the
+ * acceleration structure.
+ */
+@property (nonatomic) NSUInteger vertexStride;
+
+/**
+ * @brief Index type. Defaults to MPSDataTypeUInt32. Only MPSDataTypeUInt16 and MPSDataTypeUInt32
+ * are supported.
+ */
+@property (nonatomic) MPSDataType indexType;
+
+/**
+ * @brief Vertex buffer containing vertex data encoded as three 32 bit floats per vertex. Note
+ * that by default each vertex is aligned to the alignment of the vector_float3 type: 16 bytes.
+ * This can be changed using the vertexStride property. A vertex buffer must be provided before
+ * the acceleration structure is built.
+ *
+ * When using triangle polygons, degenerate (zero or negative area) triangles are ignored
+ * during acceleration structure construction. This can be used to pad triangle indices if needed.
+ *
+ * Quadrilateral polygons are internally treated as two triangles. If the quadrilateral has
+ * vertices v0, v1, v2, and v3, the two triangles will have vertices v0, v1, v2 and v0, v2, v3.
+ * A quadrilateral may be used to represent a triangle by repeating the last vertex. If the first
+ * triangle is degenerate (zero or negative area), the entire quadrilateral will be ignored. This
+ * can be used to pad quadrilateral indices if needed. All four vertices of a quadrilateral must
+ * be coplanar and the quadrilateral must be convex.
+ *
+ * This is an alias for polygonBuffers[0].vertexBuffer. There must be exactly one polygon buffer
+ * to use this property, or the polygonBuffers property must be nil, in which case an
+ * MPSPolygonBuffer will be created automatically.
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable vertexBuffer;
+
+/**
+ * @brief Offset, in bytes, into the vertex buffer. Defaults to 0 bytes. Must be aligned to 4
+ * bytes.
+ *
+ * This is an alias for polygonBuffers[0].vertexBufferOffset. There must be exactly one polygon
+ * buffer to use this property, or the polygonBuffers property must be nil, in which case an
+ * MPSPolygonBuffer will be created automatically.
+ */
+@property (nonatomic) NSUInteger vertexBufferOffset;
+
+/**
+ * @brief Index buffer containing index data. Each index references a vertex in the vertex buffer.
+ * May be nil.
+ *
+ * This is an alias for polygonBuffers[0].indexBuffer. There must be exactly one polygon buffer
+ * to use this property, or the polygonBuffers property must be nil, in which case an
+ * MPSPolygonBuffer will be created automatically.
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable indexBuffer;
+
+/**
+ * @brief Offset, in bytes, into the index buffer. Defaults to 0 bytes. Must be aligned to a
+ * multiple of the index type. Changes to this property require rebuilding the acceleration
+ * structure.
+ *
+ * This is an alias for polygonBuffers[0].indexBufferOffset. There must be exactly one polygon
+ * buffer to use this property, or the polygonBuffers property must be nil, in which case an
+ * MPSPolygonBuffer will be created automatically.
+ */
+@property (nonatomic) NSUInteger indexBufferOffset;
+
+/**
+ * @brief Mask buffer containing one uint32_t mask per polygon. May be nil. Otherwise, the mask
+ * type must be specified on the MPSRayIntersector with which it is used.
+ *
+ * This is an alias for polygonBuffers[0].maskBuffer. There must be exactly one polygon buffer
+ * to use this property, or the polygonBuffers property must be nil, in which case an
+ * MPSPolygonBuffer will be created automatically.
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable maskBuffer;
+
+/**
+ * @brief Offset, in bytes, into the mask buffer. Defaults to 0 bytes. Must be aligned to 4 bytes.
+ *
+ * This is an alias for polygonBuffers[0].maskBufferOffset. There must be exactly one polygon
+ * buffer to use this property, or the polygonBuffers property must be nil, in which case an
+ * MPSPolygonBuffer will be created automatically.
+ */
+@property (nonatomic) NSUInteger maskBufferOffset;
+
+/**
+ * @brief Number of polygons. Changes to this property require rebuilding the acceleration
+ * structure.
+ *
+ * This is an alias for polygonBuffers[0].polygonCount. There must be exactly one polygon buffer
+ * to use this property, or the polygonBuffers property must be nil, in which case an
+ * MPSPolygonBuffer will be created automatically.
+ */
+@property (nonatomic) NSUInteger polygonCount;
+
+/**
+ * @brief Array of polygon buffers. Each buffer contains a vertex buffer and optional index and
+ * mask buffer for an array of polygons. Changing the length of this array requires rebuilding the
+ * acceleration structure.
+ *
+ * Using more than one MPSPolygonBuffer will reduce performance. It is better to concatenate
+ * these buffers into a single vertex buffer, index buffer, and mask buffer and use a single
+ * MPSPolygonBuffer if possible. This also applies when using an MPSInstanceAccelerationStructure:
+ * each instance or subclass of MPSPolygonAccelerationStructure in an instance hierarchy should use
+ * the same vertex buffer, index buffer, and mask buffer, although each acceleration structure
+ * may use different offsets into these buffers. This allows for the vertex, index, and mask
+ * buffers to be bound directly instead of indirectly through an argument buffer.
+ *
+ * There must be at least one MPSPolygonBuffer. On argument buffer tier 1 devices, there must be
+ * be exactly one MPSPolygonBuffer. Use the argumentBuffersSupport property of the MTLDevice to
+ * check for support.
+ */
+@property (nonatomic, retain) NSArray <MPSPolygonBuffer *> * _Nullable polygonBuffers;
+
+@end
+
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonBuffer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonBuffer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonBuffer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonBuffer.h	2019-06-02 01:41:23.000000000 -0400
@@ -0,0 +1,101 @@
+/*!
+ *  @header MPSPolygonBuffer.h
+ *  @framework MPSRayIntersector
+ *  @description  MPSRayIntersector polygon buffer interface.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSPolygonBuffer_h
+#define MPSPolygonBuffer_h
+
+#import <MPSRayIntersector/MPSAccelerationStructure.h>
+
+/**
+ * @brief A vertex buffer and optional index and mask buffer for a set of polygons
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSPolygonBuffer : NSObject <NSCopying, NSSecureCoding>
+
+/**
+ * @brief Initialize the polygon buffer
+ */
+- (nonnull instancetype)init NS_DESIGNATED_INITIALIZER;
+
+/**
+ * @brief Initialize the polygon buffer with an NSCoder. Buffer properties such as the vertex
+ * buffer, instance buffer, etc. are set to nil. Encode and decode these buffers along with the
+ * polygon buffer instead.
+ */
+- (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder NS_DESIGNATED_INITIALIZER;
+
++ (nonnull instancetype)polygonBuffer;
+
+/**
+ * @brief Create a a copy of this polygon buffer
+ *
+ * @discussion Buffer properties of the polygon buffer such as the vertex buffer, instance, buffer,
+ * etc. are set to nil. Copy these buffers and assign them to the new polygon buffer or reassign
+ * the existing buffers to the new polygon buffer.
+ *
+ * @param zone This parameter is ignored. Memory zones are no longer used by Objective-C.
+ */
+- (nonnull instancetype)copyWithZone:(nullable NSZone *)zone;
+
+/**
+ * @brief Vertex buffer containing vertex data encoded as three 32 bit floats per vertex. Note
+ * that by default each vertex is aligned to the alignment of the vector_float3 type: 16 bytes.
+ * This can be changed using the vertexStride property. A vertex buffer must be provided before
+ * the acceleration structure is built.
+ *
+ * When using triangle polygons, degenerate (zero or negative area) triangles are ignored
+ * during acceleration structure construction. This can be used to pad triangle indices if needed.
+ *
+ * Quadrilateral polygons are internally treated as two triangles. If the quadrilateral has
+ * vertices v0, v1, v2, and v3, the two triangles will have vertices v0, v1, v2 and v0, v2, v3.
+ * A quadrilateral may be used to represent a triangle by repeating the last vertex. If the first
+ * triangle is degenerate (zero or negative area), the entire quadrilateral will be ignored. This
+ * can be used to pad quadrilateral indices if needed. All four vertices of a quadrilateral must
+ * be coplanar and the quadrilateral must be convex.
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable vertexBuffer;
+
+/**
+ * @brief Offset, in bytes, into the vertex buffer. Defaults to 0 bytes. Must be aligned to 4
+ * bytes.
+ */
+@property (nonatomic) NSUInteger vertexBufferOffset;
+
+/**
+ * @brief Index buffer containing index data. Each index references a vertex in the vertex buffer.
+ * May be nil.
+ */
+@property (nonatomic, retain) id <MTLBuffer> _Nullable indexBuffer;
+
+/**
+ * @brief Offset, in bytes, into the index buffer. Defaults to 0 bytes. Must be aligned to a
+ * multiple of the index type. Changes to this property require rebuilding the acceleration
+ * structure.
+ */
+@property (nonatomic) NSUInteger indexBufferOffset;
+
+/**
+ * @brief Mask buffer containing one uint32_t mask per polygon. May be nil. Otherwise, the mask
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
+ * @brief Number of polygons. Changes to this property require rebuilding the acceleration
+ * structure.
+ */
+@property (nonatomic) NSUInteger polygonCount;
+
+@end
+
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h	2019-06-02 01:37:56.000000000 -0400
@@ -0,0 +1,30 @@
+/*!
+ *  @header MPSQuadrilateralAccelerationStructure.h
+ *  @framework MPSRayIntersector
+ *  @description  MPSRayIntersector quadrilateral acceleration structure interface.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSQuadrilateralAccelerationStructure_h
+#define MPSQuadrilateralAccelerationStructure_h
+
+#import <MPSRayIntersector/MPSPolygonAccelerationStructure.h>
+
+/**
+ * @brief An acceleration structure built over quadrilaterals
+ *
+ * @discussion See MPSPolygonAccelerationStructure for more information
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), tvos(13.0))
+@interface MPSQuadrilateralAccelerationStructure : MPSPolygonAccelerationStructure
+
+/**
+ * @brief Number of quads. Changes to this property require rebuilding the acceleration
+ * structure. This is an alias for the polygonCount property.
+ */
+@property (nonatomic) NSUInteger quadrilateralCount;
+
+@end
+
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h	2018-10-19 17:06:04.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h	2019-06-02 01:41:23.000000000 -0400
@@ -17,7 +17,10 @@
 #ifndef __METAL_VERSION__
 #import <MPSRayIntersector/MPSAccelerationStructureGroup.h>
 #import <MPSRayIntersector/MPSTriangleAccelerationStructure.h>
+#import <MPSRayIntersector/MPSQuadrilateralAccelerationStructure.h>
 #import <MPSRayIntersector/MPSInstanceAccelerationStructure.h>
+#import <MPSRayIntersector/MPSSVGF.h>
+#import <MPSRayIntersector/MPSTemporalAA.h>
 
 /**
  * @brief Options for the MPSRayIntersector intersection type property
@@ -35,7 +38,7 @@
      * MPSIntersectionTypeNearest and is well suited to shadow and occlusion rays.
      */
     MPSIntersectionTypeAny = 1,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /**
  * @brief Options for the MPSRayIntersector triangle intersection test type property
@@ -52,29 +55,45 @@
      * than MPSTriangleIntersectionTestTypeDefault.
      */
     MPSTriangleIntersectionTestTypeWatertight = 1,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /**
  * @brief Options for the MPSRayIntersector bounding box intersection test type property
  */
 typedef NS_ENUM(NSUInteger, MPSBoundingBoxIntersectionTestType) {
     /**
-     * @brief Use the default ray/bounding box intersection test
+     * @brief Use the default MPSBoundingBoxIntersectionTestTypeAxisAligned ray/bounding box
+     * intersection test.
+     *
+     * Note: this option was equivalent to MPSBoundingBoxIntersectionTestTypeFast in
+     * macOS 10.14/iOS 12.0. This option was changed in macOS 10.15/iOS 13.0 to handle axis-aligned
+     * rays correctly by default. The old behavior can be restored by explicitly setting the
+     * intersection test type to MPSBoundingBoxIntersectionTestTypeFast on macOS 10.15/iOS 13.0
+     * and above.
      */
     MPSBoundingBoxIntersectionTestTypeDefault = 0,
 
     /**
-     * @brief The default ray/bounding box intersection test can generate false negatives for
+     * @brief This intersection test is potentially slower than
+     * MPSBoundingBoxIntersectionTestTypeFast but does not generate false negatives for
      * axis aligned rays (i.e. rays which have one or more components of their direction set to
      * zero). These rays often do not come up in practice due to perspective projections and
      * randomized ray distributions. However, synthetic ray distributions or orthographic
-     * projections can generate these rays. This intersection test properly reports intersections
-     * between axis aligned rays and bounding boxes, but may be slower than
-     * MPSBoundingBoxIntersectionTestTypeDefault. It may be faster to slightly perturb the ray
-     * direction and use the default intersection test type.
+     * projections can generate these rays. It may be faster to slightly perturb the ray
+     * direction and use the fast intersection test type.
      */
     MPSBoundingBoxIntersectionTestTypeAxisAligned = 1,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+    /**
+     * @brief This intersection test is potentially faster than
+     * MPSBoundingBoxIntersectionTestTypeAxisAligned but can generate false negatives for
+     * axis aligned rays (i.e. rays which have one or more components of their direction set to
+     * zero). These rays often do not come up in practice due to perspective projections and
+     * randomized ray distributions. However, synthetic ray distributions or orthographic
+     * projections can generate these rays.
+     */
+    MPSBoundingBoxIntersectionTestTypeFast MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 2,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /**
  * @brief Options for the MPSRayIntersector ray mask options property
@@ -94,7 +113,7 @@
      * @brief Enable instance masks
      */
     MPSRayMaskOptionInstance = 2,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /**
  * @brief Options for the MPSRayIntersector ray data type property
@@ -114,7 +133,12 @@
      * @brief Use the MPSRayOriginMaxDistanceDirectionMask struct type
      */
     MPSRayDataTypeOriginMaskDirectionMaxDistance = 2,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+    /**
+     * @brief Use the MPSPackedRayOriginDirection struct type
+     */
+    MPSRayDataTypePackedOriginDirection MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 3,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /**
  * @brief Intersection data type options
@@ -144,7 +168,64 @@
      * @brief Use the DistancePrimitiveIndexInstanceIndexCoordinates struct type
      */
     MPSIntersectionDataTypeDistancePrimitiveIndexInstanceIndexCoordinates = 4,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+
+/**
+ * @brief Options for the MPSRayIntersector ray mask operator property
+ */
+typedef NS_ENUM(NSUInteger, MPSRayMaskOperator) {
+    /**
+     * @brief Accept the intersection if (primitive mask & ray mask) != 0.
+     */
+    MPSRayMaskOperatorAnd = 0,
+
+    /**
+     * @brief Accept the intersection if ~(primitive mask & ray mask) != 0.
+     */
+    MPSRayMaskOperatorNotAnd = 1,
+
+    /**
+     * @brief Accept the intersection if (primitive mask | ray mask) != 0.
+     */
+    MPSRayMaskOperatorOr = 2,
+
+    /**
+     * @brief Accept the intersection if ~(primitive mask | ray mask) != 0.
+     */
+    MPSRayMaskOperatorNotOr = 3,
+
+    /**
+     * @brief Accept the intersection if (primitive mask ^ ray mask) != 0. Note that this is
+     * equivalent to the "!=" operator.
+     */
+    MPSRayMaskOperatorXor = 4,
+
+    /**
+     * @brief Accept the intersection if ~(primitive mask ^ ray mask) != 0. Note that this is
+     * equivalent to the "==" operator.
+     */
+    MPSRayMaskOperatorNotXor = 5,
+
+    /**
+     * @brief Accept the intersection if (primitive mask < ray mask) != 0.
+     */
+    MPSRayMaskOperatorLessThan = 6,
+
+    /**
+     * @brief Accept the intersection if (primitive mask <= ray mask) != 0.
+     */
+    MPSRayMaskOperatorLessThanOrEqualTo = 7,
+
+    /**
+     * @brief Accept the intersection if (primitive mask > ray mask) != 0.
+     */
+    MPSRayMaskOperatorGreaterThan = 8,
+
+    /**
+     * @brief Accept the intersection if (primitive mask >= ray mask) != 0.
+     */
+    MPSRayMaskOperatorGreaterThanOrEqualTo = 9,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
 
 /**
  * @class MPSRayIntersector
@@ -496,12 +577,12 @@
  *       MPSKernelOptionsSkipAPIValidation.
  *
  *     - Choose the minimal ray and intersection data types for your use case. Loading and storing
- *       extra values such as ray masks or triangle indices can reduce raytracing performance, so
+ *       extra values such as ray masks or primitive indices can reduce raytracing performance, so
  *       use a simpler data type if they are not needed. For example, camera rays typically have no
  *       need for a maximum distance field, while shadow rays do.
  *
- *     - Use MPSTriangleIntersectionTestTypeAny when possible: this is typically much faster than
- *       MPSTriangleIntersectionTestTypeNearest and can be used when you only need to check for
+ *     - Use MPSIntersectionTestTypeAny when possible: this is typically much faster than
+ *       MPSIntersectionTestTypeNearest and can be used when you only need to check for
  *       binary visibility between two points such as shadow and ambient occlusion rays. Combine
  *       this with MPSRayDataTypeDistance to minimize memory bandwidth usage.
  *
@@ -532,38 +613,41 @@
  * intersection tests from multiple threads result in undefined behavior. Instead, multiple
  * threads should copy or create their own MPSRayIntersectors.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSRayIntersector : MPSKernel <NSSecureCoding, NSCopying>
 
 /**
- * @brief Whether to ignore intersections between rays and back-facing or front-facing triangles.
- * Defaults to MTLCullModeNone.
+ * @brief Whether to ignore intersections between rays and back-facing or front-facing triangles
+ * or quadrilaterals. Defaults to MTLCullModeNone.
  *
- * @discussion A triangle is back-facing if its normal points in the same direction as a ray and
- * front-facing if its normal points in the opposite direction as a ray. If the cull mode is set to
- * MTLCullModeBack, then back-facing triangles which be ignored. If the cull mode is set to
- * MTLCullModeFront, then front-facing triangles will be ignored. Otherwise, if the cull mode is
- * set to MTLCullModeNone, no triangles will be ignored. The front and back faces can be swapped
- * using the frontFacingWinding property.
+ * @discussion A triangle or quadrilateral is back-facing if its normal points in the same
+ * direction as a ray and front-facing if its normal points in the opposite direction as a ray. If
+ * the cull mode is set to MTLCullModeBack, then back-facing triangles and quadrilaterals will be
+ * ignored. If the cull mode is set to MTLCullModeFront, then front-facing triangles and
+ * quadrilaterals will be ignored. Otherwise, if the cull mode is set to MTLCullModeNone, no
+ * triangles or quadrilaterals will be ignored. The front and back faces can be swapped using the
+ * frontFacingWinding property.
  *
  * Backface culling is necessary for some scenes but can reduce raytracing performance.
  */
 @property (nonatomic) MTLCullMode cullMode;
 
 /**
- * @brief Winding order used to determine which direction a triangle's normal points when back face
- * or front face culling is enabled. Defaults to MTLWindingClockwise.
+ * @brief Winding order used to determine which direction a triangle or quadrilateral's normal
+ * points when back face or front face culling is enabled. Defaults to MTLWindingClockwise.
  *
- * @discussion If the front face winding is set to MTLWindingClockwise, the triangle normal is
- * considered to point towards the direction where the vertices are in clockwise order when
- * viewed from that direction. Otherwise, if the front facing winding is set to
- * MTLWindingCounterClockwise, the triangle normal is considered to point in the opposite
- * direction.
+ * @discussion If the front face winding is set to MTLWindingClockwise, the triangle or
+ * quadrilateral normal is considered to point towards the direction where the vertices are in
+ * clockwise order when viewed from that direction. Otherwise, if the front facing winding is set
+ * to MTLWindingCounterClockwise, the triangle or quadrilateral normal is considered to point in
+ * the opposite direction.
  */
 @property (nonatomic) MTLWinding frontFacingWinding;
 
 /**
  * @brief Ray/triangle intersection test type. Defaults to MPSTriangleIntersectionTestTypeDefault.
+ * Quads are broken into two triangles for intersection testing, so this property also applies to
+ * quadrilateral intersections.
  */
 @property (nonatomic) MPSTriangleIntersectionTestType triangleIntersectionTestType;
 
@@ -579,7 +663,8 @@
  * @discussion If MPSRayMaskOptionPrimitive or MPSRayMaskOptionInstance is enabled, each ray and
  * primitive and/or instance is associated with a 32 bit unsigned integer mask. Before checking
  * for intersection between a ray and a primitive or instance, the corresponding masks are
- * logically AND-ed together. If the result is zero, the intersection is skipped.
+ * compared using the ray mask operator defined by the rayMaskOperator property. If the result is
+ * zero, the intersection is skipped.
  *
  * This can be used to make certain primitives or instances invisible to certain rays. For example,
  * objects can be grouped into layers and their visibility can be toggled by modifying the ray
@@ -592,6 +677,12 @@
 @property (nonatomic) MPSRayMaskOptions rayMaskOptions;
 
 /**
+ * @brief The operator to apply to determine whether to accept an intersection between a ray and a
+ * primitive or instance. Defaults to MPSRayMaskOperatorAnd.
+ */
+@property (nonatomic) MPSRayMaskOperator rayMaskOperator MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+/**
  * @brief Offset, in bytes, between consecutive rays in the ray buffer. Defaults to 0, indicating
  * that the rays are packed according to their natural aligned size.
  *
@@ -622,6 +713,18 @@
  */
 @property (nonatomic) MPSIntersectionDataType intersectionDataType;
 
+/**
+ * @brief Ray index data type. Defaults to MPSDataTypeUInt32. Only MPSDataTypeUInt16 and
+ * MPSDataTypeUInt32 are supported.
+ */
+@property (nonatomic) MPSDataType rayIndexDataType MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+/**
+ * @brief Global ray mask. Defaults to 0xFFFFFFFF. This value will be logically AND-ed with the
+ * per-ray mask if the ray data type contains a mask.
+ */
+@property (nonatomic) unsigned int rayMask MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
 - (nonnull instancetype)init NS_UNAVAILABLE;
 
 /**
@@ -728,6 +831,147 @@
                     accelerationStructure:(nonnull MPSAccelerationStructure *)accelerationStructure
                     MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayBuffer:rayBufferOffset:intersectionBuffer:intersectionBufferOffset:rayCountBuffer:rayCountBufferOffset:accelerationStructure:));
 
+/**
+ * @brief Schedule intersection tests between rays and an acceleration structure
+ *
+ * @param commandBuffer            Command buffer to schedule intersection testing in
+ * @param intersectionType         Which type of intersection to test for
+ * @param rayBuffer                Buffer containing rays to intersect against the acceleration
+ *                                 structure. The ray data type is defined by the rayDataType
+ *                                 and rayStride properties.
+ * @param rayBufferOffset          Offset, in bytes, into the ray buffer. Must be a multiple of
+ *                                 the ray stride.
+ * @param rayIndexBuffer           Buffer containing ray indices. Each index references a ray in
+ *                                 the ray buffer. The ray index data type is controlled by the
+ *                                 rayIndexDataType property.
+ * @param rayIndexBufferOffset     Offset, in bytes, into the ray index buffer. Must be a multiple
+ *                                 of the stride of the ray index type.
+ * @param intersectionBuffer       Buffer to store intersection in. Intersections are stored in
+ *                                 the same order as the ray buffer, one intersection per ray.
+ *                                 The intersection data type is defined by the
+ *                                 intersectionDataType and intersectionStride properties.
+ * @param intersectionBufferOffset Offset, in bytes, into the intersection buffer. Must be a
+ *                                 multiple of the intersection stride.
+ * @param rayIndexCount            Number of ray indices
+ * @param accelerationStructure    Acceleration structure to test against
+ */
+- (void)encodeIntersectionToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                         intersectionType:(MPSIntersectionType)intersectionType
+                                rayBuffer:(nonnull id <MTLBuffer>)rayBuffer
+                          rayBufferOffset:(NSUInteger)rayBufferOffset
+                           rayIndexBuffer:(nonnull id <MTLBuffer>)rayIndexBuffer
+                     rayIndexBufferOffset:(NSUInteger)rayIndexBufferOffset
+                       intersectionBuffer:(nonnull id <MTLBuffer>)intersectionBuffer
+                 intersectionBufferOffset:(NSUInteger)intersectionBufferOffset
+                            rayIndexCount:(NSUInteger)rayIndexCount
+                    accelerationStructure:(nonnull MPSAccelerationStructure *)accelerationStructure
+    MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayBuffer:rayBufferOffset:rayIndexBuffer:rayIndexBufferOffset:intersectionBuffer:intersectionBufferOffset:rayIndexCount:accelerationStructure:))
+    MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+/**
+ * @brief Schedule intersection tests between rays and an acceleration structure with a ray count
+ * provided in a buffer
+ *
+ * @param commandBuffer             Command buffer to schedule intersection testing in
+ * @param intersectionType          Which type of intersection to test for
+ * @param rayBuffer                 Buffer containing rays to intersect against the acceleration
+ *                                  structure. The ray data type is defined by the rayDataType
+ *                                  and rayStride properties.
+ * @param rayBufferOffset           Offset, in bytes, into the ray buffer. Must be a multiple of
+ *                                  the ray stride.
+ * @param rayIndexBuffer            Buffer containing ray indices. Each index references a ray in
+ *                                  the ray buffer. The ray index data type is controlled by the
+ *                                  rayIndexDataType property.
+ * @param rayIndexBufferOffset      Offset, in bytes, into the ray index buffer. Must be a multiple
+ *                                  of the stride of the ray index type.
+ * @param intersectionBuffer        Buffer to store intersection in. Intersections are stored in
+ *                                  the same order as the ray buffer, one intersection per ray.
+ *                                  The intersection data type is defined by the
+ *                                  intersectionDataType and intersectionStride properties.
+ * @param intersectionBufferOffset  Offset, in bytes, into the intersection buffer. Must be a
+ *                                  multiple of the intersection stride.
+ * @param rayIndexCountBuffer       Buffer containing number of rays as a 32 bit unsigned integer
+ * @param rayIndexCountBufferOffset Offset, in bytes, into the ray count buffer. Must be a multiple
+ *                                  of 4 bytes.
+ * @param accelerationStructure     Acceleration structure to test against
+ */
+- (void)encodeIntersectionToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                         intersectionType:(MPSIntersectionType)intersectionType
+                                rayBuffer:(nonnull id <MTLBuffer>)rayBuffer
+                          rayBufferOffset:(NSUInteger)rayBufferOffset
+                           rayIndexBuffer:(nonnull id <MTLBuffer>)rayIndexBuffer
+                     rayIndexBufferOffset:(NSUInteger)rayIndexBufferOffset
+                       intersectionBuffer:(nonnull id <MTLBuffer>)intersectionBuffer
+                 intersectionBufferOffset:(NSUInteger)intersectionBufferOffset
+                      rayIndexCountBuffer:(nonnull id <MTLBuffer>)rayIndexCountBuffer
+                rayIndexCountBufferOffset:(NSUInteger)rayIndexCountBufferOffset
+                    accelerationStructure:(nonnull MPSAccelerationStructure *)accelerationStructure
+                    MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayBuffer:rayBufferOffset:rayIndexBuffer:rayIndexBufferOffset:intersectionBuffer:intersectionBufferOffset:rayIndexCountBuffer:rayIndexCountBufferOffset:accelerationStructure:))
+                    MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+/**
+ * @brief Schedule intersection tests between rays and an acceleration structure, where rays and
+ * loaded from a texture and intersections are stored into a texture.
+ *
+ * This is convenient for hybrid rendering applications which produce ray data from a fragment
+ * shader. The ray and intersection texture must be 2D array textures. Ray data must be packed into
+ * consecutive channels and slices of the ray texture. Intersection data will be packed the same
+ * way. The ray and intersection data types are defined by the rayDataType and intersectionDataType
+ * properties. The rayStride and intersectionStride properties are ignored. Channels and slices
+ * beyond the required number are ignored when reading from the ray texture. Channels and slices
+ * beyond the required number are undefined when writing to the intersection texture.
+ *
+ * For example, if the ray data type is MPSRayDataTypeOriginMaskDirectionMaxDistance, the ray
+ * texture must have pixel format MTLPixelFormatRGBA32Float and at least two array slices, packed
+ * as follows:
+ *
+ *     @code
+ *     tex.write(float4(ray.position, as_type<float>(ray.mask)), pixel, 0); // slice 0
+ *     tex.write(float4(ray.direction, ray.maxDistance), pixel, 1);         // slice 1
+ *     @end
+ *
+ * If the intersection data type is MPSIntersectionDataTypeDistance, the intersection texture may
+ * have pixel format MTLPixelFormatR32Float with just a single channel and one array slice, and
+ * should be unpacked as follows:
+ *
+ *     @code
+ *     float distance = tex.read(pixel, 0).x;
+ *     @end
+ *
+ * On the other hand, if the intersection data type is 
+ * MPSIntersectionDistancePrimitiveIndexInstanceIndexCoordinates, the intersection texture must
+ * have pixel format MTLPixelFormatRGBA32Float and at least two slices:
+ *
+ *     @code
+ *     float3 f0 = tex.read(pixel, 0);
+ *
+ *     float distance = f0.x;
+ *     unsigned int primitiveIndex = as_type<unsigned int>(f0.y);
+ *     unsigned int instanceIndex = as_type<unsigned int>(f0.z);
+ *     // w component is padding for this intersection data type
+ *
+ *     float2 coordinates = tex.read(pixel, 1).xy;
+ *     @end
+ *
+ * @param commandBuffer            Command buffer to schedule intersection testing in
+ * @param intersectionType         Which type of intersection to test for
+ * @param rayTexture               A 2D array texture containing rays to intersect against the
+ *                                 acceleration structure. The ray data type is defined by the
+ *                                 rayDataType property.
+ * @param intersectionTexture      Texture to store intersection in. Intersections are stored in
+ *                                 the same position as the ray texture, one intersection per ray.
+ *                                 The intersection data type is defined by the
+ *                                 intersectionDataType property.
+ * @param accelerationStructure    Acceleration structure to test against
+ */
+- (void)encodeIntersectionToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                         intersectionType:(MPSIntersectionType)intersectionType
+                               rayTexture:(nonnull id <MTLTexture>)rayTexture
+                      intersectionTexture:(nonnull id <MTLTexture>)intersectionTexture
+                    accelerationStructure:(nonnull MPSAccelerationStructure *)accelerationStructure
+    MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayTexture:intersectionTexture:accelerationStructure:))
+    MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
 @end
 #endif
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2019-06-01 16:42:14.000000000 -0400
@@ -119,6 +119,26 @@
 } MPSRayOriginDirection;
 
 /**
+ * @brief Represents a 3D ray with an origin and a direction
+ *
+ * @discussion This type is available from the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
+ */
+typedef struct {
+    /**
+     * @brief Ray origin. The intersection test will be skipped if the origin contains NaNs
+     * or infinities.
+     */
+    MPSPackedFloat3 origin;
+
+    /**
+     * @brief Ray direction. Does not need to be normalized. The intersection test will be
+     * skipped if the direction has length zero or contains NaNs or infinities.
+     */
+    MPSPackedFloat3 direction;
+} MPSRayPackedOriginDirection;
+
+/**
  * @brief Represents a 3D ray with an origin, a direction, and an intersection
  * distance range from the origin
  *
@@ -228,7 +248,7 @@
 
 /**
  * @brief Intersection result which contains the distance from the ray origin to the intersection
- * point, the index of the intersected primitive, and the first two barycentric coordinates of
+ * point, the index of the intersected primitive, and the two dimensional parameterization of
  * the intersection point.
  *
  * @discussion This type is available from the Metal Shading Language by including the
@@ -250,9 +270,42 @@
     unsigned int primitiveIndex;
 
     /**
-     * @brief The first two barycentric coordinates U and V of the intersection point. The
-     * third coordinate W = 1 - U - V. Undefined if the ray does not intersect a primitive
-     * or if the intersection type is MPSIntersectionTypeAny.
+     * @brief A two dimensional coordinate representing the intersection point according to the
+     * primitive's parameterization.
+     *
+     * For triangle primitives, these are the first two barycentric coordinates U and V of the
+     * intersection point. The third coordinate W = 1 - U - V. If the triangle has vertices v0, v1,
+     * and v2, the position of the intersection point (and other per-vertex attributes) can be
+     * interpolated as follows:
+     *
+     *     @code
+     *     float3 v_interpolated = U * v0 + V * v1 + W * v2;
+     *     @endcode
+     *
+     * Quadrilateral primitives are treated as two triangles internally. If the quadrilateral has
+     * vertices v0, v1, v2, and v3, the two triangles will have vertices v0, v1, v2 and v0, v2, v3.
+     * The coordinates will still be the first two barycentric coordinates of the intersected
+     * triangle, but they will be subtracted from one for the second triangle. In that case, the
+     * third coordinate W = 1 - U - V will be less than zero. This can be used to interpolate per-
+     * vertex attributes as follows:
+     *
+     *     @code
+     *     float W = 1 - U - V;
+     *     float3 v_interpolated;
+     *
+     *     if (W < 0.0f) {
+     *         U = 1 - U;
+     *         V = 1 - V;
+     *         W = 1 - U - V;
+     *         v_interpolated = U * v0 + V * v2 + W * v3;
+     *     }
+     *     else {
+     *         v_interpolated = U * v0 + V * v1 + W * v2;
+     *     }
+     *     @endcode
+     *
+     * This value is undefined if the ray does not intersect a primitive or if the intersection
+     * type is MPSIntersectionTypeAny.
      */
     vector_float2 coordinates;
 } MPSIntersectionDistancePrimitiveIndexCoordinates;
@@ -290,7 +343,7 @@
 /**
  * @brief Intersection result which contains the distance from the ray origin to the intersection
  * point, the index of the intersected primitive, the index of the intersected instance, and the
- * first two barycentric coordinates of the intersection point.
+ * two dimensional parameterization of the intersection point.
  *
  * @discussion This type is available from the Metal Shading Language by including the
  * MetalPerformanceShaders/MetalPerformanceShaders.h header.
@@ -318,9 +371,42 @@
     unsigned int instanceIndex;
 
     /**
-     * @brief The first two barycentric coordinates U and V of the intersection point. The
-     * third coordinate W = 1 - U - V. Undefined if the ray does not intersect a primitive
-     * or if the intersection type is MPSIntersectionTypeAny.
+     * @brief A two dimensional coordinate representing the intersection point according to the
+     * primitive's parameterization.
+     *
+     * For triangle primitives, these are the first two barycentric coordinates U and V of the
+     * intersection point. The third coordinate W = 1 - U - V. If the triangle has vertices v0, v1,
+     * and v2, the position of the intersection point (and other per-vertex attributes) can be
+     * interpolated as follows:
+     *
+     *     @code
+     *     float3 v_interpolated = U * v0 + V * v1 + W * v2;
+     *     @endcode
+     *
+     * Quadrilateral primitives are treated as two triangles internally. If the quadrilateral has
+     * vertices v0, v1, v2, and v3, the two triangles will have vertices v0, v1, v2 and v0, v2, v3.
+     * The coordinates will still be the first two barycentric coordinates of the intersected
+     * triangle, but they will be subtracted from one for the second triangle. In that case, the
+     * third coordinate W = 1 - U - V will be less than zero. This can be used to interpolate per-
+     * vertex attributes as follows:
+     *
+     *     @code
+     *     float W = 1 - U - V;
+     *     float3 v_interpolated;
+     *
+     *     if (W < 0.0f) {
+     *         U = 1 - U;
+     *         V = 1 - V;
+     *         W = 1 - U - V;
+     *         v_interpolated = U * v0 + V * v2 + W * v3;
+     *     }
+     *     else {
+     *         v_interpolated = U * v0 + V * v1 + W * v2;
+     *     }
+     *     @endcode
+     *
+     * This value is undefined if the ray does not intersect a primitive or if the intersection
+     * type is MPSIntersectionTypeAny.
      */
     vector_float2 coordinates;
 } MPSIntersectionDistancePrimitiveIndexInstanceIndexCoordinates;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h	2019-06-01 16:44:17.000000000 -0400
@@ -0,0 +1,813 @@
+/*!
+ *  @header MPSSVGF.h
+ *  @framework MPSRayIntersector
+ *  @description  MPS noise reduction filter interface.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSSVGF_h
+#define MPSSVGF_h
+
+#import <MPSCore/MPSCoreTypes.h>
+#import <MPSCore/MPSKernel.h>
+
+/**
+ * @brief Controls how samples are weighted over time
+ */
+typedef NS_ENUM(NSUInteger, MPSTemporalWeighting) {
+    /**
+     * @brief Compute an average of all samples. This will fully utilize all samples but may lead
+     * to excessive ghosting artifacts under motion. Therefore, this is best for static images.
+     */
+    MPSTemporalWeightingAverage = 0,
+
+    /**
+     * @brief Compute an exponential moving average by blending linearly between the previous
+     * accumulated samples and the current sample according to the temporalReprojectionBlendFactor
+     * property. This will cause older samples to lose their contribution over time, which will
+     * prevent ghosting artifacts but will also never converge to a stable value. Therefore, this
+     * is best for images with motion.
+     */
+    MPSTemporalWeightingExponentialMovingAverage = 1,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+/**
+ * @brief Reduces noise in images rendered with Monte Carlo ray tracing methods
+ *
+ * @discussion This filter uses temporal reprojection to accumulate samples over time, followed by
+ * an edge-avoiding blur to smooth out the noise. It uses depth and surface normal textures to
+ * detect edges in the image(s) to be denoised. The filter also computes an estimate of the
+ * luminance variance of the accumulated samples for each pixel to reject neighboring pixels whose
+ * luminance is too dissimilar while blurring.
+ *
+ * This filter requires noise-free depth and normal textures, so it is not compatible with
+ * stochastic visibility effects such as depth of field, motion blur, or pixel subsampling. These
+ * effects need to be applied as a post-process instead. Furthermore, because the depth and normal
+ * textures can only represent directly visible geometry, the filter may over-blur reflections.
+ * The use of temporal reprojection may introduce artifacts such as ghosting or streaking, as well
+ * as a temporal lag for changes in luminance such as moving shadows. However, the filter is
+ * relatively fast as it is intended for realtime use. Slower but higher quality filters are
+ * available in the literature.
+ * 
+ * This filter can process up to two images simultaneously assuming they share the same depth and
+ * normal textures. This is typically faster than processing the two images independently because
+ * memory bandwidth spent fetching depth and normal values and ALU time spent computing various
+ * weighting functions can be shared by both images. This is useful if e.g. you want to denoise
+ * direct and indirect lighting terms separately to avoid mixing the two terms. The filter is also
+ * optimized for processing single-channel images for effects such as shadows and ambient
+ * occlusion. Denoising these images can be much faster than denoising a full RGB image, so it may
+ * be useful to separate out these terms and denoise them specifically.
+ *
+ * This filter operates in three stages: temporal reprojection, variance estimation, and finally a
+ * series of edge-avoiding bilateral blurs. The temporal reprojection stage accepts the image to
+ * be denoised for the current frame and the denoised image from the previous frame, the depth and
+ * normal textures from the current and previous frame and, finally, a motion vector texture. It
+ * uses the motion vector texture to look up the accumulated samples from the previous frame. It
+ * then compares the depth and normals to determine if those samples are consistent with the
+ * current frame. If so, the previous frame is blended with the current frame. This stage also
+ * accumulates the first and second moments of the sample luminance which is used to compute the
+ * luminance variance in the next stage.
+ *
+ * The variance estimation stage computes an estimate of the variance of the luminance of the
+ * accumulated samples for each pixel. This stage may fall back to a spatial estimate if not enough
+ * samples have been accumulated. The luminance variance is used in the final stage to reject
+ * outlying neighboring pixels while blurring to avoid blurring across luminance discontinuities
+ * such as shadow boundaries.
+ *
+ * The final stage performs consecutive edge-avoiding bilateral blurs to smooth out noise in the
+ * image. The blurs are dilated with increasing power of two step distances starting from 1,
+ * which cheaply approximates a very large radius bilateral blur. Each iteration blurs both the
+ * input image and the variance image as variance is reduced after each iteration. It is
+ * recommended that the output of the first iteration be used as the input to the next frame's
+ * reprojection stage to further reduce noise.
+ *
+ * Tips:
+ *
+ * - It may be helpful to further divide out texture details such as surface albedo before
+ *   denoising to avoid blurring texture detail and to preserve any careful texture filtering that
+ *   may have been performed. The albedo can be reapplied after denoising.
+ * - High frequency geometry and normal maps may cause excessive disocclusions during reprojection
+ *   manifesting as noise.
+ * - Jittering sample positions from frame to frame for temporal antialiasing may also cause
+ *   disocclusions. However, this can be partially hidden by the temporal antialiasing algorithm
+ *   itself.
+ * - This kernel, like many convolutions, requires quite a bit of bandwidth. Use the texture pixel
+ *   formats with the smallest number of bits-per-pixel and the lowest resolution possible for the
+ *   required quality level. Lower resolution images can be combined with a bilateral upsampling
+ *   filter, especially if the image being denoised is mostly low frequency lighting or ambient
+ *   occlusion.
+ * - The increasing dilation during the bilateral blurring stage can introduce ringing artifacts
+ *   around geometric discontinuities. These can be partially hidden at the cost of potentially
+ *   increased noise by reducing the bilateral blur's sigma value slightly after each iteration.
+ * - Use lower precision pixel formats if possible to reduce memory bandwidth.
+ *
+ * Refer to "Spatiotemporal Variance-Guided Filtering: Real-Time Reconstruction for Path-Traced
+ * Global Illumination" for more information.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSSVGF : MPSKernel <NSSecureCoding, NSCopying>
+
+/**
+ * @brief Controls how samples' depths are compared during reprojection, variance estimation, and
+ * bilateral filtering. The final weight is given by exp(-abs(Z1 - Z2) / depthWeight). Must be
+ * greater than zero. Defaults to 1.0.
+ */
+@property (nonatomic) float depthWeight;
+
+/**
+ * @brief Controls how samples' normals are compared during reprojection, variance estimation, and
+ * bilateral filtering. The final weight is given by pow(max(dot(N1, N2)), normalWeight). Must be
+ * greater than or equal to zero. Defaults to 128.
+ */
+@property (nonatomic) float normalWeight;
+
+/**
+ * @brief Controls how samples' luminance values are compared during bilateral filtering. The final
+ * weight is given by exp(-abs(L1 - L2) / (luminanceWeight * luminanceVariance + EPSILON)). Must be
+ * greater than or equal to zero. Defaults to 4.
+ */
+@property (nonatomic) float luminanceWeight;
+
+/**
+ * @brief How to weight samples during temporal reprojection. Defaults to
+ * MPSTemporalWeightingAverage.
+ */
+@property (nonatomic) MPSTemporalWeighting temporalWeighting;
+
+/**
+ * @brief When using MPSTemporalWeightingExponentialMovingAverage, how much to blend
+ * the current frame with the previous frame during reprojection. The final value is given by
+ * current * temporalReprojectionBlendFactor + previous * (1 - temporalReprojectionBlendFactor).
+ * Must be between zero and one, inclusive. Defaults to 0.2.
+ */
+@property (nonatomic) float temporalReprojectionBlendFactor;
+
+/**
+ * @brief During reprojection, minimum combined depth and normal weight needed to consider a pixel
+ * from the previous frame consistent with a pixel from the current frame. Must be greater than or
+ * equal to zero. Defaults to 0.01.
+ */
+@property (nonatomic) float reprojectionThreshold;
+
+/**
+ * @brief The minimum number of frames which must be accumulated before variance can be computed
+ * directly from the accumulated luminance moments. If enough frames have not been accumulated,
+ * variance will be estimated with a spatial filter instead. Defaults to 4.
+ */
+@property (nonatomic) NSUInteger minimumFramesForVarianceEstimation;
+
+/**
+ * @brief The radius of the spatial filter used when not enough frames have been accumulated to
+ * compute variance from accumulated luminance moments. Defaults to 3 resulting in a 7x7 filter.
+ */
+@property (nonatomic) NSUInteger varianceEstimationRadius;
+
+/**
+ * @brief The sigma value of the Gaussian function used by the spatial filter used when not enough
+ * frames have been accumulated to compute variance from accumulated luminance moments. Must be
+ * greater than zero. Defaults to 2.0.
+ */
+@property (nonatomic) float varianceEstimationSigma;
+
+/**
+ * @brief The sigma value of the Gaussian function used by the variance pre-filter of the
+ * bilateral filter. Must be greater than zero. Defaults to 1.33.
+ */
+@property (nonatomic) float variancePrefilterSigma;
+
+/**
+ * @brief The radius of the variance pre-filter of the bilateral filter. Defaults to 1 resulting in
+ * a 3x3 filter.
+ */
+@property (nonatomic) NSUInteger variancePrefilterRadius;
+
+/**
+ * @brief The sigma value of the Gaussian function used by the bilateral filter. Must be greater
+ * than zero. Defaults to 1.2.
+ */
+@property (nonatomic) float bilateralFilterSigma;
+
+/**
+ * @brief The radius of the bilateral filter. Defaults to 2 resulting in a 5x5 filter.
+ */
+@property (nonatomic) NSUInteger bilateralFilterRadius;
+
+/**
+ * @brief The number of channels to filter in the source image. Must be at least one and at most
+ * three. Defaults to 3.
+ */
+@property (nonatomic) NSUInteger channelCount;
+
+/**
+ * @brief The number of channels to filter in the second source image. Must be at least one and at
+ * most three. Defaults to 3.
+ */
+@property (nonatomic) NSUInteger channelCount2;
+
+- (nonnull instancetype)initWithDevice:(nonnull id <MTLDevice>)device NS_DESIGNATED_INITIALIZER;
+
+- (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>)device NS_DESIGNATED_INITIALIZER;
+
+- (nonnull instancetype)copyWithZone:(nullable NSZone *)zone
+                              device:(nullable id <MTLDevice>)device;
+
+- (void)encodeWithCoder:(NSCoder * __nonnull)coder;
+
+/**
+ * @brief Encode reprojection into a command buffer
+ *
+ * @discussion Normal and depth values from the previous frame will be compared with normal and
+ * depth values from the current frame to determine if they are similar enough to reproject into
+ * the current frame. These values are weighted by the depthWeight and normalWeight properties.
+ * If the combined weight exceeds the reprojectionThreshold property's value, the previous frame
+ * will be blended with the current frame according to the temporalWeighting and
+ * temporalReprojectionBlendFactor properties.
+ *
+ * The reprojection kernel can operate on two sets of source and destination textures
+ * simultaneously to share costs such as loading depth and normal values from memory, computing
+ * various weights, etc. The second set of textures may be nil. The two images are assumed to share
+ * the same depth and normal values.
+ *
+ * The number of channels in the source image(s), previous frame's image(s), and destination
+ * image(s) are given by the channelCount and channelCount2 properties. These images must have at
+ * least as many channels as given by these properties. Channels beyond the required number are
+ * ignored when reading from source images and set to zero when writing to the destination images,
+ * except the alpha channel which will be set to one if present. The previous frame's image will
+ * be ignored on the first frame.
+ *
+ * The source and destination luminance moments textures must be at least two-channel textures,
+ * which will be set to the accumulated first and second moments of luminance. Channels beyond the
+ * first two will be ignored when reading from the previous frame's texture and set to zero when
+ * writing to the destination texture. The previous frame's luminance moments will be ignored on
+ * the first frame.
+ *
+ * The frame count textures track the number of accumulated frames and must be at least R32Uint
+ * textures. The remaining channels will be ignored when reading from the source texture and set to
+ * zero when writing to the destination texture, if present. The previous frame count texture must
+ * be cleared to zero on the first frame or to reset the accumulated images to the current frame's
+ * image.
+ *
+ * The motion vector texture must be at least a two channel texture representing how many texels
+ * each texel in the source image(s) have moved since the previous frame. The remaining channels
+ * will be ignored if present. This texture may be nil, in which case the motion vector is assumed
+ * to be zero, which is suitable for static images.
+ *
+ * The depth/normal texture must contain the depth and normal values for directly visible geometry
+ * for the current frame for each pixel. These values are packed into a four channel texture to
+ * reduce the number of texture sampling instructions required to load them. The first channel must
+ * store the depth value from zero to infinity. The normals must be stored in the last three
+ * channels as the three signed X, Y, and z components each between negative one and one. 
+ * The depth and normal values are not required if the motion vector texture is nil.
+ *
+ * The destination texture, destination luminance moments texture, and destination frame count
+ * texture are used by subsequent stages of the denoising filter. The destination frame count
+ * texture is also used as the source frame count texture the reprojection kernel in the next
+ * frame.
+ *
+ * @param commandBuffer                       Command buffer to encode into
+ * @param sourceTexture                       Current frame to denoise
+ * @param previousTexture                     Previous denoised frame to reproject into current
+ *                                            frame
+ * @param destinationTexture                  Output blended image
+ * @param previousLuminanceMomentsTexture     Previous accumulated luminance moments image
+ * @param destinationLuminanceMomentsTexture  Output accumulated luminance moments image
+ * @param previousFrameCountTexture           The number of frames accumulated in the previous
+ *                                            source image
+ * @param destinationFrameCountTexture        The number of frames accumulated in the destination
+ *                                            texture(s) including the current frame
+ * @param motionVectorTexture                 Motion vector texture
+ * @param depthNormalTexture                  The depth and normal values for the current frame
+ * @param previousDepthNormalTexture          The depth and normal values for the previous frame
+ */
+- (void)encodeReprojectionToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                            sourceTexture:(nonnull id <MTLTexture>)sourceTexture
+                          previousTexture:(nonnull id <MTLTexture>)previousTexture
+                       destinationTexture:(nonnull id <MTLTexture>)destinationTexture
+          previousLuminanceMomentsTexture:(nonnull id <MTLTexture>)previousLuminanceMomentsTexture
+       destinationLuminanceMomentsTexture:(nonnull id <MTLTexture>)destinationLuminanceMomentsTexture
+                previousFrameCountTexture:(nonnull id <MTLTexture>)previousFrameCountTexture
+             destinationFrameCountTexture:(nonnull id <MTLTexture>)destinationFrameCountTexture
+                      motionVectorTexture:(nullable id <MTLTexture>)motionVectorTexture
+                       depthNormalTexture:(nullable id <MTLTexture>)depthNormalTexture
+               previousDepthNormalTexture:(nullable id <MTLTexture>)previousDepthNormalTexture;
+
+/**
+ * @brief Encode reprojection into a command buffer
+ *
+ * @discussion Normal and depth values from the previous frame will be compared with normal and
+ * depth values from the current frame to determine if they are similar enough to reproject into
+ * the current frame. These values are weighted by the depthWeight and normalWeight properties.
+ * If the combined weight exceeds the reprojectionThreshold property's value, the previous frame
+ * will be blended with the current frame according to the temporalWeighting and
+ * temporalReprojectionBlendFactor properties.
+ *
+ * The reprojection kernel can operate on two sets of source and destination textures
+ * simultaneously to share costs such as loading depth and normal values from memory, computing
+ * various weights, etc. The second set of textures may be nil. The two images are assumed to share
+ * the same depth and normal values.
+ *
+ * The number of channels in the source image(s), previous frame's image(s), and destination
+ * image(s) are given by the channelCount and channelCount2 properties. These images must have at
+ * least as many channels as given by these properties. Channels beyond the required number are
+ * ignored when reading from source images and set to zero when writing to the destination images,
+ * except the alpha channel which will be set to one if present. The previous frame's image will
+ * be ignored on the first frame.
+ *
+ * The source and destination luminance moments textures must be at least two-channel textures,
+ * which will be set to the accumulated first and second moments of luminance. Channels beyond the
+ * first two will be ignored when reading from the previous frame's texture and set to zero when
+ * writing to the destination texture. The previous frame's luminance moments will be ignored on
+ * the first frame.
+ *
+ * The frame count textures track the number of accumulated frames and must be at least R32Uint
+ * textures. The remaining channels will be ignored when reading from the source texture and set to
+ * zero when writing to the destination texture, if present. The previous frame count texture must
+ * be cleared to zero on the first frame or to reset the accumulated images to the current frame's
+ * image.
+ *
+ * The motion vector texture must be at least a two channel texture representing how many texels
+ * each texel in the source image(s) have moved since the previous frame. The remaining channels
+ * will be ignored if present. This texture may be nil, in which case the motion vector is assumed
+ * to be zero, which is suitable for static images.
+ *
+ * The depth/normal texture must contain the depth and normal values for directly visible geometry
+ * for the current frame for each pixel. These values are packed into a four channel texture to
+ * reduce the number of texture sampling instructions required to load them. The first channel must
+ * store the depth value from zero to infinity. The normals must be stored in the last three
+ * channels as the three signed X, Y, and z components each between negative one and one. 
+ * The depth and normal values are not required if the motion vector texture is nil.
+ *
+ * The destination texture, destination luminance moments texture, and destination frame count
+ * texture are used by subsequent stages of the denoising filter. The destination frame count
+ * texture is also used as the source frame count texture the reprojection kernel in the next
+ * frame.
+ *
+ * @param commandBuffer                       Command buffer to encode into
+ * @param sourceTexture                       Current frame to denoise
+ * @param previousTexture                     Previous denoised frame to reproject into current
+ *                                            frame
+ * @param destinationTexture                  Output blended image
+ * @param previousLuminanceMomentsTexture     Previous accumulated luminance moments image
+ * @param destinationLuminanceMomentsTexture  Output accumulated luminance moments image
+ * @param sourceTexture2                      Second source image
+ * @param previousTexture2                    Second previous image
+ * @param destinationTexture2                 Second destination image
+ * @param previousLuminanceMomentsTexture2    Second previous luminance moments texture
+ * @param destinationLuminanceMomentsTexture2 Second destination luminance moments texture
+ * @param previousFrameCountTexture           The number of frames accumulated in the previous
+ *                                            source image
+ * @param destinationFrameCountTexture        The number of frames accumulated in the destination
+ *                                            texture(s) including the current frame
+ * @param motionVectorTexture                 Motion vector texture
+ * @param depthNormalTexture                  The depth and normal values for the current frame
+ * @param previousDepthNormalTexture          The depth and normal values for the previous frame
+ */
+- (void)encodeReprojectionToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                            sourceTexture:(nonnull id <MTLTexture>)sourceTexture
+                          previousTexture:(nonnull id <MTLTexture>)previousTexture
+                       destinationTexture:(nonnull id <MTLTexture>)destinationTexture
+          previousLuminanceMomentsTexture:(nonnull id <MTLTexture>)previousLuminanceMomentsTexture
+       destinationLuminanceMomentsTexture:(nonnull id <MTLTexture>)destinationLuminanceMomentsTexture
+                           sourceTexture2:(nullable id <MTLTexture>)sourceTexture2
+                         previousTexture2:(nullable id <MTLTexture>)previousTexture2
+                      destinationTexture2:(nullable id <MTLTexture>)destinationTexture2
+         previousLuminanceMomentsTexture2:(nullable id <MTLTexture>)previousLuminanceMomentsTexture2
+      destinationLuminanceMomentsTexture2:(nullable id <MTLTexture>)destinationLuminanceMomentsTexture2
+                previousFrameCountTexture:(nonnull id <MTLTexture>)previousFrameCountTexture
+             destinationFrameCountTexture:(nonnull id <MTLTexture>)destinationFrameCountTexture
+                      motionVectorTexture:(nullable id <MTLTexture>)motionVectorTexture
+                       depthNormalTexture:(nullable id <MTLTexture>)depthNormalTexture
+               previousDepthNormalTexture:(nullable id <MTLTexture>)previousDepthNormalTexture;
+
+/**
+ * @brief Encode variance estimation into a command buffer
+ *
+ * @discussion Variance is computed from the accumulated first and second luminance moments. If the
+ * number of accumulated frames is below the minimumFramesForVarianceEstimation property, the
+ * luminance variance will be computed using a spatial estimate instead. The spatial estimate is
+ * computed using a bilateral filter with radius given by the varianceEstimationRadius property.
+ * Neighboring samples will be weighted according to a gaussian function with sigma given by the
+ * varianceEstimationSigma property. Normal and depth values from neighboring pixels will be
+ * compared with depth and normal values of the center pixel to determine if they are similar
+ * enough to include in the spatial blur. These values are weighted by the depthWeight and
+ * normalWeight properties.
+ *
+ * The variance kernel can operate on two sets of source and destination textures
+ * simultaneously to share costs such as loading depth and normal values from memory, computing
+ * various weights, etc. The second set of textures may be nil. The two images are assumed to share
+ * the same depth and normal values.
+ *
+ * The reprojected source texture, luminance moments texture and frame count texture are computed
+ * by the reprojection kernel.
+ *
+ * The computed variance will be stored in the last channel of the destination image, while the
+ * source image will be copied into the previous channels, to reduce the number of texture sample
+ * instructured required by the bilateral filter in the final stage of the denoising kernel. The
+ * number of channels in the source image(s) are given by the channelCount and channelCount2
+ * properties. Therefore, the destination image(s) must have at least channelCount + 1 and
+ * channelCount2 + 1 channels and the source image(s) must have at least channelCount and
+ * channelCount2 channels. Channels beyond the required number are ignored when reading from
+ * source textures and set to zero when writing to destination textures.
+ *
+ * The depth/normal texture must contain the depth and normal values for directly visible geometry
+ * for the current frame for each pixel. These values are packed into a four channel texture to
+ * reduce the number of texture sampling instructions required to load them. The first channel must
+ * store the depth value from zero to infinity. The normals must be stored in the last three
+ * channels as the three signed X, Y, and z components each between negative one and one.
+ * If the minimumFramesForVarianceEstimation property is less than or equal to one, variance will
+ * be estimated directly from the accumulated luminance moments so the depth/normal texture may be
+ * nil.
+ *
+ * @param commandBuffer            Command buffer to encode into
+ * @param sourceTexture            Current reprojected frame to denoise
+ * @param luminanceMomentsTexture  Luminance moments texture
+ * @param destinationTexture       Output packed color and variance image
+ * @param frameCountTexture        Number of frames accumulated into the source image
+ * @param depthNormalTexture       The depth and normal values for the current frame
+ */
+- (void)encodeVarianceEstimationToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                                  sourceTexture:(nonnull id <MTLTexture>)sourceTexture
+                        luminanceMomentsTexture:(nonnull id <MTLTexture>)luminanceMomentsTexture
+                             destinationTexture:(nonnull id <MTLTexture>)destinationTexture
+                              frameCountTexture:(nonnull id <MTLTexture>)frameCountTexture
+                             depthNormalTexture:(nullable id <MTLTexture>)depthNormalTexture;
+
+/**
+ * @brief Encode variance estimation into a command buffer
+ *
+ * @discussion Variance is computed from the accumulated first and second luminance moments. If the
+ * number of accumulated frames is below the minimumFramesForVarianceEstimation property, the
+ * luminance variance will be computed using a spatial estimate instead. The spatial estimate is
+ * computed using a bilateral filter with radius given by the varianceEstimationRadius property.
+ * Neighboring samples will be weighted according to a gaussian function with sigma given by the
+ * varianceEstimationSigma property. Normal and depth values from neighboring pixels will be
+ * compared with depth and normal values of the center pixel to determine if they are similar
+ * enough to include in the spatial blur. These values are weighted by the depthWeight and
+ * normalWeight properties.
+ *
+ * The variance kernel can operate on two sets of source and destination textures
+ * simultaneously to share costs such as loading depth and normal values from memory, computing
+ * various weights, etc. The second set of textures may be nil. The two images are assumed to share
+ * the same depth and normal values.
+ *
+ * The reprojected source texture, luminance moments texture and frame count texture are computed
+ * by the reprojection kernel.
+ *
+ * The computed variance will be stored in the last channel of the destination image, while the
+ * source image will be copied into the previous channels, to reduce the number of texture sample
+ * instructured required by the bilateral filter in the final stage of the denoising kernel. The
+ * number of channels in the source image(s) are given by the channelCount and channelCount2
+ * properties. Therefore, the destination image(s) must have at least channelCount + 1 and
+ * channelCount2 + 1 channels and the source image(s) must have at least channelCount and
+ * channelCount2 channels. Channels beyond the required number are ignored when reading from
+ * source textures and set to zero when writing to destination textures.
+ *
+ * The depth/normal texture must contain the depth and normal values for directly visible geometry
+ * for the current frame for each pixel. These values are packed into a four channel texture to
+ * reduce the number of texture sampling instructions required to load them. The first channel must
+ * store the depth value from zero to infinity. The normals must be stored in the last three
+ * channels as the three signed X, Y, and z components each between negative one and one.
+ * If the minimumFramesForVarianceEstimation property is less than or equal to one, variance will
+ * be estimated directly from the accumulated luminance moments so the depth/normal texture may be
+ * nil.
+ *
+ * @param commandBuffer            Command buffer to encode into
+ * @param sourceTexture            Current reprojected frame to denoise
+ * @param luminanceMomentsTexture  Luminance moments texture
+ * @param destinationTexture       Output packed color and variance image
+ * @param sourceTexture2           Second source image
+ * @param luminanceMomentsTexture2 Second luminance moments image
+ * @param destinationTexture2      Second destination image
+ * @param frameCountTexture        Number of frames accumulated into the source image
+ * @param depthNormalTexture       The depth and normal values for the current frame
+ */
+- (void)encodeVarianceEstimationToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                                  sourceTexture:(nonnull id <MTLTexture>)sourceTexture
+                        luminanceMomentsTexture:(nonnull id <MTLTexture>)luminanceMomentsTexture
+                             destinationTexture:(nonnull id <MTLTexture>)destinationTexture
+                                 sourceTexture2:(nullable id <MTLTexture>)sourceTexture2
+                       luminanceMomentsTexture2:(nullable id <MTLTexture>)luminanceMomentsTexture2
+                            destinationTexture2:(nullable id <MTLTexture>)destinationTexture2
+                              frameCountTexture:(nonnull id <MTLTexture>)frameCountTexture
+                             depthNormalTexture:(nullable id <MTLTexture>)depthNormalTexture;
+
+/**
+ * @brief Encode bilateral filter into a command buffer
+ *
+ * @discussion Performs an edge avoiding blur with radius given by the bilateraFilterRadius
+ * property with sampling weighted by a Gaussian filter with sigma given by the bilteralFilterSigma
+ * property. Normal and depth values from neighboring pixels will be compared with depth and normal
+ * values of the center pixel to determine if they are similar enough to include in the blur. These
+ * values are weighted by the depthWeight, normalWeight, and luminanceWeight properties.
+ *
+ * Before the variance values are used for luminance weighting, the variance is prefiltered with a
+ * small Gaussian blur with radius given by the variancePrefilterRadius property and sigma given by
+ * the variancePrefilterSigma property.
+ *
+ * This kernel should be run multiple times with a step distance of pow(2, i), starting with i = 0.
+ * It is recommended that the output of the first iteration be used as the image to be reprojected
+ * in the next frame. Then several more iterations should be run to compute the denoised image for
+ * the current frame. 5 total iterations is reasonable.
+ *
+ * The bilateral filter can operate on two sets of source and destination textures simultaneously
+ * to share costs such as loading depth and normal values from memory, computing various weights,
+ * etc. The second set of textures may be nil. The two images are assumed to share the same normal
+ * and depth values.
+ *
+ * The number of channels to filter in the source image(s) are given by the channelCount and
+ * channelCount2 properties. Furthermore, the luminance variance is packed into the final channel
+ * of the source image(s) to reduce the number of texture sample instructions required. The
+ * filtered color and variance values are packed the same way in the destination image(s).
+ * Therefore, the source and destination images must have at least channelCount + 1 and
+ * channelCount2 + 1 channels. Channels beyond the required number are ignored when reading from
+ * source images and set to zero when writing to destination images. The source image should be
+ * produced by either the variance estimation kernel or a previous iteration of the bilateral
+ * filter.
+ *
+ * The depth/normal texture must contain the depth and normal values for directly visible geometry
+ * for the current frame for each pixel. These values are packed into a four channel texture to
+ * reduce the number of texture sampling instructions required to load them. The first channel must
+ * store the depth value from zero to infinity. The normals must be stored in the last three
+ * channels as the three signed X, Y, and z components each between negative one and one. 
+ *
+ * @param commandBuffer       Command buffer to encode into
+ * @param stepDistance        Number of pixels to skip between samples
+ * @param sourceTexture       Source packed color and variance texture
+ * @param destinationTexture  Destination packed color and variance texture
+ * @param depthNormalTexture  The depth and normal values for the current frame
+ */
+- (void)encodeBilateralFilterToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                                stepDistance:(NSUInteger)stepDistance
+                               sourceTexture:(nonnull id <MTLTexture>)sourceTexture
+                          destinationTexture:(nonnull id <MTLTexture>)destinationTexture
+                          depthNormalTexture:(nonnull id <MTLTexture>)depthNormalTexture;
+
+/**
+ * @brief Encode bilateral filter into a command buffer
+ *
+ * @discussion Performs an edge avoiding blur with radius given by the bilateraFilterRadius
+ * property with sampling weighted by a Gaussian filter with sigma given by the bilteralFilterSigma
+ * property. Normal and depth values from neighboring pixels will be compared with depth and normal
+ * values of the center pixel to determine if they are similar enough to include in the blur. These
+ * values are weighted by the depthWeight, normalWeight, and luminanceWeight properties.
+ *
+ * Before the variance values are used for luminance weighting, the variance is prefiltered with a
+ * small Gaussian blur with radius given by the variancePrefilterRadius property and sigma given by
+ * the variancePrefilterSigma property.
+ *
+ * This kernel should be run multiple times with a step distance of pow(2, i), starting with i = 0.
+ * It is recommended that the output of the first iteration be used as the image to be reprojected
+ * in the next frame. Then several more iterations should be run to compute the denoised image for
+ * the current frame. 5 total iterations is reasonable.
+ *
+ * The bilateral filter can operate on two sets of source and destination textures simultaneously
+ * to share costs such as loading depth and normal values from memory, computing various weights,
+ * etc. The second set of textures may be nil. The two images are assumed to share the same normal
+ * and depth values.
+ *
+ * The number of channels to filter in the source image(s) are given by the channelCount and
+ * channelCount2 properties. Furthermore, the luminance variance is packed into the final channel
+ * of the source image(s) to reduce the number of texture sample instructions required. The
+ * filtered color and variance values are packed the same way in the destination image(s).
+ * Therefore, the source and destination images must have at least channelCount + 1 and
+ * channelCount2 + 1 channels. Channels beyond the required number are ignored when reading from
+ * source images and set to zero when writing to destination images. The source image should be
+ * produced by either the variance estimation kernel or a previous iteration of the bilateral
+ * filter.
+ *
+ * The depth/normal texture must contain the depth and normal values for directly visible geometry
+ * for the current frame for each pixel. These values are packed into a four channel texture to
+ * reduce the number of texture sampling instructions required to load them. The first channel must
+ * store the depth value from zero to infinity. The normals must be stored in the last three
+ * channels as the three signed X, Y, and z components each between negative one and one. 
+ *
+ * @param commandBuffer       Command buffer to encode into
+ * @param stepDistance        Number of pixels to skip between samples
+ * @param sourceTexture       Source packed color and variance texture
+ * @param destinationTexture  Destination packed color and variance texture
+ * @param sourceTexture2      Second source image
+ * @param destinationTexture2 Second destination image
+ * @param depthNormalTexture  The depth and normal values for the current frame
+ */
+- (void)encodeBilateralFilterToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                                stepDistance:(NSUInteger)stepDistance
+                               sourceTexture:(nonnull id <MTLTexture>)sourceTexture
+                          destinationTexture:(nonnull id <MTLTexture>)destinationTexture
+                              sourceTexture2:(nullable id <MTLTexture>)sourceTexture2
+                         destinationTexture2:(nullable id <MTLTexture>)destinationTexture2
+                          depthNormalTexture:(nonnull id <MTLTexture>)depthNormalTexture;
+
+@end
+
+/**
+ * @brief Protocol dictating how texture allocator objects should operate so that they can be used
+ * by an MPSSVGFDenoiser object to allocate and reuse intermediate and output textures during the
+ * denoising process.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@protocol MPSSVGFTextureAllocator <NSObject>
+
+/**
+ * @brief Returns an autoreleased Metal 2D texture with a matching pixel format, width, and height.
+ */
+- (nullable id <MTLTexture>)textureWithPixelFormat:(MTLPixelFormat)pixelFormat
+                                             width:(NSUInteger)width
+                                            height:(NSUInteger)height;
+
+/**
+ * @brief Return a texture to the allocator. The allocator operate in such a way as to reduce the
+ * allocation cost should another texture be requested with the same width, height, and pixel
+ * format.
+ */
+- (void)returnTexture:(nonnull id <MTLTexture>)texture;
+
+@end
+
+/**
+ * @brief A default implementation of the MPSSVGFTextureAllocator protocol. Maintains a cache of
+ * textures which is checked first when a texture is requested. If there is no suitable texture in
+ * the cache, allocates a texture directly from the Metal device.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSSVGFDefaultTextureAllocator : NSObject <MPSSVGFTextureAllocator>
+
+/**
+ * @brief Metal device this object was allocated from
+ */
+@property (nonatomic, readonly) id <MTLDevice> _Nonnull device;
+
+/**
+ * @brief The number of textures which have been allocated from this allocator
+ */
+@property (nonatomic, readonly) NSUInteger allocatedTextureCount;
+
+/**
+ * @brief Initialize the MPSSVGFDefaultTextureAllocator with a Metal device
+ */
+- (nonnull instancetype)initWithDevice:(nonnull id <MTLDevice>)device;
+
+- (nullable id <MTLTexture>)textureWithPixelFormat:(MTLPixelFormat)pixelFormat
+                                             width:(NSUInteger)width
+                                            height:(NSUInteger)height;
+
+- (void)returnTexture:(nonnull id <MTLTexture>)texture;
+
+/**
+ * @brief Remove all textures from the cache
+ */
+- (void)reset;
+
+@end
+
+/**
+ * @brief A convenience object which uses an MPSSVGF object to manage the denoising process
+ *
+ * @discussion The MPSSVGF object can also be used directly to customize the denoising process.
+ * This object keeps track of auxilary textures used by the MPSSVGF object, manages a temporal
+ * history, and encodes the entire denoising process into a command buffer.
+ *
+ * To use this class, first create and customize an MPSSVGF object. This object allows you to tweak
+ * various aspect of the denoising process such as temporal reprojection and bilateral blur settings.
+ * Then create a texture allocator object which will allocate temporary textures during denoising.
+ * This can either be an object conforming to the MPSSVGFTextureAllocator protocol or an instance of
+ * the MPSSVGFDefaultTextureAllocator class. Next, create an MPSSVGFDenoiser object. To perform
+ * denoising, assign inputs textures to the denoiser object's properties and call
+ * encodeToCommandBuffer:. Finally, read the output from the destinationTexture property. Note that
+ * this class can denoise up to two independent textures simultaneously, e.g. specular and diffuse,
+ * direct and indirect lighting, shadows and AO, etc.
+ *
+ *     @code
+ *     MPSSVGF *svgf = [[MPSSVGF alloc] initWithDevice:device];
+ *
+ *     // configure svgf properties
+ *
+ *     MPSSVGFDefaultTextureAllocator *allocator =
+ *         [[MPSSVGFDefaultTextureAllocator alloc] initWithDevice:device];
+ *
+ *     MPSSVGFDenoiser *denoiser = [[MPSSVGFDenoiser alloc] initWithSVGF:svgf
+ *                                                      textureAllocator:allocator];
+ *
+ *     // configure denoiser properties
+ *
+ *     denoiser.sourceTexture = noisyTexture;
+ *     denoiser.depthNormalTexture = depthNormalTexture;
+ *     denoiser.previousDepthNormalTexture = depthNormalTextureFromPreviousFrame;
+ *     denoiser.motionVectorTexture = motionVectorTexture;
+ *
+ *     [denoiser encodeToCommandBuffer:commandBuffer];
+ *
+ *     id <MTLTexture> cleanTexture = denoiser.destinationTexture;
+ *     @endcode
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSSVGFDenoiser : NSObject
+
+/**
+ * @brief The underlying MPSSVGF kernels object which will be used for denoising. Use this object
+ * to customize the denoising process.
+ */
+@property (nonatomic, readonly) MPSSVGF * _Nonnull svgf;
+
+/**
+ * @brief The object which will be used to allocate intermediate and output textures.
+ */
+@property (nonatomic, readonly) id <MPSSVGFTextureAllocator> _Nonnull textureAllocator;
+
+/**
+ * @brief The number of bilateral filter iterations to run. More iterations will improve quality at
+ * the cost of performance. Defaults to 5. Must be at least 1.
+ */
+@property (nonatomic) NSUInteger bilateralFilterIterations;
+
+/**
+ * @brief Source image to denoiser
+ */
+@property (nonatomic, retain) id <MTLTexture> _Nullable sourceTexture;
+
+/**
+ * @brief Optional second source image to denoise
+ */
+@property (nonatomic, retain) id <MTLTexture> _Nullable sourceTexture2;
+
+/**
+ * @brief Motion vector texture describing how much each texel has moved, in texels, since the previous
+ * frame. See the MPSSVGF object for more details.
+ */
+@property (nonatomic, retain) id <MTLTexture> _Nullable motionVectorTexture;
+
+/**
+ * @brief Texture containing linear depth in the X component and signed normals in the YZW components.
+ * See the MPSSVGF object for more details.
+ */
+@property (nonatomic, retain) id <MTLTexture> _Nullable depthNormalTexture;
+
+/**
+ * @brief Depth/normal texture from the previous frame. See the MPSSVGF object for more details.
+ */
+@property (nonatomic, retain) id <MTLTexture> _Nullable previousDepthNormalTexture;
+
+/**
+ * @brief Denoised output image. This image will be valid after a call to encodeToCommandBuffer: and
+ * before the next call to encodeToCommandBuffer:.
+ */
+@property (nonatomic, readonly) id <MTLTexture> _Nullable destinationTexture;
+
+/**
+ * @brief Denoised second output image, if there is a second source image. This image will be valid after
+ * a call to encodeToCommandBuffer: and before the next call to encodeToCommandBuffer:.
+ */
+@property (nonatomic, readonly) id <MTLTexture> _Nullable destinationTexture2;
+
+/**
+ * @brief Initialize the MPSSVGFDenoiser object
+ *
+ * @parameter svgf             MPSSVGF kernels to use for denoising. This object can be used to
+ *                             configure temporal reprojection, bilateral blur settings, etc.
+ * @parameter textureAllocator An object conforming to the MPSSVGFTextureAllocator protocol. This
+ *                             object will be used to allocate temporary intermediate and output
+ *                             textures. This can be a custom object or an instance of the
+ *                             MPSSVGFDefaultTextureAllocator class.
+ */
+- (nonnull instancetype)initWithSVGF:(nonnull MPSSVGF *)svgf
+                    textureAllocator:(nonnull id <MPSSVGFTextureAllocator>)textureAllocator
+    MPS_SWIFT_NAME(init(SVGF:textureAllocator:));
+
+/**
+ * @brief Clear the temporal history. Reprojection and temporal accumulation will restart on the
+ * next call to encodeToCommandBuffer:
+ */
+- (void)clearTemporalHistory;
+
+/**
+ * @brief Return any temporary textures to the texture allocator. Also clears the temporal history.
+ * This should be called before resizing the source texture(s).
+ */
+- (void)releaseTemporaryTextures;
+
+/**
+ * @brief Encode denoising kernels to a command buffer
+ *
+ * @discussion Simultaneously removes noise from the textures assigned to the sourceTexture and
+ * (optional) sourceTexture2 properties, using the additional data in the textures assigned to the
+ * motionVectorTexture, depthNormalTexture, and previousDepthNormalTexture properties. Returns
+ * the result through the destinationTexture and destinationTexture2 properties. The destination
+ * textures will be valid until the next call to encodeToCommandBuffer:. After calling this method,
+ * the texture assigned to the depthNormalTexture property should be assigned to the
+ * previousDepthNormalTexture property. This method will also update an internally managed temporal
+ * history to aid the denoising process. To reset this history, call the clearTemporalHistory method.
+ * This method will allocate and return several textures from and to the texture allocator the
+ * MPSSVGFDenoiser was initialized with. The number of iterations of the bilateral filter is controlled
+ * by the bilateralFilterIterations property. Larger numbers of iterations will improve the quality
+ * but reduce performance. To configure other parameters of the denoising process, modify the properties
+ * of the MPSSVGF object the MPSSVGFDenoiser was initialized with.
+ *
+ * @parameter commandBuffer Command buffer to encode into
+ */
+- (void)encodeToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+    MPS_SWIFT_NAME(encode(commandBuffer:));
+
+@end
+
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTemporalAA.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTemporalAA.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTemporalAA.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTemporalAA.h	2019-06-02 01:41:23.000000000 -0400
@@ -0,0 +1,84 @@
+/*!
+ *  @header MPSTemporalAA.h
+ *  @framework MPSRayIntersector
+ *  @description  MPS noise reduction filter interface.
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ */
+
+#ifndef MPSTemporalAA_h
+#define MPSTemporalAA_h
+
+#import <MPSCore/MPSCoreTypes.h>
+#import <MPSCore/MPSKernel.h>
+
+/**
+ * @brief Reduces aliasing in an image by accumulating samples over multiple frames
+ *
+ * @discussion The color for the previous frame will be sampled using the provided motion vector
+ * texture and blended with the current frame according to the blendFactor property. The colors
+ * from the previous frame will be clamped to the color-space bounding box formed by the center
+ * pixel's neighbors to avoid reprojection artifacts, and the motion vector texture will be
+ * dilated to avoid aliased silhouette edges under motion.
+ *
+ * For the best result, the sample positions produced by the renderer should be jittered every
+ * frame, ideally using a low discrepency sequence. This will ensure that different sample
+ * positions along edges will be visited over time even if the camera is not moving. This will
+ * also reduce aliasing due to textures and high-frequency shading.
+ *
+ * For reference, see "High-Quality Temporal Supersampling" by Karis.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSTemporalAA : MPSKernel <NSSecureCoding, NSCopying>
+
+/**
+ * @brief How much to blend the current frame with the previous frame during temporal antialiasing.
+ * The final value is given by
+ * current * blendFactor + previous * (1 - blendFactor). Must be between zero
+ * and one, inclusive. Defaults to 0.1.
+ */
+@property (nonatomic) float blendFactor;
+
+- (nonnull instancetype)initWithDevice:(nonnull id <MTLDevice>)device NS_DESIGNATED_INITIALIZER;
+
+- (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>)device NS_DESIGNATED_INITIALIZER;
+
+- (nonnull instancetype)copyWithZone:(nullable NSZone *)zone
+                              device:(nullable id <MTLDevice>)device;
+
+- (void)encodeWithCoder:(NSCoder * __nonnull)coder;
+
+/**
+ * @brief Encode temporal antialiasing a command buffer
+ *
+ * @discussion The motion vector texture must be at least a two channel texture representing how
+ * many texels each texel in the source image(s) have moved since the previous frame. The remaining
+ * channels will be ignored if present. This texture may be nil, in which case the motion vector is
+ * assumed to be zero, which is suitable for static images.
+ *
+ * The depth texture must contain the depth values for directly visible geometry for the current
+ * frame for each pixel. The first channel must store the depth value from zero to infinity.
+ * The depth texture may be nil, but this will prevent motion vectors from being dilated and
+ * may introduce aliasing along silhouette edges.
+ *
+ * The destination texture should be used as the previous texture in the next frame.
+ *
+ * @param commandBuffer       Command buffer to encode into
+ * @param sourceTexture       Current frame to denoise
+ * @param previousTexture     Previous denoised frame to reproject into current
+ *                            frame
+ * @param destinationTexture  Output blended image
+ * @param motionVectorTexture Motion vector texture
+ * @param depthTexture        The depth values for the current frame
+ */
+- (void)encodeToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                sourceTexture:(nonnull id <MTLTexture>)sourceTexture
+              previousTexture:(nonnull id <MTLTexture>)previousTexture
+           destinationTexture:(nonnull id <MTLTexture>)destinationTexture
+          motionVectorTexture:(nullable id <MTLTexture>)motionVectorTexture
+                 depthTexture:(nullable id <MTLTexture>)depthTexture;
+
+@end
+
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	2019-06-02 01:37:56.000000000 -0400
@@ -9,76 +9,21 @@
 #ifndef MPSTriangleAccelerationStructure_h
 #define MPSTriangleAccelerationStructure_h
 
-#import <MPSRayIntersector/MPSAccelerationStructure.h>
+#import <MPSRayIntersector/MPSPolygonAccelerationStructure.h>
 
 /**
  * @brief An acceleration structure built over triangles
  *
- * @discussion See MPSAccelerationStructure for more information
+ * @discussion See MPSPolygonAccelerationStructure for more information
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
-@interface MPSTriangleAccelerationStructure : MPSAccelerationStructure
-
-/**
- * @brief Vertex buffer containing vertex data encoded as three 32 bit floats per vertex. Note
- * that by default each vertex is aligned to the alignment of the vector_float3 type: 16 bytes.
- * This can be changed using the vertexStride property. A vertex buffer must be provided before
- * the acceleration structure is built. Degenerate (zero or negative area) triangles are ignored
- * during acceleration structure construction. This can be used to pad triangle indices if needed.
- */
-@property (nonatomic, retain) id <MTLBuffer> _Nullable vertexBuffer;
-
-/**
- * @brief Offset, in bytes, into the vertex buffer. Defaults to 0 bytes. Must be aligned to 4
- * bytes.
- */
-@property (nonatomic) NSUInteger vertexBufferOffset;
-
-/**
- * @brief Offset, in bytes, between consecutive vertices in the vertex buffer. Defaults to 0 bytes,
- * indicating that the vertices are packed according to the natural alignment of the vector_float3
- * type: 16 bytes.
- *
- * @discussion This can be used to skip past any additional per-vertex data which may be stored
- * alongside the position such as the vertex normal and texture coordinates. Must be a multiple of
- * 4 bytes, and must be at least 12 bytes. Changes to this property require rebuilding the
- * acceleration structure.
- */
-@property (nonatomic) NSUInteger vertexStride;
-
-/**
- * @brief Index buffer containing index data encoded as uint32_t per index. Each index references
- * a vertex in the vertex buffer. May be nil.
- */
-@property (nonatomic, retain) id <MTLBuffer> _Nullable indexBuffer;
-
-/**
- * @brief Index type. Defaults to MPSDataTypeUInt32. Only MPSDataTypeUInt16 and MPSDataTypeUInt32
- * are supported.
- */
-@property (nonatomic) MPSDataType indexType;
-
-/**
- * @brief Offset, in bytes, into the index buffer. Defaults to 0 bytes. Must be aligned to a
- * multiple of the index type. Changes to this property require rebuilding the acceleration
- * structure.
- */
-@property (nonatomic) NSUInteger indexBufferOffset;
-
-/**
- * @brief Mask buffer containing one uint32_t mask per triangle. May be nil. Otherwise, the mask
- * type must be specified on the MPSRayIntersector with which it is used.
- */
-@property (nonatomic, retain) id <MTLBuffer> _Nullable maskBuffer;
-
-/**
- * @brief Offset, in bytes, into the mask buffer. Defaults to 0 bytes. Must be aligned to 4 bytes.
- */
-@property (nonatomic) NSUInteger maskBufferOffset;
+@interface MPSTriangleAccelerationStructure : MPSPolygonAccelerationStructure
 
 /**
  * @brief Number of triangles. Changes to this property require rebuilding the acceleration
  * structure.
+ *
+ * Note that this property is an alias for the polygonCount property.
  */
 @property (nonatomic) NSUInteger triangleCount;
 

```