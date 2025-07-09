#CoreMedia.framework

``` diff
diff -ruN /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h /Applications/Xcode_26.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h
--- /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2025-06-14 08:40:18
+++ /Applications/Xcode_26.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2025-07-01 06:52:25
@@ -319,8 +319,10 @@
 	
 #if COREMEDIA_DECLARE_BRIDGED_TYPES
 #define CM_BRIDGED_TYPE(type)	CF_BRIDGED_TYPE(type)
+#define CM_BRIDGED_MUTABLE_TYPE(type) CF_BRIDGED_MUTABLE_TYPE(type)
 #else
 #define CM_BRIDGED_TYPE(type)
+#define CM_BRIDGED_MUTABLE_TYPE(type)
 #endif
 
 // Marks functions returning a CoreFoundation object that the caller is responsible for releasing. Blocks are Objective-C objects and functions returning them use CM_RETURNS_RETAINED_BLOCK instead.

```