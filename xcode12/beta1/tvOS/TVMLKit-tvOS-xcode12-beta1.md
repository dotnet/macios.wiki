# TVMLKit.framework
https://github.com/xamarin/xamarin-macios/pull/8966

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVApplicationController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVApplicationController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVApplicationController.h	2020-03-06 13:49:53.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVApplicationController.h	2020-06-18 10:47:17.000000000 -0400
@@ -32,6 +32,11 @@
 @property (nonatomic, copy, nullable) NSString *storageIdentifier;
 
 /*!
+ @brief Allows PiP to happen when playing back media
+ */
+@property (nonatomic, readwrite) BOOL supportsPictureInPicturePlayback NS_AVAILABLE_IOS(14_0);
+
+/*!
  @brief Data that gets passed to JavaScript onLaunch method. Values must be
             serializable. If app intends for JavaScript to handle openURL: then
             launchOptions should include UIApplicationLaunchOptionsURLKey and

```