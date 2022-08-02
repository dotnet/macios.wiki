# MediaPlayer.framework
https://github.com/xamarin/xamarin-macios/pull/9136

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h	2020-06-18 10:56:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h	2020-07-06 00:32:11.000000000 -0400
@@ -14,7 +14,7 @@
 #import <UIKit/UIKit.h>
 
 MP_DEPRECATED_BEGIN("Use AVPlayerViewController in AVKit", ios(3.2, 9.0))
-MP_UNAVAILABLE_BEGIN(tvos, watchos, macos)
+MP_UNAVAILABLE_BEGIN(watchos, macos)
 
 @class MPMovieAccessLog, MPMovieErrorLog;
 
@@ -26,7 +26,7 @@
     MPMovieScalingModeAspectFit,  // Uniform scale until one dimension fits
     MPMovieScalingModeAspectFill, // Uniform scale until the movie fills the visible bounds. One dimension may have clipped contents
     MPMovieScalingModeFill        // Non-uniform scale. Both render dimensions will exactly match the visible bounds
-};
+} MP_UNAVAILABLE(tvos);
 
 typedef NS_ENUM(NSInteger, MPMoviePlaybackState) {
     MPMoviePlaybackStateStopped,
@@ -35,19 +35,19 @@
     MPMoviePlaybackStateInterrupted,
     MPMoviePlaybackStateSeekingForward,
     MPMoviePlaybackStateSeekingBackward
-};
+} MP_UNAVAILABLE(tvos);
 
 typedef NS_OPTIONS(NSUInteger, MPMovieLoadState) {
     MPMovieLoadStateUnknown        = 0,
     MPMovieLoadStatePlayable       = 1 << 0,
     MPMovieLoadStatePlaythroughOK  = 1 << 1, // Playback will be automatically started in this state when shouldAutoplay is YES
     MPMovieLoadStateStalled        = 1 << 2, // Playback will be automatically paused in this state, if started
-};
+} MP_UNAVAILABLE(tvos);
 
 typedef NS_ENUM(NSInteger, MPMovieRepeatMode) {
     MPMovieRepeatModeNone,
     MPMovieRepeatModeOne
-};
+} MP_UNAVAILABLE(tvos);
 
 typedef NS_ENUM(NSInteger, MPMovieControlStyle) {
     MPMovieControlStyleNone,       // No controls
@@ -55,13 +55,13 @@
     MPMovieControlStyleFullscreen, // Controls for fullscreen playback
     
     MPMovieControlStyleDefault = MPMovieControlStyleEmbedded
-};
+} MP_UNAVAILABLE(tvos);
 
 typedef NS_ENUM(NSInteger, MPMovieFinishReason) {
     MPMovieFinishReasonPlaybackEnded,
     MPMovieFinishReasonPlaybackError,
     MPMovieFinishReasonUserExited
-};
+} MP_UNAVAILABLE(tvos);
 
 // -----------------------------------------------------------------------------
 // Movie Property Types
@@ -70,19 +70,20 @@
     MPMovieMediaTypeMaskNone  = 0,
     MPMovieMediaTypeMaskVideo = 1 << 0,
     MPMovieMediaTypeMaskAudio = 1 << 1
-};
+} MP_UNAVAILABLE(tvos);
 
 typedef NS_ENUM(NSInteger, MPMovieSourceType) {
     MPMovieSourceTypeUnknown,
     MPMovieSourceTypeFile,     // Local or progressively downloaded network content
     MPMovieSourceTypeStreaming // Live or on-demand streaming content
-};
+} MP_UNAVAILABLE(tvos);
 
 // -----------------------------------------------------------------------------
 // Movie Player
 // 
 // See MPMediaPlayback.h for the playback methods.
 
+MP_UNAVAILABLE(tvos)
 @interface MPMoviePlayerController : NSObject <MPMediaPlayback>
 
 - (instancetype)initWithContentURL:(NSURL *)url NS_DESIGNATED_INITIALIZER;
@@ -202,8 +203,9 @@
 typedef NS_ENUM(NSInteger, MPMovieTimeOption) {
     MPMovieTimeOptionNearestKeyFrame,
     MPMovieTimeOptionExact
-};
+} MP_UNAVAILABLE(tvos);
 
+MP_UNAVAILABLE(tvos)
 @interface MPMoviePlayerController (MPMoviePlayerThumbnailGeneration)
 
 // Returns a thumbnail at the given time.
@@ -228,6 +230,7 @@
 // -----------------------------------------------------------------------------
 // Timed Metadata
 
+MP_UNAVAILABLE(tvos)
 @interface MPMoviePlayerController (MPMoviePlayerTimedMetadataAdditions)
 
 // Returns an array of the most recent MPTimedMetadata objects provided by the media stream.
@@ -236,6 +239,7 @@
 @end
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.0, 9.0))
+MP_UNAVAILABLE(tvos)
 @interface MPTimedMetadata : NSObject
 
 // A key which identifies a piece of timed metadata.
@@ -268,6 +272,7 @@
 
 // -----------------------------------------------------------------------------
 
+MP_UNAVAILABLE(tvos)
 @interface MPMoviePlayerController (MPMovieLogging)
 
 // Returns an object that represents a snapshot of the network access log. Can be nil.
@@ -283,6 +288,7 @@
 // Each MPMovieAccessLogEvent instance collates the data that relates to each uninterrupted period of playback.
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
+MP_UNAVAILABLE(tvos)
 @interface MPMovieAccessLog : NSObject <NSCopying>
 
 // Returns the webserver access log into a textual format that conforms to the W3C Extended Log File Format for web server log files.
@@ -301,6 +307,7 @@
 // An MPMovieErrorLog provides data to identify if, and when, network resource playback failures occured.
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
+MP_UNAVAILABLE(tvos)
 @interface MPMovieErrorLog : NSObject <NSCopying>
 
 // Returns the webserver error log into a textual format that conforms to the W3C Extended Log File Format for web server log files.
@@ -319,6 +326,7 @@
 // An MPMovieAccessLogEvent repesents a single access log entry.
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
+MP_UNAVAILABLE(tvos)
 @interface MPMovieAccessLogEvent : NSObject <NSCopying>
 
 // A count of media segments downloaded from the server to this client.
@@ -369,6 +377,7 @@
 // An MPMovieErrorLogEvent repesents a single error log entry.
 
 MP_DEPRECATED("Use AVFoundation.", ios(4.3, 9.0))
+MP_UNAVAILABLE(tvos)
 @interface MPMovieErrorLogEvent : NSObject <NSCopying>
 
 // The date and time when the error occured.
@@ -397,7 +406,7 @@
 // -----------------------------------------------------------------------------
 // Deprecated methods and properties
 // These will be removed in a future release of iOS
-
+MP_UNAVAILABLE(tvos)
 @interface MPMoviePlayerController (MPMoviePlayerDeprecated)
 
 // Indicates if the movie player should inherit the application's audio session instead of creating a new session (which would interrupt the application's session).

```