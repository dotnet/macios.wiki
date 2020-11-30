#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/10181

``` diff
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h	2020-09-29 16:18:21.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h	2020-11-10 17:13:20.000000000 -0500
@@ -32,6 +32,9 @@
     UIPressTypeSelect,
     UIPressTypeMenu,
     UIPressTypePlayPause,
+
+    UIPressTypePageUp API_AVAILABLE(tvos(14.3)) API_UNAVAILABLE(ios, watchos),
+    UIPressTypePageDown API_AVAILABLE(tvos(14.3)) API_UNAVAILABLE(ios, watchos),
 };
 
 UIKIT_EXTERN API_AVAILABLE(ios(9.0)) @interface UIPress : NSObject

```