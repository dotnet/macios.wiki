#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/9457

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTUtilities.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTUtilities.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTUtilities.h	2020-07-16 19:34:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTUtilities.h	2020-07-30 18:53:49.000000000 -0400
@@ -14,6 +14,7 @@
 #include <CoreVideo/CoreVideo.h>
 #include <CoreGraphics/CoreGraphics.h>
 #include <CoreMedia/CMBase.h>
+#include <CoreMedia/CMFormatDescription.h>
 
 #if defined(__cplusplus)
 extern "C"
@@ -47,6 +48,18 @@
 	CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CGImageRef * CM_NONNULL imageOut ) API_AVAILABLE(macosx(10.11), ios(9.0), tvos(10.2));
 
 
+/*!
+	@function	VTRegisterSupplementalVideoDecoderIfAvailable
+	@abstract	Requests that a video decoder, if available, be registered for the specified CMVideoCodecType
+	@param	codecType
+		The CMVideoCodecType corresponding the format being requested
+	@discussion
+		This call will find and register a video decoder for the provided CMVideoCodecType if
+		such a decoder is available on the system but not registered by default.
+*/
+VT_EXPORT void VTRegisterSupplementalVideoDecoderIfAvailable( CMVideoCodecType codecType ) API_AVAILABLE(macosx(11.0)) API_UNAVAILABLE(ios, watchos, tvos);
+
+
 #pragma pack(pop)
 
 #if defined(__cplusplus)

```