#AudioToolbox.framework

``` diff
diff -ruN /tmp/9692-22193/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /tmp/9692-22193/AudioToolbox.framework/Headers/AUComponent.h	2019-09-10 16:33:59.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2019-08-13 03:26:24.000000000 -0400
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