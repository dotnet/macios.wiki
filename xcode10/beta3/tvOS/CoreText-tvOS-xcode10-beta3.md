#CoreText.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h	2018-06-14 00:57:11.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h	2018-06-29 12:41:17.000000000 -0400
@@ -22,12 +22,10 @@
 #if defined(CT_BUILDING_CoreText) || TARGET_OS_WIN32
 # define CT_AVAILABLE(...)
 # define CT_UNAVAILABLE(...)
-# define CT_PROHIBITED(...)
 # define CT_DEPRECATED(...)
 #else /* defined(CT_BUILDING_CoreText) || TARGET_OS_WIN32 */
 # define CT_AVAILABLE(...) API_AVAILABLE(__VA_ARGS__)
 # define CT_UNAVAILABLE(...) API_UNAVAILABLE(__VA_ARGS__)
-# define CT_PROHIBITED(...) API_PROHIBITED(__VA_ARGS__)
 # define CT_DEPRECATED(...) API_DEPRECATED(__VA_ARGS__)
 #endif /* defined(CT_BUILDING_CoreText) || TARGET_OS_WIN32 */
 
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.h	2018-06-14 00:57:11.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.h	2018-06-29 12:41:17.000000000 -0400
@@ -71,6 +71,7 @@
 #define kCTVersionNumber10_11 0x00080000
 #define kCTVersionNumber10_12 0x00090000
 #define kCTVersionNumber10_13 0x000A0000
+#define kCTVersionNumber10_14 0x000B0000
 
 CF_EXTERN_C_END
 

```