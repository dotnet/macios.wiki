#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/10158

``` diff
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAppClipCodeAnchor.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAppClipCodeAnchor.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAppClipCodeAnchor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARAppClipCodeAnchor.h	2020-11-10 16:56:29.000000000 -0500
@@ -0,0 +1,54 @@
+//
+//  ARAppClipCodeAnchor.h
+//  ARKit
+//
+//  Copyright © 2017-2020 Apple Inc. All rights reserved.
+//
+
+#import <ARKit/ARAnchor.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+A value describing app clip code URL decoding state.
+*/
+API_AVAILABLE(ios(14.3))
+typedef NS_ENUM(NSInteger, ARAppClipCodeURLDecodingState) {
+    /** App clip code tracking is attempting to decode the URL. */
+    ARAppClipCodeURLDecodingStateDecoding,
+	
+    /** App clip code tracking failed to decode the URL. */
+    ARAppClipCodeURLDecodingStateFailed,
+    
+    /** App clip code tracking decoded the URL. */
+    ARAppClipCodeURLDecodingStateDecoded
+} NS_SWIFT_NAME(ARAppClipCodeAnchor.URLDecodingState);
+
+/**
+ An anchor representing an app clip code in the world.
+ */
+API_AVAILABLE(ios(14.3))
+@interface ARAppClipCodeAnchor : ARAnchor <ARTrackable>
+
+/**
+The URL encoded in this app clip code. Not nil only if urlDecodingState is .decoded.
+ */
+@property (nonatomic, copy, nullable, readonly) NSURL *url;
+
+/**
+ The URL decoding state of the app clip code.
+ */
+@property (nonatomic, assign, readonly) ARAppClipCodeURLDecodingState urlDecodingState;
+
+/**
+The estimated radius of the app clip code in meters.
+ */
+@property (nonatomic, assign, readonly) float radius;
+
+/** Unavailable */
+- (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
+- (instancetype)initWithName:(NSString *)name transform:(simd_float4x4)transform NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-09-30 21:20:11.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-11-10 17:23:05.000000000 -0500
@@ -298,6 +298,15 @@
  */
 @property (nonatomic, assign, getter=userFaceTrackingEnabled) BOOL userFaceTrackingEnabled API_AVAILABLE(ios(13.0));
 
+/**
+ Enable or disable app clip code tracking. Disabled by default. When enabled, detected app clip codes will be surfaced as an ARAppClipCodeAnchor.
+ */
+@property (nonatomic, assign) BOOL appClipCodeTrackingEnabled API_AVAILABLE(ios(14.3));
+
+/**
+ Indicates whether app clip code tracking can be enabled on this device.
+ */
+@property (class, nonatomic, readonly) BOOL supportsAppClipCodeTracking API_AVAILABLE(ios(14.3));
 
 /**
  Indicates whether the scene reconstruction type is supported for the configuration on this device.
@@ -515,6 +524,15 @@
  */
 @property (nonatomic, assign) NSInteger maximumNumberOfTrackedImages;
 
+/**
+ Enable or disable app clip code tracking. Disabled by default. When enabled, detected app clip codes will be surfaced as an ARAppClipCodeAnchor.
+ */
+@property (nonatomic, assign) BOOL appClipCodeTrackingEnabled API_AVAILABLE(ios(14.3));
+
+/**
+ Indicates whether app clip code tracking can be enabled on this device.
+ */
+@property (class, nonatomic, readonly) BOOL supportsAppClipCodeTracking API_AVAILABLE(ios(14.3));
 
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("Use init() instead");
@@ -611,6 +629,15 @@
  */
 @property (nonatomic, copy) NSSet<ARReferenceObject *> *detectionObjects;
 
+/**
+ Enable or disable app clip code tracking. Disabled by default. When enabled, detected app clip codes will be surfaced as an ARAppClipCodeAnchor.
+ */
+@property (nonatomic, assign) BOOL appClipCodeTrackingEnabled API_AVAILABLE(ios(14.3));
+
+/**
+ Indicates whether app clip code tracking can be enabled on this device.
+ */
+@property (class, nonatomic, readonly) BOOL supportsAppClipCodeTracking API_AVAILABLE(ios(14.3));
 
 /**
  Determines the availability of geo tracking at the current location.
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKitCore.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKitCore.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKitCore.h	2020-09-30 21:15:18.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKitCore.h	2020-11-10 16:51:42.000000000 -0500
@@ -36,6 +36,7 @@
 #import <ARKit/ARPlaneGeometry.h>
 #import <ARKit/ARGeoAnchor.h>
 #import <ARKit/ARGeoTrackingTypes.h>
+#import <ARKit/ARAppClipCodeAnchor.h>
 
 
 

```