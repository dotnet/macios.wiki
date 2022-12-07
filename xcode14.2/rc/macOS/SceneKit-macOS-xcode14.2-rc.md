#SceneKit.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNView.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNView.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNView.h	2022-10-06 13:30:39.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNView.h	2022-11-12 15:59:26.000000000 -0500
@@ -88,16 +88,16 @@
  @property allowsCameraControl
  @abstract A Boolean value that determines whether the user can manipulate the point of view used to render the scene. 
  @discussion  When set to YES, the user can manipulate the current point of view with the mouse or the trackpad. The scene graph and existing cameras won't be modified by this action. The default value of this property is NO.
-     Note that the primary purpose of this property is to aid in debugging your application. You may want to implement you own camera controller suitable for your application.
+     Note that the primary purpose of this property is to aid in debugging your application. You may want to implement your own camera controller suitable for your application.
      The built-in camera controller let you:
-       - drag the mouse to rotate the camera around the scene.
+       - drag the mouse to rotate the camera around the scene
        - drag+cmd to rotate the camera in local space
        - drag+shift to rotate using sticky axis
-       - use the scroll wheel or alt+drag the mouse to translate the camera on its local X,Y plan.
+       - use the scroll wheel or alt+drag the mouse to translate the camera on its local X,Y plan
        - alt+scroll wheel to move the camera forward/backward
-       - rotate gesture (trackpad only) to roll the camera (rotation on the Z axis).
-       - pinch gesture (trackpad only) move the camera forward/backward.
-       - alt + pinch gesture (trackpad only) to zoom-in / zoom-out (change the fov of the camera).
+       - rotate gesture (trackpad only) to roll the camera (rotation around the Z axis)
+       - pinch gesture (trackpad only) move the camera forward/backward
+       - alt + pinch gesture (trackpad only) to zoom-in / zoom-out (change the field of view of the camera)
  */
 @property(nonatomic) BOOL allowsCameraControl;
 

```