#ReplayKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2017-09-29 23:08:11.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2017-10-26 00:09:42.000000000 -0400
@@ -89,6 +89,13 @@
 extern NSString *const RPVideoSampleOrientationKey;
 
 /*!
+ @key RPApplicationInfoBundleIdentifierKey
+ @abstract Use this key to retrieve bundle identifier from dictionary provided by broadcastAnnotatedWithApplicationInfo
+ */
+API_AVAILABLE(ios(11.2)) API_UNAVAILABLE(tvos)
+extern NSString *const RPApplicationInfoBundleIdentifierKey;
+
+/*!
  @class RPBroadcastSampleHandler
  @abstract Subclass this class to handle CMSampleBuffer objects as they are captured by ReplayKit. To enable this mode of handling, set the RPBroadcastProcessMode in the extension's info.plist to RPBroadcastProcessModeSampleBuffer.
  */
@@ -109,6 +116,11 @@
 /*! @abstract Method is called when the RPBroadcastController finishBroadcast method is called from the broadcasting application. */
 - (void)broadcastFinished;
 
+/*! @abstract Method is called when broadcast is started from Control Center and provides extension information about the first application opened or used during the broadcast.
+    @param applicationInfo Dictionary that contains information about the first application opened or used buring the broadcast.
+ */
+- (void)broadcastAnnotatedWithApplicationInfo:(NSDictionary *)applicationInfo API_AVAILABLE(ios(11.2)) API_UNAVAILABLE(tvos);
+
 /*! @abstract Method is called as video and audio data become available during a broadcast session and is delivered as CMSampleBuffer objects.
     @param sampleBuffer CMSampleBuffer object which contains either video or audio data.
     @param sampleBufferType Determine's the type of the sample buffer defined by the RPSampleBufferType enum.

```