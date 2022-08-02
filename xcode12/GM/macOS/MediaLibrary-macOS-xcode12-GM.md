#MediaLibrary.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaGroup.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaGroup.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaGroup.h	2020-08-13 13:18:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaGroup.h	2020-08-10 13:41:07.000000000 -0400
@@ -12,7 +12,7 @@
 @class MLMediaObject;
 @class NSImage;
 
-API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.9, 10.15))
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
 
 NS_ASSUME_NONNULL_BEGIN
 @interface MLMediaGroup : NSObject
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaLibrary.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaLibrary.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaLibrary.h	2020-08-13 13:18:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaLibrary.h	2020-08-10 13:41:06.000000000 -0400
@@ -9,7 +9,7 @@
 
 @class MLMediaSource;
 
-API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.9, 10.15))
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
 
 NS_ASSUME_NONNULL_BEGIN
 @interface MLMediaLibrary : NSObject
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaObject.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaObject.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaObject.h	2020-08-13 13:18:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaObject.h	2020-08-10 13:41:06.000000000 -0400
@@ -11,7 +11,7 @@
 @class MLMediaLibrary;
 @class NSImage;
 
-API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.9, 10.15))
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
 
 NS_ASSUME_NONNULL_BEGIN
 @interface MLMediaObject : NSObject
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaSource.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaSource.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaSource.h	2020-08-13 13:18:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaSource.h	2020-08-10 13:41:07.000000000 -0400
@@ -12,7 +12,7 @@
 @class MLMediaGroup;
 @class MLMediaObject;
 
-API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.9, 10.15))
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
 
 NS_ASSUME_NONNULL_BEGIN
 @interface MLMediaSource : NSObject
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h	2020-08-13 13:18:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h	2020-08-10 13:41:07.000000000 -0400
@@ -5,7 +5,7 @@
 //  Copyright (c) 2012-2015 Apple Inc. All rights reserved.
 //
 
-API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.9, 10.15))
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
 
 typedef NS_OPTIONS(NSUInteger, MLMediaSourceType)
 {
@@ -34,49 +34,49 @@
 extern NSString* const MLiTunesPlaylistTypeIdentifier;
 extern NSString* const MLiTunesPurchasedPlaylistTypeIdentifier;
 extern NSString* const MLiTunesPodcastPlaylistTypeIdentifier;
-extern NSString* const MLiTunesVideoPlaylistTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
+extern NSString* const MLiTunesVideoPlaylistTypeIdentifier NS_AVAILABLE_MAC(10_10);
 extern NSString* const MLiTunesSmartPlaylistTypeIdentifier;
 extern NSString* const MLiTunesFolderPlaylistTypeIdentifier;
 extern NSString* const MLiTunesMoviesPlaylistTypeIdentifier;
 extern NSString* const MLiTunesTVShowsPlaylistTypeIdentifier;
 extern NSString* const MLiTunesAudioBooksPlaylistTypeIdentifier;
 extern NSString* const MLiTunesMusicPlaylistTypeIdentifier;
-extern NSString* const MLiTunesMusicVideosPlaylistTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
+extern NSString* const MLiTunesMusicVideosPlaylistTypeIdentifier NS_AVAILABLE_MAC(10_10);
 extern NSString* const MLiTunesGeniusPlaylistTypeIdentifier;
 extern NSString* const MLiTunesSavedGeniusPlaylistTypeIdentifier;
 extern NSString* const MLiTunesiTunesUPlaylistTypeIdentifier;
 
 // Photos
-extern NSString* const MLPhotosRootGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosSharedGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosAlbumsGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosAlbumTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosFolderTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosSmartAlbumTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosPublishedAlbumTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
+extern NSString* const MLPhotosRootGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosSharedGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosAlbumsGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosFolderTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosSmartAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosPublishedAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10);
 extern NSString* const MLPhotosAllMomentsGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
 extern NSString* const MLPhotosMomentGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
 extern NSString* const MLPhotosAllCollectionsGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
 extern NSString* const MLPhotosCollectionGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
 extern NSString* const MLPhotosAllYearsGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
 extern NSString* const MLPhotosYearGroupTypeIdentifier API_DEPRECATED("No longer supported", macos(10.10, 10.15));
-extern NSString* const MLPhotosLastImportGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosMyPhotoStreamTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosSharedPhotoStreamTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosFavoritesGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosFrontCameraGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.11, 10.15));
-extern NSString* const MLPhotosLivePhotosGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.13, 10.15));
-extern NSString* const MLPhotosLongExposureGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.13, 10.15));
-extern NSString* const MLPhotosAnimatedGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.13, 10.15));
-extern NSString* const MLPhotosPanoramasGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosVideosGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10, 10.15));
-extern NSString* const MLPhotosSloMoGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10.3, 10.15));
-extern NSString* const MLPhotosDepthEffectGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.12.1, 10.15));
-extern NSString* const MLPhotosTimelapseGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10.3, 10.15));
-extern NSString* const MLPhotosBurstGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10.3, 10.15));
-extern NSString* const MLPhotosScreenshotGroupTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.11, 10.15));
-extern NSString* const MLPhotosFacesAlbumTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10.3, 10.15));
-extern NSString* const MLPhotosAllPhotosAlbumTypeIdentifier API_DEPRECATED("MediaLibrary.framework will be removed in a future OS version. Use Photos.framework or iTunesLibrary.framework instead.", macos(10.10.3, 10.15));
+extern NSString* const MLPhotosLastImportGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosMyPhotoStreamTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosSharedPhotoStreamTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosFavoritesGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosFrontCameraGroupTypeIdentifier NS_AVAILABLE_MAC(10_11);
+extern NSString* const MLPhotosLivePhotosGroupTypeIdentifier NS_AVAILABLE_MAC(10_13);
+extern NSString* const MLPhotosLongExposureGroupTypeIdentifier NS_AVAILABLE_MAC(10_13);
+extern NSString* const MLPhotosAnimatedGroupTypeIdentifier NS_AVAILABLE_MAC(10_13);
+extern NSString* const MLPhotosPanoramasGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosVideosGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosSloMoGroupTypeIdentifier NS_AVAILABLE_MAC(10_10_3);
+extern NSString* const MLPhotosDepthEffectGroupTypeIdentifier NS_AVAILABLE_MAC(10_12_1);
+extern NSString* const MLPhotosTimelapseGroupTypeIdentifier NS_AVAILABLE_MAC(10_10_3);
+extern NSString* const MLPhotosBurstGroupTypeIdentifier NS_AVAILABLE_MAC(10_10_3);
+extern NSString* const MLPhotosScreenshotGroupTypeIdentifier NS_AVAILABLE_MAC(10_11);
+extern NSString* const MLPhotosFacesAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10_3);
+extern NSString* const MLPhotosAllPhotosAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10_3);
 
 // iPhoto
 extern NSString* const MLiPhotoRootGroupTypeIdentifier;

```