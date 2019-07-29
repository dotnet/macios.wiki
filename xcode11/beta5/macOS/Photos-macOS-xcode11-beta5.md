#Photos.framework

``` diff
diff -ruN /tmp/16603-10181/Photos.framework/Headers/PHAsset.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h
--- /tmp/16603-10181/Photos.framework/Headers/PHAsset.h	2019-07-29 14:47:28.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h	2019-07-25 17:55:34.000000000 -0400
@@ -68,7 +68,7 @@
 + (PHFetchResult<PHAsset *> *)fetchAssetsWithMediaType:(PHAssetMediaType)mediaType options:(nullable PHFetchOptions *)options API_AVAILABLE(macos(10.15));
 
 // assetURLs are URLs retrieved from ALAsset's ALAssetPropertyAssetURL
-+ (PHFetchResult<PHAsset *> *)fetchAssetsWithALAssetURLs:(NSArray<NSURL *> *)assetURLs options:(nullable PHFetchOptions *)options API_DEPRECATED("Will be removed in a future release", ios(8, 11), tvos(8, 11)) API_UNAVAILABLE(uikitformac, macos);
++ (PHFetchResult<PHAsset *> *)fetchAssetsWithALAssetURLs:(NSArray<NSURL *> *)assetURLs options:(nullable PHFetchOptions *)options API_DEPRECATED("Will be removed in a future release", ios(8, 11), tvos(8, 11)) API_UNAVAILABLE(macCatalyst, macos);
 
 @end
 
diff -ruN /tmp/16603-10181/Photos.framework/Headers/PHCloudIdentifier.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCloudIdentifier.h
--- /tmp/16603-10181/Photos.framework/Headers/PHCloudIdentifier.h	2019-07-29 14:47:27.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHCloudIdentifier.h	2019-07-25 17:55:34.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(macos(10.13))
 
-API_UNAVAILABLE_BEGIN(ios, tvos, uikitformac)
+API_UNAVAILABLE_BEGIN(ios, tvos, macCatalyst)
 
 
 OS_EXPORT
diff -ruN /tmp/16603-10181/Photos.framework/Headers/PHImageManager.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h
--- /tmp/16603-10181/Photos.framework/Headers/PHImageManager.h	2019-07-29 14:47:28.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2019-07-25 17:55:34.000000000 -0400
@@ -10,7 +10,7 @@
 #import <Photos/PhotosTypes.h>
 #import <ImageIO/CGImageProperties.h>
 
-#if TARGET_OS_IPHONE || TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
 @class UIImage;
 #else
 @class NSImage;
@@ -148,7 +148,7 @@
  @param resultHandler A block that is called one or more times either synchronously on the current thread or asynchronously on the main thread depending on the options specified in the PHImageRequestOptions options parameter.
  @return A numeric identifier for the request. If you need to cancel the request before it completes, pass this identifier to the cancelImageRequest: method.
  */
-#if TARGET_OS_IPHONE || TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
 - (PHImageRequestID)requestImageForAsset:(PHAsset *)asset targetSize:(CGSize)targetSize contentMode:(PHImageContentMode)contentMode options:(nullable PHImageRequestOptions *)options resultHandler:(void (^)(UIImage *_Nullable result, NSDictionary *_Nullable info))resultHandler;
 #else
 - (PHImageRequestID)requestImageForAsset:(PHAsset *)asset targetSize:(CGSize)targetSize contentMode:(PHImageContentMode)contentMode options:(nullable PHImageRequestOptions *)options resultHandler:(void (^)(NSImage *_Nullable result, NSDictionary *_Nullable info))resultHandler;
diff -ruN /tmp/16603-10181/Photos.framework/Headers/PHLivePhotoEditingContext.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHLivePhotoEditingContext.h
--- /tmp/16603-10181/Photos.framework/Headers/PHLivePhotoEditingContext.h	2019-07-29 14:47:28.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHLivePhotoEditingContext.h	2019-07-25 17:55:34.000000000 -0400
@@ -119,13 +119,13 @@
 // ------------------------------------------------------------------------
 
 /// The error domain for all Live Photo Editing errors (Deprecated).
-extern NSString * const PHLivePhotoEditingErrorDomain API_DEPRECATED_WITH_REPLACEMENT("PHPhotosErrorDomain", macos(10.12, 10.15)) API_UNAVAILABLE(ios, tvos, uikitformac);
+extern NSString * const PHLivePhotoEditingErrorDomain API_DEPRECATED_WITH_REPLACEMENT("PHPhotosErrorDomain", macos(10.12, 10.15)) API_UNAVAILABLE(ios, tvos, macCatalyst);
 
 /// Error code for Live Photo Editing errors (Deprecated)
 typedef NS_ENUM(NSInteger, PHLivePhotoEditingErrorCode) {
     PHLivePhotoEditingErrorCodeUnknown API_DEPRECATED_WITH_REPLACEMENT("PHPhotosErrorInvalid", macos(10.12, 10.15)),
     PHLivePhotoEditingErrorCodeAborted API_DEPRECATED_WITH_REPLACEMENT("PHPhotosErrorUserCancelled", macos(10.12, 10.15)),
-} API_UNAVAILABLE(ios, tvos, uikitformac);
+} API_UNAVAILABLE(ios, tvos, macCatalyst);
 
 API_AVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/16603-10181/Photos.framework/Headers/PHProject.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h
--- /tmp/16603-10181/Photos.framework/Headers/PHProject.h	2019-07-29 14:47:28.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h	2019-07-25 17:55:34.000000000 -0400
@@ -11,7 +11,7 @@
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(macos(10.13))
 
-API_UNAVAILABLE_BEGIN(ios, tvos, uikitformac)
+API_UNAVAILABLE_BEGIN(ios, tvos, macCatalyst)
 
 
 OS_EXPORT
diff -ruN /tmp/16603-10181/Photos.framework/Headers/PHProjectChangeRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h
--- /tmp/16603-10181/Photos.framework/Headers/PHProjectChangeRequest.h	2019-07-29 14:47:28.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h	2019-07-25 17:55:34.000000000 -0400
@@ -15,7 +15,7 @@
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(macos(10.13))
 
-API_UNAVAILABLE_BEGIN(ios, tvos, uikitformac)
+API_UNAVAILABLE_BEGIN(ios, tvos, macCatalyst)
 
 
 OS_EXPORT
@@ -37,7 +37,7 @@
  Sets the key asset representing the project.
  Deprecated in macOS 10.14, please use -[PHProjectChangeRequest setProjectPreviewImage:] to provide a rendered preview instead.
  */
-- (void)setKeyAsset:(nullable PHAsset *)keyAsset API_DEPRECATED_WITH_REPLACEMENT("-setProjectPreviewImage:", macos(10.13, 10.14)) API_UNAVAILABLE(ios, uikitformac, tvos);
+- (void)setKeyAsset:(nullable PHAsset *)keyAsset API_DEPRECATED_WITH_REPLACEMENT("-setProjectPreviewImage:", macos(10.13, 10.14)) API_UNAVAILABLE(ios, macCatalyst, tvos);
 
 /**
  Use this method to update the project preview visible in Photos.

```