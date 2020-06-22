#MediaToolbox.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h	2020-05-02 22:40:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h	2020-06-18 10:47:13.000000000 -0400
@@ -240,8 +240,6 @@
 				On output, the bufferList should contain the processed audio buffers.
 	@param		numberFramesOut
 				The number of frames of audio data provided in the processed data. Can be 0.
-	@param		bufferListOut
-				The input bufferList filled in with the tap output.
 	@param		flagsOut
 				The start/end of stream flags should be set when appropriate (see Discussion, above).
 */

```