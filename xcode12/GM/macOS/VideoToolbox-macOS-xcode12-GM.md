#VideoToolbox.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2020-08-21 12:56:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2020-08-10 13:40:17.000000000 -0400
@@ -251,19 +251,6 @@
 */
 VT_EXPORT const CFStringRef kVTCompressionPropertyKey_MoreFramesAfterEnd API_AVAILABLE(macosx(10.8), ios(8.0), tvos(10.2)); // Read/write, CFBoolean, Optional
 
-/*!
-	@constant	kVTCompressionPropertyKey_PrioritizeEncodingSpeedOverQuality
-	@abstract
-		Hint for the video encoder that it should maximize its speed during encode, sacrificing quality if needed
-	@discussion
-		Clients may set this property to kCFBooleanTrue to indicate that
-		the encoder can take steps to maximize its speed by reducing quality.
-		Setting the property to NULL is equivalent to setting it to kCFBooleanFalse.
-		Not all video encoders support this property
-		By default, this property is NULL.
-*/
-VT_EXPORT const CFStringRef kVTCompressionPropertyKey_PrioritizeEncodingSpeedOverQuality API_AVAILABLE(macosx(11.0), ios(14.0), tvos(14.0)); // CFBoolean, Optional
-
 #pragma mark Bitstream configuration
 
 /*!
@@ -330,21 +317,6 @@
 VT_EXPORT const CFStringRef kVTProfileLevel_H263_Profile0_Level45 API_AVAILABLE(macosx(10.8), ios(8.0), tvos(10.2));
 VT_EXPORT const CFStringRef kVTProfileLevel_H263_Profile3_Level45 API_AVAILABLE(macosx(10.8), ios(8.0), tvos(10.2));
 
-/*!
-    @constant    kVTCompressionPropertyKey_HDRMetadataInsertionMode
-    @abstract
-        The mode for HDR metadata in the output bitstream.
-    @discussion
-        If set to kVTHDRMetadataInsertionMode_None, no HDR metadata will
-        be present in the output bitstream.  For other modes,
-        VTCompressionSession will determine what type of HDR metadata
-        to insert based on the output color space.  e.g. DolbyVision, HDR10, etc.
-        This property has no effect if the output color space is not HDR, or if
-        there is currently no underlying support for the HDR format.
-*/
-VT_EXPORT const CFStringRef kVTCompressionPropertyKey_HDRMetadataInsertionMode API_AVAILABLE(macosx(11.0), ios(14.0), tvos(14.0), watchos(7.0)); // Read/write, CFString, Optional, default is kVTHDRMetadataInsertionMode_Auto
-    VT_EXPORT const CFStringRef kVTHDRMetadataInsertionMode_None API_AVAILABLE(macosx(11.0), ios(14.0), tvos(14.0), watchos(7.0));
-    VT_EXPORT const CFStringRef kVTHDRMetadataInsertionMode_Auto API_AVAILABLE(macosx(11.0), ios(14.0), tvos(14.0), watchos(7.0));
 
 /*!
 	 @constant	kVTCompressionPropertyKey_H264EntropyMode
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionSession.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionSession.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionSession.h	2020-08-21 13:06:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionSession.h	2020-08-10 13:40:17.000000000 -0400
@@ -97,7 +97,7 @@
 		the array returned by VTCopyVideoEncoderList.
 */
 VT_EXPORT const CFStringRef kVTVideoEncoderSpecification_EncoderID API_AVAILABLE(macosx(10.8), ios(8.0), tvos(10.2)); // CFString
-
+	
 CM_ASSUME_NONNULL_END
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-06-21 22:55:06.000000000 -0400
@@ -58,8 +58,6 @@
 	kVTColorCorrectionImageRotationFailedErr	= -12219,
 	kVTVideoDecoderRemovedErr				= -17690,
 	kVTSessionMalfunctionErr				= -17691,
-	kVTVideoDecoderNeedsRosettaErr			= -17692,
-	kVTVideoEncoderNeedsRosettaErr			= -17693,
 };
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTPixelTransferProperties.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTPixelTransferProperties.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTPixelTransferProperties.h	2020-08-13 13:17:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTPixelTransferProperties.h	2020-08-10 13:40:17.000000000 -0400
@@ -73,51 +73,43 @@
 		the destination pixel aspect ratio (kVTPixelTransferPropertyKey_DestinationPixelAspectRatio).
 		The destination image buffer's clean aperture and pixel aspect ratio attachments are not
 		taken into account, and will be overwritten.
- */
-VT_EXPORT const CFStringRef kVTPixelTransferPropertyKey_ScalingMode API_AVAILABLE(macosx(10.8), ios(9.0), tvos(10.2)); // Read/write, CFStringRef, one of kVTScalingMode_*
-
-/*
+	
 	@constant	kVTScalingMode_Normal
 	@abstract
-		The full width and height of the source image buffer is stretched to the full width
+		The full width and height of the source image buffer is stretched to the full width 
 		and height of the destination image buffer.
 	@discussion
-		The source image buffer's clean aperture and pixel aspect ratio attachments are stretched
+		The source image buffer's clean aperture and pixel aspect ratio attachments are stretched 
 		the same way as the image with the image, and attached to the destination image buffer.
 		This is the default scaling mode.
- */
-VT_EXPORT const CFStringRef kVTScalingMode_Normal API_AVAILABLE(macosx(10.8), ios(9.0), tvos(10.2)); // Copy full width and height.  Write adjusted clean aperture and pixel aspect ratios to compensate for any change in dimensions.
-
-/*
+	
 	@constant	kVTScalingMode_CropSourceToCleanAperture
 	@abstract
 		The source image buffer's clean aperture is scaled to the destination clean aperture.
 	@discussion
 		The destination pixel aspect ratio is set on the destination image buffer.
- */
-VT_EXPORT const CFStringRef kVTScalingMode_CropSourceToCleanAperture API_AVAILABLE(macosx(10.8), ios(9.0), tvos(10.2)); // Crop to remove edge processing region; scale remainder to destination clean aperture.
-
-/*
+	
 	@constant	kVTScalingMode_Letterbox
 	@abstract
-		The source image buffer's clean aperture is scaled to a rectangle fitted inside the
+		The source image buffer's clean aperture is scaled to a rectangle fitted inside the 
 		destination clean aperture that preserves the source picture aspect ratio.
 	@discussion
 		The remainder of the destination image buffer is filled with black.
 		If a destination pixel aspect ratio is not set, the source image's pixel aspect ratio is used.
 		The pixel aspect ratio used is set on the destination image buffer.
- */
-VT_EXPORT const CFStringRef kVTScalingMode_Letterbox API_AVAILABLE(macosx(10.8), ios(9.0), tvos(10.2)); // Preserve aspect ratio of the source, and fill remaining areas with black in to fit destination dimensions
-
-/*
+	
 	@constant	kVTScalingMode_Trim
 	@abstract
-		The source image buffer's clean aperture is scaled to a rectangle that completely fills
-		the destination clean aperture and preserves the source picture aspect ratio.
+		The source image buffer's clean aperture is scaled to a rectangle that completely fills the 
+		destination clean aperture and preserves the source picture aspect ratio.
 	@discussion
 		If a destination pixel aspect ratio is not set, the source image's pixel aspect ratio is used.
 		The pixel aspect ratio used is set on the destination image buffer.
- */
+*/
+VT_EXPORT const CFStringRef kVTPixelTransferPropertyKey_ScalingMode API_AVAILABLE(macosx(10.8), ios(9.0), tvos(10.2)); // Read/write, CFStringRef, one of:
+VT_EXPORT const CFStringRef kVTScalingMode_Normal API_AVAILABLE(macosx(10.8), ios(9.0), tvos(10.2)); // Copy full width and height.  Write adjusted clean aperture and pixel aspect ratios to compensate for any change in dimensions.
+VT_EXPORT const CFStringRef kVTScalingMode_CropSourceToCleanAperture API_AVAILABLE(macosx(10.8), ios(9.0), tvos(10.2)); // Crop to remove edge processing region; scale remainder to destination clean aperture.
+VT_EXPORT const CFStringRef kVTScalingMode_Letterbox API_AVAILABLE(macosx(10.8), ios(9.0), tvos(10.2)); // Preserve aspect ratio of the source, and fill remaining areas with black in to fit destination dimensions
 VT_EXPORT const CFStringRef kVTScalingMode_Trim API_AVAILABLE(macosx(10.8), ios(9.0), tvos(10.2)); // Preserve aspect ratio of the source, and crop picture to fit destination dimensions
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTUtilities.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTUtilities.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTUtilities.h	2020-08-13 13:17:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTUtilities.h	2020-08-10 13:40:17.000000000 -0400
@@ -14,7 +14,6 @@
 #include <CoreVideo/CoreVideo.h>
 #include <CoreGraphics/CoreGraphics.h>
 #include <CoreMedia/CMBase.h>
-#include <CoreMedia/CMFormatDescription.h>
 
 #if defined(__cplusplus)
 extern "C"
@@ -48,18 +47,6 @@
 	CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CGImageRef * CM_NONNULL imageOut ) API_AVAILABLE(macosx(10.11), ios(9.0), tvos(10.2));
 
 
-/*!
-	@function	VTRegisterSupplementalVideoDecoderIfAvailable
-	@abstract	Requests that a video decoder, if available, be registered for the specified CMVideoCodecType
-	@param	codecType
-		The CMVideoCodecType corresponding the format being requested
-	@discussion
-		This call will find and register a video decoder for the provided CMVideoCodecType if
-		such a decoder is available on the system but not registered by default.
-*/
-VT_EXPORT void VTRegisterSupplementalVideoDecoderIfAvailable( CMVideoCodecType codecType ) API_AVAILABLE(macosx(11.0)) API_UNAVAILABLE(ios, watchos, tvos);
-
-
 #pragma pack(pop)
 
 #if defined(__cplusplus)

```