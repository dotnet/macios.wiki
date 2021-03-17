#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/10894
``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2021-01-08 12:22:06.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2021-01-28 15:08:55.000000000 -0500
@@ -240,7 +240,8 @@
 */
 typedef CF_OPTIONS(UInt32, AudioComponentInstantiationOptions) {
     kAudioComponentInstantiation_LoadOutOfProcess   CF_ENUM_AVAILABLE(10_11,  9_0) = 1,
-    kAudioComponentInstantiation_LoadInProcess      CF_ENUM_AVAILABLE(10_11,  NA)  = 2
+    kAudioComponentInstantiation_LoadInProcess      CF_ENUM_AVAILABLE(10_11,  NA)  = 2,
+    kAudioComponentInstantiation_LoadedRemotely     API_UNAVAILABLE(macos)    = 1u << 31,
 };
 
 
@@ -675,6 +676,17 @@
 */
 #define kAudioComponentValidationParameter_ForceValidation		 "ForceValidation"
 
+/*!
+	 @define	 kAudioComponentValidationParameter_LoadOutOfProcess
+	 @discussion
+		This is a bool that can be used when validating Audio Units and it specifies that the
+		Audio Unit should be loaded out-of-process during validation.
+		Under normal circumstances, the validation result should not be influenced by how
+		the Audio Unit is loaded (in- or out-of-process). This option allows a host
+		that plans on loading the Audio Unit out-of-process to make sure that it passes the
+		validation checks in this mode of operation.
+*/
+#define kAudioComponentValidationParameter_LoadOutOfProcess		 "LoadOutOfProcess"
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2020-11-30 07:30:41.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2021-01-29 12:51:53.000000000 -0500
@@ -775,6 +775,14 @@
 						when the render context changes. Audio Unit hosts must not attempt to
 						interact with the AudioUnit through this block; it is for the exclusive use
 						of the OS.
+
+	@constant		kAudioUnitProperty_LoadedOutOfProcess
+						Scope:			Global
+						Value Type:		UInt32
+						Access:			read-only
+						
+						Indicates whether an audio unit is loaded out-of-process, which might happen
+						at the request of the host or when loading in-process is not possible.
 */
 CF_ENUM(AudioUnitPropertyID)
 {
@@ -823,6 +831,7 @@
 	kAudioUnitProperty_RenderContextObserver
 		__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads")
 													= 60,
+	kAudioUnitProperty_LoadedOutOfProcess			= 62,
 #if !TARGET_OS_IPHONE
 	kAudioUnitProperty_FastDispatch					= 5,
 	kAudioUnitProperty_SetExternalBuffer			= 15,

```