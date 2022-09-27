#IntentsUI.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h	2022-09-07 13:38:11.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h	2022-09-22 09:17:03.000000000 -0500
@@ -6,6 +6,8 @@
 //  Copyright © 2022 Apple Inc. All rights reserved.
 //
 
+#if __has_include(<AppKit/AppKit.h>)
+
 #import <Intents/INImage.h>
 #import <AppKit/AppKit.h>
 
@@ -18,3 +20,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif // __has_include(<AppKit/AppKit.h>)

```