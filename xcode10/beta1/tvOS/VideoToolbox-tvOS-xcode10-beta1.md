#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/4260

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2018-05-10 13:16:38.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2018-05-23 20:22:04.000000000 -0700
@@ -3,7 +3,7 @@
 	
 	Framework:  VideoToolbox
 	
-	Copyright 2007-2017 Apple Inc. All rights reserved.
+	Copyright 2007-2018 Apple Inc. All rights reserved.
 	
 	Standard Video Toolbox compression properties.
 */
@@ -146,6 +146,20 @@
 */
 VT_EXPORT const CFStringRef kVTCompressionPropertyKey_AllowFrameReordering API_AVAILABLE(macosx(10.8), ios(8.0), tvos(10.2)); // Read/Write, CFBoolean, Optional, defaults to true
 
+/*!
+	@constant	kVTCompressionPropertyKey_AllowOpenGOP
+	@abstract
+		Enables Open GOP (Group Of Pictures) encoding.
+	@discussion
+		Only applicable to certain video encoders.  For HEVC encoding the property value is kCFBooleanTrue by default - which means
+		that the encoder may use Open GOP structures, but it is not guaranteed to.
+		Set this to kCFBooleanFalse to prevent the encoder from using any form of Open GOP during encoding.
+		If set to kCFBooleanFalse, this will mean that the encoder will generate groups of pictures that are independently decodable; there
+		will be no frame dependencies across sync samples (frames where kCMSampleAttachmentKey_NotSync is absent or kCFBooleanFalse)
+		When the value is kCFBooleanTrue, the encoder may use Open GOP frame dependency structures to increase compression efficiency or quality.
+*/
+VT_EXPORT const CFStringRef kVTCompressionPropertyKey_AllowOpenGOP API_AVAILABLE(macosx(10.14), ios(12.0), tvos(12.0)); // Read/Write, CFBoolean, Optional
+
 #pragma mark Rate control
 
 /*!
@@ -360,6 +374,19 @@
 */
 VT_EXPORT const CFStringRef kVTCompressionPropertyKey_RealTime API_AVAILABLE(macosx(10.9), ios(8.0), tvos(10.2)); // Read/write, CFBoolean or NULL, Optional, default NULL
 
+/*!
+	@constant	kVTCompressionPropertyKey_MaximizePowerEfficiency
+	@abstract
+ 		Hints to the video encoder that it should maximize power efficiency during encode.
+	@discussion
+		For compression where the client is operating in the background, clients may set this property to kCFBooleanTrue, which indicates that
+		the encoder can take steps to minimize impact on power usage and other system activity.
+		Setting the property to NULL is equivalent to setting it to kCFBooleanFalse.
+ 		Not all video encoders support this property
+		By default, this property is NULL.
+ */
+VT_EXPORT const CFStringRef kVTCompressionPropertyKey_MaximizePowerEfficiency API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0)); // Read/write, CFBoolean or NULL, Optional, default is false
+
 
 #pragma mark Hints
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionSession.h	2018-05-10 18:16:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionSession.h	2018-05-31 01:40:45.000000000 -0700
@@ -3,7 +3,7 @@
 	
 	Framework:  VideoToolbox
 	
-	Copyright 2006-2013 Apple Inc. All rights reserved.
+	Copyright © 2006-2018 Apple Inc. All rights reserved.
 	
 	Video Toolbox client API for compressing video frames.
 	
@@ -233,7 +233,7 @@
 		Contains key/value pairs specifying additional properties for encoding this frame.
 		Note that some session properties may also be changed between frames.
 		Such changes have effect on subsequently encoded frames.
-	@param	sourceFrameRefCon
+	@param	sourceFrameRefcon
 		Your reference value for the frame, which will be passed to the output callback function.
 	@param	infoFlagsOut
 		Points to a VTEncodeInfoFlags to receive information about the encode operation.
@@ -249,7 +249,7 @@
 	CMTime								presentationTimeStamp,
 	CMTime								duration, // may be kCMTimeInvalid
 	CM_NULLABLE CFDictionaryRef			frameProperties,
-	void * CM_NULLABLE					sourceFrameRefCon,
+	void * CM_NULLABLE					sourceFrameRefcon,
 	VTEncodeInfoFlags * CM_NULLABLE		infoFlagsOut ) API_AVAILABLE(macosx(10.8), ios(8.0), tvos(10.2));
 	
 #if __BLOCKS__
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2018-05-10 13:16:38.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2018-05-30 21:11:09.000000000 -0700
@@ -3,7 +3,7 @@
 	
 	Framework:  VideoToolbox
  
-    Copyright 2007-2013 Apple Inc. All rights reserved.
+	Copyright © 2007-2018 Apple Inc. All rights reserved.
   
 	Standard Video Toolbox decompression properties.
 */
@@ -201,7 +201,21 @@
 		realtime playback.  Setting the property to NULL is equivalent to setting it to kCFBooleanTrue.
 */
 VT_EXPORT const CFStringRef kVTDecompressionPropertyKey_RealTime API_AVAILABLE(macosx(10.10), ios(8.0), tvos(10.2)); // Read/write, CFBoolean or NULL, Optional, default is true
-	
+
+/*!
+	@constant	kVTDecompressionPropertyKey_MaximizePowerEfficiency
+	@abstract
+ 		Hints to the video decoder that it should maximize power efficiency during decoding.
+	@discussion
+		For decompression where the client is operating in the background, clients may set this property to kCFBooleanTrue, which indicates that
+		the decoder can take steps to minimize impact on power usage and other system activity.
+		Setting the property to NULL is equivalent to setting it to kCFBooleanFalse.
+ 		Setting both kVTDecompressionPropertyKey_MaximizePowerEfficiency and kVTDecompressionPropertyKey_RealTime is unsupported and results in undefined behavior.
+ 		Not all video decoders may support this property
+		By default, this property is NULL.
+ */
+VT_EXPORT const CFStringRef kVTDecompressionPropertyKey_MaximizePowerEfficiency API_AVAILABLE(macos(10.14), ios(8.0), tvos(10.2)); // Read/write, CFBoolean or NULL, Optional, default is false
+
 /*!
 	@constant	kVTDecompressionPropertyKey_ThreadCount
 	@abstract
@@ -315,7 +329,6 @@
 */
 VT_EXPORT const CFStringRef kVTDecompressionProperty_TemporalLevelLimit API_AVAILABLE(macosx(10.13), ios(11.0), tvos(10.4)); // Read/write, CFNumber
 	
-
 /*!
 	@constant	kVTDecompressionPropertyKey_SuggestedQualityOfServiceTiers
 	@abstract
@@ -387,7 +400,7 @@
 		This option can only be used to specify a GPU registryID corresponding to a removable GPU (eGPU).
 		If 0 is specified for the required GPU registryID, the VideoToolbox will not utilize removable GPUs for decode.
 */
-VT_EXPORT const CFStringRef kVTVideoDecoderSpecification_RequiredDecoderGPURegistryID API_AVAILABLE(macos(10.13)); // CFNumber, Optional
+VT_EXPORT const CFStringRef kVTVideoDecoderSpecification_RequiredDecoderGPURegistryID API_AVAILABLE(macosx(10.13)); // CFNumber, Optional
 
 /*!
 	@constant	kVTVideoDecoderSpecification_PreferredDecoderGPURegistryID
@@ -403,7 +416,7 @@
 		The GPU registryID can be obtained from a MTLDevice using [MTLDevice registryID] or can be obtained from OpenGL or OpenCL.
 		This option can only be used to specify a GPU registryID corresponding to a removable GPU (eGPU).
 */
-VT_EXPORT const CFStringRef kVTVideoDecoderSpecification_PreferredDecoderGPURegistryID API_AVAILABLE(macos(10.13)); // CFNumber, Optional
+VT_EXPORT const CFStringRef kVTVideoDecoderSpecification_PreferredDecoderGPURegistryID API_AVAILABLE(macosx(10.13)); // CFNumber, Optional
 
 	
 CM_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTFrameSilo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTFrameSilo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTFrameSilo.h	2018-05-10 13:17:21.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTFrameSilo.h	2018-05-30 21:11:34.000000000 -0700
@@ -3,7 +3,7 @@
 	
 	Framework:  VideoToolbox
 	
-	Copyright 2012-2013 Apple Inc. All rights reserved.
+	Copyright © 2012-2018 Apple Inc. All rights reserved.
 	
 	A VTFrameSilo stores a large number of sample buffers, as produced by a multi-pass compression session.
 */
@@ -58,7 +58,7 @@
 		Reserved, pass NULL.
 	@param timeRange
 		The valid time range for the frame silo. Must be valid for progress reporting.
-	@param siloOut
+	@param frameSiloOut
 		Points to a VTFrameSiloRef to receive the newly created object.
 		Call CFRelease to release your retain on the created VTFrameSilo object when you are done with it.
 */
@@ -68,7 +68,7 @@
 	CM_NULLABLE CFURLRef					fileURL,
 	CMTimeRange								timeRange, /* can be kCMTimeRangeInvalid */
 	CM_NULLABLE CFDictionaryRef				options,
-	CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE VTFrameSiloRef * CM_NONNULL siloOut ) API_AVAILABLE(macosx(10.10), ios(8.0), tvos(10.2));
+	CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE VTFrameSiloRef * CM_NONNULL frameSiloOut ) API_AVAILABLE(macosx(10.10), ios(8.0), tvos(10.2));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -138,8 +138,8 @@
 VTFrameSiloCallFunctionForEachSampleBuffer( 
 	CM_NONNULL VTFrameSiloRef	silo,
 	CMTimeRange					timeRange,
-	void * CM_NULLABLE			callbackInfo,
-	OSStatus	(* CM_NONNULL callback)( void * CM_NULLABLE callbackInfo, CM_NONNULL CMSampleBufferRef sampleBuffer ) ) API_AVAILABLE(macosx(10.10), ios(8.0), tvos(10.2)); // return nonzero to abort iteration
+	void * CM_NULLABLE			refcon,
+	OSStatus	(* CM_NONNULL CF_NOESCAPE callback)( void * CM_NULLABLE refcon, CM_NONNULL CMSampleBufferRef sampleBuffer ) ) API_AVAILABLE(macosx(10.10), ios(8.0), tvos(10.2)); // return nonzero to abort iteration
 
 #if __BLOCKS__
 /*!
@@ -163,7 +163,7 @@
 VTFrameSiloCallBlockForEachSampleBuffer( 
 	CM_NONNULL VTFrameSiloRef			silo,
 	CMTimeRange							timeRange,
-	OSStatus (^ CM_NONNULL handler)( CM_NONNULL CMSampleBufferRef sampleBuffer ) ) API_AVAILABLE(macosx(10.10), ios(8.0), tvos(10.2)); // return nonzero to abort iteration
+	OSStatus (^ CM_NONNULL CF_NOESCAPE handler)( CM_NONNULL CMSampleBufferRef sampleBuffer ) ) API_AVAILABLE(macosx(10.10), ios(8.0), tvos(10.2)); // return nonzero to abort iteration
 #endif // __BLOCKS__
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes	2018-05-25 21:35:16.000000000 -0700
@@ -0,0 +1,159 @@
+
+Name: VideoToolbox
+
+Functions:
+  - Name: VTCompressionSessionCreate
+    SwiftName: "VTCompressionSession.create(allocator:width:height:codecType:encoderSpecification:imageBufferAttributes:compressedDataAllocator:outputCallback:refcon:compressionSessionOut:)"
+  - Name: VTCompressionSessionInvalidate
+    SwiftName: "VTCompressionSession.invalidate(self:)"
+  - Name: VTCompressionSessionGetTypeID
+    SwiftName: "getter:VTCompressionSession.typeID()"
+  - Name: VTCompressionSessionGetPixelBufferPool
+    SwiftName: "getter:VTCompressionSession.pixelBufferPool(self:)"
+  - Name: VTCompressionSessionPrepareToEncodeFrames
+    SwiftName: "VTCompressionSession.prepareToEncodeFrames(self:)"
+  - Name: VTCompressionSessionEncodeFrame
+    SwiftName: "VTCompressionSession.encodeFrame(self:_:presentationTimeStamp:duration:frameProperties:sourceFrameRefcon:infoFlagsOut:)"
+  - Name: VTCompressionSessionEncodeFrameWithOutputHandler
+    SwiftName: "VTCompressionSession.encodeFrame(self:_:presentationTimeStamp:duration:frameProperties:infoFlagsOut:outputHandler:)"
+  - Name: VTCompressionSessionCompleteFrames
+    SwiftName: "VTCompressionSession.completeFrames(self:untilPresentationTimeStamp:)"
+  - Name: VTCompressionSessionBeginPass
+    SwiftName: "VTCompressionSession.beginPass(self:flags:_:)"
+  - Name: VTCompressionSessionEndPass
+    SwiftName: "VTCompressionSession.endPass(self:furtherPassesRequestedOut:_:)"
+  - Name: VTCompressionSessionGetTimeRangesForNextPass
+    SwiftName: "VTCompressionSession.getTimeRangesForNextPass(self:timeRangeCountOut:timeRangeArrayOut:)"
+
+  - Name: VTDecompressionSessionCreate
+    SwiftName: "VTDecompressionSession.create(allocator:formatDescription:decoderSpecification:imageBufferAttributes:outputCallback:decompressionSessionOut:)"
+  - Name: VTDecompressionSessionInvalidate
+    SwiftName: "VTDecompressionSession.invalidate(self:)"
+  - Name: VTDecompressionSessionGetTypeID
+    SwiftName: "getter:VTDecompressionSession.typeID()"
+  - Name: VTDecompressionSessionDecodeFrame
+    SwiftName: "VTDecompressionSession.decodeFrame(self:_:flags:frameRefcon:infoFlagsOut:)"
+  - Name: VTDecompressionSessionDecodeFrameWithOutputHandler
+    SwiftName: "VTDecompressionSession.decodeFrame(self:_:flags:infoFlagsOut:outputHandler:)"
+  - Name: VTDecompressionSessionFinishDelayedFrames
+    SwiftName: "VTDecompressionSession.finishDelayedFrames(self:)"
+  - Name: VTDecompressionSessionCanAcceptFormatDescription
+    SwiftName: "VTDecompressionSession.canAcceptFormatDescription(self:_:)"
+  - Name: VTDecompressionSessionWaitForAsynchronousFrames
+    SwiftName: "VTDecompressionSession.waitForAsynchronousFrames(self:)"
+  - Name: VTDecompressionSessionCopyBlackPixelBuffer
+    SwiftName: "VTDecompressionSession.copyBlackPixelBuffer(self:pixelBufferOut:)"
+
+  - Name: VTFrameSiloCreate
+    SwiftName: "VTFrameSilo.create(allocator:fileURL:timeRange:options:frameSiloOut:)"
+  - Name: VTFrameSiloGetTypeID
+    SwiftName: "getter:VTFrameSilo.typeID()"
+  - Name: VTFrameSiloAddSampleBuffer
+    SwiftName: "VTFrameSilo.addSampleBuffer(self:_:)"
+  - Name: VTFrameSiloSetTimeRangesForNextPass
+    SwiftName: "VTFrameSilo.setTimeRangesForNextPass(self:timeRangeCount:timeRangeArray:)"
+  - Name: VTFrameSiloGetProgressOfCurrentPass
+    SwiftName: "VTFrameSilo.getProgressOfCurrentPass(self:progressOut:)"
+  - Name: VTFrameSiloCallFunctionForEachSampleBuffer
+    SwiftName: "VTFrameSilo.callForEachSampleBuffer(self:in:refcon:callback:)"
+  - Name: VTFrameSiloCallBlockForEachSampleBuffer
+    SwiftName: "VTFrameSilo.callForEachSampleBuffer(self:in:handler:)"
+
+  - Name: VTMultiPassStorageCreate
+    SwiftName: "VTMultiPassStorage.create(allocator:fileURL:timeRange:options:multiPassStorageOut:)"
+  - Name: VTMultiPassStorageGetTypeID
+    SwiftName: "getter:VTMultiPassStorage.typeID()"
+  - Name: VTMultiPassStorageClose
+    SwiftName: "VTMultiPassStorage.close(self:)"
+
+  - Name: VTPixelTransferSessionCreate
+    SwiftName: "VTPixelTransferSession.create(allocator:pixelTransferSessionOut:)"
+  - Name: VTPixelTransferSessionInvalidate
+    SwiftName: "VTPixelTransferSession.invalidate(self:)"
+  - Name: VTPixelTransferSessionGetTypeID
+    SwiftName: "getter:VTPixelTransferSession.typeID()"
+  - Name: VTPixelTransferSessionTransferImage
+    SwiftName: "VTPixelTransferSession.transferImage(self:from:to:)"
+
+SwiftVersions:
+  - Version: 4
+    Functions:
+      - Name: VTCompressionSessionCreate
+        SwiftName: "VTCompressionSessionCreate(_:_:_:_:_:_:_:_:_:_:)"
+      - Name: VTCompressionSessionInvalidate
+        SwiftName: "VTCompressionSessionInvalidate(_:)"
+      - Name: VTCompressionSessionGetTypeID
+        SwiftName: "VTCompressionSessionGetTypeID()"
+      - Name: VTCompressionSessionGetPixelBufferPool
+        SwiftName: "VTCompressionSessionGetPixelBufferPool(_:)"
+      - Name: VTCompressionSessionPrepareToEncodeFrames
+        SwiftName: "VTCompressionSessionPrepareToEncodeFrames(_:)"
+      - Name: VTCompressionSessionEncodeFrame
+        SwiftName: "VTCompressionSessionEncodeFrame(_:_:_:_:_:_:_:)"
+      - Name: VTCompressionSessionEncodeFrameWithOutputHandler
+        SwiftName: "VTCompressionSessionEncodeFrameWithOutputHandler(_:_:_:_:_:_:_:)"
+      - Name: VTCompressionSessionCompleteFrames
+        SwiftName: "VTCompressionSessionCompleteFrames(_:_:)"
+      - Name: VTCompressionSessionBeginPass
+        SwiftName: "VTCompressionSessionBeginPass(_:_:_:)"
+      - Name: VTCompressionSessionEndPass
+        SwiftName: "VTCompressionSessionEndPass(_:_:_:)"
+      - Name: VTCompressionSessionGetTimeRangesForNextPass
+        SwiftName: "VTCompressionSessionGetTimeRangesForNextPass(_:_:_:)"
+
+      - Name: VTDecompressionSessionCreate
+        SwiftName: "VTDecompressionSessionCreate(_:_:_:_:_:_:)"
+      - Name: VTDecompressionSessionInvalidate
+        SwiftName: "VTDecompressionSessionInvalidate(_:)"
+      - Name: VTDecompressionSessionGetTypeID
+        SwiftName: "VTDecompressionSessionGetTypeID()"
+      - Name: VTDecompressionSessionDecodeFrame
+        SwiftName: "VTDecompressionSessionDecodeFrame(_:_:_:_:_:)"
+      - Name: VTDecompressionSessionDecodeFrameWithOutputHandler
+        SwiftName: "VTDecompressionSessionDecodeFrameWithOutputHandler(_:_:_:_:_:)"
+      - Name: VTDecompressionSessionFinishDelayedFrames
+        SwiftName: "VTDecompressionSessionFinishDelayedFrames(_:)"
+      - Name: VTDecompressionSessionCanAcceptFormatDescription
+        SwiftName: "VTDecompressionSessionCanAcceptFormatDescription(_:_:)"
+      - Name: VTDecompressionSessionWaitForAsynchronousFrames
+        SwiftName: "VTDecompressionSessionWaitForAsynchronousFrames(_:)"
+      - Name: VTDecompressionSessionCopyBlackPixelBuffer
+        SwiftName: "VTDecompressionSessionCopyBlackPixelBuffer(_:_:)"
+
+      - Name: VTFrameSiloCreate
+        SwiftName: "VTFrameSiloCreate(_:_:_:_:_:)"
+      - Name: VTFrameSiloGetTypeID
+        SwiftName: "VTFrameSiloGetTypeID()"
+      - Name: VTFrameSiloAddSampleBuffer
+        SwiftName: "VTFrameSiloAddSampleBuffer(_:_:)"
+      - Name: VTFrameSiloSetTimeRangesForNextPass
+        SwiftName: "VTFrameSiloSetTimeRangesForNextPass(_:_:_:)"
+      - Name: VTFrameSiloGetProgressOfCurrentPass
+        SwiftName: "VTFrameSiloGetProgressOfCurrentPass(_:_:)"
+      - Name: VTFrameSiloCallFunctionForEachSampleBuffer
+        SwiftName: "VTFrameSiloCallFunctionForEachSampleBuffer(_:_:_:_:)"
+        Parameters:
+        - Position: 2
+          NoEscape: false
+
+      - Name: VTFrameSiloCallBlockForEachSampleBuffer
+        SwiftName: "VTFrameSiloCallBlockForEachSampleBuffer(_:_:_:)"
+        Parameters:
+        - Position: 2
+          NoEscape: false
+
+      - Name: VTMultiPassStorageCreate
+        SwiftName: "VTMultiPassStorageCreate(_:_:_:_:_:)"
+      - Name: VTMultiPassStorageGetTypeID
+        SwiftName: "VTMultiPassStorageGetTypeID()"
+      - Name: VTMultiPassStorageClose
+        SwiftName: "VTMultiPassStorageClose(_:)"
+
+      - Name: VTPixelTransferSessionCreate
+        SwiftName: "VTPixelTransferSessionCreate(_:_:)"
+      - Name: VTPixelTransferSessionInvalidate
+        SwiftName: "VTPixelTransferSessionInvalidate(_:)"
+      - Name: VTPixelTransferSessionGetTypeID
+        SwiftName: "VTPixelTransferSessionGetTypeID()"
+      - Name: VTPixelTransferSessionTransferImage
+        SwiftName: "VTPixelTransferSessionTransferImage(_:_:_:)"

```