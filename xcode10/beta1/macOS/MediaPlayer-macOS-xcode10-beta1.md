#MediaPlayer.framework
https://github.com/xamarin/xamarin-macios/pull/4387

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h	2018-02-26 22:15:16.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h	2018-05-15 13:56:04.000000000 -0700
@@ -5,6 +5,9 @@
 //  Copyright © 2015 Apple Inc. All rights reserved.
 //
 
+#import <MediaPlayer/MediaPlayerDefines.h>
+
+#if MP_HAS_AVMEDIASELECTION
 #import <AVFoundation/AVMediaSelectionGroup.h>
 #import <AVFoundation/AVMediaSelection.h>
 #import <AVFoundation/AVMediaFormat.h>
@@ -34,3 +37,4 @@
 @end
 
 NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h	2018-02-26 22:15:16.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h	2018-05-15 13:56:04.000000000 -0700
@@ -17,6 +17,7 @@
 /// developer might want to represent include song files, streaming audio URLs,
 /// or radio stations.
 MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_PROHIBITED(watchos)
 @interface MPContentItem : NSObject
 
 /// Designated initializer. A unique identifier is required to identify the item
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2018-02-26 22:15:16.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2018-05-15 13:56:04.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-MP_EXTERN NSString * const MPErrorDomain MP_API(ios(9.3), macos(10.12.2));
+MP_EXTERN NSString * const MPErrorDomain MP_API(ios(9.3), macos(10.12.2)) MP_PROHIBITED(watchos);
 
 // error codes for the MPErrorDomain
 typedef NS_ENUM(NSInteger, MPErrorCode) {
@@ -22,6 +22,6 @@
     MPErrorNotSupported,                            // the request is not supported (ex: trying to add items to a smart playlist)
     MPErrorCancelled MP_API(ios(10.1)),             // the request was cancelled before it could complete
     MPErrorRequestTimedOut MP_API(ios(10.3)),
-} MP_API(ios(9.3));
+} MP_API(ios(9.3)) MP_PROHIBITED(watchos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2018-05-06 18:46:01.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2018-05-30 21:11:28.000000000 -0700
@@ -32,13 +32,13 @@
     MPMediaTypeAnyVideo     MP_API(ios(5.0), macos(10.12.2))    = 0xff00,
     
     MPMediaTypeAny                                     = ~0UL
-} MP_API(ios(3.0), tvos(9.0), macos(10.12.2));
+} MP_API(ios(3.0), tvos(9.0), macos(10.12.2)) MP_PROHIBITED(watchos);
 
 // An MPMediaItem represents a single piece of media in an MPMediaLibrary.
 // Media items have a unique identifier which persists across application launches.
 
 MP_API(ios(3.0))
-MP_PROHIBITED(tvos, macos)
+MP_PROHIBITED(tvos, macos, watchos)
 @interface MPMediaItem : MPMediaEntity
 
 #pragma mark - Properties
@@ -165,6 +165,7 @@
 //-----------------------------------------------------
 
 MP_API(ios(3.0), tvos(9.0), macos(10.12.2))
+MP_PROHIBITED(watchos)
 @interface MPMediaItemArtwork : NSObject
 
 #if TARGET_OS_IPHONE
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2018-02-26 22:15:16.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2018-05-31 01:39:50.000000000 -0700
@@ -39,7 +39,7 @@
     MPNowPlayingInfoMediaTypeNone = 0,
     MPNowPlayingInfoMediaTypeAudio,
     MPNowPlayingInfoMediaTypeVideo,
-} MP_API(ios(10.0), macos(10.12.2));
+} MP_API(ios(10.0), macos(10.12.2), watchos(5.0));
 
 typedef NS_ENUM(NSUInteger, MPNowPlayingPlaybackState) {
     MPNowPlayingPlaybackStateUnknown = 0,
@@ -47,9 +47,9 @@
     MPNowPlayingPlaybackStatePaused,
     MPNowPlayingPlaybackStateStopped,
     MPNowPlayingPlaybackStateInterrupted
-} MP_API(ios(11.0), tvos(11.0), macos(10.12.2));
+} MP_API(ios(11.0), tvos(11.0), macos(10.12.2), watchos(5.0));
 
-MP_API(ios(5.0), tvos(5.0), macos(10.12.2))
+MP_API(ios(5.0), tvos(5.0), macos(10.12.2), watchos(5.0))
 @interface MPNowPlayingInfoCenter : NSObject
 
 /// Returns the default now playing info center.
@@ -78,12 +78,12 @@
 // Note the elapsed time will be automatically extrapolated from the previously 
 // provided elapsed time and playback rate, so updating this property frequently
 // is not required (or recommended.)
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyElapsedPlaybackTime MP_API(ios(5.0), macos(10.12.2)); // NSNumber (double)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyElapsedPlaybackTime MP_API(ios(5.0), macos(10.12.2), watchos(5.0)); // NSNumber (double)
 
 // The playback rate of the now playing item, with 1.0 representing normal 
 // playback. For example, 2.0 would represent playback at twice the normal rate.
 // If not specified, assumed to be 1.0.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyPlaybackRate MP_API(ios(5.0), macos(10.12.2)); // NSNumber (double)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyPlaybackRate MP_API(ios(5.0), macos(10.12.2), watchos(5.0)); // NSNumber (double)
 
 // The "default" playback rate of the now playing item. You should set this
 // property if your app is playing a media item at a rate other than 1.0 in a
@@ -92,53 +92,53 @@
 // playback rate should also be 2.0. Conversely, if you are playing back content
 // at a normal rate (1.0) but the user is fast-forwarding your content at a rate
 // greater than 1.0, then the default playback rate should be set to 1.0.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyDefaultPlaybackRate MP_API(ios(8.0), macos(10.12.2)); // NSNumber (double)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyDefaultPlaybackRate MP_API(ios(8.0), macos(10.12.2), watchos(5.0)); // NSNumber (double)
 
 // The index of the now playing item in the application's playback queue.
 // Note that the queue uses zero-based indexing, so the index of the first item 
 // would be 0 if the item should be displayed as "item 1 of 10".
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyPlaybackQueueIndex MP_API(ios(5.0), macos(10.12.2)); // NSNumber (NSUInteger)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyPlaybackQueueIndex MP_API(ios(5.0), macos(10.12.2), watchos(5.0)); // NSNumber (NSUInteger)
 
 // The total number of items in the application's playback queue.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyPlaybackQueueCount MP_API(ios(5.0), macos(10.12.2)); // NSNumber (NSUInteger)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyPlaybackQueueCount MP_API(ios(5.0), macos(10.12.2), watchos(5.0)); // NSNumber (NSUInteger)
 
 // The chapter currently being played. Note that this is zero-based.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyChapterNumber MP_API(ios(5.0), macos(10.12.2)); // NSNumber (NSUInteger)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyChapterNumber MP_API(ios(5.0), macos(10.12.2), watchos(5.0)); // NSNumber (NSUInteger)
 
 // The total number of chapters in the now playing item.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyChapterCount MP_API(ios(5.0), macos(10.12.2)); // NSNumber (NSUInteger)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyChapterCount MP_API(ios(5.0), macos(10.12.2), watchos(5.0)); // NSNumber (NSUInteger)
 
 // A boolean denoting whether the now playing item is a live stream.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyIsLiveStream MP_API(ios(10.0), macos(10.12.2)); // NSNumber (BOOL)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyIsLiveStream MP_API(ios(10.0), macos(10.12.2), watchos(5.0)); // NSNumber (BOOL)
 
 // A list of available language option groups in the now playing item
 // Only one language option in a given group can be played at once.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyAvailableLanguageOptions MP_API(ios(9.0), macos(10.12.2)); // NSArrayRef of MPNowPlayingInfoLanguageOptionGroup
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyAvailableLanguageOptions MP_API(ios(9.0), macos(10.12.2), watchos(5.0)); // NSArrayRef of MPNowPlayingInfoLanguageOptionGroup
 
 // A list of currently active language options in the now playing item.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyCurrentLanguageOptions MP_API(ios(9.0), macos(10.12.2)); // NSArray of MPNowPlayingInfoLanguageOption
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyCurrentLanguageOptions MP_API(ios(9.0), macos(10.12.2), watchos(5.0)); // NSArray of MPNowPlayingInfoLanguageOption
 
 // An identifier that represents the collection to which the now playing item belongs.
 // This can refer to an artist, album, playlist, etc.
 // This can be used to ask the now playing app to resume playback of the collection.
-MP_EXTERN NSString * const MPNowPlayingInfoCollectionIdentifier MP_API(ios(9.3), macos(10.12.2)); // NSString
+MP_EXTERN NSString * const MPNowPlayingInfoCollectionIdentifier MP_API(ios(9.3), macos(10.12.2), watchos(5.0)); // NSString
 
 // An opaque identifier that uniquely represents the now playing item,
 // even across app relaunches. This can be in any format and is only used to
 // reference this item back to the now playing app.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyExternalContentIdentifier MP_API(ios(10.0), macos(10.12.2)); // NSString
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyExternalContentIdentifier MP_API(ios(10.0), macos(10.12.2), watchos(5.0)); // NSString
 
 // An optional opaque identifier that uniquely represents the profile that the
 // now playing item is being played from, even across app relauches.
 // This can be in any format and is only used to reference this profile back to
 // the now playing app.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyExternalUserProfileIdentifier MP_API(ios(10.0), macos(10.12.2)); // NSString
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyExternalUserProfileIdentifier MP_API(ios(10.0), macos(10.12.2), watchos(5.0)); // NSString
 
 // A unique string that identifies a service provider. If the now playing item
 // belongs to a channel or subscription service, this key can be used to
 // coordinate various types of now playing content from a particular service
 // provider.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyServiceIdentifier MP_API(ios(11.0), macos(10.13)); // NSString
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyServiceIdentifier MP_API(ios(11.0), macos(10.13), watchos(5.0)); // NSString
 
 // Represents the current playback progress of the now playing item.
 // 0.0 = not watched/listened/viewed, 1.0 = fully watched/listened/viewed
@@ -146,22 +146,22 @@
 // as it is used as a high level indicator as to how far along the user is.
 // For example, a movie may wish to set the now playing item as fully watched
 // when the credits begin to roll.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyPlaybackProgress MP_API(ios(10.0), macos(10.12.2)); // NSNumber (float)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyPlaybackProgress MP_API(ios(10.0), macos(10.12.2), watchos(5.0)); // NSNumber (float)
 
 // Indicates the media type of the now playing item
 // This can be used to determine what kind of user interface the system displays.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyMediaType MP_API(ios(10.0), macos(10.12.2)); // NSNumber (MPNowPlayingInfoMediaType)
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyMediaType MP_API(ios(10.0), macos(10.12.2), watchos(5.0)); // NSNumber (MPNowPlayingInfoMediaType)
 
 // A URL pointing to the now playing item's underlying audio/video asset. This
 // property is used by system UI when video thumbnails or audio waveform
 // visualizations are applicable.
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyAssetURL MP_API(ios(10.3), macos(10.12.3)); // NSURL
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyAssetURL MP_API(ios(10.3), macos(10.12.3), watchos(5.0)); // NSURL
 
 // Represents the real-time date associated with the current elapsed playback time.
 // The value of an AVPlayerItem’s currentDate property can be used to populate this property (see AVFoundation framework.)
 // Note the current playback date will be automatically extrapolated from the previously
 // provided current playback date, so updating this property frequently is not required (nor recommended.)
 // For example, a sports broadcast can map an elapsed playback time (i.e 12 minutes and 30 seconds) to a real-time date (i.e "10:30:00 9/14/2017")
-MP_EXTERN NSString * const MPNowPlayingInfoPropertyCurrentPlaybackDate MP_API(ios(11.1), macos(10.13.1)); // NSDate
+MP_EXTERN NSString * const MPNowPlayingInfoPropertyCurrentPlaybackDate MP_API(ios(11.1), macos(10.13.1), watchos(5.0)); // NSDate
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoLanguageOption.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoLanguageOption.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoLanguageOption.h	2018-05-11 18:52:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoLanguageOption.h	2018-05-31 01:41:12.000000000 -0700
@@ -22,26 +22,26 @@
 // Common values used to to populate MPNowPlayingInfoLanguageOption's
 // characteristics property.
 // See the AVMediaSelectionOption documentation about Media Characteristics for more details.
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicIsMainProgramContent MP_API(ios(9.0), macos(10.12.2));
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicIsAuxiliaryContent MP_API(ios(9.0), macos(10.12.2));
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicContainsOnlyForcedSubtitles MP_API(ios(9.0), macos(10.12.2));
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicTranscribesSpokenDialog MP_API(ios(9.0), macos(10.12.2));
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicDescribesMusicAndSound MP_API(ios(9.0), macos(10.12.2));
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicEasyToRead MP_API(ios(9.0), macos(10.12.2));
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicDescribesVideo MP_API(ios(9.0), macos(10.12.2));
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicLanguageTranslation MP_API(ios(9.0), macos(10.12.2));
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicDubbedTranslation MP_API(ios(9.0), macos(10.12.2));
-MP_EXTERN NSString * const MPLanguageOptionCharacteristicVoiceOverTranslation MP_API(ios(9.0), macos(10.12.2));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicIsMainProgramContent MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicIsAuxiliaryContent MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicContainsOnlyForcedSubtitles MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicTranscribesSpokenDialog MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicDescribesMusicAndSound MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicEasyToRead MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicDescribesVideo MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicLanguageTranslation MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicDubbedTranslation MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
+MP_EXTERN NSString * const MPLanguageOptionCharacteristicVoiceOverTranslation MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
 
 typedef NS_ENUM(NSUInteger, MPNowPlayingInfoLanguageOptionType) {
     MPNowPlayingInfoLanguageOptionTypeAudible,
     MPNowPlayingInfoLanguageOptionTypeLegible,
-} MP_API(ios(9.0), macos(10.12.2));
+} MP_API(ios(9.0), macos(10.12.2), watchos(5.0));
 
 // -----------------------------------------------------------------------------
 
 /// Represents a single language option option.
-MP_API(ios(9.0), tvos(9.0), macos(10.12.2))
+MP_API(ios(9.0), tvos(9.0), macos(10.12.2), watchos(5.0))
 @interface MPNowPlayingInfoLanguageOption : NSObject
 
 - (instancetype)initWithType:(MPNowPlayingInfoLanguageOptionType)languageOptionType
@@ -86,7 +86,7 @@
 
 // Represents a mutually exclusive group of language options.
 // Only one language option within a given group may be active at a time.
-MP_API(ios(9.0), tvos(9.0), macos(10.12.2))
+MP_API(ios(9.0), tvos(9.0), macos(10.12.2), watchos(5.0))
 @interface MPNowPlayingInfoLanguageOptionGroup : NSObject
 
 - (instancetype)initWithLanguageOptions:(NSArray<MPNowPlayingInfoLanguageOption *> *)languageOptions
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2018-02-26 22:15:16.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2018-05-15 13:56:04.000000000 -0700
@@ -12,7 +12,7 @@
 /// the playable content endpoint. A context is retrievable from an instance
 /// of MPPlayableContentManager.
 MP_API(ios(8.4))
-MP_PROHIBITED(tvos, macos)
+MP_PROHIBITED(tvos, macos, watchos)
 @interface MPPlayableContentManagerContext : NSObject
 
 /// The number of items the content server will display when content limiting is enforced.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2018-05-11 18:52:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2018-05-15 13:56:04.000000000 -0700
@@ -34,9 +34,9 @@
     
     /// The command could not be executed for another reason.
     MPRemoteCommandHandlerStatusCommandFailed = 200
-} MP_API(ios(7.1), macos(10.12.2));
+} MP_API(ios(7.1), macos(10.12.2), watchos(5.0));
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPRemoteCommand : NSObject
 
 /// Whether a button (for example) should be enabled and tappable for this
@@ -64,7 +64,7 @@
 
 @end
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPSkipIntervalCommand : MPRemoteCommand
 
 /// An array of NSNumbers (NSTimeIntervals) that contain preferred skip intervals.
@@ -72,7 +72,7 @@
 
 @end
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPFeedbackCommand : MPRemoteCommand
 
 /// Whether the feedback command is in an "active" state. An example of when a
@@ -90,7 +90,7 @@
 
 @end
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPRatingCommand : MPRemoteCommand
 
 /// Minimum rating for the command.
@@ -101,7 +101,7 @@
 
 @end
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPChangePlaybackRateCommand : MPRemoteCommand
 
 /// An array of NSNumbers (floats) that contain supported playback rates that
@@ -112,7 +112,7 @@
 
 /// Command for changing the current playback position in a now playing item.
 /// Sends out MPChangePlaybackPositionCommandEvents.
-MP_API(ios(9.0), tvos(9.0), macos(10.12.2))
+MP_API(ios(9.0), tvos(9.0), macos(10.12.2), watchos(5.0))
 @interface MPChangePlaybackPositionCommand : MPRemoteCommand
 
 @end
@@ -121,7 +121,7 @@
 /// update the system's current representation of your app's shuffle mode, set
 /// the currentShuffleType property on this command to the proper shuffle type
 /// value.
-MP_API(ios(8.0), tvos(8.0), macos(10.12.2))
+MP_API(ios(8.0), tvos(8.0), macos(10.12.2), watchos(5.0))
 @interface MPChangeShuffleModeCommand : MPRemoteCommand
 
 /// The app's current shuffle type.
@@ -133,7 +133,7 @@
 /// update the system's current representation of your app's repeat mode, set
 /// the currentRepeatType property on this command to the proper repeat type
 /// value.
-MP_API(ios(8.0), tvos(8.0), macos(10.12.2))
+MP_API(ios(8.0), tvos(8.0), macos(10.12.2), watchos(5.0))
 @interface MPChangeRepeatModeCommand : MPRemoteCommand
 
 /// The app's current repeat mode.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h	2018-02-26 22:15:16.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h	2018-05-15 13:56:04.000000000 -0700
@@ -19,7 +19,7 @@
 @class MPRemoteCommand;
 @class MPSkipIntervalCommand;
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPRemoteCommandCenter : NSObject
 
 // Playback Commands
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h	2018-05-06 18:46:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h	2018-05-30 21:11:02.000000000 -0700
@@ -14,7 +14,7 @@
 
 @class MPRemoteCommand;
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPRemoteCommandEvent : NSObject
 
 /// The command that sent the event.
@@ -25,7 +25,7 @@
 
 @end
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPSkipIntervalCommandEvent : MPRemoteCommandEvent
 
 /// The chosen interval for this skip command event.
@@ -36,9 +36,9 @@
 typedef NS_ENUM(NSUInteger, MPSeekCommandEventType) {
     MPSeekCommandEventTypeBeginSeeking,
     MPSeekCommandEventTypeEndSeeking
-} MP_API(ios(7.1), macos(10.12.2));
+} MP_API(ios(7.1), macos(10.12.2), watchos(5.0));
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPSeekCommandEvent : MPRemoteCommandEvent
 
 /// The type of seek command event, which specifies whether an external player
@@ -47,7 +47,7 @@
 
 @end
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPRatingCommandEvent : MPRemoteCommandEvent
 
 /// The chosen rating for this command event. This value will be within the
@@ -56,7 +56,7 @@
 
 @end
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPChangePlaybackRateCommandEvent : MPRemoteCommandEvent
 
 /// The chosen playback rate for this command event. This value will be equal
@@ -66,7 +66,7 @@
 
 @end
 
-MP_API(ios(7.1), tvos(7.1), macos(10.12.2))
+MP_API(ios(7.1), tvos(7.1), macos(10.12.2), watchos(5.0))
 @interface MPFeedbackCommandEvent : MPRemoteCommandEvent
 
 /// Whether the command event is a negative operation. For example, the command
@@ -82,7 +82,7 @@
 
 @end
 
-MP_API(ios(9.0), tvos(9.0), macos(10.12.2))
+MP_API(ios(9.0), tvos(9.0), macos(10.12.2), watchos(5.0))
 @interface MPChangeLanguageOptionCommandEvent : MPRemoteCommandEvent
 
 /// The requested language option to change.
@@ -96,7 +96,7 @@
 
 @end
 
-MP_API(ios(8.0), tvos(8.0), macos(10.12.2))
+MP_API(ios(8.0), tvos(8.0), macos(10.12.2), watchos(5.0))
 @interface MPChangePlaybackPositionCommandEvent : MPRemoteCommandEvent
 
 /// The desired playback position to use when setting the current time of the player.
@@ -104,7 +104,7 @@
 
 @end
 
-MP_API(ios(8.0), tvos(8.0), macos(10.12.2))
+MP_API(ios(8.0), tvos(8.0), macos(10.12.2), watchos(5.0))
 @interface MPChangeShuffleModeCommandEvent : MPRemoteCommandEvent
 
 /// The desired shuffle type to use when fulfilling the request.
@@ -115,7 +115,7 @@
 
 @end
 
-MP_API(ios(8.0), tvos(8.0), macos(10.12.2))
+MP_API(ios(8.0), tvos(8.0), macos(10.12.2), watchos(5.0))
 @interface MPChangeRepeatModeCommandEvent : MPRemoteCommandEvent
 
 /// The desired repeat type to use when fulfilling the request.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteControlTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteControlTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteControlTypes.h	2018-02-26 22:15:16.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteControlTypes.h	2018-05-15 13:56:04.000000000 -0700
@@ -12,16 +12,16 @@
     MPShuffleTypeOff,           /// Nothing is shuffled during playback.
     MPShuffleTypeItems,         /// Individual items are shuffled during playback.
     MPShuffleTypeCollections,   /// Collections (e.g. albums) are shuffled during playback.
-} MP_API(ios(3.0), macos(10.12.2));
+} MP_API(ios(3.0), macos(10.12.2), watchos(5.0));
 
 typedef NS_ENUM(NSInteger, MPRepeatType) {
     MPRepeatTypeOff,    /// Nothing is repeated during playback.
     MPRepeatTypeOne,    /// Repeat a single item indefinitely.
     MPRepeatTypeAll,    /// Repeat the current container or playlist indefinitely.
-} MP_API(ios(3.0), macos(10.12.2));
+} MP_API(ios(3.0), macos(10.12.2), watchos(5.0));
 
 typedef NS_ENUM(NSInteger, MPChangeLanguageOptionSetting) {
     MPChangeLanguageOptionSettingNone, /// No Language Option Change
     MPChangeLanguageOptionSettingNowPlayingItemOnly, /// The Language Option change applies only the the now playing item
     MPChangeLanguageOptionSettingPermanent /// The Language Option change should apply to all future playback
-} MP_API(ios(9.3), macos(10.12.2));
+} MP_API(ios(9.3), macos(10.12.2), watchos(5.0));
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2018-02-26 22:15:16.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2018-05-15 13:56:04.000000000 -0700
@@ -26,7 +26,7 @@
 #define __MP_PROHIBITED_PLATFORM_ios ios,unavailable
 #define __MP_PROHIBITED_PLATFORM_watchos watchos,unavailable
 #define __MP_PROHIBITED_PLATFORM_tvos tvos,unavailable
-#define __MP_PROHIBITED_PLATFORM_bridgeos bridgeos,unavailable
+
 
 #if __has_include(<AvailabilityProhibitedInternal.h>)
 #define __MP_P(x)
@@ -41,3 +41,6 @@
 #define __MP_PROHIBITED_GET_MACRO(_1,_2,_3,_4,NAME,...) NAME
 
 #define MP_PROHIBITED(...) __MP_PROHIBITED_GET_MACRO(__VA_ARGS__,__MP_PROHIBITED4,__MP_PROHIBITED3,__MP_PROHIBITED2,__MP_PROHIBITED1)(__VA_ARGS__)
+
+#define MP_HAS_UIVIEW               __has_include(<UIKit/UIView.h>)
+#define MP_HAS_AVMEDIASELECTION     __has_include(<AVFoundation/AVMediaSelection.h>)

```