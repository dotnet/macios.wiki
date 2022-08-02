# MediaPlayer.framework
https://github.com/xamarin/xamarin-macios/pull/9136

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h	2020-06-18 10:47:24.000000000 -0400
@@ -7,7 +7,6 @@
 
 #import <MediaPlayer/MediaPlayerDefines.h>
 
-#if MP_HAS_AVMEDIASELECTION
 #import <AVFoundation/AVMediaSelectionGroup.h>
 #import <AVFoundation/AVMediaSelection.h>
 #import <AVFoundation/AVMediaFormat.h>
@@ -37,4 +36,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h	2020-06-18 10:47:24.000000000 -0400
@@ -17,7 +17,7 @@
 /// developer might want to represent include song files, streaming audio URLs,
 /// or radio stations.
 MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
-MP_PROHIBITED(watchos)
+API_UNAVAILABLE(watchos)
 @interface MPContentItem : NSObject
 
 /// Designated initializer. A unique identifier is required to identify the item
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2020-06-18 10:47:24.000000000 -0400
@@ -10,18 +10,24 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-MP_EXTERN NSString * const MPErrorDomain MP_API(ios(9.3), macos(10.12.2)) MP_PROHIBITED(watchos);
+MP_EXTERN NSString * const MPErrorDomain MP_API(ios(9.3), tvos(9.0), watchos(5.0), macos(10.12.2));
 
 // error codes for the MPErrorDomain
 typedef NS_ENUM(NSInteger, MPErrorCode) {
-    MPErrorUnknown,
-    MPErrorPermissionDenied,                        // the user has not granted permission for this request.
-    MPErrorCloudServiceCapabilityMissing,           // the user has not enabled this capability
-    MPErrorNetworkConnectionFailed,                 // the device could not connect to the network
-    MPErrorNotFound,                                // the id could not be found in the current storefront
-    MPErrorNotSupported,                            // the request is not supported (ex: trying to add items to a smart playlist)
-    MPErrorCancelled MP_API(ios(10.1)),             // the request was cancelled before it could complete
-    MPErrorRequestTimedOut MP_API(ios(10.3)),
-} MP_API(ios(9.3), macos(10.14.2)) MP_PROHIBITED(watchos);
+    MPErrorUnknown                              = 0,
+    // the user has not granted permission for this request.
+    MPErrorPermissionDenied                     = 1,
+    // the user has not enabled this capability
+    MPErrorCloudServiceCapabilityMissing        = 2,
+    // the device could not connect to the network
+    MPErrorNetworkConnectionFailed              = 3,
+    // the id could not be found in the current storefront
+    MPErrorNotFound                             = 4,
+    // the request is not supported (ex: trying to add items to a smart playlist)
+    MPErrorNotSupported                         = 5,
+    // the request was cancelled before it could complete
+    MPErrorCancelled            MP_API(ios(10.1), tvos(10.1), watchos(5.0), macos(10.14.2))     = 6,
+    MPErrorRequestTimedOut      MP_API(ios(10.3), tvos(10.3), watchos(5.0), macos(10.14.2))     = 7,
+} MP_API(ios(9.3), tvos(9.0), watchos(5.0), macos(10.14.2));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h	2020-03-06 13:48:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h	2020-06-18 10:47:25.000000000 -0400
@@ -18,7 +18,7 @@
 // Concrete subclasses are MPMediaItem and MPMediaItemCollection.
 
 MP_API(ios(4.2))
-MP_PROHIBITED(tvos, macos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaEntity : NSObject <NSSecureCoding>
 
 // Returns YES for properties which can be used to construct MPMediaPropertyPredicates.
@@ -26,10 +26,14 @@
 
 // Executes a provided block with the fetched values for the given item properties, or nil if no value is available for a property.
 // In some cases, enumerating the values for multiple properties can be more efficient than fetching each individual property with -valueForProperty:.
-- (void)enumerateValuesForProperties:(NSSet<NSString *> *)properties usingBlock:(void (^)(NSString *property, id value, BOOL *stop))block MP_API(ios(4.0));
+- (void)enumerateValuesForProperties:(NSSet<NSString *> *)properties usingBlock:(void (^)(NSString *property, id value, BOOL *stop))block
+    MP_API(ios(4.0))
+    API_UNAVAILABLE(tvos, watchos, macos);
 
 // Read-only support for Objective-C subscripting syntax with MPMediaEntity property constants.
-- (nullable id)objectForKeyedSubscript:(id)key MP_API(ios(8.0));
+- (nullable id)objectForKeyedSubscript:(id)key
+    MP_API(ios(8.0))
+    API_UNAVAILABLE(tvos, watchos, macos);
 
 // Returns the value for the given entity property.
 // MPMediaItem and MPMediaPlaylist have their own properties
@@ -37,8 +41,12 @@
 
 #pragma mark - Properties
 
-MP_EXTERN NSString * const MPMediaEntityPropertyPersistentID MP_API(ios(4.2));        // filterable
-@property (nonatomic, readonly) MPMediaEntityPersistentID persistentID MP_API(ios(7.0));
+MP_EXTERN NSString * const MPMediaEntityPropertyPersistentID                        // filterable
+    MP_API(ios(4.2), tvos(9.0), macos(10.12.2))
+    API_UNAVAILABLE(watchos);
+@property (nonatomic, readonly) MPMediaEntityPersistentID persistentID
+    MP_API(ios(7.0))
+    API_UNAVAILABLE(tvos, watchos, macos);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2020-03-09 19:12:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2020-06-18 10:55:52.000000000 -0400
@@ -12,186 +12,234 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class NSImage, UIImage, MPMediaItemArtwork;
+@class MPMediaItemArtwork;
 
 typedef NS_OPTIONS(NSUInteger, MPMediaType) {
     // audio
-    MPMediaTypeMusic                                            = 1 << 0,
-    MPMediaTypePodcast                                          = 1 << 1,
-    MPMediaTypeAudioBook                                        = 1 << 2,
-    MPMediaTypeAudioITunesU MP_API(ios(5.0), macos(10.12.2))    = 1 << 3,
-    MPMediaTypeAnyAudio                                         = 0x00ff,
+    MPMediaTypeMusic                                                                    = 1 << 0,
+    MPMediaTypePodcast                                                                  = 1 << 1,
+    MPMediaTypeAudioBook                                                                = 1 << 2,
+    MPMediaTypeAudioITunesU MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 3,
+    MPMediaTypeAnyAudio                                                                 = 0x00ff,
     
     // video
-    MPMediaTypeMovie        MP_API(ios(5.0), macos(10.12.2))    = 1 << 8,
-    MPMediaTypeTVShow       MP_API(ios(5.0), macos(10.12.2))    = 1 << 9,
-    MPMediaTypeVideoPodcast MP_API(ios(5.0), macos(10.12.2))    = 1 << 10,
-    MPMediaTypeMusicVideo   MP_API(ios(5.0), macos(10.12.2))    = 1 << 11,
-    MPMediaTypeVideoITunesU MP_API(ios(5.0), macos(10.12.2))    = 1 << 12,
-    MPMediaTypeHomeVideo    MP_API(ios(7.0), macos(10.12.2))    = 1 << 13,
-    MPMediaTypeAnyVideo     MP_API(ios(5.0), macos(10.12.2))    = 0xff00,
+    MPMediaTypeMovie        MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 8,
+    MPMediaTypeTVShow       MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 9,
+    MPMediaTypeVideoPodcast MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 10,
+    MPMediaTypeMusicVideo   MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 11,
+    MPMediaTypeVideoITunesU MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 12,
+    MPMediaTypeHomeVideo    MP_API(ios(7.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 1 << 13,
+    MPMediaTypeAnyVideo     MP_API(ios(5.0), tvos(9.0), watchos(5.0), macos(10.12.2))   = 0xff00,
     
-    MPMediaTypeAny                                     = ~0UL
-} MP_API(ios(3.0), tvos(9.0), macos(10.12.2)) MP_PROHIBITED(watchos);
+    MPMediaTypeAny                                                                      = ~0UL
+} MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 
 // An MPMediaItem represents a single piece of media in an MPMediaLibrary.
 // Media items have a unique identifier which persists across application launches.
 
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, macos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaItem : MPMediaEntity
 
 #pragma mark - Properties
 
 // Properties marked filterable can also be used to build MPMediaPropertyPredicates (see MPMediaQuery.h).
 
-MP_EXTERN NSString * const MPMediaItemPropertyPersistentID MP_API(ios(4.2), macos(10.12.2));                            // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyPersistentID                                                              // filterable
+    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) MPMediaEntityPersistentID persistentID MP_API(ios(5.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyMediaType;                                                                // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyMediaType                                                                 // filterable
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) MPMediaType mediaType MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyTitle;                                                                    // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyTitle                                                                     // filterable
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *title MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumTitle;                                                               // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumTitle
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));                                                          // filterable
 @property (nonatomic, readonly, nullable) NSString *albumTitle MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumPersistentID MP_API(ios(4.2), macos(10.12.2));                       // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumPersistentID                                                         // filterable
+    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) MPMediaEntityPersistentID albumPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyArtist;                                                                   // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyArtist                                                                    // filterable
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *artist MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyArtistPersistentID MP_API(ios(4.2), macos(10.12.2));                      // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyArtistPersistentID                                                        // filterable
+    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) MPMediaEntityPersistentID artistPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumArtist;                                                              // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumArtist                                                               // filterable
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *albumArtist MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumArtistPersistentID MP_API(ios(4.2), macos(10.12.2));                 // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumArtistPersistentID                                                   // filterable
+    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) MPMediaEntityPersistentID albumArtistPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyGenre;                                                                    // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyGenre                                                                     // filterable
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *genre MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyGenrePersistentID MP_API(ios(4.2), macos(10.12.2));                       // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyGenrePersistentID                                                         // filterable
+    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) MPMediaEntityPersistentID genrePersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyComposer;                                                                 // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyComposer                                                                  // filterable
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *composer MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyComposerPersistentID MP_API(ios(4.2), macos(10.12.2));                    // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyComposerPersistentID                                                      // filterable
+    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) MPMediaEntityPersistentID composerPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyPlaybackDuration;
+MP_EXTERN NSString * const MPMediaItemPropertyPlaybackDuration
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSTimeInterval playbackDuration MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumTrackNumber;
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumTrackNumber
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSUInteger albumTrackNumber MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAlbumTrackCount;
+MP_EXTERN NSString * const MPMediaItemPropertyAlbumTrackCount
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSUInteger albumTrackCount MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyDiscNumber;
+MP_EXTERN NSString * const MPMediaItemPropertyDiscNumber
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSUInteger discNumber MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyDiscCount;
+MP_EXTERN NSString * const MPMediaItemPropertyDiscCount
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSUInteger discCount MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyArtwork MP_API(ios(3.0), macos(10.13.2));
+MP_EXTERN NSString * const MPMediaItemPropertyArtwork
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.13.2));
 @property (nonatomic, readonly, nullable) MPMediaItemArtwork *artwork MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyIsExplicit MP_API(ios(7.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyIsExplicit
+    MP_API(ios(7.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, getter = isExplicitItem) BOOL explicitItem MP_API(ios(10.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyLyrics;
+MP_EXTERN NSString * const MPMediaItemPropertyLyrics
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *lyrics MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyIsCompilation;                                                            // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyIsCompilation                                                             // filterable
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, getter = isCompilation) BOOL compilation MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyReleaseDate MP_API(ios(4.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyReleaseDate
+    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSDate *releaseDate MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyBeatsPerMinute MP_API(ios(4.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyBeatsPerMinute
+    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSUInteger beatsPerMinute MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyComments MP_API(ios(4.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyComments
+    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *comments MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyAssetURL MP_API(ios(4.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyAssetURL
+    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSURL *assetURL MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyIsCloudItem MP_API(ios(6.0), macos(10.12.2));                             // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyIsCloudItem                                                               // filterable
+    MP_API(ios(6.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, getter = isCloudItem) BOOL cloudItem MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyHasProtectedAsset MP_API(ios(9.2), macos(10.12.2));                       // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyHasProtectedAsset                                                         // filterable
+    MP_API(ios(9.2), tvos(9.2), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, getter = hasProtectedAsset) BOOL protectedAsset MP_API(ios(9.2));
 
-MP_EXTERN NSString * const MPMediaItemPropertyPodcastTitle;                                                             // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyPodcastTitle                                                              // filterable
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *podcastTitle MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyPodcastPersistentID MP_API(ios(4.2), macos(10.12.2));                     // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyPodcastPersistentID                                                       // filterable
+    MP_API(ios(4.2), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) MPMediaEntityPersistentID podcastPersistentID MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyPlayCount;                                                                // filterable
+MP_EXTERN NSString * const MPMediaItemPropertyPlayCount                                                                 // filterable
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSUInteger playCount MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertySkipCount;
+MP_EXTERN NSString * const MPMediaItemPropertySkipCount
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSUInteger skipCount MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyRating;
+MP_EXTERN NSString * const MPMediaItemPropertyRating
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSUInteger rating MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyLastPlayedDate;
+MP_EXTERN NSString * const MPMediaItemPropertyLastPlayedDate
+    MP_API(ios(3.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSDate *lastPlayedDate MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyUserGrouping MP_API(ios(4.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyUserGrouping
+    MP_API(ios(4.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly, nullable) NSString *userGrouping MP_API(ios(8.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyBookmarkTime MP_API(ios(6.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyBookmarkTime
+    MP_API(ios(6.0), tvos(9.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSTimeInterval bookmarkTime MP_API(ios(7.0));
 
-MP_EXTERN NSString * const MPMediaItemPropertyDateAdded MP_API(ios(10.0), macos(10.12.2));
+MP_EXTERN NSString * const MPMediaItemPropertyDateAdded
+    MP_API(ios(10.0), tvos(10.0), watchos(5.0), macos(10.12.2));
 @property (nonatomic, readonly) NSDate *dateAdded MP_API(ios(10.0));
 
 // Matches the id used by MPMusicPlayerController to enqueue store tracks
-MP_EXTERN NSString * const MPMediaItemPropertyPlaybackStoreID MP_API(ios(10.3));
+MP_EXTERN NSString * const MPMediaItemPropertyPlaybackStoreID
+    MP_API(ios(10.3), tvos(10.3), watchos(5.0), macos(10.13));
 @property (nonatomic, readonly) NSString *playbackStoreID MP_API(ios(10.3));
 
 @end
 
 //-----------------------------------------------------
 
+@class NSImage, UIImage;
+
 MP_API(ios(3.0), tvos(9.0), macos(10.12.2), watchos(5.0))
 @interface MPMediaItemArtwork : NSObject
 
+MP_INIT_UNAVAILABLE
+
 #if TARGET_OS_IPHONE
 
-- (instancetype)initWithBoundsSize:(CGSize)boundsSize requestHandler:(UIImage *(^)(CGSize size))requestHandler NS_DESIGNATED_INITIALIZER MP_API(ios(10.0), tvos(10.0));
+- (instancetype)initWithBoundsSize:(CGSize)boundsSize requestHandler:(UIImage *(^)(CGSize size))requestHandler
+    MP_API(ios(10.0), tvos(10.0), watchos(5.0))
+    NS_DESIGNATED_INITIALIZER;
 
 // Returns the artwork image for an item at a given size (in points).
 - (nullable UIImage *)imageWithSize:(CGSize)size;
 
 #else
 
-- (instancetype)initWithBoundsSize:(CGSize)boundsSize requestHandler:(NSImage *(^)(CGSize size))requestHandler NS_DESIGNATED_INITIALIZER MP_API(ios(10.12.2));
+- (instancetype)initWithBoundsSize:(CGSize)boundsSize requestHandler:(NSImage *(^)(CGSize size))requestHandler
+    MP_API(macos(10.12.2))
+    NS_DESIGNATED_INITIALIZER;
 
 // Returns the artwork image for an item at a given size (in points).
-- (nullable NSImage *)imageWithSize:(CGSize)size MP_API(ios(10.12.2));
+- (nullable NSImage *)imageWithSize:(CGSize)size
+    MP_API(macos(10.12.2));
 
 #endif
 
 @property (nonatomic, readonly) CGRect bounds; // The bounds of the full size image (in points).
+
+// MARK: - Deprecated
+
 @property (nonatomic, readonly) CGRect imageCropRect MP_DEPRECATED("cropRect is no longer used", ios(3.0, 10.0));
 
 #if TARGET_OS_IPHONE
 - (instancetype)initWithImage:(UIImage *)image MP_DEPRECATED("Use -initWithBoundsSize:requestHandler:", ios(5.0, 10.0));
 #endif
 
-- (id)init NS_UNAVAILABLE;
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItemCollection.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItemCollection.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItemCollection.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItemCollection.h	2020-06-18 10:47:24.000000000 -0400
@@ -15,7 +15,7 @@
 // An MPMediaItemCollection is a collection of related MPMediaItems in a media library.
 
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, macos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaItemCollection : MPMediaEntity
 
 // Creates a media item collection by copying an array of MPMediaItems.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h	2020-06-18 10:47:24.000000000 -0400
@@ -28,10 +28,10 @@
     MPMediaLibraryAuthorizationStatusDenied,
     MPMediaLibraryAuthorizationStatusRestricted,
     MPMediaLibraryAuthorizationStatusAuthorized,
-} MP_API(ios(9.3)) MP_PROHIBITED(tvos, macos, watchos);
+} MP_API(ios(9.3)) API_UNAVAILABLE(tvos, watchos, macos);
 
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, macos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaLibrary : NSObject <NSSecureCoding>
 
 + (MPMediaLibrary *)defaultMediaLibrary;
@@ -65,6 +65,6 @@
 // Notifications
 
 // Any items or playlists which were previously cached should be re-evaluated from queries when MPMediaLibraryDidChangeNotification is posted.
-MP_EXTERN NSString * const MPMediaLibraryDidChangeNotification MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMediaLibraryDidChangeNotification API_UNAVAILABLE(tvos, watchos, macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h	2020-06-18 10:47:24.000000000 -0400
@@ -6,8 +6,9 @@
 //
 
 #import <MediaPlayer/MediaPlayerDefines.h>
-#if MP_HAS_UIVIEW
-#import <Foundation/Foundation.h>
+
+#if MP_HAS_UIKIT
+
 #import <UIKit/UIKit.h>
 #import <MediaPlayer/MPMediaItem.h>
 #import <MediaPlayer/MPMediaItemCollection.h>
@@ -19,7 +20,8 @@
 // MPMediaPickerController is a UIViewController for visually selecting media items.
 // To display it, present it modally on an existing view controller.
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(watchos)
+MP_UNAVAILABLE(tvos, macos)
 @interface MPMediaPickerController : UIViewController
 
 - (instancetype)initWithMediaTypes:(MPMediaType)mediaTypes NS_DESIGNATED_INITIALIZER;
@@ -37,7 +39,8 @@
 
 @end
 
-MP_PROHIBITED(tvos, watchos)
+MP_UNAVAILABLE(tvos, macos)
+API_UNAVAILABLE(watchos)
 @protocol MPMediaPickerControllerDelegate<NSObject>
 @optional
 
@@ -47,5 +50,7 @@
 - (void)mediaPickerDidCancel:(MPMediaPickerController *)mediaPicker;
 
 @end
+
 NS_ASSUME_NONNULL_END
+
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h	2020-03-06 13:48:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h	2020-06-18 10:47:25.000000000 -0400
@@ -8,6 +8,8 @@
 #import <MediaPlayer/MediaPlayerDefines.h>
 #import <Foundation/Foundation.h>
 
+MP_API(ios(3.0))
+API_UNAVAILABLE(tvos, watchos, macos)
 @protocol MPMediaPlayback
 
 // Prepares the current queue for playback, interrupting any active (non-mixible) audio sessions.
@@ -42,4 +44,4 @@
 
 // Posted when the prepared state changes of an object conforming to the MPMediaPlayback protocol changes.
 // This supersedes MPMoviePlayerContentPreloadDidFinishNotification.
-MP_EXTERN NSString * const MPMediaPlaybackIsPreparedToPlayDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos);
+MP_EXTERN NSString * const MPMediaPlaybackIsPreparedToPlayDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0));
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h	2020-06-18 10:47:24.000000000 -0400
@@ -19,12 +19,12 @@
     MPMediaPlaylistAttributeOnTheGo = (1 << 0), // if set, the playlist was created on a device rather than synced from iTunes
     MPMediaPlaylistAttributeSmart   = (1 << 1),
     MPMediaPlaylistAttributeGenius  = (1 << 2)
-} MP_API(ios(3.0)) MP_PROHIBITED(tvos, macos, watchos);
+} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
 
 // An MPMediaPlaylist is a collection of related MPMediaItems in an MPMediaLibrary.
 // Playlists have a unique identifier which persists across application launches.
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, macos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaPlaylist : MPMediaItemCollection
 
 #pragma mark - Properties
@@ -34,6 +34,9 @@
 MP_EXTERN NSString * const MPMediaPlaylistPropertyPersistentID;                             // filterable
 @property (nonatomic, readonly) MPMediaEntityPersistentID persistentID MP_API(ios(7.0));
 
+MP_EXTERN NSString * const MPMediaPlaylistPropertyCloudGlobalID MP_API(ios(9.0));           // filterable
+@property (nonatomic, readonly, nullable) NSString *cloudGlobalID MP_API(ios(14.0));
+
 MP_EXTERN NSString * const MPMediaPlaylistPropertyName;                                     // filterable
 @property (nonatomic, readonly, nullable) NSString *name MP_API(ios(7.0));
 
@@ -51,16 +54,21 @@
 MP_EXTERN NSString * const MPMediaPlaylistPropertyAuthorDisplayName MP_API(ios(9.3));
 @property (nonatomic, readonly, nullable) NSString *authorDisplayName MP_API(ios(9.3));
 
-- (void)addItemWithProductID:(NSString *)productID completionHandler:(nullable void (^)(NSError * __nullable error))completionHandler MP_API(ios(9.3));
-- (void)addMediaItems:(NSArray<MPMediaItem *> *)mediaItems completionHandler:(nullable void (^)(NSError * __nullable error))completionHandler MP_API(ios(9.3));
+- (void)addItemWithProductID:(NSString *)productID completionHandler:(nullable void (^)(NSError * __nullable error))completionHandler
+    MP_API(ios(9.3))
+    MP_UNAVAILABLE(macos);
+- (void)addMediaItems:(NSArray<MPMediaItem *> *)mediaItems completionHandler:(nullable void (^)(NSError * __nullable error))completionHandler
+    MP_API(ios(9.3))
+    MP_UNAVAILABLE(macos);
 
 @end
 
 MP_API(ios(9.3))
-MP_PROHIBITED(tvos, macos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaPlaylistCreationMetadata : NSObject
 
-- (id)init NS_UNAVAILABLE;
+MP_INIT_UNAVAILABLE
+
 - (instancetype)initWithName:(NSString *)name NS_DESIGNATED_INITIALIZER;
 
 /// The display name of the playlist.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuery.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuery.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuery.h	2020-03-06 13:50:08.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuery.h	2020-06-18 10:56:50.000000000 -0400
@@ -24,11 +24,11 @@
     MPMediaGroupingGenre,
     MPMediaGroupingPlaylist,
     MPMediaGroupingPodcastTitle
-} MP_API(ios(3.0)) MP_PROHIBITED(tvos, macos, watchos);
+} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
 
 // MPMediaQuery represents a collection of items or playlists determined by a chain of MPMediaPredicate objects.
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, macos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaQuery : NSObject <NSSecureCoding, NSCopying>
 
 - (instancetype)initWithFilterPredicates:(nullable NSSet<MPMediaPredicate *> *)filterPredicates NS_DESIGNATED_INITIALIZER;
@@ -71,7 +71,7 @@
 // See the concrete subclass MPMediaPropertyPredicate for filtering options.
 
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, macos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaPredicate : NSObject <NSSecureCoding> {}
 @end
 
@@ -82,10 +82,10 @@
 typedef NS_ENUM(NSInteger, MPMediaPredicateComparison) {
     MPMediaPredicateComparisonEqualTo,
     MPMediaPredicateComparisonContains
-} MP_API(ios(3.0)) MP_PROHIBITED(tvos, macos, watchos);
+} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
 
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, macos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaPropertyPredicate : MPMediaPredicate
 
 + (MPMediaPropertyPredicate *)predicateWithValue:(nullable id)value forProperty:(NSString *)property; // comparisonType is MPMediaPredicateComparisonEqualTo
@@ -104,12 +104,16 @@
 
 // Returns the item property for a given grouping type.
 // For example, [MPMediaItem persistentIDPropertyForGroupingType:MPMediaGroupingAlbum] returns MPMediaItemPropertyAlbumPersistentID.
-+ (NSString *)persistentIDPropertyForGroupingType:(MPMediaGrouping)groupingType MP_API(ios(4.2));
++ (NSString *)persistentIDPropertyForGroupingType:(MPMediaGrouping)groupingType
+    MP_API(ios(4.2))
+    API_UNAVAILABLE(tvos, watchos, macos);
 
 // Returns the item property to determine a title for a given grouping type.
 // For example, [MPMediaItem titlePropertyForGroupingType:MPMediaGroupingAlbum] returns MPMediaItemPropertyAlbumTitle.
 // Note that distinct collections will not necessarily have unique titles, e.g. an album may exist with the title "Greatest Hits" for multiple artists.
-+ (NSString *)titlePropertyForGroupingType:(MPMediaGrouping)groupingType MP_API(ios(4.2));
++ (NSString *)titlePropertyForGroupingType:(MPMediaGrouping)groupingType
+    MP_API(ios(4.2))
+    API_UNAVAILABLE(tvos, watchos, macos);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuerySection.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuerySection.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuerySection.h	2020-03-06 13:48:31.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaQuerySection.h	2020-06-18 10:47:24.000000000 -0400
@@ -12,7 +12,7 @@
 
 // An MPMediaQuerySection object represents a single section grouping for a query.
 MP_API(ios(4.2))
-MP_PROHIBITED(tvos, macos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMediaQuerySection : NSObject <NSSecureCoding, NSCopying>
 
 // The localized title of the section grouping.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h	2020-03-09 19:12:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h	2020-06-18 10:56:50.000000000 -0400
@@ -6,11 +6,16 @@
 //
 
 #import <MediaPlayer/MediaPlayerDefines.h>
-#if MP_HAS_UIVIEW
+
+#if MP_HAS_UIKIT
+
 #import <Foundation/Foundation.h>
 #import <MediaPlayer/MPMediaPlayback.h>
 #import <UIKit/UIKit.h>
 
+MP_DEPRECATED_BEGIN("Use AVPlayerViewController in AVKit", ios(3.2, 9.0))
+MP_UNAVAILABLE_BEGIN(tvos, watchos, macos)
+
 @class MPMovieAccessLog, MPMovieErrorLog;
 
 // -----------------------------------------------------------------------------
@@ -21,7 +26,7 @@
     MPMovieScalingModeAspectFit,  // Uniform scale until one dimension fits
     MPMovieScalingModeAspectFill, // Uniform scale until the movie fills the visible bounds. One dimension may have clipped contents
     MPMovieScalingModeFill        // Non-uniform scale. Both render dimensions will exactly match the visible bounds
-} MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(2.0, 9.0)) MP_PROHIBITED(tvos, watchos);
+};
 
 typedef NS_ENUM(NSInteger, MPMoviePlaybackState) {
     MPMoviePlaybackStateStopped,
@@ -30,19 +35,19 @@
     MPMoviePlaybackStateInterrupted,
     MPMoviePlaybackStateSeekingForward,
     MPMoviePlaybackStateSeekingBackward
-} MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+};
 
 typedef NS_OPTIONS(NSUInteger, MPMovieLoadState) {
     MPMovieLoadStateUnknown        = 0,
     MPMovieLoadStatePlayable       = 1 << 0,
     MPMovieLoadStatePlaythroughOK  = 1 << 1, // Playback will be automatically started in this state when shouldAutoplay is YES
     MPMovieLoadStateStalled        = 1 << 2, // Playback will be automatically paused in this state, if started
-} MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+};
 
 typedef NS_ENUM(NSInteger, MPMovieRepeatMode) {
     MPMovieRepeatModeNone,
     MPMovieRepeatModeOne
-} MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+};
 
 typedef NS_ENUM(NSInteger, MPMovieControlStyle) {
     MPMovieControlStyleNone,       // No controls
@@ -50,13 +55,13 @@
     MPMovieControlStyleFullscreen, // Controls for fullscreen playback
     
     MPMovieControlStyleDefault = MPMovieControlStyleEmbedded
-} MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+};
 
 typedef NS_ENUM(NSInteger, MPMovieFinishReason) {
     MPMovieFinishReasonPlaybackEnded,
     MPMovieFinishReasonPlaybackError,
     MPMovieFinishReasonUserExited
-} MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+};
 
 // -----------------------------------------------------------------------------
 // Movie Property Types
@@ -65,21 +70,19 @@
     MPMovieMediaTypeMaskNone  = 0,
     MPMovieMediaTypeMaskVideo = 1 << 0,
     MPMovieMediaTypeMaskAudio = 1 << 1
-} MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+};
 
 typedef NS_ENUM(NSInteger, MPMovieSourceType) {
     MPMovieSourceTypeUnknown,
     MPMovieSourceTypeFile,     // Local or progressively downloaded network content
     MPMovieSourceTypeStreaming // Live or on-demand streaming content
-} MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+};
 
 // -----------------------------------------------------------------------------
 // Movie Player
 // 
 // See MPMediaPlayback.h for the playback methods.
 
-MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(2.0, 9.0))
-MP_PROHIBITED(tvos, watchos)
 @interface MPMoviePlayerController : NSObject <MPMediaPlayback>
 
 - (instancetype)initWithContentURL:(NSURL *)url NS_DESIGNATED_INITIALIZER;
@@ -153,45 +156,45 @@
 // Movie Player Notifications
 
 // Posted when the scaling mode changes.
-MP_EXTERN NSString * const MPMoviePlayerScalingModeDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(2.0, 9.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMoviePlayerScalingModeDidChangeNotification;
 
 // Posted when movie playback ends or a user exits playback.
-MP_EXTERN NSString * const MPMoviePlayerPlaybackDidFinishNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(2.0, 9.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMoviePlayerPlaybackDidFinishNotification;
 
-MP_EXTERN NSString * const MPMoviePlayerPlaybackDidFinishReasonUserInfoKey MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos); // NSNumber (MPMovieFinishReason)
+MP_EXTERN NSString * const MPMoviePlayerPlaybackDidFinishReasonUserInfoKey; // NSNumber (MPMovieFinishReason)
 
 // Posted when the playback state changes, either programatically or by the user.
-MP_EXTERN NSString * const MPMoviePlayerPlaybackStateDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMoviePlayerPlaybackStateDidChangeNotification;
 
 // Posted when the network load state changes.
-MP_EXTERN NSString * const MPMoviePlayerLoadStateDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMoviePlayerLoadStateDidChangeNotification;
 
 // Posted when the currently playing movie changes.
-MP_EXTERN NSString * const MPMoviePlayerNowPlayingMovieDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMoviePlayerNowPlayingMovieDidChangeNotification;
 
 // Posted when the movie player enters or exits fullscreen mode.
-MP_EXTERN NSString * const MPMoviePlayerWillEnterFullscreenNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN NSString * const MPMoviePlayerDidEnterFullscreenNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN NSString * const MPMoviePlayerWillExitFullscreenNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN NSString * const MPMoviePlayerDidExitFullscreenNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN NSString * const MPMoviePlayerFullscreenAnimationDurationUserInfoKey MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos); // NSNumber of double (NSTimeInterval)
-MP_EXTERN NSString * const MPMoviePlayerFullscreenAnimationCurveUserInfoKey MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);     // NSNumber of NSUInteger (UIViewAnimationCurve)
+MP_EXTERN NSString * const MPMoviePlayerWillEnterFullscreenNotification;
+MP_EXTERN NSString * const MPMoviePlayerDidEnterFullscreenNotification;
+MP_EXTERN NSString * const MPMoviePlayerWillExitFullscreenNotification;
+MP_EXTERN NSString * const MPMoviePlayerDidExitFullscreenNotification;
+MP_EXTERN NSString * const MPMoviePlayerFullscreenAnimationDurationUserInfoKey; // NSNumber of double (NSTimeInterval)
+MP_EXTERN NSString * const MPMoviePlayerFullscreenAnimationCurveUserInfoKey;     // NSNumber of NSUInteger (UIViewAnimationCurve)
 
 // Posted when the movie player begins or ends playing video via AirPlay.
-MP_EXTERN NSString * const MPMoviePlayerIsAirPlayVideoActiveDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(5.0, 9.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMoviePlayerIsAirPlayVideoActiveDidChangeNotification;
 
 // Posted when the ready for display state changes.
-MP_EXTERN NSString * const MPMoviePlayerReadyForDisplayDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(6.0, 9.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMoviePlayerReadyForDisplayDidChangeNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(6.0, 9.0));
 
 // -----------------------------------------------------------------------------
 // Movie Property Notifications
 
 // Calling -prepareToPlay on the movie player will begin determining movie properties asynchronously.
 // These notifications are posted when the associated movie property becomes available.
-MP_EXTERN NSString * const MPMovieMediaTypesAvailableNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN NSString * const MPMovieSourceTypeAvailableNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos); // Posted if the movieSourceType is MPMovieSourceTypeUnknown when preparing for playback.
-MP_EXTERN NSString * const MPMovieDurationAvailableNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN NSString * const MPMovieNaturalSizeAvailableNotification MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMovieMediaTypesAvailableNotification;
+MP_EXTERN NSString * const MPMovieSourceTypeAvailableNotification; // Posted if the movieSourceType is MPMovieSourceTypeUnknown when preparing for playback.
+MP_EXTERN NSString * const MPMovieDurationAvailableNotification;
+MP_EXTERN NSString * const MPMovieNaturalSizeAvailableNotification;
 
 // -----------------------------------------------------------------------------
 // Thumbnails
@@ -199,28 +202,28 @@
 typedef NS_ENUM(NSInteger, MPMovieTimeOption) {
     MPMovieTimeOptionNearestKeyFrame,
     MPMovieTimeOptionExact
-} MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+};
 
 @interface MPMoviePlayerController (MPMoviePlayerThumbnailGeneration)
 
 // Returns a thumbnail at the given time.
 // Deprecated.  Use -requestThumbnailImagesAtTimes:timeOption: / MPMoviePlayerThumbnailImageRequestDidFinishNotification instead.
-- (UIImage *)thumbnailImageAtTime:(NSTimeInterval)playbackTime timeOption:(MPMovieTimeOption)option MP_DEPRECATED("Use AVFoundation.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+- (UIImage *)thumbnailImageAtTime:(NSTimeInterval)playbackTime timeOption:(MPMovieTimeOption)option;
 
 // Asynchronously request thumbnails for one or more times, provided as an array of NSNumbers (double).
 // Posts MPMoviePlayerThumbnailImageRequestDidFinishNotification on completion.
-- (void)requestThumbnailImagesAtTimes:(NSArray *)playbackTimes timeOption:(MPMovieTimeOption)option MP_DEPRECATED("Use AVFoundation.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+- (void)requestThumbnailImagesAtTimes:(NSArray *)playbackTimes timeOption:(MPMovieTimeOption)option;
 
 // Cancels all pending asynchronous thumbnail requests.
-- (void)cancelAllThumbnailImageRequests MP_DEPRECATED("Use AVFoundation.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+- (void)cancelAllThumbnailImageRequests;
 
 @end
 
 // Posted when each thumbnail image request is completed.
-MP_EXTERN NSString * const MPMoviePlayerThumbnailImageRequestDidFinishNotification MP_DEPRECATED("Use AVFoundation.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN NSString * const MPMoviePlayerThumbnailImageKey MP_DEPRECATED("Use AVFoundation.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos); // UIImage, may be nil if an error occurred.
-MP_EXTERN NSString * const MPMoviePlayerThumbnailTimeKey MP_DEPRECATED("Use AVFoundation.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos); // NSNumber (double)
-MP_EXTERN NSString * const MPMoviePlayerThumbnailErrorKey MP_DEPRECATED("Use AVFoundation.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos); // NSError
+MP_EXTERN NSString * const MPMoviePlayerThumbnailImageRequestDidFinishNotification;
+MP_EXTERN NSString * const MPMoviePlayerThumbnailImageKey; // UIImage, may be nil if an error occurred.
+MP_EXTERN NSString * const MPMoviePlayerThumbnailTimeKey; // NSNumber (double)
+MP_EXTERN NSString * const MPMoviePlayerThumbnailErrorKey; // NSError
 
 // -----------------------------------------------------------------------------
 // Timed Metadata
@@ -228,12 +231,11 @@
 @interface MPMoviePlayerController (MPMoviePlayerTimedMetadataAdditions)
 
 // Returns an array of the most recent MPTimedMetadata objects provided by the media stream.
-@property (nonatomic, readonly) NSArray *timedMetadata MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(4.0, 9.0)) MP_PROHIBITED(tvos, watchos);
+@property (nonatomic, readonly) NSArray *timedMetadata MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(4.0, 9.0));
 
 @end
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0))
-MP_PROHIBITED(tvos, watchos)
 @interface MPTimedMetadata : NSObject
 
 // A key which identifies a piece of timed metadata.
@@ -254,25 +256,25 @@
 @end
 
 // Posted when new timed metadata arrives.
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataUpdatedNotification MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataUserInfoKey MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0)) MP_PROHIBITED(tvos, watchos);       // NSDictionary of the most recent MPTimedMetadata objects.
+MP_EXTERN NSString * const MPMoviePlayerTimedMetadataUpdatedNotification MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));
+MP_EXTERN NSString * const MPMoviePlayerTimedMetadataUserInfoKey MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));       // NSDictionary of the most recent MPTimedMetadata objects.
 
 // Additional dictionary keys for use with the 'allMetadata' property. All keys are optional.
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyName MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0)) MP_PROHIBITED(tvos, watchos);           // NSString
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyInfo MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0)) MP_PROHIBITED(tvos, watchos);           // NSString
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyMIMEType MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0)) MP_PROHIBITED(tvos, watchos);       // NSString
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyDataType MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0)) MP_PROHIBITED(tvos, watchos);       // NSString
-MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyLanguageCode MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0)) MP_PROHIBITED(tvos, watchos);   // NSString (ISO 639-2)
+MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyName MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));           // NSString
+MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyInfo MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));           // NSString
+MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyMIMEType MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));       // NSString
+MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyDataType MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));       // NSString
+MP_EXTERN NSString * const MPMoviePlayerTimedMetadataKeyLanguageCode MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0));   // NSString (ISO 639-2)
 
 // -----------------------------------------------------------------------------
 
 @interface MPMoviePlayerController (MPMovieLogging)
 
 // Returns an object that represents a snapshot of the network access log. Can be nil.
-@property (nonatomic, readonly) MPMovieAccessLog *accessLog MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0)) MP_PROHIBITED(tvos, watchos);
+@property (nonatomic, readonly) MPMovieAccessLog *accessLog MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0));
 
 // Returns an object that represents a snapshot of the error log. Can be nil.
-@property (nonatomic, readonly) MPMovieErrorLog *errorLog MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0)) MP_PROHIBITED(tvos, watchos);
+@property (nonatomic, readonly) MPMovieErrorLog *errorLog MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0));
 
 @end
 
@@ -281,7 +283,6 @@
 // Each MPMovieAccessLogEvent instance collates the data that relates to each uninterrupted period of playback.
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
-MP_PROHIBITED(tvos, watchos)
 @interface MPMovieAccessLog : NSObject <NSCopying>
 
 // Returns the webserver access log into a textual format that conforms to the W3C Extended Log File Format for web server log files.
@@ -300,7 +301,6 @@
 // An MPMovieErrorLog provides data to identify if, and when, network resource playback failures occured.
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
-MP_PROHIBITED(tvos, watchos)
 @interface MPMovieErrorLog : NSObject <NSCopying>
 
 // Returns the webserver error log into a textual format that conforms to the W3C Extended Log File Format for web server log files.
@@ -319,7 +319,6 @@
 // An MPMovieAccessLogEvent repesents a single access log entry.
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
-MP_PROHIBITED(tvos, watchos)
 @interface MPMovieAccessLogEvent : NSObject <NSCopying>
 
 // A count of media segments downloaded from the server to this client.
@@ -370,7 +369,6 @@
 // An MPMovieErrorLogEvent repesents a single error log entry.
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
-MP_PROHIBITED(tvos, watchos)
 @interface MPMovieErrorLogEvent : NSObject <NSCopying>
 
 // The date and time when the error occured.
@@ -404,7 +402,11 @@
 
 // Indicates if the movie player should inherit the application's audio session instead of creating a new session (which would interrupt the application's session).
 // Defaults to YES. Setting this property during playback will not take effect until playback is stopped and started again.
-@property (nonatomic) BOOL useApplicationAudioSession MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(6.0, 9.0)) MP_PROHIBITED(tvos, watchos);
+@property (nonatomic) BOOL useApplicationAudioSession MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(6.0, 9.0));
 
 @end
+
+MP_DEPRECATED_END
+MP_UNAVAILABLE_END
+
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h	2020-03-06 13:48:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h	2020-06-18 10:47:25.000000000 -0400
@@ -6,14 +6,16 @@
 //
 
 #import <MediaPlayer/MediaPlayerDefines.h>
-#if MP_HAS_UIVIEW
-#import <Foundation/Foundation.h>
+
+#if MP_HAS_UIKIT
+
 #import <UIKit/UIViewController.h>
 
 @class MPMoviePlayerController;
 
-MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0))
-MP_PROHIBITED(tvos, watchos)
+MP_DEPRECATED_BEGIN("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0))
+MP_UNAVAILABLE_BEGIN(tvos, watchos, macos)
+
 @interface MPMoviePlayerViewController : UIViewController
 
 - (instancetype)initWithContentURL:(NSURL *)contentURL NS_DESIGNATED_INITIALIZER;
@@ -28,8 +30,12 @@
 
 @interface UIViewController (MPMoviePlayerViewController)
 
-- (void)presentMoviePlayerViewControllerAnimated:(MPMoviePlayerViewController *)moviePlayerViewController MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
-- (void)dismissMoviePlayerViewControllerAnimated MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0)) MP_PROHIBITED(tvos, watchos);
+- (void)presentMoviePlayerViewControllerAnimated:(MPMoviePlayerViewController *)moviePlayerViewController MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0));
+- (void)dismissMoviePlayerViewControllerAnimated MP_DEPRECATED("Use AVPlayerViewController in AVKit.", ios(3.2, 9.0));
 
 @end
+
+MP_UNAVAILABLE_END
+MP_DEPRECATED_END
+
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	2020-06-18 10:47:24.000000000 -0400
@@ -13,18 +13,17 @@
 NS_ASSUME_NONNULL_BEGIN
 
 MP_API(ios(10.3))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMusicPlayerControllerQueue : NSObject
 
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
+MP_INIT_UNAVAILABLE
 
 @property (nonatomic, copy, readonly) NSArray<MPMediaItem *> *items;
 
 @end
 
 MP_API(ios(10.3))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMusicPlayerControllerMutableQueue : MPMusicPlayerControllerQueue
 
 - (void)insertQueueDescriptor:(MPMusicPlayerQueueDescriptor *)queueDescriptor afterItem:(nullable MPMediaItem *)afterItem;
@@ -33,7 +32,7 @@
 @end
 
 MP_API(ios(10.3))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMusicPlayerApplicationController : MPMusicPlayerController
 
 - (void)performQueueTransaction:(void (^)(MPMusicPlayerControllerMutableQueue *queue))queueTransaction completionHandler:(void (^)(MPMusicPlayerControllerQueue *queue, NSError *_Nullable error))completionHandler;
@@ -41,6 +40,8 @@
 @end
 
 // Posted when the queue changes
-MP_EXTERN NSString * const MPMusicPlayerControllerQueueDidChangeNotification MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPMusicPlayerControllerQueueDidChangeNotification
+    MP_API(ios(10.3))
+    API_UNAVAILABLE(tvos, watchos, macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2020-03-09 19:12:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2020-06-18 10:42:17.000000000 -0400
@@ -24,31 +24,36 @@
     MPMusicPlaybackStateInterrupted,
     MPMusicPlaybackStateSeekingForward,
     MPMusicPlaybackStateSeekingBackward
-} MP_API(ios(3.0)) MP_PROHIBITED(tvos, watchos);
+} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
 
 typedef NS_ENUM(NSInteger, MPMusicRepeatMode) {
     MPMusicRepeatModeDefault, // the user's preference for repeat mode
     MPMusicRepeatModeNone,
     MPMusicRepeatModeOne,
     MPMusicRepeatModeAll
-} MP_API(ios(3.0)) MP_PROHIBITED(tvos, watchos);
+} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
 
 typedef NS_ENUM(NSInteger, MPMusicShuffleMode) {
     MPMusicShuffleModeDefault, // the user's preference for shuffle mode
     MPMusicShuffleModeOff,
     MPMusicShuffleModeSongs,
     MPMusicShuffleModeAlbums
-} MP_API(ios(3.0)) MP_PROHIBITED(tvos, watchos);
+} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
 
 @protocol MPSystemMusicPlayerController <NSObject>
+
 /// Switches to Music to play the content provided by the queue descriptor.
-- (void)openToPlayQueueDescriptor:(MPMusicPlayerQueueDescriptor *)queueDescriptor MP_API(ios(11.0)) MP_PROHIBITED(tvos, watchos) NS_SWIFT_NAME(openToPlay(_:));
+- (void)openToPlayQueueDescriptor:(MPMusicPlayerQueueDescriptor *)queueDescriptor
+    MP_API(ios(11.0))
+    MP_UNAVAILABLE(tvos, watchos, macos)
+    NS_SWIFT_NAME(openToPlay(_:));
+
 @end
 
 // MPMusicPlayerController allows playback of MPMediaItems through the Music application.
 // See MPMediaPlayback.h for basic playback control.
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMusicPlayerController : NSObject <MPMediaPlayback>
 
 /// Playing items with applicationMusicPlayer does not affect Music's playback state.
@@ -60,8 +65,7 @@
 /// Playing media items with the systemMusicPlayer will replace the user's current Music state.
 @property (class, readonly) MPMusicPlayerController<MPSystemMusicPlayerController> *systemMusicPlayer;
 
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
+MP_INIT_UNAVAILABLE
 
 // Returns the current playback state of the music player
 @property (nonatomic, readonly) MPMusicPlaybackState playbackState;
@@ -74,7 +78,8 @@
 
 // The current volume of playing music, in the range of 0.0 to 1.0.
 // This property is deprecated -- use MPVolumeView for volume control instead.
-@property (nonatomic) float volume MP_DEPRECATED("Use MPVolumeView for volume control.", ios(3.0, 7.0));
+@property (nonatomic) float volume
+    MP_DEPRECATED("Use MPVolumeView for volume control.", ios(3.0, 7.0));
 
 // Returns the currently playing media item, or nil if none is playing.
 // Setting the nowPlayingItem to an item in the current queue will begin playback at that item.
@@ -117,17 +122,24 @@
 - (void)beginGeneratingPlaybackNotifications;
 - (void)endGeneratingPlaybackNotifications;
 
-@property (class, readonly) MPMusicPlayerController *iPodMusicPlayer MP_DEPRECATED_WITH_REPLACEMENT("systemMusicPlayer", ios(3.0, 8.0));
+@property (class, readonly) MPMusicPlayerController *iPodMusicPlayer
+    MP_DEPRECATED_WITH_REPLACEMENT("systemMusicPlayer", ios(3.0, 8.0));
 
 @end
 
 // Posted when the playback state changes, either programatically or by the user.
-MP_EXTERN NSNotificationName const MPMusicPlayerControllerPlaybackStateDidChangeNotification MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSNotificationName const MPMusicPlayerControllerPlaybackStateDidChangeNotification
+    MP_API(ios(3.0))
+    API_UNAVAILABLE(tvos, watchos, macos);
 
 // Posted when the currently playing media item changes.
-MP_EXTERN NSNotificationName const MPMusicPlayerControllerNowPlayingItemDidChangeNotification MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSNotificationName const MPMusicPlayerControllerNowPlayingItemDidChangeNotification
+    MP_API(ios(3.0))
+    API_UNAVAILABLE(tvos, watchos, macos);
 
 // Posted when the current volume changes.
-MP_EXTERN NSNotificationName const MPMusicPlayerControllerVolumeDidChangeNotification MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSNotificationName const MPMusicPlayerControllerVolumeDidChangeNotification
+    MP_API(ios(3.0))
+    API_UNAVAILABLE(tvos, watchos, macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	2020-06-18 10:47:24.000000000 -0400
@@ -13,14 +13,13 @@
 @class MPMediaItem, MPMediaItemCollection, MPMediaQuery;
 
 MP_API(ios(10.1))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMusicPlayerQueueDescriptor : NSObject
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
+MP_INIT_UNAVAILABLE
 @end
 
 MP_API(ios(10.1))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMusicPlayerMediaItemQueueDescriptor : MPMusicPlayerQueueDescriptor
 
 - (instancetype)initWithQuery:(MPMediaQuery *)query;
@@ -36,7 +35,7 @@
 @end
 
 MP_API(ios(10.1))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMusicPlayerStoreQueueDescriptor : MPMusicPlayerQueueDescriptor
 
 - (instancetype)initWithStoreIDs:(NSArray<NSString *> *)storeIDs;
@@ -50,7 +49,7 @@
 @end
 
 MP_API(ios(11.0))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMusicPlayerPlayParameters : NSObject
 
 - (nullable instancetype)initWithDictionary:(NSDictionary<NSString *, id> *)dictionary;
@@ -60,7 +59,7 @@
 @end
 
 MP_API(ios(11.0))
-MP_PROHIBITED(tvos, watchos)
+API_UNAVAILABLE(tvos, watchos, macos)
 @interface MPMusicPlayerPlayParametersQueueDescriptor : MPMusicPlayerQueueDescriptor
 
 - (instancetype)initWithPlayParametersQueue:(NSArray<MPMusicPlayerPlayParameters *> *)playParametersQueue;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2020-03-06 13:50:47.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2020-06-09 06:44:39.000000000 -0400
@@ -55,8 +55,8 @@
 /// Returns the default now playing info center.
 /// The default center holds now playing info about the current application.
 + (MPNowPlayingInfoCenter *)defaultCenter;
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
+
+MP_INIT_UNAVAILABLE
 
 /// The current now playing info for the center.
 /// Setting the info to nil will clear it.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingSession.h	2020-06-18 10:47:24.000000000 -0400
@@ -0,0 +1,67 @@
+//
+//  MPNowPlayingSession.h
+//  MediaPlayer
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MPNowPlayingInfoCenter;
+@class MPRemoteCommandCenter;
+@class AVPlayer;
+@protocol MPNowPlayingSessionDelegate;
+
+MP_API(tvos(14.0)) MP_UNAVAILABLE(ios, macos, watchos)
+@interface MPNowPlayingSession : NSObject
+
+/// Creates a session associated with a given AVPlayer instance. This will assert if players is nil or empty. 
+- (instancetype)initWithPlayers:(NSArray<AVPlayer *> *)players;
+
+MP_INIT_UNAVAILABLE
+
+/// AVPlayer instances associated with this session.
+@property (nonatomic, strong, readonly) NSArray<AVPlayer *> *players;
+
+@property (nonatomic, weak, nullable) id<MPNowPlayingSessionDelegate> delegate;
+
+/// The now playing info center that is associated with this session.
+@property (nonatomic, strong, readonly) MPNowPlayingInfoCenter *nowPlayingInfoCenter;
+
+/// The remote command center that is associated with this session.
+@property (nonatomic, strong, readonly) MPRemoteCommandCenter *remoteCommandCenter;
+
+/// Returns a Boolean value indicating whether this session can become the App's active now playing session.
+@property (nonatomic, readonly) BOOL canBecomeActive;
+
+/// Returns a Boolean value indicating whether this session is the App's active now playing session.
+@property (nonatomic, readonly, getter=isActive) BOOL active;
+
+/// Asks the system to make this session the active now playing sessin for the App.
+- (void)becomeActiveIfPossibleWithCompletion:(void (^ _Nullable)(BOOL isActive))completion;
+
+/// Add AVPlayer instance to this session.
+- (void)addPlayer:(AVPlayer *)player;
+
+/// Remove AVPlayer instance from this session.
+- (void)removePlayer:(AVPlayer *)player;
+
+@end
+
+
+MP_API(tvos(14.0)) MP_UNAVAILABLE(ios, macos, watchos)
+@protocol MPNowPlayingSessionDelegate <NSObject>
+
+@optional
+/// Tells the delegate that the session has changed its active status.
+- (void)nowPlayingSessionDidChangeActive:(MPNowPlayingSession *)nowPlayingSession;
+
+/// Tells the delegate that the session has changed its can become active status.
+- (void)nowPlayingSessionDidChangeCanBecomeActive:(MPNowPlayingSession *)nowPlayingSession;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	2020-06-18 10:47:24.000000000 -0400
@@ -18,7 +18,7 @@
 /// systems in a meaningful way, so that features like user interfaces and play
 /// queues can be setup automatically.
 MP_API(ios(7.1))
-MP_PROHIBITED(tvos, macos, watchos)
+MP_UNAVAILABLE(tvos, macos, watchos)
 @protocol MPPlayableContentDataSource <NSObject>
 @optional
 
@@ -42,7 +42,7 @@
 /// to be retrieved.
 /// Client applications should always call the completion handler after loading
 /// has finished, if this method is implemented.
-- (void)contentItemForIdentifier:(NSString *)identifier completionHandler:(void(^)(MPContentItem *__nullable, NSError * __nullable))completionHandler MP_API(ios(10.0)) MP_PROHIBITED(tvos, macos, watchos);
+- (void)contentItemForIdentifier:(NSString *)identifier completionHandler:(void(^)(MPContentItem *__nullable, NSError * __nullable))completionHandler MP_API(ios(10.0)) MP_UNAVAILABLE(tvos, macos, watchos);
 
 @required
 /// Returns the number of child nodes at the specified index path. In a virtual
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	2020-03-06 13:48:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	2020-06-18 10:47:24.000000000 -0400
@@ -19,7 +19,7 @@
 /// player decides that it wants to play the item, it will ask the application's
 /// content delegate to initiate playback.
 MP_API(ios(7.1))
-MP_PROHIBITED(tvos, macos, watchos)
+MP_UNAVAILABLE(tvos, macos, watchos)
 @protocol MPPlayableContentDelegate <NSObject>
 @optional
 
@@ -28,7 +28,7 @@
 /// appropriate error if there was an error beginning playback for the item.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager initiatePlaybackOfContentItemAtIndexPath:(NSIndexPath *)indexPath completionHandler:(void(^)(NSError * __nullable))completionHandler
     MP_API(ios(7.1))
-    MP_PROHIBITED(tvos, macos, watchos);
+    MP_UNAVAILABLE(tvos, macos, watchos);
 
 
 /// This method is called when a media player interface wants the now playing
@@ -39,7 +39,7 @@
 /// something.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager initializePlaybackQueueWithCompletionHandler:(void(^)(NSError * __nullable))completionHandler
     MP_DEPRECATED("Use Intents framework for initiating playback queues.", ios(9.0, 9.3))
-    MP_PROHIBITED(tvos, macos, watchos);
+    MP_UNAVAILABLE(tvos, macos, watchos);
 
 /// This method is called when a media player interface wants the now playing
 /// app to setup a playback queue for later playback. The application should
@@ -52,12 +52,12 @@
 /// something.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager initializePlaybackQueueWithContentItems:(nullable NSArray *)contentItems completionHandler:(void(^)(NSError * __nullable))completionHandler
     MP_DEPRECATED("Use Intents framework for initiating playback queues.", ios(9.3, 12.0))
-    MP_PROHIBITED(tvos, macos, watchos);
+    MP_UNAVAILABLE(tvos, macos, watchos);
 
 /// This method is called when the content server notifies the manager that the current context has changed.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager didUpdateContext:(MPPlayableContentManagerContext *)context
     MP_API(ios(8.4))
-    MP_PROHIBITED(tvos, macos, watchos);
+    MP_UNAVAILABLE(tvos, macos, watchos);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2020-06-18 10:47:24.000000000 -0400
@@ -18,7 +18,7 @@
 /// to browse the media content offered by the application, as well as a delegate,
 /// which allows the media player to relay non-media remote playback commands to the application.
 MP_API(ios(7.1))
-MP_PROHIBITED(tvos, macos, watchos)
+MP_UNAVAILABLE(tvos, macos, watchos)
 @interface MPPlayableContentManager : NSObject
 
 @property (nonatomic, weak, nullable) id<MPPlayableContentDataSource> dataSource;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2020-06-18 10:47:24.000000000 -0400
@@ -12,7 +12,7 @@
 /// the playable content endpoint. A context is retrievable from an instance
 /// of MPPlayableContentManager.
 MP_API(ios(8.4))
-MP_PROHIBITED(tvos, macos, watchos)
+MP_UNAVAILABLE(tvos, watchos, macos)
 @interface MPPlayableContentManagerContext : NSObject
 
 /// The number of items the content server will display when content limiting is enforced.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2020-02-29 06:06:59.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2020-06-18 10:56:50.000000000 -0400
@@ -39,6 +39,8 @@
 MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPRemoteCommand : NSObject
 
+MP_INIT_UNAVAILABLE
+
 /// Whether a button (for example) should be enabled and tappable for this
 /// particular command.
 @property (nonatomic, assign, getter = isEnabled) BOOL enabled;
@@ -59,9 +61,6 @@
 /// Returns an opaque object to act as the target.
 - (id)addTargetWithHandler:(MPRemoteCommandHandlerStatus(^)(MPRemoteCommandEvent *event))handler;
 
-/// Private constructor.
-- (instancetype)init NS_UNAVAILABLE;
-
 @end
 
 MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h	2020-06-18 10:47:24.000000000 -0400
@@ -58,7 +58,8 @@
 @property (nonatomic, readonly) MPFeedbackCommand *bookmarkCommand;
 
 + (MPRemoteCommandCenter *)sharedCommandCenter;
-- (instancetype)init NS_UNAVAILABLE;
+
+MP_INIT_UNAVAILABLE
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h	2020-06-18 10:47:24.000000000 -0400
@@ -7,8 +7,14 @@
 
 #import <MediaPlayer/MediaPlayerDefines.h>
 #import <Foundation/Foundation.h>
-#import <UIKit/UIKit.h>
 
-MP_EXTERN void MPVolumeSettingsAlertShow(void) MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN void MPVolumeSettingsAlertHide(void) MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3)) MP_PROHIBITED(tvos, watchos);
-MP_EXTERN BOOL MPVolumeSettingsAlertIsVisible(void) MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3)) MP_PROHIBITED(tvos, watchos);
+MP_UNAVAILABLE_BEGIN(tvos, watchos, macos)
+
+MP_EXTERN void MPVolumeSettingsAlertShow(void)
+    MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3));
+MP_EXTERN void MPVolumeSettingsAlertHide(void)
+    MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3));
+MP_EXTERN BOOL MPVolumeSettingsAlertIsVisible(void)
+    MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3));
+
+MP_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h	2020-06-18 10:47:24.000000000 -0400
@@ -6,14 +6,17 @@
 //
 
 #import <MediaPlayer/MediaPlayerDefines.h>
-#if MP_HAS_UIVIEW
+
+#if MP_HAS_UIKIT
+
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+MP_UNAVAILABLE_BEGIN(watchos, macos)
+
 MP_API(ios(2.0))
-MP_PROHIBITED(tvos, macos, watchos)
 @interface MPVolumeView : UIView <NSCoding>
 
 @property (nonatomic) BOOL showsVolumeSlider MP_API(ios(4.2)); // Default is YES.
@@ -48,18 +51,26 @@
 
 // Route button customization
 
-- (void)setRouteButtonImage:(nullable UIImage *)image forState:(UIControlState)state MP_DEPRECATED("Use AVRoutePickerView.routePickerButtonStyle instead.", ios(6.0, 13.0));
-- (nullable UIImage *)routeButtonImageForState:(UIControlState)state MP_DEPRECATED("See AVRoutePickerView for possible replacements.", ios(6.0, 13.0));
+- (void)setRouteButtonImage:(nullable UIImage *)image forState:(UIControlState)state
+    MP_DEPRECATED("Use AVRoutePickerView.routePickerButtonStyle instead.", ios(6.0, 13.0));
+- (nullable UIImage *)routeButtonImageForState:(UIControlState)state
+    MP_DEPRECATED("See AVRoutePickerView for possible replacements.", ios(6.0, 13.0));
 
-- (CGRect)routeButtonRectForBounds:(CGRect)bounds MP_DEPRECATED("See AVRoutePickerView for possible replacements.", ios(6.0, 13.0));
+- (CGRect)routeButtonRectForBounds:(CGRect)bounds
+    MP_DEPRECATED("See AVRoutePickerView for possible replacements.", ios(6.0, 13.0));
 
 @end
 
 // Posted when the wirelessRoutesAvailable property changes.
-MP_EXTERN NSString * const MPVolumeViewWirelessRoutesAvailableDidChangeNotification MP_DEPRECATED("Use AVRouteDetectorMultipleRoutesDetectedDidChangeNotification instead.", ios(7.0, 13.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPVolumeViewWirelessRoutesAvailableDidChangeNotification
+    MP_DEPRECATED("Use AVRouteDetectorMultipleRoutesDetectedDidChangeNotification instead.", ios(7.0, 13.0));
 
 // Posted when the wirelessRouteActive property changes.
-MP_EXTERN NSString * const MPVolumeViewWirelessRouteActiveDidChangeNotification MP_DEPRECATED("Use AVPlayer.externalPlaybackActive KVO instead.", ios(7.0, 13.0)) MP_PROHIBITED(tvos, watchos);
+MP_EXTERN NSString * const MPVolumeViewWirelessRouteActiveDidChangeNotification
+    MP_DEPRECATED("Use AVPlayer.externalPlaybackActive KVO instead.", ios(7.0, 13.0));
+
+MP_UNAVAILABLE_END
 
 NS_ASSUME_NONNULL_END
+
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h	2020-03-06 13:48:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h	2020-06-18 10:47:25.000000000 -0400
@@ -8,7 +8,10 @@
 #import <MediaPlayer/MediaPlayerDefines.h>
 #import <TargetConditionals.h>
 
-#if !TARGET_OS_OSX
+#import <MediaPlayer/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h>
+#import <MediaPlayer/MPContentItem.h>
+#import <MediaPlayer/MPError.h>
+#import <MediaPlayer/MPMediaItem.h>
 #import <MediaPlayer/MPMediaItemCollection.h>
 #import <MediaPlayer/MPMediaLibrary.h>
 #import <MediaPlayer/MPMediaPickerController.h>
@@ -20,17 +23,9 @@
 #import <MediaPlayer/MPMusicPlayerApplicationController.h>
 #import <MediaPlayer/MPMusicPlayerController.h>
 #import <MediaPlayer/MPMusicPlayerQueueDescriptor.h>
-#import <MediaPlayer/MPVolumeSettings.h>
-#import <MediaPlayer/MPVolumeView.h>
-#import <MediaPlayer/NSUserActivity+MediaPlayerAdditions.h>
-#endif
-
-#import <MediaPlayer/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h>
-#import <MediaPlayer/MPContentItem.h>
-#import <MediaPlayer/MPError.h>
-#import <MediaPlayer/MPMediaItem.h>
 #import <MediaPlayer/MPNowPlayingInfoCenter.h>
 #import <MediaPlayer/MPNowPlayingInfoLanguageOption.h>
+#import <MediaPlayer/MPNowPlayingSession.h>
 #import <MediaPlayer/MPPlayableContentDataSource.h>
 #import <MediaPlayer/MPPlayableContentDelegate.h>
 #import <MediaPlayer/MPPlayableContentManager.h>
@@ -39,3 +34,6 @@
 #import <MediaPlayer/MPRemoteCommandCenter.h>
 #import <MediaPlayer/MPRemoteCommandEvent.h>
 #import <MediaPlayer/MPRemoteControlTypes.h>
+#import <MediaPlayer/MPVolumeSettings.h>
+#import <MediaPlayer/MPVolumeView.h>
+#import <MediaPlayer/NSUserActivity+MediaPlayerAdditions.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2020-06-18 10:47:24.000000000 -0400
@@ -13,36 +13,36 @@
 #else
 #define _MP_EXTERN extern
 #endif
+#define _MP_VISIBLE                                 __attribute__((visibility("default")))
+#define _MP_VISIBLE_BEGIN                           _Pragma("(clang attribute _MP_VISIBLE)")
+#define _MP_HIDDEN                                  __attribute__((visibility("hidden")))
 
-#define MP_EXTERN _MP_EXTERN __attribute__((visibility("default")))
+#define MP_EXTERN                                   _MP_EXTERN _MP_VISIBLE
 
-#define MP_API(...) __API_AVAILABLE(__VA_ARGS__)
-#define MP_DEPRECATED(...) __API_DEPRECATED(__VA_ARGS__)
-#define MP_UNAVAILABLE(...) __API_UNAVAILABLE(__VA_ARGS__)
-#define MP_DEPRECATED_WITH_REPLACEMENT(...) __API_DEPRECATED_WITH_REPLACEMENT(__VA_ARGS__)
+#pragma mark - Availability
 
-#pragma mark - Prohibited
+#define MP_API(...)                                 __API_AVAILABLE(__VA_ARGS__) _MP_VISIBLE
+#define MP_API_BEGIN(...)                           __API_AVAILABLE_BEGIN(__VA_ARGS__) _MP_VISIBLE_BEGIN
+#define MP_API_END                                  __API_AVAILABLE_END
 
-#define __MP_PROHIBITED_PLATFORM_macos macos,unavailable
-#define __MP_PROHIBITED_PLATFORM_macosx macosx,unavailable
-#define __MP_PROHIBITED_PLATFORM_ios ios,unavailable
-#define __MP_PROHIBITED_PLATFORM_watchos watchos,unavailable
-#define __MP_PROHIBITED_PLATFORM_tvos tvos,unavailable
+#define MP_UNAVAILABLE(...)                         __API_UNAVAILABLE(__VA_ARGS__)
+#define MP_UNAVAILABLE_BEGIN(...)                   __API_UNAVAILABLE_BEGIN(__VA_ARGS__)
+#define MP_UNAVAILABLE_END                          __API_UNAVAILABLE_END
 
+#define MP_DEPRECATED(...)                          __API_DEPRECATED(__VA_ARGS__) _MP_VISIBLE
+#define MP_DEPRECATED_BEGIN(...)                    __API_DEPRECATED_BEGIN(__VA_ARGS__) _MP_VISIBLE_BEGIN
+#define MP_DEPRECATED_END                           __API_DEPRECATED_END
 
-#if __has_include(<AvailabilityProhibitedInternal.h>)
-#define __MP_P(x)
-#else
-#define __MP_P(x) __attribute__((availability(__MP_PROHIBITED_PLATFORM_##x)))
-#endif
+#define MP_DEPRECATED_WITH_REPLACEMENT(...)         __API_DEPRECATED_WITH_REPLACEMENT(__VA_ARGS__)
+#define MP_DEPRECATED_WITH_REPLACEMENT_BEGIN(...)   __API_DEPRECATED_WITH_REPLACEMENT_BEGIN(__VA_ARGS__)
+#define MP_DEPRECATED_WITH_REPLACEMENT_END          __API_DEPRECATED_WITH_REPLACEMENT_END
+
+#pragma mark - Framework Availability
 
-#define __MP_PROHIBITED1(x) __MP_P(x)
-#define __MP_PROHIBITED2(x,y) __MP_P(x) __MP_P(y)
-#define __MP_PROHIBITED3(x,y,z) __MP_PROHIBITED2(x,y) __MP_P(z)
-#define __MP_PROHIBITED4(x,y,z,t) __MP_PROHIBITED3(x,y) __MP_P(b)
-#define __MP_PROHIBITED_GET_MACRO(_1,_2,_3,_4,NAME,...) NAME
+#define MP_HAS_UIKIT                                __has_include(<UIKit/UIView.h>)
 
-#define MP_PROHIBITED(...) __MP_PROHIBITED_GET_MACRO(__VA_ARGS__,__MP_PROHIBITED4,__MP_PROHIBITED3,__MP_PROHIBITED2,__MP_PROHIBITED1)(__VA_ARGS__)
+#pragma mark - Utility
 
-#define MP_HAS_UIVIEW               __has_include(<UIKit/UIView.h>)
-#define MP_HAS_AVMEDIASELECTION     __has_include(<AVFoundation/AVMediaSelection.h>)
+#define MP_INIT_UNAVAILABLE \
+    + (instancetype)new NS_UNAVAILABLE; \
+    - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/NSUserActivity+MediaPlayerAdditions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/NSUserActivity+MediaPlayerAdditions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/NSUserActivity+MediaPlayerAdditions.h	2020-03-06 13:48:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/NSUserActivity+MediaPlayerAdditions.h	2020-06-18 10:47:24.000000000 -0400
@@ -13,7 +13,7 @@
 @interface NSUserActivity (MediaPlayerAdditions)
 
 /// A unique identifier relative to the app's media content catalog for the displayed media item.
-@property (nonatomic, copy, nullable) NSString *externalMediaContentIdentifier MP_API(ios(10.1), tvos(10.0.1)) MP_UNAVAILABLE(watchos);
+@property (nonatomic, copy, nullable) NSString *externalMediaContentIdentifier MP_API(ios(10.1), tvos(10.0.1)) MP_UNAVAILABLE(watchos, macos);
 
 @end
 

```