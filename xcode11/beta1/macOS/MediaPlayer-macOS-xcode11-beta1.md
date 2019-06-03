#MediaPlayer.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h	2018-10-04 04:20:35.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPContentItem.h	2019-05-19 23:56:17.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright (c) 2013 Apple Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2019-02-26 00:05:13.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2019-05-19 23:56:17.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright © 2015 Apple Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h	2018-10-04 04:20:36.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaEntity.h	2019-05-19 23:56:17.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright 2010 Apple, Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2018-10-19 17:06:38.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2019-06-01 16:40:52.000000000 -0400
@@ -5,9 +5,9 @@
 //  Copyright 2008 Apple, Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
-#import <CoreGraphics/CoreGraphics.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <Foundation/Foundation.h>
 #import <MediaPlayer/MPMediaEntity.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2018-10-16 01:39:14.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2019-06-01 16:49:36.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright 2011 Apple, Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -67,7 +67,7 @@
 /// the application's audio session. This property must be set every time
 /// the app begins or halts playback, otherwise remote control functionality may
 /// not work as expected.
-@property (nonatomic) MPNowPlayingPlaybackState playbackState MP_API(macos(10.12.2));
+@property (nonatomic) MPNowPlayingPlaybackState playbackState MP_API(macos(10.12.2), ios(13.0), uikitformac(13.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoLanguageOption.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoLanguageOption.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoLanguageOption.h	2018-10-04 04:20:36.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoLanguageOption.h	2019-05-20 00:02:17.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright © 2015 Apple Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 #import <MediaPlayer/AVFoundation+MPNowPlayingInfoLanguageOptionAdditions.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDataSource.h	2019-05-19 23:56:17.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentDelegate.h	2019-05-19 23:56:17.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2019-05-19 23:56:17.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2018-10-04 04:20:36.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManagerContext.h	2019-05-19 23:56:17.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright © 2015 Apple Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 
 /// MPPlayableContentManagerContext represents the current state of
 /// the playable content endpoint. A context is retrievable from an instance
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2018-10-04 04:20:37.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2019-05-31 03:58:42.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright (c) 2013 Apple, Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 #import <MediaPlayer/MPRemoteControlTypes.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h	2018-10-04 04:20:37.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandCenter.h	2019-05-19 23:56:17.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright (c) 2013 Apple, Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -58,7 +58,7 @@
 @property (nonatomic, readonly) MPFeedbackCommand *bookmarkCommand;
 
 + (MPRemoteCommandCenter *)sharedCommandCenter;
-- (id)init NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h	2018-10-19 17:06:39.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h	2019-05-19 23:56:17.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright (c) 2013 Apple, Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 #import <MediaPlayer/MPNowPlayingInfoLanguageOption.h>
 #import <MediaPlayer/MPRemoteControlTypes.h>
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteControlTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteControlTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteControlTypes.h	2018-10-04 04:20:37.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteControlTypes.h	2019-05-19 23:56:17.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright (c) 2016 Apple, Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <MediaPlayer/MediaPlayerDefines.h>
+#import <Foundation/Foundation.h>
 
 typedef NS_ENUM(NSInteger, MPShuffleType) {
     MPShuffleTypeOff,           /// Nothing is shuffled during playback.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h	2018-10-04 04:20:37.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.h	2019-05-19 23:56:17.000000000 -0400
@@ -2,13 +2,13 @@
 //  MediaPlayer.h
 //  MediaPlayer
 //
-//  Copyright 2008-2011 Apple, Inc. All rights reserved.
+//  Copyright 2008-2019 Apple Inc. All rights reserved.
 //
 
 #import <MediaPlayer/MediaPlayerDefines.h>
 #import <TargetConditionals.h>
 
-#if TARGET_OS_IPHONE
+#if !TARGET_OS_OSX
 #import <MediaPlayer/MPMediaItemCollection.h>
 #import <MediaPlayer/MPMediaLibrary.h>
 #import <MediaPlayer/MPMediaPickerController.h>
@@ -20,10 +20,6 @@
 #import <MediaPlayer/MPMusicPlayerApplicationController.h>
 #import <MediaPlayer/MPMusicPlayerController.h>
 #import <MediaPlayer/MPMusicPlayerQueueDescriptor.h>
-#import <MediaPlayer/MPPlayableContentDataSource.h>
-#import <MediaPlayer/MPPlayableContentDelegate.h>
-#import <MediaPlayer/MPPlayableContentManager.h>
-#import <MediaPlayer/MPPlayableContentManagerContext.h>
 #import <MediaPlayer/MPVolumeSettings.h>
 #import <MediaPlayer/MPVolumeView.h>
 #import <MediaPlayer/NSUserActivity+MediaPlayerAdditions.h>
@@ -35,6 +31,10 @@
 #import <MediaPlayer/MPMediaItem.h>
 #import <MediaPlayer/MPNowPlayingInfoCenter.h>
 #import <MediaPlayer/MPNowPlayingInfoLanguageOption.h>
+#import <MediaPlayer/MPPlayableContentDataSource.h>
+#import <MediaPlayer/MPPlayableContentDelegate.h>
+#import <MediaPlayer/MPPlayableContentManager.h>
+#import <MediaPlayer/MPPlayableContentManagerContext.h>
 #import <MediaPlayer/MPRemoteCommand.h>
 #import <MediaPlayer/MPRemoteCommandCenter.h>
 #import <MediaPlayer/MPRemoteCommandEvent.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2018-10-04 04:20:37.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2019-05-19 23:56:17.000000000 -0400
@@ -2,18 +2,20 @@
 //  MediaPlayerDefines.h
 //  MediaPlayer
 //
-//  Copyright 2008 Apple, Inc. All rights reserved.
+//  Copyright 2008-2019 Apple Inc. All rights reserved.
 //
 
 #import <Availability.h>
 #import <TargetConditionals.h>
 
 #ifdef __cplusplus
-#define MP_EXTERN extern "C" __attribute__((visibility ("default")))
+#define _MP_EXTERN extern "C"
 #else
-#define MP_EXTERN extern __attribute__((visibility ("default")))
+#define _MP_EXTERN extern
 #endif
 
+#define MP_EXTERN _MP_EXTERN __attribute__((visibility("default")))
+
 #define MP_API(...) __API_AVAILABLE(__VA_ARGS__)
 #define MP_DEPRECATED(...) __API_DEPRECATED(__VA_ARGS__)
 #define MP_UNAVAILABLE(...) __API_UNAVAILABLE(__VA_ARGS__)

```