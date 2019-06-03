#ModelIO.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimatedValueTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimatedValueTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimatedValueTypes.h	2018-10-19 17:06:04.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimatedValueTypes.h	2019-06-01 16:40:10.000000000 -0400
@@ -184,6 +184,25 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+MDL_EXPORT
+@interface MDLAnimatedQuaternion : MDLAnimatedValue
+
+-(void)setFloatQuaternion:(simd_quatf)value atTime:(NSTimeInterval)time;
+-(void)setDoubleQuaternion:(simd_quatd)value atTime:(NSTimeInterval)time;
+
+-(simd_quatf)floatQuaternionAtTime:(NSTimeInterval)time;
+-(simd_quatd)doubleQuaternionAtTime:(NSTimeInterval)time;
+
+-(void)resetWithFloatQuaternionArray:(const simd_quatf *)valuesArray atTimes:(const NSTimeInterval *)timesArray count:(NSUInteger)count NS_REFINED_FOR_SWIFT;
+-(void)resetWithDoubleQuaternionArray:(const simd_quatd *)valuesArray atTimes:(const NSTimeInterval *)timesArray count:(NSUInteger)count NS_REFINED_FOR_SWIFT;
+
+-(NSUInteger)getFloatQuaternionArray:(simd_quatf *)valuesArray maxCount:(NSUInteger)maxCount NS_REFINED_FOR_SWIFT;
+-(NSUInteger)getDoubleQuaternionArray:(simd_quatd *)valuesArray maxCount:(NSUInteger)maxCount NS_REFINED_FOR_SWIFT;
+
+@end
+
+
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 MDL_EXPORT
 @interface MDLAnimatedMatrix4x4 : MDLAnimatedValue
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransformStack.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransformStack.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransformStack.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransformStack.h	2019-06-02 01:38:14.000000000 -0400
@@ -79,6 +79,13 @@
 @property (nonatomic, readonly) MDLAnimatedMatrix4x4* animatedValue;
 @end
 
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+MDL_EXPORT
+@interface MDLTransformOrientOp : NSObject<MDLTransformOp>
+@property (nonatomic, readonly) NSString* name;
+@property (nonatomic, readonly) MDLAnimatedQuaternion* animatedValue;
+@end
+
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 MDL_EXPORT
 @interface MDLTransformStack : NSObject<NSCopying, MDLTransformComponent>
@@ -107,6 +114,9 @@
 -(MDLTransformMatrixOp*) addMatrixOp:(NSString*)animatedValueName
                              inverse:(bool)inverse;
 
+-(MDLTransformOrientOp*) addOrientOp:(NSString*)animatedValueName
+                             inverse:(bool)inverse;
+
 -(MDLAnimatedValue*) animatedValueWithName:(NSString*) name;
 
 -(matrix_float4x4)float4x4AtTime:(NSTimeInterval)time;

```