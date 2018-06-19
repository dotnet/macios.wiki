#VideoToolbox.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes	2018-05-26 00:35:16.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes	2018-06-14 00:46:24.000000000 -0400
@@ -3,77 +3,77 @@
 
 Functions:
   - Name: VTCompressionSessionCreate
-    SwiftName: "VTCompressionSession.create(allocator:width:height:codecType:encoderSpecification:imageBufferAttributes:compressedDataAllocator:outputCallback:refcon:compressionSessionOut:)"
+    SwiftName: "VTCompressionSessionCreate(allocator:width:height:codecType:encoderSpecification:imageBufferAttributes:compressedDataAllocator:outputCallback:refcon:compressionSessionOut:)"
   - Name: VTCompressionSessionInvalidate
-    SwiftName: "VTCompressionSession.invalidate(self:)"
+    SwiftName: "VTCompressionSessionInvalidate(_:)"
   - Name: VTCompressionSessionGetTypeID
-    SwiftName: "getter:VTCompressionSession.typeID()"
+    SwiftName: "VTCompressionSessionGetTypeID()"
   - Name: VTCompressionSessionGetPixelBufferPool
-    SwiftName: "getter:VTCompressionSession.pixelBufferPool(self:)"
+    SwiftName: "VTCompressionSessionGetPixelBufferPool(_:)"
   - Name: VTCompressionSessionPrepareToEncodeFrames
-    SwiftName: "VTCompressionSession.prepareToEncodeFrames(self:)"
+    SwiftName: "VTCompressionSessionPrepareToEncodeFrames(_:)"
   - Name: VTCompressionSessionEncodeFrame
-    SwiftName: "VTCompressionSession.encodeFrame(self:_:presentationTimeStamp:duration:frameProperties:sourceFrameRefcon:infoFlagsOut:)"
+    SwiftName: "VTCompressionSessionEncodeFrame(_:imageBuffer:presentationTimeStamp:duration:frameProperties:sourceFrameRefcon:infoFlagsOut:)"
   - Name: VTCompressionSessionEncodeFrameWithOutputHandler
-    SwiftName: "VTCompressionSession.encodeFrame(self:_:presentationTimeStamp:duration:frameProperties:infoFlagsOut:outputHandler:)"
+    SwiftName: "VTCompressionSessionEncodeFrame(_:imageBuffer:presentationTimeStamp:duration:frameProperties:infoFlagsOut:outputHandler:)"
   - Name: VTCompressionSessionCompleteFrames
-    SwiftName: "VTCompressionSession.completeFrames(self:untilPresentationTimeStamp:)"
+    SwiftName: "VTCompressionSessionCompleteFrames(_:untilPresentationTimeStamp:)"
   - Name: VTCompressionSessionBeginPass
-    SwiftName: "VTCompressionSession.beginPass(self:flags:_:)"
+    SwiftName: "VTCompressionSessionBeginPass(_:flags:_:)"
   - Name: VTCompressionSessionEndPass
-    SwiftName: "VTCompressionSession.endPass(self:furtherPassesRequestedOut:_:)"
+    SwiftName: "VTCompressionSessionEndPass(_:furtherPassesRequestedOut:_:)"
   - Name: VTCompressionSessionGetTimeRangesForNextPass
-    SwiftName: "VTCompressionSession.getTimeRangesForNextPass(self:timeRangeCountOut:timeRangeArrayOut:)"
+    SwiftName: "VTCompressionSessionGetTimeRangesForNextPass(_:timeRangeCountOut:timeRangeArrayOut:)"
 
   - Name: VTDecompressionSessionCreate
-    SwiftName: "VTDecompressionSession.create(allocator:formatDescription:decoderSpecification:imageBufferAttributes:outputCallback:decompressionSessionOut:)"
+    SwiftName: "VTDecompressionSessionCreate(allocator:formatDescription:decoderSpecification:imageBufferAttributes:outputCallback:decompressionSessionOut:)"
   - Name: VTDecompressionSessionInvalidate
-    SwiftName: "VTDecompressionSession.invalidate(self:)"
+    SwiftName: "VTDecompressionSessionInvalidate(_:)"
   - Name: VTDecompressionSessionGetTypeID
-    SwiftName: "getter:VTDecompressionSession.typeID()"
+    SwiftName: "VTDecompressionSessionGetTypeID()"
   - Name: VTDecompressionSessionDecodeFrame
-    SwiftName: "VTDecompressionSession.decodeFrame(self:_:flags:frameRefcon:infoFlagsOut:)"
+    SwiftName: "VTDecompressionSessionDecodeFrame(_:sampleBuffer:flags:frameRefcon:infoFlagsOut:)"
   - Name: VTDecompressionSessionDecodeFrameWithOutputHandler
-    SwiftName: "VTDecompressionSession.decodeFrame(self:_:flags:infoFlagsOut:outputHandler:)"
+    SwiftName: "VTDecompressionSessionDecodeFrame(_:sampleBuffer:flags:infoFlagsOut:outputHandler:)"
   - Name: VTDecompressionSessionFinishDelayedFrames
-    SwiftName: "VTDecompressionSession.finishDelayedFrames(self:)"
+    SwiftName: "VTDecompressionSessionFinishDelayedFrames(_:)"
   - Name: VTDecompressionSessionCanAcceptFormatDescription
-    SwiftName: "VTDecompressionSession.canAcceptFormatDescription(self:_:)"
+    SwiftName: "VTDecompressionSessionCanAcceptFormatDescription(_:formatDescription:)"
   - Name: VTDecompressionSessionWaitForAsynchronousFrames
-    SwiftName: "VTDecompressionSession.waitForAsynchronousFrames(self:)"
+    SwiftName: "VTDecompressionSessionWaitForAsynchronousFrames(_:)"
   - Name: VTDecompressionSessionCopyBlackPixelBuffer
-    SwiftName: "VTDecompressionSession.copyBlackPixelBuffer(self:pixelBufferOut:)"
+    SwiftName: "VTDecompressionSessionCopyBlackPixelBuffer(_:pixelBufferOut:)"
 
   - Name: VTFrameSiloCreate
-    SwiftName: "VTFrameSilo.create(allocator:fileURL:timeRange:options:frameSiloOut:)"
+    SwiftName: "VTFrameSiloCreate(allocator:fileURL:timeRange:options:frameSiloOut:)"
   - Name: VTFrameSiloGetTypeID
-    SwiftName: "getter:VTFrameSilo.typeID()"
+    SwiftName: "VTFrameSiloGetTypeID()"
   - Name: VTFrameSiloAddSampleBuffer
-    SwiftName: "VTFrameSilo.addSampleBuffer(self:_:)"
+    SwiftName: "VTFrameSiloAddSampleBuffer(_:sampleBuffer:)"
   - Name: VTFrameSiloSetTimeRangesForNextPass
-    SwiftName: "VTFrameSilo.setTimeRangesForNextPass(self:timeRangeCount:timeRangeArray:)"
+    SwiftName: "VTFrameSiloSetTimeRangesForNextPass(_:timeRangeCount:timeRangeArray:)"
   - Name: VTFrameSiloGetProgressOfCurrentPass
-    SwiftName: "VTFrameSilo.getProgressOfCurrentPass(self:progressOut:)"
+    SwiftName: "VTFrameSiloGetProgressOfCurrentPass(_:progressOut:)"
   - Name: VTFrameSiloCallFunctionForEachSampleBuffer
-    SwiftName: "VTFrameSilo.callForEachSampleBuffer(self:in:refcon:callback:)"
+    SwiftName: "VTFrameSiloCallFunctionForEachSampleBuffer(_:in:refcon:callback:)"
   - Name: VTFrameSiloCallBlockForEachSampleBuffer
-    SwiftName: "VTFrameSilo.callForEachSampleBuffer(self:in:handler:)"
+    SwiftName: "VTFrameSiloCallBlockForEachSampleBuffer(_:in:handler:)"
 
   - Name: VTMultiPassStorageCreate
-    SwiftName: "VTMultiPassStorage.create(allocator:fileURL:timeRange:options:multiPassStorageOut:)"
+    SwiftName: "VTMultiPassStorageCreate(allocator:fileURL:timeRange:options:multiPassStorageOut:)"
   - Name: VTMultiPassStorageGetTypeID
-    SwiftName: "getter:VTMultiPassStorage.typeID()"
+    SwiftName: "VTMultiPassStorageGetTypeID()"
   - Name: VTMultiPassStorageClose
-    SwiftName: "VTMultiPassStorage.close(self:)"
+    SwiftName: "VTMultiPassStorageClose(_:)"
 
   - Name: VTPixelTransferSessionCreate
-    SwiftName: "VTPixelTransferSession.create(allocator:pixelTransferSessionOut:)"
+    SwiftName: "VTPixelTransferSessionCreate(allocator:pixelTransferSessionOut:)"
   - Name: VTPixelTransferSessionInvalidate
-    SwiftName: "VTPixelTransferSession.invalidate(self:)"
+    SwiftName: "VTPixelTransferSessionInvalidate(_:)"
   - Name: VTPixelTransferSessionGetTypeID
-    SwiftName: "getter:VTPixelTransferSession.typeID()"
+    SwiftName: "VTPixelTransferSessionGetTypeID()"
   - Name: VTPixelTransferSessionTransferImage
-    SwiftName: "VTPixelTransferSession.transferImage(self:from:to:)"
+    SwiftName: "VTPixelTransferSessionTransferImage(_:from:to:)"
 
 SwiftVersions:
   - Version: 4

```