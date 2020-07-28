# MediaPlayer.framework
https://github.com/xamarin/xamarin-macios/pull/9214

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h	2020-07-01 15:09:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h	2020-07-16 19:35:01.000000000 -0400
@@ -17,8 +17,8 @@
 // An MPMediaEntity represents an abstract member of an MPMediaLibrary.
 // Concrete subclasses are MPMediaItem and MPMediaItemCollection.
 
-MP_API(ios(4.2))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(4.2), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMediaEntity : NSObject <NSSecureCoding>
 
 // Returns YES for properties which can be used to construct MPMediaPropertyPredicates.
@@ -32,8 +32,8 @@
 
 // Read-only support for Objective-C subscripting syntax with MPMediaEntity property constants.
 - (nullable id)objectForKeyedSubscript:(id)key
-    MP_API(ios(8.0))
-    API_UNAVAILABLE(tvos, watchos, macos);
+    MP_API(ios(8.0), tvos(14.0))
+    API_UNAVAILABLE(watchos, macos);
 
 // Returns the value for the given entity property.
 // MPMediaItem and MPMediaPlaylist have their own properties
@@ -45,8 +45,8 @@
     MP_API(ios(4.2), tvos(9.0), macos(10.12.2))
     API_UNAVAILABLE(watchos);
 @property (nonatomic, readonly) MPMediaEntityPersistentID persistentID
-    MP_API(ios(7.0))
-    API_UNAVAILABLE(tvos, watchos, macos);
+    MP_API(ios(7.0), tvos(14.0))
+    API_UNAVAILABLE(watchos, macos);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2020-07-06 00:32:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2020-07-17 21:40:59.000000000 -0400
@@ -37,8 +37,8 @@
 // An MPMediaItem represents a single piece of media in an MPMediaLibrary.
 // Media items have a unique identifier which persists across application launches.
 
-MP_API(ios(3.0))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(3.0), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMediaItem : MPMediaEntity
 
 #pragma mark - Properties
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h	2020-07-01 15:09:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlayback.h	2020-07-16 19:35:01.000000000 -0400
@@ -8,8 +8,8 @@
 #import <MediaPlayer/MediaPlayerDefines.h>
 #import <Foundation/Foundation.h>
 
-MP_API(ios(3.0))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(3.0), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @protocol MPMediaPlayback
 
 // Prepares the current queue for playback, interrupting any active (non-mixible) audio sessions.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	2020-07-01 15:09:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	2020-07-16 19:35:00.000000000 -0400
@@ -12,8 +12,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-MP_API(ios(10.3))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(10.3), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMusicPlayerControllerQueue : NSObject
 
 MP_INIT_UNAVAILABLE
@@ -22,8 +22,8 @@
 
 @end
 
-MP_API(ios(10.3))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(10.3), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMusicPlayerControllerMutableQueue : MPMusicPlayerControllerQueue
 
 - (void)insertQueueDescriptor:(MPMusicPlayerQueueDescriptor *)queueDescriptor afterItem:(nullable MPMediaItem *)afterItem;
@@ -31,8 +31,8 @@
 
 @end
 
-MP_API(ios(10.3))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(10.3), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMusicPlayerApplicationController : MPMusicPlayerController
 
 - (void)performQueueTransaction:(void (^)(MPMusicPlayerControllerMutableQueue *queue))queueTransaction completionHandler:(void (^)(MPMusicPlayerControllerQueue *queue, NSError *_Nullable error))completionHandler;
@@ -41,7 +41,7 @@
 
 // Posted when the queue changes
 MP_EXTERN NSString * const MPMusicPlayerControllerQueueDidChangeNotification
-    MP_API(ios(10.3))
-    API_UNAVAILABLE(tvos, watchos, macos);
+    MP_API(ios(10.3), tvos(14.0))
+    API_UNAVAILABLE(watchos, macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2020-07-01 15:09:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2020-07-17 21:40:58.000000000 -0400
@@ -24,43 +24,43 @@
     MPMusicPlaybackStateInterrupted,
     MPMusicPlaybackStateSeekingForward,
     MPMusicPlaybackStateSeekingBackward
-} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
+} MP_API(ios(3.0), tvos(14.0)) API_UNAVAILABLE(watchos, macos);
 
 typedef NS_ENUM(NSInteger, MPMusicRepeatMode) {
     MPMusicRepeatModeDefault, // the user's preference for repeat mode
     MPMusicRepeatModeNone,
     MPMusicRepeatModeOne,
     MPMusicRepeatModeAll
-} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
+} MP_API(ios(3.0), tvos(14.0)) API_UNAVAILABLE(watchos, macos);
 
 typedef NS_ENUM(NSInteger, MPMusicShuffleMode) {
     MPMusicShuffleModeDefault, // the user's preference for shuffle mode
     MPMusicShuffleModeOff,
     MPMusicShuffleModeSongs,
     MPMusicShuffleModeAlbums
-} MP_API(ios(3.0)) API_UNAVAILABLE(tvos, watchos, macos);
+} MP_API(ios(3.0), tvos(14.0)) API_UNAVAILABLE(watchos, macos);
 
 @protocol MPSystemMusicPlayerController <NSObject>
 
 /// Switches to Music to play the content provided by the queue descriptor.
 - (void)openToPlayQueueDescriptor:(MPMusicPlayerQueueDescriptor *)queueDescriptor
-    MP_API(ios(11.0))
-    MP_UNAVAILABLE(tvos, watchos, macos)
+    MP_API(ios(11.0), tvos(14.0))
+    MP_UNAVAILABLE(watchos, macos)
     NS_SWIFT_NAME(openToPlay(_:));
 
 @end
 
 // MPMusicPlayerController allows playback of MPMediaItems through the Music application.
 // See MPMediaPlayback.h for basic playback control.
-MP_API(ios(3.0))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(3.0), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMusicPlayerController : NSObject <MPMediaPlayback>
 
 /// Playing items with applicationMusicPlayer does not affect Music's playback state.
 @property (class, readonly) MPMusicPlayerController *applicationMusicPlayer;
 
 /// Similar to applicationMusicPlayer, but allows direct manipulation of the queue.
-@property (class, readonly) MPMusicPlayerApplicationController *applicationQueuePlayer MP_API(ios(10.3));
+@property (class, readonly) MPMusicPlayerApplicationController *applicationQueuePlayer MP_API(ios(10.3), tvos(14.0));
 
 /// Playing media items with the systemMusicPlayer will replace the user's current Music state.
 @property (class, readonly) MPMusicPlayerController<MPSystemMusicPlayerController> *systemMusicPlayer;
@@ -79,7 +79,8 @@
 // The current volume of playing music, in the range of 0.0 to 1.0.
 // This property is deprecated -- use MPVolumeView for volume control instead.
 @property (nonatomic) float volume
-    MP_DEPRECATED("Use MPVolumeView for volume control.", ios(3.0, 7.0));
+    MP_DEPRECATED("Use MPVolumeView for volume control.", ios(3.0, 7.0))
+    API_UNAVAILABLE(tvos);
 
 // Returns the currently playing media item, or nil if none is playing.
 // Setting the nowPlayingItem to an item in the current queue will begin playback at that item.
@@ -87,25 +88,25 @@
 
 // Returns the index of the now playing item in the current playback queue.
 // May return NSNotFound if the index is not valid (e.g. an empty queue or an infinite playlist).
-@property (nonatomic, readonly) NSUInteger indexOfNowPlayingItem MP_API(ios(5.0));
+@property (nonatomic, readonly) NSUInteger indexOfNowPlayingItem MP_API(ios(5.0), tvos(14.0));
 
 // Call -play to begin playback after setting an item queue source. Setting a query will implicitly use MPMediaGroupingTitle.
-- (void)setQueueWithQuery:(MPMediaQuery *)query;
-- (void)setQueueWithItemCollection:(MPMediaItemCollection *)itemCollection;
-- (void)setQueueWithStoreIDs:(NSArray<NSString *> *)storeIDs MP_API(ios(9.3));
-- (void)setQueueWithDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor MP_API(ios(10.1));
+- (void)setQueueWithQuery:(MPMediaQuery *)query API_UNAVAILABLE(tvos);
+- (void)setQueueWithItemCollection:(MPMediaItemCollection *)itemCollection API_UNAVAILABLE(tvos);
+- (void)setQueueWithStoreIDs:(NSArray<NSString *> *)storeIDs MP_API(ios(9.3), tvos(14.0));
+- (void)setQueueWithDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor MP_API(ios(10.1), tvos(14.0));
 
 // Inserts the contents of the queue descriptor after the now playing item
-- (void)prependQueueDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor MP_API(ios(10.3));
+- (void)prependQueueDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor MP_API(ios(10.3), tvos(14.0));
 
 // Adds the contents of the queue descriptor to the end of the queue
-- (void)appendQueueDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor MP_API(ios(10.3));
+- (void)appendQueueDescriptor:(MPMusicPlayerQueueDescriptor *)descriptor MP_API(ios(10.3), tvos(14.0));
 
 // The completion handler will be called when the first item from the queue is buffered and ready to play.
 // If a first item has been specified using MPMusicPlayerQueueDescriptor, the error will be non-nil if the specified item cannot be prepared for playback.
 // If a first item is not specified, the error will be non-nil if an item cannot be prepared for playback.
 // Errors will be in MPErrorDomain.
-- (void)prepareToPlayWithCompletionHandler:(void (^)(NSError *_Nullable error))completionHandler MP_API(ios(10.1));
+- (void)prepareToPlayWithCompletionHandler:(void (^)(NSError *_Nullable error))completionHandler MP_API(ios(10.1), tvos(14.0));
 
 // Skips to the next item in the queue.
 // If already at the last item, this resets the queue to the first item in a paused playback state.
@@ -123,19 +124,20 @@
 - (void)endGeneratingPlaybackNotifications;
 
 @property (class, readonly) MPMusicPlayerController *iPodMusicPlayer
-    MP_DEPRECATED_WITH_REPLACEMENT("systemMusicPlayer", ios(3.0, 8.0));
+    MP_DEPRECATED_WITH_REPLACEMENT("systemMusicPlayer", ios(3.0, 8.0))
+    API_UNAVAILABLE(tvos);
 
 @end
 
 // Posted when the playback state changes, either programatically or by the user.
 MP_EXTERN NSNotificationName const MPMusicPlayerControllerPlaybackStateDidChangeNotification
-    MP_API(ios(3.0))
-    API_UNAVAILABLE(tvos, watchos, macos);
+    MP_API(ios(3.0), tvos(14.0))
+    API_UNAVAILABLE(watchos, macos);
 
 // Posted when the currently playing media item changes.
 MP_EXTERN NSNotificationName const MPMusicPlayerControllerNowPlayingItemDidChangeNotification
-    MP_API(ios(3.0))
-    API_UNAVAILABLE(tvos, watchos, macos);
+    MP_API(ios(3.0), tvos(14.0))
+    API_UNAVAILABLE(watchos, macos);
 
 // Posted when the current volume changes.
 MP_EXTERN NSNotificationName const MPMusicPlayerControllerVolumeDidChangeNotification
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	2020-07-01 15:09:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	2020-07-16 19:35:00.000000000 -0400
@@ -12,8 +12,8 @@
 
 @class MPMediaItem, MPMediaItemCollection, MPMediaQuery;
 
-MP_API(ios(10.1))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(10.1), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMusicPlayerQueueDescriptor : NSObject
 MP_INIT_UNAVAILABLE
 @end
@@ -34,8 +34,8 @@
 
 @end
 
-MP_API(ios(10.1))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(10.1), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMusicPlayerStoreQueueDescriptor : MPMusicPlayerQueueDescriptor
 
 - (instancetype)initWithStoreIDs:(NSArray<NSString *> *)storeIDs;
@@ -48,8 +48,8 @@
 
 @end
 
-MP_API(ios(11.0))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(11.0), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMusicPlayerPlayParameters : NSObject
 
 - (nullable instancetype)initWithDictionary:(NSDictionary<NSString *, id> *)dictionary;
@@ -58,8 +58,8 @@
 
 @end
 
-MP_API(ios(11.0))
-API_UNAVAILABLE(tvos, watchos, macos)
+MP_API(ios(11.0), tvos(14.0))
+API_UNAVAILABLE(watchos, macos)
 @interface MPMusicPlayerPlayParametersQueueDescriptor : MPMusicPlayerQueueDescriptor
 
 - (instancetype)initWithPlayParametersQueue:(NSArray<MPMusicPlayerPlayParameters *> *)playParametersQueue;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	2020-07-01 15:09:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	2020-07-16 19:35:00.000000000 -0400
@@ -17,7 +17,7 @@
 /// Data sources are responsible for providing metadata about your media to these
 /// systems in a meaningful way, so that features like user interfaces and play
 /// queues can be setup automatically.
-MP_API(ios(7.1))
+MP_DEPRECATED("Use CarPlay framework", ios(7.1, 14.0))
 MP_UNAVAILABLE(tvos, macos, watchos)
 @protocol MPPlayableContentDataSource <NSObject>
 @optional
@@ -42,7 +42,7 @@
 /// to be retrieved.
 /// Client applications should always call the completion handler after loading
 /// has finished, if this method is implemented.
-- (void)contentItemForIdentifier:(NSString *)identifier completionHandler:(void(^)(MPContentItem *__nullable, NSError * __nullable))completionHandler MP_API(ios(10.0)) MP_UNAVAILABLE(tvos, macos, watchos);
+- (void)contentItemForIdentifier:(NSString *)identifier completionHandler:(void(^)(MPContentItem *__nullable, NSError * __nullable))completionHandler MP_DEPRECATED("Use CarPlay framework", ios(10.0, 14.0)) MP_UNAVAILABLE(tvos, macos, watchos);
 
 @required
 /// Returns the number of child nodes at the specified index path. In a virtual
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	2020-07-01 15:09:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	2020-07-16 19:35:00.000000000 -0400
@@ -18,7 +18,7 @@
 /// MPPlayableContentDataSource) and selects a content item to play. If the media
 /// player decides that it wants to play the item, it will ask the application's
 /// content delegate to initiate playback.
-MP_API(ios(7.1))
+MP_DEPRECATED("Use CarPlay framework", ios(7.1, 14.0))
 MP_UNAVAILABLE(tvos, macos, watchos)
 @protocol MPPlayableContentDelegate <NSObject>
 @optional
@@ -27,7 +27,7 @@
 /// content item. The application should call the completion handler with an
 /// appropriate error if there was an error beginning playback for the item.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager initiatePlaybackOfContentItemAtIndexPath:(NSIndexPath *)indexPath completionHandler:(void(^)(NSError * __nullable))completionHandler
-    MP_API(ios(7.1))
+    MP_DEPRECATED("Use CarPlay framework", ios(7.1, 14.0))
     MP_UNAVAILABLE(tvos, macos, watchos);
 
 
@@ -56,7 +56,7 @@
 
 /// This method is called when the content server notifies the manager that the current context has changed.
 - (void)playableContentManager:(MPPlayableContentManager *)contentManager didUpdateContext:(MPPlayableContentManagerContext *)context
-    MP_API(ios(8.4))
+    MP_DEPRECATED("Use CarPlay framework", ios(8.4, 14.0))
     MP_UNAVAILABLE(tvos, macos, watchos);
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2020-07-01 15:09:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2020-07-16 19:35:00.000000000 -0400
@@ -17,16 +17,16 @@
 /// provides the content manager with a data source, which allows the media player
 /// to browse the media content offered by the application, as well as a delegate,
 /// which allows the media player to relay non-media remote playback commands to the application.
-MP_API(ios(7.1))
+MP_DEPRECATED("Use CarPlay framework", ios(7.1, 14.0))
 MP_UNAVAILABLE(tvos, macos, watchos)
 @interface MPPlayableContentManager : NSObject
 
 @property (nonatomic, weak, nullable) id<MPPlayableContentDataSource> dataSource;
 @property (nonatomic, weak, nullable) id<MPPlayableContentDelegate>   delegate;
-@property (nonatomic, readonly) MPPlayableContentManagerContext *context MP_API(ios(8.4));
+@property (nonatomic, readonly) MPPlayableContentManagerContext *context MP_DEPRECATED("Use CarPlay framework", ios(8.4, 14.0));
 
 /// Tells the content manager which MPContentItems are currently playing based on their identifiers.
-@property (nonatomic, copy) NSArray<NSString *> *nowPlayingIdentifiers MP_API(ios(10.0));
+@property (nonatomic, copy) NSArray<NSString *> *nowPlayingIdentifiers MP_DEPRECATED("Use CarPlay framework", ios(10.0, 14.0));
 
 /// Returns the application's instance of the content manager.
 + (instancetype)sharedContentManager;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2020-07-01 15:09:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2020-07-16 19:35:00.000000000 -0400
@@ -11,7 +11,7 @@
 /// MPPlayableContentManagerContext represents the current state of
 /// the playable content endpoint. A context is retrievable from an instance
 /// of MPPlayableContentManager.
-MP_API(ios(8.4))
+MP_DEPRECATED("Use CarPlay framework", ios(8.4, 14.0))
 MP_UNAVAILABLE(tvos, watchos, macos)
 @interface MPPlayableContentManagerContext : NSObject
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2020-07-01 15:09:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2020-07-16 19:35:00.000000000 -0400
@@ -17,7 +17,9 @@
 #define _MP_VISIBLE_BEGIN                           _Pragma("(clang attribute _MP_VISIBLE)")
 #define _MP_HIDDEN                                  __attribute__((visibility("hidden")))
 
+#ifndef MP_EXTERN
 #define MP_EXTERN                                   _MP_EXTERN _MP_VISIBLE
+#endif
 
 #pragma mark - Availability
 

```