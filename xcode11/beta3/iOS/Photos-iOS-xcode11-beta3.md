#Photos.framework
https://github.com/xamarin/xamarin-macios/pull/6521

``` diff
diff -ruN /tmp/92554-22398/Photos.framework/Headers/PHImageManager.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h
--- /tmp/92554-22398/Photos.framework/Headers/PHImageManager.h	2019-07-02 15:16:17.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2019-06-28 09:39:15.000000000 -0400
@@ -14,9 +14,7 @@
 @class PHAsset;
 @class PHLivePhoto;
 
-#ifdef __cplusplus
 typedef NS_ENUM(NSInteger, UIImageOrientation);
-#endif
 
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(ios(8), tvos(10))
@@ -155,11 +153,7 @@
       If PHImageRequestOptionsVersionCurrent is requested and the asset has adjustments then the largest rendered image data is returned. In all other cases then the original image data is returned.
  @param resultHandler A block that is called exactly once either synchronously on the current thread or asynchronously on the main thread depending on the synchronous option specified in the PHImageRequestOptions options parameter (deliveryMode is ignored).
  */
-#ifdef __cplusplus
 - (PHImageRequestID)requestImageDataForAsset:(PHAsset *)asset options:(nullable PHImageRequestOptions *)options resultHandler:(void (^)(NSData *_Nullable imageData, NSString *_Nullable dataUTI, UIImageOrientation orientation, NSDictionary *_Nullable info))resultHandler API_DEPRECATED_WITH_REPLACEMENT("-requestImageDataAndOrientationForAsset:options:resultHandler:", ios(8, 13), tvos(8, 13)) API_UNAVAILABLE(macos);
-#else
-- (PHImageRequestID)requestImageDataForAsset:(PHAsset *)asset options:(nullable PHImageRequestOptions *)options resultHandler:(void (^)(NSData *_Nullable imageData, NSString *_Nullable dataUTI, NSInteger/*UIImageOrientation*/ orientation, NSDictionary *_Nullable info))resultHandler API_DEPRECATED_WITH_REPLACEMENT("-requestImageDataAndOrientationForAsset:options:resultHandler:", ios(8, 13), tvos(8, 13)) API_UNAVAILABLE(macos);
-#endif
 
 /**
  @abstract Request largest represented image as data bytes and EXIF orientation for the specified asset.

```