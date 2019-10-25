#TVMLKit.framework
waleed
https://github.com/xamarin/xamarin-macios/pull/7292
``` diff
diff -ruN /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKitErrors.h /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKitErrors.h
--- /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKitErrors.h	2019-09-27 13:36:44.000000000 -0400
+++ /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKitErrors.h	2019-10-08 19:25:20.000000000 -0400
@@ -18,10 +18,12 @@
 typedef NS_ENUM(NSInteger, TVMLKitError) {
     TVMLKitErrorUnknown = 1,
 
+    TVMLKitErrorInvalidArguments,
+    
     TVMLKitErrorInternetUnavailable,
     TVMLKitErrorFailedToLaunch,
     
     TVMLKitErrorLast
 } NS_ENUM_AVAILABLE_IOS(9_0);
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END

```
