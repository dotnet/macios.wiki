#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioSession.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioSession.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioSession.h	2017-08-15 00:40:59.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioSession.h	2018-01-10 23:11:25.000000000 -0500
@@ -5,5 +5,7 @@
 	Copyright 2016 Apple Inc. All rights reserved.
 */
 
+#if __has_include(<AVFAudio/AVAudioSession.h>)
 #import <AVFAudio/AVAudioSession.h>
+#endif
 
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h	2017-11-02 02:05:46.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h	2018-01-10 23:40:33.000000000 -0500
@@ -709,6 +709,21 @@
 
 @end
 
+@interface AVPlayer (AVPlayerVideoDecoderGPUSupport)
+
+/*!
+	@property		preferredVideoDecoderGPURegistryID
+	@abstract		Specifies a registryID associated with a GPU that should be used for video decode.
+
+	@discussion
+		By default, whenever possible, video decode will be performed on the GPU associated with the display on which the presenting CALayer is located.  Decode will be transitioned to a new GPU if appropriate when the CALayer moves to a new display.  This property overrides this default behavior, forcing decode to prefer an affinity to the GPU specified regardless of which GPU is being used to display the associated CALayer.
+
+		The GPU registryID can be obtained from the GPU MTLDevice using [MTLDevice registryID] or can be obtained from OpenGL or OpenCL.
+*/
+@property (nonatomic) uint64_t preferredVideoDecoderGPURegistryID API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios, tvos, watchos);
+
+@end
+
 @interface AVPlayer (AVPlayerDeprecated)
 
 /*!

```