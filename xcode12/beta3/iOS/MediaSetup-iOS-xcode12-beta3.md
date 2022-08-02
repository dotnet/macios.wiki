#MediaSetup.framework
https://github.com/xamarin/xamarin-macios/pull/9087

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h	2020-07-01 15:14:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MediaSetup.framework/Headers/MSServiceAccount.h	2020-07-17 21:43:09.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(14.0), tvos(14.0)) API_UNAVAILABLE(macosx, watchos)
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, macosx, watchos)
 @interface MSServiceAccount : NSObject
 
 - (instancetype)initWithServiceName:(NSString *)serviceName accountName:(NSString *)accountName NS_DESIGNATED_INITIALIZER;

```