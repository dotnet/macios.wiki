#AppKitScripting.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/AppKitScripting.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/AppKitScripting.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/AppKitScripting.h	2018-06-09 04:07:58.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/AppKitScripting.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,12 +0,0 @@
-/*
-        AppKitScripting.h
-        AppKitScripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the AppKitScripting framework has been moved to the AppKit framework.
-#import <AppKit/AppKit.h>
-
-// There are some compatibility headers in the vestigial Scripting framework though.
-#import <Scripting/Scripting.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSApplication_Scripting.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSApplication_Scripting.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSApplication_Scripting.h	2018-06-09 04:07:58.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSApplication_Scripting.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSApplication_Scripting.h
-        AppKitScripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the AppKitScripting framework has been moved to the AppKit framework.
-#import <AppKit/NSApplicationScripting.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSDocument_Scripting.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSDocument_Scripting.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSDocument_Scripting.h	2018-06-09 04:07:58.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSDocument_Scripting.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSDocument_Scripting.h
-        AppKitScripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the AppKitScripting framework has been moved to the AppKit framework.
-#import <AppKit/NSDocumentScripting.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSTextStorage_TextSuite.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSTextStorage_TextSuite.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSTextStorage_TextSuite.h	2018-06-09 04:07:58.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSTextStorage_TextSuite.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSTextStorage_TextSuite.h
-        AppKitScripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the AppKitScripting framework has been moved to the AppKit framework.
-#import <AppKit/NSTextStorageScripting.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSWindow_Scripting.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSWindow_Scripting.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSWindow_Scripting.h	2018-06-09 04:07:58.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKitScripting.framework/Headers/NSWindow_Scripting.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSWindow_Scripting.h
-        AppKitScripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the AppKitScripting framework has been moved to the AppKit framework.
-#import <AppKit/NSWindowScripting.h>

```