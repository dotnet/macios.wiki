#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2017-01-14 01:16:44.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2017-01-28 03:56:06.000000000 -0500
@@ -144,7 +144,7 @@
 struct ExtendedAudioFormatInfo
 {
 	AudioStreamBasicDescription		mASBD;
-	const void*						mMagicCookie;
+	const void* __nullable			mMagicCookie;
 	UInt32							mMagicCookieSize;
 	AudioClassDescription			mClassDescription;
 };
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2017-01-13 22:38:16.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2017-01-28 04:41:38.000000000 -0500
@@ -907,9 +907,9 @@
 						The destination audio unit's input element to be used in the connection						
 */
 typedef struct AudioUnitConnection {
-	AudioUnit	sourceAudioUnit;
-	UInt32		sourceOutputNumber;
-	UInt32		destInputNumber;
+	AudioUnit __nullable	sourceAudioUnit;
+	UInt32					sourceOutputNumber;
+	UInt32					destInputNumber;
 } AudioUnitConnection;
 
 /*!

```