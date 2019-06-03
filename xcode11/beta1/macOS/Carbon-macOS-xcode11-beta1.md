#Carbon.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Headers/Carbon.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Headers/Carbon.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Headers/Carbon.h	2018-10-16 01:17:10.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Headers/Carbon.h	2019-05-28 20:40:34.000000000 -0400
@@ -5,7 +5,7 @@
  
      Version:    Carbon-~1
  
-     Copyright:  � 2000-2008 by Apple Computer, Inc., all rights reserved.
+     Copyright:  � 2000-2019 by Apple Computer, Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -24,18 +24,10 @@
 #include <ApplicationServices/ApplicationServices.h>
 #endif
 
-
 #ifndef __HITOOLBOX__
 #include <HIToolbox/HIToolbox.h>
 #endif
 
-#if !__LP64__
-#ifndef __CARBONSOUND__
-#include <CarbonSound/CarbonSound.h>
-#endif
-
-#endif  /* !__LP64__ */
-
 #ifndef __OPENSCRIPTING__
 #include <OpenScripting/OpenScripting.h>
 #endif
@@ -44,13 +36,6 @@
 #include <Print/Print.h>
 #endif
 
-#if !__LP64__
-#ifndef __NAVIGATIONSERVICES__
-#include <NavigationServices/NavigationServices.h>
-#endif
-
-#endif  /* !__LP64__ */
-
 #ifndef __COMMONPANELS__
 #include <CommonPanels/CommonPanels.h>
 #endif
@@ -63,10 +48,6 @@
 #include <SecurityHI/SecurityHI.h>
 #endif
 
-#ifndef __INK__
-#include <Ink/Ink.h>
-#endif
-
 #ifndef __HELP__
 #include <Help/Help.h>
 #endif
@@ -75,9 +56,4 @@
 #include <ImageCapture/ImageCapture.h>
 #endif
 
-
-
-
-
 #endif /* __CARBON__ */
-
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Headers/Carbon.r /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Headers/Carbon.r
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Headers/Carbon.r	2018-10-16 01:17:04.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Headers/Carbon.r	2019-05-28 20:40:25.000000000 -0400
@@ -5,7 +5,7 @@
  
      Version:    Carbon-~1
  
-     Copyright:  � 2000-2008 by Apple Computer, Inc., all rights reserved.
+     Copyright:  � 2000-2008 by Apple Computer, Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -29,10 +29,6 @@
 #include <HIToolbox/HIToolbox.r>
 #endif
 
-#ifndef __CARBONSOUND_R__
-#include <CarbonSound/CarbonSound.r>
-#endif
-
 #ifndef __OPENSCRIPTING_R__
 #include <OpenScripting/OpenScripting.r>
 #endif

```