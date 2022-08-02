#CoreServices.framework
https://github.com/xamarin/xamarin-macios/pull/9389

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreServices.framework/Headers/UTType.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreServices.framework/Headers/UTType.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreServices.framework/Headers/UTType.h	2020-07-01 15:13:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreServices.framework/Headers/UTType.h	2020-07-16 19:34:22.000000000 -0400
@@ -581,7 +581,7 @@
  *    a URL, or NULL if the bundle cannot be located.
  */
 extern __nullable CFURLRef
-UTTypeCopyDeclaringBundleURL(CFStringRef inUTI)                      API_DEPRECATED("", ios(3.0, 14.0), macos(10.3, 10.16), tvos(9.0, 14.0), watchos(1.0, 7.0));
+UTTypeCopyDeclaringBundleURL(CFStringRef inUTI)                      API_DEPRECATED("", ios(3.0, 14.0), macos(10.3, 11.0), tvos(9.0, 14.0), watchos(1.0, 7.0));
 
 
 

```