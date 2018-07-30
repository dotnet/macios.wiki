#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-07-12 05:48:46.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-07-27 10:06:47.000000000 -0400
@@ -676,6 +676,23 @@
 
 /*! @property   anchorBoxes
  *  @abstract   NSData containing the width and height for numberOfAnchorBoxes anchor boxes
+ *              This NSData should have 2 float values per anchor box which represent the width
+ *              and height of the anchor box.
+ *  @code
+ *              typedef struct anchorBox{
+ *                  float width;
+ *                  float height;
+ *              }anchorBox;
+ *
+ *
+ *              anchorBox_t gAnchorBoxes[MAX_NUM_ANCHOR_BOXES] = {
+ *                  {.width = 1.f, .height = 2.f},
+ *                  {.width = 1.f, .height = 1.f},
+ *                  {.width = 2.f, .height = 1.f},
+ *              };
+ *              NSData* labelsInputData = [NSData dataWithBytes: gAnchorBoxes length: MAX_NUM_ANCHOR_BOXES * sizeof(anchorBox)];
+ *  @endcode
+ *
  */
 @property (readwrite, nonatomic, nonnull, retain) NSData *anchorBoxes;
 
@@ -691,15 +708,16 @@
  *  @param      confidenceLossType          The type of confidence filter.
  *  @param      classesLossType             The type of classes filter.
  *  @param      reductionType               The type of a reduction operation to apply.
+ *  @param      anchorBoxes                 This is an NSData which has an array of anchorBoxes defined as a struct{ float width; float height; };
  *  @return     A valid MPSCNNYOLOLossDescriptor object or nil, if failure.
  */
-+(nullable MPSCNNYOLOLossDescriptor*) cnnLossDescriptorWithXYLossType:(MPSCNNLossType) XYLossType
-                                                           WHLossType:(MPSCNNLossType) WHLossType
-                                                   confidenceLossType:(MPSCNNLossType) confidenceLossType
-                                                      classesLossType:(MPSCNNLossType) classesLossType
-                                                        reductionType:(MPSCNNReductionType) reductionType
-                                                          anchorBoxes:(NSData*__nonnull) anchorBoxes
-                                                  numberOfAnchorBoxes:(NSUInteger) numberOfAnchorBoxes;
++(nonnull MPSCNNYOLOLossDescriptor*) cnnLossDescriptorWithXYLossType:(MPSCNNLossType) XYLossType
+                                                          WHLossType:(MPSCNNLossType) WHLossType
+                                                  confidenceLossType:(MPSCNNLossType) confidenceLossType
+                                                     classesLossType:(MPSCNNLossType) classesLossType
+                                                       reductionType:(MPSCNNReductionType) reductionType
+                                                         anchorBoxes:(NSData*__nonnull) anchorBoxes
+                                                 numberOfAnchorBoxes:(NSUInteger) numberOfAnchorBoxes;
 
 @end /* MPSCNNYOLOLossDescriptor */
 

```