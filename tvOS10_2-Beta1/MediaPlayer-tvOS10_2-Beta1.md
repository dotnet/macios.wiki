#MediaPlayer.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2016-11-30 01:29:17.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2017-01-17 02:06:51.000000000 -0500
@@ -21,6 +21,7 @@
     MPErrorNotFound,                                // the id could not be found in the current storefront
     MPErrorNotSupported,                            // the request is not supported (ex: trying to add items to a smart playlist)
     MPErrorCancelled NS_ENUM_AVAILABLE_IOS(10_1),   // the request was cancelled before it could complete
+    MPErrorRequestTimedOut NS_ENUM_AVAILABLE_IOS(10_3),
 } NS_ENUM_AVAILABLE_IOS(9_3);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2016-11-30 01:14:15.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2017-01-14 01:06:16.000000000 -0500
@@ -155,6 +155,10 @@
 MP_EXTERN NSString * const MPMediaItemPropertyDateAdded NS_AVAILABLE(10_12_2, 10_0);
 @property (nonatomic, readonly) NSDate *dateAdded NS_AVAILABLE_IOS(10_0);
 
+// Matches the id used by MPMusicPlayerController to enqueue store tracks  
+MP_EXTERN NSString * const MPMediaItemPropertyPlaybackStoreID NS_AVAILABLE_IOS(10_3);
+@property (nonatomic, readonly) NSString *playbackStoreID NS_AVAILABLE_IOS(10_3);
+
 @end
 
 //-----------------------------------------------------
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	2017-01-17 02:06:51.000000000 -0500
@@ -0,0 +1,40 @@
+//
+//  MPMusicPlayerApplicationController.h
+//  MediaPlayer
+//
+//  Copyright 2016 Apple, Inc. All rights reserved.
+//
+
+#import <MediaPlayer/MediaPlayer.h>
+#import <MediaPlayer/MPMusicPlayerController.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+MP_API_IOS_AVAILABLE_MACOS_TVOS_PROHIBITED(10.3, 10.12.1, 10.3)
+@interface MPMusicPlayerControllerQueue : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@property (nonatomic, copy, readonly) NSArray<MPMediaItem *> *items;
+
+@end
+
+MP_API_IOS_AVAILABLE_MACOS_TVOS_PROHIBITED(10.3, 10.12.1, 10.3)
+@interface MPMusicPlayerControllerMutableQueue : MPMusicPlayerControllerQueue
+
+- (void)insertQueueDescriptor:(MPMusicPlayerQueueDescriptor *)queueDescriptor afterItem:(nullable MPMediaItem *)afterItem;
+- (void)removeItem:(MPMediaItem *)item;
+
+@end
+
+MP_API_IOS_AVAILABLE_MACOS_TVOS_PROHIBITED(10.3, 10.12.1, 10.3)
+@interface MPMusicPlayerApplicationController : MPMusicPlayerController
+
+- (void)performQueueTransaction:(void (^)(MPMusicPlayerControllerMutableQueue *queue))queueTransaction completionHandler:(void (^)(MPMusicPlayerControllerQueue *queue, NSError *_Nullable error))completionHandler;
+
+@end
+
+// Posted when the queue changes
+MP_EXTERN __TVOS_PROHIBITED NSString * const MPMusicPlayerControllerQueueDidChangeNotification;
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2016-11-30 01:29:17.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2017-01-14 01:06:16.000000000 -0500
@@ -13,6 +13,8 @@
 #import <MediaPlayer/MPMediaPlayback.h>
 #import <MediaPlayer/MPMusicPlayerQueueDescriptor.h>
 
+@class MPMusicPlayerApplicationController;
+
 NS_ASSUME_NONNULL_BEGIN
 
 typedef NS_ENUM(NSInteger, MPMusicPlaybackState) {
@@ -42,9 +44,13 @@
 MP_API_IOS_AVAILABLE_MACOS_TVOS_PROHIBITED(3.0, 10.12.2, 3.0)
 @interface MPMusicPlayerController : NSObject <MPMediaPlayback>
 
+
 /// Playing media items with the applicationMusicPlayer will restore the user's Music state after the application quits.
 + (MPMusicPlayerController *)applicationMusicPlayer;
 
+/// Similar to applicationMusicPlayer, but allows direct manipulation of the queue. 
++ (MPMusicPlayerApplicationController *)applicationQueuePlayer NS_AVAILABLE_IOS(10_3);
+
 /// Playing media items with the systemMusicPlayer will replace the user's current Music state.
 + (MPMusicPlayerController *)systemMusicPlayer;
 
@@ -83,13 +89,20 @@
 - (void)setQueueWithStoreIDs:(NSArray<NSString *> *)storeIDs NS_AVAILABLE_IOS(9_3);
 - (void)setQueueWithDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor NS_AVAILABLE_IOS(10_1);
 
+// Inserts the contents of the queue descriptor after the now playing item
+- (void)prependQueueDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor NS_AVAILABLE_IOS(10_3);
+
+// Adds the contents of the queue descriptor to the end of the queue
+- (void)appendQueueDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor NS_AVAILABLE_IOS(10_3);
+
 // The completion handler will be called when the first item from the queue is buffered and ready to play.
 // If a first item has been specified using MPMusicPlayerQueueDescriptor, the error will be non-nil if the specified item cannot be prepared for playback.
 // If a first item is not specified, the error will be non-nil if an item cannot be prepared for playback.
 // Errors will be in MPErrorDomain.
 - (void)prepareToPlayWithCompletionHandler:(void (^)(NSError *_Nullable error))completionHandler NS_AVAILABLE_IOS(10_1);
 
-// Skips to the next item in the queue. If already at the last item, this will end playback.
+// Skips to the next item in the queue.
+// If already at the last item, this resets the queue to the first item in a paused playback state.
 - (void)skipToNextItem;
 
 // Restarts playback at the beginning of the currently playing media item.
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2016-11-30 01:29:17.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2017-01-17 02:26:12.000000000 -0500
@@ -144,4 +144,9 @@
 // This can be used to determine what kind of user interface the system displays.
 MP_EXTERN NSString *const MPNowPlayingInfoPropertyMediaType NS_AVAILABLE(10_12_2, 10_0); // NSNumber (MPNowPlayingInfoMediaType)
 
+// A URL pointing to the now playing item's underlying audio/video asset. This
+// property is used by system UI when video thumbnails or audio waveform
+// visualizations are applicable.
+MP_EXTERN NSString *const MPNowPlayingInfoPropertyAssetURL NS_AVAILABLE(10_12_3, 10_3); // NSURL
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h	2016-11-30 01:29:16.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h	2017-01-17 02:06:51.000000000 -0500
@@ -17,6 +17,7 @@
 #import <MediaPlayer/MPMediaQuerySection.h>
 #import <MediaPlayer/MPMoviePlayerController.h>
 #import <MediaPlayer/MPMoviePlayerViewController.h>
+#import <MediaPlayer/MPMusicPlayerApplicationController.h>
 #import <MediaPlayer/MPMusicPlayerController.h>
 #import <MediaPlayer/MPMusicPlayerQueueDescriptor.h>
 #import <MediaPlayer/MPPlayableContentDataSource.h>

```