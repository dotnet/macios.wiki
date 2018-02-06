#ARKit.framework
## Vincent

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h	2018-01-12 03:15:26.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARImageAnchor.h	2018-01-27 03:20:10.000000000 -0500
@@ -1,5 +1,5 @@
 //
-//  ARReferenceImage.h
+//  ARImageAnchor.h
 //  ARKit
 //
 //  Copyright © 2016-2017 Apple Inc. All rights reserved.
@@ -20,7 +20,7 @@
 /**
  Reference to the detected image.
  */
-@property (nonatomic, strong, readonly) ARReferenceImage * referenceImage;
+@property (nonatomic, strong, readonly) ARReferenceImage *referenceImage;
 
 /** Unavailable */
 - (instancetype)initWithTransform:(matrix_float4x4)transform NS_UNAVAILABLE;
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h	2018-01-12 03:15:26.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h	2018-01-27 03:20:10.000000000 -0500
@@ -32,7 +32,7 @@
 @property (nonatomic, readonly) const vector_float3 *vertices NS_REFINED_FOR_SWIFT;
 
 /**
- The number of texture coordinates of the face geometry.
+ The number of texture coordinates of the geometry.
  */
 @property (nonatomic, readonly) NSUInteger textureCoordinateCount NS_REFINED_FOR_SWIFT;
 
@@ -42,7 +42,7 @@
 @property (nonatomic, readonly) const vector_float2 *textureCoordinates NS_REFINED_FOR_SWIFT;
 
 /**
- The number of triangles of the face geometry.
+ The number of triangles of the geometry.
  */
 @property (nonatomic, readonly) NSUInteger triangleCount;
 
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-01-12 03:15:26.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-01-27 03:20:10.000000000 -0500
@@ -59,6 +59,10 @@
  */
 + (nullable NSSet<ARReferenceImage *> *)referenceImagesInGroupNamed:(NSString *)name bundle:(nullable NSBundle *)bundle;
 
+/** Unavailable */
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
 @end
 
 NS_ASSUME_NONNULL_END

```