# ClassKit.framework
## Sebastien

``` diff
diff -ruN /tmp/68177-12107/ClassKit.framework/Headers/CLSDefines.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDefines.h
--- /tmp/68177-12107/ClassKit.framework/Headers/CLSDefines.h	2019-06-05 16:45:00.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDefines.h	2019-06-01 13:43:38.000000000 -0700
@@ -37,6 +37,7 @@
  @constant  CLSErrorCodeLimits                       Limits exceeded.
  @constant  CLSErrorCodeInvalidCreate                Attempted to save new object that already exists in the data store.
  @constant  CLSErrorCodeInvalidUpdate                Failed to save updated object in the data store.
+ @constant  CLSErrorCodePartialFailure               Returned if an operation resulted in a mix of successes and failures.
  */
 typedef NS_ERROR_ENUM(CLSErrorCodeDomain, CLSErrorCode) {
     CLSErrorCodeNone = 0,
diff -ruN /tmp/68177-12107/ClassKit.framework/Headers/CLSObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSObject.h
--- /tmp/68177-12107/ClassKit.framework/Headers/CLSObject.h	2019-06-05 16:45:00.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSObject.h	2019-06-01 13:43:38.000000000 -0700
@@ -31,4 +31,5 @@
 
 @end
 
+
 NS_ASSUME_NONNULL_END

```