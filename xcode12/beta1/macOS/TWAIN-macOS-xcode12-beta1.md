#TWAIN.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/TWAIN.framework/Headers/TWAIN.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/TWAIN.framework/Headers/TWAIN.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/TWAIN.framework/Headers/TWAIN.h	2020-02-29 03:58:24.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/TWAIN.framework/Headers/TWAIN.h	2020-06-06 08:40:49.000000000 -0400
@@ -1954,19 +1954,17 @@
                                                TW_UINT16    MSG, 
                                                TW_MEMREF    pData);
 #elif defined _MAC_
-  #ifndef __clang_tapi__
-    TW_UINT16 DS_Entry ( pTW_IDENTITY pOrigin,
-                        TW_UINT32    DG,
-                        TW_UINT16    DAT,
-                        TW_UINT16    MSG,
-                        TW_MEMREF    pData );
-  #endif
+TW_UINT16 DS_Entry ( pTW_IDENTITY pOrigin, 
+                     TW_UINT32    DG, 
+                     TW_UINT16    DAT, 
+                     TW_UINT16    MSG, 
+                     TW_MEMREF    pData );
 
-  typedef TW_UINT16 (*DSENTRYPROC) ( pTW_IDENTITY	pOrigin,
-                        TW_UINT32	DG,
-                        TW_UINT16	DAT,
-                        TW_UINT16	MSG,
-                        TW_MEMREF	pData );
+typedef TW_UINT16 (*DSENTRYPROC) ( pTW_IDENTITY	pOrigin,
+                                   TW_UINT32	DG,    
+                                   TW_UINT16	DAT,
+                                   TW_UINT16	MSG,    
+                                   TW_MEMREF	pData );
 #else  
 FAR PASCAL TW_UINT16 DS_Entry( pTW_IDENTITY pOrigin, 
                                TW_UINT32    DG, 

```