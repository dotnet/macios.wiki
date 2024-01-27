#BrowserEngineCore.framework

``` diff
diff -ruN /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h
--- /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h	1969-12-31 19:00:00
+++ /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h	2024-01-11 22:21:54
@@ -0,0 +1,20 @@
+//
+//  BEMacros.h
+//
+
+#ifndef BrowserEngineCoreMacros_h
+#define BrowserEngineCoreMacros_h
+
+#include <os/availability.h>
+
+#if defined(__cplusplus)
+#define BROWSERENGINE_EXTERN __attribute__((visibility("default"))) extern "C"
+#else
+#define BROWSERENGINE_EXTERN __attribute__((visibility("default"))) extern
+#endif
+
+#define BROWSERENGINE_EXPORT BROWSERENGINE_EXTERN
+#define BROWSERENGINE_IMPORT BROWSERENGINE_EXTERN
+
+
+#endif /* BrowserEngineCoreMacros_h */
diff -ruN /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h
--- /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h	1969-12-31 19:00:00
+++ /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h	2024-01-11 22:21:54
@@ -0,0 +1,7 @@
+//
+//  BrowserEngineCore.h
+//
+
+#import <Foundation/Foundation.h>
+
+#import <BrowserEngineCore/BEMacros.h>

```