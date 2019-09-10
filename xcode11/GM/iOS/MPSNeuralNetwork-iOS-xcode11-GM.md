#MPSNeuralNetwork.framework

``` diff
diff -ruN /tmp/930-3028/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h
--- /tmp/930-3028/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2019-09-10 16:30:04.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2019-08-30 02:50:12.000000000 -0400
@@ -50,7 +50,7 @@
          *  so we add that to the incoming gradient of value.
          */
         MPSNNRegularizationTypeL2 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)) = 2,
-    } API_AVAILABLE(macos(10.14), ios(12.0))
+    } NS_ENUM_AVAILABLE(10_14, 12_0)
 #if defined(DOXYGEN)
     MPSNNRegularizationType
 #endif

```