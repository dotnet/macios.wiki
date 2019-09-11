# StoreKit.framework
https://github.com/xamarin/xamarin-macios/pull/6978

``` diff
diff -ruN /tmp/4000-14591/StoreKit.framework/Headers/StoreKit.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h
--- /tmp/4000-14591/StoreKit.framework/Headers/StoreKit.h	2019-09-10 16:31:39.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h	2019-08-19 21:29:30.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <StoreKit/SKAdNetwork.h>
+#import <StoreKit/SKArcadeService.h>
 #import <StoreKit/SKCloudServiceController.h>
 #import <StoreKit/SKCloudServiceSetupViewController.h>
 #import <StoreKit/SKDownload.h>

```