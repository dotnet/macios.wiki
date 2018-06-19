#MPSRayIntersector.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h	2018-05-31 04:40:37.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h	2018-06-14 00:57:17.000000000 -0400
@@ -10,6 +10,11 @@
 #ifndef MPSRayIntersector_h
 #define MPSRayIntersector_h
 
+#ifdef __METAL_VERSION__
+#import <MPSRayIntersector/MPSRayIntersectorTypes.h>
+#endif
+
+#ifndef __METAL_VERSION__
 #import <MPSRayIntersector/MPSAccelerationStructureGroup.h>
 #import <MPSRayIntersector/MPSTriangleAccelerationStructure.h>
 #import <MPSRayIntersector/MPSInstanceAccelerationStructure.h>
@@ -35,18 +40,40 @@
 /**
  * @brief Options for the MPSRayIntersector triangle intersection test type property
  */
-typedef NS_ENUM(NSUInteger, MPSIntersectionTestType) {
+typedef NS_ENUM(NSUInteger, MPSTriangleIntersectionTestType) {
     /**
      * @brief Use the default ray/triangle intersection test
      */
-    MPSIntersectionTestTypeDefault = 0,
+    MPSTriangleIntersectionTestTypeDefault = 0,
 
     /**
      * @brief Use a watertight ray/triangle intersection test which avoids gaps along shared
      * triangle edges. Shared vertices may still have gaps. This intersection test may be slower
-     * than MPSIntersectionTestTypeDefault.
+     * than MPSTriangleIntersectionTestTypeDefault.
+     */
+    MPSTriangleIntersectionTestTypeWatertight = 1,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/**
+ * @brief Options for the MPSRayIntersector bounding box intersection test type property
+ */
+typedef NS_ENUM(NSUInteger, MPSBoundingBoxIntersectionTestType) {
+    /**
+     * @brief Use the default ray/bounding box intersection test
+     */
+    MPSBoundingBoxIntersectionTestTypeDefault = 0,
+
+    /**
+     * @brief The default ray/bounding box intersection test can generate false negatives for
+     * axis aligned rays (i.e. rays which have one or more components of their direction set to
+     * zero). These rays often do not come up in practice due to perspective projections and
+     * randomized ray distributions. However, synthetic ray distributions or orthographic
+     * projections can generate these rays. This intersection test properly reports intersections
+     * between axis aligned rays and bounding boxes, but may be slower than
+     * MPSBoundingBoxIntersectionTestTypeDefault. It may be faster to slightly perturb the ray
+     * direction and use the default intersection test type.
      */
-    MPSIntersectionTestTypeWatertight = 1,
+    MPSBoundingBoxIntersectionTestTypeAxisAligned = 1,
 } MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
 
 /**
@@ -163,11 +190,18 @@
  * are provided in batches through a Metal buffer, and intersection results are returned through
  * another Metal buffer in the same order, one intersection per ray.
  *
+ * There are several choices of ray data type controlled by the rayDataType property. The default
+ * ray data type is MPSRayOriginDirection, which includes just the ray origin direction. The other
+ * data types add support for minimum and maximum intersection distances and ray masks. These
+ * data types are available in the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header. Additional application specific
+ * per-ray data can also be appended to the end of the ray data type using the rayStride property.
+ * This data will be ignored by the intersector.
+ *
  * If the rays were generated on the CPU:
  *
  *     @code
  *     typedef MPSRayOriginDirection Ray;
- *     typedef MPSIntersectionDistancePrimitiveIndexCoordinates Intersection;
  *
  *     // Create a buffer to hold the rays
  *     id <MTLBuffer> rayBuffer = [device newBufferWithLength:sizeof(Ray) * rayCount options:0];
@@ -180,6 +214,14 @@
  *                                                             options:0];
  *     @endcode
  *
+ * It can be useful to prevent certain rays from participating in intersection testing. For
+ * example: rays which have bounced out of the scene in previous intersection tests. It may be
+ * more efficient to do this by compacting the ray buffer so that threads with invalid rays are
+ * not left idle during intersection testing. However, it can be more convenient to disable the
+ * ray in place. This can be done by setting most fields to invalid values. For example, setting
+ * the maximum distance to a negative value, setting the mask to zero, setting the direction to
+ * the zero vector, etc.
+ *
  * Finally, the intersection testing is encoded into an MTLCommandBuffer. There are two
  * intersection types. The "nearest" intersection type returns the closest intersection along each
  * ray. The "any" intersection type returns immediately when the first intersection is found. The
@@ -210,20 +252,30 @@
  * from the intersection buffer:
  *
  *     @code
+ *     typedef MPSIntersectionDistancePrimitiveIndexCoordinates Intersection;
+ *     @endcode
+ *
+ *     @code
  *     [commandBuffer waitUntilCompleted];
  *
  *     Intersection *intersections = (Intersection *)intersectionBuffer.contents;
  *     @endcode
  *
- * The intersection result struct includes a distance field, which is positive when an
- * intersection has been found or negative when there is no intersection. When using the "nearest"
- * intersection type, the intersection point is the ray origin plus the ray direction multiplied
- * by the intersection distance. The intersection result struct may also return the intersected
- * primitive/triangle index, barycentric coordinates, and the instance index when using instancing.
- * These additional fields are not valid if there is no intersection. Only the intersection
- * distance field is valid for the "any" intersection type, and the distance is either a negative
- * or positive value to indicate an intersection or miss. It does not necessarily contain the
- * actual intersection distance when using the "any" intersection type.
+ * There are also several choices of intersection data type controlled by the intersectionDataType
+ * property. The default intersection data type is MPSIntersectionDistancePrimitiveIndexCoordinates,
+ * which includes the intersection distance, primitive index, and barycentric coordinates. The
+ * other data types remove the primitive index or barycentric coordinates, which can be used to
+ * reduce the memory and memory bandwidth usage of the intersection buffer. These data types are
+ * available in the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
+ *
+ * The intersection distance field is positive when an intersection has been found and negative
+ * when there is no intersection. When using the "nearest" intersection type, the intersection
+ * point is the ray origin plus the ray direction multiplied by the intersection distance. The
+ * other fields are not valid if there is no intersection. Only the intersection distance field is
+ * valid for the "any" intersection type, and the distance is either a negative or positive value
+ * to indicate an intersection or miss. It does not necessarily contain the actual intersection
+ * distance when using the "any" intersection type.
  *
  * Asynchronous Raytracing: Copying rays and intersections to and from the CPU is expensive.
  * Furthermore, generating rays and consuming intersections on the CPU causes the CPU and GPU to
@@ -440,11 +492,6 @@
  *       ray buffer in scanline order, first lay out the ray in scanline order within each tile,
  *       then lay out the tiles in scanline order or according to some space filling curve.
  *
- *     - Be careful not to introduce NANs and INFs into your rays, as these can cause false
- *       positives when intersecting the rays against geometry bounding boxes. This can
- *       significantly degrade raytracing performance as the ray is tested against many more
- *       acceleration structure nodes than necessary.
- *
  *     - If CPU encode time is an issue, disable Metal API validation and enable
  *       MPSKernelOptionsSkipAPIValidation.
  *
@@ -453,10 +500,10 @@
  *       use a simpler data type if they are not needed. For example, camera rays typically have no
  *       need for a maximum distance field, while shadow rays do.
  *
- *     - Use MPSIntersectionTestTypeAny when possible: this is typically much faster than
- *       MPSIntersectionTestTypeNearest and can be used when you only need to check for binary
- *       visibility between two points such as shadow and ambient occlusion rays. Combine this
- *       with MPSRayDataTypeDistance to minimize memory bandwidth usage.
+ *     - Use MPSTriangleIntersectionTestTypeAny when possible: this is typically much faster than
+ *       MPSTriangleIntersectionTestTypeNearest and can be used when you only need to check for
+ *       binary visibility between two points such as shadow and ambient occlusion rays. Combine
+ *       this with MPSRayDataTypeDistance to minimize memory bandwidth usage.
  *
  *     - Try to keep the geometry, textures, ray buffers, etc. within the Metal device's
  *       recommended working set size. Paging data into GPU memory can significantly reduce
@@ -467,6 +514,17 @@
  *       compilation, encode a small ray intersection with each raytracer configuration you will
  *       use at encode-time. This creates and caches the corresponding pipelines.
  *
+ *     - Disable rays which should not participate in intersection testing. This can be done either
+ *       by compacting the ray buffer such that it only contains valid rays, or by setting fields
+ *       of the ray struct to invalid values. For example, setting the maximum distance to a
+ *       negative value, setting the mask to zero, setting the direction to the zero vector, etc.
+ *       In particular, rays should NOT be disabled using schemes such as moving their origin
+ *       outside the scene. These rays will still partially traverse the acceleration structure,
+ *       potentially evicting data from the cache which could have been used by valid rays. Note
+ *       that it is preferable to provide only valid rays so that threads are not left idle if
+ *       their rays are found to be invalid, but it can be convenient to disable rays in place in
+ *       the ray buffer.
+ *
  * See MPSAccelerationStructure and MPSInstanceAccelerationStructure for more performance
  * guidelines.
  *
@@ -505,9 +563,15 @@
 @property (nonatomic) MTLWinding frontFacingWinding;
 
 /**
- * @brief Ray/triangle intersection test type. Defaults to MPSIntersectionTestTypeDefault.
+ * @brief Ray/triangle intersection test type. Defaults to MPSTriangleIntersectionTestTypeDefault.
+ */
+@property (nonatomic) MPSTriangleIntersectionTestType triangleIntersectionTestType;
+
+/**
+ * @brief Ray/bounding box intersection test type. Defaults to
+ * MPSBoundingBoxIntersectionTestTypeDefault.
  */
-@property (nonatomic) MPSIntersectionTestType intersectionTestType;
+@property (nonatomic) MPSBoundingBoxIntersectionTestType boundingBoxIntersectionTestType;
 
 /**
  * @brief Whether to enable primitive and instance masks. Defaults to MPSRayMaskOptionNone.
@@ -608,11 +672,14 @@
  * @param commandBuffer            Command buffer to schedule intersection testing in
  * @param intersectionType         Which type of intersection to test for
  * @param rayBuffer                Buffer containing rays to intersect against the acceleration
- *                                 structure
+ *                                 structure. The ray data type is defined by the rayDataType
+ *                                 and rayStride properties.
  * @param rayBufferOffset          Offset, in bytes, into the ray buffer. Must be a multiple of
  *                                 the ray stride.
  * @param intersectionBuffer       Buffer to store intersection in. Intersections are stored in
  *                                 the same order as the ray buffer, one intersection per ray.
+ *                                 The intersection data type is defined by the
+ *                                 intersectionDataType and intersectionStride properties.
  * @param intersectionBufferOffset Offset, in bytes, into the intersection buffer. Must be a
  *                                 multiple of the intersection stride.
  * @param rayCount                 Number of rays
@@ -635,11 +702,14 @@
  * @param commandBuffer            Command buffer to schedule intersection testing in
  * @param intersectionType         Which type of intersection to test for
  * @param rayBuffer                Buffer containing rays to intersect against the acceleration
- *                                 structure
+ *                                 structure. The ray data type is defined by the rayDataType
+ *                                 and rayStride properties.
  * @param rayBufferOffset          Offset, in bytes, into the ray buffer. Must be a multiple of
  *                                 the ray stride.
  * @param intersectionBuffer       Buffer to store intersection in. Intersections are stored in
  *                                 the same order as the ray buffer, one intersection per ray.
+ *                                 The intersection data type is defined by the
+ *                                 intersectionDataType and intersectionStride properties.
  * @param intersectionBufferOffset Offset, in bytes, into the intersection buffer. Must be a
  *                                 multiple of the intersection stride.
  * @param rayCountBuffer           Buffer containing number of rays as a 32 bit unsigned integer
@@ -659,5 +729,6 @@
                     MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayBuffer:rayBufferOffset:intersectionBuffer:intersectionBufferOffset:rayCountBuffer:rayCountBufferOffset:accelerationStructure:));
 
 @end
+#endif
 
 #endif
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-05-31 04:40:37.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-06-14 08:50:14.000000000 -0400
@@ -92,15 +92,20 @@
 
 /**
  * @brief Represents a 3D ray with an origin and a direction
+ *
+ * @discussion This type is available from the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
  */
 typedef struct {
     /**
-     * @brief Ray origin
+     * @brief Ray origin. The intersection test will be skipped if the origin contains NaNs
+     * or infinities.
      */
     vector_float3 origin;
 
     /**
-     * @brief Ray direction. Does not need to be normalized.
+     * @brief Ray direction. Does not need to be normalized. The intersection test will be
+     * skipped if the direction has length zero or contains NaNs or infinities.
      */
     vector_float3 direction;
 } MPSRayOriginDirection;
@@ -108,53 +113,67 @@
 /**
  * @brief Represents a 3D ray with an origin, a direction, and an intersection
  * distance range from the origin
+ *
+ * @discussion This type is available from the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
  */
 typedef struct {
     /**
-     * @brief Ray origin
+     * @brief Ray origin. The intersection test will be skipped if the origin contains NaNs
+     * or infinities.
      */
     MPSPackedFloat3 origin;
 
     /**
-     * @brief Minimum intersection distance from the origin along the ray direction
+     * @brief Minimum intersection distance from the origin along the ray direction. The
+     * intersection test will be skipped if the minimum distance is equal to positive
+     * infinity or NaN.
      */
     float minDistance;
 
     /**
-     * @brief Ray direction. Does not need to be normalized.
+     * @brief Ray direction. Does not need to be normalized. The intersection test will be
+     * skipped if the direction has length zero or contains NaNs or infinities.
      */
     MPSPackedFloat3 direction;
 
     /**
      * @brief Maximum intersection distance from the origin along the ray direction. May be
-     * infinite. May be less than zero, in which case the intersection test is skipped.
+     * infinite. The intersection test will be skipped if the maximum distance is less than
+     * zero, NaN, or less than the minimum intersection distance.
      */
     float maxDistance;
 } MPSRayOriginMinDistanceDirectionMaxDistance;
 
 /**
  * @brief Represents a 3D ray with an origin, a direction, and a mask to filter out intersections
+ *
+ * @discussion This type is available from the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
  */
 typedef struct {
     /**
-     * @brief Ray origin
+     * @brief Ray origin. The intersection test will be skipped if the origin contains NaNs
+     * or infinities.
      */
     MPSPackedFloat3 origin;
 
     /**
      * @brief Ray mask which is bitwise AND-ed with instance and primitive masks to filter out
-     * intersections
+     * intersections. The intersection test will be skipped if the mask is zero.
      */
     unsigned int mask;
 
     /**
-     * @brief Ray direction. Does not need to be normalized.
+     * @brief Ray direction. Does not need to be normalized. The intersection test will be
+     * skipped if the direction has length zero or contains NaNs or infinities.
      */
     MPSPackedFloat3 direction;
 
     /**
      * @brief Maximum intersection distance from the origin along the ray direction. May be
-     * infinite. May be less than zero, in which case the intersection test is skipped.
+     * infinite. The intersection test will be skipped if the maximum distance is less than
+     * zero or NaN.
      */
     float maxDistance;
 } MPSRayOriginMaskDirectionMaxDistance;
@@ -162,6 +181,9 @@
 /**
  * @brief Returned intersection result which contains the distance from the ray origin to the
  * intersection point
+ *
+ * @discussion This type is available from the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
  */
 typedef struct {
     /**
@@ -176,6 +198,9 @@
 /**
  * @brief Intersection result which contains the distance from the ray origin to the
  * intersection point and the index of the intersected primitive
+ *
+ * @discussion This type is available from the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
  */
 typedef struct {
     /**
@@ -188,7 +213,7 @@
 
     /**
      * @brief Index of the intersected primitive. Undefined if the ray does not intersect
-     * a primitive.
+     * a primitive or if the intersection type is MPSIntersectionTypeAny.
      */
     int primitiveIndex;
 } MPSIntersectionDistancePrimitiveIndex;
@@ -197,6 +222,9 @@
  * @brief Intersection result which contains the distance from the ray origin to the intersection
  * point, the index of the intersected primitive, and the first two barycentric coordinates of
  * the intersection point.
+ *
+ * @discussion This type is available from the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
  */
 typedef struct {
     /**
@@ -209,13 +237,14 @@
 
     /**
      * @brief Index of the intersected primitive. Undefined if the ray does not intersect
-     * a primitive.
+     * a primitive or if the intersection type is MPSIntersectionTypeAny.
      */
     int primitiveIndex;
 
     /**
      * @brief The first two barycentric coordinates U and V of the intersection point. The
-     * third coordinate W = 1 - U - V. Undefined if the ray does not intersect a primitive.
+     * third coordinate W = 1 - U - V. Undefined if the ray does not intersect a primitive
+     * or if the intersection type is MPSIntersectionTypeAny.
      */
     vector_float2 coordinates;
 } MPSIntersectionDistancePrimitiveIndexCoordinates;
@@ -223,6 +252,9 @@
 /**
  * @brief Intersection result which contains the distance from the ray origin to the intersection
  * point, the index of the intersected primitive, and the index of the intersected instance.
+ *
+ * @discussion This type is available from the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
  */
 typedef struct {
     /**
@@ -235,13 +267,14 @@
 
     /**
      * @brief Index of the intersected primitive. Undefined if the ray does not intersect
-     * a primitive.
+     * a primitive or if the intersection type is MPSIntersectionTypeAny.
      */
     int primitiveIndex;
 
     /**
      * @brief Index of the intersected instance. Undefined if the ray does not intersect a
-     * primitive or if the acceleration structure is not an instance acceleration structure.
+     * primitive, if the acceleration structure is not an instance acceleration structure,
+     * or if the intersection type is MPSIntersectionTypeAny.
      */
     int instanceIndex;
 } MPSIntersectionDistancePrimitiveIndexInstanceIndex;
@@ -250,6 +283,9 @@
  * @brief Intersection result which contains the distance from the ray origin to the intersection
  * point, the index of the intersected primitive, the index of the intersected instance, and the
  * first two barycentric coordinates of the intersection point.
+ *
+ * @discussion This type is available from the Metal Shading Language by including the
+ * MetalPerformanceShaders/MetalPerformanceShaders.h header.
  */
 typedef struct {
     /**
@@ -262,19 +298,21 @@
 
     /**
      * @brief Index of the intersected primitive. Undefined if the ray does not intersect
-     * a primitive.
+     * a primitive or if the intersection type is MPSIntersectionTypeAny.
      */
     int primitiveIndex;
 
     /**
      * @brief Index of the intersected instance. Undefined if the ray does not intersect a
-     * primitive or if the acceleration structure is not an instance acceleration structure.
+     * primitive, if the acceleration structure is not an instance acceleration structure,
+     * or if the intersection type is MPSIntersectionTypeAny.
      */
     int instanceIndex;
 
     /**
      * @brief The first two barycentric coordinates U and V of the intersection point. The
-     * third coordinate W = 1 - U - V. Undefined if the ray does not intersect a primitive.
+     * third coordinate W = 1 - U - V. Undefined if the ray does not intersect a primitive
+     * or if the intersection type is MPSIntersectionTypeAny.
      */
     vector_float2 coordinates;
 } MPSIntersectionDistancePrimitiveIndexInstanceIndexCoordinates;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	2018-05-31 00:11:03.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	2018-06-14 00:57:17.000000000 -0400
@@ -20,26 +20,29 @@
 @interface MPSTriangleAccelerationStructure : MPSAccelerationStructure
 
 /**
- * @brief Vertex buffer containing vertex data encoded as one vector_float3 per vertex. Note that
- * this is a 16 byte aligned type. A vertex buffer must be provided before the acceleration
- * structure is built. Degenerate (zero or negative area) triangles are ignored during
- * acceleration structure construction. This can be used to pad triangle indices if needed.
+ * @brief Vertex buffer containing vertex data encoded as three 32 bit floats per vertex. Note
+ * that by default each vertex is aligned to the alignment of the vector_float3 type: 16 bytes.
+ * This can be changed using the vertexStride property. A vertex buffer must be provided before
+ * the acceleration structure is built. Degenerate (zero or negative area) triangles are ignored
+ * during acceleration structure construction. This can be used to pad triangle indices if needed.
  */
 @property (nonatomic, retain) id <MTLBuffer> _Nullable vertexBuffer;
 
 /**
- * @brief Offset, in bytes, into the vertex buffer. Defaults to 0 bytes. Must be aligned to 16
+ * @brief Offset, in bytes, into the vertex buffer. Defaults to 0 bytes. Must be aligned to 4
  * bytes.
  */
 @property (nonatomic) NSUInteger vertexBufferOffset;
 
 /**
  * @brief Offset, in bytes, between consecutive vertices in the vertex buffer. Defaults to 0 bytes,
- * indicating that the vertices are packed according to their natural aligned size of 16 bytes.
+ * indicating that the vertices are packed according to the natural alignment of the vector_float3
+ * type: 16 bytes.
  *
  * @discussion This can be used to skip past any additional per-vertex data which may be stored
  * alongside the position such as the vertex normal and texture coordinates. Must be a multiple of
- * 16 bytes. Changes to this property require rebuilding the acceleration structure.
+ * 4 bytes, and must be at least 12 bytes. Changes to this property require rebuilding the
+ * acceleration structure.
  */
 @property (nonatomic) NSUInteger vertexStride;
 

```