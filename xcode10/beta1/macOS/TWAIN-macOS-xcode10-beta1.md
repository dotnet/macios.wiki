#TWAIN.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/TWAIN.framework/Headers/TWAIN.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/TWAIN.framework/Headers/TWAIN.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/TWAIN.framework/Headers/TWAIN.h	2017-10-06 21:55:15.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/TWAIN.framework/Headers/TWAIN.h	2018-05-15 13:31:39.000000000 -0700
@@ -7,14 +7,14 @@
   Fujitsu, Genoa Technology, Hewlett-Packard, Kofax Imaging Products, and
   Ricoh Corporation.  All rights reserved.
  
-  Copyright � 1998 TWAIN Working Group: Adobe Systems Incorporated, 
+  Copyright � 1998 TWAIN Working Group: Adobe Systems Incorporated, 
   Canon Information Systems, Eastman Kodak Company, 
   Fujitsu Computer Products of America, Genoa Technology, 
   Hewlett-Packard Company, Intel Corporation, Kofax Image Products, 
   JFL Peripheral Solutions Inc., Ricoh Corporation, and Xerox Corporation.  
   All rights reserved.
 
-  Copyright � 2000 TWAIN Working Group: Adobe Systems Incorporated, 
+  Copyright � 2000 TWAIN Working Group: Adobe Systems Incorporated, 
   Canon Information Systems, Digimarc Corporation, Eastman Kodak Company, 
   Fujitsu Computer Products of America, Hewlett-Packard Company, 
   JFL Peripheral Solutions Inc., Ricoh Corporation, and Xerox Corporation.  
@@ -127,7 +127,7 @@
     #define FAR
     #endif
     
-    typedef char          *TW_HANDLE;
+    typedef char         **TW_HANDLE;
     typedef char          *TW_MEMREF;
 
 #pragma options align = power
@@ -1954,7 +1954,8 @@
                                                TW_UINT16    MSG, 
                                                TW_MEMREF    pData);
 #elif defined _MAC_
-TW_UINT16 DS_Entry ( pTW_IDENTITY pOrigin, 
+__attribute__((visibility("hidden")))
+    TW_UINT16 DS_Entry ( pTW_IDENTITY pOrigin,
                      TW_UINT32    DG, 
                      TW_UINT16    DAT, 
                      TW_UINT16    MSG, 

```