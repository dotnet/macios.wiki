#VideoToolbox.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionSession.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionSession.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionSession.h	2017-06-30 23:46:51.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionSession.h	2017-07-18 00:27:38.000000000 -0400
@@ -153,6 +153,9 @@
 /*!
 	@function	VTDecompressionSessionDecodeFrame
 	@abstract	Decompresses a video frame.
+	@discussion
+		If an error is returned from this function, there will be no callback.  Otherwise
+		the callback provided during VTDecompressionSessionCreate will be called.
 	@param	session
 		The decompression session.
 	@param	sampleBuffer
@@ -192,6 +195,8 @@
 	@discussion
 		When you decode a frame, you pass in a callback block to be called
 		for that decompressed frame.  This block will not necessarily be called in display order.
+		If the VTDecompressionSessionDecodeFrameWithOutputHandler call returns an error, the block
+		will not be called.
 	@param	status
 		noErr if decompression was successful; an error code if decompression was not successful.
 	@param	infoFlags
@@ -221,6 +226,8 @@
 	@abstract	Decompresses a video frame.
 	@discussion
 		Cannot be called with a session created with a VTDecompressionOutputCallbackRecord.
+		If the VTDecompressionSessionDecodeFrameWithOutputHandler call returns an error, the block
+		will not be called.
 	@param	session
 		The decompression session.
 	@param	sampleBuffer
@@ -241,7 +248,8 @@
 		The kVTDecodeInfo_FrameDropped bit may be set if the frame was dropped (synchronously).
 		Pass NULL if you do not want to receive this information.
 	@param	outputHandler
-		The block to be called when decoding the frame is completed.
+		The block to be called when decoding the frame is completed.  If the VTDecompressionSessionDecodeFrameWithOutputHandler
+		call returns an error, the block will not be called.
  */
 VT_EXPORT OSStatus
 VTDecompressionSessionDecodeFrameWithOutputHandler(

```