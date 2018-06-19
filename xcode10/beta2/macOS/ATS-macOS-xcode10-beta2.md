#ATS.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSLayoutTypes.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSLayoutTypes.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSLayoutTypes.h	2018-05-15 15:36:41.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSLayoutTypes.h	2018-06-09 03:12:43.000000000 -0400
@@ -5,7 +5,7 @@
  
      Version:    ATS
  
-     Copyright:  � 1994-2012 by Apple Inc., all rights reserved.
+     Copyright:  (c)) 1994-2018 by Apple Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -605,8 +605,10 @@
  *    CarbonLib:        not available in CarbonLib 1.x, is available on Mac OS X version 10.2 and later
  *    Non-Carbon CFM:   available as macro/inline
  */
+#if !__LP64__
 extern ATSUDirectLayoutOperationOverrideUPP
 NewATSUDirectLayoutOperationOverrideUPP(ATSUDirectLayoutOperationOverrideProcPtr userRoutine) AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
+#endif // !__LP64
 
 /*
  *  DisposeATSUDirectLayoutOperationOverrideUPP()
@@ -616,9 +618,11 @@
  *    CarbonLib:        not available in CarbonLib 1.x, is available on Mac OS X version 10.2 and later
  *    Non-Carbon CFM:   available as macro/inline
  */
+#if !__LP64__
 extern void
 DisposeATSUDirectLayoutOperationOverrideUPP(ATSUDirectLayoutOperationOverrideUPP userUPP) AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
-
+#endif // !__LP64
+	
 /*
  *  InvokeATSUDirectLayoutOperationOverrideUPP()
  *  
@@ -627,6 +631,7 @@
  *    CarbonLib:        not available in CarbonLib 1.x, is available on Mac OS X version 10.2 and later
  *    Non-Carbon CFM:   available as macro/inline
  */
+#if !__LP64__
 extern OSStatus
 InvokeATSUDirectLayoutOperationOverrideUPP(
   ATSULayoutOperationSelector           iCurrentOperation,
@@ -635,6 +640,7 @@
   void *                                iOperationCallbackParameterPtr,
   ATSULayoutOperationCallbackStatus *   oCallbackStatus,
   ATSUDirectLayoutOperationOverrideUPP  userUPP)              AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
+#endif // !__LP64
 
 #if __MACH__
   #ifdef __cplusplus
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSTypes.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSTypes.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSTypes.h	2018-05-15 15:36:41.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSTypes.h	2018-06-09 03:12:43.000000000 -0400
@@ -5,7 +5,7 @@
  
      Version:    ATS
  
-     Copyright:  Copyright 1997-2012 by Apple Inc., all rights reserved.
+     Copyright:  Copyright 1997-2018 by Apple Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -20,6 +20,10 @@
 #include <CoreServices/CoreServices.h>
 #endif
 
+#ifndef __CARBONCORE__
+#include <CarbonCore/CarbonCore.h>
+#endif
+
 #ifndef __CGGEOMETRY__
 #include <CoreGraphics/CGGeometry.h>
 #endif
@@ -147,8 +151,10 @@
  *    CarbonLib:        in CarbonLib 1.0 and later
  *    Non-Carbon CFM:   available as macro/inline
  */
+#if !__LP64__
 extern FMFontFamilyCallbackFilterUPP
 NewFMFontFamilyCallbackFilterUPP(FMFontFamilyCallbackFilterProcPtr userRoutine) AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
+#endif // !__LP64
 
 /*
  *  NewFMFontCallbackFilterUPP()
@@ -158,8 +164,10 @@
  *    CarbonLib:        in CarbonLib 1.0 and later
  *    Non-Carbon CFM:   available as macro/inline
  */
+#if !__LP64__
 extern FMFontCallbackFilterUPP
 NewFMFontCallbackFilterUPP(FMFontCallbackFilterProcPtr userRoutine) AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
+#endif // !__LP64
 
 /*
  *  DisposeFMFontFamilyCallbackFilterUPP()
@@ -169,8 +177,10 @@
  *    CarbonLib:        in CarbonLib 1.0 and later
  *    Non-Carbon CFM:   available as macro/inline
  */
+#if !__LP64__
 extern void
 DisposeFMFontFamilyCallbackFilterUPP(FMFontFamilyCallbackFilterUPP userUPP) AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
+#endif // !__LP64
 
 /*
  *  DisposeFMFontCallbackFilterUPP()
@@ -180,8 +190,10 @@
  *    CarbonLib:        in CarbonLib 1.0 and later
  *    Non-Carbon CFM:   available as macro/inline
  */
+#if !__LP64__
 extern void
 DisposeFMFontCallbackFilterUPP(FMFontCallbackFilterUPP userUPP) AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
+#endif // !__LP64
 
 /*
  *  InvokeFMFontFamilyCallbackFilterUPP()
@@ -191,11 +203,13 @@
  *    CarbonLib:        in CarbonLib 1.0 and later
  *    Non-Carbon CFM:   available as macro/inline
  */
+#if !__LP64__
 extern OSStatus
 InvokeFMFontFamilyCallbackFilterUPP(
   FMFontFamily                   iFontFamily,
   void *                         iRefCon,
   FMFontFamilyCallbackFilterUPP  userUPP)                     AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
+#endif // !__LP64
 
 /*
  *  InvokeFMFontCallbackFilterUPP()
@@ -205,11 +219,13 @@
  *    CarbonLib:        in CarbonLib 1.0 and later
  *    Non-Carbon CFM:   available as macro/inline
  */
+#if !__LP64__
 extern OSStatus
 InvokeFMFontCallbackFilterUPP(
   FMFont                   iFont,
   void *                   iRefCon,
   FMFontCallbackFilterUPP  userUPP)                           AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
+#endif // !__LP64
 
 #if __MACH__
   #ifdef __cplusplus

```