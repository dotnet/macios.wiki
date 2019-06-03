#AudioUnit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AUComponent.r /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AUComponent.r
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AUComponent.r	2018-09-26 21:21:13.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AUComponent.r	2019-05-23 00:32:58.000000000 -0400
@@ -3,7 +3,7 @@
  
 	Contains:   AudioUnit Interfaces
   
-	Copyright:  � 2002-2008 by Apple, Inc., all rights reserved.
+	Copyright:  � 2002-2008 by Apple, Inc., all rights reserved.
  
 	Bugs?:		For bug reports, consult the following page on
                 the World Wide Web:
@@ -64,6 +64,7 @@
 #define kAudioUnitSubType_Distortion			'dist'
 #define kAudioUnitSubType_RogerBeep				'rogr'
 #define kAudioUnitSubType_NBandEQ               'nbeq'
+#define kAudioUnitSubType_Reverb2               'rvb2'
 
 #define kAudioUnitType_Mixer					'aumx'
 #define kAudioUnitSubType_StereoMixer			'smxr'
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h	2018-09-26 21:22:27.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h	2019-05-23 00:33:04.000000000 -0400
@@ -1 +1,25 @@
-#include <AudioToolbox/AudioUnit.h>
+// Umbrella header for AudioUnit.framework
+// Deprecated: Use AudioToolbox
+
+#ifndef AudioUnit_AudioUnit_h
+#define AudioUnit_AudioUnit_h
+
+#ifndef AUDIO_UNIT_VERSION
+#define AUDIO_UNIT_VERSION 1070
+#endif
+
+#include <AudioUnit/AUComponent.h>
+#include <AudioUnit/AudioCodec.h>
+#include <AudioUnit/AudioComponent.h>
+#include <AudioUnit/AudioOutputUnit.h>
+#include <AudioUnit/AudioUnitParameters.h>
+#include <AudioUnit/AudioUnitProperties.h>
+#include <AudioUnit/MusicDevice.h>
+
+#ifdef __OBJC2__
+#include <AudioUnit/AUAudioUnit.h>
+#include <AudioUnit/AUAudioUnitImplementation.h>
+#include <AudioUnit/AUParameters.h>
+#endif // __OBJC2__
+
+#endif // AudioUnit_AudioUnit_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.r /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.r
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.r	2018-09-26 21:21:13.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.r	2019-05-23 00:32:58.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   AudioUnit Interfaces
   
-     Copyright:  � 2000-2008 by Apple, Inc., all rights reserved.
+     Copyright:  � 2000-2008 by Apple, Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -15,13 +15,8 @@
 #ifndef __AUDIOUNIT_R__
 #define __AUDIOUNIT_R__
 
-#ifndef __COREAUDIO_USE_FLAT_INCLUDES__
-	#include <AudioUnit/AUComponent.r>
-	#include <AudioUnit/AudioUnitCarbonView.r>
-#else
-	#include "AUComponent.r"
-	#include "AudioUnitCarbonView.r"
-#endif
+#include "AUComponent.r"
+#include "AudioUnitCarbonView.r"
 
 #endif /* __AUDIOUNIT_R__ */
 

```