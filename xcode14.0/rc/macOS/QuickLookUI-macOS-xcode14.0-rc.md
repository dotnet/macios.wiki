#QuickLookUI.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QuickLookUI.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QuickLookUI.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QuickLookUI.h	2022-08-01 09:15:10.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QuickLookUI.h	2022-02-12 06:47:37.000000000 -0600
@@ -10,7 +10,7 @@
 #if !defined(__QUICKLOOKUI_QUICKLOOKUI__)
 #define __QUICKLOOKUI_QUICKLOOKUI__
 
-#import <QuickLook/QuickLook.h>
+#include <QuickLook/QuickLook.h>
 
 #import <QuickLookUI/QLPreviewItem.h>
 #import <QuickLookUI/QLPreviewPanel.h>

```