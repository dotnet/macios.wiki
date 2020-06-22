#FinderSync.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2020-02-29 03:54:16.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2020-06-14 23:50:37.000000000 -0400
@@ -8,6 +8,8 @@
 #import <Foundation/Foundation.h>
 #import <AppKit/NSMenu.h>
 
+API_UNAVAILABLE_BEGIN(ios)
+
 #if defined(__OBJC2__) && __OBJC2__
 
 NS_ASSUME_NONNULL_BEGIN
@@ -99,3 +101,5 @@
 NS_ASSUME_NONNULL_END
 
 #endif // OBJC2
+
+API_UNAVAILABLE_END

```