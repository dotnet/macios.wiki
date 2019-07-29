#WebKit.framework

``` diff
diff -ruN /tmp/13627-3954/WebKit.framework/Headers/WebKit.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKit.h
--- /tmp/13627-3954/WebKit.framework/Headers/WebKit.h	2019-07-29 14:46:27.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKit.h	2019-07-25 17:47:38.000000000 -0400
@@ -58,4 +58,7 @@
 #import <WebKit/WKWebsiteDataRecord.h>
 #import <WebKit/WKWebsiteDataStore.h>
 #import <WebKit/WKWindowFeatures.h>
+
+#if !defined(TARGET_OS_MACCATALYST) || !TARGET_OS_MACCATALYST
 #import <WebKit/WebKitLegacy.h>
+#endif

```