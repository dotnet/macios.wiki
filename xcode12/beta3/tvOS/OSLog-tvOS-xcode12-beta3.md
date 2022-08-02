#OSLog.framework
https://github.com/xamarin/xamarin-macios/pull/9482

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Entry.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Entry.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Entry.h	2020-06-09 02:52:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Entry.h	2020-07-17 21:42:41.000000000 -0400
@@ -215,7 +215,7 @@
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0), watchos(7.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0), watchos(7.0))
 @interface OSLogEntry () <NSSecureCoding>
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Store.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Store.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Store.h	2020-07-01 15:10:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Store.h	2020-07-17 06:24:21.000000000 -0400
@@ -25,10 +25,10 @@
  * retrieved for the current calling process, i.e., matching pid.
  */
 typedef NS_ENUM(NSInteger, OSLogStoreScope) {
-    OSLogStoreSystem API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios, tvos, watchos) = 0,
+    OSLogStoreSystem API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios, tvos, watchos) = 0,
     OSLogStoreCurrentProcessIdentifier = 1,
 }
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0), watchos(7.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0), watchos(7.0))
 NS_SWIFT_NAME(OSLogStore.Scope);
 
 NS_ASSUME_NONNULL_BEGIN
@@ -89,7 +89,7 @@
  */
 + (nullable instancetype)storeWithScope:(OSLogStoreScope)scope
                                   error:(NSError **)error
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0), watchos(7.0));
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0), watchos(7.0));
 
 /*!
  * @method storeWithURL

```