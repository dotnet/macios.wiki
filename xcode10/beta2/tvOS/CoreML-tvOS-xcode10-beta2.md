#CoreML.framework
https://github.com/xamarin/xamarin-macios/pull/4359

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2018-06-14 00:57:10.000000000 -0400
@@ -41,3 +41,4 @@
 #import <CoreML/MLCustomLayer.h>
 #import <CoreML/MLCustomModel.h>
 
+#import <CoreML/MLExport.h>
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLArrayBatchProvider.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLArrayBatchProvider.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLArrayBatchProvider.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLArrayBatchProvider.h	2018-06-14 00:57:10.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <CoreML/MLBatchProvider.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -13,6 +14,7 @@
  * A concrete convenience class conforming to MLBatchProvider.
  */
 API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+ML_EXPORT
 @interface MLArrayBatchProvider : NSObject<MLBatchProvider>
 
 @property (readonly, nonatomic) NSArray<id<MLFeatureProvider>> *array;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryConstraint.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryConstraint.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryConstraint.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryConstraint.h	2018-06-14 00:57:10.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreML/MLFeatureType.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,6 +17,7 @@
  * Constraint describing expected NSDictionary properties
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLDictionaryConstraint : NSObject
 
 /// Required key type, described as MLFeatureType
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLDictionaryFeatureProvider.h	2018-06-14 00:57:10.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreML/MLFeatureProvider.h>
 #import <CoreML/MLFeatureValue.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -15,6 +16,7 @@
  * A concrete convenience class conforming to MLFeatureProvider.
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLDictionaryFeatureProvider : NSObject<MLFeatureProvider, NSFastEnumeration>
 
 /// Dictionary holding the feature values
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLExport.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLExport.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLExport.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLExport.h	2018-06-14 00:57:10.000000000 -0400
@@ -0,0 +1,14 @@
+//
+//  MLExport.h
+//  CoreML_framework
+//
+//  Created by Steve Peters on 1/28/18.
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#ifndef MLExport_h
+#define MLExport_h
+
+#define ML_EXPORT extern __attribute__((visibility ("default")))
+
+#endif /* MLExport_h */
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h	2018-06-14 00:57:10.000000000 -0400
@@ -12,6 +12,7 @@
 #import <CoreML/MLMultiArrayConstraint.h>
 #import <CoreML/MLImageConstraint.h>
 #import <CoreML/MLSequenceConstraint.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -19,6 +20,7 @@
  * Description of a feature
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLFeatureDescription : NSObject<NSCopying>
 
 /// Name of feature
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h	2018-06-14 00:57:10.000000000 -0400
@@ -10,6 +10,7 @@
 #import <CoreML/MLMultiArray.h>
 #import <CoreML/MLSequence.h>
 #import <CoreVideo/CVPixelBuffer.h>
+#import <CoreML/MLExport.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -21,6 +22,7 @@
  * can also have a missing or undefined value of a well defined type.
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLFeatureValue : NSObject<NSCopying>
 
 /// Type of the value for which the corresponding property below is held
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageConstraint.h	2018-06-14 00:57:10.000000000 -0400
@@ -6,6 +6,7 @@
 //
 #import <Foundation/Foundation.h>
 #import <CoreML/MLImageSizeConstraint.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -15,6 +16,7 @@
  * Constraint on image properties.
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLImageConstraint : NSObject
 
 /// The required or default height of the image
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSize.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSize.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSize.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSize.h	2018-06-14 00:57:10.000000000 -0400
@@ -5,10 +5,12 @@
 //  Copyright © 2018 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+ML_EXPORT
 @interface MLImageSize : NSObject
 
 @property (readonly) NSInteger pixelsWide;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraint.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraint.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraint.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLImageSizeConstraint.h	2018-06-14 00:57:10.000000000 -0400
@@ -7,10 +7,12 @@
 #import <Foundation/Foundation.h>
 #import <CoreML/MLImageSize.h>
 #import <CoreML/MLImageSizeConstraintType.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+ML_EXPORT
 @interface MLImageSizeConstraint  : NSObject
 
 @property (readonly, nonatomic) MLImageSizeConstraintType type;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h	2018-06-14 00:57:10.000000000 -0400
@@ -10,6 +10,7 @@
 #import <CoreML/MLFeatureProvider.h>
 #import <CoreML/MLBatchProvider.h>
 #import <CoreML/MLPredictionOptions.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -21,6 +22,7 @@
  * Returns a model or nil if there is an error.
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLModel : NSObject
 
 /// A model holds a description of its required inputs and expected outputs.
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h	2018-06-14 00:57:10.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreML/MLFeatureDescription.h>
 #import <CoreML/MLModelMetadataKeys.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,6 +17,7 @@
  * with special meaning and metadata.
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLModelDescription : NSObject
 
 /// Description of the inputs to the model
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArray.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArray.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArray.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArray.h	2018-06-14 00:57:10.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -23,6 +24,7 @@
  * Multidimensional Array
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLMultiArray : NSObject
 
 /// Unsafe pointer to underlying buffer holding the data
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h	2018-06-14 00:57:11.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreML/MLMultiArray.h>
 #import <CoreML/MLMultiArrayShapeConstraint.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -15,6 +16,7 @@
  * Constraint describing expected MLMultiArray properties
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLMultiArrayConstraint : NSObject
 
 // Required or default shape of multiarray
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraint.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraint.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraint.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayShapeConstraint.h	2018-06-14 00:57:11.000000000 -0400
@@ -6,10 +6,12 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreML/MLMultiArrayShapeConstraintType.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+ML_EXPORT
 @interface MLMultiArrayShapeConstraint : NSObject
 
 @property (readonly, nonatomic) MLMultiArrayShapeConstraintType type;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLPredictionOptions.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLPredictionOptions.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLPredictionOptions.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLPredictionOptions.h	2018-06-14 00:57:11.000000000 -0400
@@ -5,6 +5,7 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 #import <Foundation/Foundation.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -15,6 +16,7 @@
  * model prediction is performed
  */
 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
+ML_EXPORT
 @interface MLPredictionOptions : NSObject
 
 // Set to YES to force computation to be on the CPU only
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequence.h	2018-06-14 00:57:11.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreML/MLFeatureType.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -15,6 +16,7 @@
  * of the same type.
  */
 API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+ML_EXPORT
 @interface MLSequence : NSObject
 
 /// Type of values held
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequenceConstraint.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequenceConstraint.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequenceConstraint.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLSequenceConstraint.h	2018-06-14 00:57:11.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -15,6 +16,7 @@
  * Constraint describing expected MLSequence properties
  */
 API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+ML_EXPORT
 @interface MLSequenceConstraint : NSObject
 
 // Description all sequence elements / values must match

```