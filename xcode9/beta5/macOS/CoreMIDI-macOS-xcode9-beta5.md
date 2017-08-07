#CoreMIDI.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2017-07-14 19:19:54.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2017-07-25 23:28:39.000000000 -0400
@@ -476,7 +476,7 @@
 
 	@result			The CFRunLoopRef of the server's driver I/O thread.
 */
-extern CFRunLoopRef	MIDIGetDriverIORunLoop()				__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern CFRunLoopRef	MIDIGetDriverIORunLoop(void)			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
 
 //  -----------------------------------------------------------------------------
 /*!
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2017-07-12 16:49:52.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2017-07-25 23:28:39.000000000 -0400
@@ -1344,7 +1344,7 @@
 					occurred.
 */
 extern ItemCount
-MIDIGetNumberOfDevices()									__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIGetNumberOfDevices(void)								__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
 
 
 /*!
@@ -1504,7 +1504,7 @@
 					occurred.
 */
 extern ItemCount
-MIDIGetNumberOfSources()									__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIGetNumberOfSources(void)								__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
 
 
 /*!
@@ -1530,7 +1530,7 @@
 					occurred.
 */
 extern ItemCount
-MIDIGetNumberOfDestinations()								__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIGetNumberOfDestinations(void)							__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
 
 
 /*!
@@ -1707,7 +1707,7 @@
 		adds them.
 */
 extern ItemCount
-MIDIGetNumberOfExternalDevices()							__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDIGetNumberOfExternalDevices(void)						__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
 
 /*!
 	@function		MIDIGetExternalDevice
@@ -2070,7 +2070,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus
-MIDIRestart()												__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDIRestart(void)											__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
 
 
 

```