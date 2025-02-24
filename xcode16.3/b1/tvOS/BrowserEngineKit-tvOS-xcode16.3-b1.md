#BrowserEngineKit.framework

``` diff
diff -ruN /Applications/Xcode_16.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineKit.framework/Headers/BEDownloads.h /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineKit.framework/Headers/BEDownloads.h
--- /Applications/Xcode_16.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineKit.framework/Headers/BEDownloads.h	2024-11-10 11:18:36
+++ /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineKit.framework/Headers/BEDownloads.h	2025-02-07 19:26:02
@@ -17,6 +17,7 @@
 API_AVAILABLE(ios(18.2))
 API_UNAVAILABLE(macos)
 API_UNAVAILABLE(watchos, tvos, visionos)
+BROWSERENGINE_EXPORT
 @interface BEDownloadMonitorLocation : NSObject
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
@@ -24,10 +25,12 @@
 @property (readonly) NSData* bookmarkData;
 @end
 
+NS_REFINED_FOR_SWIFT
 NS_SWIFT_SENDABLE
 API_AVAILABLE(ios(18.2))
 API_UNAVAILABLE(macos)
 API_UNAVAILABLE(watchos, tvos, visionos)
+BROWSERENGINE_EXPORT
 @interface BEDownloadMonitor : NSObject
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;

```