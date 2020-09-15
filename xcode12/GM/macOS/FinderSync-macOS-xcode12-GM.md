#FinderSync.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2020-08-13 13:17:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2020-08-10 13:40:10.000000000 -0400
@@ -8,7 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <AppKit/NSMenu.h>
 
-API_UNAVAILABLE_BEGIN(ios)
+#if defined(__OBJC2__) && __OBJC2__
 
 NS_ASSUME_NONNULL_BEGIN
 @interface FIFinderSyncController : NSExtensionContext
@@ -98,4 +98,4 @@
 @end
 NS_ASSUME_NONNULL_END
 
-API_UNAVAILABLE_END
+#endif // OBJC2

```