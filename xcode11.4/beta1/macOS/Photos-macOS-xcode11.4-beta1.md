#Photos.framework

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2020-02-03 03:28:45.000000000 -0500
@@ -25,8 +25,7 @@
 typedef NS_ENUM(NSInteger, UIImageOrientation);
 
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE_BEGIN(ios(8), tvos(10))
-API_AVAILABLE_BEGIN(macos(10.13))
+API_AVAILABLE_BEGIN(macos(10.13), ios(8), tvos(10))
 
 #pragma mark - PHImageRequestOptions - Configuration
 
@@ -66,8 +65,8 @@
 
 @end
 
-API_AVAILABLE_END // macos(10.13)
-API_AVAILABLE_BEGIN(macos(10.15))
+API_AVAILABLE_END // macos(10.13), ios(8), tvos(10)
+API_AVAILABLE_BEGIN(macos(10.15), ios(9.1), tvos(10))
 
 #pragma mark -
 OS_EXPORT
@@ -80,6 +79,9 @@
 
 @end
 
+API_AVAILABLE_END // macos(10.15), ios(9.1), tvos(10)
+API_AVAILABLE_BEGIN(ios(8), tvos(10))
+API_AVAILABLE_BEGIN(macos(10.15))
 
 #pragma mark - PHVideoRequestOptions - Configuration
 

```