#CoreML.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2017-08-03 21:18:02.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2017-10-24 03:43:57.000000000 -0400
@@ -26,3 +26,5 @@
 #import <CoreML/MLModel+MLModelCompilation.h>
 
 #import <CoreML/MLModelError.h>
+
+#import <CoreML/MLCustomLayer.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomLayer.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomLayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomLayer.h	2017-10-24 03:43:57.000000000 -0400
@@ -0,0 +1,64 @@
+//
+//  MLCustomLayer.h
+//  CoreML
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+
+#import <Foundation/Foundation.h>
+#include <CoreML/MLMultiArray.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol MTLTexture;
+@protocol MTLCommandBuffer;
+
+/*
+ * Protocol for specifying a custom layer implementation.
+ */
+API_AVAILABLE(macos(10.13.2), ios(11.2), watchos(4.2), tvos(11.2))
+@protocol MLCustomLayer <NSObject>
+
+/*
+ * Initialize the custom layer implementation. The dictionary contains the contents of the
+ * 'parameters' map from the model specification.
+ */
+- (nullable instancetype)initWithParameterDictionary:(NSDictionary<NSString *, id> *)params
+                                               error:(NSError **)error;
+
+/*
+ * The data encoded in the 'weights' field of the model specification will be loaded and made
+ * available to the implementation here.
+ */
+- (BOOL)receiveWeightData:(NSData *)weights
+                    error:(NSError **)error;
+
+/*
+ * Consumes and returns a 5D arrays of shapes. This will get called at load and run time.
+ */
+- (nullable NSArray<NSArray<NSNumber *> *> *)outputShapesForInputShapes:(NSArray<NSArray<NSNumber *> *> *)inputShapes
+                                                                  error:(NSError **)error;
+
+/*
+ * The inputs and outputs will have the shapes of the most recent call to outputShapesForInputShapes.
+ * Both inputs and outputs are pre-allocated. Should return NO on error.
+ */
+- (BOOL)evaluateOnCPUWithInputs:(NSArray<MLMultiArray *> *)inputs
+                        outputs:(NSArray<MLMultiArray *> *)outputs
+                          error:(NSError **)error;
+
+@optional
+/*
+ * Optional selector for encoding a shader implementing the custom layer to a command buffer.
+ * The execution of the buffer will occur inside Core ML. Providing this function does not guarantee
+ * GPU evaluation for each prediction. If not provided, the execution of this layer will always be
+ * on the CPU. Should return NO on error;
+ */
+- (BOOL)encodeGPUEvaluationInCommandBuffer:(id <MTLCommandBuffer>)commandBuffer
+                                    inputs:(NSArray<id<MTLTexture> > *)inputs
+                                   outputs:(NSArray<id<MTLTexture> > *)outputs
+                                     error:(NSError **)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h	2017-08-03 21:18:02.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h	2017-10-24 03:43:57.000000000 -0400
@@ -15,6 +15,7 @@
     MLModelErrorGeneric = 0,
     MLModelErrorFeatureType = 1,
     MLModelErrorIO = 3,
+    MLModelErrorCustomLayer API_AVAILABLE(macos(10.13.2), ios(11.2), watchos(4.2), tvos(11.2)) = 4,
 } MLModelError API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 NS_ASSUME_NONNULL_END

```