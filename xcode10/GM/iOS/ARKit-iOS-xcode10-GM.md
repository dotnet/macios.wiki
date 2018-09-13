#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/4797

``` diff
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	2018-08-10 15:06:30.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	2018-08-29 07:50:50.000000000 -0400
@@ -24,6 +24,35 @@
 } NS_SWIFT_NAME(ARPlaneAnchor.Alignment);
 
 /**
+ A value describing the classification status of a plane anchor.
+ */
+API_AVAILABLE(ios(12.0))
+typedef NS_ENUM(NSInteger, ARPlaneClassificationStatus) {
+    /** Plane classification is currently unavailable. */
+    ARPlaneClassificationStatusNotAvailable = 0,
+    /** ARKit has not yet determined the classification of this plane. */
+    ARPlaneClassificationStatusUndetermined,
+    /** ARKit is confident the plane is not any of the known classes. */
+    ARPlaneClassificationStatusUnknown,
+    /** ARKit has a classification for the plane it is confident in. */
+    ARPlaneClassificationStatusKnown
+} NS_REFINED_FOR_SWIFT;
+
+/**
+ A value describing the classification of a plane anchor.
+ */
+API_AVAILABLE(ios(12.0))
+typedef NS_ENUM(NSInteger, ARPlaneClassification) {
+    /** The classification is not any of the known classes. */
+    ARPlaneClassificationNone = 0,
+    ARPlaneClassificationWall,
+    ARPlaneClassificationFloor,
+    ARPlaneClassificationCeiling,
+    ARPlaneClassificationTable,
+    ARPlaneClassificationSeat
+} NS_REFINED_FOR_SWIFT;
+
+/**
  An anchor representing a planar surface in the world.
  @discussion Planes are defined in the X and Z direction, where Y is the surface’s normal.
  */
@@ -31,6 +60,11 @@
 @interface ARPlaneAnchor : ARAnchor
 
 /**
+ Determines whether plane classification is supported on this device.
+ */
+@property (class, nonatomic, readonly, getter=isClassificationSupported) BOOL classificationSupported API_AVAILABLE(ios(12.0));
+
+/**
  The alignment of the plane.
  */
 @property (nonatomic, readonly) ARPlaneAnchorAlignment alignment;
@@ -50,6 +84,16 @@
  */
 @property (nonatomic, strong, readonly) ARPlaneGeometry *geometry API_AVAILABLE(ios(11.3));
 
+/**
+ Classification status of the plane.
+ */
+@property (nonatomic, assign, readonly) ARPlaneClassificationStatus classificationStatus API_AVAILABLE(ios(12.0)) NS_REFINED_FOR_SWIFT;
+
+/**
+ Classification of the plane.
+ */
+@property (nonatomic, assign, readonly) ARPlaneClassification classification API_AVAILABLE(ios(12.0)) NS_REFINED_FOR_SWIFT;
+
 /** Unavailable */
 - (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
 - (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform NS_UNAVAILABLE;

```