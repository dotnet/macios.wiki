#HIServices.framework

``` diff
diff -ruN /tmp/70810-24984/ApplicationServices.framework/Frameworks/HIServices.framework/Headers/AXNotificationConstants.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/HIServices.framework/Headers/AXNotificationConstants.h
--- /tmp/70810-24984/ApplicationServices.framework/Frameworks/HIServices.framework/Headers/AXNotificationConstants.h	2019-06-05 16:45:22.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/HIServices.framework/Headers/AXNotificationConstants.h	2019-05-18 18:44:30.000000000 -0700
@@ -326,6 +326,10 @@
  */
 #define kAXAnnouncementKey	CFSTR("AXAnnouncementKey")
 
+/*! @abstract Notification info key used to specify the title of an element to be spoken with a notification.
+ */
+#define kAXUIElementTitleKey    CFSTR("AXUIElementTitleKey")
+
 /*! @abstract Priority values used for kAXPriorityKey
  */
 typedef CF_ENUM(CFIndex, AXPriority) {
diff -ruN /tmp/70810-24984/ApplicationServices.framework/Frameworks/HIServices.framework/Headers/HIServices.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/HIServices.framework/Headers/HIServices.h
--- /tmp/70810-24984/ApplicationServices.framework/Frameworks/HIServices.framework/Headers/HIServices.h	2019-06-05 16:45:22.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/HIServices.framework/Headers/HIServices.h	2019-05-18 18:44:30.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   Master include for HIServices framework
  
-     Copyright:  � 2002-2012 by Apple Computer, Inc., all rights reserved.
+     Copyright:  2002-2018 by Apple, Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -14,10 +14,13 @@
 #ifndef __HISERVICES__
 #define __HISERVICES__
 
+#include <TargetConditionals.h>
+
 #ifndef __CORESERVICES__
 #include <CoreServices/CoreServices.h>
 #endif
 
+#if TARGET_OS_OSX
 
 #ifndef __HISHAPE__
 #include <HIServices/HIShape.h>
@@ -46,10 +49,12 @@
 #ifndef __ACCESSIBILITY__
 #include <HIServices/Accessibility.h>
 #endif
+
 #ifndef __UNIVERSALACCESS__
 #include <HIServices/UniversalAccess.h>
 #endif
 
+#endif
 
 #endif /* __HISERVICES__ */
 

```