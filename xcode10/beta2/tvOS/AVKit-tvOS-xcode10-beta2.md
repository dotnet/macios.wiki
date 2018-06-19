#AVKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2018-05-31 00:10:52.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2018-06-14 00:57:07.000000000 -0400
@@ -40,7 +40,7 @@
 
 /*!
 	@property	requiresLinearPlayback
-	@abstract	Disables certain user operations (fast forward, forward skip, and scrubbing).
+	@abstract	Disables certain user operations, such as scanning, skipping, and scrubbing.
 	@discussion	This can be used to enforce playback of mandatory content (such as legalese or advertisements).
  */
 @property (nonatomic) BOOL requiresLinearPlayback;

```