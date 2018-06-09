#WatchConnectivity.framework
https://github.com/xamarin/xamarin-macios/pull/4205

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h	2018-04-27 20:10:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h	2018-05-31 01:40:45.000000000 -0700
@@ -22,6 +22,7 @@
 NS_CLASS_AVAILABLE_IOS(9.0)
 @interface WCSessionFileTransfer : NSObject
 @property (nonatomic, readonly) WCSessionFile *file;
+@property (nonatomic, readonly) NSProgress *progress API_AVAILABLE(ios(12.0), watchos(5.0));
 @property (nonatomic, readonly, getter=isTransferring) BOOL transferring;
 - (void)cancel;
 @end

```