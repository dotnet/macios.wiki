# MediaPlayer.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	2017-02-23 02:20:47.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerApplicationController.h	2017-05-30 01:42:49.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPMusicPlayerApplicationController.h
 //  MediaPlayer
 //
-//  Copyright 2016 Apple, Inc. All rights reserved.
+//  Copyright © 2016-2017 Apple Inc. All rights reserved.
 //
 
 #import <MediaPlayer/MediaPlayer.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2017-03-02 02:00:40.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerController.h	2017-05-30 01:42:49.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPMusicPlayerController.h
 //  MediaPlayer
 //
-//  Copyright 2008 Apple, Inc. All rights reserved.
+//  Copyright © 2008-2017 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -44,17 +44,16 @@
 MP_API_IOS_AVAILABLE_MACOS_TVOS_PROHIBITED(3.0, 10.12.2, 3.0)
 @interface MPMusicPlayerController : NSObject <MPMediaPlayback>
 
+/// Playing items with applicationMusicPlayer does not affect Music's playback state.
+@property (class, readonly) MPMusicPlayerController *applicationMusicPlayer;
 
-/// Playing media items with the applicationMusicPlayer will restore the user's Music state after the application quits.
-+ (MPMusicPlayerController *)applicationMusicPlayer;
-
-/// Similar to applicationMusicPlayer, but allows direct manipulation of the queue. 
-+ (MPMusicPlayerApplicationController *)applicationQueuePlayer NS_AVAILABLE_IOS(10_3);
+/// Similar to applicationMusicPlayer, but allows direct manipulation of the queue.
+@property (class, readonly) MPMusicPlayerApplicationController *applicationQueuePlayer NS_AVAILABLE_IOS(10_3);
 
 /// Playing media items with the systemMusicPlayer will replace the user's current Music state.
-+ (MPMusicPlayerController *)systemMusicPlayer;
+@property (class, readonly) MPMusicPlayerController *systemMusicPlayer;
 
-+ (MPMusicPlayerController *)iPodMusicPlayer NS_DEPRECATED_IOS(3_0, 8_0, "Use +systemMusicPlayer instead.");
+@property (class, readonly) MPMusicPlayerController *iPodMusicPlayer API_DEPRECATED_WITH_REPLACEMENT("systemMusicPlayer", ios(3.0, 8.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	2016-11-30 01:29:16.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMusicPlayerQueueDescriptor.h	2017-05-30 01:42:49.000000000 -0400
@@ -45,4 +45,20 @@
 
 @end
 
+typedef NSDictionary<NSString *, id> MPMusicPlayerPlayParameters;
+
+MP_API_IOS_AVAILABLE_MACOS_TVOS_PROHIBITED(11.0, 10.13, 11.0)
+@interface MPMusicPlayerPlayParametersQueueDescriptor : MPMusicPlayerQueueDescriptor
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithPlayParametersQueue:(NSArray<MPMusicPlayerPlayParameters *> *)playParametersQueue;
+
+@property (nonatomic, copy) NSArray<MPMusicPlayerPlayParameters *> *playParametersQueue;
+@property (nonatomic, copy, nullable) MPMusicPlayerPlayParameters *startPlayParameters;
+
+- (void)setStartTime:(NSTimeInterval)startTime forItemWithPlayParameters:(MPMusicPlayerPlayParameters *)playParameters;
+- (void)setEndTime:(NSTimeInterval)endTime forItemWithPlayParameters:(MPMusicPlayerPlayParameters *)playParameters;
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2017-03-02 02:00:41.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2017-05-20 22:34:11.000000000 -0400
@@ -47,7 +47,7 @@
     MPNowPlayingPlaybackStatePaused,
     MPNowPlayingPlaybackStateStopped,
     MPNowPlayingPlaybackStateInterrupted
-} NS_AVAILABLE_MAC(10_12_2);
+} MP_API(ios(11.0), tvos(11.0), macos(10.12.2));
 
 MP_API(ios(5.0), tvos(5.0), macos(10.12.2))
 @interface MPNowPlayingInfoCenter : NSObject
@@ -65,7 +65,7 @@
 /// the application's audio session. This property must be set every time
 /// the app begins or halts playback, otherwise remote control functionality may
 /// not work as expected.
-@property (assign) MPNowPlayingPlaybackState playbackState NS_AVAILABLE_MAC(10_12_2);
+@property (assign) MPNowPlayingPlaybackState playbackState MP_API(macos(10.12.2));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2016-11-30 01:14:15.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2017-05-28 01:35:56.000000000 -0400
@@ -119,6 +119,7 @@
 MP_API(ios(8.0), tvos(8.0), macos(10.12.2))
 @interface MPChangeShuffleModeCommand : MPRemoteCommand
 
+/// The app's current shuffle type.
 @property (nonatomic, assign) MPShuffleType currentShuffleType;
 
 @end
@@ -130,6 +131,7 @@
 MP_API(ios(8.0), tvos(8.0), macos(10.12.2))
 @interface MPChangeRepeatModeCommand : MPRemoteCommand
 
+/// The app's current repeat mode.
 @property (nonatomic, assign) MPRepeatType currentRepeatType;
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.apinotes	2017-05-30 01:42:49.000000000 -0400
@@ -0,0 +1,74 @@
+---
+Name: MediaPlayer
+Classes:
+- Name: MPMediaItemArtwork
+  Methods:
+  - Selector: 'imageWithSize:'
+    SwiftName: 'image(at:)'
+    MethodKind: Instance
+- Name: MPMusicPlayerApplicationController
+  Methods:
+  - Selector: 'performQueueTransaction:completionHandler:'
+    SwiftName: 'perform(queueTransaction:completionHandler:)'
+    MethodKind: Instance
+- Name: MPMusicPlayerController
+  Methods:
+  - Selector: 'setQueueWithQuery:'
+    SwiftName: 'setQueue(with:)'
+    MethodKind: Instance
+  - Selector: 'setQueueWithItemCollection:'
+    SwiftName: 'setQueue(with:)'
+    MethodKind: Instance
+  - Selector: 'setQueueWithStoreIDs:'
+    SwiftName: 'setQueue(with:)'
+    MethodKind: Instance
+  - Selector: 'setQueueWithDescriptor:'
+    SwiftName: 'setQueue(with:)'
+    MethodKind: Instance
+- Name: MPMusicPlayerControllerMutableQueue
+  Methods:
+  - Selector: 'removeItem:'
+    SwiftName: 'remove(_:)'
+    MethodKind: Instance
+- Name: MPMediaLibrary
+  Methods:
+  - Selector: 'getPlaylistWithUUID:creationMetadata:completionHandler:'
+    SwiftName: 'getPlaylist(with:creationMetadata:completionHandler:)'
+    MethodKind: Instance
+SwiftVersions:
+- Version: 3
+  Classes:
+  - Name: MPMusicPlayerApplicationController
+    Methods:
+    - Selector: 'performQueueTransaction:completionHandler:'
+      SwiftName: 'performQueueTransaction(_:completionHandler:)'
+      MethodKind: Instance
+  - Name: MPMusicPlayerController
+    Methods:
+    - Selector: 'setQueueWithStoreIDs:'
+      SwiftName: 'setQueueWithStoreIDs(_:)'
+      MethodKind: Instance
+    - Selector: 'setQueueWithDescriptor:'
+      SwiftName: 'setQueueWith(_:)'
+      MethodKind: Instance
+    Properties:
+    - Name: applicationMusicPlayer
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: applicationQueuePlayer
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: systemMusicPlayer
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: iPodMusicPlayer
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+  - Name: MPMusicPlayerControllerMutableQueue
+    Methods:
+    - Selector: 'removeItem:'
+      SwiftName: 'removeItem(_:)'
+      MethodKind: Instance
+Tags:
+- Name: MPErrorCode
+  NSErrorDomain: MPErrorDomain

```