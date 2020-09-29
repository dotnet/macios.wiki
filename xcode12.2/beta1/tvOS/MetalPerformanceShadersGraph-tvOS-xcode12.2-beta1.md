#MetalPerformanceShadersGraph.framework

``` diff
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h	2020-09-13 14:53:20.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h	2020-09-24 04:12:04.000000000 -0400
@@ -78,8 +78,20 @@
  *  @abstract   Create a constant op and return the result tensor
  *
  *  @param      scalar                          scalar to fill the entire tensor values with
- *  @param      shape                            shape of the output tensor, has to be statically shaped
- *  @param      dataType                     dataType of theconstant tensor
+ *  @param      dataType                     dataType of the constant tensor
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) constantWithScalar:(double) scalar
+                              dataType:(MPSDataType) dataType
+MPS_SWIFT_NAME( constant(_:dataType:) );
+
+/*!
+ *  @abstract   Create a constant op and return the result tensor
+ *
+ *  @param      scalar                          scalar to fill the entire tensor values with
+ *  @param      shape                            shape of the output tensor. @[], @[@1] or @[@-1] means that the shape will be resolved via shape inference at runtime
+ *  @param      dataType                     dataType of the constant tensor
  *
  *  @return     A valid MPSGraphTensor object.
  */

```