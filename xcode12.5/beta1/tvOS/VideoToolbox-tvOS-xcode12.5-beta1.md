#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/10838

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2020-11-30 07:31:29.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2021-01-28 15:13:03.000000000 -0500
@@ -460,6 +460,16 @@
 VT_EXPORT const CFStringRef kVTCompressionPropertyKey_ExpectedFrameRate API_AVAILABLE(macosx(10.8), ios(8.0), tvos(10.2)); // Read/write, CFNumber, Optional
 
 /*!
+	@constant	kVTCompressionPropertyKey_BaseLayerFrameRateFraction
+	@abstract
+		This property indicates the desired frame rate fraction of the base layer.
+	@discussion
+		This property indicates the fraction of total frames submitted that should be encoded in the base layer.
+		For example, a value of 0.5 means that half of the frames are in the base layer, and half are in the enhancement layer.
+*/
+VT_EXPORT const CFStringRef kVTCompressionPropertyKey_BaseLayerFrameRateFraction API_AVAILABLE(macosx(11.3), ios(14.5), tvos(14.5)); // Read/write, CFNumber<Float>, Optional
+
+/*!
 	@constant	kVTCompressionPropertyKey_ExpectedDuration
 	@abstract
 		Indicates the expected total duration for the compression session, if known.
@@ -803,6 +813,23 @@
 VT_EXPORT const CFStringRef kVTCompressionPropertyKey_PreserveDynamicHDRMetadata // CFBoolean, Write, Optional
 							API_AVAILABLE(macosx(11.0), ios(14.0), tvos(14.0));
 
+/*!
+	@constant	kVTVideoEncoderSpecification_EnableLowLatencyRateControl
+	@abstract
+		Requires that an encoder which supports low-latency operation be selected, and enables low-latency mode.
+	@discussion
+		Low latency RateControl enforces the following behaviors: 
+		- Infinite GOP (all P frames following the beginning IDR).
+		- No frame reordering (B frame) or looking ahead.
+		- Only High profiles. Levels are left for the encoder to automatically set. 
+		- Temporal Layer structure.
+
+		Also see:
+			kVTCompressionPropertyKey_AverageBitRate
+			kVTCompressionPropertyKey_BaseLayerFrameRateFraction
+			kVTEncodeFrameOptionKey_ForceKeyFrame
+*/
+VT_EXPORT const CFStringRef kVTVideoEncoderSpecification_EnableLowLatencyRateControl API_AVAILABLE(macosx(11.3), ios(14.5), tvos(14.5)); // Read/write, CFBoolean, Optional
 
 	
 CM_ASSUME_NONNULL_END

```