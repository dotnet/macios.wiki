#MediaPlayer.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h	2020-08-13 09:33:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h	2020-06-06 01:19:38.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <MediaPlayer/MediaPlayerDefines.h>
 
+#if MP_HAS_AVMEDIASELECTION
 #import <AVFoundation/AVMediaSelectionGroup.h>
 #import <AVFoundation/AVMediaSelection.h>
 #import <AVFoundation/AVMediaFormat.h>
@@ -36,3 +37,4 @@
 @end
 
 NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h	2020-08-13 13:18:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h	2020-08-10 13:41:14.000000000 -0400
@@ -17,7 +17,7 @@
 /// developer might want to represent include song files, streaming audio URLs,
 /// or radio stations.
 MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
-API_UNAVAILABLE(watchos)
+MP_PROHIBITED(watchos)
 @interface MPContentItem : NSObject
 
 /// Designated initializer. A unique identifier is required to identify the item
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2020-08-10 13:41:14.000000000 -0400
@@ -10,24 +10,18 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-MP_EXTERN NSString * const MPErrorDomain MP_API(ios(9.3), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPErrorDomain MP_API(ios(9.3), macos(10.12.2)) MP_PROHIBITED(watchos);
 
 // error codes for the MPErrorDomain
 typedef NS_ENUM(NSInteger, MPErrorCode) {
-    MPErrorUnknown                              = 0,
-    // the user has not granted permission for this request.
-    MPErrorPermissionDenied                     = 1,
-    // the user has not enabled this capability
-    MPErrorCloudServiceCapabilityMissing        = 2,
-    // the device could not connect to the network
-    MPErrorNetworkConnectionFailed              = 3,
-    // the id could not be found in the current storefront
-    MPErrorNotFound                             = 4,
-    // the request is not supported (ex: trying to add items to a smart playlist)
-    MPErrorNotSupported                         = 5,
-    // the request was cancelled before it could complete
-    MPErrorCancelled            MP_API(ios(10.1), tvos(10.1), watchos(5.0), macos(10.14.2))     = 6,
-    MPErrorRequestTimedOut      MP_API(ios(10.3), tvos(10.3), watchos(5.0), macos(10.14.2))     = 7,
-} MP_API(ios(9.3), tvos(9.0), watchos(5.0), macos(10.14.2));
+    MPErrorUnknown,
+    MPErrorPermissionDenied,                        // the user has not granted permission for this request.
+    MPErrorCloudServiceCapabilityMissing,           // the user has not enabled this capability
+    MPErrorNetworkConnectionFailed,                 // the device could not connect to the network
+    MPErrorNotFound,                                // the id could not be found in the current storefront
+    MPErrorNotSupported,                            // the request is not supported (ex: trying to add items to a smart playlist)
+    MPErrorCancelled MP_API(ios(10.1)),             // the request was cancelled before it could complete
+    MPErrorRequestTimedOut MP_API(ios(10.3)),
+} MP_API(ios(9.3), macos(10.14.2)) MP_PROHIBITED(watchos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h	2020-08-10 13:41:15.000000000 -0400
@@ -17,8 +17,8 @@
 // An MPMediaEntity represents an abstract member of an MPMediaLibrary.
 // Concrete subclasses are MPMediaItem and MPMediaItemCollection.
 
-MP_API(ios(4.2), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
+MP_API(ios(4.2))
+MP_PROHIBITED(tvos, macos)
 @interface MPMediaEntity : NSObject <NSSecureCoding>
 
 // Returns YES for properties which can be used to construct MPMediaPropertyPredicates.
@@ -26,14 +26,10 @@
 
 // Executes a provided block with the fetched values for the given item properties, or nil if no value is available for a property.
 // In some cases, enumerating the values for multiple properties can be more efficient than fetching each individual property with -valueForProperty:.
-- (void)enumerateValuesForProperties:(NSSet<NSString *> *)properties usingBlock:(void (^)(NSString *property, id value, BOOL *stop))block
-    MP_API(ios(4.0))
-    API_UNAVAILABLE(tvos, watchos, macos);
+- (void)enumerateValuesForProperties:(NSSet<NSString *> *)properties usingBlock:(void (^)(NSString *property, id value, BOOL *stop))block MP_API(ios(4.0));
 
 // Read-only support for Objective-C subscripting syntax with MPMediaEntity property constants.
-- (nullable id)objectForKeyedSubscript:(id)key
-    MP_API(ios(8.0), tvos(14.0))
-    API_UNAVAILABLE(watchos, macos);
+- (nullable id)objectForKeyedSubscript:(id)key MP_API(ios(8.0));
 
 // Returns the value for the given entity property.
 // MPMediaItem and MPMediaPlaylist have their own properties
@@ -41,12 +37,8 @@
 
 #pragma mark - Properties
 
-MP_EXTERN NSString * const MPMediaEntityPropertyPersistentID                        // filterable
-    MP_API(ios(4.2), tvos(9.0), macos(10.12.2))
-    API_UNAVAILABLE(watchos);
-@property (nonatomic, readonly) MPMediaEntityPersistentID persistentID
-    MP_API(ios(7.0), tvos(14.0))
-    API_UNAVAILABLE(watchos, macos);
+MP_EXTERN NSString * const MPMediaEntityPropertyPersistentID MP_API(ios(4.2));        // filterable
+@property (nonatomic, readonly) MPMediaEntityPersistentID persistentID MP_API(ios(7.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2020-08-21 13:06:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2020-08-10 13:41:14.000000000 -0400
@@ -12,234 +12,186 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class MPMediaItemArtwork;
+@class NSImage, UIImage, MPMediaItemArtwork;
 
 typedef NS_OPTIONS(NSUInteger, MPMediaType) {
     // audio
-    MPMediaTypeMusic                                                                    = 1 << 0,
-    MPMediaTypePodcast                                                                  = 1 << 1,
-    MPMediaTypeAudioBook                                                                = 1 << 2,
-    MPMediaTypeAudioITunesU MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 3,
-    MPMediaTypeAnyAudio                                                                 = 0x00ff,
+    MPMediaTypeMusic                                            = 1 << 0,
+    MPMediaTypePodcast                                          = 1 << 1,
+    MPMediaTypeAudioBook                                        = 1 << 2,
+    MPMediaTypeAudioITunesU MP_API(ios(5.0), macos(10.12.2))    = 1 << 3,
+    MPMediaTypeAnyAudio                                         = 0x00ff,
     
     // video
-    MPMediaTypeMovie        MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 8,
-    MPMediaTypeTVShow       MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 9,
-    MPMediaTypeVideoPodcast MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 10,
-    MPMediaTypeMusicVideo   MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 11,
-    MPMediaTypeVideoITunesU MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 12,
-    MPMediaTypeHomeVideo    MP_API(ios(7.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 13,
-    MPMediaTypeAnyVideo     MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 0xff00,
+    MPMediaTypeMovie        MP_API(ios(5.0), macos(10.12.2))    = 1 << 8,
+    MPMediaTypeTVShow       MP_API(ios(5.0), macos(10.12.2))    = 1 << 9,
+    MPMediaTypeVideoPodcast MP_API(ios(5.0), macos(10.12.2))    = 1 << 10,
+    MPMediaTypeMusicVideo   MP_API(ios(5.0), macos(10.12.2))    = 1 << 11,
+    MPMediaTypeVideoITunesU MP_API(ios(5.0), macos(10.12.2))    = 1 << 12,
+    MPMediaTypeHomeVideo    MP_API(ios(7.0), macos(10.12.2))    = 1 << 13,
+    MPMediaTypeAnyVideo     MP_API(ios(5.0), macos(10.12.2))    = 0xff00,
     
-    MPMediaTypeAny                                                                      = ~0UL
-} MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+    MPMediaTypeAny                                     = ~0UL
+} MP_API(ios(3.0), tvos(9.0), macos(10.12.2)) MP_PROHIBITED(watchos);
 
 // An MPMediaItem represents a single piece of media in an MPMediaLibrary.
 // Media items have a unique identifier which persists across application launches.
 
-MP_API(ios(3.0), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
+MP_API(ios(3.0))
+MP_PROHIBITED(tvos, macos, watchos)
 @interface MPMediaItem : MPMediaEntity
 
 #pragma mark - Properties
 
 // Properties marked filterable can also be used to build MPMediaPropertyPredicates (see MPMediaQuery.h).
 
-MP_EXTERN NSString * const MPMediaItemPropertyPersistentID                                                              // filterable
-    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyPersistentID MP_API(ios(4.2), macos(10.12.2));                            // filterable
 @property (nonatomic, readonly) MPMediaEntityPersistentID persistentID MP_API(ios(5.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyMediaType                                                                 // filterable
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyMediaType;                                                                // filterable
 @property (nonatomic, readonly) MPMediaType mediaType MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyTitle                                                                     // filterable
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyTitle;                                                                    // filterable
 @property (nonatomic, readonly, nullable) NSString *title MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumTitle
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));                                                          // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumTitle;                                                               // filterable
 @property (nonatomic, readonly, nullable) NSString *albumTitle MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumPersistentID                                                         // filterable
-    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumPersistentID MP_API(ios(4.2), macos(10.12.2));                       // filterable
 @property (nonatomic, readonly) MPMediaEntityPersistentID albumPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyArtist                                                                    // filterable
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyArtist;                                                                   // filterable
 @property (nonatomic, readonly, nullable) NSString *artist MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyArtistPersistentID                                                        // filterable
-    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyArtistPersistentID MP_API(ios(4.2), macos(10.12.2));                      // filterable
 @property (nonatomic, readonly) MPMediaEntityPersistentID artistPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumArtist                                                               // filterable
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumArtist;                                                              // filterable
 @property (nonatomic, readonly, nullable) NSString *albumArtist MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumArtistPersistentID                                                   // filterable
-    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumArtistPersistentID MP_API(ios(4.2), macos(10.12.2));                 // filterable
 @property (nonatomic, readonly) MPMediaEntityPersistentID albumArtistPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyGenre                                                                     // filterable
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyGenre;                                                                    // filterable
 @property (nonatomic, readonly, nullable) NSString *genre MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyGenrePersistentID                                                         // filterable
-    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyGenrePersistentID MP_API(ios(4.2), macos(10.12.2));                       // filterable
 @property (nonatomic, readonly) MPMediaEntityPersistentID genrePersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyComposer                                                                  // filterable
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyComposer;                                                                 // filterable
 @property (nonatomic, readonly, nullable) NSString *composer MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyComposerPersistentID                                                      // filterable
-    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyComposerPersistentID MP_API(ios(4.2), macos(10.12.2));                    // filterable
 @property (nonatomic, readonly) MPMediaEntityPersistentID composerPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyPlaybackDuration
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyPlaybackDuration;
 @property (nonatomic, readonly) NSTimeInterval playbackDuration MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumTrackNumber
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumTrackNumber;
 @property (nonatomic, readonly) NSUInteger albumTrackNumber MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumTrackCount
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumTrackCount;
 @property (nonatomic, readonly) NSUInteger albumTrackCount MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyDiscNumber
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyDiscNumber;
 @property (nonatomic, readonly) NSUInteger discNumber MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyDiscCount
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyDiscCount;
 @property (nonatomic, readonly) NSUInteger discCount MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyArtwork
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.13.2));
+MP_EXTERN NSString * const MPMediaItemPropertyArtwork MP_API(ios(3.0), macos(10.13.2));
 @property (nonatomic, readonly, nullable) MPMediaItemArtwork *artwork MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyIsExplicit
-    MP_API(ios(7.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyIsExplicit MP_API(ios(7.0), macos(10.12.2));
 @property (nonatomic, readonly, getter = isExplicitItem) BOOL explicitItem MP_API(ios(10.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyLyrics
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyLyrics;
 @property (nonatomic, readonly, nullable) NSString *lyrics MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyIsCompilation                                                             // filterable
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyIsCompilation;                                                            // filterable
 @property (nonatomic, readonly, getter = isCompilation) BOOL compilation MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyReleaseDate
-    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyReleaseDate MP_API(ios(4.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSDate *releaseDate MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyBeatsPerMinute
-    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyBeatsPerMinute MP_API(ios(4.0), macos(10.12.2));
 @property (nonatomic, readonly) NSUInteger beatsPerMinute MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyComments
-    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyComments MP_API(ios(4.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *comments MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAssetURL
-    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyAssetURL MP_API(ios(4.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSURL *assetURL MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyIsCloudItem                                                               // filterable
-    MP_API(ios(6.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyIsCloudItem MP_API(ios(6.0), macos(10.12.2));                             // filterable
 @property (nonatomic, readonly, getter = isCloudItem) BOOL cloudItem MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyHasProtectedAsset                                                         // filterable
-    MP_API(ios(9.2), tvos(9.2), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyHasProtectedAsset MP_API(ios(9.2), macos(10.12.2));                       // filterable
 @property (nonatomic, readonly, getter = hasProtectedAsset) BOOL protectedAsset MP_API(ios(9.2));
 
-MP_EXTERN NSString * const MPMediaItemPropertyPodcastTitle                                                              // filterable
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyPodcastTitle;                                                             // filterable
 @property (nonatomic, readonly, nullable) NSString *podcastTitle MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyPodcastPersistentID                                                       // filterable
-    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyPodcastPersistentID MP_API(ios(4.2), macos(10.12.2));                     // filterable
 @property (nonatomic, readonly) MPMediaEntityPersistentID podcastPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyPlayCount                                                                 // filterable
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyPlayCount;                                                                // filterable
 @property (nonatomic, readonly) NSUInteger playCount MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertySkipCount
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertySkipCount;
 @property (nonatomic, readonly) NSUInteger skipCount MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyRating
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyRating;
 @property (nonatomic, readonly) NSUInteger rating MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyLastPlayedDate
-    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyLastPlayedDate;
 @property (nonatomic, readonly, nullable) NSDate *lastPlayedDate MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyUserGrouping
-    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyUserGrouping MP_API(ios(4.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *userGrouping MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyBookmarkTime
-    MP_API(ios(6.0), tvos(9.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyBookmarkTime MP_API(ios(6.0), macos(10.12.2));
 @property (nonatomic, readonly) NSTimeInterval bookmarkTime MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyDateAdded
-    MP_API(ios(10.0), tvos(10.0), watchos(5.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyDateAdded MP_API(ios(10.0), macos(10.12.2));
 @property (nonatomic, readonly) NSDate *dateAdded MP_API(ios(10.0));
 
 // Matches the id used by MPMusicPlayerController to enqueue store tracks
-MP_EXTERN NSString * const MPMediaItemPropertyPlaybackStoreID
-    MP_API(ios(10.3), tvos(10.3), watchos(5.0), macos(10.13));
+MP_EXTERN NSString * const MPMediaItemPropertyPlaybackStoreID MP_API(ios(10.3));
 @property (nonatomic, readonly) NSString *playbackStoreID MP_API(ios(10.3));
 
 @end
 
 //-----------------------------------------------------
 
-@class NSImage, UIImage;
-
 MP_API(ios(3.0), tvos(9.0), macos(10.12.2), watchos(5.0))
 @interface MPMediaItemArtwork : NSObject
 
-MP_INIT_UNAVAILABLE
-
 #if TARGET_OS_IPHONE
 
-- (instancetype)initWithBoundsSize:(CGSize)boundsSize requestHandler:(UIImage *(^)(CGSize size))requestHandler
-    MP_API(ios(10.0), tvos(10.0), watchos(5.0))
-    NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithBoundsSize:(CGSize)boundsSize requestHandler:(UIImage *(^)(CGSize size))requestHandler NS_DESIGNATED_INITIALIZER MP_API(ios(10.0), tvos(10.0));
 
 // Returns the artwork image for an item at a given size (in points).
 - (nullable UIImage *)imageWithSize:(CGSize)size;
 
 #else
 
-- (instancetype)initWithBoundsSize:(CGSize)boundsSize requestHandler:(NSImage *(^)(CGSize size))requestHandler
-    MP_API(macos(10.12.2))
-    NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithBoundsSize:(CGSize)boundsSize requestHandler:(NSImage *(^)(CGSize size))requestHandler NS_DESIGNATED_INITIALIZER MP_API(ios(10.12.2));
 
 // Returns the artwork image for an item at a given size (in points).
-- (nullable NSImage *)imageWithSize:(CGSize)size
-    MP_API(macos(10.12.2));
+- (nullable NSImage *)imageWithSize:(CGSize)size MP_API(ios(10.12.2));
 
 #endif
 
 @property (nonatomic, readonly) CGRect bounds; // The bounds of the full size image (in points).
-
-// MARK: - Deprecated
-
 @property (nonatomic, readonly) CGRect imageCropRect MP_DEPRECATED("cropRect is no longer used", ios(3.0, 10.0));
 
 #if TARGET_OS_IPHONE
 - (instancetype)initWithImage:(UIImage *)image MP_DEPRECATED("Use -initWithBoundsSize:requestHandler:", ios(5.0, 10.0));
 #endif
 
+- (id)init NS_UNAVAILABLE;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItemCollection.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItemCollection.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItemCollection.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItemCollection.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,42 +0,0 @@
-//
-//  MPMediaItemCollection.h
-//  MediaPlayer
-//
-//  Copyright 2008 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-#import <MediaPlayer/MPMediaEntity.h>
-#import <MediaPlayer/MPMediaItem.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-// An MPMediaItemCollection is a collection of related MPMediaItems in a media library.
-
-MP_API(ios(3.0))
-API_UNAVAILABLE(tvos, watchos, macos)
-@interface MPMediaItemCollection : MPMediaEntity
-
-// Creates a media item collection by copying an array of MPMediaItems.
-+ (MPMediaItemCollection *)collectionWithItems:(NSArray<MPMediaItem *> *)items;
-
-- (instancetype)initWithItems:(NSArray<MPMediaItem *> *)items NS_DESIGNATED_INITIALIZER;
-
-// Returns the MPMediaItems in the collection.
-@property (nonatomic, readonly) NSArray<MPMediaItem *> *items;
-
-// Returns an item representative of other items in the collection.
-// This item can be used for common item properties in the collection, often more efficiently than fetching an item out of the items array.
-@property (nonatomic, readonly, nullable) MPMediaItem *representativeItem;
-
-// Returns the number of items in the collection.
-// In some cases, this is more efficient than fetching the items array and asking for the count.
-@property (nonatomic, readonly) NSUInteger count;
-
-// Returns the types of media which the collection holds.
-@property (nonatomic, readonly) MPMediaType mediaTypes;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,70 +0,0 @@
-//
-//  MPMediaLibrary.h
-//  MediaPlayer
-//
-//  Copyright 2008 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class MPMediaEntity;
-@class MPMediaQuery;
-@class MPMediaPlaylist;
-@class MPMediaPlaylistCreationMetadata;
-
-// MPMediaLibrary represents a collection of media on a device, and can be used 
-// to fetch items and playlists from the user's synced iTunes library.
-// 
-// See MPMediaQuery.h for a list of common queries or to build a custom query 
-// from a chain of filter predicates.
-
-// -----------------------------------------------------------------------------
-
-typedef NS_ENUM(NSInteger, MPMediaLibraryAuthorizationStatus) {
-    MPMediaLibraryAuthorizationStatusNotDetermined = 0,
-    MPMediaLibraryAuthorizationStatusDenied,
-    MPMediaLibraryAuthorizationStatusRestricted,
-    MPMediaLibraryAuthorizationStatusAuthorized,
-} MP_API(ios(9.3)) API_UNAVAILABLE(tvos, watchos, macos);
-
-MP_API(ios(3.0))
-API_UNAVAILABLE(tvos, watchos, macos)
-@interface MPMediaLibrary : NSObject <NSSecureCoding>
-
-+ (MPMediaLibrary *)defaultMediaLibrary;
-
-// Returns the date at which the media library was last modified.
-@property (nonatomic, readonly) NSDate *lastModifiedDate;
-
-// MPMediaLibraryDidChangeNotification will be posted when a sync happens.
-- (void)beginGeneratingLibraryChangeNotifications;
-- (void)endGeneratingLibraryChangeNotifications;
-
-+ (MPMediaLibraryAuthorizationStatus)authorizationStatus MP_API(ios(9.3));
-+ (void)requestAuthorization:(void (^)(MPMediaLibraryAuthorizationStatus status))handler MP_API(ios(9.3));
-
-- (void)addItemWithProductID:(NSString *)productID completionHandler:(nullable void (^)(NSArray <__kindof MPMediaEntity *> *entities, NSError * __nullable error))completionHandler MP_API(ios(9.3));
-
-/*!
- * Finds the playlist associated with the UUID.
- * If the playlist exists, the creation metadata is ignored.
- * If no such playlist exists and creation metadata is valid, a playlist associated the UUID will be created.
- *
- * @discussion The UUID should typically be pre-generated to avoid creating a new playlist with every call.
- */
-
-- (void)getPlaylistWithUUID:(NSUUID *)uuid creationMetadata:(nullable MPMediaPlaylistCreationMetadata *)creationMetadata completionHandler:(void (^)(MPMediaPlaylist * __nullable playlist, NSError * __nullable error))completionHandler MP_API(ios(9.3));
-
-@end
-
-
-// -----------------------------------------------------------------------------
-// Notifications
-
-// Any items or playlists which were previously cached should be re-evaluated from queries when MPMediaLibraryDidChangeNotification is posted.
-MP_EXTERN NSString * const MPMediaLibraryDidChangeNotification API_UNAVAILABLE(tvos, watchos, macos);
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,56 +0,0 @@
-//
-//  MPMediaPickerController.h
-//  MediaPlayer
-//
-//  Copyright 2008 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-
-#if MP_HAS_UIKIT
-
-#import <UIKit/UIKit.h>
-#import <MediaPlayer/MPMediaItem.h>
-#import <MediaPlayer/MPMediaItemCollection.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@protocol MPMediaPickerControllerDelegate;
-
-// MPMediaPickerController is a UIViewController for visually selecting media items.
-// To display it, present it modally on an existing view controller.
-MP_API(ios(3.0))
-API_UNAVAILABLE(watchos)
-MP_UNAVAILABLE(tvos, macos)
-@interface MPMediaPickerController : UIViewController
-
-- (instancetype)initWithMediaTypes:(MPMediaType)mediaTypes NS_DESIGNATED_INITIALIZER;
-@property (nonatomic, readonly) MPMediaType mediaTypes;
-
-@property (nonatomic, weak, nullable) id<MPMediaPickerControllerDelegate> delegate;
-
-@property (nonatomic) BOOL allowsPickingMultipleItems; // default is NO
-
-@property (nonatomic) BOOL showsCloudItems MP_API(ios(6.0)); // default is YES
-
-@property (nonatomic) BOOL showsItemsWithProtectedAssets MP_API(ios(9.2)); // default is YES
-
-@property (nonatomic, copy, nullable) NSString *prompt; // displays a prompt for the user above the navigation bar buttons
-
-@end
-
-MP_UNAVAILABLE(tvos, macos)
-API_UNAVAILABLE(watchos)
-@protocol MPMediaPickerControllerDelegate<NSObject>
-@optional
-
-// It is the delegate's responsibility to dismiss the modal view controller on the parent view controller.
-
-- (void)mediaPicker:(MPMediaPickerController *)mediaPicker didPickMediaItems:(MPMediaItemCollection *)mediaItemCollection;
-- (void)mediaPickerDidCancel:(MPMediaPickerController *)mediaPicker;
-
-@end
-
-NS_ASSUME_NONNULL_END
-
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,47 +0,0 @@
-//
-//  MPMediaPlayback.h
-//  MediaPlayer
-//
-//  Copyright 2009-2010 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-
-MP_API(ios(3.0), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
-@protocol MPMediaPlayback
-
-// Prepares the current queue for playback, interrupting any active (non-mixible) audio sessions.
-// Automatically invoked when -play is called if the player is not already prepared.
-- (void)prepareToPlay;
-
-// Returns YES if prepared for playback.
-@property(nonatomic, readonly) BOOL isPreparedToPlay;
-
-// Plays items from the current queue, resuming paused playback if possible.
-- (void)play;
-
-// Pauses playback if playing.
-- (void)pause;
-
-// Ends playback. Calling -play again will start from the beginnning of the queue.
-- (void)stop;
-
-// The current playback time of the now playing item in seconds.
-@property(nonatomic) NSTimeInterval currentPlaybackTime;
-
-// The current playback rate of the now playing item. Default is 1.0 (normal speed).
-// Pausing will set the rate to 0.0. Setting the rate to non-zero implies playing.
-@property(nonatomic) float currentPlaybackRate;
-
-// The seeking rate will increase the longer scanning is active.
-- (void)beginSeekingForward;
-- (void)beginSeekingBackward;
-- (void)endSeeking;
-
-@end
-
-// Posted when the prepared state changes of an object conforming to the MPMediaPlayback protocol changes.
-// This supersedes MPMoviePlayerContentPreloadDidFinishNotification.
-MP_EXTERN NSString * const MPMediaPlaybackIsPreparedToPlayDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0));
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h	2020-08-13 13:18:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,82 +0,0 @@
-//
-//  MPMediaPlaylist.h
-//  MediaPlayer
-//
-//  Copyright 2008 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-#import <MediaPlayer/MPMediaItemCollection.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class MPMediaItem;
-
-// A playlist may have any number of MPMediaPlaylistAttributes associated.
-typedef NS_OPTIONS(NSUInteger, MPMediaPlaylistAttribute) {
-    MPMediaPlaylistAttributeNone    = 0,
-    MPMediaPlaylistAttributeOnTheGo = (1 << 0), // if set, the playlist was created on a device rather than synced from iTunes
-    MPMediaPlaylistAttributeSmart   = (1 << 1),
-    MPMediaPlaylistAttributeGenius  = (1 << 2)
-} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
-
-// An MPMediaPlaylist is a collection of related MPMediaItems in an MPMediaLibrary.
-// Playlists have a unique identifier which persists across application launches.
-MP_API(ios(3.0))
-API_UNAVAILABLE(tvos, watchos, macos)
-@interface MPMediaPlaylist : MPMediaItemCollection
-
-#pragma mark - Properties
-
-// Properties marked filterable can also be used to build MPMediaPropertyPredicates (see MPMediaQuery.h).
-
-MP_EXTERN NSString * const MPMediaPlaylistPropertyPersistentID;                             // filterable
-@property (nonatomic, readonly) MPMediaEntityPersistentID persistentID MP_API(ios(7.0));
-
-MP_EXTERN NSString * const MPMediaPlaylistPropertyCloudGlobalID MP_API(ios(9.0));           // filterable
-@property (nonatomic, readonly, nullable) NSString *cloudGlobalID MP_API(ios(14.0));
-
-MP_EXTERN NSString * const MPMediaPlaylistPropertyName;                                     // filterable
-@property (nonatomic, readonly, nullable) NSString *name MP_API(ios(7.0));
-
-MP_EXTERN NSString * const MPMediaPlaylistPropertyPlaylistAttributes;                       // filterable
-@property (nonatomic, readonly) MPMediaPlaylistAttribute playlistAttributes MP_API(ios(7.0));
-
-// For playlists with attribute MPMediaPlaylistAttributeGenius, the seedItems are the MPMediaItems which were used to the generate the playlist.
-// Returns nil for playlists without MPMediaPlaylistAttributeGenius set.
-MP_EXTERN NSString * const MPMediaPlaylistPropertySeedItems;
-@property (nonatomic, readonly, nullable) NSArray<MPMediaItem *> *seedItems MP_API(ios(8.0));
-
-MP_EXTERN NSString * const MPMediaPlaylistPropertyDescriptionText MP_API(ios(9.3));
-@property (nonatomic, readonly, nullable) NSString *descriptionText MP_API(ios(9.3));
-
-MP_EXTERN NSString * const MPMediaPlaylistPropertyAuthorDisplayName MP_API(ios(9.3));
-@property (nonatomic, readonly, nullable) NSString *authorDisplayName MP_API(ios(9.3));
-
-- (void)addItemWithProductID:(NSString *)productID completionHandler:(nullable void (^)(NSError * __nullable error))completionHandler
-    MP_API(ios(9.3))
-    MP_UNAVAILABLE(macos);
-- (void)addMediaItems:(NSArray<MPMediaItem *> *)mediaItems completionHandler:(nullable void (^)(NSError * __nullable error))completionHandler
-    MP_API(ios(9.3))
-    MP_UNAVAILABLE(macos);
-
-@end
-
-MP_API(ios(9.3))
-API_UNAVAILABLE(tvos, watchos, macos)
-@interface MPMediaPlaylistCreationMetadata : NSObject
-
-MP_INIT_UNAVAILABLE
-
-- (instancetype)initWithName:(NSString *)name NS_DESIGNATED_INITIALIZER;
-
-/// The display name of the playlist.
-@property (nonatomic, readonly, copy) NSString *name;
-/// Defaults to the requesting app's display name.
-@property (null_resettable, nonatomic, copy) NSString *authorDisplayName;
-@property (nonatomic, copy) NSString *descriptionText;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuery.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuery.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuery.h	2020-08-21 12:57:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuery.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,120 +0,0 @@
-//
-//  MPMediaQuery.h
-//  MediaPlayer
-//
-//  Copyright 2008 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-#import <MediaPlayer/MPMediaItem.h>
-#import <MediaPlayer/MPMediaItemCollection.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class MPMediaPredicate;
-@class MPMediaQuerySection;
-
-typedef NS_ENUM(NSInteger, MPMediaGrouping) {
-    MPMediaGroupingTitle,
-    MPMediaGroupingAlbum,
-    MPMediaGroupingArtist,
-    MPMediaGroupingAlbumArtist,
-    MPMediaGroupingComposer,
-    MPMediaGroupingGenre,
-    MPMediaGroupingPlaylist,
-    MPMediaGroupingPodcastTitle
-} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
-
-// MPMediaQuery represents a collection of items or playlists determined by a chain of MPMediaPredicate objects.
-MP_API(ios(3.0))
-API_UNAVAILABLE(tvos, watchos, macos)
-@interface MPMediaQuery : NSObject <NSSecureCoding, NSCopying>
-
-- (instancetype)initWithFilterPredicates:(nullable NSSet<MPMediaPredicate *> *)filterPredicates NS_DESIGNATED_INITIALIZER;
-@property (nonatomic, strong, nullable) NSSet<MPMediaPredicate *> *filterPredicates;
-
-- (void)addFilterPredicate:(MPMediaPredicate *)predicate;
-- (void)removeFilterPredicate:(MPMediaPredicate *)predicate;
-
-// Returns an array of MPMediaItems matching the query filter predicates.
-// If no items match this method returns an empty array, otherwise returns nil if an error prevents the items from being fetched.
-@property (nonatomic, readonly, nullable) NSArray<MPMediaItem *> *items;
-
-// Returns an array of MPMediaItemCollections matching the query filter predicates. The collections are grouped by the groupingType.
-@property (nonatomic, readonly, nullable) NSArray<MPMediaItemCollection *> *collections;
-
-// The property used to group collections, defaults to MPMediaGroupingTitle.
-@property (nonatomic) MPMediaGrouping groupingType;
-
-// Returns an array of MPMediaQuerySection instances representing the section grouping of the query's items or collections.
-// May be nil in cases where no section grouping of the items or collections is appropriate.
-@property (nonatomic, readonly, nullable) NSArray<MPMediaQuerySection *> *itemSections MP_API(ios(4.2));
-@property (nonatomic, readonly, nullable) NSArray<MPMediaQuerySection *> *collectionSections MP_API(ios(4.2));
-
-// Base queries which can be used directly or as the basis for custom queries.
-// The groupingType for these queries is preset to the appropriate type for the query.
-+ (MPMediaQuery *)albumsQuery;
-+ (MPMediaQuery *)artistsQuery;
-+ (MPMediaQuery *)songsQuery;
-+ (MPMediaQuery *)playlistsQuery;
-+ (MPMediaQuery *)podcastsQuery;
-+ (MPMediaQuery *)audiobooksQuery;
-+ (MPMediaQuery *)compilationsQuery;
-+ (MPMediaQuery *)composersQuery;
-+ (MPMediaQuery *)genresQuery;
-
-@end
-
-// ------------------------------------------------------------------------
-// MPMediaPredicate is an abstract class that allows filtering media in an MPMediaQuery.
-// See the concrete subclass MPMediaPropertyPredicate for filtering options.
-
-MP_API(ios(3.0))
-API_UNAVAILABLE(tvos, watchos, macos)
-@interface MPMediaPredicate : NSObject <NSSecureCoding> {}
-@end
-
-// ------------------------------------------------------------------------
-// MPMediaPropertyPredicate allows filtering based on a specific property value of an item or collection.
-// See MPMediaItem.h and MPMediaPlaylist.h for a list of properties.
-
-typedef NS_ENUM(NSInteger, MPMediaPredicateComparison) {
-    MPMediaPredicateComparisonEqualTo,
-    MPMediaPredicateComparisonContains
-} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
-
-MP_API(ios(3.0))
-API_UNAVAILABLE(tvos, watchos, macos)
-@interface MPMediaPropertyPredicate : MPMediaPredicate
-
-+ (MPMediaPropertyPredicate *)predicateWithValue:(nullable id)value forProperty:(NSString *)property; // comparisonType is MPMediaPredicateComparisonEqualTo
-+ (MPMediaPropertyPredicate *)predicateWithValue:(nullable id)value forProperty:(NSString *)property comparisonType:(MPMediaPredicateComparison)comparisonType;
-
-@property (nonatomic, readonly, copy) NSString *property;
-@property (nonatomic, readonly, copy, nullable) id value;
-@property (nonatomic, readonly) MPMediaPredicateComparison comparisonType;
-
-@end
-
-// ------------------------------------------------------------------------
-// Convenience methods to determine item properties corresponding to a given grouping type.
-
-@interface MPMediaItem (MPMediaQueryAdditions)
-
-// Returns the item property for a given grouping type.
-// For example, [MPMediaItem persistentIDPropertyForGroupingType:MPMediaGroupingAlbum] returns MPMediaItemPropertyAlbumPersistentID.
-+ (NSString *)persistentIDPropertyForGroupingType:(MPMediaGrouping)groupingType
-    MP_API(ios(4.2))
-    API_UNAVAILABLE(tvos, watchos, macos);
-
-// Returns the item property to determine a title for a given grouping type.
-// For example, [MPMediaItem titlePropertyForGroupingType:MPMediaGroupingAlbum] returns MPMediaItemPropertyAlbumTitle.
-// Note that distinct collections will not necessarily have unique titles, e.g. an album may exist with the title "Greatest Hits" for multiple artists.
-+ (NSString *)titlePropertyForGroupingType:(MPMediaGrouping)groupingType
-    MP_API(ios(4.2))
-    API_UNAVAILABLE(tvos, watchos, macos);
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuerySection.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuerySection.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuerySection.h	2020-08-13 13:18:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuerySection.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,26 +0,0 @@
-//
-//  MPMediaQuerySection.h
-//  MediaPlayer
-//
-//  Copyright 2010 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-// An MPMediaQuerySection object represents a single section grouping for a query.
-MP_API(ios(4.2))
-API_UNAVAILABLE(tvos, watchos, macos)
-@interface MPMediaQuerySection : NSObject <NSSecureCoding, NSCopying>
-
-// The localized title of the section grouping.
-@property (nonatomic, copy, readonly) NSString *title;
-
-// The range in the query's corresponding collections or items array represented by this section.
-@property (nonatomic, assign, readonly) NSRange range;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h	2020-08-21 13:22:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,421 +0,0 @@
-//
-//  MPMoviePlayerController.h
-//  MediaPlayer
-//
-//  Copyright 2008-2015 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-
-#if MP_HAS_UIKIT
-
-#import <Foundation/Foundation.h>
-#import <MediaPlayer/MPMediaPlayback.h>
-#import <UIKit/UIKit.h>
-
-MP_DEPRECATED_BEGIN("Use AVPlayerViewController in AVKit", ios(3.2, 9.0))
-MP_UNAVAILABLE_BEGIN(watchos, macos)
-
-@class MPMovieAccessLog, MPMovieErrorLog;
-
-// -----------------------------------------------------------------------------
-// Types
-
-typedef NS_ENUM(NSInteger, MPMovieScalingMode) {
-    MPMovieScalingModeNone,       // No scaling
-    MPMovieScalingModeAspectFit,  // Uniform scale until one dimension fits
-    MPMovieScalingModeAspectFill, // Uniform scale until the movie fills the visible bounds. One dimension may have clipped contents
-    MPMovieScalingModeFill        // Non-uniform scale. Both render dimensions will exactly match the visible bounds
-} MP_UNAVAILABLE(tvos);
-
-typedef NS_ENUM(NSInteger, MPMoviePlaybackState) {
-    MPMoviePlaybackStateStopped,
-    MPMoviePlaybackStatePlaying,
-    MPMoviePlaybackStatePaused,
-    MPMoviePlaybackStateInterrupted,
-    MPMoviePlaybackStateSeekingForward,
-    MPMoviePlaybackStateSeekingBackward
-} MP_UNAVAILABLE(tvos);
-
-typedef NS_OPTIONS(NSUInteger, MPMovieLoadState) {
-    MPMovieLoadStateUnknown        = 0,
-    MPMovieLoadStatePlayable       = 1 << 0,
-    MPMovieLoadStatePlaythroughOK  = 1 << 1, // Playback will be automatically started in this state when shouldAutoplay is YES
-    MPMovieLoadStateStalled        = 1 << 2, // Playback will be automatically paused in this state, if started
-} MP_UNAVAILABLE(tvos);
-
-typedef NS_ENUM(NSInteger, MPMovieRepeatMode) {
-    MPMovieRepeatModeNone,
-    MPMovieRepeatModeOne
-} MP_UNAVAILABLE(tvos);
-
-typedef NS_ENUM(NSInteger, MPMovieControlStyle) {
-    MPMovieControlStyleNone,       // No controls
-    MPMovieControlStyleEmbedded,   // Controls for an embedded view
-    MPMovieControlStyleFullscreen, // Controls for fullscreen playback
-    
-    MPMovieControlStyleDefault = MPMovieControlStyleEmbedded
-} MP_UNAVAILABLE(tvos);
-
-typedef NS_ENUM(NSInteger, MPMovieFinishReason) {
-    MPMovieFinishReasonPlaybackEnded,
-    MPMovieFinishReasonPlaybackError,
-    MPMovieFinishReasonUserExited
-} MP_UNAVAILABLE(tvos);
-
-// -----------------------------------------------------------------------------
-// Movie Property Types
-
-typedef NS_OPTIONS(NSUInteger, MPMovieMediaTypeMask) {
-    MPMovieMediaTypeMaskNone  = 0,
-    MPMovieMediaTypeMaskVideo = 1 << 0,
-    MPMovieMediaTypeMaskAudio = 1 << 1
-} MP_UNAVAILABLE(tvos);
-
-typedef NS_ENUM(NSInteger, MPMovieSourceType) {
-    MPMovieSourceTypeUnknown,
-    MPMovieSourceTypeFile,     // Local or progressively downloaded network content
-    MPMovieSourceTypeStreaming // Live or on-demand streaming content
-} MP_UNAVAILABLE(tvos);
-
-// -----------------------------------------------------------------------------
-// Movie Player
-// 
-// See MPMediaPlayback.h for the playback methods.
-
-MP_UNAVAILABLE(tvos)
-@interface MPMoviePlayerController : NSObject <MPMediaPlayback>
-
-- (instancetype)initWithContentURL:(NSURL *)url NS_DESIGNATED_INITIALIZER;
-
-@property (nonatomic, copy) NSURL *contentURL;
-
-// The view in which the media and playback controls are displayed.
-@property (nonatomic, readonly) UIView *view;
-
-// A view for customization which is always displayed behind movie content.
-@property (nonatomic, readonly) UIView *backgroundView;
-
-// Returns the current playback state of the movie player.
-@property (nonatomic, readonly) MPMoviePlaybackState playbackState;
-
-// Returns the network load state of the movie player.
-@property (nonatomic, readonly) MPMovieLoadState loadState;
-
-// The style of the playback controls. Defaults to MPMovieControlStyleDefault.
-@property (nonatomic) MPMovieControlStyle controlStyle;
-
-// Determines how the movie player repeats when reaching the end of playback. Defaults to MPMovieRepeatModeNone.
-@property (nonatomic) MPMovieRepeatMode repeatMode;
-
-// Indicates if a movie should automatically start playback when it is likely to finish uninterrupted based on e.g. network conditions. Defaults to YES.
-@property (nonatomic) BOOL shouldAutoplay;
-
-// Determines if the movie is presented in the entire screen (obscuring all other application content). Default is NO.
-// Setting this property to YES before the movie player's view is visible will have no effect.
-@property (nonatomic, getter=isFullscreen) BOOL fullscreen;
-- (void)setFullscreen:(BOOL)fullscreen animated:(BOOL)animated;
-
-// Determines how the content scales to fit the view. Defaults to MPMovieScalingModeAspectFit.
-@property (nonatomic) MPMovieScalingMode scalingMode;
-
-// Returns YES if the first video frame has been made ready for display for the current item.
-// Will remain NO for items that do not have video tracks associated.
-@property (nonatomic, readonly) BOOL readyForDisplay MP_API(ios(6.0));
-
-// The types of media in the movie, or MPMovieMediaTypeNone if not known.
-@property (nonatomic, readonly) MPMovieMediaTypeMask movieMediaTypes;
-
-// The playback type of the movie. Defaults to MPMovieSourceTypeUnknown.
-// Specifying a playback type before playing the movie can result in faster load times.
-@property (nonatomic) MPMovieSourceType movieSourceType;
-
-// The duration of the movie, or 0.0 if not known.
-@property (nonatomic, readonly) NSTimeInterval duration;
-
-// The currently playable duration of the movie, for progressively downloaded network content.
-@property (nonatomic, readonly) NSTimeInterval playableDuration;
-
-// The natural size of the movie, or CGSizeZero if not known/applicable.
-@property (nonatomic, readonly) CGSize naturalSize;
-
-// The start time of movie playback. Defaults to NaN, indicating the natural start time of the movie.
-@property (nonatomic) NSTimeInterval initialPlaybackTime;
-
-// The end time of movie playback. Defaults to NaN, which indicates natural end time of the movie.
-@property (nonatomic) NSTimeInterval endPlaybackTime;
-
-// Indicates whether the movie player allows AirPlay video playback. Defaults to YES on iOS 5.0 and later.
-@property (nonatomic) BOOL allowsAirPlay;
-
-// Indicates whether the movie player is currently playing video via AirPlay.
-@property (nonatomic, readonly, getter=isAirPlayVideoActive) BOOL airPlayVideoActive;
-
-@end
-
-// -----------------------------------------------------------------------------
-// Movie Player Notifications
-
-// Posted when the scaling mode changes.
-MP_EXTERN NSString * const MPMoviePlayerScalingModeDidChangeNotification;
-
-// Posted when movie playback ends or a user exits playback.
-MP_EXTERN NSString * const MPMoviePlayerPlaybackDidFinishNotification;
-
-MP_EXTERN NSString * const MPMoviePlayerPlaybackDidFinishReasonUserInfoKey; // NSNumber (MPMovieFinishReason)
-
-// Posted when the playback state changes, either programatically or by the user.
-MP_EXTERN NSString * const MPMoviePlayerPlaybackStateDidChangeNotification;
-
-// Posted when the network load state changes.
-MP_EXTERN NSString * const MPMoviePlayerLoadStateDidChangeNotification;
-
-// Posted when the currently playing movie changes.
-MP_EXTERN NSString * const MPMoviePlayerNowPlayingMovieDidChangeNotification;
-
-// Posted when the movie player enters or exits fullscreen mode.
-MP_EXTERN NSString * const MPMoviePlayerWillEnterFullscreenNotification;
-MP_EXTERN NSString * const MPMoviePlayerDidEnterFullscreenNotification;
-MP_EXTERN NSString * const MPMoviePlayerWillExitFullscreenNotification;
-MP_EXTERN NSString * const MPMoviePlayerDidExitFullscreenNotification;
-MP_EXTERN NSString * const MPMoviePlayerFullscreenAnimationDurationUserInfoKey; // NSNumber of double (NSTimeInterval)
-MP_EXTERN NSString * const MPMoviePlayerFullscreenAnimationCurveUserInfoKey;     // NSNumber of NSUInteger (UIViewAnimationCurve)
-
-// Posted when the movie player begins or ends playing video via AirPlay.
-MP_EXTERN NSString * const MPMoviePlayerIsAirPlayVideoActiveDidChangeNotification;
-
-// Posted when the ready for display state changes.
-MP_EXTERN NSString * const MPMoviePlayerReadyForDisplayDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(6.0, 9.0));
-
-// -----------------------------------------------------------------------------
-// Movie Property Notifications
-
-// Calling -prepareToPlay on the movie player will begin determining movie properties asynchronously.
-// These notifications are posted when the associated movie property becomes available.
-MP_EXTERN NSString * const MPMovieMediaTypesAvailableNotification;
-MP_EXTERN NSString * const MPMovieSourceTypeAvailableNotification; // Posted if the movieSourceType is MPMovieSourceTypeUnknown when preparing for playback.
-MP_EXTERN NSString * const MPMovieDurationAvailableNotification;
-MP_EXTERN NSString * const MPMovieNaturalSizeAvailableNotification;
-
-// -----------------------------------------------------------------------------
-// Thumbnails
-
-typedef NS_ENUM(NSInteger, MPMovieTimeOption) {
-    MPMovieTimeOptionNearestKeyFrame,
-    MPMovieTimeOptionExact
-} MP_UNAVAILABLE(tvos);
-
-MP_UNAVAILABLE(tvos)
-@interface MPMoviePlayerController (MPMoviePlayerThumbnailGeneration)
-
-// Returns a thumbnail at the given time.
-// Deprecated.  Use -requestThumbnailImagesAtTimes:timeOption: / MPMoviePlayerThumbnailImageRequestDidFinishNotification instead.
-- (UIImage *)thumbnailImageAtTime:(NSTimeInterval)playbackTime timeOption:(MPMovieTimeOption)option;
-
-// Asynchronously request thumbnails for one or more times, provided as an array of NSNumbers (double).
-// Posts MPMoviePlayerThumbnailImageRequestDidFinishNotification on completion.
-- (void)requestThumbnailImagesAtTimes:(NSArray *)playbackTimes timeOption:(MPMovieTimeOption)option;
-
-// Cancels all pending asynchronous thumbnail requests.
-- (void)cancelAllThumbnailImageRequests;
-
-@end
-
-// Posted when each thumbnail image request is completed.
-MP_EXTERN NSString * const MPMoviePlayerThumbnailImageRequestDidFinishNotification;
-MP_EXTERN NSString * const MPMoviePlayerThumbnailImageKey; // UIImage, may be nil if an error occurred.
-MP_EXTERN NSString * const MPMoviePlayerThumbnailTimeKey; // NSNumber (double)
-MP_EXTERN NSString * const MPMoviePlayerThumbnailErrorKey; // NSError
-
-// -----------------------------------------------------------------------------
-// Timed Metadata
-
-MP_UNAVAILABLE(tvos)
-@interface MPMoviePlayerController (MPMoviePlayerTimedMetadataAdditions)
-
-// Returns an array of the most recent MPTimedMetadata objects provided by the media stream.
-@property (nonatomic, readonly) NSArray *timedMetadata MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(4.0, 9.0));
-
-@end
-
-MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0))
-MP_UNAVAILABLE(tvos)
-@interface MPTimedMetadata : NSObject
-
-// A key which identifies a piece of timed metadata.
-@property (nonatomic, readonly) NSString *key;
-
-// The namespace of the identifying key.
-@property (nonatomic, readonly) NSString *keyspace;
-
-// The object value of the metadata.
-@property (nonatomic, readonly) id value;
-
-// The timestamp of the metadata, in the timebase of the media stream.
-@property (nonatomic, readonly) NSTimeInterval timestamp;
-
-// A dictionary containing all metadata information associated with this object, which may hold additional key-specific data (see below).
-@property (nonatomic, readonly) NSDictionary *allMetadata;
-
-@end
-
-// Posted when new timed metadata arrives.
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataUpdatedNotification MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataUserInfoKey MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));       // NSDictionary of the most recent MPTimedMetadata objects.
-
-// Additional dictionary keys for use with the 'allMetadata' property. All keys are optional.
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyName MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));           // NSString
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyInfo MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));           // NSString
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyMIMEType MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));       // NSString
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyDataType MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));       // NSString
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyLanguageCode MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));   // NSString (ISO 639-2)
-
-// -----------------------------------------------------------------------------
-
-MP_UNAVAILABLE(tvos)
-@interface MPMoviePlayerController (MPMovieLogging)
-
-// Returns an object that represents a snapshot of the network access log. Can be nil.
-@property (nonatomic, readonly) MPMovieAccessLog *accessLog MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0));
-
-// Returns an object that represents a snapshot of the error log. Can be nil.
-@property (nonatomic, readonly) MPMovieErrorLog *errorLog MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0));
-
-@end
-
-// -----------------------------------------------------------------------------
-// An MPMovieAccessLog accumulates key metrics about network playback and presents them as a collection of MPMovieAccessLogEvent instances.
-// Each MPMovieAccessLogEvent instance collates the data that relates to each uninterrupted period of playback.
-
-MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
-MP_UNAVAILABLE(tvos)
-@interface MPMovieAccessLog : NSObject <NSCopying>
-
-// Returns the webserver access log into a textual format that conforms to the W3C Extended Log File Format for web server log files.
-// For more information see: http://www.w3.org/pub/WWW/TR/WD-logfile.html
-@property (nonatomic, readonly) NSData *extendedLogData;
-
-// Returns the string encoding of the extendedLogData property.
-@property (nonatomic, readonly) NSStringEncoding extendedLogDataStringEncoding;
-
-// An ordered collection of MPMovieAccessLogEvent instances that represent the chronological sequence of events contained in the access log.
-@property (nonatomic, readonly) NSArray *events;
-
-@end
-
-// -----------------------------------------------------------------------------
-// An MPMovieErrorLog provides data to identify if, and when, network resource playback failures occured.
-
-MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
-MP_UNAVAILABLE(tvos)
-@interface MPMovieErrorLog : NSObject <NSCopying>
-
-// Returns the webserver error log into a textual format that conforms to the W3C Extended Log File Format for web server log files.
-// For more information see: http://www.w3.org/pub/WWW/TR/WD-logfile.html
-@property (nonatomic, readonly) NSData *extendedLogData;
-
-// Returns the string encoding of the extendedLogData property.
-@property (nonatomic, readonly) NSStringEncoding extendedLogDataStringEncoding;
-
-// An ordered collection of MPMovieErrorLogEvent instances that represent the chronological sequence of events contained in the error log.
-@property (nonatomic, readonly) NSArray *events;
-
-@end
-
-// -----------------------------------------------------------------------------
-// An MPMovieAccessLogEvent repesents a single access log entry.
-
-MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
-MP_UNAVAILABLE(tvos)
-@interface MPMovieAccessLogEvent : NSObject <NSCopying>
-
-// A count of media segments downloaded from the server to this client.
-@property (nonatomic, readonly) NSUInteger numberOfSegmentsDownloaded;
-
-// The date/time at which playback began for this event.
-@property (nonatomic, readonly) NSDate *playbackStartDate;
-
-// The URI of the playback item.
-@property (nonatomic, readonly) NSString *URI;
-
-// The IP address of the server that was the source of the last delivered media segment. Can be either an IPv4 or IPv6 address.
-@property (nonatomic, readonly) NSString *serverAddress;
-
-// A count of changes to the serverAddress property over the last uninterrupted period of playback.
-@property (nonatomic, readonly) NSUInteger numberOfServerAddressChanges;
-
-// A GUID that identifies the playback session. This value is used in HTTP requests.
-@property (nonatomic, readonly) NSString *playbackSessionID;
-
-// An offset into the playlist where the last uninterrupted period of playback began, in seconds. The value is negative if unknown.
-@property (nonatomic, readonly) NSTimeInterval playbackStartOffset;
-
-// The accumulated duration of the media downloaded, in seconds. The value is negative if unknown.
-@property (nonatomic, readonly) NSTimeInterval segmentsDownloadedDuration;
-
-// The accumulated duration of the media played, in seconds.
-@property (nonatomic, readonly) NSTimeInterval durationWatched;
-
-// The total number of playback stalls encountered. The value is negative if unknown.
-@property (nonatomic, readonly) NSInteger numberOfStalls;
-
-// The accumulated number of bytes transferred. The value is negative if unknown.
-@property (nonatomic, readonly) int64_t numberOfBytesTransferred;
-
-// The empirical throughput across all media downloaded, in bits per second.
-@property (nonatomic, readonly) double observedBitrate;
-
-// The throughput required to play the stream, as advertised by the server, in bits per second.
-@property (nonatomic, readonly) double indicatedBitrate;
-
-// The total number of dropped video frames.
-@property (nonatomic, readonly) NSInteger numberOfDroppedVideoFrames;
-
-@end
-
-// -----------------------------------------------------------------------------
-// An MPMovieErrorLogEvent repesents a single error log entry.
-
-MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
-MP_UNAVAILABLE(tvos)
-@interface MPMovieErrorLogEvent : NSObject <NSCopying>
-
-// The date and time when the error occured.
-@property (nonatomic, readonly) NSDate *date;
-
-// The URI of the playback item.
-@property (nonatomic, readonly) NSString *URI;
-
-// The IP address of the server that was the source of the error.
-@property (nonatomic, readonly) NSString *serverAddress;
-
-// A GUID that identifies the playback session. This value is used in HTTP requests.
-@property (nonatomic, readonly) NSString *playbackSessionID;
-
-// A unique error code identifier. The value is negative if unknown.
-@property (nonatomic, readonly) NSInteger errorStatusCode;
-
-// The domain of the error.
-@property (nonatomic, readonly) NSString *errorDomain;
-
-// A description of the error encountered.
-@property (nonatomic, readonly) NSString *errorComment;
-
-@end
-
-// -----------------------------------------------------------------------------
-// Deprecated methods and properties
-// These will be removed in a future release of iOS
-MP_UNAVAILABLE(tvos)
-@interface MPMoviePlayerController (MPMoviePlayerDeprecated)
-
-// Indicates if the movie player should inherit the application's audio session instead of creating a new session (which would interrupt the application's session).
-// Defaults to YES. Setting this property during playback will not take effect until playback is stopped and started again.
-@property (nonatomic) BOOL useApplicationAudioSession MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(6.0, 9.0));
-
-@end
-
-MP_DEPRECATED_END
-MP_UNAVAILABLE_END
-
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,41 +0,0 @@
-//
-//  MPMoviePlayerViewController.h
-//  MediaPlayer
-//
-//  Copyright 2009-2015 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-
-#if MP_HAS_UIKIT
-
-#import <UIKit/UIViewController.h>
-
-@class MPMoviePlayerController;
-
-MP_DEPRECATED_BEGIN("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0))
-MP_UNAVAILABLE_BEGIN(tvos, watchos, macos)
-
-@interface MPMoviePlayerViewController : UIViewController
-
-- (instancetype)initWithContentURL:(NSURL *)contentURL NS_DESIGNATED_INITIALIZER;
-
-@property (nonatomic, readonly) MPMoviePlayerController *moviePlayer;
-
-@end
-
-// -----------------------------------------------------------------------------
-// UIViewController Additions
-// Additions to present a fullscreen movie player as a modal view controller using the standard movie player transition.
-
-@interface UIViewController (MPMoviePlayerViewController)
-
-- (void)presentMoviePlayerViewControllerAnimated:(MPMoviePlayerViewController *)moviePlayerViewController MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0));
-- (void)dismissMoviePlayerViewControllerAnimated MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0));
-
-@end
-
-MP_UNAVAILABLE_END
-MP_DEPRECATED_END
-
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	2020-08-13 13:18:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,47 +0,0 @@
-//
-//  MPMusicPlayerApplicationController.h
-//  MediaPlayer
-//
-//  Copyright © 2016-2017 Apple Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-#import <MediaPlayer/MPMediaItem.h>
-#import <MediaPlayer/MPMusicPlayerController.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-MP_API(ios(10.3), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
-@interface MPMusicPlayerControllerQueue : NSObject
-
-MP_INIT_UNAVAILABLE
-
-@property (nonatomic, copy, readonly) NSArray<MPMediaItem *> *items;
-
-@end
-
-MP_API(ios(10.3), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
-@interface MPMusicPlayerControllerMutableQueue : MPMusicPlayerControllerQueue
-
-- (void)insertQueueDescriptor:(MPMusicPlayerQueueDescriptor *)queueDescriptor afterItem:(nullable MPMediaItem *)afterItem;
-- (void)removeItem:(MPMediaItem *)item;
-
-@end
-
-MP_API(ios(10.3), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
-@interface MPMusicPlayerApplicationController : MPMusicPlayerController
-
-- (void)performQueueTransaction:(void (^)(MPMusicPlayerControllerMutableQueue *queue))queueTransaction completionHandler:(void (^)(MPMusicPlayerControllerQueue *queue, NSError *_Nullable error))completionHandler;
-
-@end
-
-// Posted when the queue changes
-MP_EXTERN NSString * const MPMusicPlayerControllerQueueDidChangeNotification
-    MP_API(ios(10.3), tvos(14.0))
-    API_UNAVAILABLE(watchos, macos);
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2020-08-13 13:19:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,147 +0,0 @@
-//
-//  MPMusicPlayerController.h
-//  MediaPlayer
-//
-//  Copyright © 2008-2017 Apple Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-#import <MediaPlayer/MPMediaItemCollection.h>
-#import <MediaPlayer/MPMediaItem.h>
-#import <MediaPlayer/MPMediaQuery.h>
-#import <MediaPlayer/MPMediaPlayback.h>
-#import <MediaPlayer/MPMusicPlayerQueueDescriptor.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class MPMusicPlayerApplicationController;
-
-typedef NS_ENUM(NSInteger, MPMusicPlaybackState) {
-    MPMusicPlaybackStateStopped,
-    MPMusicPlaybackStatePlaying,
-    MPMusicPlaybackStatePaused,
-    MPMusicPlaybackStateInterrupted,
-    MPMusicPlaybackStateSeekingForward,
-    MPMusicPlaybackStateSeekingBackward
-} MP_API(ios(3.0), tvos(14.0)) API_UNAVAILABLE(watchos, macos);
-
-typedef NS_ENUM(NSInteger, MPMusicRepeatMode) {
-    MPMusicRepeatModeDefault, // the user's preference for repeat mode
-    MPMusicRepeatModeNone,
-    MPMusicRepeatModeOne,
-    MPMusicRepeatModeAll
-} MP_API(ios(3.0), tvos(14.0)) API_UNAVAILABLE(watchos, macos);
-
-typedef NS_ENUM(NSInteger, MPMusicShuffleMode) {
-    MPMusicShuffleModeDefault, // the user's preference for shuffle mode
-    MPMusicShuffleModeOff,
-    MPMusicShuffleModeSongs,
-    MPMusicShuffleModeAlbums
-} MP_API(ios(3.0), tvos(14.0)) API_UNAVAILABLE(watchos, macos);
-
-@protocol MPSystemMusicPlayerController <NSObject>
-
-/// Switches to Music to play the content provided by the queue descriptor.
-- (void)openToPlayQueueDescriptor:(MPMusicPlayerQueueDescriptor *)queueDescriptor
-    MP_API(ios(11.0), tvos(14.0))
-    MP_UNAVAILABLE(watchos, macos)
-    NS_SWIFT_NAME(openToPlay(_:));
-
-@end
-
-// MPMusicPlayerController allows playback of MPMediaItems through the Music application.
-// See MPMediaPlayback.h for basic playback control.
-MP_API(ios(3.0), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
-@interface MPMusicPlayerController : NSObject <MPMediaPlayback>
-
-/// Playing items with applicationMusicPlayer does not affect Music's playback state.
-@property (class, readonly) MPMusicPlayerController *applicationMusicPlayer;
-
-/// Similar to applicationMusicPlayer, but allows direct manipulation of the queue.
-@property (class, readonly) MPMusicPlayerApplicationController *applicationQueuePlayer MP_API(ios(10.3), tvos(14.0));
-
-/// Playing media items with the systemMusicPlayer will replace the user's current Music state.
-@property (class, readonly) MPMusicPlayerController<MPSystemMusicPlayerController> *systemMusicPlayer;
-
-MP_INIT_UNAVAILABLE
-
-// Returns the current playback state of the music player
-@property (nonatomic, readonly) MPMusicPlaybackState playbackState;
-
-// Determines how music repeats after playback completes. Defaults to MPMusicRepeatModeDefault.
-@property (nonatomic) MPMusicRepeatMode repeatMode;
-
-// Determines how music is shuffled when playing. Defaults to MPMusicShuffleModeDefault.
-@property (nonatomic) MPMusicShuffleMode shuffleMode;
-
-// The current volume of playing music, in the range of 0.0 to 1.0.
-// This property is deprecated -- use MPVolumeView for volume control instead.
-@property (nonatomic) float volume
-    MP_DEPRECATED("Use MPVolumeView for volume control.", ios(3.0, 7.0))
-    API_UNAVAILABLE(tvos);
-
-// Returns the currently playing media item, or nil if none is playing.
-// Setting the nowPlayingItem to an item in the current queue will begin playback at that item.
-@property (nonatomic, copy, nullable) MPMediaItem *nowPlayingItem;
-
-// Returns the index of the now playing item in the current playback queue.
-// May return NSNotFound if the index is not valid (e.g. an empty queue or an infinite playlist).
-@property (nonatomic, readonly) NSUInteger indexOfNowPlayingItem MP_API(ios(5.0), tvos(14.0));
-
-// Call -play to begin playback after setting an item queue source. Setting a query will implicitly use MPMediaGroupingTitle.
-- (void)setQueueWithQuery:(MPMediaQuery *)query API_UNAVAILABLE(tvos);
-- (void)setQueueWithItemCollection:(MPMediaItemCollection *)itemCollection API_UNAVAILABLE(tvos);
-- (void)setQueueWithStoreIDs:(NSArray<NSString *> *)storeIDs MP_API(ios(9.3), tvos(14.0));
-- (void)setQueueWithDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor MP_API(ios(10.1), tvos(14.0));
-
-// Inserts the contents of the queue descriptor after the now playing item
-- (void)prependQueueDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor MP_API(ios(10.3), tvos(14.0));
-
-// Adds the contents of the queue descriptor to the end of the queue
-- (void)appendQueueDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor MP_API(ios(10.3), tvos(14.0));
-
-// The completion handler will be called when the first item from the queue is buffered and ready to play.
-// If a first item has been specified using MPMusicPlayerQueueDescriptor, the error will be non-nil if the specified item cannot be prepared for playback.
-// If a first item is not specified, the error will be non-nil if an item cannot be prepared for playback.
-// Errors will be in MPErrorDomain.
-- (void)prepareToPlayWithCompletionHandler:(void (^)(NSError *_Nullable error))completionHandler MP_API(ios(10.1), tvos(14.0));
-
-// Skips to the next item in the queue.
-// If already at the last item, this resets the queue to the first item in a paused playback state.
-- (void)skipToNextItem;
-
-// Restarts playback at the beginning of the currently playing media item.
-- (void)skipToBeginning;
-
-// Skips to the previous item in the queue. If already at the first item, this will end playback.
-- (void)skipToPreviousItem;
-
-// These methods determine whether playback notifications will be generated.
-// Calls to begin/endGeneratingPlaybackNotifications are nestable.
-- (void)beginGeneratingPlaybackNotifications;
-- (void)endGeneratingPlaybackNotifications;
-
-@property (class, readonly) MPMusicPlayerController *iPodMusicPlayer
-    MP_DEPRECATED_WITH_REPLACEMENT("systemMusicPlayer", ios(3.0, 8.0))
-    API_UNAVAILABLE(tvos);
-
-@end
-
-// Posted when the playback state changes, either programatically or by the user.
-MP_EXTERN NSNotificationName const MPMusicPlayerControllerPlaybackStateDidChangeNotification
-    MP_API(ios(3.0), tvos(14.0))
-    API_UNAVAILABLE(watchos, macos);
-
-// Posted when the currently playing media item changes.
-MP_EXTERN NSNotificationName const MPMusicPlayerControllerNowPlayingItemDidChangeNotification
-    MP_API(ios(3.0), tvos(14.0))
-    API_UNAVAILABLE(watchos, macos);
-
-// Posted when the current volume changes.
-MP_EXTERN NSNotificationName const MPMusicPlayerControllerVolumeDidChangeNotification
-    MP_API(ios(3.0))
-    API_UNAVAILABLE(tvos, watchos, macos);
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,75 +0,0 @@
-//
-//  MPMusicPlayerQueueDescriptor.h
-//  MediaPlayerFramework
-//
-//  Copyright © 2016-2017 Apple Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class MPMediaItem, MPMediaItemCollection, MPMediaQuery;
-
-MP_API(ios(10.1), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
-@interface MPMusicPlayerQueueDescriptor : NSObject
-MP_INIT_UNAVAILABLE
-@end
-
-MP_API(ios(10.1))
-API_UNAVAILABLE(tvos, watchos, macos)
-@interface MPMusicPlayerMediaItemQueueDescriptor : MPMusicPlayerQueueDescriptor
-
-- (instancetype)initWithQuery:(MPMediaQuery *)query;
-- (instancetype)initWithItemCollection:(MPMediaItemCollection *)itemCollection;
-
-@property (nonatomic, readonly, copy) MPMediaQuery *query;
-@property (nonatomic, readonly, strong) MPMediaItemCollection *itemCollection;
-@property (nonatomic, nullable, strong) MPMediaItem *startItem;
-
-- (void)setStartTime:(NSTimeInterval)startTime forItem:(MPMediaItem *)mediaItem;
-- (void)setEndTime:(NSTimeInterval)endTime forItem:(MPMediaItem *)mediaItem;
-
-@end
-
-MP_API(ios(10.1), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
-@interface MPMusicPlayerStoreQueueDescriptor : MPMusicPlayerQueueDescriptor
-
-- (instancetype)initWithStoreIDs:(NSArray<NSString *> *)storeIDs;
-
-@property (nonatomic, nullable, copy) NSArray<NSString *> *storeIDs;
-@property (nonatomic, nullable, copy) NSString *startItemID;
-
-- (void)setStartTime:(NSTimeInterval)startTime forItemWithStoreID:(NSString *)storeID;
-- (void)setEndTime:(NSTimeInterval)endTime forItemWithStoreID:(NSString *)storeID;
-
-@end
-
-MP_API(ios(11.0), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
-@interface MPMusicPlayerPlayParameters : NSObject
-
-- (nullable instancetype)initWithDictionary:(NSDictionary<NSString *, id> *)dictionary;
-
-@property (nonatomic, readonly, copy) NSDictionary<NSString *, id> *dictionary;
-
-@end
-
-MP_API(ios(11.0), tvos(14.0))
-API_UNAVAILABLE(watchos, macos)
-@interface MPMusicPlayerPlayParametersQueueDescriptor : MPMusicPlayerQueueDescriptor
-
-- (instancetype)initWithPlayParametersQueue:(NSArray<MPMusicPlayerPlayParameters *> *)playParametersQueue;
-
-@property (nonatomic, copy) NSArray<MPMusicPlayerPlayParameters *> *playParametersQueue;
-@property (nonatomic, nullable, strong) MPMusicPlayerPlayParameters *startItemPlayParameters;
-
-- (void)setStartTime:(NSTimeInterval)startTime forItemWithPlayParameters:(MPMusicPlayerPlayParameters *)playParameters;
-- (void)setEndTime:(NSTimeInterval)endTime forItemWithPlayParameters:(MPMusicPlayerPlayParameters *)playParameters;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2020-08-21 13:21:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2020-08-10 13:41:51.000000000 -0400
@@ -55,8 +55,8 @@
 /// Returns the default now playing info center.
 /// The default center holds now playing info about the current application.
 + (MPNowPlayingInfoCenter *)defaultCenter;
-
-MP_INIT_UNAVAILABLE
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
 
 /// The current now playing info for the center.
 /// Setting the info to nil will clear it.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingSession.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingSession.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingSession.h	2020-08-13 13:18:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingSession.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,67 +0,0 @@
-//
-//  MPNowPlayingSession.h
-//  MediaPlayer
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class MPNowPlayingInfoCenter;
-@class MPRemoteCommandCenter;
-@class AVPlayer;
-@protocol MPNowPlayingSessionDelegate;
-
-MP_API(tvos(14.0)) MP_UNAVAILABLE(ios, macos, watchos)
-@interface MPNowPlayingSession : NSObject
-
-/// Creates a session associated with a given AVPlayer instance. This will assert if players is nil or empty. 
-- (instancetype)initWithPlayers:(NSArray<AVPlayer *> *)players;
-
-MP_INIT_UNAVAILABLE
-
-/// AVPlayer instances associated with this session.
-@property (nonatomic, strong, readonly) NSArray<AVPlayer *> *players;
-
-@property (nonatomic, weak, nullable) id<MPNowPlayingSessionDelegate> delegate;
-
-/// The now playing info center that is associated with this session.
-@property (nonatomic, strong, readonly) MPNowPlayingInfoCenter *nowPlayingInfoCenter;
-
-/// The remote command center that is associated with this session.
-@property (nonatomic, strong, readonly) MPRemoteCommandCenter *remoteCommandCenter;
-
-/// Returns a Boolean value indicating whether this session can become the App's active now playing session.
-@property (nonatomic, readonly) BOOL canBecomeActive;
-
-/// Returns a Boolean value indicating whether this session is the App's active now playing session.
-@property (nonatomic, readonly, getter=isActive) BOOL active;
-
-/// Asks the system to make this session the active now playing sessin for the App.
-- (void)becomeActiveIfPossibleWithCompletion:(void (^ _Nullable)(BOOL isActive))completion;
-
-/// Add AVPlayer instance to this session.
-- (void)addPlayer:(AVPlayer *)player;
-
-/// Remove AVPlayer instance from this session.
-- (void)removePlayer:(AVPlayer *)player;
-
-@end
-
-
-MP_API(tvos(14.0)) MP_UNAVAILABLE(ios, macos, watchos)
-@protocol MPNowPlayingSessionDelegate <NSObject>
-
-@optional
-/// Tells the delegate that the session has changed its active status.
-- (void)nowPlayingSessionDidChangeActive:(MPNowPlayingSession *)nowPlayingSession;
-
-/// Tells the delegate that the session has changed its can become active status.
-- (void)nowPlayingSessionDidChangeCanBecomeActive:(MPNowPlayingSession *)nowPlayingSession;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	2020-08-13 13:18:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	2020-08-10 13:41:14.000000000 -0400
@@ -17,8 +17,8 @@
 /// Data sources are responsible for providing metadata about your media to these
 /// systems in a meaningful way, so that features like user interfaces and play
 /// queues can be setup automatically.
-MP_DEPRECATED("Use CarPlay framework", ios(7.1, 14.0))
-MP_UNAVAILABLE(tvos, macos, watchos)
+MP_API(ios(7.1))
+MP_PROHIBITED(tvos, macos, watchos)
 @protocol MPPlayableContentDataSource <NSObject>
 @optional
 
@@ -42,7 +42,7 @@
 /// to be retrieved.
 /// Client applications should always call the completion handler after loading
 /// has finished, if this method is implemented.
-- (void)contentItemForIdentifier:(NSString *)identifier completionHandler:(void(^)(MPContentItem *__nullable, NSError * __nullable))completionHandler MP_DEPRECATED("Use CarPlay framework", ios(10.0, 14.0)) MP_UNAVAILABLE(tvos, macos, watchos);
+- (void)contentItemForIdentifier:(NSString *)identifier completionHandler:(void(^)(MPContentItem *__nullable, NSError * __nullable))completionHandler MP_API(ios(10.0)) MP_PROHIBITED(tvos, macos, watchos);
 
 @required
 /// Returns the number of child nodes at the specified index path. In a virtual
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	2020-08-10 13:41:15.000000000 -0400
@@ -18,8 +18,8 @@
 /// MPPlayableContentDataSource) and selects a content item to play. If the media
 /// player decides that it wants to play the item, it will ask the application's
 /// content delegate to initiate playback.
-MP_DEPRECATED("Use CarPlay framework", ios(7.1, 14.0))
-MP_UNAVAILABLE(tvos, macos, watchos)
+MP_API(ios(7.1))
+MP_PROHIBITED(tvos, macos, watchos)
 @protocol MPPlayableContentDelegate <NSObject>
 @optional
 
@@ -27,8 +27,8 @@
 /// content item. The application should call the completion handler with an
 /// appropriate error if there was an error beginning playback for the item.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager initiatePlaybackOfContentItemAtIndexPath:(NSIndexPath *)indexPath completionHandler:(void(^)(NSError * __nullable))completionHandler
-    MP_DEPRECATED("Use CarPlay framework", ios(7.1, 14.0))
-    MP_UNAVAILABLE(tvos, macos, watchos);
+    MP_API(ios(7.1))
+    MP_PROHIBITED(tvos, macos, watchos);
 
 
 /// This method is called when a media player interface wants the now playing
@@ -39,7 +39,7 @@
 /// something.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager initializePlaybackQueueWithCompletionHandler:(void(^)(NSError * __nullable))completionHandler
     MP_DEPRECATED("Use Intents framework for initiating playback queues.", ios(9.0, 9.3))
-    MP_UNAVAILABLE(tvos, macos, watchos);
+    MP_PROHIBITED(tvos, macos, watchos);
 
 /// This method is called when a media player interface wants the now playing
 /// app to setup a playback queue for later playback. The application should
@@ -52,12 +52,12 @@
 /// something.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager initializePlaybackQueueWithContentItems:(nullable NSArray *)contentItems completionHandler:(void(^)(NSError * __nullable))completionHandler
     MP_DEPRECATED("Use Intents framework for initiating playback queues.", ios(9.3, 12.0))
-    MP_UNAVAILABLE(tvos, macos, watchos);
+    MP_PROHIBITED(tvos, macos, watchos);
 
 /// This method is called when the content server notifies the manager that the current context has changed.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager didUpdateContext:(MPPlayableContentManagerContext *)context
-    MP_DEPRECATED("Use CarPlay framework", ios(8.4, 14.0))
-    MP_UNAVAILABLE(tvos, macos, watchos);
+    MP_API(ios(8.4))
+    MP_PROHIBITED(tvos, macos, watchos);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2020-08-13 13:18:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2020-08-10 13:41:14.000000000 -0400
@@ -17,16 +17,16 @@
 /// provides the content manager with a data source, which allows the media player
 /// to browse the media content offered by the application, as well as a delegate,
 /// which allows the media player to relay non-media remote playback commands to the application.
-MP_DEPRECATED("Use CarPlay framework", ios(7.1, 14.0))
-MP_UNAVAILABLE(tvos, macos, watchos)
+MP_API(ios(7.1))
+MP_PROHIBITED(tvos, macos, watchos)
 @interface MPPlayableContentManager : NSObject
 
 @property (nonatomic, weak, nullable) id<MPPlayableContentDataSource> dataSource;
 @property (nonatomic, weak, nullable) id<MPPlayableContentDelegate>   delegate;
-@property (nonatomic, readonly) MPPlayableContentManagerContext *context MP_DEPRECATED("Use CarPlay framework", ios(8.4, 14.0));
+@property (nonatomic, readonly) MPPlayableContentManagerContext *context MP_API(ios(8.4));
 
 /// Tells the content manager which MPContentItems are currently playing based on their identifiers.
-@property (nonatomic, copy) NSArray<NSString *> *nowPlayingIdentifiers MP_DEPRECATED("Use CarPlay framework", ios(10.0, 14.0));
+@property (nonatomic, copy) NSArray<NSString *> *nowPlayingIdentifiers MP_API(ios(10.0));
 
 /// Returns the application's instance of the content manager.
 + (instancetype)sharedContentManager;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2020-08-10 13:41:14.000000000 -0400
@@ -11,8 +11,8 @@
 /// MPPlayableContentManagerContext represents the current state of
 /// the playable content endpoint. A context is retrievable from an instance
 /// of MPPlayableContentManager.
-MP_DEPRECATED("Use CarPlay framework", ios(8.4, 14.0))
-MP_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(8.4))
+MP_PROHIBITED(tvos, macos, watchos)
 @interface MPPlayableContentManagerContext : NSObject
 
 /// The number of items the content server will display when content limiting is enforced.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2020-08-21 13:22:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2020-08-10 13:41:14.000000000 -0400
@@ -39,8 +39,6 @@
 MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPRemoteCommand : NSObject
 
-MP_INIT_UNAVAILABLE
-
 /// Whether a button (for example) should be enabled and tappable for this
 /// particular command.
 @property (nonatomic, assign, getter = isEnabled) BOOL enabled;
@@ -61,6 +59,9 @@
 /// Returns an opaque object to act as the target.
 - (id)addTargetWithHandler:(MPRemoteCommandHandlerStatus(^)(MPRemoteCommandEvent *event))handler;
 
+/// Private constructor.
+- (instancetype)init NS_UNAVAILABLE;
+
 @end
 
 MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h	2020-08-10 13:41:14.000000000 -0400
@@ -58,8 +58,7 @@
 @property (nonatomic, readonly) MPFeedbackCommand *bookmarkCommand;
 
 + (MPRemoteCommandCenter *)sharedCommandCenter;
-
-MP_INIT_UNAVAILABLE
+- (instancetype)init NS_UNAVAILABLE;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h	2020-08-13 13:18:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,20 +0,0 @@
-//
-//  MPVolumeSettings.h
-//  MediaPlayer
-//
-//  Copyright 2008-2019 Apple Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-
-MP_UNAVAILABLE_BEGIN(tvos, watchos, macos)
-
-MP_EXTERN void MPVolumeSettingsAlertShow(void)
-    MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3));
-MP_EXTERN void MPVolumeSettingsAlertHide(void)
-    MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3));
-MP_EXTERN BOOL MPVolumeSettingsAlertIsVisible(void)
-    MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3));
-
-MP_UNAVAILABLE_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,76 +0,0 @@
-//
-//  MPVolumeView.h
-//  MediaPlayer
-//
-//  Copyright 2008-2010 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-
-#if MP_HAS_UIKIT
-
-#import <Foundation/Foundation.h>
-#import <UIKit/UIKit.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-MP_UNAVAILABLE_BEGIN(watchos, macos)
-
-MP_API(ios(2.0))
-@interface MPVolumeView : UIView <NSCoding>
-
-@property (nonatomic) BOOL showsVolumeSlider MP_API(ios(4.2)); // Default is YES.
-@property (nonatomic) BOOL showsRouteButton MP_DEPRECATED("Use AVRoutePickerView instead.", ios(4.2, 13.0));
-
-// Returns YES if wireless routes (AirPlay, Bluetooth, etc) are available for user selection.
-// Note that the view must be in present in a window hierarchy in order to discover some types of wireless routes.
-@property (nonatomic, readonly, getter=areWirelessRoutesAvailable) BOOL wirelessRoutesAvailable MP_DEPRECATED("Use AVRouteDetector.multipleRoutesDetected instead.", ios(7.0, 13.0));
-
-// Returns YES if a wireless route is active.
-@property (nonatomic, readonly, getter=isWirelessRouteActive) BOOL wirelessRouteActive MP_DEPRECATED("Use AVPlayer.externalPlaybackActive instead.", ios(7.0, 13.0));
-
-// Volume slider customization
-
-- (void)setMinimumVolumeSliderImage:(nullable UIImage *)image forState:(UIControlState)state MP_API(ios(6.0));
-- (void)setMaximumVolumeSliderImage:(nullable UIImage *)image forState:(UIControlState)state MP_API(ios(6.0));
-- (void)setVolumeThumbImage:(nullable UIImage *)image forState:(UIControlState)state MP_API(ios(6.0));
-
-- (nullable UIImage *)minimumVolumeSliderImageForState:(UIControlState)state MP_API(ios(6.0));
-- (nullable UIImage *)maximumVolumeSliderImageForState:(UIControlState)state MP_API(ios(6.0));
-- (nullable UIImage *)volumeThumbImageForState:(UIControlState)state MP_API(ios(6.0));
-
-// Sets the image for the EU volume limit. When appropriate, this image will be displayed on top of the
-// maximumVolumeSliderImage. It must be visually distinct from the maximumVolumeSliderImage, and use
-// a color similar to the default, to convey a sense of warning to the user. The same image is used for
-// all control states. For debugging purposes, switch on the "EU Volume Limit" setting in the Developer
-// menu of the Settings application to always enable the volume limit.
-@property (nonatomic, strong, nullable) UIImage *volumeWarningSliderImage MP_API(ios(7.0));
-
-- (CGRect)volumeSliderRectForBounds:(CGRect)bounds MP_API(ios(6.0));
-- (CGRect)volumeThumbRectForBounds:(CGRect)bounds volumeSliderRect:(CGRect)rect value:(float)value MP_API(ios(6.0));
-
-// Route button customization
-
-- (void)setRouteButtonImage:(nullable UIImage *)image forState:(UIControlState)state
-    MP_DEPRECATED("Use AVRoutePickerView.routePickerButtonStyle instead.", ios(6.0, 13.0));
-- (nullable UIImage *)routeButtonImageForState:(UIControlState)state
-    MP_DEPRECATED("See AVRoutePickerView for possible replacements.", ios(6.0, 13.0));
-
-- (CGRect)routeButtonRectForBounds:(CGRect)bounds
-    MP_DEPRECATED("See AVRoutePickerView for possible replacements.", ios(6.0, 13.0));
-
-@end
-
-// Posted when the wirelessRoutesAvailable property changes.
-MP_EXTERN NSString * const MPVolumeViewWirelessRoutesAvailableDidChangeNotification
-    MP_DEPRECATED("Use AVRouteDetectorMultipleRoutesDetectedDidChangeNotification instead.", ios(7.0, 13.0));
-
-// Posted when the wirelessRouteActive property changes.
-MP_EXTERN NSString * const MPVolumeViewWirelessRouteActiveDidChangeNotification
-    MP_DEPRECATED("Use AVPlayer.externalPlaybackActive KVO instead.", ios(7.0, 13.0));
-
-MP_UNAVAILABLE_END
-
-NS_ASSUME_NONNULL_END
-
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h	2020-08-13 09:33:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h	2020-06-06 01:19:38.000000000 -0400
@@ -8,10 +8,7 @@
 #import <MediaPlayer/MediaPlayerDefines.h>
 #import <TargetConditionals.h>
 
-#import <MediaPlayer/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h>
-#import <MediaPlayer/MPContentItem.h>
-#import <MediaPlayer/MPError.h>
-#import <MediaPlayer/MPMediaItem.h>
+#if !TARGET_OS_OSX
 #import <MediaPlayer/MPMediaItemCollection.h>
 #import <MediaPlayer/MPMediaLibrary.h>
 #import <MediaPlayer/MPMediaPickerController.h>
@@ -23,9 +20,17 @@
 #import <MediaPlayer/MPMusicPlayerApplicationController.h>
 #import <MediaPlayer/MPMusicPlayerController.h>
 #import <MediaPlayer/MPMusicPlayerQueueDescriptor.h>
+#import <MediaPlayer/MPVolumeSettings.h>
+#import <MediaPlayer/MPVolumeView.h>
+#import <MediaPlayer/NSUserActivity+MediaPlayerAdditions.h>
+#endif
+
+#import <MediaPlayer/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h>
+#import <MediaPlayer/MPContentItem.h>
+#import <MediaPlayer/MPError.h>
+#import <MediaPlayer/MPMediaItem.h>
 #import <MediaPlayer/MPNowPlayingInfoCenter.h>
 #import <MediaPlayer/MPNowPlayingInfoLanguageOption.h>
-#import <MediaPlayer/MPNowPlayingSession.h>
 #import <MediaPlayer/MPPlayableContentDataSource.h>
 #import <MediaPlayer/MPPlayableContentDelegate.h>
 #import <MediaPlayer/MPPlayableContentManager.h>
@@ -34,6 +39,3 @@
 #import <MediaPlayer/MPRemoteCommandCenter.h>
 #import <MediaPlayer/MPRemoteCommandEvent.h>
 #import <MediaPlayer/MPRemoteControlTypes.h>
-#import <MediaPlayer/MPVolumeSettings.h>
-#import <MediaPlayer/MPVolumeView.h>
-#import <MediaPlayer/NSUserActivity+MediaPlayerAdditions.h>
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2020-08-13 13:18:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2020-08-10 13:41:14.000000000 -0400
@@ -13,38 +13,36 @@
 #else
 #define _MP_EXTERN extern
 #endif
-#define _MP_VISIBLE                                 __attribute__((visibility("default")))
-#define _MP_VISIBLE_BEGIN                           _Pragma("(clang attribute _MP_VISIBLE)")
-#define _MP_HIDDEN                                  __attribute__((visibility("hidden")))
 
-#ifndef MP_EXTERN
-#define MP_EXTERN                                   _MP_EXTERN _MP_VISIBLE
-#endif
-
-#pragma mark - Availability
+#define MP_EXTERN _MP_EXTERN __attribute__((visibility("default")))
 
-#define MP_API(...)                                 __API_AVAILABLE(__VA_ARGS__) _MP_VISIBLE
-#define MP_API_BEGIN(...)                           __API_AVAILABLE_BEGIN(__VA_ARGS__) _MP_VISIBLE_BEGIN
-#define MP_API_END                                  __API_AVAILABLE_END
+#define MP_API(...) __API_AVAILABLE(__VA_ARGS__)
+#define MP_DEPRECATED(...) __API_DEPRECATED(__VA_ARGS__)
+#define MP_UNAVAILABLE(...) __API_UNAVAILABLE(__VA_ARGS__)
+#define MP_DEPRECATED_WITH_REPLACEMENT(...) __API_DEPRECATED_WITH_REPLACEMENT(__VA_ARGS__)
 
-#define MP_UNAVAILABLE(...)                         __API_UNAVAILABLE(__VA_ARGS__)
-#define MP_UNAVAILABLE_BEGIN(...)                   __API_UNAVAILABLE_BEGIN(__VA_ARGS__)
-#define MP_UNAVAILABLE_END                          __API_UNAVAILABLE_END
+#pragma mark - Prohibited
 
-#define MP_DEPRECATED(...)                          __API_DEPRECATED(__VA_ARGS__) _MP_VISIBLE
-#define MP_DEPRECATED_BEGIN(...)                    __API_DEPRECATED_BEGIN(__VA_ARGS__) _MP_VISIBLE_BEGIN
-#define MP_DEPRECATED_END                           __API_DEPRECATED_END
+#define __MP_PROHIBITED_PLATFORM_macos macos,unavailable
+#define __MP_PROHIBITED_PLATFORM_macosx macosx,unavailable
+#define __MP_PROHIBITED_PLATFORM_ios ios,unavailable
+#define __MP_PROHIBITED_PLATFORM_watchos watchos,unavailable
+#define __MP_PROHIBITED_PLATFORM_tvos tvos,unavailable
 
-#define MP_DEPRECATED_WITH_REPLACEMENT(...)         __API_DEPRECATED_WITH_REPLACEMENT(__VA_ARGS__)
-#define MP_DEPRECATED_WITH_REPLACEMENT_BEGIN(...)   __API_DEPRECATED_WITH_REPLACEMENT_BEGIN(__VA_ARGS__)
-#define MP_DEPRECATED_WITH_REPLACEMENT_END          __API_DEPRECATED_WITH_REPLACEMENT_END
 
-#pragma mark - Framework Availability
+#if __has_include(<AvailabilityProhibitedInternal.h>)
+#define __MP_P(x)
+#else
+#define __MP_P(x) __attribute__((availability(__MP_PROHIBITED_PLATFORM_##x)))
+#endif
 
-#define MP_HAS_UIKIT                                __has_include(<UIKit/UIView.h>)
+#define __MP_PROHIBITED1(x) __MP_P(x)
+#define __MP_PROHIBITED2(x,y) __MP_P(x) __MP_P(y)
+#define __MP_PROHIBITED3(x,y,z) __MP_PROHIBITED2(x,y) __MP_P(z)
+#define __MP_PROHIBITED4(x,y,z,t) __MP_PROHIBITED3(x,y) __MP_P(b)
+#define __MP_PROHIBITED_GET_MACRO(_1,_2,_3,_4,NAME,...) NAME
 
-#pragma mark - Utility
+#define MP_PROHIBITED(...) __MP_PROHIBITED_GET_MACRO(__VA_ARGS__,__MP_PROHIBITED4,__MP_PROHIBITED3,__MP_PROHIBITED2,__MP_PROHIBITED1)(__VA_ARGS__)
 
-#define MP_INIT_UNAVAILABLE \
-    + (instancetype)new NS_UNAVAILABLE; \
-    - (instancetype)init NS_UNAVAILABLE;
+#define MP_HAS_UIVIEW               __has_include(<UIKit/UIView.h>)
+#define MP_HAS_AVMEDIASELECTION     __has_include(<AVFoundation/AVMediaSelection.h>)
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/NSUserActivity+MediaPlayerAdditions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/NSUserActivity+MediaPlayerAdditions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/NSUserActivity+MediaPlayerAdditions.h	2020-08-13 13:18:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/NSUserActivity+MediaPlayerAdditions.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,20 +0,0 @@
-//
-//  NSUserActivity+MediaPlayerAdditions.h
-//  MediaPlayer
-//
-//  Copyright © 2016 Apple, Inc. All rights reserved.
-//
-
-#import <MediaPlayer/MediaPlayerDefines.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@interface NSUserActivity (MediaPlayerAdditions)
-
-/// A unique identifier relative to the app's media content catalog for the displayed media item.
-@property (nonatomic, copy, nullable) NSString *externalMediaContentIdentifier MP_API(ios(10.1), tvos(10.0.1)) MP_UNAVAILABLE(watchos, macos);
-
-@end
-
-NS_ASSUME_NONNULL_END

```