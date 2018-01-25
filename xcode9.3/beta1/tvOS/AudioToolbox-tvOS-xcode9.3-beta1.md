#AudioToolbox.framework
## Alex

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2017-08-05 01:47:51.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-01-10 23:31:56.000000000 -0500
@@ -781,7 +781,9 @@
 		The audio unit did not satisfy the render request in time.
 	@constant kAudioUnitErr_ExtensionNotFound
 		The specified identifier did not match any Audio Unit Extensions.
-	
+	@constant		kAudioUnitErr_InvalidParameterValue
+					The parameter value is not supported, e.g. the value specified is NaN or
+					infinite.
 */
 CF_ENUM(OSStatus) {
 	kAudioUnitErr_InvalidProperty			= -10879,
@@ -806,7 +808,8 @@
     kAudioUnitErr_MIDIOutputBufferFull		= -66753,
     kAudioComponentErr_InstanceInvalidated  = -66749,
 	kAudioUnitErr_RenderTimeout				= -66745,
-	kAudioUnitErr_ExtensionNotFound			= -66744
+	kAudioUnitErr_ExtensionNotFound			= -66744,
+	kAudioUnitErr_InvalidParameterValue		= -66743,
 };
 
 

```