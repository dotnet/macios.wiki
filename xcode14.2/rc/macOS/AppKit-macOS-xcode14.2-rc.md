#AppKit.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2022-10-05 22:29:58.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2022-11-12 06:20:53.000000000 -0500
@@ -8728,6 +8728,24 @@
   SwiftName: macOS11_3
 - Name: NSAppKitVersionNumber11_4
   SwiftName: macOS11_4
+- Name: NSAppKitVersionNumber11_5
+  SwiftName: macOS11_5
+- Name: NSAppKitVersionNumber12_0
+  SwiftName: macOS12_0
+- Name: NSAppKitVersionNumber12_1
+  SwiftName: macOS12_1
+- Name: NSAppKitVersionNumber12_2
+  SwiftName: macOS12_2
+- Name: NSAppKitVersionNumber12_3
+  SwiftName: macOS12_3
+- Name: NSAppKitVersionNumber12_4
+  SwiftName: macOS12_4
+- Name: NSAppKitVersionNumber12_5
+  SwiftName: macOS12_5
+- Name: NSAppKitVersionNumber13_0
+  SwiftName: macOS13_0
+- Name: NSAppKitVersionNumber13_1
+  SwiftName: macOS13_1
 - Name: NSAppKitVersionNumberWithColumnResizingBrowser
   Availability: nonswift
 - Name: NSAppKitVersionNumberWithContinuousScrollingBrowser
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2022-10-06 13:30:17.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2022-11-12 15:59:09.000000000 -0500
@@ -70,7 +70,7 @@
 static const NSAppKitVersion NSAppKitVersionNumber10_11_2 = 1404.34;
 static const NSAppKitVersion NSAppKitVersionNumber10_11_3 = 1404.34;
 static const NSAppKitVersion NSAppKitVersionNumber10_12 = 1504;
-static const NSAppKitVersion NSAppKitVersionNumber10_12_1 = 1504.60;
+static const NSAppKitVersion NSAppKitVersionNumber10_12_1 = 1504.6;
 static const NSAppKitVersion NSAppKitVersionNumber10_12_2 = 1504.76;
 static const NSAppKitVersion NSAppKitVersionNumber10_13 = 1561;
 static const NSAppKitVersion NSAppKitVersionNumber10_13_1 = 1561.1;
@@ -94,6 +94,15 @@
 static const NSAppKitVersion NSAppKitVersionNumber11_2 = 2022.3;
 static const NSAppKitVersion NSAppKitVersionNumber11_3 = 2022.4;
 static const NSAppKitVersion NSAppKitVersionNumber11_4 = 2022.5;
+static const NSAppKitVersion NSAppKitVersionNumber11_5 = 2022.6;
+static const NSAppKitVersion NSAppKitVersionNumber12_0 = 2113;
+static const NSAppKitVersion NSAppKitVersionNumber12_1 = 2113.2;
+static const NSAppKitVersion NSAppKitVersionNumber12_2 = 2113.3;
+static const NSAppKitVersion NSAppKitVersionNumber12_3 = 2113.4;
+static const NSAppKitVersion NSAppKitVersionNumber12_4 = 2113.5;
+static const NSAppKitVersion NSAppKitVersionNumber12_5 = 2113.6;
+static const NSAppKitVersion NSAppKitVersionNumber13_0 = 2299;
+static const NSAppKitVersion NSAppKitVersionNumber13_1 = 2299.3;
 
 /* Modes passed to NSRunLoop */
 APPKIT_EXTERN NSRunLoopMode NSModalPanelRunLoopMode;

```