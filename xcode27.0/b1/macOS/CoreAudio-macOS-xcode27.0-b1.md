#CoreAudio.framework
https://github.com/dotnet/macios/pull/26123

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2026-04-18 23:07:06
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2026-05-22 05:30:39
@@ -930,7 +930,7 @@
                         AudioDeviceStart has returned successfully but prior to the notification for
                         kAudioDevicePropertyIsRunning being sent.
     @constant       kAudioDevicePropertyHogMode
-                        A pid_t indicating the process that currently owns exclusive access to the
+                        A pid\_t indicating the process that currently owns exclusive access to the
                         AudioDevice or a value of -1 indicating that the device is currently
                         available to all processes. If the AudioDevice is in a non-mixable mode,
                         the HAL will automatically take hog mode on behalf of the first process to
@@ -940,7 +940,7 @@
                         current process owns exclusive access, it is released and made available to
                         all processes again. If no process has exclusive access (meaning the current
                         value is -1), this process gains ownership of exclusive access.  On return,
-                        the pid_t pointed to by inPropertyData will contain the new value of the
+                        the pid\_t pointed to by inPropertyData will contain the new value of the
                         property.
     @constant       kAudioDevicePropertyBufferFrameSize
                         A UInt32 whose value indicates the number of frames in the IO buffers.
@@ -985,13 +985,28 @@
                         serving as the main time base of the device. The caller is responsible
                         for releasing the returned CFObject.
     @constant       kAudioDevicePropertyIOThreadOSWorkgroup
-                        An os_workgroup_t that represents the thread workgroup the AudioDevice's
+                        An os\_workgroup\_t that represents the thread workgroup the AudioDevice's
                         IO thread belongs to. The caller is responsible for releasing the returned
                         object.
-	@constant		kAudioDevicePropertyProcessMute
-						A UInt32 where a non-zero value indicates that the current process's audio
-						will be zeroed out by the system. Note that this property does not apply to
-						aggregate devices, just real, physical devices.
+    @constant       kAudioDevicePropertyProcessMute
+                        A UInt32 where a non-zero value indicates that the current process's audio
+                        will be zeroed out by the system. Note that this property does not apply to
+                        aggregate devices, just real, physical devices.
+    @constant       kAudioDevicePropertyVoiceActivityDetectionEnable
+                        A UInt32 where 0 disables voice activity detection process and non-zero enables it.
+                        Voice activity detection can be used with input audio and has echo cancellation.
+                        Detection works when a process mute is used, but not with hardware mute.
+    @constant       kAudioDevicePropertyVoiceActivityDetectionState
+                        A read-only UInt32 where 0 indicates no voice currently detected and 1 indicates voice.
+                        Used in conjunction with kAudioDevicePropertyVoiceActivityDetectionEnable.
+                        A client would normally register to listen to this property for changes and then query
+                        the state rather than continuously poll the value.
+                        NOTE: If input audio is not active/running or the voice activity detection is disabled,
+                        then it is not analyzed and this will provide 0.
+    @constant       kAudioDevicePropertySuggestedReferenceDevice
+                        A Device UID CFStringRef that suggests which output device to use as a reference
+                        for echo cancellation when this input device is used with voice activity detection
+                        enabled. If not set, the system uses the system default output device.
 */
 CF_ENUM(AudioObjectPropertySelector)
 {
@@ -1010,7 +1025,10 @@
     kAudioDevicePropertyActualSampleRate                = 'asrt',
     kAudioDevicePropertyClockDevice                     = 'apcd',
     kAudioDevicePropertyIOThreadOSWorkgroup             = 'oswg',
-    kAudioDevicePropertyProcessMute						= 'appm'
+    kAudioDevicePropertyProcessMute                     = 'appm',
+    kAudioDevicePropertyVoiceActivityDetectionEnable    = 'vAd+',
+    kAudioDevicePropertyVoiceActivityDetectionState     = 'vAdS',
+    kAudioDevicePropertySuggestedReferenceDevice API_AVAILABLE(macos(27.0)) = 'eord'
 };
 
 /*!
@@ -1274,25 +1292,6 @@
                         A UInt32 where a value of 1 means that mute is enabled making the LFE on
                         that element inaudible. The property is implemented by an AudioControl
                         object that is a subclass of AudioLFEMuteControl.
-    @constant       kAudioDevicePropertyVoiceActivityDetectionEnable
-                        A UInt32 where 0 disables voice activity detection process and non-zero enables it.
-                        Voice activity detection can be used with input audio and has echo cancellation.
-                        Detection works when a process mute is used, but not with hardware mute.
-    @constant       kAudioDevicePropertyVoiceActivityDetectionState
-                        A read-only UInt32 where 0 indicates no voice currently detected and 1 indicates voice.
-                        Used in conjunction with kAudioDevicePropertyVoiceActivityDetectionEnable.
-                        A client would normally register to listen to this property for changes and then query
-                        the state rather than continuously poll the value.
-                        NOTE: If input audio is not active/runnning or the voice activity detection is disabled,
-                        then it is not analyzed and this will provide 0.
-    @constant       kAudioDevicePropertyWantsControlsRestored
-                        A UInt32 where a value of 0 indicates that the controls for the device should not be
-                        saved/restored when the device is first published. If the device doesn't implement
-                        this property, it is assumed that the settings should be saved and restored.
-    @constant       kAudioDevicePropertyWantsStreamFormatsRestored
-                        A UInt32 where a value of 0 indicates that the stream formats for the device should
-                        not be saved/restored when the device is first published. If the device doesn't
-                        implement this property, it is assumed that the settings should be saved and restored.
 */
 CF_ENUM(AudioObjectPropertySelector)
 {
@@ -1342,11 +1341,7 @@
     kAudioDevicePropertySubVolumeRangeDecibels                          = 'svd#',
     kAudioDevicePropertySubVolumeScalarToDecibels                       = 'sv2d',
     kAudioDevicePropertySubVolumeDecibelsToScalar                       = 'sd2v',
-    kAudioDevicePropertySubMute                                         = 'smut',
-    kAudioDevicePropertyVoiceActivityDetectionEnable                    = 'vAd+',
-    kAudioDevicePropertyVoiceActivityDetectionState                     = 'vAdS',
-    kAudioDevicePropertyWantsControlsRestored                           = 'resc',
-    kAudioDevicePropertyWantsStreamFormatsRestored                      = 'resf'
+    kAudioDevicePropertySubMute                                         = 'smut'
 };
 
 //==================================================================================================
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h	2026-04-18 23:07:06
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h	2026-05-22 04:19:16
@@ -1,7 +1,7 @@
 /*==================================================================================================
      File:       CoreAudio/AudioHardwareBase.h
 
-     Copyright:  (c) 1985-2011 by Apple, Inc., all rights reserved.
+     Copyright:  (c) 1985-2025 by Apple, Inc., all rights reserved.
 
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -196,7 +196,7 @@
                         The AudioObjectPropertyElement value for properties that apply to the main
                         element or to the entire scope.
     @constant       kAudioObjectPropertyElementMaster
-						The deprecated synonym for kAudioObjectPropertyElementMain
+                        The deprecated synonym for kAudioObjectPropertyElementMain
 */
 CF_ENUM(AudioObjectPropertyScope)
 {
@@ -205,7 +205,7 @@
     kAudioObjectPropertyScopeOutput         = 'outp',
     kAudioObjectPropertyScopePlayThrough    = 'ptru',
     kAudioObjectPropertyElementMain			= 0,
-    kAudioObjectPropertyElementMaster API_DEPRECATED_WITH_REPLACEMENT("kAudioObjectPropertyElementMain", macos(10.0, 12.0), ios(2.0, 15.0), watchos(1.0, 8.0), tvos(9.0, 15.0))	= kAudioObjectPropertyElementMain
+    kAudioObjectPropertyElementMaster API_DEPRECATED_WITH_REPLACEMENT("kAudioObjectPropertyElementMain", macos(10.0, 12.0), ios(2.0, 15.0), watchos(1.0, 8.0), tvos(9.0, 15.0))    = kAudioObjectPropertyElementMain
 };
 
 /*!
@@ -597,12 +597,10 @@
     @constant       kAudioDeviceTransportTypeContinuityCaptureWireless
                         The transport type ID for Continuity Capture AudioDevices connected
                         via wireless networking.
-    @constant       kAudioDeviceTransportTypeContinuityCapture
-                        The transport type ID for AudioDevices connected via the Continuity Capture
-                        feature. This constant is deprecated. Please use
-                        kAudioDeviceTransportTypeContinuityCaptureWired and
-                        kAudioDeviceTransportTypeContinuityCaptureWireless to describe Continuity
-                        Capture devices.
+    @constant       kAudioDeviceTransportTypeRemoteScreen
+                        The transport type ID for remote screen sharing devices.
+    @constant       kAudioDeviceTransportTypeRemoteStreaming
+                        The transport type ID for remote high-latency streaming devices.
 */
 CF_ENUM(UInt32)
 {
@@ -622,7 +620,8 @@
     kAudioDeviceTransportTypeThunderbolt                = 'thun',
     kAudioDeviceTransportTypeContinuityCaptureWired     = 'ccwd',
     kAudioDeviceTransportTypeContinuityCaptureWireless  = 'ccwl',
-    kAudioDeviceTransportTypeContinuityCapture          API_DEPRECATED("Please use kAudioDeviceTransportTypeContinuityCaptureWired and kAudioDeviceTransportTypeContinuityCaptureWireless to describe Continuity Capture devices.", macos(13.0, 13.0), ios(16.0, 16.0)) = 'ccap'
+    kAudioDeviceTransportTypeRemoteScreen               = 'rscr',
+    kAudioDeviceTransportTypeRemoteStreaming            = 'rstr'
 };
 
 //==================================================================================================
@@ -727,6 +726,14 @@
     @constant       kAudioDevicePropertyPreferredChannelLayout
                         An AudioChannelLayout that indicates how each channel of the AudioDevice
                         should be used.
+    @constant       kAudioDevicePropertyWantsControlsRestored
+                        A UInt32 where a value of 0 indicates that the controls for the device should not be
+                        saved/restored when the device is first published. If the device doesn't implement
+                        this property, it is assumed that the settings should be saved and restored.
+    @constant       kAudioDevicePropertyWantsStreamFormatsRestored
+                        A UInt32 where a value of 0 indicates that the stream formats for the device should
+                        not be saved/restored when the device is first published. If the device doesn't
+                        implement this property, it is assumed that the settings should be saved and restored.
 */
 CF_ENUM(AudioObjectPropertySelector)
 {
@@ -749,7 +756,9 @@
     kAudioDevicePropertyIcon                            = 'icon',
     kAudioDevicePropertyIsHidden                        = 'hidn',
     kAudioDevicePropertyPreferredChannelsForStereo      = 'dch2',
-    kAudioDevicePropertyPreferredChannelLayout          = 'srnd'
+    kAudioDevicePropertyPreferredChannelLayout          = 'srnd',
+    kAudioDevicePropertyWantsControlsRestored           = 'resc',
+    kAudioDevicePropertyWantsStreamFormatsRestored      = 'resf'
 };
 
 //==================================================================================================
@@ -877,12 +886,6 @@
 #define kAudioEndPointDeviceMainEndPointKey   "main"
 
 /*!
-    @defined        kAudioEndPointDeviceMasterEndPointKey
-    @discussion     The deprecated synonym for kAudioEndPointDeviceMainEndPointKey
-*/
-#define kAudioEndPointDeviceMasterEndPointKey   "master"
-
-/*!
     @defined        kAudioEndPointDeviceIsPrivateKey
     @discussion     The key used in a CFDictionary that describes the composition of an
                     AudioEndPointDevice. The value for this key is a CFNumber where a value of 0
@@ -1142,15 +1145,14 @@
 /*!
     @enum           AudioControl Property Selectors
     @abstract       AudioObjectPropertySelector values provided by the AudioControl class.
-    @discussion     The AudioControl class is a subclass of the AudioObject class. The class has
-                    just the global scope, kAudioObjectPropertyScopeGlobal, and only a main
-                    element.
+    @discussion     The AudioControl class is a subclass of the AudioObject class.
+                    It has the same scopes and elements as its owning device.
     @constant       kAudioControlPropertyScope
-                        An AudioServerPlugIn_PropertyScope that indicates which part of a device the
-                        control applies to.
+                        An AudioObjectPropertyScope that indicates which part of the owning device
+                        the control applies to.
     @constant       kAudioControlPropertyElement
-                        An AudioServerPlugIn_PropertyElement that indicates which element of the
-                        device the control applies to.
+                        An AudioObjectPropertyElement that indicates which element of the
+                        owning device the control applies to.
 */
 CF_ENUM(AudioObjectPropertySelector)
 {
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareDeprecated.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareDeprecated.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareDeprecated.h	2026-04-18 23:07:06
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareDeprecated.h	2026-05-22 05:30:39
@@ -465,10 +465,17 @@
                     kAudioTransportManagerPropertyTransportType
     @constant       kAudioDeviceTransportTypeAutoAggregate
                         The transport type ID for automatically generated aggregate devices.
+    @constant       kAudioDeviceTransportTypeContinuityCapture
+                        The transport type ID for AudioDevices connected via the Continuity Capture
+                        feature. This constant is deprecated. Please use
+                        kAudioDeviceTransportTypeContinuityCaptureWired and
+                        kAudioDeviceTransportTypeContinuityCaptureWireless to describe Continuity
+                        Capture devices.
 */
 CF_ENUM(UInt32)
 {
-    kAudioDeviceTransportTypeAutoAggregate  = 'fgrp'
+    kAudioDeviceTransportTypeAutoAggregate  = 'fgrp',
+    kAudioDeviceTransportTypeContinuityCapture          API_DEPRECATED("Please use kAudioDeviceTransportTypeContinuityCaptureWired and kAudioDeviceTransportTypeContinuityCaptureWireless to describe Continuity Capture devices.", macos(13.0, 13.0), ios(16.0, 16.0)) = 'ccap'
 };
 
 //==================================================================================================
@@ -1224,6 +1231,15 @@
 {
     kAudioClockSourceControlPropertyItemKind     = kAudioSelectorControlPropertyItemKind
 };
+
+//==================================================================================================
+#pragma mark AudioEndPointDevice Constants
+
+/*!
+	@defined        kAudioEndPointDeviceMasterEndPointKey
+	@discussion     The deprecated synonym for kAudioEndPointDeviceMainEndPointKey
+*/
+#define kAudioEndPointDeviceMasterEndPointKey   "master"
 
 //==================================================================================================
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioServerPlugIn.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioServerPlugIn.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioServerPlugIn.h	2026-04-18 23:07:06
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioServerPlugIn.h	2026-05-22 04:27:41
@@ -1,7 +1,7 @@
 /*==================================================================================================
      File:       CoreAudio/AudioServerPlugIn.h
 
-     Copyright:  (c) 1985-2011 by Apple Inc., all rights reserved.
+     Copyright:  (c) 1985-2025 by Apple Inc., all rights reserved.
 
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -18,9 +18,9 @@
 /*!
     @header AudioServerPlugIn
     
-    An AudioServerPlugIn is a CFPlugIn that is loaded by the host process as a driver. The plug-in
-    bundle is installed in /Library/Audio/Plug-Ins/HAL. The bundle's name has the suffix ".driver".
-    When loading the plug-in, the host looks for factories with the plug-in type,
+    An AudioServerPlugIn on macOS is a CFPlugIn that is loaded by the host process as a driver.
+    The plug-in bundle is installed in /Library/Audio/Plug-Ins/HAL. The bundle's name has the suffix
+    ".driver". When loading the plug-in, the host looks for factories with the plug-in type,
     kAudioServerPlugInTypeUUID. The plug-in provides an object that conforms to the interface,
     kAudioServerPlugInDriverInterfaceUUID.
 
@@ -236,11 +236,7 @@
     AudioTimeStamp  mCurrentTime;
     AudioTimeStamp  mInputTime;
     AudioTimeStamp  mOutputTime;
-    union
-    {
-		Float64		mMainHostTicksPerFrame;
-		Float64		mMasterHostTicksPerFrame API_DEPRECATED_WITH_REPLACEMENT("mMainHostTicksPerFrame", macos(10.0, 12.0), ios(2.0, 15.0), watchos(1.0, 8.0), tvos(9.0, 15.0));
-	};
+    Float64         mMainHostTicksPerFrame;
     Float64         mDeviceHostTicksPerFrame;
 };
 typedef struct AudioServerPlugInIOCycleInfo AudioServerPlugInIOCycleInfo;
@@ -1015,7 +1011,7 @@
                                             UInt32                                  inClientID,
                                             Float64*                                outSampleTime,
                                             UInt64*                                 outHostTime,
-                                            UInt64*                                 outSeed);
+                                            UInt64*                                 outSeed) CA_REALTIME_API;
 
     /*!
         @method         WillDoIOOperation
@@ -1081,7 +1077,7 @@
                                             UInt32                                  inClientID,
                                             UInt32                                  inOperationID,
                                             UInt32                                  inIOBufferFrameSize,
-                                            const AudioServerPlugInIOCycleInfo*     inIOCycleInfo);
+                                            const AudioServerPlugInIOCycleInfo*     inIOCycleInfo) CA_REALTIME_API;
 
     /*!
         @method         DoIOOperation
@@ -1124,7 +1120,7 @@
                                         UInt32                                  inIOBufferFrameSize,
                                         const AudioServerPlugInIOCycleInfo*     inIOCycleInfo,
                                         void* __nullable                        ioMainBuffer,
-                                        void* __nullable                        ioSecondaryBuffer);
+                                        void* __nullable                        ioSecondaryBuffer) CA_REALTIME_API;
 
     /*!
         @method         EndIOOperation
@@ -1154,7 +1150,7 @@
                                             UInt32                                  inClientID,
                                             UInt32                                  inOperationID,
                                             UInt32                                  inIOBufferFrameSize,
-                                            const AudioServerPlugInIOCycleInfo*     inIOCycleInfo);
+                                            const AudioServerPlugInIOCycleInfo*     inIOCycleInfo) CA_REALTIME_API;
 
 };
 
@@ -1163,6 +1159,28 @@
     @abstract       The UUID of the driver interface (EEA5773D-CC43-49F1-8E00-8F96E7D23B17).
 */
 #define kAudioServerPlugInDriverInterfaceUUID   CFUUIDGetConstantUUIDWithBytes(NULL, 0xEE, 0xA5, 0x77, 0x3D, 0xCC, 0x43, 0x49, 0xF1, 0x8E, 0x00, 0x8F, 0x96, 0xE7, 0xD2, 0x3B, 0x17)
+
+//==================================================================================================
+
+/*!
+    @function       AudioServerPlugInRegisterMediaDeviceExtension
+    @abstract       This is used to register an AudioServerPlugin interface to host a driver
+                    for a remote media device to be used in conjunction with
+                    SystemMediaCastingExtension.
+    @discussion     AudioServerPlugIns that are registered this way are restricted to presenting
+                    a single output audio device, which must have a transport type of
+                    kAudioDeviceTransportTypeRemoteScreen or
+                    kAudioDeviceTransportTypeRemoteStreaming. If these conditions are not met,
+                    the registration will fail with a result of kAudioHardwareIllegalOperationError.
+    @param          inPlugIn
+                        The plug-in interface that will be called by the system.
+    @param          interruptionHandler
+                        The handler that will be called when the connection to the audio server
+                        is interrupted
+    @result         An OSStatus indicating success or failure.
+*/
+extern OSStatus
+AudioServerPlugInRegisterMediaDeviceExtension(AudioServerPlugInDriverRef __nullable inPlugIn, void (^ __nullable interruptionHandler)()) API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 //==================================================================================================
 

```