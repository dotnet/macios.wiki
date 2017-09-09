#SceneKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h	2017-05-19 02:22:15.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h	2017-06-12 18:12:46.000000000 -0400
@@ -419,6 +422,18 @@
 @interface SCNGeometryTessellator : NSObject <NSCopying, NSSecureCoding>
 
 /*!
+ @property tessellationFactorScale
+ @abstract Specifies the scale factor applied to the per-patch tessellation factors. Defaults to 1.
+ */
+@property (nonatomic) CGFloat tessellationFactorScale;
+
+/*!
+ @property tessellationPartitionMode
+ @abstract Specifies the tessellation partition mode. Defaults to MTLTessellationPartitionModePow2.
+ */
+@property (nonatomic) MTLTessellationPartitionMode tessellationPartitionMode;
+
+/*!
  @property adaptive
  @abstract Specifies if the tessellation should be uniform or adaptive. Defaults to NO.
  */
@@ -431,12 +446,6 @@
 @property (nonatomic, getter=isScreenSpace) BOOL screenSpace;
 
 /*!
- @property tessellationFactorScale
- @abstract Specifies the scale factor applied to the per-patch tessellation factors. Defaults to 1.
- */
-@property (nonatomic) CGFloat tessellationFactorScale;
-
-/*!
  @property edgeTessellationFactor
  @abstract Specifies the edge tessellation factor. Defaults to 1.
  @discussion This has no effect for adaptive subdivision
@@ -458,12 +467,6 @@
 @property (nonatomic) CGFloat maximumEdgeLength;
 
 /*!
- @property tessellationPartitionMode
- @abstract Specifies the tessellation partition mode. Defaults to MTLTessellationPartitionModePow2.
- */
-@property (nonatomic) MTLTessellationPartitionMode tessellationPartitionMode;
-
-/*!
  @property smoothingMode
  @abstract Defaults to SCNTessellationSmoothingModeNone.
  */
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNMorpher.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNMorpher.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNMorpher.h	2017-05-30 23:11:55.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNMorpher.h	2017-06-12 18:12:46.000000000 -0400
@@ -32,7 +32,7 @@
 
 /*!
  @method setWeight:forTargetAtIndex:
- @abstract Sets the weight for the target at the specified index. Animatable implicitly or explicitly with the keyPath "weights[index]" or "weights[targetName]" (targetName is the name of the target geometry).
+ @abstract Sets the weight for the target at the specified index. Animatable implicitly or explicitly with the keyPath "weights[index]" or "weights["targetName"]" (targetName is the name of the target geometry).
  */
 - (void)setWeight:(CGFloat)weight forTargetAtIndex:(NSUInteger)targetIndex;
 
@@ -41,7 +41,19 @@
  @abstract Retrieves the weight for the target at the specified index.
  */
 - (CGFloat)weightForTargetAtIndex:(NSUInteger)targetIndex;
-
+    
+/*!
+ @method setWeight:forTargetNamed:
+ @abstract Sets the weight for the target with the specified name (targetName is the name of the target geometry).
+ */
+- (void)setWeight:(CGFloat)weight forTargetNamed:(NSString *)targetName API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0));
+    
+/*!
+ @method weightForTargetNamed:
+ @abstract Retrieves the weight for the target with the specified name (targetName is the name of the target geometry).
+ */
+- (CGFloat)weightForTargetNamed:(NSString *)targetName API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0));
+    
 /*!
  @property calculationMode
  @abstract Specifies how the morph result is calculated by the receiver. Defaults to SCNMorpherCalculationModeNormalized.
@@ -59,22 +71,7 @@
  @abstract When set to YES the normals are not morphed but are recomputed after morphing the vertex instead. When set to NO, the morpher will morph the normals if the geometry targets have normals. Defaults to NO.
  */
 @property BOOL unifiesNormals API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0));
-
-/*!
- @property channelTargetWeights
- @abstract Specifies the number of target shapes per channel.
- @discussion Can be NULL if every channel contains only one target shape. Defaults to NULL.
- @seealso channelTargetWeights
- */
-@property (nonatomic, retain, nullable) NSArray<NSNumber *> *channelTargetCounts API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0));
-
-/*!
- @property channelTargetWeights
- @abstract the weights at which the (in-between) target shapes are placed (0..1).
- @discussion Can be NULL if every channel contains only one target shape.
- */
-@property (nonatomic, retain, nullable) NSArray<NSNumber *> *channelTargetWeights API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0));
-
+    
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNNode.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNNode.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNNode.h	2017-05-19 02:34:32.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNNode.h	2017-06-11 01:58:29.000000000 -0400
@@ -602,17 +602,6 @@
 
 @end
 
-
-
-
-#if !defined(MAC_OS_X_VERSION_10_13) && !defined(SCN_SIMD_10_12_COMPATIBILITY)
-typedef struct {  vector_float4 vector; } simd_quatf;
-#define simd_float3 vector_float3
-#define simd_float4 vector_float4
-#define simd_float4x4 matrix_float4x4
-#define SCN_SIMD_10_12_COMPATIBILITY 1
-#endif
-
 @interface SCNNode (SIMD)
 
 /*!

```