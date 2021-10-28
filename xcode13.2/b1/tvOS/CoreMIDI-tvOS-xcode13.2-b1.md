#CoreMIDI.framework

``` diff
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2021-09-09 16:46:18.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2021-10-22 20:33:25.000000000 -0400
@@ -227,7 +227,7 @@
 	/*!
 		@fn SendPackets
 		@discussion
-	 		Only for provisional drivers.
+	 		Only for version 3 drivers (new for macOS 12.0).
 	 
 			Send a MIDIEventList to the destination endpoint whose refCons are being passed as
 			arguments.
@@ -237,7 +237,7 @@
     /*!
 		@fn MonitorEvents
 		@discussion
-			Only for provisional drivers.
+			Only for version 3 drivers (new for macOS 12.0).
 
 			Same as Monitor but uses MIDEventList, whose protocol may vary from MIDI 1.0.
 	*/
@@ -302,9 +302,9 @@
 					See the description of the MIDIDriverInterface structure for
 					information about different versions of the MIDI driver interface.
  
-					This provisional driver interface is provided for the purpose of
-                    prototyping MIDI 2.0 driver support. This driver interface will be replaced
-                    in the future when transport specifications are defined.
+					The version 3 driver interface may be used to send MIDI 1.0 as
+					universal packets (MIDI-1UP) or as MIDI 2.0 using MIDIEventList,
+					in favor of which MIDIPacketList has been deprecated.
 */
 #define kMIDIDriverInterface3ID \
 	CFUUIDGetConstantUUIDWithBytes(NULL, 0x2F, 0xD9, 0x4D, 0x0F, 0x8C, 0x2A, 0x48, 0x2A, 0x8A, 0xD8, 0x7D, 0x9E, 0xA3, 0x81, 0xC9, 0xC1)

```