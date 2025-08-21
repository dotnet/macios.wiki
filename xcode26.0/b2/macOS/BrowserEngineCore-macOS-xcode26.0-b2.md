#BrowserEngineCore.framework
https://github.com/dotnet/macios/pull/23659

``` diff
diff -ruN /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h
--- /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h	2025-05-25 08:05:56
+++ /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h	2025-06-10 15:28:50
@@ -20,6 +20,7 @@
 
 #define BROWSERENGINE_ACCESSIBILITY_AVAILABILITY API_AVAILABLE(ios(18.0), visionos(2.0)) API_UNAVAILABLE(watchos)
 #define BROWSERENGINE_ACCESSIBILITY_MARKER_AVAILABILITY API_AVAILABLE(ios(18.2), visionos(2.2))
+#define BROWSERENGINE_ACCESSIBILITY_REMOTE_AVAILABILITY API_AVAILABLE(ios(26.0), visionos(26.0))
 
 #ifndef BROWSERENGINE_FINAL
     #if defined(__has_attribute) && __has_attribute(objc_subclassing_restricted)

```