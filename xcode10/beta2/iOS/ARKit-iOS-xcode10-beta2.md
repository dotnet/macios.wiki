#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/4302

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2018-05-31 04:40:54.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2018-06-14 08:49:19.000000000 -0400
@@ -143,9 +143,9 @@
 API_AVAILABLE(ios(12.0)) NS_REFINED_FOR_SWIFT;
 
 /**
- Creates a view matrix for the camera given an interface orientation.
+ Returns the view matrix for the camera with a given interface orientation.
  
- @discussion The view matrix can be used to transform geometry into camera space for a given orientation
+ @discussion The view matrix can be used to transform geometry from world space into camera space for a given orientation.
  @param orientation The interface orientation that will be used to render the camera’s view.
  */
 - (simd_float4x4)viewMatrixForOrientation:(UIInterfaceOrientation)orientation;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	2018-05-31 04:40:18.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARPlaneAnchor.h	2018-06-14 08:49:20.000000000 -0400
@@ -6,7 +6,6 @@
 //
 
 #import <ARKit/ARAnchor.h>
-#import <CoreGraphics/CoreGraphics.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-05-31 04:40:18.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-06-14 08:49:20.000000000 -0400
@@ -18,7 +18,7 @@
  A reference image to be detected in the scene.
  */
 API_AVAILABLE(ios(11.3))
-@interface ARReferenceImage : NSObject<NSCopying>
+@interface ARReferenceImage : NSObject
 
 /**
  An optional name used to identify the image.
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h	2018-05-31 04:40:18.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h	2018-06-14 08:49:20.000000000 -0400
@@ -21,7 +21,7 @@
  A reference object to track in the scene.
  */
 API_AVAILABLE(ios(12.0))
-@interface ARReferenceObject : NSObject<NSCopying, NSSecureCoding>
+@interface ARReferenceObject : NSObject<NSSecureCoding>
 
 /**
  An optional name used to identify the object.

```