#SpriteKit.framework

``` diff
diff -ruN /Applications/Xcode_16.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h
--- /Applications/Xcode_16.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h	2024-11-10 09:06:22
+++ /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h	2025-02-07 23:01:33
@@ -1 +1 @@
-#define SK_VERSION 51000003
+#define SK_VERSION 51004002
diff -ruN /Applications/Xcode_16.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SpriteKitBase.h /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SpriteKitBase.h
--- /Applications/Xcode_16.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SpriteKitBase.h	2024-11-10 09:06:24
+++ /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SpriteKitBase.h	2025-02-07 23:01:35
@@ -20,11 +20,12 @@
 #endif
 
 
-#if TARGET_OS_IPHONE && !__has_include(<UIKit/UIView.h>)
-#define SKVIEW_AVAILABLE 0
-#else
+#if TARGET_OS_OSX || (__has_include(<UIKit/UIView.h>) && !TARGET_OS_WATCH)
 #define SKVIEW_AVAILABLE 1
+#else
+#define SKVIEW_AVAILABLE 0
 #endif
+
 
 #ifdef __cplusplus
 #define SK_EXPORT extern "C" __attribute__((visibility ("default")))

```