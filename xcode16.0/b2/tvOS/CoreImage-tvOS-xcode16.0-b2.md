#CoreImage.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2024-05-30 10:55:37
+++ /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2024-06-15 08:47:34
@@ -441,7 +441,7 @@
 /* Render a CIImage to JPEG data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome. */
 /* Supported options keys are kCGImageDestinationLossyCompressionQuality, */
-/* and the depth, disparity, and matte options. */
+/* kCGImageDestinationEmbedThumbnail, and the depth, disparity, and matte options. */
 - (nullable NSData*) JPEGRepresentationOfImage:(CIImage*)image
                                     colorSpace:(CGColorSpaceRef)colorSpace
                                        options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_12,10_0);
@@ -450,7 +450,7 @@
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
 /* and must match the specified CIFormat. */
 /* Supported options keys are kCGImageDestinationLossyCompressionQuality, */
-/* and the depth, disparity, and matte options. */
+/* kCGImageDestinationEmbedThumbnail,and the depth, disparity, and matte options. */
 - (nullable NSData*) HEIFRepresentationOfImage:(CIImage*)image
                                         format:(CIFormat)format
                                     colorSpace:(CGColorSpaceRef)colorSpace
@@ -505,7 +505,7 @@
 /* Render a CIImage to JPEG file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome. */
 /* Supported options keys are kCGImageDestinationLossyCompressionQuality, */
-/* and the depth, disparity, and matte options. */
+/* kCGImageDestinationEmbedThumbnail, and the depth, disparity, and matte options. */
 - (BOOL) writeJPEGRepresentationOfImage:(CIImage*)image
                                   toURL:(NSURL*)url
                              colorSpace:(CGColorSpaceRef)colorSpace
@@ -516,7 +516,7 @@
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
 /* and must match the specified CIFormat. */
 /* Supported options keys are kCGImageDestinationLossyCompressionQuality, */
-/* and the depth, disparity, and matte options. */
+/* kCGImageDestinationEmbedThumbnail, and the depth, disparity, and matte options. */
 - (BOOL) writeHEIFRepresentationOfImage:(CIImage*)image
                                   toURL:(NSURL*)url
                                  format:(CIFormat)format

```