#vImage.framework
https://github.com/xamarin/xamarin-macios/pull/9500

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h	2020-06-09 02:53:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h	2020-07-17 21:41:00.000000000 -0400
@@ -3041,7 +3041,7 @@
                           vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,
                           const float *kernelX, uint32_t kernelX_width, const float *kernelY, uint32_t kernelY_width,
                           float bias, Pixel_16U backgroundColor, vImage_Flags flags)
-    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 *  @function vImageSepConvolve_PlanarF
@@ -3179,7 +3179,7 @@
                           vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,
                           const float *kernelX, uint32_t kernelX_width, const float *kernelY, uint32_t kernelY_width,
                           float bias, Pixel_F backgroundColor, vImage_Flags flags)
-    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 
 /*!
@@ -3322,7 +3322,7 @@
                             vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,
                             const float *kernelX, uint32_t kernelX_width, const float *kernelY, uint32_t kernelY_width,
                             float bias, Pixel_16U backgroundColor, vImage_Flags flags)
-    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 *  @function vImageSepConvolve_Planar8to16U
@@ -3468,7 +3468,7 @@
                                vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,
                                const float *kernelX, uint32_t kernelX_width, const float *kernelY, uint32_t kernelY_width,
                                float scale, float bias, Pixel_8 backgroundColor, vImage_Flags flags)
-    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Utilities.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Utilities.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Utilities.h	2020-07-06 00:32:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Utilities.h	2020-07-17 21:41:01.000000000 -0400
@@ -923,7 +923,7 @@
 
 VIMAGE_PF vImageConverterRef vImageConverter_CreateWithCGColorConversionInfo(CGColorConversionInfoRef colorConversionInfoRef, const vImage_CGImageFormat *sFormat, const vImage_CGImageFormat *dFormat, const CGFloat *bg, vImage_Flags flags, vImage_Error *error)
 VIMAGE_NON_NULL(1,2,3)
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
  * @function  vImageConverter_MustOperateOutOfPlace

```