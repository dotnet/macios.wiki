#WatchConnectivity.framework
https://github.com/xamarin/xamarin-macios/pull/4205

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h	2018-03-14 03:48:01.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h	2018-05-31 01:39:52.000000000 -0700
@@ -22,6 +22,7 @@
 NS_CLASS_AVAILABLE_IOS(9.0)
 @interface WCSessionFileTransfer : NSObject
 @property (nonatomic, readonly) WCSessionFile *file;
+@property (nonatomic, readonly) NSProgress *progress API_AVAILABLE(ios(12.0), watchos(5.0));
 @property (nonatomic, readonly, getter=isTransferring) BOOL transferring;
 - (void)cancel;
 @end

```