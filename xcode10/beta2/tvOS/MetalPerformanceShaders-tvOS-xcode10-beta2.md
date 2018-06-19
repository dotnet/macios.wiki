#MetalPerformanceShaders.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h	2018-05-19 02:31:19.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h	2018-06-10 22:22:55.000000000 -0400
@@ -5,16 +5,19 @@
  *  @copyright Copyright (c) 2015 Apple Inc. All rights reserved.
  */
 
+#ifndef __METAL_VERSION__
 #import <MPSCore/MPSCore.h>
 #import <MPSImage/MPSImage.h>
 #import <MPSMatrix/MPSMatrix.h>
 #import <MPSNeuralNetwork/MPSNeuralNetwork.h>
+#endif
 #import <MPSRayIntersector/MPSRayIntersector.h>
 
 #ifdef __cplusplus
 extern "C" {
 #endif
 
+#ifndef __METAL_VERSION__
 /*!
  *  MPSSupportsMTLDevice
  *  @abstract   Determine whether a MetalPerformanceShaders.framework  supports a MTLDevice.
@@ -1299,6 +1302,7 @@
  *
  *  One more thing, we added the MPSRayIntersector subframework for ray tracing.
  */
+#endif
 
 #ifdef __cplusplus
 }

```