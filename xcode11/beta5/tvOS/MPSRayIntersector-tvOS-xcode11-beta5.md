#MPSRayIntersector.framework

``` diff
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructure.h	2019-07-25 17:47:28.000000000 -0400
@@ -20,7 +20,7 @@
 /**
  * @brief A block of code invoked when an operation on an MPSAccelerationStructure is completed
  */
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 typedef void (^MPSAccelerationStructureCompletionHandler)(MPSAccelerationStructure * _Nullable);
 
 /**
@@ -55,7 +55,7 @@
      * triangle counts, the acceleration structure may be built on the CPU. This option will force
      * the acceleration structure to be always be built on the GPU whenever possible.
      */
-    MPSAccelerationStructureUsagePreferGPUBuild MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 4,
+    MPSAccelerationStructureUsagePreferGPUBuild MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) = 4,
 
     /**
      * @brief Prefer building the acceleration structure on the CPU. By default, the acceleration
@@ -63,8 +63,8 @@
      * building on the CPU. However, in some cases it may be preferable to build on the CPU such as
      * to avoid framerate hitches when the GPU is rendering the user interface.
      */
-    MPSAccelerationStructureUsagePreferCPUBuild  MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 8,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+    MPSAccelerationStructureUsagePreferCPUBuild  MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) = 8,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /**
  * @brief Possible values of the acceleration structure status property
@@ -79,7 +79,7 @@
      * @brief The acceleration structure has finished building
      */
     MPSAccelerationStructureStatusBuilt = 1
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /**
  * @brief A data structure built over geometry used to accelerate ray tracing
@@ -319,7 +319,7 @@
  * However, it is safe to encode intersection tests with a single acceleration structure
  * from multiple threads as long as each thread uses its own MPSRayIntersector.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSAccelerationStructure : MPSKernel <NSSecureCoding, NSCopying>
 
 /**
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSAccelerationStructureGroup.h	2019-07-25 17:56:55.000000000 -0400
@@ -22,7 +22,7 @@
  * limited by the Metal device's buffer size limits. Therefore, do not group acceleration
  * structures unless they are likely to be used in the same instance acceleration structure.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSAccelerationStructureGroup : NSObject
 
 /**
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	2019-07-25 17:47:28.000000000 -0400
@@ -32,7 +32,7 @@
      * independently.
      */
     MPSTransformTypeIdentity = 1
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /**
  * @brief An acceleration structure built over instances of other acceleration structures
@@ -141,7 +141,7 @@
  *
  * See MPSAccelerationStructure for more information
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSInstanceAccelerationStructure : MPSAccelerationStructure
 
 /**
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonAccelerationStructure.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonAccelerationStructure.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonAccelerationStructure.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonAccelerationStructure.h	2019-07-25 17:55:28.000000000 -0400
@@ -22,14 +22,14 @@
      * @brief Quadrilaterals with four vertices
      */
     MPSPolygonTypeQuadrilateral = 1,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /**
  * @brief An acceleration structure built over polygonal shapes
  *
  * @discussion See MPSAccelerationStructure for more information
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSPolygonAccelerationStructure : MPSAccelerationStructure
 
 /**
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonBuffer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonBuffer.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonBuffer.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSPolygonBuffer.h	2019-07-25 17:56:55.000000000 -0400
@@ -14,7 +14,7 @@
 /**
  * @brief A vertex buffer and optional index and mask buffer for a set of polygons
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSPolygonBuffer : NSObject <NSCopying, NSSecureCoding>
 
 /**
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h	2019-07-25 17:56:55.000000000 -0400
@@ -16,7 +16,7 @@
  *
  * @discussion See MPSPolygonAccelerationStructure for more information
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSQuadrilateralAccelerationStructure : MPSPolygonAccelerationStructure
 
 /**
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersector.h	2019-07-25 17:55:28.000000000 -0400
@@ -38,7 +38,7 @@
      * MPSIntersectionTypeNearest and is well suited to shadow and occlusion rays.
      */
     MPSIntersectionTypeAny = 1,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /**
  * @brief Options for the MPSRayIntersector triangle intersection test type property
@@ -55,7 +55,7 @@
      * than MPSTriangleIntersectionTestTypeDefault.
      */
     MPSTriangleIntersectionTestTypeWatertight = 1,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /**
  * @brief Options for the MPSRayIntersector bounding box intersection test type property
@@ -92,8 +92,8 @@
      * randomized ray distributions. However, synthetic ray distributions or orthographic
      * projections can generate these rays.
      */
-    MPSBoundingBoxIntersectionTestTypeFast MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 2,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+    MPSBoundingBoxIntersectionTestTypeFast MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) = 2,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /**
  * @brief Options for the MPSRayIntersector ray mask options property
@@ -113,7 +113,7 @@
      * @brief Enable instance masks
      */
     MPSRayMaskOptionInstance = 2,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /**
  * @brief Options for the MPSRayIntersector ray data type property
@@ -137,8 +137,8 @@
     /**
      * @brief Use the MPSPackedRayOriginDirection struct type
      */
-    MPSRayDataTypePackedOriginDirection MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 3,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+    MPSRayDataTypePackedOriginDirection MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) = 3,
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /**
  * @brief Intersection data type options
@@ -168,7 +168,7 @@
      * @brief Use the DistancePrimitiveIndexInstanceIndexCoordinates struct type
      */
     MPSIntersectionDataTypeDistancePrimitiveIndexInstanceIndexCoordinates = 4,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /**
  * @brief Options for the MPSRayIntersector ray mask operator property
@@ -225,7 +225,7 @@
      * @brief Accept the intersection if (primitive mask >= ray mask) != 0.
      */
     MPSRayMaskOperatorGreaterThanOrEqualTo = 9,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /**
  * @class MPSRayIntersector
@@ -613,7 +613,7 @@
  * intersection tests from multiple threads result in undefined behavior. Instead, multiple
  * threads should copy or create their own MPSRayIntersectors.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSRayIntersector : MPSKernel <NSSecureCoding, NSCopying>
 
 /**
@@ -680,7 +680,7 @@
  * @brief The operator to apply to determine whether to accept an intersection between a ray and a
  * primitive or instance. Defaults to MPSRayMaskOperatorAnd.
  */
-@property (nonatomic) MPSRayMaskOperator rayMaskOperator MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+@property (nonatomic) MPSRayMaskOperator rayMaskOperator MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /**
  * @brief Offset, in bytes, between consecutive rays in the ray buffer. Defaults to 0, indicating
@@ -717,13 +717,13 @@
  * @brief Ray index data type. Defaults to MPSDataTypeUInt32. Only MPSDataTypeUInt16 and
  * MPSDataTypeUInt32 are supported.
  */
-@property (nonatomic) MPSDataType rayIndexDataType MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+@property (nonatomic) MPSDataType rayIndexDataType MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /**
  * @brief Global ray mask. Defaults to 0xFFFFFFFF. This value will be logically AND-ed with the
  * per-ray mask if the ray data type contains a mask.
  */
-@property (nonatomic) unsigned int rayMask MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+@property (nonatomic) unsigned int rayMask MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 - (nonnull instancetype)init NS_UNAVAILABLE;
 
@@ -866,7 +866,7 @@
                             rayIndexCount:(NSUInteger)rayIndexCount
                     accelerationStructure:(nonnull MPSAccelerationStructure *)accelerationStructure
     MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayBuffer:rayBufferOffset:rayIndexBuffer:rayIndexBufferOffset:intersectionBuffer:intersectionBufferOffset:rayIndexCount:accelerationStructure:))
-    MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+    MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /**
  * @brief Schedule intersection tests between rays and an acceleration structure with a ray count
@@ -907,7 +907,7 @@
                 rayIndexCountBufferOffset:(NSUInteger)rayIndexCountBufferOffset
                     accelerationStructure:(nonnull MPSAccelerationStructure *)accelerationStructure
                     MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayBuffer:rayBufferOffset:rayIndexBuffer:rayIndexBufferOffset:intersectionBuffer:intersectionBufferOffset:rayIndexCountBuffer:rayIndexCountBufferOffset:accelerationStructure:))
-                    MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+                    MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /**
  * @brief Schedule intersection tests between rays and an acceleration structure, where rays and
@@ -970,7 +970,7 @@
                       intersectionTexture:(nonnull id <MTLTexture>)intersectionTexture
                     accelerationStructure:(nonnull MPSAccelerationStructure *)accelerationStructure
     MPS_SWIFT_NAME(encodeIntersection(commandBuffer:intersectionType:rayTexture:intersectionTexture:accelerationStructure:))
-    MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+    MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 @end
 #endif
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSRayIntersectorTypes.h	2019-07-25 17:52:15.000000000 -0400
@@ -13,6 +13,7 @@
 
 #ifdef __METAL_VERSION__
 #include <metal_stdlib>
+#include <simd/simd.h>
 
 using namespace metal;
 
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h	2019-07-25 17:56:55.000000000 -0400
@@ -30,7 +30,7 @@
      * is best for images with motion.
      */
     MPSTemporalWeightingExponentialMovingAverage = 1,
-} MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+} MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /**
  * @brief Reduces noise in images rendered with Monte Carlo ray tracing methods
@@ -105,7 +105,7 @@
  * Refer to "Spatiotemporal Variance-Guided Filtering: Real-Time Reconstruction for Path-Traced
  * Global Illumination" for more information.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSSVGF : MPSKernel <NSSecureCoding, NSCopying>
 
 /**
@@ -606,7 +606,7 @@
  * by an MPSSVGFDenoiser object to allocate and reuse intermediate and output textures during the
  * denoising process.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @protocol MPSSVGFTextureAllocator <NSObject>
 
 /**
@@ -630,7 +630,7 @@
  * textures which is checked first when a texture is requested. If there is no suitable texture in
  * the cache, allocates a texture directly from the Metal device.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSSVGFDefaultTextureAllocator : NSObject <MPSSVGFTextureAllocator>
 
 /**
@@ -701,7 +701,7 @@
  *     id <MTLTexture> cleanTexture = denoiser.destinationTexture;
  *     @endcode
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSSVGFDenoiser : NSObject
 
 /**
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTemporalAA.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTemporalAA.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTemporalAA.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTemporalAA.h	2019-07-25 17:56:55.000000000 -0400
@@ -28,7 +28,7 @@
  *
  * For reference, see "High-Quality Temporal Supersampling" by Karis.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSTemporalAA : MPSKernel <NSSecureCoding, NSCopying>
 
 /**
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	2019-07-25 17:56:55.000000000 -0400
@@ -16,7 +16,7 @@
  *
  * @discussion See MPSPolygonAccelerationStructure for more information
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSTriangleAccelerationStructure : MPSPolygonAccelerationStructure
 
 /**

```