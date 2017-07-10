#CoreML.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureType.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureType.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureType.h	2017-06-11 02:55:28.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureType.h	2017-06-30 04:12:28.000000000 -0400
@@ -26,7 +26,7 @@
     // Text or categorical strings
     MLFeatureTypeString = 3,
     
-    /// CVPixelBufferRef on all platforms but watchOS
+    /// CVPixelBufferRef
     MLFeatureTypeImage = 4,
 
     /// MLMultiArray
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h	2017-06-11 02:55:28.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLFeatureValue.h	2017-06-30 04:12:28.000000000 -0400
@@ -9,10 +9,7 @@
 #import <TargetConditionals.h>
 #import <CoreML/MLFeatureType.h>
 #import <CoreML/MLMultiArray.h>
-
-#if !TARGET_OS_WATCH
 #import <CoreVideo/CVPixelBuffer.h>
-#endif
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -47,20 +44,15 @@
 /// Populated value if the type is MLFeatureTypeDictionary
 @property (readonly, nonatomic) NSDictionary<id, NSNumber *> *dictionaryValue;
 
-#if !TARGET_OS_WATCH
 /// Populated value if the type is MLFeatureTypeImage
-@property (readonly, nullable, nonatomic) CVPixelBufferRef imageBufferValue
-API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
-
-+ (instancetype)featureValueWithPixelBuffer:(CVPixelBufferRef)value
-API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
-#endif
+@property (readonly, nullable, nonatomic) CVPixelBufferRef imageBufferValue;
 
 /// Hold an object with the specified value
 + (instancetype)featureValueWithInt64:(int64_t)value;
 + (instancetype)featureValueWithDouble:(double)value;
 + (instancetype)featureValueWithString:(NSString *)value;
 + (instancetype)featureValueWithMultiArray:(MLMultiArray *)value;
++ (instancetype)featureValueWithPixelBuffer:(CVPixelBufferRef)value;
 
 /// Represent an undefined value of a specified type
 + (instancetype)undefinedFeatureValueWithType:(MLFeatureType)type;

```