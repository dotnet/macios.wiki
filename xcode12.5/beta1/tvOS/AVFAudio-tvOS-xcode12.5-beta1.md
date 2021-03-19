#AVFAudio.framework
https://github.com/xamarin/xamarin-macios/pull/10915
``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2020-11-30 07:32:10.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2021-01-28 15:13:43.000000000 -0500
@@ -156,6 +156,23 @@
 /// Get the preferred input port.  Will be nil if no preference has been set.
 @property (readonly, nullable) AVAudioSessionPortDescription *preferredInput API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
+/*!
+    @brief Set ringtone and alert interruption preference.
+ 
+    Inform the system when the session prefers to not be interrupted by
+    ringtones and alerts. By setting this property to YES, clients will not be interrupted
+    by incoming call notifications and other alerts. Starting in iOS 14.0, users can set a global
+    preference for incoming call display style to "Banner" or "Full Screen". With "Banner" display style,
+    if below property is set to YES then clients will not be interrupted on incoming call notification
+    and user will have opportunity to accept or decline the call. If call is declined, the session
+    will not be interrupted, but if user accepts the incoming call, the session will be interrupted.
+    With  display style set as "Full Screen", below property will have no effect and clients will be
+    interrupted by incoming calls. Apps that record audio and/or video and apps that are used for
+    music performance are candidates for using this feature.
+ */
+- (BOOL)setPrefersNoInterruptionsFromSystemAlerts:(BOOL)inValue error:(NSError**)outError API_AVAILABLE(ios(14.5), watchos(7.3), tvos(14.5)) API_UNAVAILABLE(macos);
+@property (readonly, nonatomic) BOOL prefersNoInterruptionsFromSystemAlerts API_AVAILABLE(ios(14.5), watchos(7.3), tvos(14.5)) API_UNAVAILABLE(macos);
+
 @end
 
 // -------------------------------------------------------------------------------------------------
@@ -398,10 +415,9 @@
 
     Check the notification's userInfo dictionary for the interruption type, which is either
     Begin or End. In the case of an end interruption notification, check the userInfo dictionary
-    for AVAudioSessionInterruptionOptions that indicate whether audio playback should resume. In
-    cases where the interruption is a consequence of the application being suspended, the info
-    dictionary will contain AVAudioSessionInterruptionWasSuspendedKey, with the boolean value set
-    to true.
+    for AVAudioSessionInterruptionOptions that indicate whether audio playback should resume.
+    In the case of a begin interruption notification, the reason for the interruption can be found
+    within the info dictionary under the key AVAudioSessionInterruptionReasonKey.
 */
 OS_EXPORT NSNotificationName const  AVAudioSessionInterruptionNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0));
 
@@ -450,20 +466,23 @@
 /// Only present for end interruption events.  Value is of type AVAudioSessionInterruptionOptions.
 OS_EXPORT NSString *const AVAudioSessionInterruptionOptionKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0));
 
+/// Only present in begin interruption events. Value is of type AVAudioSessionInterruptionReason.
+OS_EXPORT NSString *const AVAudioSessionInterruptionReasonKey API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos, macos);
+
 /*!
-    Only present in begin interruption events, where the interruption is a direct result of the
-    application being suspended by the operating sytem. Value is a boolean NSNumber, where a true
-    value indicates that the interruption is the result of the application being suspended, rather
-    than being interrupted by another audio session.
+	Only present in begin interruption events, where the interruption is a direct result of the
+	application being suspended by the operating sytem. Value is a boolean NSNumber, where a true
+	value indicates that the interruption is the result of the application being suspended, rather
+	than being interrupted by another audio session.
 
 	Starting in iOS 10, the system will deactivate the audio session of most apps in response to the
-    app process being suspended. When the app starts running again, it will receive the notification
-    that its session has been deactivated by the system. Note that the notification is necessarily
-    delayed in time, due to the fact that the application was suspended at the time the session was
-    deactivated by the system and the notification can only be delivered once the app is running
-    again.
+	app process being suspended. When the app starts running again, it will receive the notification
+	that its session has been deactivated by the system. Note that the notification is necessarily
+	delayed in time, due to the fact that the application was suspended at the time the session was
+	deactivated by the system and the notification can only be delivered once the app is running
+	again.
 */
-OS_EXPORT NSString *const AVAudioSessionInterruptionWasSuspendedKey API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.3));
+OS_EXPORT NSString *const AVAudioSessionInterruptionWasSuspendedKey API_DEPRECATED("No longer supported - see AVAudioSessionInterruptionReasonKey", ios(10.3, 14.5), watchos(3.2, 7.3), tvos(10.3, 14.5));
 
 /// keys for AVAudioSessionRouteChangeNotification
 /// value is an NSNumber representing an AVAudioSessionRouteChangeReason
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h	2020-11-30 01:06:49.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h	2021-01-28 15:25:11.000000000 -0500
@@ -250,7 +250,7 @@
              MixWithOthers defaults to false, but can be set to true, allowing other applications to
              play in the background. Your app will still be able to play regardless of the setting
              of the ringer switch.
- 
+
         Other categories:
              MixWithOthers defaults to false and cannot be changed.
 
@@ -319,7 +319,7 @@
 
         Only valid with AVAudioSessionCategoryPlayAndRecord, AVAudioSessionCategoryPlayback, and
         AVAudioSessionCategoryMultiRoute. Introduced in iOS 9.0 / watchOS 2.0 / tvOS 9.0.
-        
+
     @var AVAudioSessionCategoryOptionAllowBluetoothA2DP
         Allows an application to change the default behavior of some audio session categories with
         regard to whether Bluetooth Advanced Audio Distribution Profile (A2DP) devices are
@@ -352,6 +352,26 @@
         see above for details.
 
         Only valid with AVAudioSessionCategoryPlayAndRecord. Introduced in iOS 10.0 / tvOS 10.0.
+
+    @var AVAudioSessionCategoryOptionOverrideMutedMicrophoneInterruption
+        Some devices include a privacy feature that mutes the built-in microphone at a hardware level
+        under certain conditions e.g. when the Smart Folio of an iPad is closed. The default behavior is
+        to interrupt the session using the built-in microphone when that microphone is muted in hardware.
+        This option allows an application to opt out of the default behavior if it is using a category that
+        supports both input and output, such as AVAudioSessionCategoryPlayAndRecord, and wants to
+        allow its session to stay activated even when the microphone has been muted. The result would be
+        that playback continues as normal, and microphone sample buffers would continue to be produced
+        but all microphone samples would have a value of zero.
+
+        This may be useful if an application knows that it wants to allow playback to continue and
+        recording/monitoring a muted microphone will not lead to a poor user experience. Attempting to use
+        this option with a session category that doesn't support the use of audio input will result in an error.
+
+        Note that under the default policy, a session will be interrupted if it is running input at the time when
+        the microphone is muted in hardware. Similarly, attempting to start input when the microphone is
+        muted will fail.
+        Note that this option has no relation to the recordPermission property, which indicates whether or
+        not the user has granted permission to use microphone input.
 */
 typedef NS_OPTIONS(NSUInteger, AVAudioSessionCategoryOptions) {
     AVAudioSessionCategoryOptionMixWithOthers            = 0x1,
@@ -361,6 +381,7 @@
     AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) = 0x11,
     AVAudioSessionCategoryOptionAllowBluetoothA2DP API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos) = 0x20,
     AVAudioSessionCategoryOptionAllowAirPlay API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(watchos, macos) = 0x40,
+    AVAudioSessionCategoryOptionOverrideMutedMicrophoneInterruption API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos, macos) = 0x80,
 };
 
 /// Values for AVAudioSessionInterruptionTypeKey in AVAudioSessionInterruptionNotification's
@@ -377,6 +398,33 @@
     AVAudioSessionInterruptionOptionShouldResume = 1
 };
 
+/*!
+    @enum AVAudioSessionInterruptionReason
+    @brief   Values for AVAudioSessionInterruptionReasonKey in AVAudioSessionInterruptionNotification's userInfo dictionary.
+
+    @var   AVAudioSessionInterruptionReasonDefault
+        The audio session was interrupted because another session was activated.
+
+    @var   AVAudioSessionInterruptionReasonAppWasSuspended
+        The audio session was interrupted due to the app being suspended by the operating sytem.
+
+        Starting in iOS 10, the system will deactivate the audio session of most apps in response to the
+        app process being suspended. When the app starts running again, it will receive the notification
+        that its session has been deactivated by the system. Note that the notification is necessarily
+        delayed in time, due to the fact that the application was suspended at the time the session was
+        deactivated by the system and the notification can only be delivered once the app is running
+        again.
+
+    @var   AVAudioSessionInterruptionReasonBuiltInMicMuted
+        The audio session was interrupted due to the built-in mic being muted e.g. due to an iPad's Smart Folio being closed.
+
+ */
+typedef NS_ENUM(NSUInteger, AVAudioSessionInterruptionReason) {
+    AVAudioSessionInterruptionReasonDefault         = 0,
+    AVAudioSessionInterruptionReasonAppWasSuspended = 1,
+    AVAudioSessionInterruptionReasonBuiltInMicMuted = 2
+} NS_SWIFT_NAME(AVAudioSession.InterruptionReason);
+
 ///  options for use when calling setActive:withOptions:error:
 typedef NS_OPTIONS(NSUInteger, AVAudioSessionSetActiveOptions)
 {
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.apinotes /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVFAudio.apinotes
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVFAudio.apinotes	2021-01-29 03:09:03.000000000 -0500
@@ -0,0 +1,224 @@
+---
+Name: AVFAudio
+Classes:
+- Name: AVAudioSession
+  Methods:
+  # AVAudioSession setActive
+  - Selector: 'setActive:error:'
+    MethodKind: Instance
+    Availability: nonswift
+  - Selector: 'setActive:withOptions:error:'
+    SwiftName: setActive(_:options:)
+    MethodKind: Instance
+  # AVAudioSession setCategory
+  - Selector: 'setCategory:error:'
+    SwiftName: setCategory(_:)
+    MethodKind: Instance
+  - Selector: 'setCategory:withOptions:error:'
+    SwiftName: setCategory(_:options:)
+    MethodKind: Instance
+  - Selector: 'setCategory:mode:options:error:'
+    SwiftName: setCategory(_:mode:options:)
+    MethodKind: Instance
+  - Selector: 'setCategory:mode:routeSharingPolicy:options:error:'
+    SwiftName: setCategory(_:mode:policy:options:)
+    MethodKind: Instance
+
+Tags:
+- Name: AVAudioSessionCategoryOptions
+  SwiftName: AVAudioSession.CategoryOptions
+- Name: AVAudioSessionInterruptionOptions
+  SwiftName: AVAudioSession.InterruptionOptions
+- Name: AVAudioSessionInterruptionType
+  SwiftName: AVAudioSession.InterruptionType
+- Name: AVAudioSessionIOType
+  SwiftName: AVAudioSession.IOType
+- Name: AVAudioSessionPortOverride
+  SwiftName: AVAudioSession.PortOverride
+- Name: AVAudioSessionRecordPermission
+  SwiftName: AVAudioSession.RecordPermission
+- Name: AVAudioSessionRouteChangeReason
+  SwiftName: AVAudioSession.RouteChangeReason
+- Name: AVAudioSessionRouteSharingPolicy
+  SwiftName: AVAudioSession.RouteSharingPolicy
+- Name: AVAudioSessionPromptStyle
+  SwiftName: AVAudioSession.PromptStyle
+- Name: AVAudioSessionSetActiveOptions
+  SwiftName: AVAudioSession.SetActiveOptions
+- Name: AVAudioSessionSilenceSecondaryAudioHintType
+  SwiftName: AVAudioSession.SilenceSecondaryAudioHintType
+
+Typedefs:
+- Name: AVAudioSessionCategory
+  SwiftName: AVAudioSession.Category
+- Name: AVAudioSessionLocation
+  SwiftName: AVAudioSession.Location
+- Name: AVAudioSessionMode
+  SwiftName: AVAudioSession.Mode
+- Name: AVAudioSessionOrientation
+  SwiftName: AVAudioSession.Orientation
+- Name: AVAudioSessionPolarPattern
+  SwiftName: AVAudioSession.PolarPattern
+- Name: AVAudioSessionPort
+  SwiftName: AVAudioSession.Port
+
+Globals:
+- Name: AVAudioSessionInterruptionNotification
+  SwiftName: AVAudioSession.interruptionNotification
+- Name: AVAudioSessionMediaServicesWereLostNotification
+  SwiftName: AVAudioSession.mediaServicesWereLostNotification
+- Name: AVAudioSessionRouteChangeNotification
+  SwiftName: AVAudioSession.routeChangeNotification
+- Name: AVAudioSessionSilenceSecondaryAudioHintNotification
+  SwiftName: AVAudioSession.silenceSecondaryAudioHintNotification
+- Name: AVAudioSessionMediaServicesWereResetNotification
+  SwiftName: AVAudioSession.mediaServicesWereResetNotification
+
+SwiftVersions:
+- Version: 3
+  Classes:
+  - Name: AVAudioEngine
+    Properties:
+    - Name: inputNode
+      PropertyKind: Instance
+      Nullability: O
+  - Name: AVAudioChannelLayout
+    Methods:
+    - Selector: 'initWithLayoutTag:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+  - Name: AVAudioConverter
+    Methods:
+    - Selector: 'initFromFormat:toFormat:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+    Properties:
+    - Name: sampleRateConverterAlgorithm	
+      PropertyKind: Instance
+      Nullability: N
+  - Name: AVAudioFormat
+    Methods:
+    - Selector: 'initWithStreamDescription:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+    - Selector: 'initWithStreamDescription:channelLayout:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+      Nullability: [ N, O ]
+    - Selector: 'initStandardFormatWithSampleRate:channels:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+    - Selector: 'initWithCommonFormat:sampleRate:channels:interleaved:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+    - Selector: 'initWithSettings:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+  - Name: AVAudioNode
+    Methods:
+    - Selector: 'nameForInputBus:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+    - Selector: 'nameForOutputBus:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+  - Name: AVAudioPCMBuffer
+    Methods:
+    - Selector: 'initWithPCMFormat:frameCapacity:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+  - Name: AVAudioTime
+    Methods:
+    - Selector: 'extrapolateTimeFromAnchor:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+  Tags:
+  - Name: AVAudioSessionRecordPermission
+    EnumKind: NSOptions
+  Typedefs:
+  - Name: AVAudioTimePitchAlgorithm
+    SwiftWrapper: none
+
+- Version: 4
+  Classes:
+  - Name: AVAudioSession
+    Methods:
+    # AVAudioSession setActive
+    - Selector: 'setActive:error:'
+      SwiftName: setActive(_:)
+      MethodKind: Instance
+    - Selector: 'setActive:withOptions:error:'
+      SwiftName: setActive(_:with:)
+      MethodKind: Instance
+    # AVAudioSession setCategory
+    - Selector: 'setCategory:error:'
+      SwiftName: setCategory(_:)
+      MethodKind: Instance
+    - Selector: 'setCategory:withOptions:error:'
+      SwiftName: setCategory(_:with:)
+      MethodKind: Instance
+    - Selector: 'setCategory:mode:options:error:'
+      SwiftName: setCategory(_:mode:options:)
+      MethodKind: Instance
+    - Selector: 'setCategory:mode:routeSharingPolicy:options:error:'
+      SwiftName: setCategory(_:mode:routeSharingPolicy:options:)
+      MethodKind: Instance
+    Properties:
+    - Name: recordPermission
+      PropertyKind: Instance
+      SwiftImportAsAccessors: true
+  Tags:
+# AVAudioSession Options and Enums
+  - Name: AVAudioSessionCategoryOptions
+    SwiftName: AVAudioSessionCategoryOptions
+  - Name: AVAudioSessionInterruptionOptions
+    SwiftName: AVAudioSessionInterruptionOptions
+  - Name: AVAudioSessionInterruptionType
+    SwiftName: AVAudioSessionInterruptionType
+  - Name: AVAudioSessionIOType
+    SwiftName: AVAudioSessionIOType
+  - Name: AVAudioSessionPortOverride
+    SwiftName: AVAudioSessionPortOverride
+  - Name: AVAudioSessionRecordPermission
+    SwiftName: AVAudioSessionRecordPermission
+  - Name: AVAudioSessionRouteChangeReason
+    SwiftName: AVAudioSessionRouteChangeReason
+  - Name: AVAudioSessionRouteSharingPolicy
+    SwiftName: AVAudioSessionRouteSharingPolicy
+  - Name: AVAudioSessionSetActiveOptions
+    SwiftName: AVAudioSessionSetActiveOptions
+  - Name: AVAudioSessionSilenceSecondaryAudioHintType
+    SwiftName: AVAudioSessionSilenceSecondaryAudioHintType
+  Typedefs:
+  # AVAudioSession String Enums
+  - Name: AVAudioSessionCategory
+    SwiftName: AVAudioSessionCategory
+    SwiftWrapper: none
+  - Name: AVAudioSessionLocation
+    SwiftName: AVAudioSessionLocation
+    SwiftWrapper: none
+  - Name: AVAudioSessionMode
+    SwiftName: AVAudioSessionMode
+    SwiftWrapper: none
+  - Name: AVAudioSessionOrientation
+    SwiftName: AVAudioSessionOrientation
+    SwiftWrapper: none
+  - Name: AVAudioSessionPolarPattern
+    SwiftName: AVAudioSessionPolarPattern
+    SwiftWrapper: none
+  - Name: AVAudioSessionPort
+    SwiftName: AVAudioSessionPort
+    SwiftWrapper: none
+  Globals:
+  # AVAudioSession
+  - Name: AVAudioSessionInterruptionNotification
+    SwiftName: AVAudioSessionInterruption
+  - Name: AVAudioSessionMediaServicesWereLostNotification
+    SwiftName: AVAudioSessionMediaServicesWereLost
+  - Name: AVAudioSessionMediaServicesWereResetNotification
+    SwiftName: AVAudioSessionMediaServicesWereReset
+  - Name: AVAudioSessionRouteChangeNotification
+    SwiftName: AVAudioSessionRouteChange
+  - Name: AVAudioSessionSilenceSecondaryAudioHintNotification
+    SwiftName: AVAudioSessionSilenceSecondaryAudioHint
+

```