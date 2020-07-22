#Quartz.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/PDFKit.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/PDFKit.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/PDFKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/PDFKit.h	2020-07-17 02:24:45.000000000 -0400
@@ -0,0 +1,6 @@
+/* PDFKit.h
+
+   Copyright (c) 2004-2015 Apple Computer, Inc.
+   All rights reserved. */
+
+#import <PDFKit/PDFKit.h>
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/Quartz.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/Quartz.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/Quartz.h	2020-06-11 00:23:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/Quartz.h	2020-07-17 02:24:45.000000000 -0400
@@ -6,6 +6,6 @@
 #import <QuartzCore/QuartzCore.h>
 #import <QuartzComposer/QuartzComposer.h>
 #import <QuartzFilters/QuartzFilters.h>
-#import <PDFKit/PDFKit.h>
+#import <Quartz/PDFKit.h>
 #import <ImageKit/ImageKit.h>
 #import <QuickLookUI/QuickLookUI.h>

```