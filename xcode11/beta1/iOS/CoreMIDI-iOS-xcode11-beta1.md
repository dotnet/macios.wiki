#CoreMIDI.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2018-10-19 17:05:51.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2019-06-01 16:43:03.000000000 -0400
@@ -3,7 +3,7 @@
  
  	Contains:   Umbrella header for the CoreMIDI framework.
  
- 	Copyright:  (c) 2000-2015 by Apple Inc., all rights reserved.
+ 	Copyright:  (c) 2000-2018 by Apple Inc., all rights reserved.
  
  	Bugs?:  	For bug reports, consult the following page on
  				the World Wide Web:
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h	2018-10-19 17:05:51.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h	2019-05-18 20:28:39.000000000 -0400
@@ -15,11 +15,11 @@
 #ifndef __MIDINetworkSession_h__
 #define __MIDINetworkSession_h__
 
-#ifdef __OBJC__
+#if defined(__OBJC__)
 #import <CoreMIDI/MIDIServices.h>
 #import <Foundation/Foundation.h>
 
-#define MIDINETWORKSESSION_AVAILABLE API_AVAILABLE(ios(4.2)) API_UNAVAILABLE(macos, watchos, tvos)
+#define MIDINETWORKSESSION_AVAILABLE API_AVAILABLE(macos(15.0), ios(4.2)) API_UNAVAILABLE(watchos, tvos)
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -124,6 +124,6 @@
 
 NS_ASSUME_NONNULL_END
 
-#endif /* __OBJC__ */
+#endif // defined(__OBJC__)
 
 #endif /* __MIDINetworkSession_h__ */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2018-10-19 17:06:28.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2019-05-18 20:28:39.000000000 -0400
@@ -603,7 +603,7 @@
 		A setup editor may allow the user to set the names of both driver-owned and external
 		devices.
 */
-extern const CFStringRef	kMIDIPropertyName					API_AVAILABLE(macos(10.0), ios(4.2));
+extern const CFStringRef	kMIDIPropertyName					API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyManufacturer
@@ -616,7 +616,7 @@
 
 		Creators of virtual endpoints may set this property on their endpoints.
 */
-extern const CFStringRef	kMIDIPropertyManufacturer			API_AVAILABLE(macos(10.0), ios(4.2));
+extern const CFStringRef	kMIDIPropertyManufacturer			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyModel
@@ -629,7 +629,7 @@
 
 		Creators of virtual endpoints may set this property on their endpoints.
 */
-extern const CFStringRef	kMIDIPropertyModel					API_AVAILABLE(macos(10.0), ios(4.2));
+extern const CFStringRef	kMIDIPropertyModel					API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyUniqueID
@@ -640,7 +640,7 @@
 		this property on their endpoints, though doing so may fail if the chosen ID is not
 		unique.
 */
-extern const CFStringRef	kMIDIPropertyUniqueID				API_AVAILABLE(macos(10.0), ios(4.2));
+extern const CFStringRef	kMIDIPropertyUniqueID				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyDeviceID
@@ -653,7 +653,7 @@
 
 		Setup editors may allow the user to set this property on external devices.
 */
-extern const CFStringRef	kMIDIPropertyDeviceID				API_AVAILABLE(macos(10.0), ios(4.2));
+extern const CFStringRef	kMIDIPropertyDeviceID				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyReceiveChannels
@@ -669,7 +669,7 @@
 
 		Virtual destination may set this property on their endpoints.
 */
-extern const CFStringRef	kMIDIPropertyReceiveChannels		API_AVAILABLE(macos(10.0), ios(4.2));
+extern const CFStringRef	kMIDIPropertyReceiveChannels		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyTransmitChannels
@@ -679,7 +679,7 @@
 		The value is a bitmap of channels on which the object transmits: 1=ch 1, 2=ch 2, 4=ch 3
 		... 0x8000=ch 16.
 */
-extern const CFStringRef	kMIDIPropertyTransmitChannels		API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyTransmitChannels		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyMaxSysExSpeed
@@ -690,7 +690,7 @@
 		The value is the maximum rate, in bytes/second, at which sysex messages may
 		be sent reliably to this object. (The default value is 3125, as with MIDI 1.0)
 */
-extern const CFStringRef	kMIDIPropertyMaxSysExSpeed			API_AVAILABLE(macos(10.0), ios(4.2));
+extern const CFStringRef	kMIDIPropertyMaxSysExSpeed			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -712,7 +712,7 @@
 		time, it receives timestamped messages as soon as they are sent, and must do its own
 		internal scheduling of received events.
 */
-extern const CFStringRef	kMIDIPropertyAdvanceScheduleTimeMuSec	API_AVAILABLE(macos(10.0), ios(4.2));
+extern const CFStringRef	kMIDIPropertyAdvanceScheduleTimeMuSec	API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyIsEmbeddedEntity
@@ -721,7 +721,7 @@
 
 		0 if there are external MIDI connectors, 1 if not.
 */
-extern const CFStringRef	kMIDIPropertyIsEmbeddedEntity			API_AVAILABLE(macos(10.1), ios(4.2));
+extern const CFStringRef	kMIDIPropertyIsEmbeddedEntity			API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -732,7 +732,7 @@
 		1 if the endpoint broadcasts messages to all of the other endpoints in the device, 0 if
 		not.  Set by the owning driver; should not be touched by other clients.
 */
-extern const CFStringRef	kMIDIPropertyIsBroadcast				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyIsBroadcast				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertySingleRealtimeEntity
@@ -747,7 +747,7 @@
 		entity on which incoming realtime messages from the device will appear to have
 		originated from.
 */
-extern const CFStringRef	kMIDIPropertySingleRealtimeEntity		API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertySingleRealtimeEntity		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyConnectionUniqueID
@@ -768,7 +768,7 @@
 		signifies a MIDI Thru connection to another external device/entity/endpoint (again,
 		it is strongly recommended that it be an endpoint).
 */
-extern const CFStringRef	kMIDIPropertyConnectionUniqueID			API_AVAILABLE(macos(10.1), ios(4.2));
+extern const CFStringRef	kMIDIPropertyConnectionUniqueID			API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -780,7 +780,7 @@
 		the device; should not be touched by other clients. Property is inherited from the
 		device by its entities and endpoints.
 */
-extern const CFStringRef	kMIDIPropertyOffline					API_AVAILABLE(macos(10.1), ios(4.2));
+extern const CFStringRef	kMIDIPropertyOffline					API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyPrivate
@@ -791,7 +791,7 @@
 		but they will still appear in the API; only affects whether the owned endpoints are
 		hidden.
 */
-extern const CFStringRef	kMIDIPropertyPrivate					API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyPrivate					API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyDriverOwner
@@ -802,7 +802,7 @@
 		not be touched by other clients. Property is inherited from the device by its entities
 		and endpoints.
 */
-extern const CFStringRef	kMIDIPropertyDriverOwner				API_AVAILABLE(macos(10.1), ios(4.2));
+extern const CFStringRef	kMIDIPropertyDriverOwner				API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyFactoryPatchNameFile
@@ -836,7 +836,7 @@
 
 		This specifies the device's current patch, note and control name values using the
 		MIDINameDocument XML format.  This specification requires the use of higher-level,
-		OS-specific constructs outside of the specification, to fully define the current names
+		OS-specific constructs outside of the specification to fully define the current names
 		for a device.
 
 		The MIDINameConfiguration property is implementated as a CFDictionary:
@@ -861,10 +861,42 @@
 		key "currentDeviceMode" maps to a CFStringRef containing the name of the device's mode.
 
 		Clients setting this property must take particular care to preserve dictionary values
-		other than the ones they are interested in changing, and to properly structure the
+		other than the ones they are interested in changing and to properly structure the
 		dictionary.
 */
-extern const CFStringRef	kMIDIPropertyNameConfiguration			API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyNameConfiguration			API_DEPRECATED_WITH_REPLACEMENT("kMIDIPropertyNameConfigurationDictionary", macos(10.2, 10.15), ios(4.2, 13.0), tvos(12.0, 13.0));
+
+/*!
+    @constant        kMIDIPropertyNameConfigurationDictionary
+    @discussion
+        device/entity/endpoint property, CFDictionary
+
+        This specifies the device's current patch, note and control name values using the
+        MIDINameDocument XML format.  This specification requires the use of higher-level,
+        OS-specific constructs outside of the specification to fully define the current names
+        for a device.
+
+        The MIDINameConfiguration property is implementated as a CFDictionary:
+
+        key "masterDocumentPath" maps to a CFStringRef containing the filesystem path to the device's
+        master name document.
+
+        key "banks" maps to a CFDictionaryRef.  This dictionary's keys are CFStringRef names of
+        patchBank elements in the master document, and its values are each a CFDictionaryRef:
+        key "file" maps to a CFDataRef containing URL bookmark data to a document containing
+        patches that override those in the master document, and key "patchNameList" maps to a
+        CFStringRef which is the name of the patchNameList element in the overriding document.
+
+        key "currentChannelNameSets" maps to a 16-element CFArrayRef, each element of which is a
+        CFStringRef of the name of the current mode for each of the 16 MIDI channels.
+
+        key "currentDeviceMode" maps to a CFStringRef containing the name of the device's mode.
+
+        Clients setting this property must take particular care to preserve dictionary values
+        other than the ones they are interested in changing and to properly structure the
+        dictionary.
+*/
+extern const CFStringRef    kMIDIPropertyNameConfigurationDictionary            API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 /*!
 	@constant		kMIDIPropertyImage
@@ -878,7 +910,7 @@
 
 		A studio setup editor should allow the user to choose icons for external devices.
 */
-extern const CFStringRef	kMIDIPropertyImage						API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyImage						API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyDriverVersion
@@ -887,7 +919,7 @@
 		driver (only for driver- owned devices).  Drivers need not set this property;
 		applications should not write to it.
 */
-extern const CFStringRef	kMIDIPropertyDriverVersion				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyDriverVersion				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertySupportsGeneralMIDI
@@ -895,7 +927,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity implements
 		the General MIDI specification.
 */
-extern const CFStringRef	kMIDIPropertySupportsGeneralMIDI		API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertySupportsGeneralMIDI		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertySupportsMMC
@@ -903,7 +935,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity implements
 		the MIDI Machine Control portion of the MIDI specification.
 */
-extern const CFStringRef	kMIDIPropertySupportsMMC				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertySupportsMMC				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyCanRoute
@@ -912,7 +944,7 @@
 		MIDI messages to or from other external MIDI devices (as with MIDI patch bays). This
 		should NOT be set on devices which are controlled by drivers.
 */
-extern const CFStringRef	kMIDIPropertyCanRoute					API_AVAILABLE(macos(10.0), ios(4.2));
+extern const CFStringRef	kMIDIPropertyCanRoute					API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyReceivesClock
@@ -920,7 +952,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity  responds
 		to MIDI beat clock messages.
 */
-extern const CFStringRef	kMIDIPropertyReceivesClock				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyReceivesClock				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyReceivesMTC
@@ -928,7 +960,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI Time Code messages.
 */
-extern const CFStringRef	kMIDIPropertyReceivesMTC				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyReceivesMTC				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyReceivesNotes
@@ -936,7 +968,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI Note On messages.
 */
-extern const CFStringRef	kMIDIPropertyReceivesNotes				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyReceivesNotes				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyReceivesProgramChanges
@@ -944,7 +976,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI program change messages.
 */
-extern const CFStringRef	kMIDIPropertyReceivesProgramChanges		API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyReceivesProgramChanges		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyReceivesBankSelectMSB
@@ -952,7 +984,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI bank select MSB messages (control 0).
 */
-extern const CFStringRef	kMIDIPropertyReceivesBankSelectMSB		API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyReceivesBankSelectMSB		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyReceivesBankSelectLSB
@@ -960,7 +992,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI bank select LSB messages (control 32).
 */
-extern const CFStringRef	kMIDIPropertyReceivesBankSelectLSB		API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyReceivesBankSelectLSB		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyTransmitsClock
@@ -968,7 +1000,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI beat clock messages.
 */
-extern const CFStringRef	kMIDIPropertyTransmitsClock				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyTransmitsClock				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyTransmitsMTC
@@ -976,7 +1008,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI Time Code messages.
 */
-extern const CFStringRef	kMIDIPropertyTransmitsMTC				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyTransmitsMTC				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyTransmitsNotes
@@ -984,7 +1016,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI note messages.
 */
-extern const CFStringRef	kMIDIPropertyTransmitsNotes				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyTransmitsNotes				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyTransmitsProgramChanges
@@ -992,7 +1024,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI program change messages.
 */
-extern const CFStringRef	kMIDIPropertyTransmitsProgramChanges	API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyTransmitsProgramChanges	API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyTransmitsBankSelectMSB
@@ -1000,7 +1032,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI bank select MSB messages (control 0).
 */
-extern const CFStringRef	kMIDIPropertyTransmitsBankSelectMSB		API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyTransmitsBankSelectMSB		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyTransmitsBankSelectLSB
@@ -1008,7 +1040,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI bank select LSB messages (control 32).
 */
-extern const CFStringRef	kMIDIPropertyTransmitsBankSelectLSB		API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyTransmitsBankSelectLSB		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyPanDisruptsStereo
@@ -1017,7 +1049,7 @@
 		10), when sent to the device or entity, cause undesirable effects when playing stereo
 		sounds (e.g. converting the signal to mono).
 */
-extern const CFStringRef	kMIDIPropertyPanDisruptsStereo			API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyPanDisruptsStereo			API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyIsSampler
@@ -1025,7 +1057,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity plays
 		audio samples in response to MIDI note messages.
 */
-extern const CFStringRef	kMIDIPropertyIsSampler					API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyIsSampler					API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyIsDrumMachine
@@ -1033,7 +1065,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity's sound
 		presets tend to be collections of non-transposable samples (e.g. drum kits).
 */
-extern const CFStringRef	kMIDIPropertyIsDrumMachine				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyIsDrumMachine				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyIsMixer
@@ -1041,7 +1073,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity mixes
 		external audio signals, controlled by MIDI messages.
 */
-extern const CFStringRef	kMIDIPropertyIsMixer					API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyIsMixer					API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyIsEffectUnit
@@ -1049,7 +1081,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity is
 		primarily a MIDI-controlled audio effect unit (i.e. does not generate sound on its own).
 */
-extern const CFStringRef	kMIDIPropertyIsEffectUnit				API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyIsEffectUnit				API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyMaxReceiveChannels
@@ -1060,7 +1092,7 @@
 		(fully multitimbral devices). Other values are possible, for example devices which are
 		multi-timbral but have fewer than 16 "parts".
 */
-extern const CFStringRef	kMIDIPropertyMaxReceiveChannels			API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyMaxReceiveChannels			API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyMaxTransmitChannels
@@ -1069,7 +1101,7 @@
 		which a device may simultaneously transmit MIDI Channel Messages. Common values are 0, 1
 		and 16.
 */
-extern const CFStringRef	kMIDIPropertyMaxTransmitChannels		API_AVAILABLE(macos(10.2), ios(4.2));
+extern const CFStringRef	kMIDIPropertyMaxTransmitChannels		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyDriverDeviceEditorApp
@@ -1078,7 +1110,7 @@
 		configure this driver-owned devices. Drivers may set this property on their owned
 		devices. Applications must not write to it.
 */
-extern const CFStringRef	kMIDIPropertyDriverDeviceEditorApp		API_AVAILABLE(macos(10.3), ios(4.2));
+extern const CFStringRef	kMIDIPropertyDriverDeviceEditorApp		API_AVAILABLE(macos(10.3), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertySupportsShowControl
@@ -1086,7 +1118,7 @@
 		device/entity property, integer (0/1). Indicates whether the device implements the MIDI
 		Show Control specification.
 */
-extern const CFStringRef	kMIDIPropertySupportsShowControl		API_AVAILABLE(macos(10.4), ios(4.2));
+extern const CFStringRef	kMIDIPropertySupportsShowControl		API_AVAILABLE(macos(10.4), ios(4.2), tvos(12.0));
 
 /*!
 	@constant		kMIDIPropertyDisplayName
@@ -1098,7 +1130,7 @@
 
 		For objects other than endpoints, the display name is the same as the name.
 */
-extern const CFStringRef	kMIDIPropertyDisplayName				API_AVAILABLE(macos(10.4), ios(4.2));
+extern const CFStringRef	kMIDIPropertyDisplayName				API_AVAILABLE(macos(10.4), ios(4.2), tvos(12.0));
 
 //==================================================================================================
 #pragma mark	Clients
@@ -1131,7 +1163,7 @@
 MIDIClientCreate(	CFStringRef					name,
 					MIDINotifyProc __nullable	notifyProc,
 					void * __nullable			notifyRefCon,
-					MIDIClientRef *				outClient )				API_AVAILABLE(macos(10.0), ios(4.2));
+					MIDIClientRef *				outClient )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIClientCreateWithBlock
@@ -1155,7 +1187,7 @@
 MIDIClientCreateWithBlock(
 					CFStringRef					name,
 					MIDIClientRef *				outClient,
-					MIDINotifyBlock __nullable	notifyBlock )			API_AVAILABLE(macos(10.11), ios(9.0));
+					MIDINotifyBlock __nullable	notifyBlock )			API_AVAILABLE(macos(10.11), ios(9.0), tvos(12.0));
 
 
 /*!
@@ -1172,7 +1204,7 @@
 		dispose all MIDIClients when an application terminates.
 */
 extern OSStatus
-MIDIClientDispose(	MIDIClientRef client )					API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIClientDispose(	MIDIClientRef client )					API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 //==================================================================================================
 #pragma mark	Ports
@@ -1211,7 +1243,7 @@
 						CFStringRef			portName,
 						MIDIReadProc		readProc,
 						void * __nullable	refCon,
-						MIDIPortRef * 		outPort )			API_AVAILABLE(macos(10.0), ios(4.2));
+						MIDIPortRef * 		outPort )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIInputPortCreateWithBlock
@@ -1241,7 +1273,7 @@
 MIDIInputPortCreateWithBlock(	MIDIClientRef	client,
 								CFStringRef		portName,
 								MIDIPortRef *	outPort,
-								MIDIReadBlock	readBlock )	API_AVAILABLE(macos(10.11), ios(9.0));
+								MIDIReadBlock	readBlock )	API_AVAILABLE(macos(10.11), ios(9.0), tvos(12.0));
 
 
 /*!
@@ -1270,7 +1302,7 @@
 extern OSStatus
 MIDIOutputPortCreate(	MIDIClientRef	client, 
 						CFStringRef		portName,
-						MIDIPortRef *	outPort )			API_AVAILABLE(macos(10.0), ios(4.2));
+						MIDIPortRef *	outPort )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIPortDispose
@@ -1287,7 +1319,7 @@
 		client's ports are automatically disposed at that time.
 */
 extern OSStatus
-MIDIPortDispose(	MIDIPortRef port )						API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIPortDispose(	MIDIPortRef port )						API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -1310,7 +1342,7 @@
 extern OSStatus
 MIDIPortConnectSource(	MIDIPortRef		port, 
 						MIDIEndpointRef	source, 
-						void * __nullable			connRefCon )		API_AVAILABLE(macos(10.0), ios(4.2));
+						void * __nullable			connRefCon )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -1330,7 +1362,7 @@
 */
 extern OSStatus
 MIDIPortDisconnectSource(	MIDIPortRef		port, 
-							MIDIEndpointRef	source )		API_AVAILABLE(macos(10.0), ios(4.2));
+							MIDIEndpointRef	source )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 //==================================================================================================
@@ -1348,7 +1380,7 @@
 					occurred.
 */
 extern ItemCount
-MIDIGetNumberOfDevices(void)								API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIGetNumberOfDevices(void)								API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -1378,7 +1410,7 @@
 		entities to locate endpoints.
 */
 extern MIDIDeviceRef
-MIDIGetDevice(	ItemCount deviceIndex0 )					API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIGetDevice(	ItemCount deviceIndex0 )					API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIDeviceGetNumberOfEntities
@@ -1392,7 +1424,7 @@
 					error occurred.
 */
 extern ItemCount 
-MIDIDeviceGetNumberOfEntities(	MIDIDeviceRef device )		API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIDeviceGetNumberOfEntities(	MIDIDeviceRef device )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIDeviceGetEntity
@@ -1409,7 +1441,7 @@
 */
 extern MIDIEntityRef
 MIDIDeviceGetEntity(	MIDIDeviceRef	device,
-						ItemCount		entityIndex0 )		API_AVAILABLE(macos(10.0), ios(4.2));
+						ItemCount		entityIndex0 )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 //==================================================================================================
 #pragma mark	Entities
@@ -1429,7 +1461,7 @@
 					error occurred.
 */
 extern ItemCount
-MIDIEntityGetNumberOfSources(	MIDIEntityRef entity )		API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIEntityGetNumberOfSources(	MIDIEntityRef entity )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIEntityGetSource
@@ -1446,7 +1478,7 @@
 */
 extern MIDIEndpointRef
 MIDIEntityGetSource(	MIDIEntityRef entity, 
-						ItemCount sourceIndex0 )			API_AVAILABLE(macos(10.0), ios(4.2));
+						ItemCount sourceIndex0 )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIEntityGetNumberOfDestinations
@@ -1460,7 +1492,7 @@
 					if an error occurred.
 */
 extern ItemCount
-MIDIEntityGetNumberOfDestinations(	MIDIEntityRef entity )	API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIEntityGetNumberOfDestinations(	MIDIEntityRef entity )	API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIEntityGetDestination
@@ -1477,7 +1509,7 @@
 */
 extern MIDIEndpointRef
 MIDIEntityGetDestination(	MIDIEntityRef	entity,
-							ItemCount		destIndex0 )	API_AVAILABLE(macos(10.0), ios(4.2));
+							ItemCount		destIndex0 )	API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIEntityGetDevice
@@ -1491,7 +1523,7 @@
 */
 extern OSStatus
 MIDIEntityGetDevice(		MIDIEntityRef		inEntity,
-							MIDIDeviceRef * __nullable		outDevice)	API_AVAILABLE(macos(10.2), ios(4.2));
+							MIDIDeviceRef * __nullable		outDevice)	API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 //==================================================================================================
 #pragma mark	Endpoints
@@ -1508,7 +1540,7 @@
 					occurred.
 */
 extern ItemCount
-MIDIGetNumberOfSources(void)								API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIGetNumberOfSources(void)								API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -1522,7 +1554,7 @@
 	@result			A reference to a source, or NULL if an error occurred.
 */
 extern MIDIEndpointRef
-MIDIGetSource(	ItemCount sourceIndex0 )					API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIGetSource(	ItemCount sourceIndex0 )					API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -1534,7 +1566,7 @@
 					occurred.
 */
 extern ItemCount
-MIDIGetNumberOfDestinations(void)							API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIGetNumberOfDestinations(void)							API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -1548,7 +1580,7 @@
 	@result			A reference to a destination, or NULL if an error occurred.
 */
 extern MIDIEndpointRef
-MIDIGetDestination(	ItemCount destIndex0 )					API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIGetDestination(	ItemCount destIndex0 )					API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIEndpointGetEntity
@@ -1565,7 +1597,7 @@
 */
 extern OSStatus
 MIDIEndpointGetEntity(		MIDIEndpointRef		inEndpoint,
-							MIDIEntityRef * __nullable		outEntity)	API_AVAILABLE(macos(10.2), ios(4.2));
+							MIDIEntityRef * __nullable		outEntity)	API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIDestinationCreate
@@ -1606,7 +1638,7 @@
 						CFStringRef  		name,
 						MIDIReadProc 		readProc,
 						void * __nullable	refCon,
-						MIDIEndpointRef *	outDest )		API_AVAILABLE(macos(10.0), ios(4.2));
+						MIDIEndpointRef *	outDest )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIDestinationCreateWithBlock
@@ -1644,7 +1676,7 @@
 MIDIDestinationCreateWithBlock(	MIDIClientRef 		client,
 								CFStringRef  		name,
 								MIDIEndpointRef * 	outDest,
-								MIDIReadBlock 		readBlock ) API_AVAILABLE(macos(10.11), ios(9.0));
+								MIDIReadBlock 		readBlock ) API_AVAILABLE(macos(10.11), ios(9.0), tvos(12.0));
 
 /*!
 	@function		MIDISourceCreate
@@ -1675,7 +1707,7 @@
 extern OSStatus
 MIDISourceCreate(	MIDIClientRef 		client, 
 					CFStringRef  		name,
-					MIDIEndpointRef * 	outSrc )			API_AVAILABLE(macos(10.0), ios(4.2));
+					MIDIEndpointRef * 	outSrc )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -1689,7 +1721,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus
-MIDIEndpointDispose(	MIDIEndpointRef endpt )				API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIEndpointDispose(	MIDIEndpointRef endpt )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 //==================================================================================================
@@ -1711,7 +1743,7 @@
 		adds them.
 */
 extern ItemCount
-MIDIGetNumberOfExternalDevices(void)						API_AVAILABLE(macos(10.1), ios(4.2));
+MIDIGetNumberOfExternalDevices(void)						API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIGetExternalDevice
@@ -1727,7 +1759,7 @@
 		Use this to enumerate the external devices in the system.
 */
 extern MIDIDeviceRef
-MIDIGetExternalDevice(	ItemCount deviceIndex0 )			API_AVAILABLE(macos(10.1), ios(4.2));
+MIDIGetExternalDevice(	ItemCount deviceIndex0 )			API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 //==================================================================================================
 #pragma mark	Objects and Properties
@@ -1754,7 +1786,7 @@
 extern OSStatus
 MIDIObjectGetIntegerProperty(	MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								SInt32 *		outValue )	API_AVAILABLE(macos(10.0), ios(4.2));
+								SInt32 *		outValue )	API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectSetIntegerProperty
@@ -1775,7 +1807,7 @@
 extern OSStatus
 MIDIObjectSetIntegerProperty(	MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								SInt32			value )		API_AVAILABLE(macos(10.0), ios(4.2));
+								SInt32			value )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectGetStringProperty
@@ -1796,7 +1828,7 @@
 extern OSStatus
 MIDIObjectGetStringProperty(	MIDIObjectRef			obj,
 								CFStringRef				propertyID,
-								CFStringRef __nullable * __nonnull str )		API_AVAILABLE(macos(10.0), ios(4.2));
+								CFStringRef __nullable * __nonnull str )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectSetStringProperty
@@ -1817,7 +1849,7 @@
 extern OSStatus
 MIDIObjectSetStringProperty(	MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								CFStringRef		str )		API_AVAILABLE(macos(10.0), ios(4.2));
+								CFStringRef		str )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectGetDataProperty
@@ -1839,7 +1871,7 @@
 extern OSStatus
 MIDIObjectGetDataProperty(		MIDIObjectRef			obj,
 								CFStringRef				propertyID,
-								CFDataRef __nullable * __nonnull outData )	API_AVAILABLE(macos(10.0), ios(4.2));
+								CFDataRef __nullable * __nonnull outData )	API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectSetDataProperty
@@ -1860,7 +1892,7 @@
 extern OSStatus
 MIDIObjectSetDataProperty(		MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								CFDataRef		data )		API_AVAILABLE(macos(10.0), ios(4.2));
+								CFDataRef		data )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectGetDictionaryProperty
@@ -1882,7 +1914,7 @@
 MIDIObjectGetDictionaryProperty(	MIDIObjectRef					obj,
 									CFStringRef						propertyID,
 									CFDictionaryRef __nullable * __nonnull outDict )
-															API_AVAILABLE(macos(10.2), ios(4.2));
+															API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectSetDictionaryProperty
@@ -1903,7 +1935,7 @@
 extern OSStatus
 MIDIObjectSetDictionaryProperty(MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								CFDictionaryRef dict )		API_AVAILABLE(macos(10.2), ios(4.2));
+								CFDictionaryRef dict )		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectGetProperties
@@ -1929,7 +1961,7 @@
 extern OSStatus
 MIDIObjectGetProperties(		MIDIObjectRef 		obj, 
 								CFPropertyListRef __nullable * __nonnull outProperties,
-								Boolean				deep )	API_AVAILABLE(macos(10.1), ios(4.2));
+								Boolean				deep )	API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectRemoveProperty
@@ -1947,7 +1979,7 @@
 extern OSStatus
 MIDIObjectRemoveProperty(		MIDIObjectRef 		obj, 
 								CFStringRef			propertyID )
-															API_AVAILABLE(macos(10.2), ios(4.2));
+															API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectFindByUniqueID
@@ -1976,7 +2008,7 @@
 							MIDIObjectRef * __nullable outObject,
 							MIDIObjectType * __nullable outObjectType)
 							
-															API_AVAILABLE(macos(10.2), ios(4.2));
+															API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 //==================================================================================================
 #pragma mark	MIDI I/O
@@ -2004,7 +2036,7 @@
 extern OSStatus
 MIDISend(	MIDIPortRef 			port, 
 			MIDIEndpointRef 		dest, 
-			const MIDIPacketList *	pktlist )				API_AVAILABLE(macos(10.0), ios(4.2));
+			const MIDIPacketList *	pktlist )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 				
 /*!
 	@function		MIDISendSysex
@@ -2019,7 +2051,7 @@
 		request->data must point to a single MIDI system-exclusive message, or portion thereof.
 */
 extern OSStatus 
-MIDISendSysex(	MIDISysexSendRequest *request )				API_AVAILABLE(macos(10.0), ios(4.2));
+MIDISendSysex(	MIDISysexSendRequest *request )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIReceived
@@ -2044,7 +2076,7 @@
 */
 extern OSStatus 
 MIDIReceived(	MIDIEndpointRef			src, 
-				const MIDIPacketList * 	pktlist )			API_AVAILABLE(macos(10.0), ios(4.2));
+				const MIDIPacketList * 	pktlist )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIFlushOutput
@@ -2061,7 +2093,7 @@
 		scheduled for future delivery.
 */
 extern OSStatus
-MIDIFlushOutput(	MIDIEndpointRef		dest )				API_AVAILABLE(macos(10.1), ios(4.2));
+MIDIFlushOutput(	MIDIEndpointRef		dest )				API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIRestart
@@ -2074,7 +2106,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus
-MIDIRestart(void)											API_AVAILABLE(macos(10.1), ios(4.2));
+MIDIRestart(void)											API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 
 
@@ -2126,7 +2158,7 @@
 	@result			A pointer to the first MIDIPacket in the packet list.
 */
 extern MIDIPacket *
-MIDIPacketListInit(	MIDIPacketList *pktlist )				API_AVAILABLE(macos(10.0), ios(4.2));
+MIDIPacketListInit(	MIDIPacketList *pktlist )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
@@ -2163,7 +2195,7 @@
 					MIDIPacket *		curPacket,
 					MIDITimeStamp		time,
 					ByteCount			nData,
-					const Byte *		data)			API_AVAILABLE(macos(10.0), ios(4.2));
+					const Byte *		data)			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 #ifdef __cplusplus

```