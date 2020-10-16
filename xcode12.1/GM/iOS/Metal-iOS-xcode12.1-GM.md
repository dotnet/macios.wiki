# Metal.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h
--- /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	2020-09-09 11:30:43.000000000 -0400
+++ /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLAccelerationStructure.h	2020-09-30 21:20:20.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h
--- /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-09-09 11:32:46.000000000 -0400
+++ /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIntersectionFunctionTable.h	2020-09-30 21:20:20.000000000 -0400
@@ -42,7 +42,7 @@
 } MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0));
 
 MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLIntersectionFunctionTableDescriptor : NSObject <NSCopying>
+@interface MTLIntersectionFunctionTableDescriptor : NSObject
 
 /*!
  @method intersectionFunctionTableDescriptor
diff -ruN /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h
--- /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	2020-09-09 11:32:47.000000000 -0400
+++ /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLVisibleFunctionTable.h	2020-09-30 21:20:21.000000000 -0400
@@ -12,7 +12,7 @@
 #import <Metal/MTLFunctionHandle.h>
 
 MTL_EXPORT API_AVAILABLE(macos(11.0), ios(14.0))
-@interface MTLVisibleFunctionTableDescriptor : NSObject <NSCopying>
+@interface MTLVisibleFunctionTableDescriptor : NSObject
 
 /*!
  @method visibleFunctionTableDescriptor

```