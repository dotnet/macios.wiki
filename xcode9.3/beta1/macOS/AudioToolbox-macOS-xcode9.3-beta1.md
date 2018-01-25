#AudioToolbox.framework
## Alex

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2017-08-08 21:29:08.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-01-12 21:54:53.000000000 -0500
@@ -683,7 +683,9 @@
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
@@ -708,7 +710,8 @@
     kAudioUnitErr_MIDIOutputBufferFull		= -66753,
     kAudioComponentErr_InstanceInvalidated  = -66749,
 	kAudioUnitErr_RenderTimeout				= -66745,
-	kAudioUnitErr_ExtensionNotFound			= -66744
+	kAudioUnitErr_ExtensionNotFound			= -66744,
+	kAudioUnitErr_InvalidParameterValue		= -66743,
 };
 
 

```