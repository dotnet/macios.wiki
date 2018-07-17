#MPSRayIntersector.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-06-29 16:31:27.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-07-12 11:48:46.000000000 +0200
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
@@ -76,19 +78,19 @@
     vector_float3 max;
 
 #ifdef __cplusplus
-    _MPSAxisAlignedBoundingBox()
+    MPS_ALWAYS_INLINE _MPSAxisAlignedBoundingBox()
         : min(INFINITY),
           max(-INFINITY)
     {
     }
 
-    _MPSAxisAlignedBoundingBox(vector_float3 p)
+    MPS_ALWAYS_INLINE _MPSAxisAlignedBoundingBox(vector_float3 p)
         : min(p),
           max(p)
     {
     }
 
-    _MPSAxisAlignedBoundingBox(vector_float3 min, vector_float3 max)
+    MPS_ALWAYS_INLINE _MPSAxisAlignedBoundingBox(vector_float3 min, vector_float3 max)
         : min(min),
           max(max)
     {

```