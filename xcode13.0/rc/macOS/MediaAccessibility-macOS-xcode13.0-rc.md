#MediaAccessibility.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h	2021-08-02 01:46:17.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h	2021-03-16 04:44:15.000000000 -0400
@@ -5,9 +5,7 @@
 #include <AvailabilityMacros.h>
 #include <TargetConditionals.h>
 
-#if TARGET_OS_WIN32
-#include <MediaAccessibility/MADefinitionsWindows.h>
-#endif
+
 
 #if defined(__cplusplus)
 #define MA_EXTERN_C_BEGIN extern "C" {
@@ -17,15 +15,9 @@
 #define MA_EXTERN_C_END
 #endif
 
-#if TARGET_OS_WIN32
-#if defined(BUILDING_MA)
-#define MA_VISIBLE __declspec(dllexport)
-#else
-#define MA_VISIBLE __declspec(dllimport)
-#endif
-#else
+
 #define MA_VISIBLE __attribute__((visibility("default")))
-#endif
+
 
 #if defined(__cplusplus)
 #define MA_EXTERN extern "C"
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MediaAccessibility.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MediaAccessibility.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MediaAccessibility.h	2021-08-02 01:46:17.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MediaAccessibility.h	2021-03-16 04:44:15.000000000 -0400
@@ -2,6 +2,7 @@
 #define MediaAccessibility_MediaAccessibility_h
 
 #include <CoreFoundation/CoreFoundation.h>
+#include <QuartzCore/QuartzCore.h>
 
 #include <MediaAccessibility/MADefinitions.h>
 #include <MediaAccessibility/MACaptionAppearance.h>

```