#ARKit.framework

``` diff
diff -ruN /tmp/91619-30413/ARKit.framework/Headers/ARFrame.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /tmp/91619-30413/ARKit.framework/Headers/ARFrame.h	2019-08-19 19:25:13.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2019-08-06 20:58:31.000000000 -0400
@@ -74,7 +74,6 @@
  */
 @property (nonatomic, readonly) NSTimeInterval timestamp;
 
-
 /**
  The frame’s captured image.
  */
diff -ruN /tmp/91619-30413/ARKit.framework/Headers/ARKit.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h
--- /tmp/91619-30413/ARKit.framework/Headers/ARKit.h	2019-08-19 19:25:13.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARKit.h	2019-08-06 20:58:31.000000000 -0400
@@ -47,5 +47,4 @@
 #import <ARKit/ARSKView.h>
 #import <ARKit/ARMatteGenerator.h>
 
-
 #import <ARKit/ARQuickLookPreviewItem.h>
diff -ruN /tmp/91619-30413/ARKit.framework/Headers/ARSession.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /tmp/91619-30413/ARKit.framework/Headers/ARSession.h	2019-08-19 19:25:13.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2019-08-06 20:58:32.000000000 -0400
@@ -64,7 +64,6 @@
  */
 @property (nonatomic, strong, nullable) dispatch_queue_t delegateQueue;
 
-
 /**
  The current frame of the session.
  */
@@ -77,6 +76,7 @@
 
 
 
+
 /**
  Runs the session with the provided configuration.
  @discussion Calling run on a session that has already started will

```