#PHASE.framework
https://github.com/xamarin/xamarin-macios/pull/19104

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/PHASE.framework/Headers/PHASETypes.h /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/PHASE.framework/Headers/PHASETypes.h
--- /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/PHASE.framework/Headers/PHASETypes.h	2023-06-23 17:13:51
+++ /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/PHASE.framework/Headers/PHASETypes.h	2023-07-14 20:05:26
@@ -62,7 +62,7 @@
         Automatically select the spatialization mode based on the current output device.
     @constant PHASESpatializationModeAlwaysUseBinaural
         Always use binaural rendering, whether playing back on headphones or speakers.
-        Note that when rendering binaural over speakers, special filters are applied to achieve the expected behavior.
+        Note that when rendering binaural over built-in speakers, special filters are applied to achieve the expected behavior.
     @constant PHASESpatializationModeAlwaysUseChannelBased
         Always use the appropriate channel-based panning algorithm for the output layout.
         Note that when rendering channel-based over headphones, the sound will play back in stereo.

```