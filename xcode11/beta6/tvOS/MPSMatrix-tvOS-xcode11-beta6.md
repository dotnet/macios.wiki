#MPSMatrix.framework

``` diff
diff -ruN /tmp/343-10916/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h
--- /tmp/343-10916/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2019-08-19 19:27:29.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2019-08-08 04:09:14.000000000 -0400
@@ -111,8 +111,8 @@
 /*! @abstract   Initialize a copy operator
  *  @param      copyRows        The number of rows to copy for each copy operation
  *  @param      copyColumns     The number of matrix columns to copy in each copy operation
- *  @param      sourcesAreTransposed       If YES, the sources are in row major storage order
- *  @param      destinationsAreTransposed  If YES, the destinations are in row major storage order
+ *  @param      sourcesAreTransposed       If YES, the sources are in column major storage order
+ *  @param      destinationsAreTransposed  If YES, the destinations are in column major storage order
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                               copyRows: (NSUInteger) copyRows

```