#AudioUnit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioCodec.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioCodec.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioCodec.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioCodec.h	2019-06-01 16:43:08.000000000 -0400
@@ -0,0 +1 @@
+#include <AudioToolbox/AudioCodec.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h	2018-10-19 17:05:47.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h	2019-06-01 16:43:08.000000000 -0400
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

```