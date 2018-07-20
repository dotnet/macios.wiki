#TVMLKit.framework
https://github.com/xamarin/xamarin-macios/pull/4459

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h	2018-06-29 18:41:26.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h	2018-07-12 06:47:16.000000000 +0200
@@ -141,8 +141,8 @@
 // URL to the artwork for this item.
 @property (nonatomic, strong, readonly, nullable) NSURL *artworkImageURL;
 
-// Flag indicating whether an audio asset contains explicit tyrics/content.
-@property (nonatomic, readonly, getter=isExplicit) BOOL explicit;
+// Flag indicating whether an audio asset contains explicit lyrics/content.
+@property (nonatomic, readonly, getter=isExplicitContent) BOOL explicitContent;
 
 // Player starts from this time.
 @property (nonatomic, assign, readonly) NSTimeInterval resumeTime;

```