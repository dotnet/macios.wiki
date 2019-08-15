#CoreML.framework
https://github.com/xamarin/xamarin-macios/pull/6784

``` diff
diff -ruN /tmp/22092-5719/CoreML.framework/Headers/MLFeatureValue+MLImageConversion.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue+MLImageConversion.h
--- /tmp/22092-5719/CoreML.framework/Headers/MLFeatureValue+MLImageConversion.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue+MLImageConversion.h	2019-07-25 17:56:04.000000000 -0400
@@ -8,6 +8,7 @@
 #import <CoreML/MLFeatureValue.h>
 #import <CoreML/MLImageConstraint.h>
 #import <CoreGraphics/CGImage.h>
+#import <ImageIO/CGImageProperties.h>
 #import <Foundation/NSURL.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -28,7 +29,7 @@
 @interface MLFeatureValue (MLImageConversion)
 
 
-/// Construct image feature value from an image on disk
+/// Construct image feature value from an image on disk. Orientation is read from Exif if avaiable
 + (nullable instancetype)featureValueWithImageAtURL:(NSURL *)url
                                          pixelsWide:(NSInteger)pixelsWide
                                          pixelsHigh:(NSInteger)pixelsHigh
@@ -36,14 +37,14 @@
                                             options:(nullable NSDictionary<MLFeatureValueImageOption, id> *)options
                                               error:(NSError * _Nullable __autoreleasing *)error;
 
-/// Construct image feature value from an image on disk, using a model specified image constraint
+/// Construct image feature value from an image on disk, using a model specified image constraint. Orientation is read from Exif if avaiable
 + (nullable instancetype)featureValueWithImageAtURL:(NSURL *)url
                                          constraint:(MLImageConstraint *)constraint
                                             options:(nullable NSDictionary<MLFeatureValueImageOption, id> *)options
                                               error:(NSError * _Nullable __autoreleasing *)error;
 
 
-/// Construct image feature value from CGImage
+/// Construct image feature value from CGImage (orientation is assumed to be kCGImagePropertyOrientationUp)
 + (nullable instancetype)featureValueWithCGImage:(CGImageRef)cgImage
                                       pixelsWide:(NSInteger)pixelsWide
                                       pixelsHigh:(NSInteger)pixelsHigh
@@ -51,12 +52,44 @@
                                          options:(nullable NSDictionary<MLFeatureValueImageOption, id> *)options
                                            error:(NSError * _Nullable __autoreleasing *)error;
 
-/// Construct image feature value from CGImage, using the size and type information required by feature description
+/// Construct image feature value from CGImage, using the size and type information required by feature description (orientation is assumed to be kCGImagePropertyOrientationUp)
 + (nullable instancetype)featureValueWithCGImage:(CGImageRef)cgImage
                                       constraint:(MLImageConstraint *)constraint
                                          options:(nullable NSDictionary<MLFeatureValueImageOption, id> *)options
                                            error:(NSError * _Nullable __autoreleasing *)error;
 
+/// Construct image feature value from an image on disk. The passed in orientation supersedes any in the file
++ (nullable instancetype)featureValueWithImageAtURL:(NSURL *)url
+                                        orientation:(CGImagePropertyOrientation)orientation
+                                         pixelsWide:(NSInteger)pixelsWide
+                                         pixelsHigh:(NSInteger)pixelsHigh
+                                    pixelFormatType:(OSType)pixelFormatType
+                                            options:(nullable NSDictionary<MLFeatureValueImageOption, id> *)options
+                                              error:(NSError * _Nullable __autoreleasing *)error;
+
+/// Construct image feature value from an image on disk using a model specified image constraint. The passed in orientation supersedes any in the file
++ (nullable instancetype)featureValueWithImageAtURL:(NSURL *)url
+                                        orientation:(CGImagePropertyOrientation)orientation
+                                         constraint:(MLImageConstraint *)constraint
+                                            options:(nullable NSDictionary<MLFeatureValueImageOption, id> *)options
+                                              error:(NSError * _Nullable __autoreleasing *)error;
+
+/// Construct image feature value from CGImage w/ specified orientation
++ (nullable instancetype)featureValueWithCGImage:(CGImageRef)cgImage
+                                     orientation:(CGImagePropertyOrientation)orientation
+                                      pixelsWide:(NSInteger)pixelsWide
+                                      pixelsHigh:(NSInteger)pixelsHigh
+                                 pixelFormatType:(OSType)pixelFormatType
+                                         options:(nullable NSDictionary<MLFeatureValueImageOption, id> *)options
+                                           error:(NSError * _Nullable __autoreleasing *)error;
+
+/// Construct image feature value from CGImage w/ specified orientation, using the size and type information required by feature description
++ (nullable instancetype)featureValueWithCGImage:(CGImageRef)cgImage
+                                     orientation:(CGImagePropertyOrientation)orientation
+                                      constraint:(MLImageConstraint *)constraint
+                                         options:(nullable NSDictionary<MLFeatureValueImageOption, id> *)options
+                                           error:(NSError * _Nullable __autoreleasing *)error;
+
 
 @end
 
diff -ruN /tmp/22092-5719/CoreML.framework/Headers/MLImageConstraint.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h
--- /tmp/22092-5719/CoreML.framework/Headers/MLImageConstraint.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h	2019-07-25 17:52:50.000000000 -0400
@@ -31,6 +31,9 @@
 /// Detailed image size constraint
 @property (readonly, nonatomic) MLImageSizeConstraint *sizeConstraint API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
+// cannot construct object without parameters.
+- (instancetype)init NS_UNAVAILABLE NS_SWIFT_UNAVAILABLE("");
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/CoreML.framework/Headers/MLModel.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h
--- /tmp/22092-5719/CoreML.framework/Headers/MLModel.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h	2019-07-25 17:52:50.000000000 -0400
@@ -59,6 +59,10 @@
                                              options:(MLPredictionOptions *)options
                                                error:(NSError **)error API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
+/// Provides value for the given parameter. Returns nil on error.
+- (nullable id)parameterValueForKey:(MLParameterKey *)key
+                              error:(NSError * _Nullable __autoreleasing * _Nullable)error API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/CoreML.framework/Headers/MLModelConfiguration.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h
--- /tmp/22092-5719/CoreML.framework/Headers/MLModelConfiguration.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h	2019-07-25 17:52:50.000000000 -0400
@@ -46,27 +46,12 @@
 @end
 
 /*!
- * Allows app to set updateParameters as a dictionary.
- */
-API_AVAILABLE(macos(10.15), ios(13.0))
-ML_EXPORT
-@interface MLModelConfiguration (MLUpdateAdditions)
-
-// Allows application to override update parameters provided in the model before starting the update process.
-@property (readwrite, nonatomic, nullable) NSDictionary<MLParameterKey *, id> *updateParameters NS_DEPRECATED(10_15,10_15,13_0,13_0, "Replaced with MLModelConfiguration's parameters property.");
-
-@end
-
-/*!
  * Allows app to set model or update parameters as a dictionary.
  */
 API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0))
 ML_EXPORT
 @interface MLModelConfiguration (MLModelParameterAdditions)
 
-// Allows application to override model parameters on loading of a model
-@property (readwrite, nonatomic, nullable) NSDictionary<MLParameterKey *, id> *modelParameters NS_DEPRECATED(10_15,10_15,13_0,13_0, "Replaced with MLModelConfiguration's parameters property.");
-
 // Optional dictionary with any requested changes to model or update parameters
 @property (readwrite, nonatomic, nullable) NSDictionary<MLParameterKey *, id> *parameters;
 
diff -ruN /tmp/22092-5719/CoreML.framework/Headers/MLModelError.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h
--- /tmp/22092-5719/CoreML.framework/Headers/MLModelError.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h	2019-07-25 17:52:50.000000000 -0400
@@ -17,7 +17,8 @@
     MLModelErrorIO = 3,
     MLModelErrorCustomLayer API_AVAILABLE(macos(10.13.2), ios(11.2), watchos(4.2), tvos(11.2)) = 4,
     MLModelErrorCustomModel API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) = 5,
-    MLModelErrorUpdate API_AVAILABLE(macos(10.15), ios(13.0)) = 6 
+    MLModelErrorUpdate API_AVAILABLE(macos(10.15), ios(13.0)) = 6,
+    MLModelErrorParameters API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) = 7,
 } MLModelError API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/CoreML.framework/Headers/MLNumericConstraint.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLNumericConstraint.h
--- /tmp/22092-5719/CoreML.framework/Headers/MLNumericConstraint.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLNumericConstraint.h	2019-07-25 17:52:50.000000000 -0400
@@ -14,7 +14,7 @@
  */
 ML_EXPORT
 API_AVAILABLE(macos(10.15), ios(13.0))
-@interface MLNumericConstraint : NSObject
+@interface MLNumericConstraint : NSObject<NSSecureCoding>
 
 // Minimum value of the parameter can take.
 @property (readonly, nonatomic) NSNumber *minNumber;
diff -ruN /tmp/22092-5719/CoreML.framework/Headers/MLParameterDescription.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterDescription.h
--- /tmp/22092-5719/CoreML.framework/Headers/MLParameterDescription.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterDescription.h	2019-07-25 17:52:49.000000000 -0400
@@ -16,7 +16,7 @@
  */
 ML_EXPORT
 API_AVAILABLE(macos(10.15), ios(13.0))
-@interface MLParameterDescription : NSObject
+@interface MLParameterDescription : NSObject<NSSecureCoding>
 
 // Name and type of the parameter
 @property (readonly, nonatomic) MLParameterKey *key;
@@ -25,7 +25,7 @@
 @property (readonly, nonatomic) id defaultValue;
 
 // Any applicable constraint on the parameter value
-@property (readonly, nonatomic) MLNumericConstraint *numericConstraint;
+@property (readonly, nonatomic, nullable) MLNumericConstraint *numericConstraint;
 
 @end
 
diff -ruN /tmp/22092-5719/CoreML.framework/Headers/MLParameterKey.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h
--- /tmp/22092-5719/CoreML.framework/Headers/MLParameterKey.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h	2019-07-25 17:52:49.000000000 -0400
@@ -43,6 +43,9 @@
 // Int64 parameter used to specify the seed to be used if shuffling data between epochs. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *seed;
 
+// Int64 parameter used to specify the number of neighbors to use for class affinity (applicable to kNN). Not adjustable in progress
+@property (class, readonly, nonatomic) MLParameterKey *numberOfNeighbors;
+
 // cannot construct MLParameterKey without parameters.
 - (instancetype)init NS_UNAVAILABLE;
 
@@ -61,6 +64,16 @@
 
 @end
 
+@interface MLParameterKey (MLNeuralNetworkParameters)
+
+// MLMultiArray parameter returned when client requests for weights of a particular layer using a scoped parameter.
+@property (class, readonly, nonatomic) MLParameterKey *weights;
+
+// MLMultiArray parameter returned when client requests for biases of a particular layer using a scoped parameter.
+@property (class, readonly, nonatomic) MLParameterKey *biases;
+
+@end
+
 @interface MLParameterKey (MLScopedParameters)
 
 // Returns a new MLParameterKey instance after adding additional scoping

```