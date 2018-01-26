#MediaPlayer.framework
## Alex PR3330

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2017-09-01 18:37:13.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2018-01-13 04:29:53.000000000 -0500
@@ -60,7 +60,8 @@
 /// Playing media items with the systemMusicPlayer will replace the user's current Music state.
 @property (class, readonly) MPMusicPlayerController<MPSystemMusicPlayerController> *systemMusicPlayer;
 
-@property (class, readonly) MPMusicPlayerController *iPodMusicPlayer MP_DEPRECATED_WITH_REPLACEMENT("systemMusicPlayer", ios(3.0, 8.0));
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
 
 // Returns the current playback state of the music player
 @property (nonatomic, readonly) MPMusicPlaybackState playbackState;
@@ -116,15 +117,17 @@
 - (void)beginGeneratingPlaybackNotifications;
 - (void)endGeneratingPlaybackNotifications;
 
+@property (class, readonly) MPMusicPlayerController *iPodMusicPlayer MP_DEPRECATED_WITH_REPLACEMENT("systemMusicPlayer", ios(3.0, 8.0));
+
 @end
 
 // Posted when the playback state changes, either programatically or by the user.
-MP_EXTERN NSString * const MPMusicPlayerControllerPlaybackStateDidChangeNotification MP_PROHIBITED(tvos);
+MP_EXTERN NSNotificationName const MPMusicPlayerControllerPlaybackStateDidChangeNotification MP_PROHIBITED(tvos);
 
 // Posted when the currently playing media item changes.
-MP_EXTERN NSString * const MPMusicPlayerControllerNowPlayingItemDidChangeNotification MP_PROHIBITED(tvos);
+MP_EXTERN NSNotificationName const MPMusicPlayerControllerNowPlayingItemDidChangeNotification MP_PROHIBITED(tvos);
 
 // Posted when the current volume changes.
-MP_EXTERN NSString * const MPMusicPlayerControllerVolumeDidChangeNotification MP_PROHIBITED(tvos);
+MP_EXTERN NSNotificationName const MPMusicPlayerControllerVolumeDidChangeNotification MP_PROHIBITED(tvos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	2017-08-17 22:58:58.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	2018-01-13 03:34:09.000000000 -0500
@@ -14,8 +14,9 @@
 
 MP_API(ios(10.1))
 MP_PROHIBITED(tvos)
-@interface MPMusicPlayerQueueDescriptor : NSObject<NSSecureCoding>
-
+@interface MPMusicPlayerQueueDescriptor : NSObject
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
 @end
 
 MP_API(ios(10.1))
@@ -25,9 +26,9 @@
 - (instancetype)initWithQuery:(MPMediaQuery *)query;
 - (instancetype)initWithItemCollection:(MPMediaItemCollection *)itemCollection;
 
-@property (nonatomic, copy, readonly) MPMediaQuery *query;
-@property (nonatomic, strong, readonly) MPMediaItemCollection *itemCollection;
-@property (nonatomic, strong, nullable) MPMediaItem *startItem;
+@property (nonatomic, readonly, copy) MPMediaQuery *query;
+@property (nonatomic, readonly, strong) MPMediaItemCollection *itemCollection;
+@property (nonatomic, nullable, strong) MPMediaItem *startItem;
 
 - (void)setStartTime:(NSTimeInterval)startTime forItem:(MPMediaItem *)mediaItem;
 - (void)setEndTime:(NSTimeInterval)endTime forItem:(MPMediaItem *)mediaItem;
@@ -40,8 +41,8 @@
 
 - (instancetype)initWithStoreIDs:(NSArray<NSString *> *)storeIDs;
 
-@property (nonatomic, copy, nullable) NSArray<NSString *> *storeIDs;
-@property (nonatomic, copy, nullable) NSString *startItemID;
+@property (nonatomic, nullable, copy) NSArray<NSString *> *storeIDs;
+@property (nonatomic, nullable, copy) NSString *startItemID;
 
 - (void)setStartTime:(NSTimeInterval)startTime forItemWithStoreID:(NSString *)storeID;
 - (void)setEndTime:(NSTimeInterval)endTime forItemWithStoreID:(NSString *)storeID;
@@ -50,12 +51,11 @@
 
 MP_API(ios(11.0))
 MP_PROHIBITED(tvos)
-@interface MPMusicPlayerPlayParameters : NSObject<NSSecureCoding>
+@interface MPMusicPlayerPlayParameters : NSObject
 
-- (instancetype)init NS_UNAVAILABLE;
 - (nullable instancetype)initWithDictionary:(NSDictionary<NSString *, id> *)dictionary;
 
-@property (nonatomic, copy, readonly) NSDictionary<NSString *, id> *dictionary;
+@property (nonatomic, readonly, copy) NSDictionary<NSString *, id> *dictionary;
 
 @end
 
@@ -63,11 +63,10 @@
 MP_PROHIBITED(tvos)
 @interface MPMusicPlayerPlayParametersQueueDescriptor : MPMusicPlayerQueueDescriptor
 
-- (instancetype)init NS_UNAVAILABLE;
 - (instancetype)initWithPlayParametersQueue:(NSArray<MPMusicPlayerPlayParameters *> *)playParametersQueue;
 
 @property (nonatomic, copy) NSArray<MPMusicPlayerPlayParameters *> *playParametersQueue;
-@property (nonatomic, strong, nullable) MPMusicPlayerPlayParameters *startItemPlayParameters;
+@property (nonatomic, nullable, strong) MPMusicPlayerPlayParameters *startItemPlayParameters;
 
 - (void)setStartTime:(NSTimeInterval)startTime forItemWithPlayParameters:(MPMusicPlayerPlayParameters *)playParameters;
 - (void)setEndTime:(NSTimeInterval)endTime forItemWithPlayParameters:(MPMusicPlayerPlayParameters *)playParameters;
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h	2017-08-17 22:58:59.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeSettings.h	2018-01-13 03:34:09.000000000 -0500
@@ -9,6 +9,6 @@
 #import <UIKit/UIKit.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
 
-MP_EXTERN void MPVolumeSettingsAlertShow(void) MP_PROHIBITED(tvos);
-MP_EXTERN void MPVolumeSettingsAlertHide(void) MP_PROHIBITED(tvos);
-MP_EXTERN BOOL MPVolumeSettingsAlertIsVisible(void) MP_PROHIBITED(tvos);
+MP_EXTERN void MPVolumeSettingsAlertShow(void) MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3)) MP_PROHIBITED(tvos);
+MP_EXTERN void MPVolumeSettingsAlertHide(void) MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3)) MP_PROHIBITED(tvos);
+MP_EXTERN BOOL MPVolumeSettingsAlertIsVisible(void) MP_DEPRECATED("Use MPVolumeView to present volume controls.", ios(2.0, 11.3)) MP_PROHIBITED(tvos);

```