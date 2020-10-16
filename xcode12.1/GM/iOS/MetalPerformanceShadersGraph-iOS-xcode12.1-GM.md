#MetalPerformanceShadersGraph.framework
https://github.com/xamarin/xamarin-macios/issues/8931

MPSGraphTensor was not bound in `xcode12``

``` diff
diff -ruN /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h
--- /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h	2020-09-09 11:29:50.000000000 -0400
+++ /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h	2020-09-30 21:17:26.000000000 -0400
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