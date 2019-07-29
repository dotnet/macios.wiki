#MobileCoreServices.framework

``` diff
diff -ruN /tmp/13627-3954/MobileCoreServices.framework/Headers/UTCoreTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTCoreTypes.h
--- /tmp/13627-3954/MobileCoreServices.framework/Headers/UTCoreTypes.h	2019-07-29 14:46:22.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTCoreTypes.h	2019-07-25 17:47:38.000000000 -0400
@@ -12,7 +12,7 @@
  
  */
 
-#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_UIKITFORMAC)
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_MACCATALYST)
 #import <CoreServices/UTCoreTypes.h>
 #else
 #import <CoreServices/CoreServices.h>
diff -ruN /tmp/13627-3954/MobileCoreServices.framework/Headers/UTType.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTType.h
--- /tmp/13627-3954/MobileCoreServices.framework/Headers/UTType.h	2019-07-29 14:46:22.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTType.h	2019-07-25 17:47:38.000000000 -0400
@@ -12,7 +12,7 @@
  
  */
 
-#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_UIKITFORMAC)
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_MACCATALYST)
 #import <CoreServices/UTType.h>
 #else
 #import <CoreServices/CoreServices.h>

```