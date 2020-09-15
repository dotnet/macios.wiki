#MediaToolbox.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h	2020-08-21 13:04:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h	2020-08-10 13:40:52.000000000 -0400
@@ -240,6 +240,8 @@
 				On output, the bufferList should contain the processed audio buffers.
 	@param		numberFramesOut
 				The number of frames of audio data provided in the processed data. Can be 0.
+	@param		bufferListOut
+				The input bufferList filled in with the tap output.
 	@param		flagsOut
 				The start/end of stream flags should be set when appropriate (see Discussion, above).
 */

```