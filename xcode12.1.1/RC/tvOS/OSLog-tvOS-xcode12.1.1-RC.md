#OSLog.framework

``` diff
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Store.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Store.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Store.h	2020-09-29 16:19:44.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OSLog.framework/Headers/Store.h	2020-10-13 05:31:31.000000000 -0400
@@ -9,7 +9,6 @@
 #error "Please use <OSLog/OSLog.h> instead of directly using this file."
 #endif
 
-typedef NS_OPTIONS(NSUInteger, OSLogEnumeratorOptions);
 @class OSLogEnumerator;
 @class OSLogPosition;
 

```