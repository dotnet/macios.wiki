#CoreML.framework

``` diff
diff -ruN /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes
--- /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes	2017-10-24 03:43:57.000000000 -0400
+++ /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes	2017-10-30 00:01:40.000000000 -0400
@@ -35,3 +35,17 @@
     - Selector: 'featureValueForName:'
       SwiftName: featureValue(for:)
       MethodKind: Instance
+  - Name: MLCustomLayer
+    Methods:
+    - Selector: 'initWithParameterDictionary:error:'
+      SwiftName: init(parameters:)
+      MethodKind: Instance
+    - Selector: 'outputShapesForInputShapes:error:'
+      SwiftName: outputShapes(forInputShapes:)
+      MethodKind: Instance
+    - Selector: 'evaluateOnCPUWithInputs:outputs:error:'
+      SwiftName: evaluate(inputs:outputs:)
+      MethodKind: Instance
+    - Selector: 'encodeToCommandBuffer:inputs:outputs:error:'
+      SwiftName: encode(commandBuffer:inputs:outputs:)
+      MethodKind: Instance
diff -ruN /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomLayer.h /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomLayer.h
--- /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomLayer.h	2017-10-24 03:43:57.000000000 -0400
+++ /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomLayer.h	2017-10-30 00:01:40.000000000 -0400
@@ -5,7 +5,7 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
-#include <CoreML/MLMultiArray.h>
+#import <CoreML/MLMultiArray.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,31 +16,45 @@
  * Protocol for specifying a custom layer implementation.
  */
 API_AVAILABLE(macos(10.13.2), ios(11.2), watchos(4.2), tvos(11.2))
-@protocol MLCustomLayer <NSObject>
+@protocol MLCustomLayer
 
 /*
  * Initialize the custom layer implementation. The dictionary contains the contents of the
- * 'parameters' map from the model specification.
+ * 'parameters' map from the model specification. This function is called once on model load.
+ * We expect the implementation to return 'nil' and set an error in the event of failure
+ * initializing the object.
  */
-- (nullable instancetype)initWithParameterDictionary:(NSDictionary<NSString *, id> *)params
+- (nullable instancetype)initWithParameterDictionary:(NSDictionary<NSString *, id> *)parameters
                                                error:(NSError **)error;
 
 /*
  * The data encoded in the 'weights' field of the model specification will be loaded and made
- * available to the implementation here.
- */
-- (BOOL)receiveWeightData:(NSData *)weights
-                    error:(NSError **)error;
-
-/*
- * Consumes and returns a 5D arrays of shapes. This will get called at load and run time.
+ * available to the implementation here, with one entry of the array for each entry in the 'repeated'
+ * weights field in the Core ML neural network specification . This is called when the model is loaded,
+ * but is a separate call from the initialization. The pointer to weights should be stored, but modifying
+ * or copying its contents can significantly increase an app's memory footprint. The implementation
+ * should return 'YES' on success, or return 'NO' and set an error in the event of a failure.
+ */
+- (BOOL)setWeightData:(NSArray<NSData *> *)weights
+                error:(NSError **)error;
+
+/*
+ * For the given input shapes, the implementation needs to return the output shape produced by this layer.
+ * This will be called at least once at load time, and will be called any time the size of the inputs changes
+ * in a call to predict. Consumes and returns 5D arrays of shapes in the usual Core ML convention - (Sequence,
+ * Batch, Channel Height, Width). See the Core ML neural network protobuf specification for more details
+ * about how layers use these dimensions. This will get called at load and run time. In the event of an error
+ * the implementation should return 'nil' and set an error.
  */
 - (nullable NSArray<NSArray<NSNumber *> *> *)outputShapesForInputShapes:(NSArray<NSArray<NSNumber *> *> *)inputShapes
                                                                   error:(NSError **)error;
 
 /*
- * The inputs and outputs will have the shapes of the most recent call to outputShapesForInputShapes.
- * Both inputs and outputs are pre-allocated. Should return NO on error.
+ * For the given inputs, populate the provide output memory. This will be called for each evaluation performed
+ * on the CPU. The inputs and outputs will have the shapes of the most recent call to outputShapesForInputShapes.
+ * The memory for both input and output arrays are preallocated, and should not be copied or moved. The
+ * implementation should not alter the inputs. Should return 'YES' on sucess, or 'NO' and set the error on
+ * failure.
  */
 - (BOOL)evaluateOnCPUWithInputs:(NSArray<MLMultiArray *> *)inputs
                         outputs:(NSArray<MLMultiArray *> *)outputs
@@ -51,12 +65,13 @@
  * Optional selector for encoding a shader implementing the custom layer to a command buffer.
  * The execution of the buffer will occur inside Core ML. Providing this function does not guarantee
  * GPU evaluation for each prediction. If not provided, the execution of this layer will always be
- * on the CPU. Should return NO on error;
+ * on the CPU. Should return 'YES' on sucessfully encoding, or 'NO' and set an error if the encoding
+ * fails.
  */
-- (BOOL)encodeGPUEvaluationInCommandBuffer:(id <MTLCommandBuffer>)commandBuffer
-                                    inputs:(NSArray<id<MTLTexture> > *)inputs
-                                   outputs:(NSArray<id<MTLTexture> > *)outputs
-                                     error:(NSError **)error;
+- (BOOL)encodeToCommandBuffer:(id<MTLCommandBuffer>)commandBuffer
+                       inputs:(NSArray<id<MTLTexture>> *)inputs
+                      outputs:(NSArray<id<MTLTexture>> *)outputs
+                        error:(NSError **)error;
 
 @end
 

```