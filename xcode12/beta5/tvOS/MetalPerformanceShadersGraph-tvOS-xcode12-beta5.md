#MetalPerformanceShadersGraph.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h	2020-07-30 18:50:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h	2020-08-13 13:07:05.000000000 -0400
@@ -366,6 +366,19 @@
 MPS_SWIFT_NAME( clamp(_:min:max:name:) );
 
 
+
+#pragma mark - ConvenienceMathOps
+
+-(MPSGraphTensor *) divisionNoNaNWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                   secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                              name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( divisionNoNaN(_:_:name:) );
+
+-(MPSGraphTensor *) floorModuloWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                 secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                            name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( floorModulo(_:_:name:) );
+
 @end
 
 NS_ASSUME_NONNULL_END

```