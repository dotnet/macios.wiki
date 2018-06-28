#CoreML.framework
https://github.com/xamarin/xamarin-macios/pull/4359

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes	2018-05-17 00:27:33.000000000 -0700
@@ -21,6 +21,17 @@
     - Selector: 'undefinedFeatureValueWithType:'
       SwiftName: init(undefined:)
       MethodKind: Class
+  - Name: MLSequence
+    Methods:
+    - Selector: 'emptySequenceWithType:'
+      SwiftName: init(empty:)
+      MethodKind: Class
+    - Selector: 'sequenceWithStringArray:'
+      SwiftName: init(strings:)
+      MethodKind: Class
+    - Selector: 'sequenceWithInt64Array:'
+      SwiftName: init(int64s:)
+      MethodKind: Class
   - Name: MLModel
     Methods:
     - Selector: 'predictionFromFeatures:error:'
@@ -29,12 +40,36 @@
     - Selector: 'predictionFromFeatures:options:error:'
       SwiftName: prediction(from:options:)
       MethodKind: Instance
+    - Selector: 'predictionsFromBatch:options:error:'
+      SwiftName: predictions(from:options:)
+      MethodKind: Instance
+  - Name: MLArrayBatchProvider
+    Methods:
+    - Selector: 'initWithFeatureProviderArray:'
+      SwiftName: init(array:)
+      MethodKind: Instance
 Protocols:
   - Name: MLFeatureProvider
     Methods:
     - Selector: 'featureValueForName:'
       SwiftName: featureValue(for:)
       MethodKind: Instance
+  - Name: MLBatchProvider
+    Methods:
+    - Selector: 'featuresAtIndex:'
+      SwiftName: features(at:)
+      MethodKind: Instance
+  - Name: MLCustomModel
+    Methods:
+    - Selector: 'initWithModelDescription:parameterDictionary:error:'
+      SwiftName: init(modelDescription:parameters:)
+      MethodKind: Instance
+    - Selector: 'predictionFromFeatures:options:error:'
+      SwiftName: prediction(from:options:)
+      MethodKind: Instance
+    - Selector: 'predictionsFromBatch:options:error:'
+      SwiftName: predictions(from:options:)
+      MethodKind: Instance
   - Name: MLCustomLayer
     Methods:
     - Selector: 'initWithParameterDictionary:error:'
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2018-05-30 21:10:56.000000000 -0700
@@ -12,11 +12,22 @@
 #import <CoreML/MLFeatureDescription.h>
 #import <CoreML/MLFeatureProvider.h>
 #import <CoreML/MLDictionaryFeatureProvider.h>
+#import <CoreML/MLBatchProvider.h>
+#import <CoreML/MLArrayBatchProvider.h>
 #import <CoreML/MLMultiArray.h>
+#import <CoreML/MLSequence.h>
 
 #import <CoreML/MLMultiArrayConstraint.h>
 #import <CoreML/MLImageConstraint.h>
 #import <CoreML/MLDictionaryConstraint.h>
+#import <CoreML/MLSequenceConstraint.h>
+
+#import <CoreML/MLImageSize.h>
+#import <CoreML/MLImageSizeConstraint.h>
+#import <CoreML/MLImageSizeConstraintType.h>
+
+#import <CoreML/MLMultiArrayShapeConstraint.h>
+#import <CoreML/MLMultiArrayShapeConstraintType.h>
 
 #import <CoreML/MLModel.h>
 #import <CoreML/MLModelDescription.h>
@@ -28,3 +39,5 @@
 #import <CoreML/MLModelError.h>
 
 #import <CoreML/MLCustomLayer.h>
+#import <CoreML/MLCustomModel.h>
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLArrayBatchProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLArrayBatchProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLArrayBatchProvider.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLArrayBatchProvider.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,31 @@
+//
+//  MLArrayBatchProvider.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CoreML/MLBatchProvider.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * A concrete convenience class conforming to MLBatchProvider.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+@interface MLArrayBatchProvider : NSObject<MLBatchProvider>
+
+@property (readonly, nonatomic) NSArray<id<MLFeatureProvider>> *array;
+
+/// Initalize with an array of feature providers
+- (instancetype)initWithFeatureProviderArray:(NSArray<id<MLFeatureProvider>> *)array;
+
+/// Initialize with a dictionary which maps feature names to an array of values [String : [Any]]
+/// Error is returned if all arrays do not have equal length or if array values
+/// for a specific feature name do not have the same type or not expressible as MLFeatureValue
+- (nullable instancetype)initWithDictionary:(NSDictionary<NSString *, NSArray *> *)dictionary
+                                      error:(NSError **)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLBatchProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLBatchProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLBatchProvider.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLBatchProvider.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,34 @@
+//
+//  MLBatchProvider.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol MLFeatureProvider;
+
+/*!
+ * Protocol for accessing a collection of feature providers
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+@protocol MLBatchProvider
+
+/// Total number of feature providers
+@property (readonly, nonatomic) NSInteger count;
+
+/// Indexed access to collection
+- (id<MLFeatureProvider>)featuresAtIndex:(NSInteger)index;
+
+// Deprecated, do not use
+@optional
+
+@property (readonly, nonatomic) NSInteger featureProviderCount NS_DEPRECATED(10_14, 10_14, 12_0, 12_0, "Use count instead. If this is code generated for you please regenerate it with the latest coremlcompiler");
+- (nullable id<MLFeatureProvider>)featureProviderAtIndex:(NSInteger)index NS_DEPRECATED(10_14, 10_14, 12_0, 12_0, "Use featuresAtIndex instead. If this is code generated for you please regenerate it with the latest coremlcompiler");
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomModel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomModel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomModel.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLCustomModel.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,53 @@
+//
+//  MLCustomLayer.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <CoreML/MLModelDescription.h>
+#import <CoreML/MLFeatureProvider.h>
+#import <CoreML/MLBatchProvider.h>
+#import <CoreML/MLPredictionOptions.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ * Protocol for specifying a custom model implementation.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+@protocol MLCustomModel
+
+/*
+ * Initialize the custom model implementation. The model description describes the input
+ * and output feature types and metadata in the Model specificaiton.
+ * The parameter dictionary contains the contents of the 'parameters' map from the CustomModel specification.
+ * This function is called once on model load.
+ * We expect the implementation to return 'nil' and set an error in the event of failure
+ * initializing the object.
+ */
+- (nullable instancetype)initWithModelDescription:(MLModelDescription *)modelDescription
+                              parameterDictionary:(NSDictionary<NSString *, id> *)parameters
+                                            error:(NSError **)error;
+
+
+/*
+ * Required implemenationat of a single sample input prediction.
+ */
+- (nullable id<MLFeatureProvider>)predictionFromFeatures:(id<MLFeatureProvider>)input
+                                                 options:(MLPredictionOptions *)options
+                                                   error:(NSError **)error;
+
+
+@optional
+
+/// Batch prediction with explict options, if not implemented the single input predictionFromFeatures:options:error will be used
+- (nullable id<MLBatchProvider>)predictionsFromBatch:(id<MLBatchProvider>)inputBatch
+                                             options:(MLPredictionOptions *)options
+                                               error:(NSError **)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h	2018-05-30 21:10:56.000000000 -0700
@@ -5,7 +5,9 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 #import <CoreML/MLFeatureProvider.h>
+#import <CoreML/MLFeatureValue.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h	2018-05-30 21:10:56.000000000 -0700
@@ -11,6 +11,7 @@
 #import <CoreML/MLDictionaryConstraint.h>
 #import <CoreML/MLMultiArrayConstraint.h>
 #import <CoreML/MLImageConstraint.h>
+#import <CoreML/MLSequenceConstraint.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -49,6 +50,9 @@
 /// Constraint when type == MLFeatureTypeDictionary, nil otherwise
 @property (readonly, nullable, nonatomic) MLDictionaryConstraint *dictionaryConstraint;
 
+/// Constraint when type == MLFeatureTypeSequence, nil otherwise
+@property (readonly, nullable, nonatomic) MLSequenceConstraint *sequenceConstraint API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureProvider.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureProvider.h	2018-05-30 21:10:56.000000000 -0700
@@ -5,6 +5,7 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 #import <CoreML/MLFeatureValue.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureType.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureType.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureType.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureType.h	2018-05-30 21:10:56.000000000 -0700
@@ -11,9 +11,6 @@
  * Supported data type enumeration
  */
 typedef NS_ENUM(NSInteger, MLFeatureType) {
-    // MUST be kept in sync with DataTypes.proto in libmlmodelspec!
-    // TODO -- make this handle parameterized types and remove constraints
-    // in the Objective-C layer.
 
     MLFeatureTypeInvalid = 0,
 
@@ -35,6 +32,9 @@
     /// Numerically weighted hashable objects (e.g. word counts)
     MLFeatureTypeDictionary = 6,
 
+    /// MLSequence. Ordered collection of feature values with the same type
+    MLFeatureTypeSequence API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) = 7,
+
 } API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h	2018-05-30 21:10:56.000000000 -0700
@@ -6,9 +6,9 @@
 //
 
 #import <Foundation/Foundation.h>
-#import <TargetConditionals.h>
 #import <CoreML/MLFeatureType.h>
 #import <CoreML/MLMultiArray.h>
+#import <CoreML/MLSequence.h>
 #import <CoreVideo/CVPixelBuffer.h>
 
 
@@ -47,12 +47,16 @@
 /// Populated value if the type is MLFeatureTypeImage
 @property (readonly, nullable, nonatomic) CVPixelBufferRef imageBufferValue;
 
+/// Populated value if the type is MLFeatureTypeSequence
+@property (readonly, nullable, nonatomic) MLSequence *sequenceValue API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
 /// Hold an object with the specified value
 + (instancetype)featureValueWithInt64:(int64_t)value;
 + (instancetype)featureValueWithDouble:(double)value;
 + (instancetype)featureValueWithString:(NSString *)value;
 + (instancetype)featureValueWithMultiArray:(MLMultiArray *)value;
 + (instancetype)featureValueWithPixelBuffer:(CVPixelBufferRef)value;
++ (instancetype)featureValueWithSequence:(MLSequence *)sequence API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
 /// Represent an undefined value of a specified type
 + (instancetype)undefinedFeatureValueWithType:(MLFeatureType)type;
@@ -65,6 +69,8 @@
 + (nullable instancetype)featureValueWithDictionary:(NSDictionary<id, NSNumber *> *)value
                                               error:(NSError **)error;
 
+
+
 - (BOOL)isEqualToFeatureValue:(MLFeatureValue *)value;
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h	2018-05-30 21:10:56.000000000 -0700
@@ -5,6 +5,7 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 #import <Foundation/Foundation.h>
+#import <CoreML/MLImageSizeConstraint.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,15 +17,18 @@
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
 @interface MLImageConstraint : NSObject
 
-/// The required height of the image
+/// The required or default height of the image
 @property (readonly, nonatomic) NSInteger pixelsHigh;
 
-/// The required width of the image
+/// The required or default width of the image
 @property (readonly, nonatomic) NSInteger pixelsWide;
 
 /// The accepted kCVPixelFormatType for the image.
 @property (readonly, nonatomic) OSType pixelFormatType;
 
+/// Detailed image size constraint
+@property (readonly, nonatomic) MLImageSizeConstraint *sizeConstraint API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSize.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSize.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSize.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSize.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,20 @@
+//
+//  MLImageSize.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+@interface MLImageSize : NSObject
+
+@property (readonly) NSInteger pixelsWide;
+
+@property (readonly) NSInteger pixelsHigh;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraint.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraint.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,28 @@
+//
+//  MLImageSizeConstraint.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <CoreML/MLImageSize.h>
+#import <CoreML/MLImageSizeConstraintType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+@interface MLImageSizeConstraint  : NSObject
+
+@property (readonly, nonatomic) MLImageSizeConstraintType type;
+
+// Image size must fall within this range
+@property (readonly, nonatomic) NSRange pixelsWideRange;
+@property (readonly, nonatomic) NSRange pixelsHighRange;
+
+// If type == MLImageSizeConstraintTypeEnumerated
+// then the only image sizes present in this set are allowed.
+@property (readonly, nonatomic) NSArray<MLImageSize *> *enumeratedImageSizes;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraintType.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraintType.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraintType.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraintType.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,19 @@
+//
+//  MLImageSizeConstraintType.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+
+#import <Foundation/Foundation.h>
+
+
+typedef NS_ENUM(NSInteger, MLImageSizeConstraintType) {
+
+    MLImageSizeConstraintTypeUnspecified = 0,  // Any image size is allowed
+
+    MLImageSizeConstraintTypeEnumerated = 2, // Limited to an enumerated set of image sizes
+
+    MLImageSizeConstraintTypeRange = 3,      // Allow full width and height ranges
+
+} API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h	2018-05-30 21:10:56.000000000 -0700
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreML/MLModelDescription.h>
 #import <CoreML/MLFeatureProvider.h>
+#import <CoreML/MLBatchProvider.h>
 #import <CoreML/MLPredictionOptions.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -15,7 +16,7 @@
 /*!
  * MLModel
  *
- * Construct a model and evaluate on a specific set of input features. 
+ * Construct a model and evaluate on a specific set of input features.
  * Inputs and outputs are accessed via the MLFeatureProvider protocol.
  * Returns a model or nil if there is an error.
  */
@@ -37,6 +38,12 @@
 - (nullable id<MLFeatureProvider>)predictionFromFeatures:(id<MLFeatureProvider>)input
                                                  options:(MLPredictionOptions *)options
                                                    error:(NSError **)error;
+
+/// Batch prediction with explict options
+- (nullable id<MLBatchProvider>)predictionsFromBatch:(id<MLBatchProvider>)inputBatch
+                                             options:(MLPredictionOptions *)options
+                                               error:(NSError **)error API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h	2018-05-30 21:10:56.000000000 -0700
@@ -5,6 +5,7 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 #import <CoreML/MLFeatureDescription.h>
 #import <CoreML/MLModelMetadataKeys.h>
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h	2018-05-30 21:10:56.000000000 -0700
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-extern NSString * const MLModelErrorDomain API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+FOUNDATION_EXPORT NSString * const MLModelErrorDomain API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 typedef enum MLModelError : NSInteger {
     MLModelErrorGeneric = 0,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelMetadataKeys.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelMetadataKeys.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelMetadataKeys.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelMetadataKeys.h	2018-05-30 21:10:56.000000000 -0700
@@ -15,17 +15,17 @@
 typedef NSString * MLModelMetadataKey NS_STRING_ENUM;
 
 /// A short description of what the model does and/or its purpose
-extern MLModelMetadataKey const MLModelDescriptionKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+FOUNDATION_EXPORT MLModelMetadataKey const MLModelDescriptionKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /// A version number encoded as a string
-extern MLModelMetadataKey const MLModelVersionStringKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+FOUNDATION_EXPORT MLModelMetadataKey const MLModelVersionStringKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /// The author of this model
-extern MLModelMetadataKey const MLModelAuthorKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+FOUNDATION_EXPORT MLModelMetadataKey const MLModelAuthorKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /// License information for the model
-extern MLModelMetadataKey const MLModelLicenseKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+FOUNDATION_EXPORT MLModelMetadataKey const MLModelLicenseKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /// Any additional pertinent information specified by the model creator
-extern MLModelMetadataKey const MLModelCreatorDefinedKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+FOUNDATION_EXPORT MLModelMetadataKey const MLModelCreatorDefinedKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h	2018-04-25 17:22:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h	2018-05-30 21:10:56.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreML/MLMultiArray.h>
+#import <CoreML/MLMultiArrayShapeConstraint.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,12 +17,15 @@
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
 @interface MLMultiArrayConstraint : NSObject
 
-/// Required shape of array
+// Required or default shape of multiarray
 @property (readonly, nonatomic) NSArray<NSNumber *> *shape;
 
-/// Required dataType
+// Required dataType
 @property (readonly, nonatomic) MLMultiArrayDataType dataType;
 
+// Detailed shape constraint
+@property (readonly, nonatomic) MLMultiArrayShapeConstraint *shapeConstraint API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraint.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraint.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,26 @@
+//
+//  MLMultiArrayShapeConstraint.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <CoreML/MLMultiArrayShapeConstraintType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+@interface MLMultiArrayShapeConstraint : NSObject
+
+@property (readonly, nonatomic) MLMultiArrayShapeConstraintType type;
+
+// Size of each dimension i must fall within sizeRangeForDimension[i].rangeValue
+@property (readonly, nonatomic) NSArray<NSValue *> * sizeRangeForDimension;
+
+// If type == MLMultiArrayShapeConstraintTypeEnumerated then
+// only shapes in this set are allowed
+@property (readonly, nonatomic) NSArray<NSArray<NSNumber *> *> * enumeratedShapes;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraintType.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraintType.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraintType.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraintType.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,19 @@
+//
+//  MLMultiArrayShapeConstraintType.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+
+#import <Foundation/Foundation.h>
+
+
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+typedef NS_ENUM(NSInteger, MLMultiArrayShapeConstraintType) {
+
+    MLMultiArrayShapeConstraintTypeUnspecified = 1, // An unconstrained shape. Any multi array satisfies this constraint.
+
+    MLMultiArrayShapeConstraintTypeEnumerated = 2, // Limited to an enumerated set of shapes
+
+    MLMultiArrayShapeConstraintTypeRange = 3,      // Allow full specified range per dimension
+
+};
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,36 @@
+//
+//  MLSequence.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreML/MLFeatureType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ * An immutable container holding an ordered collection of feature values
+ * of the same type.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+@interface MLSequence : NSObject
+
+/// Type of values held
+@property (readonly, nonatomic) MLFeatureType type;
+
+/// Empty sequence of a sepcific type
++ (instancetype)emptySequenceWithType:(MLFeatureType)type;
+
+/// String sequences, property will be empty array if type is MLFeatureTypeString
++ (instancetype)sequenceWithStringArray:(NSArray<NSString *> *)stringValues;
+@property (readonly, nonatomic) NSArray<NSString *> *stringValues;
+
+/// int64 sequence, propery will be empty array if type is MLFeatureTypeInt64
++ (instancetype)sequenceWithInt64Array:(NSArray<NSNumber *> *)int64Values;
+@property (readonly, nonatomic) NSArray<NSNumber *> *int64Values;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequenceConstraint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequenceConstraint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequenceConstraint.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequenceConstraint.h	2018-05-30 21:10:56.000000000 -0700
@@ -0,0 +1,28 @@
+//
+//  MLSequenceConstraint.h
+//  CoreML
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MLFeatureDescription;
+
+/*!
+ * Constraint describing expected MLSequence properties
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+@interface MLSequenceConstraint : NSObject
+
+// Description all sequence elements / values must match
+@property (readonly, nonatomic) MLFeatureDescription *valueDescription;
+
+// Restriction on the length of the sequence
+@property (readonly, nonatomic) NSRange countRange;
+
+@end
+
+NS_ASSUME_NONNULL_END

```