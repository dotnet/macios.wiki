#MetalPerformanceShaders.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.apinotes /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.apinotes
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.apinotes	2018-07-21 16:12:13.000000000 -0400
@@ -0,0 +1,22 @@
+---
+Name: MetalPerformanceShaders
+SwiftVersions:
+- Version: 4
+  Classes:
+  - Name: MPSImageCopyToMatrix
+    Methods:
+    - Selector: 'encodeToCommandBuffer:sourceImage:destinationMatrix:'
+      SwiftName: encode(commandBuffer:sourceTexture:destinationMatrix:)
+      MethodKind: Instance
+  - Name: MPSCNNLossDescriptor
+    Methods:
+    - Selector: 'cnnLossDescriptorWithType:reductionType:'
+      NullabilityOfRet: O
+      MethodKind: Class
+    - Selector: 'init'
+      NullabilityOfRet: O
+      MethodKind: Instance
+      Availability: nonswift
+  Enumerators:
+  - Name: MPSNNConvolutionAccumulatorPrecisionOptionHalf
+    SwiftName: none

```