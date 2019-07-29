#Foundation.framework

``` diff
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/Foundation.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h
--- /tmp/16603-10181/Foundation.framework/Headers/Foundation.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h	2019-07-25 17:46:02.000000000 -0400
@@ -1,5 +1,5 @@
 /*	Foundation.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/FoundationErrors.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/FoundationErrors.h
--- /tmp/16603-10181/Foundation.framework/Headers/FoundationErrors.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/FoundationErrors.h	2019-07-25 17:55:13.000000000 -0400
@@ -1,5 +1,5 @@
 /*	FoundationErrors.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSAffineTransform.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAffineTransform.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSAffineTransform.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAffineTransform.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSAffineTransform.h
-        Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+        Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSAppleEventDescriptor.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSAppleEventDescriptor.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h	2019-07-25 17:55:31.000000000 -0400
@@ -1,11 +1,11 @@
 /*
 	NSAppleEventDescriptor.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSDate.h>
-#if !TARGET_OS_UIKITFORMAC
+#if !TARGET_OS_MACCATALYST
 #import <ApplicationServices/ApplicationServices.h>
 #endif
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSAppleEventManager.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventManager.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSAppleEventManager.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventManager.h	2019-07-25 17:55:31.000000000 -0400
@@ -1,10 +1,10 @@
 /*
 	NSAppleEventManager.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
-#if !TARGET_OS_UIKITFORMAC
+#if !TARGET_OS_MACCATALYST
 #import <ApplicationServices/ApplicationServices.h>
 #endif
 #import <Foundation/NSNotification.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSAppleScript.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleScript.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSAppleScript.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleScript.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSAppleScript.h
-	Copyright (c) 2002-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2002-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSArchiver.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSArchiver.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSArchiver.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSArchiver.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSArchiver.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSCoder.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSAttributedString.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAttributedString.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSAttributedString.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAttributedString.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSAttributedString.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSAutoreleasePool.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAutoreleasePool.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSAutoreleasePool.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAutoreleasePool.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSAutoreleasePool.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSBackgroundActivityScheduler.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBackgroundActivityScheduler.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSBackgroundActivityScheduler.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBackgroundActivityScheduler.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSBackgroundActivityScheduler.h
-	Copyright (c) 2013-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2013-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSBundle.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBundle.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSBundle.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBundle.h	2019-07-25 17:52:23.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSBundle.h
-	Copyright (c) 1994-2018, Apple Inc.  All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc.  All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSByteCountFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSByteCountFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSByteCountFormatter.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSByteCountFormatter.h	2019-07-25 17:44:24.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSByteCountFormatter.h
-	Copyright (c) 2012-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2012-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSFormatter.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSByteOrder.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSByteOrder.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSByteOrder.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSByteOrder.h	2019-07-25 17:52:23.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSByteOrder.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObjCRuntime.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSCache.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCache.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSCache.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCache.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*      NSCache.h
-        Copyright (c) 2008-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2008-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSCalendar.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCalendar.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSCalendar.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCalendar.h	2019-07-25 17:44:23.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSCalendar.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSCalendarDate.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCalendarDate.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSCalendarDate.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCalendarDate.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSCalendarDate.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSDate.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSCharacterSet.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCharacterSet.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSCharacterSet.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCharacterSet.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSCharacterSet.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <CoreFoundation/CFCharacterSet.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSClassDescription.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSClassDescription.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSClassDescription.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSClassDescription.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSClassDescription.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSCoder.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCoder.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSCoder.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCoder.h	2019-07-25 17:44:25.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSCoder.h
-	Copyright (c) 1993-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1993-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSComparisonPredicate.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSComparisonPredicate.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSComparisonPredicate.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSComparisonPredicate.h	2019-07-25 17:38:13.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSComparisonPredicate.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSPredicate.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSCompoundPredicate.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCompoundPredicate.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSCompoundPredicate.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCompoundPredicate.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSCompoundPredicate.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSPredicate.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSConnection.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSConnection.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSConnection.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSConnection.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSConnection.h
-	Copyright (c) 1989-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1989-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSData.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSData.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSData.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSData.h	2019-07-25 17:52:22.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSData.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDate.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDate.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDate.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDate.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDate.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDateComponentsFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDateComponentsFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDateComponentsFormatter.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDateComponentsFormatter.h	2019-07-25 17:38:15.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDateComponentsFormatter.h
-	Copyright (c) 2014-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2014-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSFormatter.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDateFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDateFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDateFormatter.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDateFormatter.h	2019-07-25 17:44:24.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDateFormatter.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSFormatter.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDateInterval.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDateInterval.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDateInterval.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDateInterval.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDateInterval.h
-	Copyright (c) 2015-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2015-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDateIntervalFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDateIntervalFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDateIntervalFormatter.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDateIntervalFormatter.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDateIntervalFormatter.h
-        Copyright (c) 2013-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2013-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSFormatter.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDebug.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDebug.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDebug.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDebug.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDebug.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 /**************************************************************************
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDecimal.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDecimal.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDecimal.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDecimal.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDecimal.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #include <limits.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDecimalNumber.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDecimalNumber.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDecimalNumber.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDecimalNumber.h	2019-07-25 17:46:04.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDecimalNumber.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSValue.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDictionary.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDictionary.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDictionary.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDictionary.h	2019-07-25 17:55:14.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDictionary.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDistantObject.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistantObject.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDistantObject.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistantObject.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDistantObject.h
-	Copyright (c) 1989-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1989-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSProxy.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDistributedLock.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistributedLock.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDistributedLock.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistributedLock.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDistributedLock.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSDistributedNotificationCenter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistributedNotificationCenter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSDistributedNotificationCenter.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistributedNotificationCenter.h	2019-07-20 07:08:08.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSDistributedNotificationCenter.h
-	Copyright (c) 1996-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1996-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSNotification.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSEnergyFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSEnergyFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSEnergyFormatter.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSEnergyFormatter.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*      NSEnergyFormatter.h
-        Copyright (c) 2014-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2014-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/Foundation.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSEnumerator.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSEnumerator.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSEnumerator.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSEnumerator.h	2019-07-20 07:08:12.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSEnumerator.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSError.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSError.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSError.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSError.h	2019-07-25 17:39:26.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSError.h
-	Copyright (c) 2003-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2003-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSException.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSException.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSException.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSException.h	2019-07-25 17:55:13.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSException.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSExpression.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExpression.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSExpression.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExpression.h	2019-07-25 17:39:26.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSExpression.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSExtensionContext.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionContext.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSExtensionContext.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionContext.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSExtensionContext.h
-        Copyright (c) 2013-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2013-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSExtensionItem.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionItem.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSExtensionItem.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionItem.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSExtensionItem.h
-        Copyright (c) 2013-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2013-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSExtensionRequestHandling.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionRequestHandling.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSExtensionRequestHandling.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionRequestHandling.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSExtensionRequestHandling.h
- Copyright (c) 2013-2018, Apple Inc. All rights reserved.
+ Copyright (c) 2013-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/Foundation.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSFileCoordinator.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileCoordinator.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSFileCoordinator.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileCoordinator.h	2019-07-25 17:38:12.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSFileCoordinator.h
-	Copyright (c) 2010-2018, Apple Inc.
+	Copyright (c) 2010-2019, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSFileHandle.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileHandle.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSFileHandle.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileHandle.h	2019-07-25 17:52:25.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSFileHandle.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSFileManager.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileManager.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSFileManager.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileManager.h	2019-07-25 17:40:15.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSFileManager.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
@@ -224,7 +224,7 @@
 - (BOOL)createSymbolicLinkAtPath:(NSString *)path pathContent:(NSString *)otherpath API_DEPRECATED("Use -createSymbolicLinkAtPath:error: instead", macos(10.0,10.5), ios(2.0,2.0), watchos(2.0,2.0), tvos(9.0,9.0));
 - (BOOL)createDirectoryAtPath:(NSString *)path attributes:(NSDictionary *)attributes API_DEPRECATED("Use -createDirectoryAtPath:withIntermediateDirectories:attributes:error: instead", macos(10.0,10.5), ios(2.0,2.0), watchos(2.0,2.0), tvos(9.0,9.0));
 
-#if TARGET_OS_OSX || TARGET_OS_UIKITFORMAC
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
 - (BOOL)linkPath:(NSString *)src toPath:(NSString *)dest handler:(nullable id)handler API_DEPRECATED("Not supported", macos(10.0,10.5), ios(2.0,2.0), watchos(2.0,2.0), tvos(9.0,9.0));
 - (BOOL)copyPath:(NSString *)src toPath:(NSString *)dest handler:(nullable id)handler API_DEPRECATED("Not supported", macos(10.0,10.5), ios(2.0,2.0), watchos(2.0,2.0), tvos(9.0,9.0));
 - (BOOL)movePath:(NSString *)src toPath:(NSString *)dest handler:(nullable id)handler API_DEPRECATED("Not supported", macos(10.0,10.5), ios(2.0,2.0), watchos(2.0,2.0), tvos(9.0,9.0));
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSFilePresenter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFilePresenter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSFilePresenter.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFilePresenter.h	2019-07-25 17:52:22.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSFilePresenter.h
-	Copyright (c) 2010-2018, Apple Inc.
+	Copyright (c) 2010-2019, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSFileVersion.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileVersion.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSFileVersion.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileVersion.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSFileVersion.h
-	Copyright (c) 2010-2018, Apple Inc.
+	Copyright (c) 2010-2019, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSFileWrapper.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSFileWrapper.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h	2019-07-25 17:52:21.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSFileWrapper.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSFormatter.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFormatter.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSFormatter.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSGarbageCollector.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSGarbageCollector.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSGarbageCollector.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSGarbageCollector.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSGarbageCollector.h
-	Copyright (c) 2006-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2006-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSGeometry.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSGeometry.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSGeometry.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <AvailabilityMacros.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSHFSFileTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHFSFileTypes.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSHFSFileTypes.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHFSFileTypes.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSHFSFileTypes.h
-	Copyright (c) 2000-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2000-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObjCRuntime.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSHTTPCookie.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHTTPCookie.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSHTTPCookie.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHTTPCookie.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSHTTPCookie.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSHTTPCookieStorage.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHTTPCookieStorage.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSHTTPCookieStorage.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHTTPCookieStorage.h	2019-07-25 17:44:23.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSHTTPCookieStorage.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSHashTable.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHashTable.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSHashTable.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHashTable.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSHashTable.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSPointerFunctions.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSHost.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHost.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSHost.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHost.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSHost.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSISO8601DateFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSISO8601DateFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSISO8601DateFormatter.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSISO8601DateFormatter.h	2019-07-25 17:46:05.000000000 -0400
@@ -1,6 +1,6 @@
 /*
     NSISO8601DateFormatter.h
-    Copyright (c) 2015-2018, Apple Inc. All rights reserved.
+    Copyright (c) 2015-2019, Apple Inc. All rights reserved.
  */
 
 #include <CoreFoundation/CFDateFormatter.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSIndexPath.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSIndexPath.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSIndexPath.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSIndexPath.h	2019-07-20 07:08:08.000000000 -0400
@@ -1,5 +1,5 @@
 /*  NSIndexPath.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSIndexSet.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSIndexSet.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSIndexSet.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSIndexSet.h	2019-07-25 17:39:28.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSIndexSet.h
-	Copyright (c) 2002-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2002-2019, Apple Inc. All rights reserved.
 */
 
 /* Class for managing set of indexes. The set of valid indexes are 0 .. NSNotFound - 1; trying to use indexes outside this range is an error.  NSIndexSet uses NSNotFound as a return value in cases where the queried index doesn't exist in the set; for instance, when you ask firstIndex and there are no indexes; or when you ask for indexGreaterThanIndex: on the last index, and so on.
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSInvocation.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInvocation.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSInvocation.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInvocation.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSInvocation.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSItemProvider.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSItemProvider.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSItemProvider.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSItemProvider.h	2019-07-20 07:08:12.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSItemProvider.h
-        Copyright (c) 2013-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2013-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSArray.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSItemProviderReadingWriting.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSItemProviderReadingWriting.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSItemProviderReadingWriting.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSItemProviderReadingWriting.h	2019-07-20 07:08:06.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSItemProviderReadingWriting.h
 //  Foundation
 //
-//  Copyright (c) 2017-2018, Apple Inc. All rights reserved.
+//  Copyright (c) 2017-2019, Apple Inc. All rights reserved.
 //
 
 #import <Foundation/NSItemProvider.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSJSONSerialization.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSJSONSerialization.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSJSONSerialization.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSJSONSerialization.h	2019-07-25 17:52:21.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSJSONSerialization.h
-    Copyright (c) 2009-2018, Apple Inc. All rights reserved.
+    Copyright (c) 2009-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSKeyValueCoding.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueCoding.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSKeyValueCoding.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueCoding.h	2019-07-25 17:55:15.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSKeyValueCoding.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSArray.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSKeyValueObserving.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueObserving.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSKeyValueObserving.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueObserving.h	2019-07-25 17:44:25.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSKeyValueObserving.h
-	Copyright (c) 2003-2018, Apple Inc.
+	Copyright (c) 2003-2019, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSLengthFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLengthFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSLengthFormatter.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLengthFormatter.h	2019-07-20 07:08:08.000000000 -0400
@@ -1,5 +1,5 @@
 /*      NSLengthFormatter.h
-        Copyright (c) 2014-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2014-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/Foundation.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSLinguisticTagger.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLinguisticTagger.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSLinguisticTagger.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLinguisticTagger.h	2019-07-25 17:52:22.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSLinguisticTagger.h
-	Copyright (c) 2009-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2009-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSListFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSListFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSListFormatter.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSListFormatter.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NSListFormatter.h
-      Copyright (c) 2018, Apple Inc. All rights reserved.
+      Copyright (c) 2018-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSFormatter.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSLocale.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLocale.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSLocale.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLocale.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSLocale.h
-	Copyright (c) 2003-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2003-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSLock.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLock.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSLock.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLock.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSLock.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSMapTable.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMapTable.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSMapTable.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMapTable.h	2019-07-25 17:38:16.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSMapTable.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSPointerFunctions.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSMassFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMassFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSMassFormatter.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMassFormatter.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*      NSMassFormatter.h
-        Copyright (c) 2014-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2014-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSFormatter.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSMeasurement.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMeasurement.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSMeasurement.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMeasurement.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,6 +1,6 @@
 /*
     NSMeasurement.h
-    Copyright (c) 2015-2018, Apple Inc.
+    Copyright (c) 2015-2019, Apple Inc.
     All rights reserved.
  */
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSMeasurementFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMeasurementFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSMeasurementFormatter.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMeasurementFormatter.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,6 +1,6 @@
 /*
  NSMeasurementFormatter.h
- Copyright (c) 2015-2018, Apple Inc.
+ Copyright (c) 2015-2019, Apple Inc.
  All rights reserved.
  */
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSMetadata.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMetadata.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSMetadata.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMetadata.h	2019-07-25 17:39:25.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSMetadata.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSMetadataAttributes.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSMetadataAttributes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMetadataAttributes.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSMetadataAttributes.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMetadataAttributes.h	2019-07-25 17:55:12.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSMetadataAttributes.h
-        Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2004-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSMethodSignature.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMethodSignature.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSMethodSignature.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMethodSignature.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSMethodSignature.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSNetServices.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNetServices.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSNetServices.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNetServices.h	2019-07-25 17:39:27.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSNetServices.h
-        Copyright (c) 2002-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2002-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSNotification.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNotification.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSNotification.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNotification.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSNotification.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSNotificationQueue.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNotificationQueue.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSNotificationQueue.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNotificationQueue.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSNotificationQueue.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSNull.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNull.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSNull.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNull.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSNull.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSNumberFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNumberFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSNumberFormatter.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNumberFormatter.h	2019-07-25 17:38:12.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSNumberFormatter.h
-	Copyright (c) 1996-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1996-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSFormatter.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSObjCRuntime.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSObjCRuntime.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h	2019-07-25 17:57:00.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSObjCRuntime.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #include <TargetConditionals.h>
@@ -59,7 +59,7 @@
 // Marks APIs whose iOS versions are nonatomic, that is cannot be set/get from multiple threads safely without additional synchronization
 #if __clang_tapi__
     #if !defined(NS_NONATOMIC_IOSONLY)
-        #if TARGET_OS_OSX || TARGET_OS_UIKITFORMAC
+        #if TARGET_OS_OSX || TARGET_OS_MACCATALYST
             #if __has_feature(objc_property_explicit_atomic)
                 #define NS_NONATOMIC_IOSONLY atomic
             #else
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSObject.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObject.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSObject.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObject.h	2019-07-25 17:38:12.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSObject.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #include <TargetConditionals.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSObjectScripting.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjectScripting.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSObjectScripting.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjectScripting.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSObjectScripting.h
-	Copyright (c) 2002-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2002-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSOperation.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOperation.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSOperation.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOperation.h	2019-07-25 17:55:13.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSOperation.h
-	Copyright (c) 2006-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2006-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSOrthography.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrthography.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSOrthography.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrthography.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSOrthography.h
-	Copyright (c) 2008-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2008-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPathUtilities.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPathUtilities.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPathUtilities.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPathUtilities.h	2019-07-20 07:08:08.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSPathUtilities.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSString.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPersonNameComponents.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPersonNameComponents.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPersonNameComponents.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPersonNameComponents.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSPersonNameComponents.h
-	Copyright (c) 2015-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2015-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPersonNameComponentsFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPersonNameComponentsFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPersonNameComponentsFormatter.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPersonNameComponentsFormatter.h	2019-07-25 17:52:21.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSPersonNameComponentsFormatter.h
-	Copyright (c) 2015-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2015-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSPersonNameComponents.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPointerArray.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPointerArray.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPointerArray.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPointerArray.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,6 +1,6 @@
 /*
  *  NSPointerArray.h
- *  Copyright (c) 2005-2018, Apple Inc. All rights reserved.
+ *  Copyright (c) 2005-2019, Apple Inc. All rights reserved.
  *
  */
  
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPointerFunctions.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPointerFunctions.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPointerFunctions.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPointerFunctions.h	2019-07-20 07:08:08.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  *  NSPointerFunctions.h
  *
- *  Copyright (c) 2005-2018, Apple Inc. All rights reserved.
+ *  Copyright (c) 2005-2019, Apple Inc. All rights reserved.
  *
  */
  
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPort.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPort.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPort.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPort.h	2019-07-25 17:40:15.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSPort.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
@@ -56,7 +56,7 @@
 	// receives this message.  If multiple DO transports are
 	// being used in the same program, this requires some care.
 
-#if TARGET_OS_OSX || TARGET_OS_UIKITFORMAC
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
 - (void)addConnection:(NSConnection *)conn toRunLoop:(NSRunLoop *)runLoop forMode:(NSRunLoopMode)mode NS_SWIFT_UNAVAILABLE("Use NSXPCConnection instead") API_DEPRECATED("Use NSXPCConnection instead", macosx(10.0, 10.13), ios(2.0,11.0), watchos(2.0,4.0), tvos(9.0,11.0));
 - (void)removeConnection:(NSConnection *)conn fromRunLoop:(NSRunLoop *)runLoop forMode:(NSRunLoopMode)mode NS_SWIFT_UNAVAILABLE("Use NSXPCConnection instead") API_DEPRECATED("Use NSXPCConnection instead", macosx(10.0, 10.13), ios(2.0,11.0), watchos(2.0,4.0), tvos(9.0,11.0));
 	// The default implementation of these two methods is to
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPortCoder.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPortCoder.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPortCoder.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPortCoder.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSPortCoder.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSCoder.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPortMessage.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPortMessage.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPortMessage.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPortMessage.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSPortMessage.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPortNameServer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPortNameServer.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPortNameServer.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPortNameServer.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSPortNameServer.h
-	Copyright (c) 1993-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1993-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPredicate.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPredicate.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPredicate.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPredicate.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSPredicate.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSProcessInfo.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSProcessInfo.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h	2019-07-25 17:38:16.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSProcessInfo.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSObject.h>
@@ -231,4 +231,10 @@
  */
 FOUNDATION_EXTERN NSNotificationName const NSProcessInfoPowerStateDidChangeNotification API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
+@interface NSProcessInfo (NSProcessInfoPlatform)
+
+@property (readonly, getter=isMacCatalystApp) BOOL macCatalystApp API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSProgress.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProgress.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSProgress.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProgress.h	2019-07-25 17:55:14.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSProgress.h
-	Copyright (c) 2011-2018, Apple Inc.
+	Copyright (c) 2011-2019, Apple Inc.
 	All rights reserved.
 */
 
@@ -34,28 +34,7 @@
  */
 
 API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0))
-@interface NSProgress : NSObject {
-@private
-    NSProgress *__weak _parent;
-    int64_t _reserved4;
-    id _values;
-    void (^ _resumingHandler)(void);
-    void (^ _cancellationHandler)(void);
-    void (^ _pausingHandler)(void);
-    void (^ _prioritizationHandler)(void);
-    uint64_t _flags;
-    id _userInfoProxy;
-    NSString *_publisherID;
-    id _reserved5;
-    NSInteger _reserved6;
-    NSInteger _reserved7;
-    NSInteger _reserved8;
-    NSMutableDictionary *_acknowledgementHandlersByLowercaseBundleID;
-    NSMutableDictionary *_lastNotificationTimesByKey;
-    NSMutableDictionary *_userInfoLastNotificationTimesByKey;
-    NSLock *_lock;
-    NSMutableSet *_children;
-}
+@interface NSProgress : NSObject
 
 /* The instance of NSProgress associated with the current thread by a previous invocation of -becomeCurrentWithPendingUnitCount:, if any. The purpose of this per-thread value is to allow code that does work to usefully report progress even when it is widely separated from the code that actually presents progress to the user, without requiring layers of intervening code to pass the instance of NSProgress through. Using the result of invoking this directly will often not be the right thing to do, because the invoking code will often not even know what units of work the current progress object deals in. Invoking +progressWithTotalUnitCount: to create a child NSProgress object and then using that to report progress makes more sense in that situation.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSPropertyList.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPropertyList.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSPropertyList.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPropertyList.h	2019-07-25 17:55:12.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSPropertyList.h
-	Copyright (c) 2002-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2002-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSProtocolChecker.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProtocolChecker.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSProtocolChecker.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProtocolChecker.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSProtocolChecker.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSProxy.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSProxy.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProxy.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSProxy.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProxy.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSProxy.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSRange.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRange.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSRange.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRange.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSRange.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSValue.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSRegularExpression.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRegularExpression.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSRegularExpression.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRegularExpression.h	2019-07-25 17:46:04.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSRegularExpression.h
-	Copyright (c) 2009-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2009-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSRelativeDateTimeFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRelativeDateTimeFormatter.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSRelativeDateTimeFormatter.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRelativeDateTimeFormatter.h	2019-07-25 17:46:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NSRelativeDateTimeFormatter.h
-      Copyright (c) 2018, Apple Inc. All rights reserved.
+      Copyright (c) 2018-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSDate.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSRunLoop.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRunLoop.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSRunLoop.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRunLoop.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSRunLoop.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScanner.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScanner.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScanner.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScanner.h	2019-07-25 17:39:26.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSScanner.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptClassDescription.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptClassDescription.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptClassDescription.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptClassDescription.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSScriptClassDescription.h
-	Copyright (c) 1997-2018, Apple Inc.
+	Copyright (c) 1997-2019, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptCoercionHandler.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptCoercionHandler.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptCoercionHandler.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptCoercionHandler.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSScriptCoercionHandler.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptCommand.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptCommand.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptCommand.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptCommand.h	2019-07-20 07:08:12.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSScriptCommand.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptCommandDescription.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptCommandDescription.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptCommandDescription.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptCommandDescription.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSScriptCommandDescription.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptExecutionContext.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptExecutionContext.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptExecutionContext.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptExecutionContext.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSScriptExecutionContext.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptKeyValueCoding.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptKeyValueCoding.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptKeyValueCoding.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptKeyValueCoding.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSScriptKeyValueCoding.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptObjectSpecifiers.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptObjectSpecifiers.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptObjectSpecifiers.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptObjectSpecifiers.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSScriptObjectSpecifiers.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptStandardSuiteCommands.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptStandardSuiteCommands.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptStandardSuiteCommands.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptStandardSuiteCommands.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSScriptStandardSuiteCommands.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSScriptCommand.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptSuiteRegistry.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptSuiteRegistry.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptSuiteRegistry.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptSuiteRegistry.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSScriptSuiteRegistry.h
-	Copyright (c) 1997-2018, Apple Inc.
+	Copyright (c) 1997-2019, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSScriptWhoseTests.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptWhoseTests.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSScriptWhoseTests.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSScriptWhoseTests.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSScriptWhoseTests.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSSet.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSSet.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSSet.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSSet.h	2019-07-25 17:46:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSSet.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSSortDescriptor.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSSortDescriptor.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSSortDescriptor.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSSortDescriptor.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSSortDescriptor.h
 	Foundation
-	Copyright (c) 2002-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2002-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSArray.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSSpellServer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSSpellServer.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSSpellServer.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSSpellServer.h	2019-07-20 07:08:08.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSSpellServer.h
-	Copyright (c) 1990-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1990-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSStream.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSStream.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSStream.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSStream.h	2019-07-25 17:44:25.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSStream.h
-        Copyright (c) 2003-2018, Apple Inc. All rights reserved
+        Copyright (c) 2003-2019, Apple Inc. All rights reserved
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSString.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSString.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSString.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSString.h	2019-07-25 17:44:23.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSString.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 /*
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSTask.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTask.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSTask.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTask.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSTask.h
-	Copyright (c) 1996-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1996-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSTextCheckingResult.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTextCheckingResult.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSTextCheckingResult.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTextCheckingResult.h	2019-07-25 17:44:25.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSTextCheckingResult.h
-	Copyright (c) 2008-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2008-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSThread.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSThread.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h	2019-07-25 17:46:04.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSThread.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSTimeZone.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTimeZone.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSTimeZone.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTimeZone.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSTimeZone.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSTimer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTimer.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSTimer.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTimer.h	2019-07-25 17:52:24.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSTimer.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURL.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURL.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h	2019-07-25 17:56:57.000000000 -0400
@@ -1,12 +1,12 @@
 /*	NSURL.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSString.h>
 #import <Foundation/NSCharacterSet.h>
 #import <Foundation/NSItemProvider.h>
-#if TARGET_OS_OSX || TARGET_OS_UIKITFORMAC
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
 #import <Foundation/NSURLHandle.h>
 #endif
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLAuthenticationChallenge.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLAuthenticationChallenge.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLAuthenticationChallenge.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLAuthenticationChallenge.h	2019-07-25 17:44:24.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLAuthenticationChallenge.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLCache.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCache.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLCache.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCache.h	2019-07-25 17:47:37.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLCache.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
@@ -161,7 +161,7 @@
     @result an initialized NSURLCache, with the given capacity, backed
     by disk.
 */
-- (instancetype)initWithMemoryCapacity:(NSUInteger)memoryCapacity diskCapacity:(NSUInteger)diskCapacity diskPath:(nullable NSString *)path API_DEPRECATED_WITH_REPLACEMENT("initWithMemoryCapacity:diskCapacity:directoryURL:", macos(10.2,API_TO_BE_DEPRECATED), ios(2.0,API_TO_BE_DEPRECATED), watchos(2.0,API_TO_BE_DEPRECATED), tvos(9.0,API_TO_BE_DEPRECATED)) API_UNAVAILABLE(uikitformac);
+- (instancetype)initWithMemoryCapacity:(NSUInteger)memoryCapacity diskCapacity:(NSUInteger)diskCapacity diskPath:(nullable NSString *)path API_DEPRECATED_WITH_REPLACEMENT("initWithMemoryCapacity:diskCapacity:directoryURL:", macos(10.2,API_TO_BE_DEPRECATED), ios(2.0,API_TO_BE_DEPRECATED), watchos(2.0,API_TO_BE_DEPRECATED), tvos(9.0,API_TO_BE_DEPRECATED)) API_UNAVAILABLE(macCatalyst);
 
 /*!
     @method initWithMemoryCapacity:diskCapacity:directoryURL:
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLConnection.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLConnection.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLConnection.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLConnection.h	2019-07-25 17:38:16.000000000 -0400
@@ -1,6 +1,6 @@
 /*    
     NSURLConnection.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLCredential.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLCredential.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h	2019-07-25 17:46:03.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLCredential.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLCredentialStorage.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCredentialStorage.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLCredentialStorage.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCredentialStorage.h	2019-07-25 17:46:03.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLCredentialStorage.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLDownload.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLDownload.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLDownload.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLDownload.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLDownload.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLError.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLError.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLError.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLError.h	2019-07-25 17:46:03.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLError.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLHandle.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLHandle.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLHandle.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLHandle.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSURLHandle.h
-	Copyright (c) 1997-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1997-2019, Apple Inc. All rights reserved.
 */
  
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLProtectionSpace.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLProtectionSpace.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLProtectionSpace.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLProtectionSpace.h	2019-07-25 17:52:22.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLProtectionSpace.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLProtocol.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLProtocol.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLProtocol.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLProtocol.h	2019-07-25 17:38:12.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLProtocol.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLRequest.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h	2019-07-25 17:55:12.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLRequest.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLResponse.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLResponse.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLResponse.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLResponse.h	2019-07-25 17:44:24.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
     NSURLResponse.h
-    Copyright (c) 2003-2018, Apple Inc. All rights reserved.    
+    Copyright (c) 2003-2019, Apple Inc. All rights reserved.    
     
     Public header file.
 */
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSURLSession.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLSession.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSURLSession.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLSession.h	2019-07-25 17:52:21.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSURLSession.h
-	Copyright (c) 2013-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2013-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
@@ -735,10 +735,16 @@
 @property (nullable, copy) NSDictionary *connectionProxyDictionary;
 
 /* The minimum allowable versions of the TLS protocol, from <Security/SecureTransport.h> */
-@property SSLProtocol TLSMinimumSupportedProtocol;
+@property SSLProtocol TLSMinimumSupportedProtocol API_DEPRECATED_WITH_REPLACEMENT("TLSMinimumSupportedProtocolVersion", macos(10.9, API_TO_BE_DEPRECATED), ios(7.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));
 
 /* The maximum allowable versions of the TLS protocol, from <Security/SecureTransport.h> */
-@property SSLProtocol TLSMaximumSupportedProtocol;
+@property SSLProtocol TLSMaximumSupportedProtocol API_DEPRECATED_WITH_REPLACEMENT("TLSMaximumSupportedProtocolVersion", macos(10.9, API_TO_BE_DEPRECATED), ios(7.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));
+
+/* The minimum allowable versions of the TLS protocol, from <Security/SecProtocolTypes.h> */
+@property tls_protocol_version_t TLSMinimumSupportedProtocolVersion API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/* The maximum allowable versions of the TLS protocol, from <Security/SecProtocolTypes.h> */
+@property tls_protocol_version_t TLSMaximumSupportedProtocolVersion API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
 /* Allow the use of HTTP pipelining */
 @property BOOL HTTPShouldUsePipelining;
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSUUID.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUUID.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSUUID.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUUID.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSUUID.h
-        Copyright (c) 2011-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2011-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSUbiquitousKeyValueStore.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUbiquitousKeyValueStore.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSUbiquitousKeyValueStore.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUbiquitousKeyValueStore.h	2019-07-25 17:55:31.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSUbiquitousKeyValueStore.h
-	Copyright (c) 2011-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2011-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
@@ -18,7 +18,7 @@
     void *_private4;
     void *_reserved[3];
     int _daemonWakeToken;
-#if TARGET_OS_OSX || TARGET_OS_UIKITFORMAC
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
     BOOL _disabledSuddenTermination;
 #endif
 }
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSUndoManager.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUndoManager.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSUndoManager.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUndoManager.h	2019-07-25 17:52:24.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSUndoManager.h
-	Copyright (c) 1995-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1995-2019, Apple Inc. All rights reserved.
 */
 
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSUnit.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUnit.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSUnit.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUnit.h	2019-07-25 17:44:25.000000000 -0400
@@ -1,6 +1,6 @@
 /*
  NSUnit.h
- Copyright (c) 2015-2018, Apple Inc.
+ Copyright (c) 2015-2019, Apple Inc.
  All rights reserved.
  */
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSUserActivity.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSUserActivity.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h	2019-07-25 17:55:16.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSUserActivity.h
-	Copyright (c) 2014-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2014-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
@@ -98,10 +98,10 @@
 
 @property (getter=isEligibleForPrediction) BOOL eligibleForPrediction API_AVAILABLE( ios(12.0), watchos(5.0) ) API_UNAVAILABLE( macos, tvos );
 
-@property (copy, nullable) NSUserActivityPersistentIdentifier persistentIdentifier  API_AVAILABLE( ios(12.0), watchos(5.0) ) API_UNAVAILABLE( macos, tvos );
+@property (copy, nullable) NSUserActivityPersistentIdentifier persistentIdentifier  API_AVAILABLE( macos(15.0), ios(12.0), watchos(5.0) ) API_UNAVAILABLE( tvos );
 
-+(void) deleteSavedUserActivitiesWithPersistentIdentifiers:(NSArray<NSUserActivityPersistentIdentifier>*) persistentIdentifiers completionHandler:(void(^)(void))handler API_AVAILABLE( ios(12.0), watchos(5.0) ) API_UNAVAILABLE( macos, tvos );
-+(void) deleteAllSavedUserActivitiesWithCompletionHandler:(void(^)(void))handler API_AVAILABLE( ios(12.0), watchos(5.0) ) API_UNAVAILABLE( macos, tvos );
++(void) deleteSavedUserActivitiesWithPersistentIdentifiers:(NSArray<NSUserActivityPersistentIdentifier>*) persistentIdentifiers completionHandler:(void(^)(void))handler API_AVAILABLE( macos(15.0), ios(12.0), watchos(5.0) ) API_UNAVAILABLE( tvos );
++(void) deleteAllSavedUserActivitiesWithCompletionHandler:(void(^)(void))handler API_AVAILABLE( macos(15.0), ios(12.0), watchos(5.0) ) API_UNAVAILABLE( tvos );
 
 @end
 
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSUserDefaults.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserDefaults.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSUserDefaults.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserDefaults.h	2019-07-25 17:52:25.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSUserDefaults.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
  */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSUserNotification.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSUserNotification.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,6 +1,6 @@
 /*	
      NSUserNotification.h
-     Copyright (c) 2011-2018, Apple Inc. All rights reserved.
+     Copyright (c) 2011-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSUserScriptTask.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserScriptTask.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSUserScriptTask.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserScriptTask.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	NSUserScriptTask.h
-	Copyright (c) 2012-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2012-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSValue.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValue.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSValue.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValue.h	2019-07-20 07:08:06.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSValue.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSValueTransformer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValueTransformer.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSValueTransformer.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValueTransformer.h	2019-07-20 07:08:09.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSValueTransformer.h
-        Copyright (c) 2002-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2002-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSXMLDTD.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLDTD.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSXMLDTD.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLDTD.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSXMLDTD.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSXMLNode.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSXMLDTDNode.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLDTDNode.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSXMLDTDNode.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLDTDNode.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSXMLDTDNode.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSXMLNode.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSXMLDocument.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLDocument.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSXMLDocument.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLDocument.h	2019-07-20 07:08:10.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSXMLDocument.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSXMLNode.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSXMLElement.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLElement.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSXMLElement.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLElement.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSXMLElement.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSXMLNode.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSXMLNode.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLNode.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSXMLNode.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLNode.h	2019-07-20 07:08:12.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSXMLNode.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSXMLNodeOptions.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLNodeOptions.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSXMLNodeOptions.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLNodeOptions.h	2019-07-20 07:08:07.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSXMLNodeOptions.h
-	Copyright (c) 2004-2018, Apple Inc. All rights reserved.
+	Copyright (c) 2004-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObjCRuntime.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSXMLParser.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLParser.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSXMLParser.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXMLParser.h	2019-07-20 07:08:05.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSXMLParser.h
-        Copyright (c) 2003-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2003-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSXPCConnection.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXPCConnection.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSXPCConnection.h	2019-07-29 14:47:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSXPCConnection.h	2019-07-25 17:46:03.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSXPCConnection.h
-        Copyright (c) 2011-2018, Apple Inc. All rights reserved.
+        Copyright (c) 2011-2019, Apple Inc. All rights reserved.
  */
 
 #import <dispatch/dispatch.h>
diff -ruN /tmp/16603-10181/Foundation.framework/Headers/NSZone.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSZone.h
--- /tmp/16603-10181/Foundation.framework/Headers/NSZone.h	2019-07-29 14:47:23.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSZone.h	2019-07-20 07:08:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*	NSZone.h
-	Copyright (c) 1994-2018, Apple Inc. All rights reserved.
+	Copyright (c) 1994-2019, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/NSObjCRuntime.h>

```