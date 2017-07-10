#ARKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2017-06-16 01:02:37.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2017-06-29 03:27:37.000000000 -0400
@@ -17,7 +17,6 @@
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSInteger, ARTrackingState) {
-    
     /** Tracking is not available. */
     ARTrackingStateNotAvailable,
     
@@ -36,12 +35,15 @@
     /** Tracking is not limited. */
     ARTrackingStateReasonNone,
     
+    /** Tracking is limited due to initialization in progress. */
+    ARTrackingStateReasonInitializing,
+    
     /** Tracking is limited due to a excessive motion of the camera. */
     ARTrackingStateReasonExcessiveMotion,
     
     /** Tracking is limited due to a lack of features visible to the camera. */
     ARTrackingStateReasonInsufficientFeatures,
-} NS_REFINED_FOR_SWIFT;
+} NS_SWIFT_NAME(ARCamera.TrackingStateReason);
 
 
 /**
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2017-06-16 01:02:37.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2017-06-29 03:27:37.000000000 -0400
@@ -23,6 +23,9 @@
     /** A sensor failed to provide the required input. */
     ARErrorCodeSensorFailed               = 102,
     
+    /** App does not have permission to use the camera. The user may change this in settings. */
+    ARErrorCodeCameraUnauthorized         = 103,
+    
     /** World tracking has encountered a fatal error. */
     ARErrorCodeWorldTrackingFailed        = 200,
 };

```