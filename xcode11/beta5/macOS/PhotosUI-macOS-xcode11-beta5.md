#PhotosUI.framework

``` diff
diff -ruN /tmp/16603-10181/PhotosUI.framework/Headers/PHContentEditingController.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h
--- /tmp/16603-10181/PhotosUI.framework/Headers/PHContentEditingController.h	2019-07-29 14:46:57.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h	2019-07-25 17:55:26.000000000 -0400
@@ -10,7 +10,7 @@
 @class NSImage;
 
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE_BEGIN(macos(10.11), ios(8)) API_UNAVAILABLE_BEGIN(uikitformac)
+API_AVAILABLE_BEGIN(macos(10.11), ios(8)) API_UNAVAILABLE_BEGIN(macCatalyst)
 
 @class PHAdjustmentData, PHContentEditingInput, PHContentEditingOutput;
 
diff -ruN /tmp/16603-10181/PhotosUI.framework/Headers/PHEditingExtensionContext.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHEditingExtensionContext.h
--- /tmp/16603-10181/PhotosUI.framework/Headers/PHEditingExtensionContext.h	2019-07-29 14:46:57.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHEditingExtensionContext.h	2019-07-25 17:55:26.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <Foundation/Foundation.h>
 
-OS_EXPORT API_UNAVAILABLE(macos) API_UNAVAILABLE(uikitformac)
+OS_EXPORT API_UNAVAILABLE(macos) API_UNAVAILABLE(macCatalyst)
 @interface PHEditingExtensionContext : NSExtensionContext
 
 @end
diff -ruN /tmp/16603-10181/PhotosUI.framework/Headers/PHProjectInfo.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h
--- /tmp/16603-10181/PhotosUI.framework/Headers/PHProjectInfo.h	2019-07-29 14:46:57.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	2019-07-25 17:55:26.000000000 -0400
@@ -16,7 +16,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_UNAVAILABLE_BEGIN(ios, tvos, uikitformac)
+API_UNAVAILABLE_BEGIN(ios, tvos, macCatalyst)
 
 API_AVAILABLE_BEGIN(macos(10.13))
 

```