#iTunesLibrary.framework
https://github.com/xamarin/xamarin-macios/pull/4462

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibAlbum.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,72 @@
+/*!
+	@header		ITLibAlbum.h
+	@copyright	© 2012-2016 Apple Inc.
+ */
+
+#import <Foundation/Foundation.h>
+#import <iTunesLibrary/ITLibDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// Forward declaration.
+@class ITLibArtist;
+
+/*! @abstract The ITLibAlbum class represents an album where a given media item (ITLibMediaItem) is contained. */
+ITLIB_EXPORT @interface ITLibAlbum : NSObject
+{
+	NSString* _title;
+	NSString* _sortTitle;
+	BOOL _compilation;
+	NSUInteger _discCount;
+	NSUInteger _discNumber;
+	NSInteger _rating; 
+	BOOL _ratingComputed;
+	BOOL _gapless;
+	NSUInteger _trackCount;
+	NSString* _albumArtist;
+	NSString* _sortAlbumArtist;
+	NSNumber* _persistentID;
+}
+
+/*! @abstract The name of this album. */
+@property (readonly, nonatomic, copy, nullable) NSString* title;
+
+/*! @abstract The name of this that should be used for sorting purposes. */
+@property (readonly, nonatomic, copy, nullable) NSString* sortTitle;
+
+/*! @abstract Whether this album is a compilation. */
+@property (readonly, nonatomic, assign, getter = isCompilation) BOOL compilation;
+
+/*! @abstract Deprecated. Will be removed in future versions. */
+@property (readonly, nonatomic, retain, nullable) ITLibArtist* artist DEPRECATED_ATTRIBUTE;
+
+/*! @abstract The number of discs in this album. */
+@property (readonly, nonatomic, assign) NSUInteger discCount;
+
+/*! @abstract The index (i.e. 1, 2, 3, etc.) of the disc this album refers to within a compilation. */
+@property (readonly, nonatomic, assign) NSUInteger discNumber;
+
+/*! @abstract The rating of this track's album. */
+@property (readonly, nonatomic, assign) NSInteger rating; 
+
+/*! @abstract The rating of this track's album. */
+@property (readonly, nonatomic, assign, getter = isRatingComputed) BOOL ratingComputed;
+
+/*! @abstract Whether this track's album is gapless. */
+@property (readonly, nonatomic, assign, getter = isGapless) BOOL gapless;
+
+/*! @abstract Number of tracks in this album. */
+@property (readonly, nonatomic, assign) NSUInteger trackCount;
+
+/*! @abstract The artist associated with this album. */
+@property (readonly, nonatomic, copy, nullable) NSString* albumArtist;
+
+/*! @abstract The artist associated with this album. This field should be used when sorting. */
+@property (readonly, nonatomic, copy, nullable) NSString* sortAlbumArtist;
+
+/*! @abstract The unique identifier of this album. */
+@property (readonly, nonatomic, retain) NSNumber* persistentID;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtist.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,30 @@
+/*!
+	@header		ITLibArtist.h
+	@copyright	@ 2012-2016 Apple Inc.
+ */
+
+#import <Foundation/Foundation.h>
+#import <iTunesLibrary/ITLibDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! The ITLibArtist class represents an artist, such as the performer of a song. */
+ITLIB_EXPORT @interface ITLibArtist : NSObject
+{
+	NSString* _name;
+	NSString* _sortName;
+	NSNumber* _persistentID;
+}
+
+/*! @abstract The name of this artist. */
+@property (readonly, nonatomic, copy, nullable) NSString* name;
+
+/*! @abstract The name of this artist that should be used for sorting purposes. */
+@property (readonly, nonatomic, copy, nullable) NSString* sortName;
+
+/*! @abstract The unique identifier of this artist. */
+@property (readonly, nonatomic, retain) NSNumber* persistentID;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibArtwork.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,66 @@
+/*!
+	@file		ITLibArtwork.h
+	@copyright	© 2012-2016 Apple Inc.
+ */
+
+#import <Foundation/Foundation.h>
+#import <iTunesLibrary/ITLibDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+	@enum		ITLibArtworkFormat	
+    @abstract	These constants specify the possible formats of the data returned by ITLibArtwork's imageData method.
+    @constant	ITLibArtworkFormatNone 
+					The image data format is unknown.
+	@constant	ITLibArtworkFormatBitmap
+					The image data format is a bitmap.
+	@constant	ITLibArtworkFormatJPEG
+					The image data corresponds to a JPEG image.
+	@constant	ITLibArtworkFormatJPEG2000
+					The image data corresponds to a JPEG2000 image.
+	@constant	ITLibArtworkFormatGIF
+					The image data corresponds to a GIF image.
+	@constant	ITLibArtworkFormatPNG
+					The image data corresponds to a PNG image.
+	@constant	ITLibArtworkFormatBMP
+					The image data corresponds to a BMP image.
+	@constant	ITLibArtworkFormatTIFF
+					The image data corresponds to a TIFF image.
+	@constant	ITLibArtworkFormatPICT
+					The image data corresponds to a PICT image.
+ */
+typedef NS_ENUM( NSUInteger, ITLibArtworkFormat )
+{
+	ITLibArtworkFormatNone = 0,
+	ITLibArtworkFormatBitmap = 1,
+	ITLibArtworkFormatJPEG = 2, 
+	ITLibArtworkFormatJPEG2000 = 3, 
+	ITLibArtworkFormatGIF = 4, 
+	ITLibArtworkFormatPNG = 5, 
+	ITLibArtworkFormatBMP = 6, 
+	ITLibArtworkFormatTIFF = 7, 
+	ITLibArtworkFormatPICT = 8
+};
+
+/*!
+	@abstract The ITLibArtwork class represents a media item artwork.
+ */
+ITLIB_EXPORT @interface ITLibArtwork : NSObject
+{
+	void * _impl;
+	NSImage* _cachedImage;
+}
+
+/*! @abstract The NSImage formed by calling [[NSImage alloc] initWithData:self.imageData]. */
+@property (readonly, nonatomic, retain, nullable) NSImage* image;
+
+/*! @abstract The data (bytes) of this artwork image. */
+@property (readonly, nonatomic, retain, nullable) NSData* imageData;
+
+/*! @abstract The fortmat of the data returned by the imageData method. */
+@property (readonly, nonatomic, assign) ITLibArtworkFormat imageDataFormat;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibDefines.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibDefines.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,26 @@
+/*!
+	@header
+	@copyright 2012-2016 Apple Inc.
+ */
+
+#ifndef ITLIB_DEFINES_H
+#define ITLIB_DEFINES_H
+
+#import <AvailabilityMacros.h>
+
+#define ITLIB_EXPORT __attribute__((visibility("default")))
+
+#ifdef __cplusplus
+	#define ITLIB_EXTERN		extern "C"
+#else
+	#define ITLIB_EXTERN		extern
+#endif
+
+/*!
+	Since the iTunesLibrary.framework ships outside of OS release cycles and supports multiple OS versions,
+	no existing availability check macro can work.  Instead, the ITLIB_AVAILABLE() macro just marks the symbol
+	weak and declares with which version of iTunes it first became available.
+*/
+#define ITLIB_AVAILABLE( version )		WEAK_IMPORT_ATTRIBUTE
+
+#endif // ITLIB_DEFINES_H
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,61 @@
+/*!
+	@file		ITLibMediaEntity.h
+	@copyright	© 2012-2016 Apple Inc.
+ */
+
+#import <Foundation/Foundation.h>
+#import <iTunesLibrary/ITLibDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+	@abstract	The ITLibMediaEntity class serves as the abstract superclass for ITLibMediaItem and ITLibPlaylist instances.
+				As the superclass, ITLibMediaEntity defines methods used by those subclasses.
+ */
+ITLIB_EXPORT @interface ITLibMediaEntity : NSObject
+{
+	NSMutableDictionary *	_fields;
+	NSNumber *				_persistentID;
+}
+
+/*! @abstract The unique identifier of this media entity. */
+@property (readonly, nonatomic, retain) NSNumber* persistentID;
+
+/*!
+	@abstract Gets the value for a specified media property key.
+	@discusion The media property keys you can use with this property are listed in this document 
+			   and in Media Item Property Keys and Playlist Property Keys.
+	@param property The media property key that you want the corresponding value of.
+	@return The value for the media property key.
+ */
+- (nullable id) valueForProperty:(NSString *)property;
+
+/*!
+	@abstract Executes a provided block with the fetched values for the given item properties.
+	@discussion Use this method to get property values in a batch fashion. 
+				In some cases, enumerating over a set of property keys can be more efficient 
+				than fetching each individual property with valueForProperty:.
+				The media property keys you can use with this property are listed in this document 
+				and in Media Item Property Keys and Playlist Property Keys.
+	@param properties A set of keys for the properties that will be enumerated, or nil to enumerate all properties.
+	@param block A block object that executes for each property in the properties set.
+ */
+- (void) enumerateValuesForProperties:(NSSet<NSString *> *) properties usingBlock: (void (^)(NSString *property, id value, BOOL *stop)) block;
+
+/*!
+	@abstract Executes a provided block with the fetched values for all properties in the entity except for the provided set.
+	@discussion Use this method to get property values in a batch fashion. 
+				In some cases, enumerating over a set of property keys can be more efficient 
+				than fetching each individual property with valueForProperty:.
+				The media property keys you can use with this property are listed in this document 
+				and in Media Item Property Keys and Playlist Property Keys.
+	@param properties A set of property keys that should NOT be enumerated, or nil to enumerate all properties.
+	@param block A block object that executes for each property except for the ones in the properties set.
+ */
+- (void) enumerateValuesExceptForProperties:(NSSet<NSString *> *) properties usingBlock: (void (^)(NSString *property, id value, BOOL *stop)) block;
+
+@end
+
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaEntityPropertyPersistentID;
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,374 @@
+/*!
+	@file		ITLibMediaItem.h
+	@copyright	© 2012-2016 Apple Inc.
+ */
+
+#import <iTunesLibrary/ITLibMediaEntity.h>
+#import <iTunesLibrary/ITLibDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// Forward declaration.
+@class ITLibAlbum;
+
+// Forward declaration.
+@class ITLibArtist;
+
+// Forward declaration.
+@class ITLibMediaItemVideoInfo;
+
+// Forward declaration.
+@class ITLibArtwork;
+
+/*!
+	@enum		ITLibMediaItemMediaKind	
+    @abstract	These constants specify the possible media kinds of a iTunes media item.
+    @constant	ITLibMediaItemMediaKindUnknown 
+					The media item kind is unknown.
+	@constant	ITLibMediaItemMediaKindSong
+					The media item is a song.
+	@constant	ITLibMediaItemMediaKindMovie
+					The media item is a movie.
+	@constant	ITLibMediaItemMediaKindPodcast
+					The media item is an audio or video podcast.
+	@constant	ITLibMediaItemMediaKindAudiobook
+					The media item is an audiobook.
+	@constant	ITLibMediaItemMediaKindPDFBooklet 
+					The media item is an unwrapped PDF file that is part of a Music album.
+	@constant	ITLibMediaItemMediaKindMusicVideo
+					The media item is a music video.
+	@constant	ITLibMediaItemMediaKindTVShow
+					The media item is a TV show.
+    @constant   ITLibMediaItemMediaKindInteractiveBooklet
+					The media item is a QuickTime movie with embedded flash (deprecated)
+	@constant	ITLibMediaItemMediaKindHomeVideo
+					The media item is a non-iTunes Store movie.
+	@constant	ITLibMediaItemMediaKindRingtone
+					The media item is an iOS ringtone.
+    @constant   ITLibMediaItemMediaKindDigitalBooklet 
+					The media item is an iTunes Extra or an iTunes LP.
+    @constant   ITLibMediaItemMediaKindIOSApplication 
+					The media item is an iPhone or iPod touch application.
+    @constant   ITLibMediaItemMediaKindVoiceMemo 
+					The media item is a voice memo recorded on iPod/iPhone.
+	@constant	ITLibMediaItemMediaKindiTunesU
+					The media item is an iTunesU audio of video file.
+	@constant	ITLibMediaItemMediaKindBook
+					The media item is an EPUB or iBooks Author book.
+    @constant   ITLibMediaItemMediaKindPDFBook Generic PDF files. 
+					The media item is a PDF treated as Books in the UI unless overridden by the user.
+    @constant   ITLibMediaItemMediaKindAlertTone 
+					The media item is an audio tone on an iOS device which is not a protected ringtone.
+ */
+typedef NS_ENUM( NSUInteger, ITLibMediaItemMediaKind )
+{
+    ITLibMediaItemMediaKindUnknown				= 1,
+    ITLibMediaItemMediaKindSong					= 2,
+    ITLibMediaItemMediaKindMovie				= 3,
+    ITLibMediaItemMediaKindPodcast				= 4,
+    ITLibMediaItemMediaKindAudiobook			= 5,
+    ITLibMediaItemMediaKindPDFBooklet			= 6,
+    ITLibMediaItemMediaKindMusicVideo			= 7,
+    ITLibMediaItemMediaKindTVShow				= 8,
+    ITLibMediaItemMediaKindInteractiveBooklet	= 9,
+    ITLibMediaItemMediaKindHomeVideo			= 12,
+    ITLibMediaItemMediaKindRingtone             = 14,
+    ITLibMediaItemMediaKindDigitalBooklet		= 15,
+    ITLibMediaItemMediaKindIOSApplication       = 16,
+    ITLibMediaItemMediaKindVoiceMemo			= 17,
+    ITLibMediaItemMediaKindiTunesU              = 18,
+    ITLibMediaItemMediaKindBook                 = 19,
+    ITLibMediaItemMediaKindPDFBook              = 20,
+    ITLibMediaItemMediaKindAlertTone			= 21
+};
+
+/*!
+	@enum		ITLibMediaItemLyricsContentRating
+	@abstract	These constants specify the possible ratings of media item lyrics.
+	@constant   ITLibMediaItemLyricsContentRatingNone 
+					No rating information for the media item lyrics.
+	@constant   ITLibMediaItemLyricsContentRatingExplicit 
+					The media item lyrics contain explicit language.
+	@constant   ITLibMediaItemLyricsContentRatingClean 
+					The media item lyrics do not contain explicit language.
+ */
+typedef NS_ENUM( NSUInteger, ITLibMediaItemLyricsContentRating )
+{
+    ITLibMediaItemLyricsContentRatingNone = 0,
+    ITLibMediaItemLyricsContentRatingExplicit = 1,
+    ITLibMediaItemLyricsContentRatingClean = 2
+};
+
+/*!
+	@enum		ITLibMediaItemLocationType
+	@abstract   These constants specify the location type of a media item.
+	@constant   ITLibMediaItemLocationTypeUnknown 
+					The media item location type is not known.
+	@constant   ITLibMediaItemLocationTypeFile 
+					The media item location refers to a local file.
+	@constant   ITLibMediaItemLocationTypeURL 
+					The media item location refers to a URL (for example, a podcast).
+	@constant   ITLibMediaItemLocationTypeRemote 
+					The media item location refers to a remote file.
+ */
+typedef NS_ENUM( NSUInteger, ITLibMediaItemLocationType )
+{
+    ITLibMediaItemLocationTypeUnknown = 0,
+    ITLibMediaItemLocationTypeFile = 1,
+    ITLibMediaItemLocationTypeURL = 2,
+    ITLibMediaItemLocationTypeRemote = 3
+};
+
+/*!
+	@enum		ITLibMediaItemPlayStatus
+	@abstract   These constants specify the "blue dot" play status of this media item.
+	@constant   ITLibMediaItemPlayStatusNone
+					The item has been played (see playCount) or the play status is not tracked for this type of media item.
+	@constant   ITLibMediaItemPlayStatusPartiallyPlayed
+					The media item has been partially played.
+	@constant   ITLibMediaItemPlayStatusUnplayed
+					The media item has not been played.  Note that the user can also set this state manually.
+ */
+typedef NS_ENUM( NSUInteger, ITLibMediaItemPlayStatus )
+{
+    ITLibMediaItemPlayStatusNone = 0,
+    ITLibMediaItemPlayStatusPartiallyPlayed = 1,
+    ITLibMediaItemPlayStatusUnplayed= 2,
+};
+
+
+/*!
+	@abstract A media item represents a single piece of media (such as a song, a video, a podcast, etc) in the iTunes library. 
+			  A media item has an overall unique identifier, accessed using the persistentID property. The media item
+			  metadata may be accessed through its individual properties or via the ITLibMediaEntity general property accessor
+			  methods.
+ */
+ITLIB_EXPORT @interface ITLibMediaItem : ITLibMediaEntity
+{
+	void * _data;
+}
+
+/*! @abstract The title of this media item. May be empty. */
+@property (readonly, nonatomic, copy) NSString* title;
+
+/*! @abstract The title of this media item that should be used for sorting purposes.  If nil, use the title field. */
+@property (readonly, nonatomic, copy, nullable) NSString* sortTitle;
+
+/*! @abstract The artist associated with this media item. */
+@property (readonly, nonatomic, retain, nullable) ITLibArtist* artist;
+
+/*! @abstract The name of the composer associated with this media item.  May be empty. */
+@property (readonly, nonatomic, copy) NSString* composer;
+
+/*! @abstract The name of the composer associated with this media item that should be used for sorting purposes. If nil, use the composer field. */
+@property (readonly, nonatomic, copy, nullable) NSString* sortComposer;
+
+/*! @abstract The rating of this media item. */
+@property (readonly, nonatomic, assign) NSInteger rating;
+
+/*! @abstract Whether this media item's rating is computed. */
+@property (readonly, nonatomic, assign, getter = isRatingComputed) BOOL ratingComputed;
+
+/*! @abstract If non-zero, the actual time playback for this media item will start instead of 0:00 (in milliseconds). */
+@property (readonly, nonatomic, assign) NSUInteger startTime;
+
+/*! @abstract If non-zero, the actual time playback for this media item will stop vs. the total time (in milliseconds). */
+@property (readonly, nonatomic, assign) NSUInteger stopTime;
+
+/*! @abstract The album where this media item belongs. */
+@property (readonly, nonatomic, retain) ITLibAlbum* album;
+
+/*! @abstract The genre associated with this media item. May be empty. */
+@property (readonly, nonatomic, copy) NSString* genre;
+
+/*! @abstract This media item's file kind (ex. MPEG audio file). */
+@property (readonly, nonatomic, copy, nullable) NSString* kind;
+
+/*! @abstract This media item's media kind. */
+@property (readonly, nonatomic, assign) ITLibMediaItemMediaKind mediaKind;
+
+/*! @abstract The size in bytes of this media item on disk. */
+@property (readonly, nonatomic, assign) unsigned long long fileSize;
+
+/*! @abstract The size in bytes of this media item on disk. (deprecated: use fileSize instead) */
+@property (readonly, nonatomic, assign) NSUInteger size DEPRECATED_ATTRIBUTE;
+
+/*! @abstract The length of this media item in milliseconds. */
+@property (readonly, nonatomic, assign) NSUInteger totalTime;
+
+/*! @abstract The position of this media item within its album. */
+@property (readonly, nonatomic, assign) NSUInteger trackNumber;
+
+/*! @abstract The podcast category of this media item (implies this media item is a podcast). */
+@property (readonly, nonatomic, copy, nullable) NSString* category;
+
+/*! @abstract Any podcast description of with this media item (implies this media item is a podcast). */
+@property (readonly, nonatomic, copy, nullable) NSString* description;
+
+/*! @abstract The content rating of this media item's lyrics. */
+@property (readonly, nonatomic, assign) ITLibMediaItemLyricsContentRating lyricsContentRating;
+
+/*! @abstract The extended content rating of this media item. */
+@property (readonly, nonatomic, copy, nullable) NSString* contentRating;
+
+/*! @abstract The date and time this media item was last modified. */
+@property (readonly, nonatomic, retain, nullable) NSDate* modifiedDate;
+
+/*! @abstract The date and media item this media item was added to the iTunes database. */
+@property (readonly, nonatomic, retain, nullable) NSDate* addedDate;
+
+/*! @abstract The bitrate of this media item in kbps. */
+@property (readonly, nonatomic, assign) NSUInteger bitrate;
+
+/*! @abstract The sample rate of this media item in samples per second. */
+@property (readonly, nonatomic, assign) NSUInteger sampleRate;
+
+/*! @abstract The BPM (beats per minute) of this media item. */
+@property (readonly, nonatomic, assign) NSUInteger beatsPerMinute;
+
+/*! @abstract The number of times this media item has been played in iTunes. */
+@property (readonly, nonatomic, assign) NSUInteger playCount;
+
+/*! @abstract The date and time this media item was last played in iTunes, or nil if this media item has not been played. */
+@property (readonly, nonatomic, retain, nullable) NSDate* lastPlayedDate;
+
+/*! @abstract The play status for this media.  Represents partially played and unplayed states for videos and podcasts. Other media kinds always return "none". */
+@property (readonly, nonatomic, assign) ITLibMediaItemPlayStatus playStatus WEAK_IMPORT_ATTRIBUTE;	// added in 12.4
+
+/*! @abstract The location of this media item on disk. */
+@property (readonly, nonatomic, retain, nullable) NSURL* location;
+
+/*! @abstract Whether this media item has artwork. */
+@property (readonly, nonatomic, assign, getter=hasArtworkAvailable) BOOL artworkAvailable;
+
+/*! @abstract Whether this media item has artwork. */
+@property (readonly, nonatomic, retain, nullable) ITLibArtwork* artwork;
+
+/*! @abstract Any comments associated with this media item. */
+@property (readonly, nonatomic, copy, nullable) NSString* comments;
+
+/*! @abstract Whether this media item was purchased. */
+@property (readonly, nonatomic, assign, getter=isPurchased) BOOL purchased;
+
+/*! @abstract Whether this media item is iTunes Match or iTunes in the Cloud. */
+@property (readonly, nonatomic, assign, getter=isCloud) BOOL cloud;
+
+/*! @abstract Whether this media item is DRM protected. */
+@property (readonly, nonatomic, assign, getter=isDRMProtected) BOOL drmProtected;
+
+/*! @abstract Whether this media item is a video media item (video podcast, movie, etc). */
+@property (readonly, nonatomic, assign, getter=isVideo) BOOL video;
+
+/*! @abstract The video information of this media item (implies this media item is a video media item). */
+@property (readonly, nonatomic, retain, nullable) ITLibMediaItemVideoInfo* videoInfo;
+
+/*! @abstract The date this media item was released. */
+@property (readonly, nonatomic, retain, nullable) NSDate* releaseDate;
+
+/*! @abstract The year when this media item was released. */
+@property (readonly, nonatomic, assign) NSUInteger year;
+
+/*! @abstract The type of the file this media item refers to. */
+@property (readonly, nonatomic, assign) NSUInteger fileType DEPRECATED_ATTRIBUTE;
+
+/*! @abstract The number of times this media item has been skiped. */
+@property (readonly, nonatomic, assign) NSUInteger skipCount;
+
+/*! @abstract The date and time when this media item was last skipped. */
+@property (readonly, nonatomic, retain, nullable) NSDate* skipDate;
+
+/*! @abstract The voice-over language of this media item */
+@property (readonly, nonatomic, copy, nullable) NSString* voiceOverLanguage;
+
+/*! @abstract The volume adjustment used for this media item if any. */
+@property (readonly, nonatomic, assign) NSInteger volumeAdjustment;
+
+/*! @abstract The volume normalization energy applied to this media item. */
+@property (readonly, nonatomic, assign) NSUInteger volumeNormalizationEnergy;
+
+/*! @abstract Whether the user has disabled this media item. */
+@property (readonly, nonatomic, assign, getter = isUserDisabled) BOOL userDisabled;
+
+/*! @abstract The grouping of this media item. */
+@property (readonly, nonatomic, copy, nullable) NSString* grouping;
+
+/*! @abstract The type of this media item with respect to its location. */
+@property (readonly, nonatomic, assign) ITLibMediaItemLocationType locationType;
+
+@end
+
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAlbumTitle;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertySortAlbumTitle;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAlbumArtist;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAlbumRating;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAlbumRatingComputed;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertySortAlbumArtist;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAlbumIsGapless;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAlbumIsCompilation;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAlbumDiscCount;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAlbumDiscNumber;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAlbumTrackCount;
+
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyArtistName;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertySortArtistName;
+
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVideoIsHD;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVideoWidth;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVideoHeight;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVideoSeries;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVideoSortSeries;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVideoSeason;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVideoEpisode;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVideoEpisodeOrder;
+
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyHasArtwork;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyBitRate;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyBeatsPerMinute;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyCategory;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyComments;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyComposer;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertySortComposer;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyContentRating;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyLyricsContentRating;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyAddedDate;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyModifiedDate;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyDescription;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyIsUserDisabled;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyFileType DEPRECATED_ATTRIBUTE;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyGenre;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyGrouping;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyIsVideo;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyKind;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyTitle;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertySortTitle;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVolumeNormalizationEnergy;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyPlayCount;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyLastPlayDate;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyPlayStatus;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyIsDRMProtected;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyIsPurchased;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyMovementCount;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyMovementName;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyMovementNumber;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyRating;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyRatingComputed;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyReleaseDate;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertySampleRate;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertySize;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyFileSize;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyUserSkipCount;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertySkipDate;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyStartTime;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyStopTime;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyTotalTime;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyTrackNumber;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyLocationType;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVoiceOverLanguage;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVolumeAdjustment;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyWork;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyYear;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyMediaKind;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyLocation;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyArtwork;
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItemVideoInfo.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,46 @@
+/*!
+	@file		ITLibMediaItemVideoInfo.h
+	@copyright	© 2012-2016 Apple Inc.
+ */
+
+#import <Foundation/Foundation.h>
+#import <iTunesLibrary/ITLibDefines.h>
+
+/*! @abstract The ITLibMediaItemVideoInfo class encapsulates the video information of a video media item. */
+ITLIB_EXPORT @interface ITLibMediaItemVideoInfo : NSObject
+{
+	NSString*	_series;
+	NSString*	_sortSeries;
+	NSUInteger	_season;
+	NSString*	_episode;
+	NSInteger	_episodeOrder;
+	BOOL		_hd;
+	NSUInteger	_videoWidth;
+	NSUInteger	_videoHeight;
+}
+
+/*! @abstract The name of TV series the video is associated with (implies track is a TV show). */
+@property (readonly, nonatomic, copy, nullable) NSString* series;
+
+/*! @abstract The name of the TV series the video is associated with that should be used for when sorting (implies the track is a TV show). */
+@property (readonly, nonatomic, copy, nullable) NSString* sortSeries;
+
+/*! @abstract The name of TV season the video is associated with (implies the track is a TV show). */
+@property (readonly, nonatomic, assign) NSUInteger season;
+
+/*! @abstract The TV episode the video is associated with (implies the track is a TV show). */
+@property (readonly, nonatomic, copy, nullable) NSString* episode;
+
+/*! @abstract The TV episode order the video is associated with (implies the track is a TV show). */
+@property (readonly, nonatomic, assign) NSInteger episodeOrder;
+
+/*! @abstract Whether the video is high definition. */
+@property (readonly, nonatomic, assign, getter=isHD) BOOL hd;
+
+/*! @abstract The width of the video. */
+@property (readonly, nonatomic, assign) NSUInteger videoWidth;
+
+/*! @abstract The height of the video. */
+@property (readonly, nonatomic, assign) NSUInteger videoHeight;
+
+@end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibPlaylist.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,173 @@
+/*!
+	@file		ITLibPlaylist.h
+	@copyright	© 2012-2016 Apple Inc.
+ */
+
+#import <iTunesLibrary/ITLibMediaEntity.h>
+#import <iTunesLibrary/ITLibDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+	@enum		ITLibDistinguishedPlaylistKind
+    @abstract	These constants specify the possible kinds of playlists.
+ 
+	@constant	ITLibDistinguishedPlaylistKindNone
+				The playlist is not a distinguished playlist.
+	@constant	ITLibDistinguishedPlaylistKindMovies
+				The playlist contains all the movies in the iTunes Library.
+	@constant	ITLibDistinguishedPlaylistKindTVShows
+				The playlists contains all the TV shows in the iTunes Library.
+	@constant	ITLibDistinguishedPlaylistKindMusic
+				The playlist contains all the music items in the iTunes Library.
+	@constant	ITLibDistinguishedPlaylistKindAudiobooks
+				The playlist contains all the audiobooks in the iTunes Library
+	@constant	ITLibDistinguishedPlaylistKindRingtones
+				The playlist contains all the ringtones in the iTunes Library.
+	@constant	ITLibDistinguishedPlaylistKindPodcasts
+				The playlist contains all the podcasts in the iTunes library
+	@constant	ITLibDistinguishedPlaylistKindVoiceMemos
+				The playlist contains all voice memos.
+	@constant	ITLibDistinguishedPlaylistKindApplications
+				The playlist contains all the iOS applications of the user in iTunes.
+	@constant	ITLibDistinguishedPlaylistKindPurchases
+				The playlist contains all the user's purchases in the iTunes Store.
+	@constant	ITLibDistinguishedPlaylistKindiTunesU
+				The playlist contains the user's iTunesU items.
+	@constant	ITLibDistinguishedPlaylistKind90sMusic
+				The playlist is the default 90's music iTunes playlist.
+	@constant	ITLibDistinguishedPlaylistKindMyTopRated
+				The playlist is the default Top Rated smart playlist generated by iTunes.
+	@constant	ITLibDistinguishedPlaylistKindTop25MostPlayed
+				The playlist is the default 25 Most Played smart playlist generated by iTunes.
+	@constant	ITLibDistinguishedPlaylistKindRecentlyPlayed
+				The playlist is the default Recently Played smart playlist generated by iTunes .
+	@constant	ITLibDistinguishedPlaylistKindRecentlyAdded
+				The playlist is the default Recently Added smart playlist generated by iTunes.
+	@constant	ITLibDistinguishedPlaylistKindMusicVideos
+				The playlist is the default Music Videos smart playlist generated by iTunes.
+	@constant	ITLibDistinguishedPlaylistKindClassicalMusic
+				The playlist is the default Classical Music smart playlist generated by iTunes.
+	@constant	ITLibDistinguishedPlaylistKindLibraryMusicVideos
+				The playlist contains all music videos in the iTunes Library. This is NOT the same as the default Music Videos smart playlist.
+	@constant	ITLibDistinguishedPlaylistKindLibraryHomeVideos
+				The playlist contains all homes videos in the iTunes Library.
+	@constant	ITLibDistinguishedPlaylistKindMusicShowsAndMovies
+				The playlist is the default Music Shows and Movies smart playlist generated by iTunes.
+*/
+typedef NS_ENUM( NSUInteger, ITLibDistinguishedPlaylistKind )
+{
+	ITLibDistinguishedPlaylistKindNone = 0,
+	ITLibDistinguishedPlaylistKindMovies = 1,
+	ITLibDistinguishedPlaylistKindTVShows = 2,
+	ITLibDistinguishedPlaylistKindMusic = 3,
+	ITLibDistinguishedPlaylistKindAudiobooks = 4,
+	ITLibDistinguishedPlaylistKindBooks = ITLibDistinguishedPlaylistKindAudiobooks,
+	ITLibDistinguishedPlaylistKindRingtones = 5,
+	ITLibDistinguishedPlaylistKindPodcasts = 7,
+	ITLibDistinguishedPlaylistKindVoiceMemos = 14,
+	ITLibDistinguishedPlaylistKindPurchases = 16,
+	ITLibDistinguishedPlaylistKindiTunesU = 26,
+	ITLibDistinguishedPlaylistKind90sMusic = 42,
+	ITLibDistinguishedPlaylistKindMyTopRated = 43,
+	ITLibDistinguishedPlaylistKindTop25MostPlayed = 44,
+	ITLibDistinguishedPlaylistKindRecentlyPlayed = 45,
+	ITLibDistinguishedPlaylistKindRecentlyAdded = 46,
+	ITLibDistinguishedPlaylistKindMusicVideos = 47,
+	ITLibDistinguishedPlaylistKindClassicalMusic = 48,
+	ITLibDistinguishedPlaylistKindLibraryMusicVideos = 49,
+	ITLibDistinguishedPlaylistKindHomeVideos = 50,
+	ITLibDistinguishedPlaylistKindApplications = 51,
+	ITLibDistinguishedPlaylistKindLovedSongs = 52,
+	ITLibDistinguishedPlaylistKindMusicShowsAndMovies = 53,
+};
+
+/*!
+	@enum		ITLibPlaylistKind
+	@abstract	These constants specify the possible kinds of playlists.
+ 
+	@constant	ITLibPlaylistKindRegular
+				A normal playlist created by the user or by iTunes (e.g. "Music", "Movies", "Brit-Pop Mix" or "My Awesome Stone Roses Playlist").
+	@constant	ITLibPlaylistKindSmart
+				A smart playlist whose contents are dynamically generated by evaluating a set of rules. (e.g. "90s Music" or "Songs From 1999").
+	@constant	ITLibPlaylistKindGenius
+				A saved Genius playlist.
+	@constant	ITLibPlaylistKindFolder
+				A playlist folder created by the user or by iTunes (e.g. "My Playlist Folder" or "Genius Mixes").
+	@constant	ITLibPlaylistKindGeniusMix
+				A Genius Mix playlist.
+ */
+typedef NS_ENUM( NSUInteger, ITLibPlaylistKind )
+{
+	ITLibPlaylistKindRegular,
+	ITLibPlaylistKindSmart,
+	ITLibPlaylistKindGenius,
+	ITLibPlaylistKindFolder,
+	ITLibPlaylistKindGeniusMix
+};
+
+@class ITLibMediaItem;
+
+/*!
+ @abstract	A playlist is a collection of related media items. (Media items are described in ITLibMediaItem Class Reference.) 
+			Each playlist has a name, a set of attributes, and a unique identifier that persists across application launches.
+*/
+ITLIB_EXPORT @interface ITLibPlaylist : ITLibMediaEntity
+{
+	NSMutableArray * _items;
+}
+
+/*! @abstract The name or title of this playlist. */
+@property (readonly, nonatomic, copy) NSString* name;
+
+/*! @abstract Whether this playlist is a master playlist. */
+@property (readonly, nonatomic, assign, getter=isMaster) BOOL master;
+
+/*! @abstract The unique identifier of this playlist' parent. */
+@property (readonly, nonatomic, retain, nullable) NSNumber* parentID;
+
+/*! @abstract Whether this playlist is visible. */
+@property (readonly, nonatomic, assign, getter=isVisible) BOOL visible;
+
+/*! @abstract Whether or not every item in this playlist is exposed via this API.  Generally true but not that useful. */
+@property (readonly, nonatomic, assign, getter=isAllItemsPlaylist) BOOL allItemsPlaylist DEPRECATED_MSG_ATTRIBUTE( "not useful" );
+
+/*! @abstract The media items contained within this playlist. */
+@property (readonly, nonatomic, retain) NSArray<ITLibMediaItem *> * items;
+
+/*! @abstract The distinguished kind of this playlist. */
+@property (readonly, nonatomic, assign) ITLibDistinguishedPlaylistKind distinguishedKind;
+
+/*! @abstract The kind of this playlist. */
+@property (readonly, nonatomic, assign) ITLibPlaylistKind kind;
+
+@end
+
+/*!
+ * @constant ITLibPlaylistPropertyName.
+ * @abstract Retrieves the name or title of the playlist. See @link name @/link.
+ */
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibPlaylistPropertyName;
+
+/*! @constant ITLibPlaylistPropertyAllItems. See allItemsPlaylist. */
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibPlaylistPropertyAllItemsPlaylist;
+
+/*! @constant ITLibPlaylistPropertyDistinguisedKind. */
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibPlaylistPropertyDistinguisedKind;
+
+/*! @constant ITLibPlaylistPropertyMaster. */
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibPlaylistPropertyMaster;
+
+/*! @constant ITLibPlaylistPropertyParentPersistentID. */
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibPlaylistPropertyParentPersistentID;
+
+/*! @constant ITLibPlaylistPropertyVisible. */
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibPlaylistPropertyVisible;
+
+/*! @constant ITLibPlaylistPropertyItems. */
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibPlaylistPropertyItems;
+
+/*! @constant ITLibPlaylistPropertyFolder. */
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibPlaylistPropertyKind;
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,103 @@
+/*!
+	@file		ITLibrary.h
+	@copyright	© 2012-2016 Apple Inc.
+*/
+
+#import <Foundation/Foundation.h>
+#import <iTunesLibrary/ITLibDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// Forward declaration.
+@class ITLibMediaItem;
+
+// Forward declaration.
+@class ITLibPlaylist;
+
+// Forward declaration.
+@class ITLibArtwork;
+
+// Forward declaration.
+@class ITLibLibraryData;
+
+/*!
+    @enum           ITLibExportFeature
+    @abstract       These constants describe the features supported by a given iTunes library.
+    @constant       ITLibExportFeatureNone
+                        No features are supported
+*/
+typedef NS_ENUM( NSUInteger, ITLibExportFeature )
+{
+    ITLibExportFeatureNone = 0
+};
+
+/*! 
+	@abstract A class representing an iTunes library whose metadata is being queried.
+*/
+ITLIB_EXPORT @interface ITLibrary : NSObject
+{
+	void * _impl;
+}
+
+/*! @abstract The version of iTunes being accessed. */
+@property (nonatomic, readonly, copy) NSString* applicationVersion;
+
+/*! @abstract A bitwise OR combination of the features of this library. */
+@property (nonatomic, readonly, assign) ITLibExportFeature features;
+
+/*! @abstract The major version number of this API. */
+@property (nonatomic, readonly, assign) NSUInteger apiMajorVersion;
+
+/*! @abstract The minor version number of this API. */
+@property (nonatomic, readonly, assign) NSUInteger apiMinorVersion;
+
+@property (nonatomic, readonly, copy, nullable) NSURL* mediaFolderLocation ITLIB_AVAILABLE(12.5.2);
+
+/*! @abstract The location of the iTunes music folder. Replaced by mediaFolderLocation. */
+@property (nonatomic, readonly, copy, nullable) NSURL* musicFolderLocation;
+
+/*! @abstract Whether to show content rating labels. */
+@property (nonatomic, readonly, assign, getter = shouldShowContentRating) BOOL showContentRating;
+
+/*! @abstract All media items in the library. */
+@property (nonatomic, readonly, retain) NSArray<ITLibMediaItem *> * allMediaItems;
+
+/*! @abstract All playlists in the library. */
+@property (nonatomic, readonly, retain) NSArray<ITLibPlaylist *> * allPlaylists;
+
+/*!
+	@abstract Creates and initializes an instance of ITLibrary which can be used to retrieve media entities.
+	@discussion Upon initialization of the ITLibrary class, the default iTunes database for the current user will be read and parsed. 
+				At this point all media entities will be cached in memory until the time the object is deallocated.
+	@param requestedAPIVersion The version of the iTunesLibrary API that the application is requesting, provide "1.0" if unknown.
+	@param error A pointer to a variable that will receive an NSError if this method fails. May be nil if caller does not care about error.
+	@return An ITLibrary instance, or nil if this method fails.
+ */
++ (nullable instancetype) libraryWithAPIVersion:(NSString*)requestedAPIVersion error:(NSError **)error;
+
+/*!
+	@abstract Initializes an instance of ITLibrary which can be used to retrieve media entities.
+	@discussion Upon initialization of the ITLibrary class, the default iTunes database for the current user will be read and parsed. 
+				At this point all media entities will be cached in memory until the time the object is deallocated.
+	@param requestedAPIVersion The version of the iTunesLibrary API that the application is requesting, provide "1.0" if unknown.
+	@param error A pointer to a variable that will receive an NSError if this method fails. May be nil if caller does not care about error.
+	@return An ITLibrary instance, or nil if this method fails.
+ */
+- (nullable instancetype) initWithAPIVersion:(NSString*)requestedAPIVersion error:(NSError **)error;
+
+/*! 
+	@abstract Retrieves the artwork from a media file. 
+	@param mediaFileURL The URL of the media file whose artwork should be extracted.
+	@return A ITLibArtwork instance represeting the media file artwork, or nil if the artwork was not found or could not be extracted.
+ */
+- (nullable ITLibArtwork*) artworkForMediaFile:(NSURL*)mediaFileURL;
+
+/*!
+	@abstract Refreshes the data used by the framework.
+	@return YES if the data was reloaded, false if an error occurred.
+ */
+- (BOOL) reloadData;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/iTunesLibrary.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/iTunesLibrary.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/iTunesLibrary.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/iTunesLibrary.h	2018-05-25 17:16:05.000000000 -0700
@@ -0,0 +1,22 @@
+/*!
+	@header		iTunesLibrary.h
+
+	@copyright	(c) 2012-2014 Apple Inc. All rights reserved.
+*/
+
+#ifndef ITUNESLIBRARY_H
+#define ITUNESLIBRARY_H
+
+#import <Foundation/Foundation.h>
+
+#import <iTunesLibrary/ITLibDefines.h>
+#import <iTunesLibrary/ITLibAlbum.h>
+#import <iTunesLibrary/ITLibArtist.h>
+#import <iTunesLibrary/ITLibArtwork.h>
+#import <iTunesLibrary/ITLibMediaEntity.h>
+#import <iTunesLibrary/ITLibMediaItem.h>
+#import <iTunesLibrary/ITLibMediaItemVideoInfo.h>
+#import <iTunesLibrary/ITLibPlaylist.h>
+#import <iTunesLibrary/ITLibrary.h>
+
+#endif	/* ITUNESLIBRARY_H */

```