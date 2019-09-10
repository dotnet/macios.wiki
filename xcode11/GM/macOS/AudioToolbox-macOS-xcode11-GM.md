#AudioToolbox.framework

``` diff
diff -ruN /tmp/4000-14591/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /tmp/4000-14591/AudioToolbox.framework/Headers/AUComponent.h	2019-09-10 16:32:59.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2019-08-13 03:26:24.000000000 -0400
@@ -477,9 +477,7 @@
 	kAudioUnitSubType_Delay					= 'dely',
 	kAudioUnitSubType_SampleDelay			= 'sdly',
 	kAudioUnitSubType_NBandEQ				= 'nbeq',
-#if !TARGET_OS_MACCATALYST
     kAudioUnitSubType_Reverb2               = 'rvb2'
-#endif
 };
 
 #if !TARGET_OS_IPHONE

```