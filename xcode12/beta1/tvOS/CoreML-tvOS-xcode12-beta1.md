# CoreML.framework
https://github.com/xamarin/xamarin-macios/pull/9124

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes	2020-02-22 23:13:51.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.apinotes	2020-06-18 03:05:55.000000000 -0400
@@ -3,6 +3,8 @@
 Tags:
   - Name: MLModelError
     NSErrorDomain: MLModelErrorDomain
+  - Name: MLModelCollectionStatus
+    SwiftName: MLModelCollection.Status
 Enumerators:
   - Name: MLModelErrorIO
     SwiftName: io
@@ -15,6 +17,8 @@
     SwiftName: author
   - Name: MLModelLicenseKey
     SwiftName: license
+  - Name: MLModelCollectionDidChangeNotification
+    SwiftName: MLModelCollection.didChangeNotification
 Classes:
   - Name: MLFeatureValue
     Methods:
@@ -48,6 +52,13 @@
     - Selector: 'initWithFeatureProviderArray:'
       SwiftName: init(array:)
       MethodKind: Instance
+  - Name: MLMultiArray
+    Methods:
+    - Selector: 'multiArrayByConcatenatingMultiArrays:alongAxis:dataType:'
+      SwiftName: init(concatenating:axis:dataType:)
+      MethodKind: Class
+  - Name: MLModelCollectionEntry
+    SwiftName: MLModelCollection.Entry
 Protocols:
   - Name: MLFeatureProvider
     Methods:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2020-06-18 10:47:17.000000000 -0400
@@ -56,3 +56,7 @@
 #import <CoreML/MLNumericConstraint.h>
 #import <CoreML/MLParameterDescription.h>
 #import <CoreML/MLParameterKey.h>
+
+#import <CoreML/MLModelCollection.h>
+#import <CoreML/MLModelCollectionEntry.h>
+#import <CoreML/MLModelCollectionStatus.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h	2020-03-06 13:48:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h	2020-06-18 10:47:18.000000000 -0400
@@ -17,7 +17,7 @@
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
 ML_EXPORT
-@interface MLDictionaryFeatureProvider : NSObject<MLFeatureProvider, NSFastEnumeration>
+@interface MLDictionaryFeatureProvider : NSObject<MLFeatureProvider, NSFastEnumeration, NSSecureCoding>
 
 /// Dictionary holding the feature values
 @property (readonly, nonatomic) NSDictionary<NSString *, MLFeatureValue *> *dictionary;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h	2020-06-18 10:47:18.000000000 -0400
@@ -23,7 +23,7 @@
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
 ML_EXPORT
-@interface MLFeatureValue : NSObject<NSCopying>
+@interface MLFeatureValue : NSObject<NSCopying, NSSecureCoding>
 
 /// Type of the value for which the corresponding property below is held
 @property (readonly, nonatomic) MLFeatureType type;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLKey.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLKey.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLKey.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLKey.h	2020-06-18 10:47:17.000000000 -0400
@@ -13,7 +13,8 @@
 /*!
  * A class representing key used to store any value against
  */
-API_AVAILABLE(macos(10.15), ios(13.0))
+ML_EXPORT
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLKey : NSObject <NSCopying, NSSecureCoding>
 
 // Name of the key
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMetricKey.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMetricKey.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMetricKey.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMetricKey.h	2020-06-18 10:47:17.000000000 -0400
@@ -13,7 +13,7 @@
  * A class to specify list of supported model update metrics.
  */
 ML_EXPORT
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLMetricKey : MLKey
 
 // Float metric indicating the current loss
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel+MLModelCompilation.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel+MLModelCompilation.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel+MLModelCompilation.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel+MLModelCompilation.h	2020-06-18 10:47:17.000000000 -0400
@@ -22,7 +22,7 @@
  * @param modelURL URL file path to .mlmodel file you wish to compile
  * @param error Any errors are surfaced here
  *
- * @returns a URL to the compiled .mlmodelc bundle if successful
+ * @returns a URL to the compiled .mlmodelc directory if successful
  * The model is compiled to a temporary location on disk
  * You must move the compiled model to a permenant location if you wish to keep it
  *
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h	2020-06-18 10:47:17.000000000 -0400
@@ -41,6 +41,19 @@
                                   configuration:(MLModelConfiguration *)configuration
                                           error:(NSError * _Nullable __autoreleasing *)error API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
+/*!
+  Construct a model asynchronously given the location of its on-disk representation and configuration.
+
+  Model loading may take time when the model content is not immediately available (e.g. encrypted model). Use this factory method especially when the caller is on the main thread.
+
+  @param url the location of its on-disk representation (.mlmodelc directory).
+  @param configuration The model configuration
+  @param handler When the model load completes successfully or unsuccessfully, the completion handler is invoked with a valid MLModel instance or NSError object.
+*/
++ (void)loadContentsOfURL:(NSURL *)url
+            configuration:(MLModelConfiguration *)configuration
+        completionHandler:(void (^)(MLModel * _Nullable model, NSError * _Nullable error))handler API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_REFINED_FOR_SWIFT;
+
 /// All models can predict on a specific set of input features.
 - (nullable id<MLFeatureProvider>)predictionFromFeatures:(id<MLFeatureProvider>)input
                                                    error:(NSError **)error;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollection.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollection.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollection.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollection.h	2020-06-18 10:47:17.000000000 -0400
@@ -0,0 +1,49 @@
+//
+//  MLModelCollection.h
+//  CoreML
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreML/MLModelCollectionEntry.h>
+#import <CoreML/MLModelCollectionStatus.h>
+#import <CoreML/MLExport.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * MLModelCollection
+ *
+ * Construct a model collection.
+ * Returns a model collection or nil if there is an error.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+ML_EXPORT
+@interface MLModelCollection : NSObject
+
+/// The identifier of the model collection you want to access, as configured in CloudKit. This parameter must not be nil.
+@property (readonly, nonatomic) NSString *identifier;
+
+/// The status model collection.
+@property (readonly, nonatomic) MLModelCollectionStatus status;
+
+/// Whether the model collection is configured to sync with CloudKit.
+@property (readwrite, nonatomic) BOOL isSynchronizationEnabled;
+
+/// Information about the models downloaded in the collection, or nil if the collection has not been downloaded.
+@property (readonly, nonatomic, nullable) NSDictionary<NSString *, MLModelCollectionEntry *> *entries;
+
++ (instancetype)modelCollectionWithIdentifier:(NSString *)identifier;
+
+- (instancetype)init NS_UNAVAILABLE;
+
++ (id)new NS_UNAVAILABLE;
+
+@end
+
+/// Notification posted when the model collection has changed.
+ML_EXPORT
+NSNotificationName const MLModelCollectionDidChangeNotification;
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollectionEntry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollectionEntry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollectionEntry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollectionEntry.h	2020-06-18 10:47:18.000000000 -0400
@@ -0,0 +1,33 @@
+//
+//  MLModelCollectionEntry.h
+//  CoreML
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreML/MLExport.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * MLModelCollectionEntry
+ * Information about a model in a model collection.
+ */
+API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+ML_EXPORT
+@interface MLModelCollectionEntry : NSObject
+
+@property (readonly, nonatomic) NSString *modelIdentifier;
+
+@property (readonly, nonatomic) NSURL *modelURL;
+
+- (BOOL)isEqualToModelCollectionEntry:(MLModelCollectionEntry *)entry;
+
+- (instancetype)init NS_UNAVAILABLE;
+
++ (id)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollectionStatus.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollectionStatus.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollectionStatus.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollectionStatus.h	2020-06-18 10:47:17.000000000 -0400
@@ -0,0 +1,18 @@
+//
+//  MLModelCollectionStatus.h
+//  CoreML
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, MLModelCollectionStatus) {
+    MLModelCollectionStatusCouldNotDetermine = 0,
+    MLModelCollectionStatusSyncing = 1,
+    MLModelCollectionStatusReady = 2,
+} API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h	2020-03-06 13:48:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h	2020-06-18 10:47:18.000000000 -0400
@@ -43,7 +43,7 @@
 /*!
  * Additions to model descriptions related to model update API.
  */
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLModelDescription (MLUpdateAdditions)
 
 // Indicates if the model has to been configured for updation using model update API.
@@ -57,7 +57,7 @@
 /*!
  * Additions to model descriptions related to model parameters
  */
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLModelDescription (MLParameters)
 
 // Allows for access of each parameter as parameter description.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h	2020-03-06 13:48:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h	2020-06-18 10:47:18.000000000 -0400
@@ -17,8 +17,11 @@
     MLModelErrorIO = 3,
     MLModelErrorCustomLayer API_AVAILABLE(macos(10.13.2), ios(11.2), watchos(4.2), tvos(11.2)) = 4,
     MLModelErrorCustomModel API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) = 5,
-    MLModelErrorUpdate API_AVAILABLE(macos(10.15), ios(13.0)) = 6,
+    MLModelErrorUpdate API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0)) = 6,
     MLModelErrorParameters API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) = 7,
+    MLModelErrorModelEncryption API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 8,
+    MLModelErrorModelKeyFetch API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 9,
+    MLModelErrorModelDecryption API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
 } MLModelError API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArray.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArray.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArray.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArray.h	2020-06-18 10:43:25.000000000 -0400
@@ -14,9 +14,11 @@
  * Allowed data types for multidimensional arrays
  */
 typedef NS_ENUM(NSInteger, MLMultiArrayDataType) {
-    MLMultiArrayDataTypeDouble = 0x10000 | 64,
+    MLMultiArrayDataTypeDouble  = 0x10000 | 64,
+    MLMultiArrayDataTypeFloat64 API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x10000 | 64,
     MLMultiArrayDataTypeFloat32 = 0x10000 | 32,
-    MLMultiArrayDataTypeInt32 = 0x20000 | 32
+    MLMultiArrayDataTypeFloat   API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x10000 | 32,
+    MLMultiArrayDataTypeInt32   = 0x20000 | 32,
 } API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 
@@ -25,7 +27,7 @@
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
 ML_EXPORT
-@interface MLMultiArray : NSObject
+@interface MLMultiArray : NSObject <NSSecureCoding>
 
 /// Unsafe pointer to underlying buffer holding the data
 @property (readonly, nonatomic) void *dataPointer;
@@ -66,6 +68,50 @@
 
 @end
 
+@interface MLMultiArray (Concatenating)
+
+/*!
+ * Concatenate MLMultiArrays to form a new MLMultiArray.
+ *
+ * All the source MLMultiArrays must have a same shape except the specified axis. The resultant
+ * MLMultiArray has the same shape as inputs except this axis, which dimension will be the sum of
+ * all the input dimensions of the axis.
+ *
+ * For example,
+ *
+ * \code
+ * // Swift
+ * let A = try MLMultiArray(shape: [2, 3], dataType: .int32)
+ * let B = try MLMultiArray(shape: [2, 2], dataType: .int32)
+ * let C = MLMultiArray(concatenating: [A, B], axis: 1, dataType: .int32)
+ * assert(C.shape == [2, 5])
+ * \endcode
+ *
+ * \code
+ * // Obj-C
+ * MLMultiArray *A = [[MLMultiArray alloc] initWithShape:@[@2, @3] dataType:MLMultiArrayDataTypeInt32 error:NULL];
+ * MLMultiArray *B = [[MLMultiArray alloc] initWithShape:@[@2, @2] dataType:MLMultiArrayDataTypeInt32 error:NULL];
+ * MLMultiArray *C = [MLMultiArray multiArrayByConcatenatingMultiArrays:@[A, B] alongAxis:1 dataType:MLMultiArrayDataTypeInt32];
+ * assert(C.shape == @[@2, @5])
+ * \endcode
+ *
+ * Numeric data will be up or down casted as needed.
+ *
+ * The method raises NSInvalidArgumentException if the shapes of input multi arrays are not
+ * compatible for concatenation.
+ *
+ * @param multiArrays Array of MLMultiArray instances to be concatenated.
+ *
+ * @param axis Axis index with which the concatenation will performed. The value is wrapped by the
+ * dimension of the axis. For example, -1 is the last axis.
+ *
+ * @param dataType The data type of the resultant MLMultiArray
+ */
++ (instancetype)multiArrayByConcatenatingMultiArrays:(NSArray<MLMultiArray *> *)multiArrays
+                                           alongAxis:(NSInteger)axis
+                                            dataType:(MLMultiArrayDataType)dataType API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+@end
+
 @interface MLMultiArray (NSNumberDataAccess)
 
 /// Get a value by its linear index (assumes C-style index ordering)
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLNumericConstraint.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLNumericConstraint.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLNumericConstraint.h	2020-03-06 13:48:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLNumericConstraint.h	2020-06-18 10:47:18.000000000 -0400
@@ -13,7 +13,7 @@
  * Allows enforcement of constraints on the values of update parameters.
  */
 ML_EXPORT
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLNumericConstraint : NSObject<NSSecureCoding>
 
 // Minimum value of the parameter can take.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterDescription.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterDescription.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterDescription.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterDescription.h	2020-06-18 10:47:17.000000000 -0400
@@ -15,7 +15,7 @@
  * Describes a model parameter along with a default value and any applicable constaint on the values.
  */
 ML_EXPORT
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLParameterDescription : NSObject<NSSecureCoding>
 
 // Name and type of the parameter
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h	2020-06-18 10:47:17.000000000 -0400
@@ -13,7 +13,7 @@
  * A class to specify list of supported model update parameters.
  */
 ML_EXPORT
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLParameterKey : MLKey
 
 // Double parameter used to control the learning rate of an optimizer. Adjustable in progress
@@ -31,6 +31,9 @@
 // Double parameter used to control the beta2 of Adam optimizer. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *beta2;
 
+// Double parameter used to control the alpha of rmsProp optimizer. Adjustable at load-time
+@property (class, readonly, nonatomic) MLParameterKey *alpha;
+
 // Double parameter used to control the epsilon of Adam optimizer. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *eps;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h	2020-06-18 10:47:17.000000000 -0400
@@ -17,7 +17,7 @@
  */
 API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
 ML_EXPORT
-@interface MLSequence : NSObject
+@interface MLSequence : NSObject <NSSecureCoding>
 
 /// Type of values held
 @property (readonly, nonatomic) MLFeatureType type;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLTask.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLTask.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLTask.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLTask.h	2020-06-18 10:47:17.000000000 -0400
@@ -13,7 +13,7 @@
 /*!
  * All possible states an MLTask can be in.
  */
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 typedef NS_ENUM(NSInteger, MLTaskState) {
     MLTaskStateSuspended = 1,
     MLTaskStateRunning = 2,
@@ -26,7 +26,7 @@
  * Class that abstracts state transitions and basic task controls.
  */
 ML_EXPORT
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLTask : NSObject
 
 // Unique identifier for the task.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateContext.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateContext.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateContext.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateContext.h	2020-06-18 10:47:17.000000000 -0400
@@ -17,7 +17,7 @@
  * Provides context for the update process when the progress or completion handlers are invoked.
  */
 ML_EXPORT
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLUpdateContext : NSObject
 
 // Reference to the update task that invokved the progress or completion handlers.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateProgressEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateProgressEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateProgressEvent.h	2020-03-06 13:48:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateProgressEvent.h	2020-06-18 10:47:18.000000000 -0400
@@ -15,7 +15,7 @@
  * @note MLUpdateProgressEventMiniBatchEnd may induce performance problems
  *       during pipeline execution.
  */
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 typedef NS_OPTIONS(NSInteger, MLUpdateProgressEvent) {
     MLUpdateProgressEventTrainingBegin = 1 << 0,
     MLUpdateProgressEventEpochEnd = 1 << 1,
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateProgressHandlers.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateProgressHandlers.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateProgressHandlers.h	2020-03-06 13:48:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateProgressHandlers.h	2020-06-18 10:47:17.000000000 -0400
@@ -15,7 +15,7 @@
  * Allows applications to register for progress and completion handlers.
  */
 ML_EXPORT
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLUpdateProgressHandlers : NSObject
 
 - (instancetype)initForEvents:(MLUpdateProgressEvent)interestedEvents
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateTask.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateTask.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateTask.h	2020-03-06 13:48:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLUpdateTask.h	2020-06-18 10:47:18.000000000 -0400
@@ -16,7 +16,7 @@
  * Main class for setting up and controlling a model update. It provides some utility class methods for performing an update synchronously as well as class constructors for configuring an update and give developers control for the execution of that update.
  */
 ML_EXPORT
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @interface MLUpdateTask : MLTask
 
 // Update via task control with completion handler
@@ -26,6 +26,12 @@
                                completionHandler:(void (^)(MLUpdateContext * context))completionHandler
                                            error:(NSError * _Nullable * _Nullable)error;
 
+// Update via task control with completion handler supplying default configuration
++ (nullable instancetype)updateTaskForModelAtURL:(NSURL *)modelURL
+                           trainingData:(id<MLBatchProvider>)trainingData
+                      completionHandler:(void (^)(MLUpdateContext * _Nonnull))completionHandler
+                                  error:(NSError * _Nullable __autoreleasing *)error;
+                                  
 // Update via task control and custom progress callbacks
 + (nullable instancetype)updateTaskForModelAtURL:(NSURL *)modelURL
                                     trainingData:(id<MLBatchProvider>)trainingData
@@ -33,6 +39,13 @@
                                 progressHandlers:(MLUpdateProgressHandlers *)progressHandlers
                                            error:(NSError * _Nullable * _Nullable)error;
 
+// Update via task control and custom progress callbacks supplying default configuration
++ (nullable instancetype)updateTaskForModelAtURL:(NSURL *)modelURL
+                           trainingData:(id<MLBatchProvider>)trainingData
+                       progressHandlers:(MLUpdateProgressHandlers *)progressHandlers
+                                  error:(NSError * _Nullable __autoreleasing *)error;
+
+
 // Request a resume with new parameters. Should be used within a progressHandler
 - (void)resumeWithParameters:(NSDictionary<MLParameterKey *, id> *)updateParameters;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLWritable.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLWritable.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLWritable.h	2020-03-06 13:48:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLWritable.h	2020-06-18 10:47:18.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 ML_EXPORT
-API_AVAILABLE(macos(10.15), ios(13.0))
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(14.0))
 @protocol MLWritable <NSObject>
 
 // Writes the model to disk and returns YES if the write is successful.

```