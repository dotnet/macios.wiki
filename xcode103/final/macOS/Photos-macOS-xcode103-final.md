#Photos.framework

``` diff
diff -ruN /tmp/28951-8561/Photos.framework/Headers/PHAsset.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h
--- /tmp/28951-8561/Photos.framework/Headers/PHAsset.h	2019-07-22 14:17:04.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h	2019-06-24 00:09:53.000000000 -0500
@@ -43,7 +43,7 @@
 
 @property (nonatomic, assign, readonly, getter=isFavorite) BOOL favorite;
 
-@property (nonatomic, assign, readonly) PHAssetSourceType sourceType API_AVAILABLE(macos(10.13), ios(9.0));
+@property (nonatomic, assign, readonly) PHAssetSourceType sourceType NS_AVAILABLE(10_13, 9_0);
 
 #pragma mark - Fetching assets
 
diff -ruN /tmp/28951-8561/Photos.framework/Headers/PHContentEditingInput.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHContentEditingInput.h
--- /tmp/28951-8561/Photos.framework/Headers/PHContentEditingInput.h	2019-07-22 14:17:04.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHContentEditingInput.h	2019-06-24 00:09:53.000000000 -0500
@@ -35,10 +35,10 @@
 
 // Input video:
 @property (readonly, strong, nullable) AVAsset *avAsset NS_DEPRECATED_IOS(8_0, 9_0);
-@property (readonly, strong, nullable) AVAsset *audiovisualAsset API_AVAILABLE(macos(10.11), ios(9.0));
+@property (readonly, strong, nullable) AVAsset *audiovisualAsset NS_AVAILABLE(10_11, 9_0);
 
 // Input Live Photo:
-@property (readonly, strong, nullable) PHLivePhoto *livePhoto API_AVAILABLE(macos(10.12), ios(10.0));
+@property (readonly, strong, nullable) PHLivePhoto *livePhoto NS_AVAILABLE(10_12, 10_0);
 
 @end
 
diff -ruN /tmp/28951-8561/Photos.framework/Headers/PHFetchOptions.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h
--- /tmp/28951-8561/Photos.framework/Headers/PHFetchOptions.h	2019-07-22 14:17:04.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h	2019-06-24 00:09:53.000000000 -0500
@@ -23,10 +23,10 @@
 
 // The asset source types included in the fetch results.  Defaults to PHAssetSourceTypeNone.
 // If set to PHAssetSourceTypeNone the asset source types included in the fetch results are inferred from the type of query performed (see PHAsset fetchAssetsWithOptions:)
-@property (nonatomic, assign) PHAssetSourceType includeAssetSourceTypes API_AVAILABLE(macos(10.13), ios(9.0));
+@property (nonatomic, assign) PHAssetSourceType includeAssetSourceTypes NS_AVAILABLE(10_13, 9_0);
 
 // Limits the maximum number of objects returned in the fetch result, a value of 0 means no limit.  Defaults to 0.
-@property (nonatomic, assign, readwrite) NSUInteger fetchLimit API_AVAILABLE(macos(10.13), ios(9.0));
+@property (nonatomic, assign, readwrite) NSUInteger fetchLimit NS_AVAILABLE(10_13, 9_0);
 
 // Whether the owner of this object is interested in incremental change details for the results of this fetch (see PHChange)
 // Defaults to YES
diff -ruN /tmp/28951-8561/Photos.framework/Headers/PHImageManager.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h
--- /tmp/28951-8561/Photos.framework/Headers/PHImageManager.h	2019-07-22 14:17:04.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2019-06-24 00:09:53.000000000 -0500
@@ -18,22 +18,22 @@
     PHImageRequestOptionsVersionCurrent = 0, // version with edits (aka adjustments) rendered or unadjusted version if there is no edits
     PHImageRequestOptionsVersionUnadjusted, // original version without any adjustments
     PHImageRequestOptionsVersionOriginal // original version, in the case of a combined format the highest fidelity format will be returned (e.g. RAW for a RAW+JPG source image)
-} API_AVAILABLE(macos(10.13), ios(8.0));
+} NS_ENUM_AVAILABLE(10_13, 8_0);
 
 typedef NS_ENUM(NSInteger, PHImageRequestOptionsDeliveryMode) {
     PHImageRequestOptionsDeliveryModeOpportunistic = 0, // client may get several image results when the call is asynchronous or will get one result when the call is synchronous
     PHImageRequestOptionsDeliveryModeHighQualityFormat = 1, // client will get one result only and it will be as asked or better than asked (sync requests are automatically processed this way regardless of the specified mode)
     PHImageRequestOptionsDeliveryModeFastFormat = 2 // client will get one result only and it may be degraded
-} API_AVAILABLE(macos(10.13), ios(8.0));
+} NS_ENUM_AVAILABLE(10_13, 8_0);
 
 typedef NS_ENUM(NSInteger, PHImageRequestOptionsResizeMode) {
     PHImageRequestOptionsResizeModeNone = 0, // no resize
     PHImageRequestOptionsResizeModeFast, // use targetSize as a hint for optimal decoding when the source image is a compressed format (i.e. subsampling), the delivered image may be larger than targetSize
     PHImageRequestOptionsResizeModeExact, // same as above but also guarantees the delivered image is exactly targetSize (must be set when a normalizedCropRect is specified)
-} API_AVAILABLE(macos(10.13), ios(8.0));
+} NS_ENUM_AVAILABLE(10_13, 8_0);
 
 // Progress handler, called in an arbitrary serial queue. Only called when the data is not available locally and is retrieved from iCloud.
-typedef void (^PHAssetImageProgressHandler)(double progress, NSError *__nullable error, BOOL *stop, NSDictionary *__nullable info) API_AVAILABLE(macos(10.13), ios(8.0));
+typedef void (^PHAssetImageProgressHandler)(double progress, NSError *__nullable error, BOOL *stop, NSDictionary *__nullable info) NS_AVAILABLE(10_13, 8_0);
 
 NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHImageRequestOptions : NSObject <NSCopying>
 
@@ -50,18 +50,18 @@
 #pragma mark - PHImageManager - Fetching
 
 // Uniquely identify a cancellable async request
-typedef int32_t PHImageRequestID API_AVAILABLE(macos(10.13), ios(8.0));
+typedef int32_t PHImageRequestID NS_AVAILABLE(10_13, 8_0);
 static const PHImageRequestID PHInvalidImageRequestID = 0;
 
 // Size to pass when requesting the original image or the largest rendered image available (resizeMode will be ignored)
-extern CGSize const PHImageManagerMaximumSize API_AVAILABLE(macos(10.13), ios(8.0));
+extern CGSize const PHImageManagerMaximumSize NS_AVAILABLE(10_13, 8_0);
 
 // Result's handler info dictionary keys
-extern NSString *const PHImageResultIsInCloudKey API_AVAILABLE(macos(10.13), ios(8.0)); // key (NSNumber): result is in iCloud, meaning a new request will need to get issued (with networkAccessAllowed set) to get the result
-extern NSString *const PHImageResultIsDegradedKey API_AVAILABLE(macos(10.13), ios(8.0)); // key (NSNumber): result  is a degraded image (only with async requests), meaning other images will be sent unless the request is cancelled in the meanwhile (note that the other request may fail if, for example, data is not available locally and networkAccessAllowed was not specified)
-extern NSString *const PHImageResultRequestIDKey API_AVAILABLE(macos(10.13), ios(8.0)); // key (NSNumber): Request ID of the request for this result
-extern NSString *const PHImageCancelledKey API_AVAILABLE(macos(10.13), ios(8.0)); // key (NSNumber): result is not available because the request was cancelled
-extern NSString *const PHImageErrorKey API_AVAILABLE(macos(10.13), ios(8.0)); // key (NSError): NSFileManager or iCloud Photos errors
+extern NSString *const PHImageResultIsInCloudKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): result is in iCloud, meaning a new request will need to get issued (with networkAccessAllowed set) to get the result
+extern NSString *const PHImageResultIsDegradedKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): result  is a degraded image (only with async requests), meaning other images will be sent unless the request is cancelled in the meanwhile (note that the other request may fail if, for example, data is not available locally and networkAccessAllowed was not specified)
+extern NSString *const PHImageResultRequestIDKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): Request ID of the request for this result
+extern NSString *const PHImageCancelledKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): result is not available because the request was cancelled
+extern NSString *const PHImageErrorKey NS_AVAILABLE(10_13, 8_0); // key (NSError): NSFileManager or iCloud Photos errors
 
 
 NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHImageManager : NSObject
diff -ruN /tmp/28951-8561/Photos.framework/Headers/PHLivePhotoEditingContext.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHLivePhotoEditingContext.h
--- /tmp/28951-8561/Photos.framework/Headers/PHLivePhotoEditingContext.h	2019-07-22 14:17:04.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHLivePhotoEditingContext.h	2019-06-24 00:09:53.000000000 -0500
@@ -80,7 +80,7 @@
     
     /// Indicate a video frame
     PHLivePhotoFrameTypeVideo,
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_ENUM_AVAILABLE(10_12, 10_0);
 
 /// Protocol that describes a single frame of a live photo
 NS_CLASS_AVAILABLE(10_12, 10_0) @protocol PHLivePhotoFrame <NSObject>
@@ -107,20 +107,20 @@
 /// If set to NO (the default) the live photo will always be rendered before playback
 /// If set to YES, the editing context might still choose to render first for performance reasons
 /// This option is ignored by the saveLivePhotoToOutput method
-extern PHLivePhotoEditingOption PHLivePhotoShouldRenderAtPlaybackTime API_AVAILABLE(macos(10.12), ios(10.0));
+extern PHLivePhotoEditingOption PHLivePhotoShouldRenderAtPlaybackTime NS_AVAILABLE(10_12, 10_0);
 
 // ------------------------------------------------------------------------
 // Errors
 // ------------------------------------------------------------------------
 
 /// The error domain for all Live Photo Editing errors
-extern NSString * const PHLivePhotoEditingErrorDomain API_AVAILABLE(macos(10.12), ios(10.0));
+extern NSString * const PHLivePhotoEditingErrorDomain NS_AVAILABLE(10_12, 10_0);
 
 /// Error code for Live Photo Editing errors
 typedef NS_ENUM(NSInteger, PHLivePhotoEditingErrorCode)
 {
     PHLivePhotoEditingErrorCodeUnknown,
     PHLivePhotoEditingErrorCodeAborted,
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_AVAILABLE(10_12, 10_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/28951-8561/Photos.framework/Headers/PHPhotoLibrary.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHPhotoLibrary.h
--- /tmp/28951-8561/Photos.framework/Headers/PHPhotoLibrary.h	2019-07-22 14:17:04.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHPhotoLibrary.h	2019-06-24 00:09:53.000000000 -0500
@@ -18,7 +18,7 @@
     //   such as parental controls being in place.
     PHAuthorizationStatusDenied,            // User has explicitly denied this application access to photos data.
     PHAuthorizationStatusAuthorized         // User has authorized this application to access photos data.
-} API_AVAILABLE(macos(10.13), ios(8.0));
+} NS_AVAILABLE(10_13, 8_0);
 
 
 NS_CLASS_AVAILABLE(10_13, 8_0) @protocol PHPhotoLibraryChangeObserver <NSObject>
diff -ruN /tmp/28951-8561/Photos.framework/Headers/PhotosTypes.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h
--- /tmp/28951-8561/Photos.framework/Headers/PhotosTypes.h	2019-07-22 14:17:04.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2019-06-24 00:09:54.000000000 -0500
@@ -16,13 +16,13 @@
     PHImageContentModeAspectFit = 0,
     PHImageContentModeAspectFill = 1,
     PHImageContentModeDefault = PHImageContentModeAspectFit
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_ENUM_AVAILABLE(10_11, 8_0);
 
 typedef NS_ENUM(NSInteger, PHCollectionListType) {
     PHCollectionListTypeMomentList    = 1,
     PHCollectionListTypeFolder        = 2,
     PHCollectionListTypeSmartFolder   = 3,
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_ENUM_AVAILABLE(10_11, 8_0);
 
 typedef NS_ENUM(NSInteger, PHCollectionListSubtype) {
     
@@ -39,7 +39,7 @@
     
     // Used for fetching if you don't care about the exact subtype
     PHCollectionListSubtypeAny = NSIntegerMax
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_ENUM_AVAILABLE(10_11, 8_0);
 
 #pragma mark - PHCollection types
 
@@ -51,7 +51,7 @@
     PHCollectionEditOperationRearrangeContent = 5, // Change the order of things
     PHCollectionEditOperationDelete           = 6, // Deleting of the container, not the content
     PHCollectionEditOperationRename           = 7, // Renaming of the container, not the content
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_AVAILABLE(10_11, 8_0);
 
 #pragma mark - PHAssetCollection types
 
@@ -59,7 +59,7 @@
     PHAssetCollectionTypeAlbum      = 1,
     PHAssetCollectionTypeSmartAlbum = 2,
     PHAssetCollectionTypeMoment     = 3,
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_ENUM_AVAILABLE(10_11, 8_0);
 
 typedef NS_ENUM(NSInteger, PHAssetCollectionSubtype) {
     
@@ -85,14 +85,14 @@
     PHAssetCollectionSubtypeSmartAlbumBursts     = 207,
     PHAssetCollectionSubtypeSmartAlbumSlomoVideos = 208,
     PHAssetCollectionSubtypeSmartAlbumUserLibrary = 209,
-    PHAssetCollectionSubtypeSmartAlbumSelfPortraits API_AVAILABLE(macos(10.11), ios(9.0)) = 210,
-    PHAssetCollectionSubtypeSmartAlbumScreenshots API_AVAILABLE(macos(10.11), ios(9.0)) = 211,
-    PHAssetCollectionSubtypeSmartAlbumDepthEffect API_AVAILABLE(macos(10.13), ios(10.2)) = 212,
-    PHAssetCollectionSubtypeSmartAlbumLivePhotos API_AVAILABLE(macos(10.13), ios(10.3)) = 213,
+    PHAssetCollectionSubtypeSmartAlbumSelfPortraits NS_AVAILABLE(10_11, 9_0) = 210,
+    PHAssetCollectionSubtypeSmartAlbumScreenshots NS_AVAILABLE(10_11, 9_0) = 211,
+    PHAssetCollectionSubtypeSmartAlbumDepthEffect NS_AVAILABLE(10_13, 10_2) = 212,
+    PHAssetCollectionSubtypeSmartAlbumLivePhotos NS_AVAILABLE(10_13, 10_3) = 213,
     
     // Used for fetching, if you don't care about the exact subtype
     PHAssetCollectionSubtypeAny = NSIntegerMax
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_ENUM_AVAILABLE(10_11, 8_0);
 
 #pragma mark - PHAsset types
 
@@ -100,7 +100,7 @@
     PHAssetEditOperationDelete     = 1,
     PHAssetEditOperationContent    = 2,
     PHAssetEditOperationProperties = 3,
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_AVAILABLE(10_11, 8_0);
 
 typedef NS_ENUM(NSInteger, PHAssetPlaybackStyle) {
     PHAssetPlaybackStyleUnsupported     = 0,
@@ -109,14 +109,14 @@
     PHAssetPlaybackStyleLivePhoto       = 3,
     PHAssetPlaybackStyleVideo           = 4,
     PHAssetPlaybackStyleVideoLooping    = 5,
-} API_AVAILABLE(macos(10.13), ios(11.0)) NS_SWIFT_NAME(PHAsset.PlaybackStyle);
+} NS_ENUM_AVAILABLE(10_13, 11_0) NS_SWIFT_NAME(PHAsset.PlaybackStyle);
 
 typedef NS_ENUM(NSInteger, PHAssetMediaType) {
     PHAssetMediaTypeUnknown = 0,
     PHAssetMediaTypeImage   = 1,
     PHAssetMediaTypeVideo   = 2,
     PHAssetMediaTypeAudio   = 3,
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_ENUM_AVAILABLE(10_11, 8_0);
 
 typedef NS_OPTIONS(NSUInteger, PHAssetMediaSubtype) {
     PHAssetMediaSubtypeNone               = 0,
@@ -124,28 +124,28 @@
     // Photo subtypes
     PHAssetMediaSubtypePhotoPanorama      = (1UL << 0),
     PHAssetMediaSubtypePhotoHDR           = (1UL << 1),
-    PHAssetMediaSubtypePhotoScreenshot API_AVAILABLE(macos(10.11), ios(9.0)) = (1UL << 2),
-    PHAssetMediaSubtypePhotoLive API_AVAILABLE(macos(10.11), ios(9.1)) = (1UL << 3),
-    PHAssetMediaSubtypePhotoDepthEffect API_AVAILABLE(macos(10.12_2), ios(10.2)) = (1UL << 4),
+    PHAssetMediaSubtypePhotoScreenshot NS_AVAILABLE(10_11, 9_0) = (1UL << 2),
+    PHAssetMediaSubtypePhotoLive NS_AVAILABLE(10_11, 9_1) = (1UL << 3),
+    PHAssetMediaSubtypePhotoDepthEffect NS_AVAILABLE(10_12_2, 10_2) = (1UL << 4),
     
     // Video subtypes
     PHAssetMediaSubtypeVideoStreamed      = (1UL << 16),
     PHAssetMediaSubtypeVideoHighFrameRate = (1UL << 17),
     PHAssetMediaSubtypeVideoTimelapse     = (1UL << 18),
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_AVAILABLE(10_11, 8_0);
 
 typedef NS_OPTIONS(NSUInteger, PHAssetBurstSelectionType) {
     PHAssetBurstSelectionTypeNone     = 0,
     PHAssetBurstSelectionTypeAutoPick = (1UL << 0),
     PHAssetBurstSelectionTypeUserPick = (1UL << 1),
-} API_AVAILABLE(macos(10.11), ios(8.0));
+} NS_AVAILABLE(10_11, 8_0);
 
 typedef NS_OPTIONS(NSUInteger, PHAssetSourceType) {
     PHAssetSourceTypeNone            = 0,
     PHAssetSourceTypeUserLibrary     = (1UL << 0),
     PHAssetSourceTypeCloudShared     = (1UL << 1),
     PHAssetSourceTypeiTunesSynced    = (1UL << 2),
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_AVAILABLE(10_11, 9_0);
 
 typedef NS_ENUM(NSInteger, PHAssetResourceType) {
     PHAssetResourceTypePhoto                                = 1,
@@ -156,7 +156,7 @@
     PHAssetResourceTypeFullSizeVideo                        = 6,
     PHAssetResourceTypeAdjustmentData                       = 7,
     PHAssetResourceTypeAdjustmentBasePhoto                  = 8,
-    PHAssetResourceTypePairedVideo API_AVAILABLE(macos(10.11), ios(9.1))  = 9,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+    PHAssetResourceTypePairedVideo NS_AVAILABLE(10_11,9_1)  = 9,
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 #endif

```