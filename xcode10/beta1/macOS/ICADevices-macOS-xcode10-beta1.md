#ICADevices.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevices.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevices.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevices.h	2017-12-12 22:31:49.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICADevices.h	2018-05-17 19:38:21.000000000 -0700
@@ -58,22 +58,6 @@
 
 //------------------------------------------------------------------------------------------------------------------------------
 
-extern int          ICLoggingEnabled;
-extern int          ICLoggingLevelMask;
-
-extern const int   ICLoggingLevelError;
-extern const int   ICLoggingLevelWarning;
-extern const int   ICLoggingLevelBasicInfo;
-extern const int   ICLoggingLevelVerboseInfo;
-extern const int   ICLoggingLevelTimingInfo;
-    
-void    __ICLog( const char* format, ... ); // This function MUST be called only if ICLoggingEnabled is true.
-    
-#define __ICLOG(logLevel, params)   { if (ICLoggingEnabled && (logLevel & ICLoggingLevelMask)) __ICLog params; }
-
-
-//------------------------------------------------------------------------------------------------------------------------------
-
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_CameraCalls.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_CameraCalls.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_CameraCalls.h	2017-12-12 22:31:49.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_CameraCalls.h	2018-05-17 19:38:21.000000000 -0700
@@ -32,11 +32,8 @@
     kICD_MetaData                 = 'meta',
     kICD_ThumbnailData            = 'thum',     // Deprecated in 10.5
     kICD_ThumbnailDataFormatJPEG  = 'tjpg',     // Deprecated in 10.5.
-                                                // Use kICAThumbnailFormatJPEG or kICAThumbnailFormatJPEGAutoRotated instead.
     kICD_ThumbnailDataFormatTIFF  = 'ttif',     // Deprecated in 10.5.
-                                                // Use kICAThumbnailFormatTIFF or kICAThumbnailFormatTIFFAutoRotated instead.
     kICD_ThumbnailDataFormatPNG   = 'tpng'      // Deprecated in 10.5. 
-                                                // Use kICAThumbnailFormatPNG instead.
 };
 
 //------------------------------------------------------------------------------------------------------------------------------
@@ -201,11 +198,7 @@
 
 ICAError ICDConnectTCPIPDevice(CFDictionaryRef params);
 ICAError ICDDisconnectTCPIPDevice(CFDictionaryRef params);
-                          
-//------------------------------------------------------------------------------------------------------------------------------
-
-ICAError ICDStatusChanged( ICAObject object, OSType message )                     DEPRECATED_IN_MAC_OS_X_VERSION_10_3_AND_LATER;
-
+    
 //------------------------------------------------------------------------------------------------------------------------------
 
 // callback functions
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_ScannerCalls.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_ScannerCalls.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_ScannerCalls.h	2017-12-12 22:31:49.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ICADevices.framework/Headers/ICD_ScannerCalls.h	2018-05-17 19:38:22.000000000 -0700
@@ -31,12 +31,9 @@
     kICS_FileData                 = 'file',
     kICS_MetaData                 = 'meta',
     kICS_ThumbnailData            = 'thum',     // Deprecated in 10.5
-    kICS_ThumbnailDataFormatJPEG  = 'tjpg',     // Deprecated in 10.5.
-                                                // Use kICAThumbnailFormatJPEG or kICAThumbnailFormatJPEGAutoRotated instead.
-    kICS_ThumbnailDataFormatTIFF  = 'ttif',     // Deprecated in 10.5.
-                                                // Use kICAThumbnailFormatTIFF or kICAThumbnailFormatTIFFAutoRotated instead.
-    kICS_ThumbnailDataFormatPNG   = 'tpng'      // Deprecated in 10.5. 
-                                                // Use kICAThumbnailFormatPNG instead.
+    kICS_ThumbnailDataFormatJPEG  = 'tjpg',     // Deprecated in 10.5
+    kICS_ThumbnailDataFormatTIFF  = 'ttif',     // Deprecated in 10.5
+    kICS_ThumbnailDataFormatPNG   = 'tpng'      // Deprecated in 10.5    
 };
 
 //------------------------------------------------------------------------------------------------------------------------------

```