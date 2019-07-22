# MediaPlayer.framework
https://github.com/xamarin/xamarin-macios/pull/6596

``` diff
diff -ruN /tmp/70810-24984/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h
--- /tmp/70810-24984/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	2019-05-19 20:56:17.000000000 -0700
@@ -0,0 +1,59 @@
+//
+//  MPPlayableContentDataSource.h
+//  MobileMusicPlayer
+//
+//  Copyright (c) 2013 Apple Inc. All rights reserved.
+//
+
+#import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MPContentItem;
+
+/// MPPlayableContentDataSource is a protocol that application objects conform to
+/// if they want to support external media players, such as vehicle head units.
+/// Data sources are responsible for providing metadata about your media to these
+/// systems in a meaningful way, so that features like user interfaces and play
+/// queues can be setup automatically.
+MP_API(ios(7.1))
+MP_PROHIBITED(tvos, macos, watchos)
+@protocol MPPlayableContentDataSource <NSObject>
+@optional
+
+/// Tells the data source to begin loading content items that are children of the
+/// item specified by indexPath. This is provided so that applications can begin
+/// asynchronous batched loading of content before MediaPlayer begins asking for
+/// content items to display.
+/// Client applications should always call the completion handler after loading
+/// has finished, if this method is implemented.
+- (void)beginLoadingChildItemsAtIndexPath:(NSIndexPath *)indexPath completionHandler:(void(^)(NSError * __nullable))completionHandler;
+
+/// Tells MediaPlayer whether the content provided by the data source supports
+/// playback progress as a property of its metadata.
+/// If this method is not implemented, MediaPlayer will assume that progress is
+/// not supported for any content items.
+- (BOOL)childItemsDisplayPlaybackProgressAtIndexPath:(NSIndexPath *)indexPath;
+
+/// Provides a content item for the provided identifier.
+/// Provide nil if there is no content item corresponding to the identifier.
+/// Provide an error if there is an error that will not allow content items
+/// to be retrieved.
+/// Client applications should always call the completion handler after loading
+/// has finished, if this method is implemented.
+- (void)contentItemForIdentifier:(NSString *)identifier completionHandler:(void(^)(MPContentItem *__nullable, NSError * __nullable))completionHandler MP_API(ios(10.0)) MP_PROHIBITED(tvos, macos, watchos);
+
+@required
+/// Returns the number of child nodes at the specified index path. In a virtual
+/// filesystem, this would be the number of files in a specific folder. An empty
+/// index path represents the root node.
+- (NSInteger)numberOfChildItemsAtIndexPath:(NSIndexPath *)indexPath;
+
+/// Returns the content item at the specified index path. If the content item is
+/// mutated after returning, its updated contents will be sent to MediaPlayer.
+- (nullable MPContentItem *)contentItemAtIndexPath:(NSIndexPath *)indexPath;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h
--- /tmp/70810-24984/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	2019-05-19 20:56:17.000000000 -0700
@@ -0,0 +1,64 @@
+//
+//  MPPlayableContentDelegate.h
+//  MobileMusicPlayer
+//
+//  Copyright (c) 2013 Apple Inc. All rights reserved.
+//
+
+#import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MPPlayableContentManager, MPContentItem, MPPlayableContentManagerContext;
+
+/// The MPPlayableContentDelegate is a protocol that allows for external media
+/// players to send playback commands to an application. For instance,
+/// the user could browse the application's media content (provided by the
+/// MPPlayableContentDataSource) and selects a content item to play. If the media
+/// player decides that it wants to play the item, it will ask the application's
+/// content delegate to initiate playback.
+MP_API(ios(7.1))
+MP_PROHIBITED(tvos, macos, watchos)
+@protocol MPPlayableContentDelegate <NSObject>
+@optional
+
+/// This method is called when a media player interface wants to play a requested
+/// content item. The application should call the completion handler with an
+/// appropriate error if there was an error beginning playback for the item.
+- (void)playableContentManager:(MPPlayableContentManager *)contentManager initiatePlaybackOfContentItemAtIndexPath:(NSIndexPath *)indexPath completionHandler:(void(^)(NSError * __nullable))completionHandler
+    MP_API(ios(7.1))
+    MP_PROHIBITED(tvos, macos, watchos);
+
+
+/// This method is called when a media player interface wants the now playing
+/// app to setup a playback queue for later playback. The application should
+/// load content into its play queue but not start playback until a Play command is
+/// received or if the playable content manager requests to play something else.
+/// The app should call the provided completion handler once it is ready to play
+/// something.
+- (void)playableContentManager:(MPPlayableContentManager *)contentManager initializePlaybackQueueWithCompletionHandler:(void(^)(NSError * __nullable))completionHandler
+    MP_DEPRECATED("Use Intents framework for initiating playback queues.", ios(9.0, 9.3))
+    MP_PROHIBITED(tvos, macos, watchos);
+
+/// This method is called when a media player interface wants the now playing
+/// app to setup a playback queue for later playback. The application should
+/// load content into its play queue based on the provided content items and
+/// prepare it for playback, but not start playback until a Play command is
+/// received or if the playable content manager requests to play something else.
+/// A nil contentItems array means that the app should prepare its queue with
+/// anything it deems appropriate.
+/// The app should call the provided completion handler once it is ready to play
+/// something.
+- (void)playableContentManager:(MPPlayableContentManager *)contentManager initializePlaybackQueueWithContentItems:(nullable NSArray *)contentItems completionHandler:(void(^)(NSError * __nullable))completionHandler
+    MP_DEPRECATED("Use Intents framework for initiating playback queues.", ios(9.3, 12.0))
+    MP_PROHIBITED(tvos, macos, watchos);
+
+/// This method is called when the content server notifies the manager that the current context has changed.
+- (void)playableContentManager:(MPPlayableContentManager *)contentManager didUpdateContext:(MPPlayableContentManagerContext *)context
+    MP_API(ios(8.4))
+    MP_PROHIBITED(tvos, macos, watchos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/MediaPlayer.framework/Headers/MPPlayableContentManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h
--- /tmp/70810-24984/MediaPlayer.framework/Headers/MPPlayableContentManager.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2019-05-19 20:56:17.000000000 -0700
@@ -0,0 +1,46 @@
+//
+//  MPPlayableContentManager.h
+//  MobileMusicPlayer
+//
+//  Copyright (c) 2013 Apple Inc. All rights reserved.
+//
+
+#import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
+#import <MediaPlayer/MPPlayableContentDataSource.h>
+#import <MediaPlayer/MPPlayableContentDelegate.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// MPPlayableContentManager is a class that manages the interactions between a
+/// media application and an external media player interface. The application
+/// provides the content manager with a data source, which allows the media player
+/// to browse the media content offered by the application, as well as a delegate,
+/// which allows the media player to relay non-media remote playback commands to the application.
+MP_API(ios(7.1))
+MP_PROHIBITED(tvos, macos, watchos)
+@interface MPPlayableContentManager : NSObject
+
+@property (nonatomic, weak, nullable) id<MPPlayableContentDataSource> dataSource;
+@property (nonatomic, weak, nullable) id<MPPlayableContentDelegate>   delegate;
+@property (nonatomic, readonly) MPPlayableContentManagerContext *context MP_API(ios(8.4));
+
+/// Tells the content manager which MPContentItems are currently playing based on their identifiers.
+@property (nonatomic, copy) NSArray<NSString *> *nowPlayingIdentifiers MP_API(ios(10.0));
+
+/// Returns the application's instance of the content manager.
++ (instancetype)sharedContentManager;
+
+/// Tells the content manager that the data source has changed and that we need to
+/// reload data from the data source.
+- (void)reloadData;
+
+/// Used to begin a synchronized update to multiple MPContentItems at once.
+- (void)beginUpdates;
+
+/// Ends a synchronized update.
+- (void)endUpdates;
+
+@end
+
+NS_ASSUME_NONNULL_END

```