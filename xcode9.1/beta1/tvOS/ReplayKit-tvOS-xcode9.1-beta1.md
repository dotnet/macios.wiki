#ReplayKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2017-08-05 02:48:35.000000000 -0400
+++ /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2017-09-16 01:20:43.000000000 -0400
@@ -82,6 +82,25 @@
 };
 
 /*!
+ @key kRPVideoSampleOrientationKey
+ @abstract Use this key in conjunction with CMGetAttachment on CMSampleBufferRef to get the RPVideoSampleOrientation. 
+ */
+API_AVAILABLE(ios(11.0),tvos(11.0))
+extern NSString *const kRPVideoSampleOrientationKey;
+
+API_AVAILABLE(ios(11.0),tvos(11.0))
+typedef NS_ENUM(NSInteger, RPVideoSampleOrientation) {
+    RPVideoSampleOrientationPortrait = 0,
+    RPVideoSampleOrientationPortraitUpsideDown,
+    RPVideoSampleOrientationPortraitXAxisMirror,
+    RPVideoSampleOrientationPortraitYAxisMirror,
+    RPVideoSampleOrientationLandscapeRight,
+    RPVideoSampleOrientationLandscapeRightMirror,
+    RPVideoSampleOrientationLandscapeLeft,
+    RPVideoSampleOrientationLandscapeLeftMirror,
+};
+
+/*!
  @class RPBroadcastSampleHandler
  @abstract Subclass this class to handle CMSampleBuffer objects as they are captured by ReplayKit. To enable this mode of handling, set the RPBroadcastProcessMode in the extension's info.plist to RPBroadcastProcessModeSampleBuffer.
  */

```