#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/9230

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-07-01 15:12:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-07-17 21:43:03.000000000 -0400
@@ -23,13 +23,6 @@
 typedef NS_OPTIONS(NSUInteger, ARFrameSemantics) {
     /** No semantic operation is run. */
     ARFrameSemanticNone                                = 0,
-    
-    /**
-     Scene Depth.
-     @discussion Each capturedImage will have an associated captured depth data.
-     @see - [ARFrame sceneDepth]
-    */
-    ARFrameSemanticSceneDepth API_AVAILABLE(ios(14.0)) = (1 << 1),
 
     /**
      Person segmentation.
@@ -54,7 +47,14 @@
      @see -[ARFrame detectedBody]
      @see ARBody2D
      */
-    ARFrameSemanticBodyDetection                       = (1 << 2)
+    ARFrameSemanticBodyDetection                       = (1 << 2),
+    
+    /**
+     Scene Depth.
+     @discussion Each capturedImage will have an associated captured depth data.
+     @see - [ARFrame sceneDepth]
+    */
+    ARFrameSemanticSceneDepth API_AVAILABLE(ios(14.0)) = (1 << 3),
     
 } NS_SWIFT_NAME(ARConfiguration.FrameSemantics);
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h	2020-07-01 15:14:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceGeometry.h	2020-07-17 21:43:04.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <SceneKit/SCNGeometry.h>
 #import <ARKit/ARFaceAnchor.h>
+#import <ARKit/ARSCNFaceGeometry.h>
 
 @protocol MTLBuffer;
 @protocol MTLDevice;
@@ -68,50 +69,4 @@
 
 @end
 
-
-/**
- A SceneKit geometry representing a face.
- */
-API_AVAILABLE(ios(11.0))
-@interface ARSCNFaceGeometry : SCNGeometry
-
-/**
- Creates a new face geometry using a Metal device.
- 
- @param device A Metal device.
- @return A new face geometry.
- */
-+ (nullable instancetype)faceGeometryWithDevice:(id<MTLDevice>)device;
-
-
-/**
- Creates a new face geometry using a Metal device.
- 
- @discussion By default the regions between the eye lids as well as the region
- between the lips are not covered by geometry. For using the face geometry as an
- occlusion geometry set \p fillMesh to YES. This will fill
- in additional geometry into the gaps between the eye lids as well as into the
- gap between the lips.
- @param fillMesh Whether to fill in additional geometry into the
- gaps between the eye lids as well as into the gap between the lips.
- 
- @return A new face geometry.
- */
-+ (nullable instancetype)faceGeometryWithDevice:(id<MTLDevice>)device
-                              fillMesh:(BOOL)fillMesh;
-
-
-/**
- Updates the geometry with the vertices of a face geometry.
- 
- @param faceGeometry A face geometry.
- */
-- (void)updateFromFaceGeometry:(ARFaceGeometry *)faceGeometry;
-
-/** Unavailable */
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h	2020-07-01 15:14:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneGeometry.h	2020-07-17 21:43:03.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <SceneKit/SCNGeometry.h>
 #import <simd/simd.h>
+#import <ARKit/ARSCNPlaneGeometry.h>
 
 @protocol MTLDevice;
 
@@ -67,28 +68,4 @@
 
 @end
 
-
-/**
- A SceneKit geometry representing a plane.
- */
-API_AVAILABLE(ios(11.3))
-@interface ARSCNPlaneGeometry : SCNGeometry
-
-/**
- Creates a new plane geometry using a Metal device.
- 
- @param device A Metal device.
- @return A new plane geometry.
- */
-+ (nullable instancetype)planeGeometryWithDevice:(id<MTLDevice>)device;
-
-/**
- Updates the geometry with the vertices of a plane geometry.
- 
- @param planeGeometry A plane geometry.
- */
-- (void)updateFromPlaneGeometry:(ARPlaneGeometry *)planeGeometry;
-
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNFaceGeometry.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNFaceGeometry.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNFaceGeometry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNFaceGeometry.h	2020-07-17 21:43:04.000000000 -0400
@@ -0,0 +1,59 @@
+//
+//  ARSCNFaceGeometry.h
+//  ARKit
+//
+//  Copyright © 2016-2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <SceneKit/SCNGeometry.h>
+
+@protocol MTLDevice;
+@class ARFaceGeometry;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A SceneKit geometry representing a face.
+ */
+API_AVAILABLE(ios(11.0))
+@interface ARSCNFaceGeometry : SCNGeometry
+
+/**
+ Creates a new face geometry using a Metal device.
+ 
+ @param device A Metal device.
+ @return A new face geometry.
+ */
++ (nullable instancetype)faceGeometryWithDevice:(id<MTLDevice>)device;
+
+/**
+ Creates a new face geometry using a Metal device.
+ 
+ @discussion By default the regions between the eye lids as well as the region
+ between the lips are not covered by geometry. For using the face geometry as an
+ occlusion geometry set \p fillMesh to YES. This will fill
+ in additional geometry into the gaps between the eye lids as well as into the
+ gap between the lips.
+ @param fillMesh Whether to fill in additional geometry into the
+ gaps between the eye lids as well as into the gap between the lips.
+ 
+ @return A new face geometry.
+ */
++ (nullable instancetype)faceGeometryWithDevice:(id<MTLDevice>)device
+                              fillMesh:(BOOL)fillMesh;
+
+/**
+ Updates the geometry with the vertices of a face geometry.
+ 
+ @param faceGeometry A face geometry.
+ */
+- (void)updateFromFaceGeometry:(ARFaceGeometry *)faceGeometry;
+
+/** Unavailable */
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNPlaneGeometry.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNPlaneGeometry.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNPlaneGeometry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNPlaneGeometry.h	2020-07-17 21:43:05.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  ARSCNPlaneGeometry.h
+//  ARKit
+//
+//  Copyright © 2016-2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <SceneKit/SCNGeometry.h>
+
+@protocol MTLDevice;
+@class ARPlaneGeometry;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A SceneKit geometry representing a plane.
+ */
+API_AVAILABLE(ios(11.3))
+@interface ARSCNPlaneGeometry : SCNGeometry
+
+/**
+ Creates a new plane geometry using a Metal device.
+ 
+ @param device A Metal device.
+ @return A new plane geometry.
+ */
++ (nullable instancetype)planeGeometryWithDevice:(id<MTLDevice>)device;
+
+/**
+ Updates the geometry with the vertices of a plane geometry.
+ 
+ @param planeGeometry A plane geometry.
+ */
+- (void)updateFromPlaneGeometry:(ARPlaneGeometry *)planeGeometry;
+
+@end
+
+NS_ASSUME_NONNULL_END

```