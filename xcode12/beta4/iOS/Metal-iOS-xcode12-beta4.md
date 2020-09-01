#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/9569

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	2020-07-17 06:24:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	2020-07-31 13:11:26.000000000 -0400
@@ -37,49 +37,31 @@
     MTLAccelerationStructureUsagePreferFastBuild = (1 << 1),
 } API_AVAILABLE(macos(11.0), ios(14.0));
 
-typedef NS_OPTIONS(NSUInteger, MTLAccelerationStructureGeometryFlags) {
+typedef NS_OPTIONS(unsigned int, MTLAccelerationStructureInstanceOptions) {
     /**
-     * @brief No flags
+     * @brief No options
      */
-    MTLAccelerationStructureGeometryFlagNone = 0,
-
-    /**
-     * @brief Geometry is opaque
-     */
-    MTLAccelerationStructureGeometryFlagOpaque = (1 << 0),
-
-    /**
-     * @brief Invoke intersection functions at most once per ray/primitive
-     * intersection
-     */
-    MTLAccelerationStructureGeometryFlagNoDuplicateIntersectionFunctionInvocation = (1 << 1),
-} API_AVAILABLE(macos(11.0), ios(14.0));
-
-typedef NS_OPTIONS(NSUInteger, MTLAccelerationStructureInstanceFlags) {
-    /**
-     * @brief No flags
-     */
-    MTLAccelerationStructureInstanceFlagNone = 0,
+    MTLAccelerationStructureInstanceOptionNone = 0,
 
     /**
      * @brief Disable triangle back or front face culling
      */
-    MTLAccelerationStructureInstanceFlagDisableTriangleCulling = (1 << 0),
+    MTLAccelerationStructureInstanceOptionDisableTriangleCulling = (1 << 0),
 
     /**
      * @brief Disable triangle back or front face culling
      */
-    MTLAccelerationStructureInstanceFlagTriangleFrontFacingWindingCounterClockwise = (1 << 1),
+    MTLAccelerationStructureInstanceOptionTriangleFrontFacingWindingCounterClockwise = (1 << 1),
 
     /**
      * @brief Geometry is opaque
      */
-    MTLAccelerationStructureInstanceFlagOpaque = (1 << 2),
+    MTLAccelerationStructureInstanceOptionOpaque = (1 << 2),
 
     /**
      * @brief Geometry is non-opaque
      */
-    MTLAccelerationStructureInstanceFlagNonOpaque = (1 << 3),
+    MTLAccelerationStructureInstanceOptionNonOpaque = (1 << 3),
 } API_AVAILABLE(macos(11.0), ios(14.0));
 
 /**
@@ -102,7 +84,16 @@
 
 @property (nonatomic) NSUInteger intersectionFunctionTableOffset;
 
-@property (nonatomic) MTLAccelerationStructureGeometryFlags flags;
+/**
+ * @brief Whether the geometry is opaque
+ */
+@property (nonatomic) BOOL opaque;
+
+/**
+ * @brief Whether intersection functions may be invoked more than once per ray/primitive
+ * intersection. Defaults to YES.
+ */
+@property (nonatomic) BOOL allowDuplicateIntersectionFunctionInvocation;
 
 @end
 
@@ -157,10 +148,9 @@
 @property (nonatomic) NSUInteger indexBufferOffset;
 
 /**
- * @brief Index data type. Must be either MTLDataTypeUInt32 or MTLDataTypeUInt16. Defaults to
- * MTLDataTypeUInt32.
+ * @brief Index type
  */
-@property (nonatomic) MTLDataType indexDataType;
+@property (nonatomic) MTLIndexType indexType;
 
 /**
  * @brief Number of triangles
@@ -203,6 +193,33 @@
 
 @end
 
+typedef struct {
+    /**
+     * @brief Transformation matrix describing how to transform the bottom-level acceleration structure.
+     */
+    MTLPackedFloat4x3 transformationMatrix;
+
+    /**
+     * @brief Instance options
+     */
+    MTLAccelerationStructureInstanceOptions options;
+    
+    /**
+     * @brief Instance mask used to ignore geometry during ray tracing
+     */
+    unsigned int mask;
+
+    /**
+     * @brief Used to index into intersection function tables
+     */
+    unsigned int intersectionFunctionTableOffset;
+    
+    /**
+     * @brief Acceleration structure index to use for this instance
+     */
+    unsigned int accelerationStructureIndex;
+} MTLAccelerationStructureInstanceDescriptor;
+
 /**
  * @brief Descriptor for an instance acceleration structure
  */
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h	2020-07-17 21:36:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h	2020-07-31 13:08:38.000000000 -0400
@@ -3,6 +3,7 @@
 
 typedef metal::packed_float3 MTLPackedFloat3;
 #else
+#include <math.h>
 
 typedef struct _MTLPackedFloat3 {
     union {
@@ -79,31 +80,37 @@
 #endif
 } MTLPackedFloat4x3;
 
-#ifndef __METAL_VERSION__
-typedef struct {
+/**
+ * @brief An axis aligned bounding box with a min and max point
+ */
+typedef struct _MTLAxisAlignedBoundingBox {
     /**
-     * @brief Transformation matrix describing how to transform the bottom-level acceleration structure.
+     * @brief Minimum point
      */
-    MTLPackedFloat4x3 transformationMatrix;
+    MTLPackedFloat3 min;
 
     /**
-     * @brief Instance flags
+     * @brief Maximum point
      */
-    unsigned int flags;
-    
-    /**
-     * @brief Instance mask used to ignore geometry during ray tracing
-     */
-    unsigned int mask;
+    MTLPackedFloat3 max;
 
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
+#ifdef __cplusplus
+    _MTLAxisAlignedBoundingBox()
+        : min(INFINITY, INFINITY, INFINITY),
+          max(-INFINITY, -INFINITY, -INFINITY)
+    {
+    }
+
+    _MTLAxisAlignedBoundingBox(MTLPackedFloat3 p)
+        : min(p),
+          max(p)
+    {
+    }
+
+    _MTLAxisAlignedBoundingBox(MTLPackedFloat3 min, MTLPackedFloat3 max)
+        : min(min),
+          max(max)
+    {
+    }
 #endif
+} MTLAxisAlignedBoundingBox;
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-07-17 21:43:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2020-07-31 13:13:26.000000000 -0400
@@ -203,17 +203,17 @@
     /**
      * @brief The required size, in bytes, of the built acceleration structure
      */
-    unsigned int accelerationStructureSize;
+    NSUInteger accelerationStructureSize;
     
     /**
      * @brief The required size, in bytes, of the scratch buffer used to build the acceleration structure
      */
-    unsigned int buildScratchBufferSize;
+    NSUInteger buildScratchBufferSize;
     
     /**
      * @brief The required size, in bytes, of the scratch buffer used to refit the acceleration structure
      */
-    unsigned int refitScratchBufferSize;
+    NSUInteger refitScratchBufferSize;
 } MTLAccelerationStructureSizes;
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-07-17 21:43:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-07-31 13:13:27.000000000 -0400
@@ -11,9 +11,49 @@
 #import <Metal/MTLResource.h>
 #import <Metal/MTLFunctionHandle.h>
 
+/**
+ * @brief Signature defining what data is provided to an intersection function. The signature
+ * must match across the shading language declaration of the intersection function table,
+ * intersection functions in the table, and the intersector using the table.
+ */
+typedef NS_OPTIONS(NSUInteger, MTLIntersectionFunctionSignature) {
+	/**
+	 * @Brief No signature
+	 */
+	MTLIntersectionFunctionSignatureNone = 0,
+
+	/**
+	 * @brief The intersection functions are entitled to read the built-in instance_id as described in
+	 * the Metal Shading Language Guide.
+	 */
+	MTLIntersectionFunctionSignatureInstancing = (1 << 0),
+
+	/**
+	 * @brief The triangle intersection functions are entitled to to read the built-in barycentric_coord
+	 * and front_facing as described in the Metal Shading Language Guide.
+	 */
+	MTLIntersectionFunctionSignatureTriangleData = (1 << 1),
+
+	/**
+	 * @brief The intersection functions are entitled to query world_space_origin and
+	 * world_space_direction as described in the Metal Shading Language Guide.
+	 */
+	MTLIntersectionFunctionSignatureWorldSpaceData = (1 << 2)
+} MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0));
+
 MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
 @interface MTLIntersectionFunctionTableDescriptor : NSObject
 
+/*!
+ @method intersectionFunctionTableDescriptor
+ @abstract Create an autoreleased intersection function table descriptor
+ */
++ (nonnull MTLIntersectionFunctionTableDescriptor *)intersectionFunctionTableDescriptor;
+
+/*!
+* @property functionCount
+* @abstract The number of functions in the table.
+*/
 @property (nonatomic) NSUInteger functionCount;
 
 @end
@@ -29,5 +69,25 @@
 - (void)setFunction:(nullable id <MTLFunctionHandle>)function atIndex:(NSUInteger)index;
 - (void)setFunctions:(const id <MTLFunctionHandle> __nullable [__nonnull])functions withRange:(NSRange)range;
 
+/*
+ * @brief Initialize the function at the given index with a triangle intersection function
+ * with the given signature which always accepts ray/triangle intersections. If this method is
+ * not called and an intersection function is not otherwise set at the given index,
+ * ray/triangle intersections will be ignored if a call to the function at the given index
+ * would be required. Ray/triangle intersections are always accepted if an intersection
+ * function table is not provided.
+ */
+- (void)setOpaqueTriangleIntersectionFunctionWithSignature:(MTLIntersectionFunctionSignature)signature atIndex:(NSUInteger)index;
+
+/*
+ * @brief Initialize the function at the given range with a triangle intersection function
+ * with the given signature which always accepts ray/triangle intersections. If this method is
+ * not called and an intersection function is not otherwise set at an index in the given range,
+ * ray/triangle intersections will be ignored if a call to the function at that index
+ * would be required. Ray/triangle intersections are always accepted if an intersection
+ * function table is not provided.
+ */
+- (void)setOpaqueTriangleIntersectionFunctionWithSignature:(MTLIntersectionFunctionSignature)signature withRange:(NSRange)range;
+
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-07-17 19:07:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2020-07-31 03:18:48.000000000 -0400
@@ -1222,6 +1222,12 @@
   - Selector: 'setBuffers:offsets:withRange:'
     MethodKind: Instance
     SwiftPrivate: true
+  - Selector: 'setOpaqueTriangleIntersectionFunctionWithSignature:atIndex:'
+    SwiftName: setOpaqueTriangleIntersectionFunction(signature:index:)
+    MethodKind: Instance
+  - Selector: 'setOpaqueTriangleIntersectionFunctionWithSignature:withRange:'
+    SwiftName: setOpaqueTriangleIntersectionFunction(signature:range:)
+    MethodKind: Instance
 - Name: MTLAccelerationStructureCommandEncoder
   Methods:
   - Selector: 'buildAccelerationStructure:descriptor:scratchBuffer:scratchBufferOffset:'

```