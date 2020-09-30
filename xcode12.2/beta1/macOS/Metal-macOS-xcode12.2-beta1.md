#Metal.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	2020-09-13 14:51:59.000000000 -0400
@@ -37,7 +37,7 @@
     MTLAccelerationStructureUsagePreferFastBuild = (1 << 1),
 } API_AVAILABLE(macos(11.0), ios(14.0));
 
-typedef NS_OPTIONS(unsigned int, MTLAccelerationStructureInstanceOptions) {
+typedef NS_OPTIONS(uint32_t, MTLAccelerationStructureInstanceOptions) {
     /**
      * @brief No options
      */
@@ -207,17 +207,17 @@
     /**
      * @brief Instance mask used to ignore geometry during ray tracing
      */
-    unsigned int mask;
+    uint32_t mask;
 
     /**
      * @brief Used to index into intersection function tables
      */
-    unsigned int intersectionFunctionTableOffset;
+    uint32_t intersectionFunctionTableOffset;
     
     /**
      * @brief Acceleration structure index to use for this instance
      */
-    unsigned int accelerationStructureIndex;
+    uint32_t accelerationStructureIndex;
 } MTLAccelerationStructureInstanceDescriptor;
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h	2020-08-13 09:33:02.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructureTypes.h	2020-09-13 01:06:02.000000000 -0400
@@ -42,9 +42,9 @@
 
 #ifdef __cplusplus
     _MTLPackedFloat4x3() {
-        columns[0] = MTLPackedFloat3(1.0f, 0.0f, 0.0f);
-        columns[1] = MTLPackedFloat3(0.0f, 1.0f, 0.0f);
-        columns[2] = MTLPackedFloat3(0.0f, 0.0f, 1.0f);
+        columns[0] = MTLPackedFloat3(0.0f, 0.0f, 0.0f);
+        columns[1] = MTLPackedFloat3(0.0f, 0.0f, 0.0f);
+        columns[2] = MTLPackedFloat3(0.0f, 0.0f, 0.0f);
         columns[3] = MTLPackedFloat3(0.0f, 0.0f, 0.0f);
     }
     
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-08-13 13:18:33.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-09-14 12:40:47.000000000 -0400
@@ -42,7 +42,7 @@
 } MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0));
 
 MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLIntersectionFunctionTableDescriptor : NSObject
+@interface MTLIntersectionFunctionTableDescriptor : NSObject <NSCopying>
 
 /*!
  @method intersectionFunctionTableDescriptor
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	2020-08-13 13:18:34.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	2020-09-14 12:40:48.000000000 -0400
@@ -12,7 +12,7 @@
 #import <Metal/MTLFunctionHandle.h>
 
 MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLVisibleFunctionTableDescriptor : NSObject
+@interface MTLVisibleFunctionTableDescriptor : NSObject <NSCopying>
 
 /*!
  @method visibleFunctionTableDescriptor

```