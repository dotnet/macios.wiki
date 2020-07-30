#AVKit.framework
https://github.com/xamarin/xamarin-macios/pull/9233

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2020-06-10 00:59:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2020-07-17 06:24:50.000000000 -0400
@@ -109,8 +109,8 @@
 
 /*!
 	@method		stopPictureInPicture
-	@abstract	Stop Picture in Picture for the provided AVPlayerLayer if currently active.
-	@discussion	See -startPictureInPicture for details.
+	@abstract	Stop the local Picture in Picture if currently active. On tvOS, this can also stop Picture in Picture sessions for other applications.
+	@discussion	See startPictureInPicture for details.
  */
 - (void)stopPictureInPicture;
 
@@ -133,11 +133,18 @@
 @property (nonatomic, readonly, getter = isPictureInPictureSuspended) BOOL pictureInPictureSuspended;
 
 /*!
-    @property    requiresLinearPlayback
-    @abstract    Disables certain user operations (fast forward, forward skip, and scrubbing).
-    @discussion  This can be used to temporarily enforce playback of mandatory content (such as legalese or advertisements).
+	@property	canStopPictureInPicture
+	@abstract	Whether or not any Picture in Picture is active, and can be stopped.
+	@discussion	When true, stopPictureInPicture will stop the active Picture in Picture session. Apps should re-inspect the system-provided picture in picture start button image when this property changes. Observable.
  */
-@property (nonatomic) BOOL requiresLinearPlayback API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+@property (nonatomic, readonly) BOOL canStopPictureInPicture API_AVAILABLE(tvos(14.0)) API_UNAVAILABLE(ios, macos, watchos);
+
+/*!
+	@property	requiresLinearPlayback
+	@abstract	Disables certain user operations (fast forward, forward skip, and scrubbing).
+	@discussion	This can be used to temporarily enforce playback of mandatory content (such as legalese or advertisements).
+ */
+@property (nonatomic) BOOL requiresLinearPlayback API_AVAILABLE(ios(14.0), macos(11.0), tvos(14.0)) API_UNAVAILABLE(watchos);
 
 @end
 

```