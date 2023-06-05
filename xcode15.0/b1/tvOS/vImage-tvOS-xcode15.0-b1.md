#vImage.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h	2023-03-09 19:22:27
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h	2023-05-19 20:54:12
@@ -1594,6 +1594,15 @@
 VIMAGE_PF vImage_Error vImageConvolveWithBias_ARGB8888( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,  const int16_t *kernel, uint32_t kernel_height, uint32_t kernel_width, int32_t divisor, int32_t bias, const Pixel_8888 backgroundColor, vImage_Flags flags ) VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.4), ios(5.0), watchos(1.0), tvos(5.0));
 
 /*!
+ *  @function vImageConvolveFloatKernel_ARGB8888
+ *  @abstract General convolution on a ARGB888 image of any channel order with a kernel with floating-point weights.
+ *  @discussion Performs a filtering operation just like vImageConvolveWithBias_ARGB8888 but with a float rather than an integer (with divisor) kernel.
+ *
+ */
+VIMAGE_PF vImage_Error vImageConvolveFloatKernel_ARGB8888( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y, const float *kernel, uint32_t kernelHeight, uint32_t kernelWidth, float bias, const Pixel_8888 backgroundColor, vImage_Flags flags)
+VIMAGE_NON_NULL(1,2) __API_AVAILABLE(macos(14.0), ios(17.0), watchos(10.0), tvos(17.0));
+
+/*!
  *  @function vImageConvolveWithBias_ARGBFFFF
  *  @abstract General convolution on a ARGBFFFF image of any channel order with bias.
  *  @discussion This filter applies a convolution filter of your choosing to a ARGBFFFF image.
@@ -4218,6 +4227,13 @@
                                float scale, float bias, Pixel_8 backgroundColor, vImage_Flags flags)
     VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
+
+VIMAGE_PF vImage_Error
+vImageSepConvolve_ARGB8888(const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer,
+                           vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,
+                           const float *kernelX, uint32_t kernelX_width, const float *kernelY, uint32_t kernelY_width,
+                           float bias, const Pixel_8888 backgroundColor, vImage_Flags flags)
+    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(14.0), ios(17.0), watchos(10.0), tvos(17.0));
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h	2023-03-09 23:54:21
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h	2023-05-19 20:54:12
@@ -459,7 +459,7 @@
  * The results are available in two varieties, full and half precision. The full precision version covers
  * all pixel values and all exponents and delivers a result within a few ULPs of the IEEE-754 correct powf().
  *
- * The half precision variant provides a precision of �1/4096:
+ * The half precision variant provides a precision of +-1/4096:
  *
  *          fabs((correct result - result provided)) < 1/4096
  *
@@ -476,7 +476,7 @@
  * to control whether you get a full or half precision result. kvImageGamma_UseGammaValue will never use a
  * half-precision calculation.
  *
- * There are some additional gamma types for specific gamma curves. These are precise to �1/4096, share the same
+ * There are some additional gamma types for specific gamma curves. These are precise to +-1/4096, share the same
  * restrictions as above for the half precision gamma, but execute in less time. (These fixed exponent gamma curves
  * are present in MacOS X.4, unless otherwise noted below.)
  *
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h	2023-03-09 19:14:49
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h	2023-05-19 19:58:48
@@ -20,9 +20,10 @@
 #include <stdint.h>
 #include <stddef.h>
 #include <unistd.h>
-#if __has_include(<os/availability.h>)
+#if __has_include(<os/availability.h>) && !defined(__linux__)
 #    include <os/availability.h>
 #else
+#    define __API_AVAILABLE(...)
 #    define API_AVAILABLE(...) /* nothing */
 #endif // __has_include(<os/availability.h>)
 

```