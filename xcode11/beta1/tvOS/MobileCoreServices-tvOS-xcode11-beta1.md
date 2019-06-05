#MobileCoreServices.framework

``` diff
diff -ruN /tmp/75715-31464/MobileCoreServices.framework/Headers/UTCoreTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTCoreTypes.h
--- /tmp/75715-31464/MobileCoreServices.framework/Headers/UTCoreTypes.h	2019-06-05 16:46:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTCoreTypes.h	2019-06-01 22:41:25.000000000 -0700
@@ -12,7 +12,7 @@
  
  */
 
-#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_UIKITFORMAC)
 #import <CoreServices/UTCoreTypes.h>
 #else
 #import <CoreServices/CoreServices.h>
diff -ruN /tmp/75715-31464/MobileCoreServices.framework/Headers/UTType.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTType.h
--- /tmp/75715-31464/MobileCoreServices.framework/Headers/UTType.h	2019-06-05 16:46:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTType.h	2019-06-01 22:41:25.000000000 -0700
@@ -12,7 +12,7 @@
  
  */
 
-#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_UIKITFORMAC)
 #import <CoreServices/UTType.h>
 #else
 #import <CoreServices/CoreServices.h>

```