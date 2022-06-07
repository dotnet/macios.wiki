#CoreAudio.framework

``` diff
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h	2022-02-23 10:57:28.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h	2022-05-31 15:03:35.000000000 -0400
@@ -591,23 +591,27 @@
                         The transport type ID for AudioDevices connected via AVB.
     @constant       kAudioDeviceTransportTypeThunderbolt
                         The transport type ID for AudioDevices connected via Thunderbolt.
+    @constant       kAudioDeviceTransportTypeContinuityCapture
+                        The transport type ID for AudioDevices connected via the Continuity Capture
+                        feature.
 */
 CF_ENUM(UInt32)
 {
-    kAudioDeviceTransportTypeUnknown        = 0,
-    kAudioDeviceTransportTypeBuiltIn        = 'bltn',
-    kAudioDeviceTransportTypeAggregate      = 'grup',
-    kAudioDeviceTransportTypeVirtual        = 'virt',
-    kAudioDeviceTransportTypePCI            = 'pci ',
-    kAudioDeviceTransportTypeUSB            = 'usb ',
-    kAudioDeviceTransportTypeFireWire       = '1394',
-    kAudioDeviceTransportTypeBluetooth      = 'blue',
-    kAudioDeviceTransportTypeBluetoothLE    = 'blea',
-    kAudioDeviceTransportTypeHDMI           = 'hdmi',
-    kAudioDeviceTransportTypeDisplayPort    = 'dprt',
-    kAudioDeviceTransportTypeAirPlay        = 'airp',
-    kAudioDeviceTransportTypeAVB            = 'eavb',
-    kAudioDeviceTransportTypeThunderbolt    = 'thun'
+    kAudioDeviceTransportTypeUnknown            = 0,
+    kAudioDeviceTransportTypeBuiltIn            = 'bltn',
+    kAudioDeviceTransportTypeAggregate          = 'grup',
+    kAudioDeviceTransportTypeVirtual            = 'virt',
+    kAudioDeviceTransportTypePCI                = 'pci ',
+    kAudioDeviceTransportTypeUSB                = 'usb ',
+    kAudioDeviceTransportTypeFireWire           = '1394',
+    kAudioDeviceTransportTypeBluetooth          = 'blue',
+    kAudioDeviceTransportTypeBluetoothLE        = 'blea',
+    kAudioDeviceTransportTypeHDMI               = 'hdmi',
+    kAudioDeviceTransportTypeDisplayPort        = 'dprt',
+    kAudioDeviceTransportTypeAirPlay            = 'airp',
+    kAudioDeviceTransportTypeAVB                = 'eavb',
+    kAudioDeviceTransportTypeThunderbolt        = 'thun',
+    kAudioDeviceTransportTypeContinuityCapture  = 'ccap'
 };
 
 //==================================================================================================
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioServerPlugIn.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioServerPlugIn.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioServerPlugIn.h	2022-02-23 10:57:28.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioServerPlugIn.h	2022-05-31 15:03:35.000000000 -0400
@@ -434,7 +434,7 @@
                         expect between successive time stamps returned from GetZeroTimeStamp(). In
                         other words, if GetZeroTimeStamp() returned a sample time of X, the host can
                         expect that the next valid time stamp that will be returned will be X plus
-                        the value of this property.
+                        the value of this property. The minimum allowed value for this is 10923 sample frames.
     @constant       kAudioDevicePropertyClockAlgorithm
                         A UInt32 whose value indicates to the Host what smoothing algorithm to use
                         for a device's clock. The only legal values for this property are specified

```