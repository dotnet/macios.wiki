#CoreMotion.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMErrorDomain.h /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMErrorDomain.h
--- /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMErrorDomain.h	2021-06-02 07:34:57.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMErrorDomain.h	2021-06-17 04:14:39.000000000 -0400
@@ -16,6 +16,6 @@
  *  Discussion:
  *    Error returned as the domain to NSError from CoreMotion.
  */
-CM_EXTERN NSString *const CMErrorDomain API_AVAILABLE(ios(4.0));
+CM_EXTERN NSString *const CMErrorDomain API_AVAILABLE(macos(12.0), ios(4.0));
 
 NS_ASSUME_NONNULL_END

```
