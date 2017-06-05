#EventKitUI.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventEditViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventEditViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventEditViewController.h	2016-09-23 21:34:03.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventEditViewController.h	2017-05-20 02:35:47.000000000 -0400
@@ -52,7 +52,7 @@
     @abstract   The event store to use to save events.
     @discussion You must set this before presenting the view controller.
 */
-@property(nonatomic, retain) EKEventStore   *eventStore;
+@property(nonatomic, retain, null_unspecified) EKEventStore   *eventStore;
 
 /*!
     @property   event
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventViewController.h	2016-09-23 22:13:34.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventViewController.h	2017-05-20 04:19:55.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <UIKit/UIKit.h>
 #import <EventKitUI/EventKitUIDefines.h>
+#import <EventKitUI/EventKitUIBundle.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -42,7 +43,7 @@
     @abstract   Specifies the event to view.
     @discussion You must set this prior to displaying the view controller.
 */
-@property(nonatomic, retain) EKEvent *event;
+@property(nonatomic, retain, null_unspecified) EKEvent *event;
 
 /*!
     @property   allowsEditing
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUI.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUI.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUI.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUI.apinotes	2017-05-20 04:19:55.000000000 -0400
@@ -0,0 +1,15 @@
+---
+Name: EventKitUI
+SwiftVersions:
+- Version: 3
+  Classes:
+  - Name: EKEventViewController
+    Properties:
+    - Name:         event
+      PropertyKind: Instance
+      Nullability:  N
+  - Name: EKEventEditViewController
+    Properties:
+    - Name:         eventStore
+      PropertyKind: Instance
+      Nullability:  N
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIBundle.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIBundle.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIBundle.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIBundle.h	2017-05-20 04:19:55.000000000 -0400
@@ -0,0 +1,13 @@
+//
+//  EventKitUIBundle.h
+//  EventKitUI
+//
+//  Created by Greg Novick on 2/26/08.
+//  Copyright 2008 Apple Computer, Inc. All rights reserved.
+//
+
+#import <EventKitUI/EventKitUIDefines.h>
+#import <Foundation/Foundation.h>
+
+EVENTKITUI_EXTERN NSBundle *EventKitUIBundle(void);
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIDefines.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIDefines.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIDefines.h	2016-09-23 22:13:34.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIDefines.h	2017-05-20 04:19:55.000000000 -0400
@@ -6,7 +6,6 @@
  *
  */
 
-
 #ifdef __cplusplus
 #define EVENTKITUI_EXTERN               extern "C" __attribute__((visibility ("default")))
 #else
@@ -19,14 +18,6 @@
 #define EKUI_HAS_HEADER(include_path) (defined(__has_include) && __has_include(include_path))
 #endif
 
-#ifndef EKUI_IS_NANO
-#define EKUI_IS_NANO (defined(TARGET_OS_WATCH) && TARGET_OS_WATCH)
-#endif
-
-#ifndef EKUI_IS_ZEUS
-#define EKUI_IS_ZEUS (defined(TARGET_OS_TV) && TARGET_OS_TV)
-#endif
-
 #ifndef EKUI_IS_IOS
 #define EKUI_IS_IOS (defined(TARGET_OS_IOS) && TARGET_OS_IOS)
 #endif

```