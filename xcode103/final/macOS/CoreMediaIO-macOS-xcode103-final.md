#CoreMediaIO.framework

``` diff
diff -ruN /tmp/28951-8561/CoreMediaIO.framework/Headers/CMIOHardwareControl.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareControl.h
--- /tmp/28951-8561/CoreMediaIO.framework/Headers/CMIOHardwareControl.h	2019-07-22 14:16:42.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareControl.h	2019-06-20 20:57:15.000000000 -0500
@@ -181,6 +181,13 @@
  						the wide-angle direction. Second 1 byte specifies whether digital zoom is enabled or disabled.
  						Third 1 byte represent speed of control change where low number specifies low speed and
  						higher number specifies higher speed. Last 1 byte is padding byte.
+ 	@constant kCMIORollAbsoluteControlClassID
+ 						A CMIOFeratureControl that control rotate degree of camera image. Value ranges from
+ 						+180 to -180 degree with default value set to zero determining no rotation. Positive
+ 						value causes a clockwise rotation of the camera image along with the image
+ 						viewing axis and negative value causes a counter clockwise rotation of camera image.
+ 						Rotation degree can be any value in range +180 to -180 or set of discrete values
+ 						+90, -90, +180/-180. Values supported for rotation degree is implementation specific.
 */
 enum
 {
@@ -211,6 +218,7 @@
 	kCMIOPanTiltAbsoluteControlClassID          = 'ptab',
 	kCMIOPanTiltRelativeControlClassID          = 'ptrl',
 	kCMIOZoomRelativeControlClassID             = 'zomr',
+	kCMIORollAbsoluteControlClassID             = 'rola'
 };
 
 #pragma mark -

```