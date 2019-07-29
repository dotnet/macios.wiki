#PhotosUI.framework

``` diff
diff -ruN /tmp/13627-3954/PhotosUI.framework/Headers/PHContentEditingController.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h
--- /tmp/13627-3954/PhotosUI.framework/Headers/PHContentEditingController.h	2019-07-29 14:46:21.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHContentEditingController.h	2019-07-25 17:47:34.000000000 -0400
@@ -10,7 +10,7 @@
 #import <UIKit/UIImage.h>
 
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE_BEGIN(macos(10.11), ios(8)) API_UNAVAILABLE_BEGIN(uikitformac)
+API_AVAILABLE_BEGIN(macos(10.11), ios(8)) API_UNAVAILABLE_BEGIN(macCatalyst)
 
 @class PHAdjustmentData, PHContentEditingInput, PHContentEditingOutput;
 
diff -ruN /tmp/13627-3954/PhotosUI.framework/Headers/PHEditingExtensionContext.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHEditingExtensionContext.h
--- /tmp/13627-3954/PhotosUI.framework/Headers/PHEditingExtensionContext.h	2019-07-29 14:46:21.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHEditingExtensionContext.h	2019-07-25 17:47:34.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <Foundation/Foundation.h>
 
-OS_EXPORT API_DEPRECATED("No longer supported. This class will be removed in an upcoming release.", ios(8, 13)) API_UNAVAILABLE(uikitformac)
+OS_EXPORT API_DEPRECATED("No longer supported. This class will be removed in an upcoming release.", ios(8, 13)) API_UNAVAILABLE(macCatalyst)
 @interface PHEditingExtensionContext : NSExtensionContext
 
 @end

```