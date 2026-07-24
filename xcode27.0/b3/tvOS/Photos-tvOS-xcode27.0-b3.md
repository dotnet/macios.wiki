#Photos.framework
https://github.com/dotnet/macios/pull/26283

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h	2026-06-16 02:50:48
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h	2026-07-01 00:34:48
@@ -16,8 +16,8 @@
 @class UTType;
 @class PHFetchOptions;
 @class PHAssetCollection;
+@class PHAssetExtendedMetadata;
 
-
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE_BEGIN(macos(10.13), ios(8), tvos(10))
 
@@ -30,6 +30,16 @@
 // Playback style describes how the asset should be presented to the user (regardless of the backing media for that asset).  Use this value to choose the type of view and the appropriate APIs on the PHImageManager to display this asset
 @property (nonatomic, assign, readonly) PHAssetPlaybackStyle playbackStyle API_AVAILABLE(macos(10.15), ios(11), tvos(11));
 
+/// The Live Photo playback variation for the asset.
+///
+/// Use this value to determine whether a Live Photo plays back as a Long Exposure, Mirror (Bounce), or
+/// Autoloop (Loop):
+/// - `PHAssetPlaybackVariationNone`: the asset is not a Live Photo, or uses the default Live Photo presentation.
+/// - `PHAssetPlaybackVariationAutoloop`: the Live Photo plays back as a Loop.
+/// - `PHAssetPlaybackVariationMirror`: the Live Photo plays back as a Bounce.
+/// - `PHAssetPlaybackVariationLongExposure`: the Live Photo plays back as a Long Exposure.
+@property (nonatomic, assign, readonly) PHAssetPlaybackVariation playbackVariation API_AVAILABLE(macos(10.15), ios(11), tvos(11));
+
 @property (nonatomic, assign, readonly) PHAssetMediaType mediaType;
 @property (nonatomic, assign, readonly) PHAssetMediaSubtype mediaSubtypes;
 
@@ -73,9 +83,19 @@
 // only applies to adjusted assets
 @property (nonatomic, copy, readonly, nullable) NSString *adjustmentFormatIdentifier API_AVAILABLE(macos(12), ios(15), tvos(15));
 
+/// The original resource used as the basis for rendering this asset's derivatives.
+///
+/// This value is only meaningful for assets that have a RAW alternate, such as
+/// RAW+JPEG assets, where it indicates whether the RAW or the compressed resource
+/// serves as the unadjusted base. For all other assets the value is
+/// ``PHOriginalResourceChoice/PHOriginalResourceChoiceCompressed``.
 @property (nonatomic, assign, readonly) PHOriginalResourceChoice originalResourceChoice API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
-
+/// An accessor to other asset properties.
+///
+/// By default these properties are fetched on demand. They can be prefetched by
+/// toggling `PHFetchOptions.prefetchAssetExtendedMetadata`.
+@property (strong, readonly) PHAssetExtendedMetadata *extendedMetadata API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
 @property (nonatomic, assign, readonly) PHAssetAdjustmentsState adjustmentsState API_AVAILABLE(macos(15), ios(18), tvos(18), visionos(2));
 
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetChangeRequest.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetChangeRequest.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetChangeRequest.h	2026-06-15 23:56:54
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetChangeRequest.h	2026-07-01 00:44:58
@@ -37,8 +37,10 @@
 // The rating for this asset
 @property (nonatomic, assign, readwrite) PHAssetRating rating API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
+/// An asset description to change to.
+/// Set to nil or an empty string to clear the caption.
+@property (nonatomic, copy, readwrite, nullable) NSString *caption API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27));
 
-
 #pragma mark - Deleting Assets
 
 + (void)deleteAssets:(id<NSFastEnumeration>)assets;
@@ -62,19 +64,28 @@
 /// Applies to Live Photos only.
 - (void)setLivePhotoVideoPlaybackEnabled:(BOOL)enabled API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
+/// Add or remove a keyword associated with this asset
+/// Adding a keyword that is already associated (or removing a keyword that is not) will be silently ignored
+- (void)addKeyword:(NSString *)keyword API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
+- (void)removeKeyword:(NSString *)keyword API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
-
 #pragma mark - Editing Asset Contents
 
 @property (nonatomic, strong, readwrite, nullable) PHContentEditingOutput *contentEditingOutput;
 
+// Reverts the asset's content to its original camera-captured state, preserving any adjustments applied by the camera pipeline at capture time (e.g. Portrait bokeh, Night mode). User edits are removed.
 // Reverting requires that all original resources are downloaded to the device first and this must be performed manually by the client if the original resources aren't already local.
 // Use PHAssetResourceManager to ensure that original asset content is downloaded to the current device before making this request.
 - (void)revertAssetContentToOriginal;
 
-// The following applies to RAW+JPEG assets only.
-// In addition to reverting all adjustments,
-// this sets either the RAW (Raw) or JPEG (Compressed) as the source for renders.
+/// Reverts the asset's content to its original, choosing which original resource to use as the unadjusted base for all renders.
+///
+/// In addition to reverting all adjustments, this selects either the RAW
+/// (``PHOriginalResourceChoice/PHOriginalResourceChoiceRaw``) or the compressed
+/// (``PHOriginalResourceChoice/PHOriginalResourceChoiceCompressed``) resource as the source for all renders.
+/// This applies to RAW+JPEG assets only. Using this with other types of assets is not supported.
+///
+/// - Parameter choice: The original resource to use as the unadjusted base after reverting.
 - (void)revertAssetContentToOriginalResourceChoice:(PHOriginalResourceChoice)choice API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
 @end
@@ -95,9 +106,12 @@
 /// Set this value to `true` if you don't want a `displaySizeImage` on the `PHContentEditingInput`. This can give performance wins when the image will not be used.
 @property (nonatomic, assign) BOOL skipsDisplaySizeImage API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
-// If set, content editing input request will be executed as though the asset has the original
-// choice specified here.  Only impacts RAW+JPEG assets.  Only current use case is for
-// switching between R and J for R+J assets.  Setting this for RAW only assets may have unexpected effects.
+/// The original resource to use as the unadjusted base when fulfilling the request.
+///
+/// When set, the content editing input request is fulfilled as though the asset's
+/// original resource choice were the value specified here. This property applies to
+/// RAW+JPEG assets only, and is intended for switching between the RAW and compressed
+/// resource of such an asset. Setting it for an asset that has only a RAW resource is an error.
 @property (nonatomic, assign) PHOriginalResourceChoice originalResourceChoice API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
 @end
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetCreationRequest.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetCreationRequest.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetCreationRequest.h	2026-06-15 23:55:22
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetCreationRequest.h	2026-06-30 00:44:33
@@ -35,7 +35,10 @@
 
 + (instancetype)creationRequestForAsset;
 
-// Allows setting the original resource choice during asset creation. Applies to RAW+JPEG assets only.
+/// The original resource to use as the unadjusted base for rendering derivatives of the new asset.
+///
+/// This property applies to RAW+JPEG assets only, where it selects whether the RAW or the compressed resource serves as the original.
+/// Setting it on assets that have only a single original resource is an error.
 @property (nonatomic, assign, readwrite) PHOriginalResourceChoice originalResourceChoice API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
 // Whether we support a given combination of PHAssetResourceTypes.
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetExtendedMetadata.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetExtendedMetadata.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetExtendedMetadata.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetExtendedMetadata.h	2026-06-30 00:44:33
@@ -0,0 +1,33 @@
+//
+//  PHAssetExtendedMetadata.h
+//  Photos
+//
+//  Copyright (c) 2026 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Photos/PHAsset.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// Represents other asset attributes that are not included when fetching `PHAsset` directly.
+/// 
+/// When `PHAsset.extendedMetadata` is called, these properties are fetched. They can be
+/// prefetched by toggling `PHFetchOptions.prefetchAssetExtendedMetadata` when fetching `PHAsset`.
+API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27))
+OS_EXPORT
+NS_SWIFT_SENDABLE
+@interface PHAssetExtendedMetadata : NSObject
+
+/// The compact description for this asset.
+@property (copy, readonly, nullable) NSString *caption;
+
+/// The original file name of this asset.
+@property (copy, readonly, nullable) NSString *originalFileName;
+
+/// The keywords associated with this asset
+@property (copy, readonly) NSArray<NSString *> *keywords;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h	2026-06-15 23:55:22
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHFetchOptions.h	2026-06-30 00:44:33
@@ -37,6 +37,10 @@
 // Defaults to YES
 @property (nonatomic, assign) BOOL wantsIncrementalChangeDetails;
 
+/// A Boolean value to fetch `PHAssetExtendedMetadata` when the asset is also fetched.
+///
+/// By default `extendedMetadata` is fetched on demand, with the dot accessor. Prefetching will fetch it as part of the `PHAsset` in a single fetch, rather than incurring fetch overhead for each `PHAsset`.
+@property (nonatomic, assign) BOOL prefetchAssetExtendedMetadata API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27));
 
 @end
 
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2026-06-15 23:58:55
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2026-06-30 00:44:33
@@ -96,6 +96,14 @@
 @property (nonatomic, assign, getter=isNetworkAccessAllowed) BOOL networkAccessAllowed;
 @property (nonatomic, copy, nullable) PHAssetImageProgressHandler progressHandler;
 
+/// Request HDR image data if available (such as PQ/HLG formats).
+///
+/// Off by default. For best results, only enable this when you intend to display an HDR experience in
+/// `PHLivePhotoView` — for example, when the view's `preferredImageDynamicRange` is greater than
+/// standard (SDR).
+/// Defaults to `NO`.
+@property (nonatomic) BOOL preferHDR API_AVAILABLE(macos(14), ios(17), tvos(17), visionos(1));
+
 @end
 
 API_AVAILABLE_END // macos(10.15), ios(9.1), tvos(10)
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h	2026-06-15 23:55:20
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h	2026-06-30 00:44:31
@@ -52,5 +52,6 @@
 #import <Photos/PHProjectChangeRequest.h>
 #import <Photos/PHCloudIdentifier.h>
 
+#import <Photos/PHAssetExtendedMetadata.h>
 
 #endif
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2026-06-15 23:56:54
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2026-07-01 00:44:59
@@ -135,6 +135,15 @@
     PHAssetPlaybackStyleVideoLooping    = 5,
 } API_AVAILABLE(macos(10.13), ios(11), tvos(11)) NS_SWIFT_NAME(PHAsset.PlaybackStyle);
 
+// Playback variation describes the Live Photo presentation effect applied to an asset (for example, Long Exposure).
+// This MUST stay in sync with PFMetadataPlaybackVariation (PhotosFormats/PFMetadataDefine.h)
+typedef NS_ENUM(NSInteger, PHAssetPlaybackVariation) {
+    PHAssetPlaybackVariationNone            = 0,   // Default Live Photo presentation.
+    PHAssetPlaybackVariationAutoloop        = 1,   // Loop variation.
+    PHAssetPlaybackVariationMirror          = 2,   // Bounce variation.
+    PHAssetPlaybackVariationLongExposure    = 3,   // Long Exposure variation.
+} API_AVAILABLE(macos(10.15), ios(11), tvos(11)) NS_SWIFT_NAME(PHAsset.PlaybackVariation);
+
 typedef NS_ENUM(NSInteger, PHAssetMediaType) {
     PHAssetMediaTypeUnknown = 0,
     PHAssetMediaTypeImage   = 1,
@@ -169,10 +178,16 @@
     PHAssetBurstSelectionTypeUserPick = (1UL << 1),
 };
 
-// PHOriginalResourceChoice indicates which original resource an adjusted asset was generated from. In practice, this only really affects assets that have a RAW alternate.
+/// This value determines which original resource is used for unadjusted asset derivatives and as the unadjusted resource provided/used for content adjustments.
+///
+/// This choice is only meaningful for assets that have a RAW alternate, such as
+/// RAW+JPEG assets. For all other assets, the asset has a single original resource
+/// and the value is always ``PHOriginalResourceChoiceCompressed``.
 
 typedef NS_ENUM(NSInteger, PHOriginalResourceChoice) {
+    /// The compressed original resource, such as a JPEG or HEIC, is used.
     PHOriginalResourceChoiceCompressed = 0,
+    /// The RAW original resource is used.
     PHOriginalResourceChoiceRaw = 1,
 
 } NS_SWIFT_NAME(PHAsset.OriginalResourceChoice)

```