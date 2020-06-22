#ScreenSaver.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverDefaults.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverDefaults.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverDefaults.h	2020-02-29 04:45:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverDefaults.h	2020-06-09 07:43:57.000000000 -0400
@@ -1,12 +1,13 @@
 /*
 	ScreenSaverDefaults.h
 	ScreenSaver
-	Copyright (c) 2000-2016, Apple Inc.
+	Copyright (c) 2000-2020, Apple Inc.
 	All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
 
+API_UNAVAILABLE_BEGIN(ios, tvos, watchos)
 NS_ASSUME_NONNULL_BEGIN
 
 @interface ScreenSaverDefaults : NSUserDefaults
@@ -24,3 +25,4 @@
 @end
 
 NS_ASSUME_NONNULL_END
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverView.h	2020-02-29 04:45:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverView.h	2020-06-09 07:43:57.000000000 -0400
@@ -1,12 +1,14 @@
 /*
 	ScreenSaverView.h
 	ScreenSaver
-	Copyright (c) 2000-2016, Apple Inc.
+	Copyright (c) 2000-2020, Apple Inc.
 	All rights reserved.
 */
 
 #import <AppKit/AppKit.h>
 
+API_UNAVAILABLE_BEGIN(ios, tvos, watchos)
+
 #include <stdlib.h>
 #include <limits.h>
 
@@ -72,3 +74,5 @@
 #endif
     return innerRect;
 }
+
+API_UNAVAILABLE_END

```