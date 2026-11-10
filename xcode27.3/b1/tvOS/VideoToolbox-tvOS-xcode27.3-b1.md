#VideoToolbox.framework
https://github.com/dotnet/macios/pull/27247

``` diff
diff -ruN /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h
--- /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2026-10-20 06:59:17
+++ /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2026-11-04 09:32:02
@@ -395,6 +395,22 @@
 
 VT_EXPORT const CFStringRef kVTDecompressionPropertyKey_AllowBitstreamToChangeFrameDimensions API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), visionos(2.0)) API_UNAVAILABLE(watchos); // Read/Write, CFBoolean, Optional
 
+/*!
+	@constant	kVTDecompressionPropertyKey_EnableStrictBitstreamValidation
+	@abstract
+		This property requests that the decoder enable stricter bitstream validation.
+	@discussion
+		Setting this property to kCFBooleanTrue will request that the decoder enable additional strict bitstream conformance validation,
+		returning an error when non-compliance is detected.  Enabling this property may cause some samples which previously
+		played without visible issues to instead return an error on decode.
+
+		When an error is encountered, kVTVideoDecoderBadDataErr will be returned as the status
+		passed to the output callback or output handler.
+*/
+
+VT_EXPORT const CFStringRef kVTDecompressionPropertyKey_EnableStrictBitstreamValidation API_AVAILABLE(macos(27.3), ios(27.3), tvos(27.3), visionos(27.3)) API_UNAVAILABLE(watchos); // Read/Write, CFBoolean, Optional
+
+
 #pragma mark Post-decompression processing
 
 // Standard properties about processing to be performed after decompression.

```