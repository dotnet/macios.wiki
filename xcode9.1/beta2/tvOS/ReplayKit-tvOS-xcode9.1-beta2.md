#ReplayKit.framework

``` diff
diff -ruN /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h /Applications/Xcode91-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h
--- /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2017-09-16 01:20:43.000000000 -0400
+++ /Applications/Xcode91-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2017-09-30 04:13:41.000000000 -0400
@@ -82,23 +82,11 @@
 };
 
 /*!
- @key kRPVideoSampleOrientationKey
- @abstract Use this key in conjunction with CMGetAttachment on CMSampleBufferRef to get the RPVideoSampleOrientation. 
+ @key RPVideoSampleOrientationKey
+ @abstract Use this key in conjunction with CMGetAttachment on CMSampleBufferRef to get the orientation for the sample. The orientation will follow the enum CGImagePropertyOrientation
  */
 API_AVAILABLE(ios(11.0),tvos(11.0))
-extern NSString *const kRPVideoSampleOrientationKey;
-
-API_AVAILABLE(ios(11.0),tvos(11.0))
-typedef NS_ENUM(NSInteger, RPVideoSampleOrientation) {
-    RPVideoSampleOrientationPortrait = 0,
-    RPVideoSampleOrientationPortraitUpsideDown,
-    RPVideoSampleOrientationPortraitXAxisMirror,
-    RPVideoSampleOrientationPortraitYAxisMirror,
-    RPVideoSampleOrientationLandscapeRight,
-    RPVideoSampleOrientationLandscapeRightMirror,
-    RPVideoSampleOrientationLandscapeLeft,
-    RPVideoSampleOrientationLandscapeLeftMirror,
-};
+extern NSString *const RPVideoSampleOrientationKey;
 
 /*!
  @class RPBroadcastSampleHandler

```