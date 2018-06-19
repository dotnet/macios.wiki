#Print.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/Print.framework/Headers/PMApplication.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/Print.framework/Headers/PMApplication.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/Print.framework/Headers/PMApplication.h	2018-05-15 16:16:13.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/Print.framework/Headers/PMApplication.h	2018-06-09 03:54:39.000000000 -0400
@@ -42,13 +42,6 @@
 typedef CALLBACK_API( void , PMSheetDoneProcPtr )(PMPrintSession printSession, WindowRef documentWindow, Boolean accepted);
 typedef STACK_UPP_TYPE(PMSheetDoneProcPtr)                      PMSheetDoneUPP;
 
-#if __MACH__
-
-    #define NewPMSheetDoneUPP(userRoutine)                      ((PMSheetDoneUPP)userRoutine)
-    #define DisposePMSheetDoneUPP(userUPP)
-    #define InvokePMSheetDoneUPP(printSession, documentWindow, accepted, userUPP) (*userUPP)(printSession, documentWindow, accepted)
-
-#else
 /*
  *  NewPMSheetDoneUPP()
  *  
@@ -57,8 +50,8 @@
  *    CarbonLib:        in CarbonLib 1.1 and later
  *    Non-Carbon CFM:   not available
  */
-extern PMSheetDoneUPP
-NewPMSheetDoneUPP(PMSheetDoneProcPtr userRoutine)             AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER;
+PMSheetDoneUPP NewPMSheetDoneUPP(PMSheetDoneProcPtr userRoutine)             AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER;
+
 
 /*
  *  DisposePMSheetDoneUPP()
@@ -68,8 +61,7 @@
  *    CarbonLib:        in CarbonLib 1.1 and later
  *    Non-Carbon CFM:   not available
  */
-extern void
-DisposePMSheetDoneUPP(PMSheetDoneUPP userUPP)                 AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER;
+void DisposePMSheetDoneUPP(PMSheetDoneUPP userUPP)                 AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER;
 
 /*
  *  InvokePMSheetDoneUPP()
@@ -79,13 +71,11 @@
  *    CarbonLib:        in CarbonLib 1.1 and later
  *    Non-Carbon CFM:   not available
  */
-extern void
-InvokePMSheetDoneUPP(
+void InvokePMSheetDoneUPP(
   PMPrintSession  printSession,
   WindowRef       documentWindow,
   Boolean         accepted,
   PMSheetDoneUPP  userUPP)                                    AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER;
-#endif
 
 #pragma mark
 #pragma mark Print Loop

```