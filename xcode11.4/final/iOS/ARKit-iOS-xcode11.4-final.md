#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/8190

``` diff
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-02-28 10:41:28.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-03-06 08:26:02.000000000 -0500
@@ -100,6 +100,20 @@
     ARPlaneDetectionVertical API_AVAILABLE(ios(11.3)) = (1 << 1)
 } NS_SWIFT_NAME(ARWorldTrackingConfiguration.PlaneDetection);
 
+/**
+ Types of scene reconstruction.
+ */
+API_AVAILABLE(ios(13.4))
+typedef NS_OPTIONS(NSUInteger, ARSceneReconstruction) {
+    /** No scene reconstruction is run. */
+    ARSceneReconstructionNone                   = 0,
+    
+    /** Scene reconstruction generates a mesh of the world */
+    ARSceneReconstructionMesh                   = (1 << 0),
+    
+    /** Scene reconstruction generates a mesh of the world with classification for each face. */
+    ARSceneReconstructionMeshWithClassification = (1 << 1) | (1 << 0)
+} NS_SWIFT_NAME(ARConfiguration.SceneReconstruction);
 
 /**
  An object to describe and configure the Augmented Reality techniques to be used in an ARSession.
@@ -267,6 +281,18 @@
  @see ARFaceAnchor
  */
 @property (nonatomic, assign, getter=userFaceTrackingEnabled) BOOL userFaceTrackingEnabled API_AVAILABLE(ios(13.0));
+/**
+ Indicates whether the scene reconstruction type is supported for the configuration on this device.
+ */
++ (BOOL)supportsSceneReconstruction:(ARSceneReconstruction)sceneReconstruction API_AVAILABLE(ios(13.4));
+
+/**
+ Type of scene reconstruction to run. Defaults to ARSceneReconstructionNone.
+ @see ARMeshAnchor
+ @discussion If set to a value other than ARSceneReconstructionNone, output of scene reconstruction will be added to the session as
+ ARMeshAnchor objects.
+ */
+@property (nonatomic, assign) ARSceneReconstruction sceneReconstruction API_AVAILABLE(ios(13.4));
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
 
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2020-02-28 10:44:32.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2020-03-06 08:29:07.000000000 -0500
@@ -36,6 +36,8 @@
 #import <ARKit/ARParticipantAnchor.h>
 #import <ARKit/ARPlaneAnchor.h>
 #import <ARKit/ARPlaneGeometry.h>
+#import <ARKit/ARMeshGeometry.h>
+#import <ARKit/ARMeshAnchor.h>
 
 #import <ARKit/ARSkeleton.h>
 #import <ARKit/ARSkeletonDefinition.h>
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMeshAnchor.h /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMeshAnchor.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMeshAnchor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMeshAnchor.h	2020-03-06 08:29:07.000000000 -0500
@@ -0,0 +1,31 @@
+//
+//  ARMeshAnchor.h
+//  ARKit
+//
+//  Copyright &copy; 2019 Apple Inc. All rights reserved.
+//
+
+#import <ARKit/ARAnchor.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class ARMeshGeometry;
+
+/*
+ An anchor representing a mesh in the world.
+ */
+API_AVAILABLE(ios(13.4))
+@interface ARMeshAnchor : ARAnchor
+
+/**
+ Geometry of the mesh in anchor's coordinate system.
+ */
+@property (nonatomic, readonly) ARMeshGeometry *geometry;
+
+/** Unavailable */
+- (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMeshGeometry.h /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMeshGeometry.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMeshGeometry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMeshGeometry.h	2020-03-06 08:29:08.000000000 -0500
@@ -0,0 +1,152 @@
+//
+//  ARMeshGeometry.h
+//  ARKit
+//
+//  Copyright &copy; 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Metal/Metal.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A container for vector data of a geometry.
+ */
+API_AVAILABLE(ios(13.4))
+@interface ARGeometrySource : NSObject<NSSecureCoding>
+
+/**
+ A Metal buffer containing per-vector data for the source.
+ */
+@property (nonatomic, strong, readonly) id<MTLBuffer> buffer;
+
+/**
+ The number of vectors in the source.
+ */
+@property (nonatomic, assign, readonly) NSInteger count;
+
+/**
+ The type of per-vector data in the buffer.
+ */
+@property (nonatomic, assign, readonly) MTLVertexFormat format;
+
+/**
+ The number of scalar components in each vector.
+ */
+@property (nonatomic, assign, readonly) NSInteger componentsPerVector;
+
+/**
+ The offset (in bytes) from the beginning of the buffer.
+ */
+@property (nonatomic, assign, readonly) NSInteger offset;
+
+/**
+ The number of bytes from a vector to the next one in the buffer.
+ */
+@property (nonatomic, assign, readonly) NSInteger stride;
+
+/** Unavailable */
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+The primitive that defines how vertices are connected.
+*/
+API_AVAILABLE(ios(13.4))
+typedef NS_ENUM(NSInteger, ARGeometryPrimitiveType) {
+    /// The geometry element is a sequence of line segments, where each line segment is described by two new vertices.
+    ARGeometryPrimitiveTypeLine,
+    /// The geometry element is a sequence of triangles, where each triangle is described by three new vertices.
+    ARGeometryPrimitiveTypeTriangle
+};
+
+/**
+ A container for index data describing how vertices connect to define a geometry.
+ */
+API_AVAILABLE(ios(13.4))
+@interface ARGeometryElement : NSObject<NSSecureCoding>
+
+/**
+ A Metal buffer containing index data that defines the geometry.
+ */
+@property (nonatomic, strong, readonly) id<MTLBuffer> buffer;
+
+/**
+ The number of primitives in the buffer.
+ */
+@property (nonatomic, assign, readonly) NSInteger count;
+
+/**
+ The number of bytes that represent an index value.
+ */
+@property (nonatomic, assign, readonly) NSInteger bytesPerIndex;
+
+/**
+ The number of indices for each primitive.
+ @see ARGeometryPrimitiveType
+ @discussion This is based on the primitiveType. For ARGeometryPrimitiveTypeTriangle the value is 3.
+ */
+@property (nonatomic, assign, readonly) NSInteger indexCountPerPrimitive;
+
+/**
+ The type of the geometry element.
+ */
+@property(nonatomic, assign, readonly) ARGeometryPrimitiveType primitiveType;
+
+/** Unavailable */
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ A value describing the classification of a mesh face.
+ */
+API_AVAILABLE(ios(13.4))
+typedef NS_ENUM(NSInteger, ARMeshClassification) {
+    ARMeshClassificationNone = 0,
+    ARMeshClassificationWall,
+    ARMeshClassificationFloor,
+    ARMeshClassificationCeiling,
+    ARMeshClassificationTable,
+    ARMeshClassificationSeat,
+    ARMeshClassificationWindow,
+    ARMeshClassificationDoor,
+};
+
+/**
+A three-dimensional shape that represents the geometry of a mesh.
+*/
+API_AVAILABLE(ios(13.4))
+@interface ARMeshGeometry : NSObject<NSSecureCoding>
+
+/*
+ The vertices of the mesh.
+ */
+@property (nonatomic, strong, readonly) ARGeometrySource *vertices;
+
+/*
+ The normals of the mesh.
+ */
+@property (nonatomic, strong, readonly) ARGeometrySource *normals;
+
+/*
+ A list of all faces in the mesh.
+ */
+@property (nonatomic, strong, readonly) ARGeometryElement *faces;
+
+/*
+ Classification for each face in the mesh.
+ */
+@property (nonatomic, strong, readonly, nullable) ARGeometrySource *classification;
+
+/** Unavailable */
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2020-02-28 10:44:33.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2020-03-06 08:29:08.000000000 -0500
@@ -38,6 +38,8 @@
     
     /** The session will stop currently active tracked raycasts. */
     ARSessionRunOptionStopTrackedRaycasts     = (1 << 2),
+    /** The session will reset scene reconstruction. */
+    ARSessionRunOptionResetSceneReconstruction     = (1 << 3)
 } NS_SWIFT_NAME(ARSession.RunOptions);
 
 /**

```