#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/4496

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2018-06-29 16:30:31.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAnchor.h	2018-07-12 11:48:27.000000000 +0200
@@ -10,11 +10,29 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class ARAnchor;
+/**
+ An anchor object that can be copied from values of an existing anchor.
+ */
+API_AVAILABLE(ios(12.0))
+@protocol ARAnchorCopying <NSCopying>
+
+/**
+ Initializes a new anchor object copying values from an existing anchor.
+ @discussion This initializer will be called any time copy is called on anchor of this class.
+ This method must be implemented for any ARAnchor subclasses that adds properties.
+ @param anchor The anchor from which to copy values.
+ */
+- (instancetype)initWithAnchor:(ARAnchor *)anchor;
+
+@end
+
+
 /**
  Object representing a physical location and orientation in 3D space.
  */
 API_AVAILABLE(ios(11.0))
-@interface ARAnchor : NSObject <NSCopying, NSSecureCoding>
+@interface ARAnchor : NSObject <ARAnchorCopying, NSSecureCoding>
 
 /**
  Unique identifier of the anchor.
@@ -44,7 +62,6 @@
  */
 - (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform API_AVAILABLE(ios(12.0));
 
-
 /** Unavailable */
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2018-06-29 16:31:07.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2018-07-12 11:49:03.000000000 +0200
@@ -167,11 +167,6 @@
 @property (nonatomic, assign) NSInteger maximumNumberOfTrackedImages API_AVAILABLE(ios(12.0));
 
 /**
- Determines whether this device supports object detection.
- */
-@property (class, nonatomic, readonly, getter=isObjectDetectionSupported) BOOL objectDetectionSupported API_AVAILABLE(ios(12.0));
-
-/**
  Objects to detect in the scene.
  @discussion If set the session will attempt to detect the specified objects. When an object is detected an ARObjectAnchor will be added to the session.
  */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-06-29 16:30:31.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-07-12 11:48:28.000000000 +0200
@@ -36,7 +36,6 @@
  @param image The reference image as CGImage.
  @param orientation The image orientation.
  @param physicalWidth The width in meters of the physical object.
- @return Reference image or nil on error.
  */
 - (instancetype)initWithCGImage:(CGImageRef)image orientation:(CGImagePropertyOrientation)orientation physicalWidth:(CGFloat)physicalWidth NS_SWIFT_NAME(init(_:orientation:physicalWidth:));
 
@@ -46,7 +45,6 @@
  @param pixelBuffer The reference image as CVPixelBuffer.
  @param physicalWidth The width in meters of the physical object.
  @param orientation The image orientation.
- @return Reference image or nil on error.
  */
 - (instancetype)initWithPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(CGImagePropertyOrientation)orientation physicalWidth:(CGFloat)physicalWidth NS_SWIFT_NAME(init(_:orientation:physicalWidth:));
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	2018-06-29 16:30:31.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSCNView.h	2018-07-12 11:49:03.000000000 +0200
@@ -144,7 +144,7 @@
 /**
  Extended debug options for an ARSCNView
  */
-struct ARSCNDebugOptions {} API_AVAILABLE(ios(11.0));
+typedef SCNDebugOptions ARSCNDebugOptions API_AVAILABLE(ios(11.0));
 
 /** Show the world origin in the scene. */
 API_AVAILABLE(ios(11.0))

```