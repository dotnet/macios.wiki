#Security.framework
https://github.com/xamarin/xamarin-macios/pull/4600

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2018-07-12 05:49:25.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2018-07-27 10:07:17.000000000 -0400
@@ -1021,7 +1021,7 @@
           keychain operations.
 */
 extern const CFStringRef kSecUseItemList
-    API_AVAILABLE(macos(10.6), ios(2.0));
+    API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 extern const CFStringRef kSecUseKeychain
     API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecUseOperationPrompt

```