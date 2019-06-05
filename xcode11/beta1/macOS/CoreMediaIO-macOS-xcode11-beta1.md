#CoreMediaIO.framework

``` diff
diff -ruN /tmp/59329-18111/CoreMediaIO.framework/Headers/CMIOHardwareControl.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareControl.h
--- /tmp/59329-18111/CoreMediaIO.framework/Headers/CMIOHardwareControl.h	2019-06-05 16:02:02.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareControl.h	2019-05-24 18:05:06.000000000 -0700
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
diff -ruN /tmp/59329-18111/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h
--- /tmp/59329-18111/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h	2019-06-05 16:02:02.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h	2019-05-24 18:05:06.000000000 -0700
@@ -464,6 +464,8 @@
                         A UInt32 where a value of 0 indicates the device's streams will drop frames when altering frame rates, and a value of 1 means that they won't.
     @constant       kCMIODevicePropertyLocation
                         A UInt32 indicating the location of the device (for values see kCMIODevicePropertyLocationUnknown, etc., below).
+    @constant       kCMIODevicePropertyDeviceHasStreamingError
+                        A UInt32 where 1 means that the CMIODevice failed to stream.
 */
 enum
 {
@@ -495,7 +497,8 @@
     kCMIODevicePropertyIIDCInitialUnitSpace                 = 'iuns',
     kCMIODevicePropertyIIDCCSRData                          = 'csrd',
     kCMIODevicePropertyCanSwitchFrameRatesWithoutFrameDrops = 'frnd',
-    kCMIODevicePropertyLocation                             = 'dloc'
+    kCMIODevicePropertyLocation                             = 'dloc',
+    kCMIODevicePropertyDeviceHasStreamingError              = 'serr',
 };
 
 /*!
diff -ruN /tmp/59329-18111/CoreMediaIO.framework/Headers/CMIOHardwareStream.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareStream.h
--- /tmp/59329-18111/CoreMediaIO.framework/Headers/CMIOHardwareStream.h	2019-06-05 16:02:02.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareStream.h	2019-05-24 18:05:06.000000000 -0700
@@ -345,9 +345,9 @@
                         A procedure to be called when the stream determines when a buffer was output. The procedure and a reference constant are specified by
                         a CMIOStreamScheduledOutputNotificationProcAndRefCon structure.
     @constant       kCMIOStreamPropertyPreferredFormatDescription
-                        A FigFormatDescriptionRef that describes the preferred format for the CMIOStream. When getting this property, the client must release the FigFormatDescriptionRef when
-                        done with it. Either one of the FigFormatDescriptionRefs obtained by getting the kCMIOStreamPropertyFormatDescriptions property can be used, or a new FigFormatDescriptionRef.
-                        FigFormatDescriptionRef can be provided. In the event of the latter, the FigFormatDescriptionEquals() routine will be used to see if the stream can support the provided
+                        A CMFormatDescriptionRef that describes the preferred format for the CMIOStream. When getting this property, the client must release the CMFormatDescriptionRef when
+                        done with it. Either one of the CMFormatDescriptionRefs obtained by getting the kCMIOStreamPropertyFormatDescriptions property can be used, or a new CMFormatDescriptionRef.
+                        CMFormatDescriptionRef can be provided. In the event of the latter, the FigFormatDescriptionEquals() routine will be used to see if the stream can support the provided
                         Setting this property is not a guarantee that the CMIOStream will provide data in this format;  when possible, the CMIOStream will examine all of the values specified by
                         the various clients sharing it, and select the most appropriate configuration. Typically, the value set for this property will only have an effect when the stream is
                         active (unlike kCMIOStreamPropertyFormatDescription, which takes place immediately). Note that if the client is the device master (set using kCMIODevicePropertyDeviceMaster),

```