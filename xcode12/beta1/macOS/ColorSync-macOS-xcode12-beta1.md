#ColorSync.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h	2020-02-29 03:20:14.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h	2020-06-18 10:50:02.000000000 -0400
@@ -78,6 +78,7 @@
 }
 #endif
 
+
 #define GET_CS_AVAIL_MACRO(_1,_2,NAME,...) NAME
 #define CS_AVAILABLE_STARTING(...) GET_CS_AVAIL_MACRO(__VA_ARGS__, CS_AVAILABLE_STARTING2, CS_AVAILABLE_STARTING1)(__VA_ARGS__)
 #define CS_AVAILABLE_STARTING_IOS(i) API_AVAILABLE(ios(i))
@@ -92,12 +93,13 @@
 #define CS_AVAILABLE_BUT_DEPRECATED4(m0,m1,i0,i1) API_DEPRECATED("No longer supported", macos(m0,m1), ios(i0,i1))
 #define CS_AVAILABLE_BUT_DEPRECATED5(m0,m1,i0,i1,w) API_DEPRECATED(w, macos(m0,m1), ios(i0,i1))
 #define CS_UNAVAILABLE_DESKTOP API_UNAVAILABLE(macos)
-#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos)
+#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
 
 #define CS_UNAVAILABLE_PUBLIC_EMBEDDED CS_UNAVAILABLE_EMBEDDED
 #define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
 #define CS_AVAILABLE_PUBLIC_DESKTOP(_1) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
 
+
 #else /* #if !defined(__swift__) */
 
 #include <CoreFoundation/CoreFoundation.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h	2020-02-29 03:20:14.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h	2020-06-06 07:36:01.000000000 -0400
@@ -106,6 +106,7 @@
                                          const void* src, ColorSyncDataDepth srcDepth,
                                          ColorSyncDataLayout srcLayout, size_t srcBytesPerRow,
                                          __nullable CFDictionaryRef options) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+//   __nullable CFDictionaryRef options) CS_AVAILABLE_BUT_DEPRECATED(10.4, 10.14) CS_UNAVAILABLE_EMBEDDED;
    /*
     *   transform         - transform to be used for converting color
     *   width             - width of the image in pixels

```