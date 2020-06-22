#iTunesLibrary.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h	2020-02-29 03:50:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h	2020-06-11 23:55:02.000000000 -0400
@@ -12,6 +12,7 @@
 @class ITLibArtist;
 
 /*! @abstract The ITLibAlbum class represents an album where a given media item (ITLibMediaItem) is contained. */
+API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibAlbum : NSObject
 {
 	NSString* _title;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h	2020-02-29 03:50:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h	2020-06-11 23:55:02.000000000 -0400
@@ -9,6 +9,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*! The ITLibArtist class represents an artist, such as the performer of a song. */
+API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibArtist : NSObject
 {
 	NSString* _name;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h	2020-02-29 03:50:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h	2020-06-11 23:55:02.000000000 -0400
@@ -1,11 +1,13 @@
 /*!
 	@file		ITLibArtwork.h
-	@copyright	© 2012-2016 Apple Inc.
+	@copyright	© 2012-2020 Apple Inc.
  */
 
 #import <Foundation/Foundation.h>
 #import <iTunesLibrary/ITLibDefines.h>
 
+@class NSImage;
+
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
@@ -41,11 +43,13 @@
 	ITLibArtworkFormatBMP = 6, 
 	ITLibArtworkFormatTIFF = 7, 
 	ITLibArtworkFormatPICT = 8
-};
+
+} API_UNAVAILABLE(ios);
 
 /*!
 	@abstract The ITLibArtwork class represents a media item artwork.
  */
+API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibArtwork : NSObject
 {
 	void * _impl;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h	2020-02-29 03:50:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h	2020-06-11 23:55:02.000000000 -0400
@@ -12,6 +12,7 @@
 	@abstract	The ITLibMediaEntity class serves as the abstract superclass for ITLibMediaItem and ITLibPlaylist instances.
 				As the superclass, ITLibMediaEntity defines methods used by those subclasses.
  */
+API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibMediaEntity : NSObject
 {
 	NSMutableDictionary *	_fields;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	2020-02-29 03:50:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	2020-06-11 23:55:02.000000000 -0400
@@ -1,6 +1,6 @@
 /*!
 	@file		ITLibMediaItem.h
-	@copyright	© 2012-2016 Apple Inc.
+	@copyright	© 2012-2020 Apple Inc.
  */
 
 #import <iTunesLibrary/ITLibMediaEntity.h>
@@ -80,7 +80,8 @@
     ITLibMediaItemMediaKindBook                 = 19,
     ITLibMediaItemMediaKindPDFBook              = 20,
     ITLibMediaItemMediaKindAlertTone			= 21
-};
+
+} API_UNAVAILABLE(ios);
 
 /*!
 	@enum		ITLibMediaItemLyricsContentRating
@@ -97,7 +98,8 @@
     ITLibMediaItemLyricsContentRatingNone = 0,
     ITLibMediaItemLyricsContentRatingExplicit = 1,
     ITLibMediaItemLyricsContentRatingClean = 2
-};
+
+} API_UNAVAILABLE(ios);
 
 /*!
 	@enum		ITLibMediaItemLocationType
@@ -117,7 +119,8 @@
     ITLibMediaItemLocationTypeFile = 1,
     ITLibMediaItemLocationTypeURL = 2,
     ITLibMediaItemLocationTypeRemote = 3
-};
+
+} API_UNAVAILABLE(ios);
 
 /*!
 	@enum		ITLibMediaItemPlayStatus
@@ -134,7 +137,8 @@
     ITLibMediaItemPlayStatusNone = 0,
     ITLibMediaItemPlayStatusPartiallyPlayed = 1,
     ITLibMediaItemPlayStatusUnplayed= 2,
-};
+
+} API_UNAVAILABLE(ios);
 
 @class ITLibMediaItemData;
 
@@ -144,6 +148,7 @@
 			  metadata may be accessed through its individual properties or via the ITLibMediaEntity general property accessor
 			  methods.
  */
+API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibMediaItem : ITLibMediaEntity
 {
 	ITLibMediaItemData * _data;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h	2020-02-29 03:50:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h	2020-06-11 23:55:02.000000000 -0400
@@ -7,6 +7,7 @@
 #import <iTunesLibrary/ITLibDefines.h>
 
 /*! @abstract The ITLibMediaItemVideoInfo class encapsulates the video information of a video media item. */
+API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibMediaItemVideoInfo : NSObject
 {
 	NSString*	_series;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h	2020-02-29 03:50:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h	2020-06-11 23:55:02.000000000 -0400
@@ -80,7 +80,8 @@
 	ITLibDistinguishedPlaylistKindApplications = 51,
 	ITLibDistinguishedPlaylistKindLovedSongs = 52,
 	ITLibDistinguishedPlaylistKindMusicShowsAndMovies = 53,
-};
+
+} API_UNAVAILABLE(ios);
 
 /*!
 	@enum		ITLibPlaylistKind
@@ -104,7 +105,8 @@
 	ITLibPlaylistKindGenius,
 	ITLibPlaylistKindFolder,
 	ITLibPlaylistKindGeniusMix
-};
+
+} API_UNAVAILABLE(ios);
 
 @class ITLibMediaItem;
 
@@ -112,6 +114,7 @@
  @abstract	A playlist is a collection of related media items. (Media items are described in ITLibMediaItem Class Reference.) 
 			Each playlist has a name, a set of attributes, and a unique identifier that persists across application launches.
 */
+API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibPlaylist : ITLibMediaEntity
 {
 	NSMutableArray * _items;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	2020-02-29 03:50:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	2020-06-11 23:55:02.000000000 -0400
@@ -29,7 +29,8 @@
 typedef NS_ENUM( NSUInteger, ITLibExportFeature )
 {
     ITLibExportFeatureNone = 0
-};
+
+} API_UNAVAILABLE(ios);
 
 /*!
  @enum           ITLibInitOptions
@@ -43,11 +44,13 @@
 	
 	/*! ITLibrary will be initialized but no iTunes library data will be loaded. Data will be lazy-loaded upon request. */
 	ITLibInitOptionLazyLoadData = 1
-};
+
+} API_UNAVAILABLE(ios);
 
 /*! 
 	@abstract A class representing an iTunes library whose metadata is being queried.
 */
+API_UNAVAILABLE(ios)
 ITLIB_EXPORT @interface ITLibrary : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;

```