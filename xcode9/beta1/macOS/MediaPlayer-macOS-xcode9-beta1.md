# MediaPlayer.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2017-03-02 02:00:41.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2017-05-20 22:34:11.000000000 -0400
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
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2016-11-30 01:14:15.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommand.h	2017-05-28 01:35:56.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayer.apinotes	2017-05-20 22:34:11.000000000 -0400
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