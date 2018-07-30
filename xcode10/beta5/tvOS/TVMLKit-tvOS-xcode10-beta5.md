#TVMLKit.framework
https://github.com/xamarin/xamarin-macios/pull/4527

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h	2018-07-12 00:47:16.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h	2018-07-27 10:07:18.000000000 -0400
@@ -142,7 +142,7 @@
 @property (nonatomic, strong, readonly, nullable) NSURL *artworkImageURL;
 
 // Flag indicating whether an audio asset contains explicit lyrics/content.
-@property (nonatomic, readonly, getter=isExplicitContent) BOOL explicitContent;
+@property (nonatomic, readonly) BOOL containsExplicitContent;
 
 // Player starts from this time.
 @property (nonatomic, assign, readonly) NSTimeInterval resumeTime;

```