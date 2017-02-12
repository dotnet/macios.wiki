#WatchConnectivity.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h	2016-09-13 03:06:14.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h	2017-01-11 02:20:57.000000000 -0500
@@ -13,7 +13,7 @@
  */
 NS_CLASS_AVAILABLE_IOS(9.0)
 @interface WCSessionFile : NSObject
-@property (nonatomic, readonly) NSURL *fileURL;
+@property (nonatomic, readonly, nullable) NSURL *fileURL;
 @property (nonatomic, copy, readonly, nullable) NSDictionary<NSString *, id> *metadata;
 @end
 

```