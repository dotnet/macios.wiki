#MPSRayIntersector.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	2018-07-12 05:49:22.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	2018-07-28 01:15:51.000000000 -0400
@@ -80,18 +80,18 @@
  * another acceleration structure containing the transformation matrix for each instance:
  *
  *     @code
- *     NSUInteger accelerationStructureIndexBufferLength = sizeof(uint32_t) * instanceCount;
+ *     NSUInteger instanceBufferLength = sizeof(uint32_t) * instanceCount;
  *    
- *     id <MTLBuffer> accelerationStructureIndexBuffer =
- *         [device newBufferWithLength:accelerationStructureIndexBufferLength
+ *     id <MTLBuffer> instanceBuffer =
+ *         [device newBufferWithLength:instanceBufferLength
  *                             options:MTLResourceStorageModeManaged];
  *    
- *     memcpy(accelerationStructureIndexBuffer.contents, instances,
- *         accelerationStructureIndexBufferLength);
- *     [accelerationStructureIndexBuffer
- *         didModifyRange:NSMakeRange(0, accelerationStructureIndexBufferLength)];
+ *     memcpy(instanceBuffer.contents, instances,
+ *         instanceBufferLength);
+ *     [instanceBuffer
+ *         didModifyRange:NSMakeRange(0, instanceBufferLength)];
  *    
- *     instanceAccel.accelerationStructureIndexBuffer = accelerationStructureIndexBuffer;
+ *     instanceAccel.instanceBuffer = instanceBuffer;
  *
  *     // Similar for transformation matrix buffer
  *     @endcode
@@ -159,13 +159,13 @@
  * @brief Buffer containing the 32 bit unsigned integer index into the acceleration structure array
  * for each instance
  */
-@property (nonatomic, retain) id <MTLBuffer> _Nullable accelerationStructureIndexBuffer;
+@property (nonatomic, retain) id <MTLBuffer> _Nullable instanceBuffer;
 
 /**
  * @brief Offset, in bytes, into the instance buffer. Defaults to 0 bytes. Must be aligned to 4
  * bytes.
  */
-@property (nonatomic) NSUInteger accelerationStructureIndexBufferOffset;
+@property (nonatomic) NSUInteger instanceBufferOffset;
 
 /**
  * @brief Buffer containing one column major matrix_float4x4 transformation matrix per instance
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-07-12 00:46:47.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-07-21 18:45:50.000000000 -0400
@@ -9,6 +9,8 @@
 #ifndef MPSRayIntersectorTypes_h
 #define MPSRayIntersectorTypes_h
 
+#define MPS_ALWAYS_INLINE __attribute__((always_inline)) inline
+
 #ifdef __METAL_VERSION__
 #include <metal_stdlib>
 
@@ -31,30 +33,30 @@
     };
 
 #ifdef __cplusplus
-    _MPSPackedFloat3()
+    MPS_ALWAYS_INLINE _MPSPackedFloat3()
         : x(0.0f), y(0.0f), z(0.0f)
     {
     }
 
-    _MPSPackedFloat3(float x, float y, float z)
+    MPS_ALWAYS_INLINE _MPSPackedFloat3(float x, float y, float z)
         : x(x), y(y), z(z)
     {
     }
 
-    _MPSPackedFloat3(vector_float3 xyz)
+    MPS_ALWAYS_INLINE _MPSPackedFloat3(vector_float3 xyz)
         : x(xyz.x), y(xyz.y), z(xyz.z)
     {
     }
 
-    operator vector_float3() const {
+    MPS_ALWAYS_INLINE operator vector_float3() const {
         return (vector_float3){ x, y, z };
     }
 
-    float & operator[](int idx) {
+    MPS_ALWAYS_INLINE float & operator[](int idx) {
         return elements[idx];
     }
 
-    const float & operator[](int idx) const {
+    MPS_ALWAYS_INLINE const float & operator[](int idx) const {
         return elements[idx];
     }
 #endif
@@ -76,13 +78,19 @@
     vector_float3 max;
 
 #ifdef __cplusplus
-    _MPSAxisAlignedBoundingBox()
+    MPS_ALWAYS_INLINE _MPSAxisAlignedBoundingBox()
         : min(INFINITY),
           max(-INFINITY)
     {
     }
 
-    _MPSAxisAlignedBoundingBox(vector_float3 min, vector_float3 max)
+    MPS_ALWAYS_INLINE _MPSAxisAlignedBoundingBox(vector_float3 p)
+        : min(p),
+          max(p)
+    {
+    }
+
+    MPS_ALWAYS_INLINE _MPSAxisAlignedBoundingBox(vector_float3 min, vector_float3 max)
         : min(min),
           max(max)
     {

```