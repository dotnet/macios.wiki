#iTunesLibrary.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h	2020-06-28 22:47:10.000000000 -0400
@@ -12,7 +12,6 @@
 @class ITLibArtist;
 
 /*! @abstract The ITLibAlbum class represents an album where a given media item (ITLibMediaItem) is contained. */
-API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibAlbum : NSObject
 {
 	NSString* _title;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h	2020-06-28 22:47:10.000000000 -0400
@@ -9,7 +9,6 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*! The ITLibArtist class represents an artist, such as the performer of a song. */
-API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibArtist : NSObject
 {
 	NSString* _name;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h	2020-06-28 22:47:09.000000000 -0400
@@ -1,13 +1,11 @@
 /*!
 	@file		ITLibArtwork.h
-	@copyright	© 2012-2020 Apple Inc.
+	@copyright	© 2012-2016 Apple Inc.
  */
 
 #import <Foundation/Foundation.h>
 #import <iTunesLibrary/ITLibDefines.h>
 
-@class NSImage;
-
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
@@ -43,13 +41,11 @@
 	ITLibArtworkFormatBMP = 6, 
 	ITLibArtworkFormatTIFF = 7, 
 	ITLibArtworkFormatPICT = 8
-
-} API_UNAVAILABLE(ios);
+};
 
 /*!
 	@abstract The ITLibArtwork class represents a media item artwork.
  */
-API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibArtwork : NSObject
 {
 	void * _impl;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h	2020-06-28 22:47:10.000000000 -0400
@@ -12,7 +12,6 @@
 	@abstract	The ITLibMediaEntity class serves as the abstract superclass for ITLibMediaItem and ITLibPlaylist instances.
 				As the superclass, ITLibMediaEntity defines methods used by those subclasses.
  */
-API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibMediaEntity : NSObject
 {
 	NSMutableDictionary *	_fields;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	2020-06-28 22:47:10.000000000 -0400
@@ -1,6 +1,6 @@
 /*!
 	@file		ITLibMediaItem.h
-	@copyright	© 2012-2020 Apple Inc.
+	@copyright	© 2012-2016 Apple Inc.
  */
 
 #import <iTunesLibrary/ITLibMediaEntity.h>
@@ -80,8 +80,7 @@
     ITLibMediaItemMediaKindBook                 = 19,
     ITLibMediaItemMediaKindPDFBook              = 20,
     ITLibMediaItemMediaKindAlertTone			= 21
-
-} API_UNAVAILABLE(ios);
+};
 
 /*!
 	@enum		ITLibMediaItemLyricsContentRating
@@ -98,8 +97,7 @@
     ITLibMediaItemLyricsContentRatingNone = 0,
     ITLibMediaItemLyricsContentRatingExplicit = 1,
     ITLibMediaItemLyricsContentRatingClean = 2
-
-} API_UNAVAILABLE(ios);
+};
 
 /*!
 	@enum		ITLibMediaItemLocationType
@@ -119,8 +117,7 @@
     ITLibMediaItemLocationTypeFile = 1,
     ITLibMediaItemLocationTypeURL = 2,
     ITLibMediaItemLocationTypeRemote = 3
-
-} API_UNAVAILABLE(ios);
+};
 
 /*!
 	@enum		ITLibMediaItemPlayStatus
@@ -137,8 +134,7 @@
     ITLibMediaItemPlayStatusNone = 0,
     ITLibMediaItemPlayStatusPartiallyPlayed = 1,
     ITLibMediaItemPlayStatusUnplayed= 2,
-
-} API_UNAVAILABLE(ios);
+};
 
 @class ITLibMediaItemData;
 
@@ -148,7 +144,6 @@
 			  metadata may be accessed through its individual properties or via the ITLibMediaEntity general property accessor
 			  methods.
  */
-API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibMediaItem : ITLibMediaEntity
 {
 	ITLibMediaItemData * _data;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h	2020-06-28 22:47:09.000000000 -0400
@@ -7,7 +7,6 @@
 #import <iTunesLibrary/ITLibDefines.h>
 
 /*! @abstract The ITLibMediaItemVideoInfo class encapsulates the video information of a video media item. */
-API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibMediaItemVideoInfo : NSObject
 {
 	NSString*	_series;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h	2020-06-28 22:47:10.000000000 -0400
@@ -80,8 +80,7 @@
 	ITLibDistinguishedPlaylistKindApplications = 51,
 	ITLibDistinguishedPlaylistKindLovedSongs = 52,
 	ITLibDistinguishedPlaylistKindMusicShowsAndMovies = 53,
-
-} API_UNAVAILABLE(ios);
+};
 
 /*!
 	@enum		ITLibPlaylistKind
@@ -105,8 +104,7 @@
 	ITLibPlaylistKindGenius,
 	ITLibPlaylistKindFolder,
 	ITLibPlaylistKindGeniusMix
-
-} API_UNAVAILABLE(ios);
+};
 
 @class ITLibMediaItem;
 
@@ -114,7 +112,6 @@
  @abstract	A playlist is a collection of related media items. (Media items are described in ITLibMediaItem Class Reference.) 
 			Each playlist has a name, a set of attributes, and a unique identifier that persists across application launches.
 */
-API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibPlaylist : ITLibMediaEntity
 {
 	NSMutableArray * _items;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	2020-08-13 13:17:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	2020-08-10 13:40:18.000000000 -0400
@@ -29,8 +29,7 @@
 typedef NS_ENUM( NSUInteger, ITLibExportFeature )
 {
     ITLibExportFeatureNone = 0
-
-} API_UNAVAILABLE(ios);
+};
 
 /*!
  @enum           ITLibInitOptions
@@ -44,13 +43,11 @@
 	
 	/*! ITLibrary will be initialized but no iTunes library data will be loaded. Data will be lazy-loaded upon request. */
 	ITLibInitOptionLazyLoadData = 1
-
-} API_UNAVAILABLE(ios);
+};
 
 /*! 
 	@abstract A class representing an iTunes library whose metadata is being queried.
 */
-API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibrary : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;

```