#LangAnalysis.framework

``` diff
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/Dictionary.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/Dictionary.h
--- /tmp/59329-18111/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/Dictionary.h	2019-06-05 16:02:04.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/Dictionary.h	2019-05-18 18:49:49.000000000 -0700
@@ -20,12 +20,6 @@
 #include <CoreServices/CoreServices.h>
 #endif
 
-#ifndef __AE__
-#include <AE/AE.h>
-#endif
-
-
-
 #include <AvailabilityMacros.h>
 
 #if PRAGMA_ONCE
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LangAnalysis.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LangAnalysis.h
--- /tmp/59329-18111/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LangAnalysis.h	2019-06-05 16:02:04.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LangAnalysis.h	2019-05-18 18:49:49.000000000 -0700
@@ -5,7 +5,7 @@
  
      Version:    LanguageAnalysis-~1
  
-     Copyright:  � 1999-2008 by Apple Inc., all rights reserved.
+     Copyright:  � 1999-2008 by Apple Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -20,12 +20,6 @@
 #include <CoreServices/CoreServices.h>
 #endif
 
-
-#ifndef __AE__
-#include <AE/AE.h>
-#endif
-
-
 #ifndef __LANGUAGEANALYSIS__
 #include <LangAnalysis/LanguageAnalysis.h>
 #endif
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LangAnalysis.r /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LangAnalysis.r
--- /tmp/59329-18111/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LangAnalysis.r	2019-02-22 19:21:58.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LangAnalysis.r	2019-05-18 18:48:19.000000000 -0700
@@ -5,7 +5,7 @@
  
      Version:    LanguageAnalysis-~1
  
-     Copyright:  � 1999-2008 by Apple Inc., all rights reserved.
+     Copyright:  � 1999-2008 by Apple Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -21,10 +21,5 @@
 #include <CoreServices/CoreServices.r>
 #endif
 
-#ifndef __AE_R__
-#include <AE/AE.r>
-#endif
-
-
 #endif /* __LANGANALYSIS_R__ */
 
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LanguageAnalysis.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LanguageAnalysis.h
--- /tmp/59329-18111/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LanguageAnalysis.h	2019-06-05 16:02:04.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/LangAnalysis.framework/Headers/LanguageAnalysis.h	2019-05-18 18:49:49.000000000 -0700
@@ -5,7 +5,7 @@
  
      Version:    LanguageAnalysis-~1
  
-     Copyright:  � 1996-2008 by Apple Inc., all rights reserved
+     Copyright:  � 1996-2008 by Apple Inc., all rights reserved
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -20,10 +20,6 @@
 #include <CoreServices/CoreServices.h>
 #endif
 
-#ifndef __AE__
-#include <AE/AE.h>
-#endif
-
 #ifndef __DICTIONARY__
 #include <LangAnalysis/Dictionary.h>
 #endif

```