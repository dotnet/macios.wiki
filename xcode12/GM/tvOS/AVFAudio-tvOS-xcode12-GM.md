#AVFAudio.framework
https://github.com/xamarin/xamarin-macios/pull/9644

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h	2020-08-21 13:22:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h	2020-09-01 04:34:19.000000000 -0400
@@ -192,8 +192,7 @@
     AVAudioSessionPortOverrideNone = 0,
     /// Route audio output to speaker.  Use this override with AVAudioSessionCategoryPlayAndRecord,
     /// which by default routes the output to the receiver.
-    /// SPI_AVAILABLE(tvos(9.0), watchos(2.0), macos(10.14))
-    AVAudioSessionPortOverrideSpeaker = 'spkr'
+    AVAudioSessionPortOverrideSpeaker API_UNAVAILABLE(tvos, watchos, macos) = 'spkr'
 };
 
 /// Values for AVAudioSessionRouteChangeReasonKey in AVAudioSessionRouteChangeNotification's
@@ -292,8 +291,6 @@
         Other categories:
             AllowBluetooth defaults to false and cannot be changed. Enabling Bluetooth for input in
             these categories is not allowed.
-		
-		SPI_AVAILABLE(tvos(9.0), watchos(2.0), macos(10.14))
 
     @var AVAudioSessionCategoryOptionDefaultToSpeaker
         Allows an application to change the default behavior of some audio session categories with
@@ -305,8 +302,6 @@
 
         Other categories:
             DefaultToSpeaker is always false and cannot be changed.
-		
-		SPI_AVAILABLE(tvos(9.0), watchos(2.0), macos(10.14))
 
     @var AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers
         When a session with InterruptSpokenAudioAndMixWithOthers set goes active, then if there is
@@ -361,11 +356,11 @@
 typedef NS_OPTIONS(NSUInteger, AVAudioSessionCategoryOptions) {
     AVAudioSessionCategoryOptionMixWithOthers            = 0x1,
     AVAudioSessionCategoryOptionDuckOthers               = 0x2,
-    AVAudioSessionCategoryOptionAllowBluetooth           = 0x4,
-    AVAudioSessionCategoryOptionDefaultToSpeaker         = 0x8,
-    AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers = 0x11,
-    AVAudioSessionCategoryOptionAllowBluetoothA2DP       = 0x20,
-    AVAudioSessionCategoryOptionAllowAirPlay             = 0x40,
+    AVAudioSessionCategoryOptionAllowBluetooth API_UNAVAILABLE(tvos, watchos, macos) = 0x4,
+    AVAudioSessionCategoryOptionDefaultToSpeaker API_UNAVAILABLE(tvos, watchos, macos) = 0x8,
+    AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) = 0x11,
+    AVAudioSessionCategoryOptionAllowBluetoothA2DP API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos) = 0x20,
+    AVAudioSessionCategoryOptionAllowAirPlay API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(watchos, macos) = 0x40,
 };
 
 /// Values for AVAudioSessionInterruptionTypeKey in AVAudioSessionInterruptionNotification's
@@ -481,14 +476,13 @@
         route sharing policy will have their audio and video routed to the same location (e.g. AppleTV when
         an AirPlay route is selected). Video content not using this route sharing policy will remain local
         to the playback device even when long form video content is being routed to AirPlay.
-        API_AVAILABLE(ios(13.0)) SPI_AVAILABLE(watchos(6.0), tvos(13.0), macos(10.15))
 */
 typedef NS_ENUM(NSUInteger, AVAudioSessionRouteSharingPolicy) {
     AVAudioSessionRouteSharingPolicyDefault = 0,
     AVAudioSessionRouteSharingPolicyLongFormAudio = 1,
     AVAudioSessionRouteSharingPolicyLongForm API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionRouteSharingPolicyLongFormAudio", ios(11.0, 13.0), watchos(4.0, 6.0), tvos(11.0, 13.0)) API_UNAVAILABLE(macos) = AVAudioSessionRouteSharingPolicyLongFormAudio,
     AVAudioSessionRouteSharingPolicyIndependent = 2,
-    AVAudioSessionRouteSharingPolicyLongFormVideo = 3,
+    AVAudioSessionRouteSharingPolicyLongFormVideo API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos) = 3,
 };
 
 /*!

```