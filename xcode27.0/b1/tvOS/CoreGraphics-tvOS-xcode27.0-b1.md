#CoreGraphics.framework
https://github.com/dotnet/macios/pull/26114

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h	2026-04-23 23:27:33
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h	2026-05-28 01:45:34
@@ -59,8 +59,10 @@
 /* CGColorConversionInfoCreateForToneMapping allows to request the specifc behavior of a color conversion
  * which is consistent with CGContextDrawImageApplyingToneMapping.
  * See CGContext.h and CGToneMapping.h for more details about CGToneMapping type and options.
- * CGColorConversionInfoCreateWithOptions will return NULL when CGColorConversionInfoRef cannot be created or no cconversion is required.
+ * CGColorConversionInfoCreateWithOptions will return NULL when CGColorConversionInfoRef cannot be created or no conversion is required.
  * Headroom values are ignored when kCGToneMappingITURecommended, kCGToneMappingEXRGamma or kCGToneMappingNone methods are used.
+ * The headroom value of 0.0f means that headroom is unknown and is implied by the respective color spaces (source headroom by source color space
+ * and target headroom by target color space).
  * Otherwise headroom values must be equal or greater 1.0f to be considered valid.
  * CGColorConversionInfoCreateForToneMapping requires that target headroom is smaller or equal source headroom to succeed, except when converting
  * SDR to HDR.
@@ -68,7 +70,7 @@
  * with the description explaining the reason.
  */
 
-CG_EXTERN CGColorConversionInfoRef __nullable CGColorConversionInfoCreateForToneMapping(__nonnull CGColorSpaceRef from, float source_headroom, __nonnull CGColorSpaceRef to, float target_headroom, CGToneMapping method, CFDictionaryRef __nullable options, CFErrorRef* __nullable error) API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0));
+CG_EXTERN CGColorConversionInfoRef __nullable CGColorConversionInfoCreateForToneMapping(__nonnull CGColorSpaceRef source, float source_headroom, __nonnull CGColorSpaceRef target, float target_headroom, CGToneMapping method, CFDictionaryRef __nullable options, CFErrorRef* __nullable error) API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0));
 
 typedef struct {
     uint32_t        version;            // current version = 0
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2026-04-23 23:33:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2026-05-21 08:39:49
@@ -93,7 +93,7 @@
     CGImageComponentInfo component,
     CGImageByteOrderInfo byteOrder,
     CGImagePixelFormatInfo pixelFormat) {
-    return alpha | component | byteOrder | pixelFormat;
+    return (CGBitmapInfo)(alpha | component | byteOrder | pixelFormat);
 }
 
 /* Return the CFTypeID for CGImageRefs. */
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGToneMapping.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGToneMapping.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGToneMapping.h	2026-04-23 23:23:19
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGToneMapping.h	2026-05-28 23:49:18
@@ -21,15 +21,24 @@
     extern "C" {
 #endif
 
-typedef CF_ENUM (uint32_t, CGToneMapping) {
-  kCGToneMappingDefault = 0,              /* A system default method will be used */
-  kCGToneMappingImageSpecificLumaScaling, /* Implements tone mapping of HDR content associated with the CGImage gain map */
-  kCGToneMappingReferenceWhiteBased,      /* Implements a tone curve that preserves SDR contrast and rolls off HDR highlights */
-  kCGToneMappingITURecommended,           /* Implements tone mapping based on ITU-R specifications for HDR-to-SDR and SDR-to-HDR conversions assuming mastering peak of 1000 nits */
-  kCGToneMappingEXRGamma,                 /* Implements Open EXR tone mapping gamma suitable for tone mapping images in extended linear sRGB color space to SDR */
-  kCGToneMappingNone                      /* Does not apply any tone mapping. Color converted values in extended color spaces will be clipped to SDR ([0.0-1.0]) range */
-} API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0));
+/*
+ *    kCGToneMappingDefault                   = 0,  A system default method will be used
+ *    kCGToneMappingImageSpecificLumaScaling  = 1,  Implements tone mapping of HDR content associated with the CGImage gain map
+ *    kCGToneMappingReferenceWhiteBased       = 2,  Implements a tone curve that preserves SDR contrast and rolls off HDR highlights
+ *    kCGToneMappingITURecommended            = 3,  Implements tone mapping based on ITU-R specifications for HDR-to-SDR and SDR-to-HDR conversions assuming mastering peak of 1000 nits
+ *    kCGToneMappingEXRGamma                  = 4,  Implements Open EXR tone mapping gamma suitable for tone mapping images in extended linear sRGB color space to SDR
+ *    kCGToneMappingNone                      = 5   Does not apply any tone mapping. Color converted values in extended color spaces will be clipped to SDR ([0.0-1.0]) range
+ */
 
+typedef CF_ENUM (uint32_t, CGToneMapping) {
+  kCGToneMappingDefault                   API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0)) = 0,
+  kCGToneMappingImageSpecificLumaScaling  API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0)) = 1,
+  kCGToneMappingReferenceWhiteBased       API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0)) = 2,
+  kCGToneMappingITURecommended            API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0)) = 3,
+  kCGToneMappingEXRGamma                  API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0)) = 4,
+  kCGToneMappingNone                      API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0)) = 5
+};
+    
 typedef struct {
     CGToneMapping method;
     CFDictionaryRef __nullable options;

```