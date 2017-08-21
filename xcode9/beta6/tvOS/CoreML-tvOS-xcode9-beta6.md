#CoreML.framework

``` diff
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h	2017-07-28 02:58:33.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureDescription.h	2017-08-08 23:18:04.000000000 -0400
@@ -41,13 +41,13 @@
 @interface MLFeatureDescription (MLFeatureValueConstraints)
 
 /// Constraint when type == MLFeatureTypeMultiArray, nil otherwise
-@property (readwrite, nullable, nonatomic) MLMultiArrayConstraint *multiArrayConstraint;
+@property (readonly, nullable, nonatomic) MLMultiArrayConstraint *multiArrayConstraint;
 
 /// Constraint when type == MLFeatureTypeImage, nil otherwise
-@property (readwrite, nullable, nonatomic) MLImageConstraint *imageConstraint;
+@property (readonly, nullable, nonatomic) MLImageConstraint *imageConstraint;
 
 /// Constraint when type == MLFeatureTypeDictionary, nil otherwise
-@property (readwrite, nullable, nonatomic) MLDictionaryConstraint *dictionaryConstraint;
+@property (readonly, nullable, nonatomic) MLDictionaryConstraint *dictionaryConstraint;
 
 @end
 

```