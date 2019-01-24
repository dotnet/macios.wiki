#SyncServices.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SyncServices.framework/Headers/ISyncCommon.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SyncServices.framework/Headers/ISyncCommon.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SyncServices.framework/Headers/ISyncCommon.h	2018-08-17 20:31:28.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SyncServices.framework/Headers/ISyncCommon.h	2019-01-11 23:25:36.000000000 -0500
@@ -14,26 +14,7 @@
    #define SYNCSERVICES_EXTERN extern
 #endif
 
-#if TARGET_OS_WIN32
-   #if BUILDING_SYNC_SERVICES
-      #define SYNCSERVICES_EXPORT SYNCSERVICES_EXTERN __declspec(dllexport)
-   #else
-      #define SYNCSERVICES_EXPORT SYNCSERVICES_EXTERN __declspec(dllimport)
-   #endif
-
-   #if BUILDING_SYNC_SERVICESUI
-      #define SYNCSERVICESUI_EXPORT SYNCSERVICES_EXTERN __declspec(dllexport)
-   #else
-      #define SYNCSERVICESUI_EXPORT SYNCSERVICES_EXTERN __declspec(dllimport)
-   #endif
-
-   #define SYNCSERVICES_IMPORT SYNCSERVICES_EXTERN __declspec(dllimport)
-   #define SYNCSERVICES_EXPORT_DEFINITION __declspec(dllexport)
-
-   #define SYNCSERVICESUI_IMPORT SYNCSERVICES_EXTERN __declspec(dllimport)
-   #define SYNCSERVICESUI_EXPORT_DEFINITION __declspec(dllexport)
-
-#elif TARGET_OS_MAC
+#if TARGET_OS_MAC
 
    #define SYNCSERVICES_IMPORT SYNCSERVICES_EXTERN
    #define SYNCSERVICES_EXPORT SYNCSERVICES_EXTERN

```