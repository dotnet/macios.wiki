#MediaAccessibility.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h	2018-10-16 01:39:14.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h	2019-01-22 13:13:34.000000000 -0500
@@ -5,9 +5,7 @@
 #include <AvailabilityMacros.h>
 #include <TargetConditionals.h>
 
-#if TARGET_OS_WIN32
-#include <MediaAccessibility/MADefinitionsWindows.h>
-#endif
+
 
 #if defined(__cplusplus)
 #    define MA_EXTERN_C_BEGIN extern "C" {
@@ -17,15 +15,9 @@
 #    define MA_EXTERN_C_END
 #endif
 
-#if TARGET_OS_WIN32
-#   if defined(BUILDING_MA)
-#       define MA_VISIBLE __declspec(dllexport)
-#   else
-#       define MA_VISIBLE __declspec(dllimport) 
-#   endif
-#else
+
 #   define MA_VISIBLE __attribute__((visibility ("default")))
-#endif
+
 
 #if defined(__cplusplus)
 #   define MA_EXTERN extern "C"

```