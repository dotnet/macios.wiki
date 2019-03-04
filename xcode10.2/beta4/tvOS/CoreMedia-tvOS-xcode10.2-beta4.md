#CoreMedia.framework

``` diff
diff -ruN /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h
--- /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2019-02-14 04:33:29.000000000 -0500
+++ /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2019-02-28 04:16:18.000000000 -0500
@@ -3,7 +3,7 @@
 	
 	Framework:  CoreMedia
  
-	Copyright © 2005-2018 Apple Inc. All rights reserved.
+	Copyright © 2005-2019 Apple Inc. All rights reserved.
  
 */
 
@@ -326,10 +326,6 @@
 																	last case (or if NULL and numSamples is 0) should dataReady be true. */
 	Boolean dataReady,											/*! @param dataReady
 																	Indicates whether or not the BlockBuffer already contains the media data. */
-	CMSampleBufferMakeDataReadyHandler CM_NULLABLE makeDataReadyHandler,
-																/*! @param makeDataReadyHandler
-																	Block that CMSampleBufferMakeDataReady should call to make the
-																	data ready. Can be NULL. */
 	CMFormatDescriptionRef CM_NULLABLE formatDescription,		/*! @param formatDescription
 																	A description of the media data's format. Can be NULL. */
 	CMItemCount numSamples,										/*! @param numSamples
@@ -350,9 +346,13 @@
 																	same size, you can pass a single size entry containing the size of one sample. Can be NULL. Must be
 																	NULL if the samples are non-contiguous in the buffer (eg. non-interleaved audio, where the channel
 																	values for a single sample are scattered through the buffer). */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut,
 																/*! @param sampleBufferOut
 																	Returned newly created CMSampleBuffer. */
+	CMSampleBufferMakeDataReadyHandler CM_NULLABLE makeDataReadyHandler)
+																/*! @param makeDataReadyHandler
+																	Block that CMSampleBufferMakeDataReady should call to make the
+																	data ready. Can be NULL. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
 #endif // __BLOCKS__
 
@@ -521,10 +521,6 @@
 																last case should dataReady be true. */
 	Boolean dataReady,										/*! @param dataReady
 																Indicates whether or not the BlockBuffer already contains the media data. */
-	CMSampleBufferMakeDataReadyHandler CM_NULLABLE makeDataReadyHandler,
-															/*! @param makeDataReadyHandler
-																Block that CMSampleBufferMakeDataReady should call to make the
-																data ready. Can be NULL. */
 	CMFormatDescriptionRef CM_NONNULL formatDescription,	/*! @param formatDescription
 																A description of the media data's format. Cannot be NULL. */
 	CMItemCount numSamples,									/*! @param numSamples
@@ -536,9 +532,13 @@
 																Array of packetDescriptions, one for each of numSamples. May be NULL
 																if the samples are known to have a constant number of frames per
 																packet and a constant size. */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut,
 															/*! @param sampleBufferOut
 															Returned newly created CMSampleBuffer. */
+	CMSampleBufferMakeDataReadyHandler CM_NULLABLE makeDataReadyHandler)
+															/*! @param makeDataReadyHandler
+																Block that CMSampleBufferMakeDataReady should call to make the
+																data ready. Can be NULL. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
 #endif // __BLOCKS__
 
@@ -639,10 +639,6 @@
 																(in which case dataReady should be true).  May not be NULL. */
 	Boolean dataReady,										/*! @param dataReady
 																Indicates whether or not the CVImageBuffer already contains the media data. */
-	CMSampleBufferMakeDataReadyHandler CM_NULLABLE makeDataReadyHandler,
-															/*! @param makeDataReadyHandler
-																Block that CMSampleBufferMakeDataReady should call to make the
-																data ready. Can be NULL. */
 	CMVideoFormatDescriptionRef CM_NONNULL formatDescription,
 															/*! @param formatDescription
 																A description of the media data's format. See discussion above for constraints.
@@ -650,9 +646,13 @@
 	const CMSampleTimingInfo * CM_NONNULL sampleTiming,		/*! @param sampleTiming
 																A CMSampleTimingInfo struct that provides the timing information for the media
 																represented by the CVImageBuffer. */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut,
 															/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
+	CMSampleBufferMakeDataReadyHandler CM_NULLABLE makeDataReadyHandler)
+															/*! @param makeDataReadyHandler
+																Block that CMSampleBufferMakeDataReady should call to make the
+																data ready. Can be NULL. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
 #endif // __BLOCKS__
 /*!

```