#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2017-01-16 01:38:49.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2017-01-30 04:15:51.000000000 -0500
@@ -144,7 +144,7 @@
 struct ExtendedAudioFormatInfo
 {
 	AudioStreamBasicDescription		mASBD;
-	const void*						mMagicCookie;
+	const void* __nullable			mMagicCookie;
 	UInt32							mMagicCookieSize;
 	AudioClassDescription			mClassDescription;
 };
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2017-01-16 01:38:49.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2017-01-30 04:15:51.000000000 -0500
@@ -864,9 +864,9 @@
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