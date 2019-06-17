#MPSRayIntersector.framework

``` diff
diff -ruN /tmp/59035-583/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h
--- /tmp/59035-583/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h	2019-06-17 14:06:49.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSQuadrilateralAccelerationStructure.h	2019-06-14 04:58:17.000000000 -0400
@@ -16,7 +16,7 @@
  *
  * @discussion See MPSPolygonAccelerationStructure for more information
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
 @interface MPSQuadrilateralAccelerationStructure : MPSPolygonAccelerationStructure
 
 /**
diff -ruN /tmp/59035-583/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h
--- /tmp/59035-583/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	2019-06-17 14:06:49.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSTriangleAccelerationStructure.h	2019-06-14 04:58:17.000000000 -0400
@@ -16,7 +16,7 @@
  *
  * @discussion See MPSPolygonAccelerationStructure for more information
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSTriangleAccelerationStructure : MPSPolygonAccelerationStructure
 
 /**

```