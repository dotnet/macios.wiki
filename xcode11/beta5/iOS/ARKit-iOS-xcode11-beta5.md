#ARKit.framework

``` diff
diff -ruN /tmp/13627-3954/ARKit.framework/Headers/ARCoachingOverlayView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h
--- /tmp/13627-3954/ARKit.framework/Headers/ARCoachingOverlayView.h	2019-07-29 14:46:13.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h	2019-07-25 17:45:08.000000000 -0400
@@ -48,7 +48,7 @@
  @discussion This property can be used to set the `session` when loading from a storyboard. Setting this property at runtime will also
  set the `session` property.
  */
-@property (nonatomic, weak, nullable) IBOutlet id<ARSessionProviding> sessionProvider;
+@property (nonatomic, weak, nullable) IBOutlet NSObject<ARSessionProviding> *sessionProvider;
 
 /**
  The session that the view uses to update coaching
diff -ruN /tmp/13627-3954/ARKit.framework/Headers/ARMatteGenerator.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMatteGenerator.h
--- /tmp/13627-3954/ARKit.framework/Headers/ARMatteGenerator.h	2019-07-29 14:46:13.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMatteGenerator.h	2019-07-25 17:46:46.000000000 -0400
@@ -19,6 +19,7 @@
  The resolution at which the matte is to be generated.
  @discussion The matte generated per frame can be full resolution of the captured camera image or half resolution. The caller chooses one of the options from ARMatteResolution during initialization.
  */
+API_AVAILABLE(ios(13.0))
 typedef NS_ENUM(NSInteger, ARMatteResolution) {
     
     /* Matte generated at camera image resolution. */
@@ -33,6 +34,7 @@
  An object designed to generate either full resolution or half resolution matte given the ARFrame.
  @discussion The caller initializes the object once and calls the alpha matte generation API for every ARFrame with the captured image and segmentation stencil.
  */
+API_AVAILABLE(ios(13.0))
 @interface ARMatteGenerator : NSObject
 
 /**
diff -ruN /tmp/13627-3954/ARKit.framework/Headers/ARSession.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /tmp/13627-3954/ARKit.framework/Headers/ARSession.h	2019-07-29 14:46:13.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2019-07-25 17:46:47.000000000 -0400
@@ -325,6 +325,7 @@
  */
 @protocol ARSessionProviding <NSObject>
 
+/// To ensure session changes are detected, Swift classes should mark this property as `@objc` and `dynamic`
 @property (readonly) ARSession *session;
 
 @end

```