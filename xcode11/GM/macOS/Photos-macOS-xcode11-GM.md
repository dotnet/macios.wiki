#Photos.framework

``` diff
diff -ruN /tmp/4000-14591/Photos.framework/Headers/PHAssetChangeRequest.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetChangeRequest.h
--- /tmp/4000-14591/Photos.framework/Headers/PHAssetChangeRequest.h	2019-09-10 16:33:12.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetChangeRequest.h	2019-08-30 02:50:16.000000000 -0400
@@ -11,7 +11,11 @@
 #import <Photos/PHChangeRequest.h>
 #import <Photos/PHContentEditingOutput.h>
 
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
+@class UIImage;
+#else
 @class NSImage;
+#endif
 @class CLLocation;
 @class PHAssetResource;
 @class PHObjectPlaceholder;
@@ -27,7 +31,11 @@
 #pragma mark - Creating Assets
 
 // Basic asset creation. For finer-grained control, see PHAssetCreationRequest.
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
++ (instancetype)creationRequestForAssetFromImage:(UIImage *)image;
+#else
 + (instancetype)creationRequestForAssetFromImage:(NSImage *)image;
+#endif
 + (nullable instancetype)creationRequestForAssetFromImageAtFileURL:(NSURL *)fileURL;
 + (nullable instancetype)creationRequestForAssetFromVideoAtFileURL:(NSURL *)fileURL;
 
diff -ruN /tmp/4000-14591/Photos.framework/Headers/PHContentEditingInput.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHContentEditingInput.h
--- /tmp/4000-14591/Photos.framework/Headers/PHContentEditingInput.h	2019-09-10 16:33:12.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHContentEditingInput.h	2019-08-30 02:50:16.000000000 -0400
@@ -12,7 +12,11 @@
 @class AVAsset;
 @class CLLocation;
 @class PHLivePhoto;
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
+@class UIImage;
+#else
 @class NSImage;
+#endif
 
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(macos(10.11), ios(8), tvos(10))
@@ -34,7 +38,11 @@
 @property (readonly, strong, nullable) PHAdjustmentData *adjustmentData;
 
 // Input image:
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
+@property (readonly, strong, nullable) UIImage *displaySizeImage;
+#else
 @property (readonly, strong, nullable) NSImage *displaySizeImage;
+#endif
 @property (readonly, copy, nullable) NSURL *fullSizeImageURL;
 @property (readonly, assign) int fullSizeImageOrientation; // EXIF value
 
diff -ruN /tmp/4000-14591/Photos.framework/Headers/PHImageManager.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h
--- /tmp/4000-14591/Photos.framework/Headers/PHImageManager.h	2019-09-10 16:33:12.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2019-08-30 02:50:16.000000000 -0400
@@ -18,6 +18,10 @@
 @class PHAsset;
 @class PHLivePhoto;
 
+#if defined(__cplusplus) && __cplusplus < 201103L
+#error "Photos requires C++11 or later"
+#endif
+
 typedef NS_ENUM(NSInteger, UIImageOrientation);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/4000-14591/Photos.framework/Headers/PHLivePhoto.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHLivePhoto.h
--- /tmp/4000-14591/Photos.framework/Headers/PHLivePhoto.h	2019-09-10 16:33:12.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHLivePhoto.h	2019-08-30 02:50:16.000000000 -0400
@@ -7,7 +7,11 @@
 
 #import <Photos/PhotosTypes.h>
 #import <CoreGraphics/CGGeometry.h>
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
+@class UIImage;
+#else
 @class NSImage;
+#endif
 
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(macos(10.15), ios(9.1), tvos(10))
@@ -34,7 +38,11 @@
 /// Requests a Live Photo from the given resource URLs. The result handler will be called multiple times to deliver new PHLivePhoto instances with increasingly more content. If a placeholder image is provided, the result handler will first be invoked synchronously to deliver a live photo containing only the placeholder image. Subsequent invocations of the result handler will occur on the main queue.
 //  The targetSize and contentMode parameters are used to resize the live photo content if needed. If targetSize is equal to CGRectZero, content will not be resized.
 //  When using this method to provide content for a PHLivePhotoView, each live photo instance delivered via the result handler should be passed to -[PHLivePhotoView setLivePhoto:].
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
++ (PHLivePhotoRequestID)requestLivePhotoWithResourceFileURLs:(NSArray<NSURL *> *)fileURLs placeholderImage:(nullable UIImage *)image targetSize:(CGSize)targetSize contentMode:(PHImageContentMode)contentMode resultHandler:(void(^)(PHLivePhoto *_Nullable livePhoto, NSDictionary *info))resultHandler;
+#else
 + (PHLivePhotoRequestID)requestLivePhotoWithResourceFileURLs:(NSArray<NSURL *> *)fileURLs placeholderImage:(nullable NSImage *)image targetSize:(CGSize)targetSize contentMode:(PHImageContentMode)contentMode resultHandler:(void(^)(PHLivePhoto *_Nullable livePhoto, NSDictionary *info))resultHandler;
+#endif
 
 /// Cancels the loading of a PHLivePhoto. The request's completion handler will be called.
 + (void)cancelLivePhotoRequestWithRequestID:(PHLivePhotoRequestID)requestID;
diff -ruN /tmp/4000-14591/Photos.framework/Headers/PHProjectChangeRequest.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h
--- /tmp/4000-14591/Photos.framework/Headers/PHProjectChangeRequest.h	2019-09-10 16:33:12.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h	2019-08-30 02:50:16.000000000 -0400
@@ -8,7 +8,11 @@
 #import <Foundation/Foundation.h>
 #import <Photos/PHChangeRequest.h>
 
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
+@class UIImage;
+#else
 @class NSImage;
+#endif
 @class PHAsset;
 @class PHProject;
 
@@ -48,7 +52,11 @@
  - Whenever the project changes in a way that a new preview is needed.
  @param previewImage A rendered project preview, expected dimensions are 1024x1024.
  */
+#if TARGET_OS_IPHONE || TARGET_OS_MACCATALYST
+- (void)setProjectPreviewImage:(UIImage *)previewImage;
+#else
 - (void)setProjectPreviewImage:(NSImage *)previewImage API_AVAILABLE(macos(10.14));
+#endif
 
 /**
  Removes the specified assets from the project.

```