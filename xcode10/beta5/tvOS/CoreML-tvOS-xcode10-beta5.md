#CoreML.framework
https://github.com/xamarin/xamarin-macios/pull/4534

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2018-07-12 00:46:40.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/CoreML.h	2018-07-27 10:06:40.000000000 -0400
@@ -33,6 +33,7 @@
 #import <CoreML/MLModelDescription.h>
 #import <CoreML/MLModelMetadataKeys.h>
 #import <CoreML/MLPredictionOptions.h>
+#import <CoreML/MLModelConfiguration.h>
 
 #import <CoreML/MLModel+MLModelCompilation.h>
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLBatchProvider.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLBatchProvider.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLBatchProvider.h	2018-07-12 00:46:40.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLBatchProvider.h	2018-07-27 10:06:40.000000000 -0400
@@ -23,12 +23,6 @@
 /// Indexed access to collection
 - (id<MLFeatureProvider>)featuresAtIndex:(NSInteger)index;
 
-// Deprecated, do not use
-@optional
-
-@property (readonly, nonatomic) NSInteger featureProviderCount NS_DEPRECATED(10_14, 10_14, 12_0, 12_0, "Use count instead. If this is code generated for you please regenerate it with the latest coremlcompiler");
-- (nullable id<MLFeatureProvider>)featureProviderAtIndex:(NSInteger)index NS_DEPRECATED(10_14, 10_14, 12_0, 12_0, "Use featuresAtIndex instead. If this is code generated for you please regenerate it with the latest coremlcompiler");
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h	2018-07-12 00:46:40.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h	2018-07-27 10:06:41.000000000 -0400
@@ -10,6 +10,7 @@
 #import <CoreML/MLFeatureProvider.h>
 #import <CoreML/MLBatchProvider.h>
 #import <CoreML/MLPredictionOptions.h>
+#import <CoreML/MLModelConfiguration.h>
 #import <CoreML/MLExport.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -28,10 +29,18 @@
 /// A model holds a description of its required inputs and expected outputs.
 @property (readonly, nonatomic) MLModelDescription *modelDescription;
 
-/// Construct a model given the location of its on-disk representation. Returns nil on error.
+/// The load-time parameters used to instantiate this MLModel object.
+@property (readonly, nonatomic) MLModelConfiguration *configuration API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+/// Construct a model with a default MLModelConfiguration object
 + (nullable instancetype)modelWithContentsOfURL:(NSURL *)url
                                           error:(NSError **)error;
 
+/// Construct a model given the location of its on-disk representation. Returns nil on error.
++ (nullable instancetype)modelWithContentsOfURL:(NSURL *)url
+                                  configuration:(MLModelConfiguration *)configuration
+                                          error:(NSError * _Nullable __autoreleasing *)error API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
 /// All models can predict on a specific set of input features.
 - (nullable id<MLFeatureProvider>)predictionFromFeatures:(id<MLFeatureProvider>)input
                                                    error:(NSError **)error;
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h	2018-07-27 10:06:41.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  MLModelConfiguration.h
+//  CoreML_framework
+//
+//  Created by Bill March on 6/20/18.
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreML/MLExport.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, MLComputeUnits) {
+    MLComputeUnitsCPUOnly = 0,
+    MLComputeUnitsCPUAndGPU = 1
+} API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+/*!
+ * An object to hold options for loading a model.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+ML_EXPORT
+@interface MLModelConfiguration : NSObject <NSCopying>
+
+@property (readwrite) MLComputeUnits computeUnits;
+
+@end
+
+NS_ASSUME_NONNULL_END

```