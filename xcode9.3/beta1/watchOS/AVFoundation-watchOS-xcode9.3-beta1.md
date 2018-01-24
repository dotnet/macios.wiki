#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioSession.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioSession.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioSession.h	2017-08-04 23:45:32.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioSession.h	2018-01-11 11:39:29.000000000 -0500
@@ -5,5 +5,7 @@
 	Copyright 2016 Apple Inc. All rights reserved.
 */
 
+#if __has_include(<AVFAudio/AVAudioSession.h>)
 #import <AVFAudio/AVAudioSession.h>
+#endif
 

```