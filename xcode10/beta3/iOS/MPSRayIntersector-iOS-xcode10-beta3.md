#MPSRayIntersector.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-06-14 08:50:14.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2018-06-29 10:31:27.000000000 -0400
@@ -82,6 +82,12 @@
     {
     }
 
+    _MPSAxisAlignedBoundingBox(vector_float3 p)
+        : min(p),
+          max(p)
+    {
+    }
+
     _MPSAxisAlignedBoundingBox(vector_float3 min, vector_float3 max)
         : min(min),
           max(max)
@@ -215,7 +221,7 @@
      * @brief Index of the intersected primitive. Undefined if the ray does not intersect
      * a primitive or if the intersection type is MPSIntersectionTypeAny.
      */
-    int primitiveIndex;
+    unsigned int primitiveIndex;
 } MPSIntersectionDistancePrimitiveIndex;
 
 /**
@@ -239,7 +245,7 @@
      * @brief Index of the intersected primitive. Undefined if the ray does not intersect
      * a primitive or if the intersection type is MPSIntersectionTypeAny.
      */
-    int primitiveIndex;
+    unsigned int primitiveIndex;
 
     /**
      * @brief The first two barycentric coordinates U and V of the intersection point. The
@@ -269,14 +275,14 @@
      * @brief Index of the intersected primitive. Undefined if the ray does not intersect
      * a primitive or if the intersection type is MPSIntersectionTypeAny.
      */
-    int primitiveIndex;
+    unsigned int primitiveIndex;
 
     /**
      * @brief Index of the intersected instance. Undefined if the ray does not intersect a
      * primitive, if the acceleration structure is not an instance acceleration structure,
      * or if the intersection type is MPSIntersectionTypeAny.
      */
-    int instanceIndex;
+    unsigned int instanceIndex;
 } MPSIntersectionDistancePrimitiveIndexInstanceIndex;
 
 /**
@@ -300,14 +306,14 @@
      * @brief Index of the intersected primitive. Undefined if the ray does not intersect
      * a primitive or if the intersection type is MPSIntersectionTypeAny.
      */
-    int primitiveIndex;
+    unsigned int primitiveIndex;
 
     /**
      * @brief Index of the intersected instance. Undefined if the ray does not intersect a
      * primitive, if the acceleration structure is not an instance acceleration structure,
      * or if the intersection type is MPSIntersectionTypeAny.
      */
-    int instanceIndex;
+    unsigned int instanceIndex;
 
     /**
      * @brief The first two barycentric coordinates U and V of the intersection point. The

```