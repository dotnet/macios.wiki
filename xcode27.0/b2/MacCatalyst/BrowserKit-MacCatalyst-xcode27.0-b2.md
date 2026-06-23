#BrowserKit.framework

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/BrowserKit.framework/Headers/BEBrowserContentFilter.h /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/BrowserKit.framework/Headers/BEBrowserContentFilter.h
--- /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/BrowserKit.framework/Headers/BEBrowserContentFilter.h	2026-05-30 23:51:03
+++ /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/BrowserKit.framework/Headers/BEBrowserContentFilter.h	2026-06-18 03:51:44
@@ -4,8 +4,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(27.0))
-API_UNAVAILABLE(tvos, watchos, macCatalyst, macos, visionos)
+API_AVAILABLE(ios(27.0), macos(27.0))
+API_UNAVAILABLE(tvos, watchos, macCatalyst, visionos)
 @interface BEBrowserContentFilter : NSObject
 /**
  @abstract Evaluates whether a URL should be blocked.

```