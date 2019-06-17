#MPSMatrix.framework

``` diff
diff -ruN /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h
--- /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2019-06-17 14:07:54.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2019-06-13 23:53:36.000000000 -0400
@@ -22,7 +22,7 @@
 #endif
 {
     // Generate random bits according to the distribution of the underlying generator.
-    MPSMatrixRandomDistributionDefault    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13)) MPS_SWIFT_NAME(default)           = 1U,
+    MPSMatrixRandomDistributionDefault    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13)) MPS_SWIFT_NAME(default) = 1U,
     
     // Generate uniformly distributed random floating point values in the interval [0, 1).
     MPSMatrixRandomDistributionUniform    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13)) MPS_SWIFT_NAME(uniform) = 2U
@@ -121,7 +121,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
 
 /*!
- *  @abstract   Encode a MPSKernel into a command Buffer.
+ *  @abstract   Encode a MPSMatrixRandom kernel into a command Buffer.
  *  @param      commandBuffer       A valid MTLCommandBuffer to receive the encoded filter
  *  @param      destinationVector   A valid MPSVector to contain the result.
  */
@@ -129,6 +129,15 @@
             destinationVector: (MPSVector* __nonnull) destinationVector
 MPS_SWIFT_NAME(encode(commandBuffer:destinationVector:));
 
+/*!
+ *  @abstract   Encode a MPSMatrixRandom kernel into a command Buffer.
+ *  @param      commandBuffer       A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      destinationMatrix   A valid MPSMatrix to contain the result.
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+            destinationMatrix: (MPSMatrix* __nonnull) destinationMatrix
+MPS_SWIFT_NAME(encode(commandBuffer:destinationMatrix:));
+
 @end  /* MPSMatrixRandom */
 
 /*!

```