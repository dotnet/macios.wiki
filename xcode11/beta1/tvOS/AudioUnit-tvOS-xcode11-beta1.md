#AudioUnit.framework

``` diff
diff -ruN /tmp/64254-22290/AudioUnit.framework/Headers/AudioCodec.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioCodec.h
--- /tmp/64254-22290/AudioUnit.framework/Headers/AudioCodec.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioCodec.h	2019-06-01 22:38:35.000000000 -0700
@@ -0,0 +1 @@
+#include <AudioToolbox/AudioCodec.h>
diff -ruN /tmp/64254-22290/AudioUnit.framework/Headers/AudioUnit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h
--- /tmp/64254-22290/AudioUnit.framework/Headers/AudioUnit.h	2019-06-05 16:03:05.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioUnit.framework/Headers/AudioUnit.h	2019-06-01 22:38:36.000000000 -0700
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