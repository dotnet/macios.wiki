#QD.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/QD.framework/Headers/ColorSyncDeprecated.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/QD.framework/Headers/ColorSyncDeprecated.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/QD.framework/Headers/ColorSyncDeprecated.h	2018-08-17 19:08:42.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/QD.framework/Headers/ColorSyncDeprecated.h	2019-01-11 21:51:13.000000000 -0500
@@ -1087,7 +1087,7 @@
   kDefaultCMMSignature          = 'appl'
 };
 
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
 /* PicComment IDs */
 enum {
   cmBeginProfile                = 220,
@@ -1141,7 +1141,7 @@
   cmPS8bit                      = 2
 };
 
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
 /* Flags for profile embedding functions */
 enum {
   cmEmbedWholeProfile           = 0x00000000,
@@ -1182,7 +1182,7 @@
 
 /* Union of 1.0 2.0, and 4.0 profile header variants */
 union CMAppleProfileHeader {
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
   CMHeader            cm1;
 #endif // !__LP64__ && !TARGET_OS_WIN32
   CM2Header           cm2;
@@ -1317,7 +1317,7 @@
   CMNamedColor        namedColor;
 } CMColor DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
 
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
 /* GetIndexedProfile() search definition*/
 typedef struct CMProfileSearchRecord {
   CMHeader            header;
@@ -1356,7 +1356,7 @@
 
 /* GetCWInfo() structures */
 
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
 
 typedef struct CMMInfoRecord {
   OSType              CMMType;
@@ -1522,11 +1522,8 @@
 /* Profile Locations */
 
 enum {
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
   CS_MAX_PATH                   = 256
-#elif TARGET_OS_WIN32
-  CS_MAX_PATH                   = 1024,
-  WIN_CS_MAX_PATH               = CS_MAX_PATH / sizeof(TCHAR)
 #else
   CS_MAX_PATH                   = 1024
 #endif // !__LP64__ && !TARGET_OS_WIN32
@@ -1535,7 +1532,7 @@
 
 enum {
   cmNoProfileBase               = 0,
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
   cmFileBasedProfile            = 1,
   cmHandleBasedProfile          = 2,
   cmPtrBasedProfile             = 3,
@@ -1546,7 +1543,7 @@
 };
 
 
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
 /* This structure is deprecated in Mac OS X 10.5. Use CMPathLocation instead.*/
 typedef struct CMFileLocation {
   FSSpec              spec;
@@ -1557,7 +1554,7 @@
   Handle              h;
 } CMHandleLocation DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
 
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
 /* This structure is deprecated in Mac OS X 10.5. Use CMBufferLocation instead.*/
 typedef struct CMPtrLocation {
   Ptr                 p;
@@ -1571,11 +1568,9 @@
 #endif // !__LP64__ && !TARGET_OS_WIN32
 
 typedef struct CMPathLocation {
-#if TARGET_OS_WIN32
-  TCHAR               path[WIN_CS_MAX_PATH];
-#else
+
   char                path[CS_MAX_PATH];
-#endif
+
 } CMPathLocation DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 typedef struct CMBufferLocation {
@@ -1584,11 +1579,11 @@
 } CMBufferLocation DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 typedef union CMProfLoc {
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
   CMFileLocation      fileLoc;
 #endif // !__LP64__ && !TARGET_OS_WIN32
   CMHandleLocation    handleLoc;
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
   CMPtrLocation       ptrLoc;
   CMProcedureLocation procLoc;
 #endif // !__LP64__ && !TARGET_OS_WIN32
@@ -1793,7 +1788,7 @@
 
 #pragma mark --- CMScriptingPlugin.h ----
 
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
 
 #ifdef __cplusplus
 extern "C" {
@@ -1835,7 +1830,7 @@
 extern "C" {
 #endif
 
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
 #pragma options align=mac68k
 #endif
 /*
@@ -2060,7 +2055,7 @@
     @param       deviceScope    (in) Scope where information should be stored
 */
 
-#if !__LP64__ && !TARGET_OS_WIN32
+#if !__LP64__ && !0
 #pragma options align=reset
 #endif
 

```