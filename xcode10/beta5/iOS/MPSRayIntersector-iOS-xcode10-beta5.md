#MPSRayIntersector.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	2018-07-12 05:49:22.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSInstanceAccelerationStructure.h	2018-07-28 01:15:51.000000000 -0400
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

```