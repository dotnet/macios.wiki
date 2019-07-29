#WebKit.framework

``` diff
diff -ruN /tmp/16603-10181/WebKit.framework/Headers/WebDownload.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h
--- /tmp/16603-10181/WebKit.framework/Headers/WebDownload.h	2019-07-29 14:47:02.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h	2019-07-25 17:55:32.000000000 -0400
@@ -32,7 +32,7 @@
 #ifndef WebDownload_h
 #define WebDownload_h
 
-#if (defined TARGET_OS_UIKITFORMAC && TARGET_OS_UIKITFORMAC) || (defined(TARGET_OS_WATCH) && TARGET_OS_WATCH)
+#if (defined TARGET_OS_MACCATALYST && TARGET_OS_MACCATALYST) || (defined(TARGET_OS_WATCH) && TARGET_OS_WATCH)
 #import <CFNetwork/CFNSURLConnection.h>
 #else
 #import <Foundation/NSURLDownload.h>
diff -ruN /tmp/16603-10181/WebKit.framework/Headers/WebKit.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKit.h
--- /tmp/16603-10181/WebKit.framework/Headers/WebKit.h	2019-07-29 14:47:04.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKit.h	2019-07-25 17:55:32.000000000 -0400
@@ -58,4 +58,7 @@
 #import <WebKit/WKWebsiteDataRecord.h>
 #import <WebKit/WKWebsiteDataStore.h>
 #import <WebKit/WKWindowFeatures.h>
+
+#if !defined(TARGET_OS_MACCATALYST) || !TARGET_OS_MACCATALYST
 #import <WebKit/WebKitLegacy.h>
+#endif

```