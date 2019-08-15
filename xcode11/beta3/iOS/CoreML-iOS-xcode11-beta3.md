#CoreML.framework
https://github.com/xamarin/xamarin-macios/pull/6784

``` diff
diff -ruN /tmp/92554-22398/CoreML.framework/Headers/MLKey.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLKey.h
--- /tmp/92554-22398/CoreML.framework/Headers/MLKey.h	2019-07-02 15:15:05.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLKey.h	2019-06-28 09:41:25.000000000 -0400
@@ -14,11 +14,14 @@
  * A class representing key used to store any value against
  */
 API_AVAILABLE(macos(10.15), ios(13.0))
-@interface MLKey : NSObject <NSCopying>
+@interface MLKey : NSObject <NSCopying, NSSecureCoding>
 
 // Name of the key
 @property (readonly, nonatomic) NSString *name;
 
+// scope of the key
+@property (readonly, nonatomic, nullable) NSString *scope;
+
 // cannot construct MLKey without parameters.
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /tmp/92554-22398/CoreML.framework/Headers/MLModelConfiguration.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h
--- /tmp/92554-22398/CoreML.framework/Headers/MLModelConfiguration.h	2019-07-02 15:15:05.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h	2019-06-28 09:41:25.000000000 -0400
@@ -53,19 +53,22 @@
 @interface MLModelConfiguration (MLUpdateAdditions)
 
 // Allows application to override update parameters provided in the model before starting the update process.
-@property (readwrite, nonatomic, nullable) NSDictionary<MLParameterKey *, id> *updateParameters;
+@property (readwrite, nonatomic, nullable) NSDictionary<MLParameterKey *, id> *updateParameters NS_DEPRECATED(10_15,10_15,13_0,13_0, "Replaced with MLModelConfiguration's parameters property.");
 
 @end
 
 /*!
- * Allows app to set modelParameters as a dictionary.
+ * Allows app to set model or update parameters as a dictionary.
  */
 API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0))
 ML_EXPORT
 @interface MLModelConfiguration (MLModelParameterAdditions)
 
 // Allows application to override model parameters on loading of a model
-@property (readwrite, nonatomic, nullable) NSDictionary<MLParameterKey *, id> *modelParameters;
+@property (readwrite, nonatomic, nullable) NSDictionary<MLParameterKey *, id> *modelParameters NS_DEPRECATED(10_15,10_15,13_0,13_0, "Replaced with MLModelConfiguration's parameters property.");
+
+// Optional dictionary with any requested changes to model or update parameters
+@property (readwrite, nonatomic, nullable) NSDictionary<MLParameterKey *, id> *parameters;
 
 @end
 
diff -ruN /tmp/92554-22398/CoreML.framework/Headers/MLModelDescription.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h
--- /tmp/92554-22398/CoreML.framework/Headers/MLModelDescription.h	2019-07-02 15:15:05.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelDescription.h	2019-06-28 09:41:25.000000000 -0400
@@ -52,8 +52,16 @@
 // Allows for access of each training input as a feature description.
 @property (readonly, nonatomic) NSDictionary<NSString *, MLFeatureDescription *> *trainingInputDescriptionsByName;
 
-// Allows for access of each update parameter as parameter description.
-@property (readonly, nonatomic) NSDictionary<MLParameterKey *, MLParameterDescription *> *updateParameterDescriptionsByKey;
+@end
+
+/*!
+ * Additions to model descriptions related to model parameters
+ */
+API_AVAILABLE(macos(10.15), ios(13.0))
+@interface MLModelDescription (MLParameters)
+
+// Allows for access of each parameter as parameter description.
+@property (readonly, nonatomic) NSDictionary<MLParameterKey *, MLParameterDescription *> *parameterDescriptionsByKey;
 
 @end
 
diff -ruN /tmp/92554-22398/CoreML.framework/Headers/MLParameterKey.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h
--- /tmp/92554-22398/CoreML.framework/Headers/MLParameterKey.h	2019-07-02 15:15:04.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h	2019-06-28 09:41:25.000000000 -0400
@@ -14,29 +14,35 @@
  */
 ML_EXPORT
 API_AVAILABLE(macos(10.15), ios(13.0))
-@interface MLParameterKey : MLKey<NSSecureCoding>
+@interface MLParameterKey : MLKey
 
 // Double parameter used to control the learning rate of an optimizer. Adjustable in progress
 @property (class, readonly, nonatomic) MLParameterKey *learningRate;
 
-// Double parameter used to control the momentum of gradient based optimizers. Adjustable in progress
+// Double parameter used to control the momentum of gradient based optimizers. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *momentum;
 
-// Int64 parameter used to specify the size of a miniBatch used by optimizer. Not adjustable in progress
+// Int64 parameter used to specify the size of a miniBatch used by optimizer. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *miniBatchSize;
 
-// Double parameter used to control the beta1 of Adam optimizer. Adjustable in progress
+// Double parameter used to control the beta1 of Adam optimizer. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *beta1;
 
-// Double parameter used to control the beta2 of Adam optimizer. Adjustable in progress
+// Double parameter used to control the beta2 of Adam optimizer. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *beta2;
 
-// Double parameter used to control the epsilon of Adam optimizer. Adjustable in progress
+// Double parameter used to control the epsilon of Adam optimizer. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *eps;
 
-// Int64 parameter used to specify the number of epochs used by optimizer. Not adjustable in progress
+// Int64 parameter used to specify the number of epochs used by optimizer. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *epochs;
 
+// Bool parameter used to specify whether to shuffle the data between epochs. Adjustable at load-time
+@property (class, readonly, nonatomic) MLParameterKey *shuffle;
+
+// Int64 parameter used to specify the seed to be used if shuffling data between epochs. Adjustable at load-time
+@property (class, readonly, nonatomic) MLParameterKey *seed;
+
 // Bool parameter used to specify whether an update should remove examples (applicable to kNN). Not adjustable in progress
 @property (class, readonly, nonatomic) MLParameterKey *removeExamples;
 
@@ -58,5 +64,12 @@
 
 @end
 
+@interface MLParameterKey (MLScopedParameters)
+
+// Returns a new MLParameterKey instance after adding additional scoping
+- (MLParameterKey *)scopedTo:(NSString *)scope;
+
+@end
+
 NS_ASSUME_NONNULL_END
 

```