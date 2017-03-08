#WatchConnectivity.framework
Alex
``` diff
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h	2017-02-10 07:50:56.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSessionFile.h	2017-02-22 03:08:05.000000000 -0500
@@ -13,7 +13,7 @@
  */
 NS_CLASS_AVAILABLE_IOS(9.0)
 @interface WCSessionFile : NSObject
-@property (nonatomic, readonly, nullable) NSURL *fileURL;
+@property (nonatomic, readonly) NSURL *fileURL;
 @property (nonatomic, copy, readonly, nullable) NSDictionary<NSString *, id> *metadata;
 @end
 

```