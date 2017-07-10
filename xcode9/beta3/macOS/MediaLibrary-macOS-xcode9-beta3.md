#MediaLibrary.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h	2017-06-10 21:05:59.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h	2017-06-29 21:33:09.000000000 -0400
@@ -32,49 +32,49 @@
 extern NSString* const MLiTunesPlaylistTypeIdentifier;
 extern NSString* const MLiTunesPurchasedPlaylistTypeIdentifier;
 extern NSString* const MLiTunesPodcastPlaylistTypeIdentifier;
-extern NSString* const MLiTunesVideoPlaylistTypeIdentifier;
+extern NSString* const MLiTunesVideoPlaylistTypeIdentifier NS_AVAILABLE_MAC(10_10);
 extern NSString* const MLiTunesSmartPlaylistTypeIdentifier;
 extern NSString* const MLiTunesFolderPlaylistTypeIdentifier;
 extern NSString* const MLiTunesMoviesPlaylistTypeIdentifier;
 extern NSString* const MLiTunesTVShowsPlaylistTypeIdentifier;
 extern NSString* const MLiTunesAudioBooksPlaylistTypeIdentifier;
 extern NSString* const MLiTunesMusicPlaylistTypeIdentifier;
-extern NSString* const MLiTunesMusicVideosPlaylistTypeIdentifier;
+extern NSString* const MLiTunesMusicVideosPlaylistTypeIdentifier NS_AVAILABLE_MAC(10_10);
 extern NSString* const MLiTunesGeniusPlaylistTypeIdentifier;
 extern NSString* const MLiTunesSavedGeniusPlaylistTypeIdentifier;
 extern NSString* const MLiTunesiTunesUPlaylistTypeIdentifier;
 
 // Photos
-extern NSString* const MLPhotosRootGroupTypeIdentifier;
-extern NSString* const MLPhotosSharedGroupTypeIdentifier;
-extern NSString* const MLPhotosAlbumsGroupTypeIdentifier;
-extern NSString* const MLPhotosAlbumTypeIdentifier;
-extern NSString* const MLPhotosFolderTypeIdentifier;
-extern NSString* const MLPhotosSmartAlbumTypeIdentifier;
-extern NSString* const MLPhotosPublishedAlbumTypeIdentifier;
-extern NSString* const MLPhotosAllMomentsGroupTypeIdentifier;
-extern NSString* const MLPhotosMomentGroupTypeIdentifier;
-extern NSString* const MLPhotosAllCollectionsGroupTypeIdentifier;
-extern NSString* const MLPhotosCollectionGroupTypeIdentifier;
-extern NSString* const MLPhotosAllYearsGroupTypeIdentifier;
-extern NSString* const MLPhotosYearGroupTypeIdentifier;
-extern NSString* const MLPhotosLastImportGroupTypeIdentifier;
-extern NSString* const MLPhotosMyPhotoStreamTypeIdentifier;
-extern NSString* const MLPhotosSharedPhotoStreamTypeIdentifier;
-extern NSString* const MLPhotosFavoritesGroupTypeIdentifier;
-extern NSString* const MLPhotosFrontCameraGroupTypeIdentifier;
+extern NSString* const MLPhotosRootGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosSharedGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosAlbumsGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosFolderTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosSmartAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosPublishedAlbumTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosAllMomentsGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosMomentGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosAllCollectionsGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosCollectionGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosAllYearsGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosYearGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosLastImportGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosMyPhotoStreamTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosSharedPhotoStreamTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosFavoritesGroupTypeIdentifier NS_AVAILABLE_MAC(10_10);
+extern NSString* const MLPhotosFrontCameraGroupTypeIdentifier NS_AVAILABLE_MAC(10_11);
 extern NSString* const MLPhotosLivePhotosGroupTypeIdentifier NS_AVAILABLE_MAC(10_13);
 extern NSString* const MLPhotosLongExposureGroupTypeIdentifier NS_AVAILABLE_MAC(10_13);
 extern NSString* const MLPhotosAnimatedGroupTypeIdentifier NS_AVAILABLE_MAC(10_13);
-extern NSString* const MLPhotosPanoramasGroupTypeIdentifier;
-extern NSString* const MLPhotosVideosGroupTypeIdentifier;
-extern NSString* const MLPhotosSloMoGroupTypeIdentifier;
-extern NSString* const MLPhotosDepthEffectGroupTypeIdentifier;
-extern NSString* const MLPhotosTimelapseGroupTypeIdentifier;
-extern NSString* const MLPhotosBurstGroupTypeIdentifier;
-extern NSString* const MLPhotosScreenshotGroupTypeIdentifier;
-extern NSString* const MLPhotosFacesAlbumTypeIdentifier;
-extern NSString* const MLPhotosAllPhotosAlbumTypeIdentifier;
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