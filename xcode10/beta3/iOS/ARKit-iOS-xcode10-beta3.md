#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/4406

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2018-06-14 08:49:55.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2018-06-29 10:31:07.000000000 -0400
@@ -11,11 +11,9 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class ARReferenceImage;
+@class ARReferenceObject;
 @class ARVideoFormat;
 @class ARWorldMap;
-#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
-@class ARReferenceObject;
-#endif
 
 /**
  Enum constants for indicating the world alignment.
@@ -168,7 +166,6 @@
  */
 @property (nonatomic, assign) NSInteger maximumNumberOfTrackedImages API_AVAILABLE(ios(12.0));
 
-#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
 /**
  Determines whether this device supports object detection.
  */
@@ -180,7 +177,6 @@
  */
 @property (nonatomic, copy) NSSet<ARReferenceObject *> *detectionObjects API_AVAILABLE(ios(12.0));
 
-#endif
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
 
@@ -254,7 +250,7 @@
 
 @end
 
-#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
+
 /**
  A configuration for scanning objects.
  
@@ -283,5 +279,4 @@
 
 @end
 
-#endif
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2018-06-14 08:49:19.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2018-06-29 10:30:31.000000000 -0400
@@ -47,6 +47,9 @@
     /** Insufficient features. */
     ARErrorCodeInsufficientFeatures          API_AVAILABLE(ios(12.0)) = 400,
     
+    /** Object merge failed. */
+    ARErrorCodeObjectMergeFailed             API_AVAILABLE(ios(12.0)) = 401,
+    
     /** Unable to read or write to file. */
     ARErrorCodeFileIOFailed                  API_AVAILABLE(ios(12.0)) = 500,
 };
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2018-06-14 08:49:19.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2018-06-29 10:30:31.000000000 -0400
@@ -19,9 +19,7 @@
 #import <ARKit/ARLightEstimate.h>
 #import <ARKit/ARPointCloud.h>
 #import <ARKit/ARReferenceImage.h>
-#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
 #import <ARKit/ARReferenceObject.h>
-#endif
 #import <ARKit/ARVideoFormat.h>
 #import <ARKit/ARWorldMap.h>
 
@@ -30,11 +28,9 @@
 #import <ARKit/ARFaceAnchor.h>
 #import <ARKit/ARFaceGeometry.h>
 #import <ARKit/ARImageAnchor.h>
+#import <ARKit/ARObjectAnchor.h>
 #import <ARKit/ARPlaneAnchor.h>
 #import <ARKit/ARPlaneGeometry.h>
-#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
-#import <ARKit/ARObjectAnchor.h>
-#endif
 
 #import <ARKit/ARSCNView.h>
 #import <ARKit/ARSKView.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h	2018-06-14 08:49:20.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h	2018-06-29 10:30:31.000000000 -0400
@@ -1,4 +1,3 @@
-#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
 //
 //  ARObjectAnchor.h
 //  ARKit
@@ -30,5 +29,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h	2018-06-14 08:49:20.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h	2018-06-29 10:30:31.000000000 -0400
@@ -1,4 +1,3 @@
-#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
 //
 //  ARReferenceObject.h
 //  ARKit
@@ -86,6 +85,16 @@
 */
 - (ARReferenceObject *)referenceObjectByApplyingTransform:(simd_float4x4)transform;
 
+/**
+ Returns a new reference object by aligning and merging the provided object with this reference.
+ @discussion This can be used to combine multiple scans of the same object for detection in different conditions. The object being merged
+ must share similar feature points for the merge to succeed.
+ @param object The reference object to align and merge.
+ @param error The error to populate if the merge is not successful.
+ @return A new reference object combining features of both scans or nil if the merge was not successful.
+ */
+- (nullable ARReferenceObject *)referenceObjectByMergingObject:(ARReferenceObject *)object error:(NSError **)error;
+
 /** Unavailable */
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
@@ -93,5 +102,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2018-06-14 08:49:55.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2018-06-29 10:30:31.000000000 -0400
@@ -116,7 +116,6 @@
  */
 - (void)getCurrentWorldMapWithCompletionHandler:(void (^)(ARWorldMap * _Nullable worldMap, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(12.0));
 
-#if !(defined(HIDE_OBJECT_DETECTION_IOS) && HIDE_OBJECT_DETECTION_IOS)
 /**
  Creates a new reference object from scanned features within the provided bounds.
  
@@ -139,7 +138,6 @@
                           completionHandler:(void (^)(ARReferenceObject * _Nullable referenceObject, NSError * _Nullable error))completionHandler
 NS_SWIFT_NAME(createReferenceObject(transform:center:extent:completionHandler:)) API_AVAILABLE(ios(12.0));
 
-#endif
 @end
 
 
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARVideoFormat.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARVideoFormat.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARVideoFormat.h	2018-06-14 08:49:20.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARVideoFormat.h	2018-06-29 10:30:31.000000000 -0400
@@ -5,7 +5,6 @@
 //  Copyright © 2016-2017 Apple Inc. All rights reserved.
 //
 
-#import <Availability.h>
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 

```