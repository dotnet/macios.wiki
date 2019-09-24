#Photos.framework

``` diff
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2019-08-13 03:24:19.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2019-09-19 11:07:33.000000000 -0400
@@ -14,6 +14,10 @@
 @class PHAsset;
 @class PHLivePhoto;
 
+#if defined(__cplusplus) && __cplusplus < 201103L
+#error "Photos requires C++11 or later"
+#endif
+
 typedef NS_ENUM(NSInteger, UIImageOrientation);
 
 NS_ASSUME_NONNULL_BEGIN

```