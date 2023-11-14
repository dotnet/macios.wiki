#AppKit.framework

``` diff
diff -ruN /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h /Applications/Xcode_15.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h
--- /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2023-10-16 16:05:56
+++ /Applications/Xcode_15.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2023-11-06 04:57:49
@@ -103,6 +103,13 @@
 static const NSAppKitVersion NSAppKitVersionNumber12_5 = 2113.6;
 static const NSAppKitVersion NSAppKitVersionNumber13_0 = 2299;
 static const NSAppKitVersion NSAppKitVersionNumber13_1 = 2299.3;
+static const NSAppKitVersion NSAppKitVersionNumber13_2 NS_SWIFT_NAME(macOS13_2)= 2299.3;
+static const NSAppKitVersion NSAppKitVersionNumber13_3 NS_SWIFT_NAME(macOS13_3)= 2299.4;
+static const NSAppKitVersion NSAppKitVersionNumber13_4 NS_SWIFT_NAME(macOS13_4)= 2299.5;
+static const NSAppKitVersion NSAppKitVersionNumber13_5 NS_SWIFT_NAME(macOS13_5)= 2299.6;
+static const NSAppKitVersion NSAppKitVersionNumber13_6 NS_SWIFT_NAME(macOS13_6)= 2299.7;
+static const NSAppKitVersion NSAppKitVersionNumber14_0 NS_SWIFT_NAME(macOS14_0) = 2487;
+static const NSAppKitVersion NSAppKitVersionNumber14_1 NS_SWIFT_NAME(macOS14_1) = 2487.2;
 
 /* Modes passed to NSRunLoop */
 APPKIT_EXTERN NSRunLoopMode NSModalPanelRunLoopMode;

```