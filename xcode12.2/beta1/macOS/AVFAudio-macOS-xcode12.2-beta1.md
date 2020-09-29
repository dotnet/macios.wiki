#AVFAudio.framework

``` diff
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h	2020-09-14 12:40:12.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h	2020-09-24 13:31:11.000000000 -0400
@@ -73,9 +73,11 @@
     @discussion
        When an app wants to participate in automatic audio arbitration for the wireless headphones route, it has to begin arbitration
        specifying its arbitration session category. It provides the operating system time to arbitrate with other nearby Apple
-       devices to obtain  ownership of supported Bluetooth audio devices. Then upon completion of arbitration, the operating system
+       devices to obtain ownership of supported Bluetooth audio devices. Then upon completion of arbitration, the operating system
        will automatically determine  whether to route audio to the nearby Bluetooth device. Once arbitration completes, the application
        is free to start running audio I/O. I/O will be started upon the app request even if the -beginArbitrationWithCategory:completionHandler: fails.
+       This method should also be used whenever restarting audio I/O in order to allow the system to arbitrate for ownership of a Bluetooth
+       device that may have been taken by another nearby Apple device during the time that I/O was stopped.
     @param         category
        The category describes the general type of audio that the app plans to use.
     @param         handler

```