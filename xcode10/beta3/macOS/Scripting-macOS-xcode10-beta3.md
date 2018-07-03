#Scripting.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSAppleEventDescriptor.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSAppleEventDescriptor.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSAppleEventDescriptor.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSAppleEventDescriptor.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSAppleEventDescriptor.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSAppleEventDescriptor.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSAppleEventManager.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSAppleEventManager.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSAppleEventManager.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSAppleEventManager.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSAppleEventManager.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSAppleEventManager.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCloneCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCloneCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCloneCommand.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCloneCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSCloneCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCloseCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCloseCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCloseCommand.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCloseCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSCloseCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCoercionHandler.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCoercionHandler.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCoercionHandler.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCoercionHandler.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,15 +0,0 @@
-/*
-        NSCoercionHandler.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptCoercionHandler.h>
-
-
-// A few classes were renamed in the process.
-@interface NSCoercionHandler : NSScriptCoercionHandler {}
-
-@end
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCountCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCountCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCountCommand.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCountCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSCountCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCreateCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCreateCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCreateCommand.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSCreateCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSCreateCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSDeleteCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSDeleteCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSDeleteCommand.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSDeleteCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSDeleteCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSExistsCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSExistsCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSExistsCommand.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSExistsCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSExistsCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSGetCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSGetCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSGetCommand.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSGetCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSGetCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSIndexSpecifier.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSIndexSpecifier.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSIndexSpecifier.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSIndexSpecifier.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSIndexSpecifier.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptObjectSpecifiers.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSKeyValueAdditions.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSKeyValueAdditions.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSKeyValueAdditions.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSKeyValueAdditions.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSKeyValueAdditions.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptKeyValueCoding.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSLogicalTest.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSLogicalTest.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSLogicalTest.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSLogicalTest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSLogicalTest.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptWhoseTests.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSMiddleSpecifier.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSMiddleSpecifier.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSMiddleSpecifier.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSMiddleSpecifier.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSMiddleSpecifier.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptObjectSpecifiers.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSMoveCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSMoveCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSMoveCommand.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSMoveCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSMoveCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSObjectSpecifier.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSObjectSpecifier.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSObjectSpecifier.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSObjectSpecifier.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,15 +0,0 @@
-/*
-        NSObjectSpecifier.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptObjectSpecifiers.h>
-
-
-// A few classes were renamed in the process.
-@interface NSObjectSpecifier : NSScriptObjectSpecifier {}
-
-@end
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSObject_Scripting.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSObject_Scripting.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSObject_Scripting.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSObject_Scripting.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSObject_Scripting.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework, and this header's contents were moved into another header during the process.
-#import <Foundation/NSScriptClassDescription.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSPositionalSpecifier.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSPositionalSpecifier.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSPositionalSpecifier.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSPositionalSpecifier.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSPositionalSpecifier.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptObjectSpecifiers.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSPropertySpecifier.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSPropertySpecifier.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSPropertySpecifier.h	2018-06-09 02:40:12.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSPropertySpecifier.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSPropertySpecifier.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptObjectSpecifiers.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSQuitCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSQuitCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSQuitCommand.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSQuitCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSQuitCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRandomSpecifier.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRandomSpecifier.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRandomSpecifier.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRandomSpecifier.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSRandomSpecifier.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptObjectSpecifiers.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRangeSpecifier.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRangeSpecifier.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRangeSpecifier.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRangeSpecifier.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSRangeSpecifier.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptObjectSpecifiers.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRelativeSpecifier.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRelativeSpecifier.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRelativeSpecifier.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSRelativeSpecifier.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSRelativeSpecifier.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptObjectSpecifiers.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptClassDescription.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptClassDescription.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptClassDescription.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptClassDescription.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSScriptClassDescription.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptClassDescription.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptCommand.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSScriptCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptCommand.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptCommandDescription.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptCommandDescription.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptCommandDescription.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptCommandDescription.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSScriptCommandDescription.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptCommandDescription.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptExecutionContext.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptExecutionContext.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptExecutionContext.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptExecutionContext.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSScriptExecutionContext.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptExecutionContext.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptSuiteRegistry.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptSuiteRegistry.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptSuiteRegistry.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSScriptSuiteRegistry.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSScriptSuiteRegistry.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptSuiteRegistry.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSSetCommand.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSSetCommand.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSSetCommand.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSSetCommand.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSSetCommand.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptStandardSuiteCommands.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSSpecifierTest.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSSpecifierTest.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSSpecifierTest.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSSpecifierTest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSSpecifierTest.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptWhoseTests.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSWhoseSpecifier.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSWhoseSpecifier.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSWhoseSpecifier.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSWhoseSpecifier.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-/*
-        NSWhoseSpecifier.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptObjectSpecifiers.h>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSWhoseTest.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSWhoseTest.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSWhoseTest.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/NSWhoseTest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,15 +0,0 @@
-/*
-        NSWhoseTest.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/NSScriptWhoseTests.h>
-
-
-// A few classes were renamed in the process.
-@interface NSWhoseTest : NSScriptWhoseTest {}
-
-@end
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/Scripting.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/Scripting.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/Scripting.h	2018-06-09 02:40:13.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Scripting.framework/Headers/Scripting.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,14 +0,0 @@
-/*
-        Scripting.h
-        Scripting Framework
-        Copyright (c) 1997-2000, Apple Computer, Inc.
-        All rights reserved.
-*/
-
-// Everything that was once in the Scripting framework has been moved to the Foundation framework.
-#import <Foundation/Foundation.h>
-
-// A few classes were renamed in the process.
-#import <Scripting/NSCoercionHandler.h>
-#import <Scripting/NSObjectSpecifier.h>
-#import <Scripting/NSWhoseTest.h>

```