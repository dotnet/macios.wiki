#CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/4564

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIColor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIColor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIColor.h	2018-02-22 20:49:52.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIColor.h	2018-05-31 01:41:01.000000000 -0700
@@ -75,16 +75,16 @@
 @property (readonly) NSString *stringRepresentation;
 
 /* Convenience constant CIColors in the sRGB colorspace. */
-@property (class, strong, readonly) CIColor *blackColor   NS_SWIFT_NAME(black)   NS_AVAILABLE(10_12, 10_0);
-@property (class, strong, readonly) CIColor *whiteColor   NS_SWIFT_NAME(white)   NS_AVAILABLE(10_12, 10_0);
-@property (class, strong, readonly) CIColor *grayColor    NS_SWIFT_NAME(gray)    NS_AVAILABLE(10_12, 10_0);
-@property (class, strong, readonly) CIColor *redColor     NS_SWIFT_NAME(red)     NS_AVAILABLE(10_12, 10_0);
-@property (class, strong, readonly) CIColor *greenColor   NS_SWIFT_NAME(green)   NS_AVAILABLE(10_12, 10_0);
-@property (class, strong, readonly) CIColor *blueColor    NS_SWIFT_NAME(blue)    NS_AVAILABLE(10_12, 10_0);
-@property (class, strong, readonly) CIColor *cyanColor    NS_SWIFT_NAME(cyan)    NS_AVAILABLE(10_12, 10_0);
-@property (class, strong, readonly) CIColor *magentaColor NS_SWIFT_NAME(magenta) NS_AVAILABLE(10_12, 10_0);
-@property (class, strong, readonly) CIColor *yellowColor  NS_SWIFT_NAME(yellow)  NS_AVAILABLE(10_12, 10_0);
-@property (class, strong, readonly) CIColor *clearColor   NS_SWIFT_NAME(clear)   NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *blackColor   NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *whiteColor   NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *grayColor    NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *redColor     NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *greenColor   NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *blueColor    NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *cyanColor    NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *magentaColor NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *yellowColor  NS_AVAILABLE(10_12, 10_0);
+@property (class, strong, readonly) CIColor *clearColor   NS_AVAILABLE(10_12, 10_0);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2018-04-30 15:04:17.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2018-05-19 01:44:47.000000000 -0700
@@ -7,9 +7,9 @@
 #import <CoreImage/CoreImageDefines.h>
 #import <CoreVideo/CoreVideo.h>
 
-#if TARGET_OS_IPHONE && !TARGET_OS_IOSMAC
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
  #import <OpenGLES/EAGL.h>
-#else
+#elif TARGET_OS_OSX
  #import <OpenGL/CGLTypes.h>
 #endif 
 
@@ -28,43 +28,45 @@
 
 /* Keys that may be passed in the dictionary while creating contexts: */
 
+typedef NSString * CIContextOption NS_TYPED_ENUM;
+
 /* A CGColorSpaceRef object defining the color space that images are
  * converted to before rendering into the context. */
-CORE_IMAGE_EXPORT NSString * const kCIContextOutputColorSpace;
+CORE_IMAGE_EXPORT CIContextOption const kCIContextOutputColorSpace;
 
 /* A CGColorSpaceRef object defining the color space in which all
  * intermediate operations are performed. */
-CORE_IMAGE_EXPORT NSString * const kCIContextWorkingColorSpace;
+CORE_IMAGE_EXPORT CIContextOption const kCIContextWorkingColorSpace;
 
 /* An NSNumber with a CIFormat value defining the pixel format to use for intermediate buffers.
 * On iOS GPU the supported values for this key are RGBA8 and RGBAh. If not specified RGBA8 us used.
 * On iOS CPU the only supported value for this key is RGBAf. If not specified RGBAf us used.
 * On OSX GPU the supported values for this key are RGBA8, RGBAh and RGBAf. If not specified RGBAh us used.
 * On OSX CPU the supported values for this key are RGBA8, RGBAh and RGBAf. If not specified RGBAh us used. */
-CORE_IMAGE_EXPORT NSString * const kCIContextWorkingFormat NS_AVAILABLE(10_4,8_0);
+CORE_IMAGE_EXPORT CIContextOption const kCIContextWorkingFormat NS_AVAILABLE(10_4,8_0);
 
 /* A boolean NSNumber controlling the quality of affine downsample operations.
  * @YES implies that more quality is desired.
  * On iOS the default value is @NO.
  * On OSX the default value is @YES. */
-CORE_IMAGE_EXPORT NSString * const kCIContextHighQualityDownsample NS_AVAILABLE(10_11,9_0);
+CORE_IMAGE_EXPORT CIContextOption const kCIContextHighQualityDownsample NS_AVAILABLE(10_11,9_0);
 
 /* A boolean NSNumber controlling whether output renders produce alpha-premultiplied pixels.
  * The default value is @YES. */
-CORE_IMAGE_EXPORT NSString * const kCIContextOutputPremultiplied NS_AVAILABLE(10_4,7_0);
+CORE_IMAGE_EXPORT CIContextOption const kCIContextOutputPremultiplied NS_AVAILABLE(10_4,7_0);
 
 /* A boolean NSNumber controlling how intermediate buffers are cached.
  * If @NO, the context will empty intermediates during and after renders.
  * The default value is @YES. */
-CORE_IMAGE_EXPORT NSString * const kCIContextCacheIntermediates NS_AVAILABLE(10_12,10_0);
+CORE_IMAGE_EXPORT CIContextOption const kCIContextCacheIntermediates NS_AVAILABLE(10_12,10_0);
 
 /* An NSNumber with a boolean value. When @YES the context will use
- * software rendering. */
-CORE_IMAGE_EXPORT NSString * const kCIContextUseSoftwareRenderer;
+ * software rendering on macOS. */
+CORE_IMAGE_EXPORT CIContextOption const kCIContextUseSoftwareRenderer;
 
 /* An NSNumber with a boolean value. When @YES the context will use 
  * low priority rendering on the GPU. */
-CORE_IMAGE_EXPORT NSString * const kCIContextPriorityRequestLow NS_AVAILABLE(10_12, 8_0);
+CORE_IMAGE_EXPORT CIContextOption const kCIContextPriorityRequestLow NS_AVAILABLE(10_12, 8_0);
 
 
 #pragma mark - contextWithCGLContext
@@ -75,22 +77,22 @@
  * it's required to be valid for the lifetime of the CIContext.
  * The colorspace should be set to the colorspace of your target otherwise
  * CI will take the colorspace from the CGLContext if available. */
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 + (CIContext *)contextWithCGLContext:(CGLContextObj)cglctx
 						 pixelFormat:(nullable CGLPixelFormatObj)pixelFormat
 						  colorSpace:(nullable CGColorSpaceRef)colorSpace
-							 options:(nullable NSDictionary<NSString*,id> *)options
-    NS_AVAILABLE_MAC(10_6);
+							 options:(nullable NSDictionary<CIContextOption, id> *)options
+    CI_GL_DEPRECATED_MAC(10_6,10_14);
 #endif
 
 /* DEPRECATED, please use the method above or if you need this
 * for backward capability, make sure that you specify the colorspace
 * in the options dictionary */
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 + (CIContext *)contextWithCGLContext:(CGLContextObj)cglctx
 						 pixelFormat:(nullable CGLPixelFormatObj)pixelFormat
-							 options:(nullable NSDictionary<NSString*,id> *)options
-    NS_DEPRECATED_MAC(10_4,10_6);
+							 options:(nullable NSDictionary<CIContextOption, id> *)options
+    CI_GL_DEPRECATED_MAC(10_4,10_6);
 #endif
 
 
@@ -104,7 +106,7 @@
  * The [context drawImage:...] render methods will render to the CGContext.
  */
 + (CIContext *)contextWithCGContext:(CGContextRef)cgctx
-                            options:(nullable NSDictionary<NSString*,id> *)options
+                            options:(nullable NSDictionary<CIContextOption, id> *)options
     NS_AVAILABLE(10_4,9_0);
 
 
@@ -119,12 +121,12 @@
  * of context.
  */
 
-+ (CIContext *)contextWithOptions:(nullable NSDictionary<NSString*,id> *)options
++ (CIContext *)contextWithOptions:(nullable NSDictionary<CIContextOption, id> *)options
     NS_AVAILABLE(10_4,5_0);
 
 + (CIContext *)context NS_AVAILABLE(10_4,5_0);
 
-- (instancetype)initWithOptions:(nullable NSDictionary<NSString*,id> *)options
+- (instancetype)initWithOptions:(nullable NSDictionary<CIContextOption, id> *)options
 NS_AVAILABLE(10_4,5_0);
 
 - (instancetype)init NS_AVAILABLE(10_4,5_0);
@@ -139,13 +141,13 @@
  *
  * The [context drawImage:...] render methods will render to the EAGLContext.
  */
-#if TARGET_OS_IPHONE
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
 + (CIContext *)contextWithEAGLContext:(EAGLContext *)eaglContext
-    NS_AVAILABLE_IOS(5_0);
+    CI_GL_DEPRECATED_IOS(5_0,12_0);
 
 + (CIContext *)contextWithEAGLContext:(EAGLContext *)eaglContext
-                              options:(nullable NSDictionary<NSString*,id> *)options
-    NS_AVAILABLE_IOS(5_0);
+                              options:(nullable NSDictionary<CIContextOption, id> *)options
+    CI_GL_DEPRECATED_IOS(5_0,12_0);
 #endif
 
 
@@ -157,7 +159,7 @@
 + (CIContext *)contextWithMTLDevice:(id<MTLDevice>)device NS_AVAILABLE(10_11,9_0);
 
 + (CIContext *)contextWithMTLDevice:(id<MTLDevice>)device
-                            options:(nullable NSDictionary<NSString*,id> *)options
+                            options:(nullable NSDictionary<CIContextOption, id> *)options
     NS_AVAILABLE(10_11,9_0);
 
 
@@ -165,11 +167,7 @@
 
 // The working color space of the CIContext
 // The property will be null if the context was created with color management disabled.
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 @property (nullable, nonatomic, readonly) CGColorSpaceRef workingColorSpace NS_AVAILABLE(10_11,9_0);
-#else
-@property (nonatomic, readonly) CGColorSpaceRef workingColorSpace NS_AVAILABLE(10_11,9_0);
-#endif
 
 // The working pixel format of the CIContext used for intermediate buffers
 @property (nonatomic, readonly) CIFormat workingFormat NS_AVAILABLE(10_11,9_0);
@@ -193,15 +191,9 @@
  * the context, then create and return a new CoreGraphics image with
  * the results. The caller is responsible for releasing the returned image.
  * The return value will be null if size is empty or too big. */
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 - (nullable CGImageRef)createCGImage:(CIImage *)image
                             fromRect:(CGRect)fromRect
 CF_RETURNS_RETAINED;
-#else
-- (CGImageRef)createCGImage:(CIImage *)image
-                   fromRect:(CGRect)fromRect
-CF_RETURNS_RETAINED;
-#endif
 
 /* Create a new CGImage from the specified subrect of the image. If
  * non-nil the new image will be created in the specified format and colorspace.
@@ -209,19 +201,11 @@
  * and must match the specified CIFormat.
  * This will return null if fromRect is empty or infinite or the format isn't supported.
  */
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 - (nullable CGImageRef)createCGImage:(CIImage *)image
                             fromRect:(CGRect)fromRect
                               format:(CIFormat)format
                           colorSpace:(nullable CGColorSpaceRef)colorSpace
 CF_RETURNS_RETAINED;
-#else
-- (CGImageRef)createCGImage:(CIImage *)image
-                   fromRect:(CGRect)fromRect
-                     format:(CIFormat)format
-                 colorSpace:(nullable CGColorSpaceRef)colorSpace
-CF_RETURNS_RETAINED;
-#endif
 
 /* Create a new CGImage from the specified subrect of the image.
  * The new CGImageRef will be created in the specified format and colorspace.
@@ -232,35 +216,20 @@
  * If deferred is NO, then the CIImage will be rendered once when this method is called.
  * If deferred is YES, then the CIImage will be rendered whenever the CGImage is rendered.
  */
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 - (nullable CGImageRef)createCGImage:(CIImage *)image
                             fromRect:(CGRect)fromRect
                               format:(CIFormat)format
                           colorSpace:(nullable CGColorSpaceRef)colorSpace
                             deferred:(BOOL)deferred
 CF_RETURNS_RETAINED NS_AVAILABLE(10_12,10_0);
-#else
-- (CGImageRef)createCGImage:(CIImage *)image
-                   fromRect:(CGRect)fromRect
-                     format:(CIFormat)format
-                 colorSpace:(nullable CGColorSpaceRef)colorSpace
-                   deferred:(BOOL)deferred
-CF_RETURNS_RETAINED NS_AVAILABLE(10_12,10_0);
-#endif
 
 /* Create a CoreGraphics layer object suitable for creating content for
  * subsequently rendering into this CI context. The 'info' parameter is
  * passed into CGLayerCreate () as the auxiliaryInfo dictionary.
  * This will return null if size is empty or infinite. */
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 - (nullable CGLayerRef)createCGLayerWithSize:(CGSize)size
                                         info:(nullable CFDictionaryRef)info
 CF_RETURNS_RETAINED NS_DEPRECATED_MAC(10_4,10_11);
-#else
-- (CGLayerRef)createCGLayerWithSize:(CGSize)size
-                               info:(nullable CFDictionaryRef)info
-CF_RETURNS_RETAINED NS_DEPRECATED_MAC(10_4,10_11);
-#endif
 
 /* Render 'image' to the given bitmap.
  * The 'data' parameter must point to at least rowBytes*floor(bounds.size.height) bytes.
@@ -361,30 +330,27 @@
  * shared with other GL resources.  The return value will be null if index is 
  * out of range (e.g. if the device has no offline GPUs).
  */
-#if !TARGET_OS_IPHONE
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
-+ (nullable CIContext *)contextForOfflineGPUAtIndex:(unsigned int)index NS_AVAILABLE_MAC(10_10);
+#if TARGET_OS_OSX
++ (nullable CIContext *)contextForOfflineGPUAtIndex:(unsigned int)index CI_GL_DEPRECATED_MAC(10_10,10_14);
 + (nullable CIContext *)contextForOfflineGPUAtIndex:(unsigned int)index
                                          colorSpace:(nullable CGColorSpaceRef)colorSpace
-                                            options:(nullable NSDictionary<NSString*,id> *)options
-                                      sharedContext:(nullable CGLContextObj)sharedContext NS_AVAILABLE_MAC(10_10);
-#else
-+(CIContext *)contextForOfflineGPUAtIndex:(unsigned int)index NS_AVAILABLE_MAC(10_10);
-+(CIContext *)contextForOfflineGPUAtIndex:(unsigned int)index
-                               colorSpace:(nullable CGColorSpaceRef)colorSpace
-                                  options:(nullable NSDictionary<NSString*,id> *)options
-                            sharedContext:(nullable CGLContextObj)sharedContext NS_AVAILABLE_MAC(10_10);
-#endif
+                                            options:(nullable NSDictionary<CIContextOption, id> *)options
+                                      sharedContext:(nullable CGLContextObj)sharedContext CI_GL_DEPRECATED_MAC(10_10,10_14);
 #endif
 
 
 @end
 
+typedef NSString * CIImageRepresentationOption NS_TYPED_ENUM; 
+
 @interface CIContext (ImageRepresentation)
 
-CORE_IMAGE_EXPORT NSString * const kCIImageRepresentationAVDepthData NS_AVAILABLE(10_13,11_0);
-CORE_IMAGE_EXPORT NSString * const kCIImageRepresentationDepthImage NS_AVAILABLE(10_13,11_0);
-CORE_IMAGE_EXPORT NSString * const kCIImageRepresentationDisparityImage NS_AVAILABLE(10_13,11_0);
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVDepthData NS_AVAILABLE(10_13,11_0);
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDepthImage NS_AVAILABLE(10_13,11_0);
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDisparityImage NS_AVAILABLE(10_13,11_0);
+
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVPortraitEffectsMatte NS_AVAILABLE(10_14,12_0);
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationPortraitEffectsMatteImage NS_AVAILABLE(10_14,12_0);
 
 /* Render a CIImage to TIFF data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -393,27 +359,29 @@
 - (nullable NSData*) TIFFRepresentationOfImage:(CIImage*)image
                                         format:(CIFormat)format
                                     colorSpace:(CGColorSpaceRef)colorSpace
-                                       options:(NSDictionary*)options NS_AVAILABLE(10_12,10_0);
+                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to JPEG data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome. */
 /* Supported options keys are kCGImageDestinationLossyCompressionQuality, */
 /* kCIImageRepresentationAVDepthData, kCIImageRepresentationDepthImage, */
-/* kCIImageRepresentationDisparityImage. */
+/* kCIImageRepresentationDisparityImage, kCIImageRepresentationAVPortraitEffectsMatte, */
+/* kCIImageRepresentationPortraitEffectsMatteImage. */
 - (nullable NSData*) JPEGRepresentationOfImage:(CIImage*)image
                                     colorSpace:(CGColorSpaceRef)colorSpace
-                                       options:(NSDictionary*)options NS_AVAILABLE(10_12,10_0);
+                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to HEIF data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
 /* and must match the specified CIFormat. */
 /* Supported options keys are kCGImageDestinationLossyCompressionQuality, */
 /* kCIImageRepresentationAVDepthData, kCIImageRepresentationDepthImage, */
-/* kCIImageRepresentationDisparityImage. */
+/* kCIImageRepresentationDisparityImage, kCIImageRepresentationAVPortraitEffectsMatte, */
+/* kCIImageRepresentationPortraitEffectsMatteImage. */
 - (nullable NSData*) HEIFRepresentationOfImage:(CIImage*)image
                                         format:(CIFormat)format
                                     colorSpace:(CGColorSpaceRef)colorSpace
-                                       options:(NSDictionary*)options NS_AVAILABLE(10_13_4,11_0);
+                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_13_4,11_0);
 
 /* Render a CIImage to PNG data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -422,7 +390,7 @@
 - (nullable NSData*) PNGRepresentationOfImage:(CIImage*)image
                                        format:(CIFormat)format
                                    colorSpace:(CGColorSpaceRef)colorSpace
-                                      options:(NSDictionary*)options NS_AVAILABLE(10_13,11_0);
+                                      options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_13,11_0);
 
 /* Render a CIImage to TIFF file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -432,7 +400,7 @@
                                   toURL:(NSURL*)url
                                  format:(CIFormat)format
                              colorSpace:(CGColorSpaceRef)colorSpace 
-                                options:(NSDictionary*)options
+                                options:(NSDictionary<CIImageRepresentationOption, id>*)options
                                   error:(NSError **)errorPtr NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to PNG file. Image must have a finite non-empty extent. */
@@ -443,18 +411,19 @@
                                  toURL:(NSURL*)url
                                 format:(CIFormat)format
                             colorSpace:(CGColorSpaceRef)colorSpace
-                               options:(NSDictionary*)options
+                               options:(NSDictionary<CIImageRepresentationOption, id>*)options
                                  error:(NSError **)errorPtr NS_AVAILABLE(10_13,11_0);
 
 /* Render a CIImage to JPEG file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome. */
 /* Supported options keys are kCGImageDestinationLossyCompressionQuality, */
 /* kCIImageRepresentationAVDepthData, kCIImageRepresentationDepthImage, */
-/* kCIImageRepresentationDisparityImage. */
+/* kCIImageRepresentationDisparityImage, kCIImageRepresentationAVPortraitEffectsMatte, */
+/* kCIImageRepresentationPortraitEffectsMatteImage. */
 - (BOOL) writeJPEGRepresentationOfImage:(CIImage*)image
                                   toURL:(NSURL*)url
                              colorSpace:(CGColorSpaceRef)colorSpace
-                                options:(NSDictionary*)options
+                                options:(NSDictionary<CIImageRepresentationOption, id>*)options
                                   error:(NSError **)errorPtr NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to HEIF file. Image must have a finite non-empty extent. */
@@ -462,12 +431,13 @@
 /* and must match the specified CIFormat. */
 /* Supported options keys are kCGImageDestinationLossyCompressionQuality, */
 /* kCIImageRepresentationAVDepthData, kCIImageRepresentationDepthImage, */
-/* kCIImageRepresentationDisparityImage. */
+/* kCIImageRepresentationDisparityImage, kCIImageRepresentationAVPortraitEffectsMatte, */
+/* kCIImageRepresentationPortraitEffectsMatteImage. */
 - (BOOL) writeHEIFRepresentationOfImage:(CIImage*)image
                                   toURL:(NSURL*)url
                                  format:(CIFormat)format
                              colorSpace:(CGColorSpaceRef)colorSpace
-                                options:(NSDictionary*)options
+                                options:(NSDictionary<CIImageRepresentationOption, id>*)options
                                   error:(NSError **)errorPtr NS_AVAILABLE(10_13_4,11_0);
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIDetector.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIDetector.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIDetector.h	2018-02-22 20:49:52.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIDetector.h	2018-05-31 01:40:24.000000000 -0700
@@ -32,17 +32,10 @@
  The detector may do image processing in this context and if the image is on the GPU and the specified context is a GPU context this may avoid additional upload to / download from the GPU. If the input image is on the CPU (or the output from a CPU based context) specifying a GPU based context (or vice versa) may reduce performance.
 
  The options parameter lets you optinally specify a accuracy / performance tradeoff. Can be nil or an empty dictionary. */
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 + (nullable CIDetector *)detectorOfType:(NSString*)type
                                 context:(nullable CIContext *)context
                                 options:(nullable NSDictionary<NSString *,id> *)options
     NS_AVAILABLE(10_7, 5_0);
-#else
-+ (CIDetector *)detectorOfType:(NSString*)type
-                      context:(nullable CIContext *)context
-                      options:(nullable NSDictionary<NSString *,id> *)options
-    NS_AVAILABLE(10_7, 5_0);
-#endif
 
 /** Returns an array of CIFeature instances in the given image.
  The array is sorted by confidence, highest confidence first. */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFeature.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFeature.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFeature.h	2018-04-30 15:03:37.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFeature.h	2018-05-30 21:11:22.000000000 -0700
@@ -127,11 +127,7 @@
 @property (readonly) CGPoint bottomLeft;
 @property (readonly) CGPoint bottomRight;
 
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 @property (nullable, readonly) NSString* messageString;
-#else
-@property (readonly) NSString* messageString;
-#endif
 
 @property (nullable, readonly) CIQRCodeDescriptor *symbolDescriptor NS_AVAILABLE(10_13, 11_0);
 
@@ -151,11 +147,7 @@
 @property (readonly) CGPoint topRight;
 @property (readonly) CGPoint bottomLeft;
 @property (readonly) CGPoint bottomRight;
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 @property (nullable, readonly) NSArray *subFeatures;
-#else
-@property (readonly) NSArray *subFeatures;
-#endif
 
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilter.h	2018-04-30 15:03:37.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilter.h	2018-05-30 21:11:22.000000000 -0700
@@ -159,6 +159,7 @@
 CORE_IMAGE_EXPORT NSString * const kCIInputImageKey NS_AVAILABLE(10_5, 5_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputDepthImageKey NS_AVAILABLE(10_13, 11_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputDisparityImageKey NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputAmountKey NS_AVAILABLE(10_14, 12_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputTimeKey NS_AVAILABLE(10_5, 7_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputTransformKey NS_AVAILABLE(10_5, 7_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputScaleKey NS_AVAILABLE(10_5, 7_0);
@@ -179,6 +180,7 @@
 CORE_IMAGE_EXPORT NSString * const kCIInputWeightsKey NS_AVAILABLE(10_11, 9_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputGradientImageKey NS_AVAILABLE(10_5, 9_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputMaskImageKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputMatteImageKey NS_AVAILABLE(10_14, 12_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputShadingImageKey NS_AVAILABLE(10_5, 9_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputTargetImageKey NS_AVAILABLE(10_5, 7_0);
 CORE_IMAGE_EXPORT NSString * const kCIInputExtentKey NS_AVAILABLE(10_5, 7_0);
@@ -316,15 +318,9 @@
    The parameters of other filter classes will not be serialized.
    The return value will be null if none of the filters can be serialized.
  */
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 + (nullable NSData*)serializedXMPFromFilters:(NSArray<CIFilter *> *)filters
                             inputImageExtent:(CGRect)extent
     NS_AVAILABLE(10_9, 6_0);
-#else
-+ (NSData*)serializedXMPFromFilters:(NSArray<CIFilter *> *)filters
-                   inputImageExtent:(CGRect)extent
-    NS_AVAILABLE(10_9, 6_0);
-#endif
 
 /* Return an array of CIFilters de-serialized from XMP data.
  */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2018-04-30 15:03:37.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2018-05-31 01:40:24.000000000 -0700
@@ -10,7 +10,7 @@
 #import <CoreVideo/CoreVideo.h>
 #import <ImageIO/ImageIO.h>
 
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 #import <IOSurface/IOSurface.h>
 #elif !TARGET_OS_SIMULATOR
 #import <IOSurface/IOSurfaceRef.h>
@@ -20,13 +20,14 @@
 
 @class CIContext, CIFilterShape, CIColor, CIFilter;
 @class AVDepthData;
+@class AVPortraitEffectsMatte;
 
 @protocol MTLTexture;
 
 NS_CLASS_AVAILABLE(10_4, 5_0)
 @interface CIImage : NSObject <NSSecureCoding, NSCopying>
 {
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX || 0
     void *_state;
 #endif
 	void *_priv;
@@ -34,7 +35,7 @@
 
 /* Pixel formats. */
 
-typedef int CIFormat;
+typedef int CIFormat NS_TYPED_ENUM;
 
 CORE_IMAGE_EXPORT CIFormat kCIFormatARGB8 NS_AVAILABLE(10_4, 6_0);
 CORE_IMAGE_EXPORT CIFormat kCIFormatBGRA8;
@@ -78,14 +79,16 @@
    to modify the default behavior of how CIImages are created.
 */
 
+typedef NSString * CIImageOption NS_TYPED_ENUM;
+
 /* A CGColorSpaceRef defining the color space of the image. This value
  * overrides the image's implicit color space.
  * If [NSNull null] then dont color manage the image. */
-CORE_IMAGE_EXPORT NSString * const kCIImageColorSpace;
+CORE_IMAGE_EXPORT CIImageOption const kCIImageColorSpace;
 
 /* A boolean value specifying whether the image should sampled using "nearest neighbor" 
  * behavior.  If not specified, the image will be sampled using "linear sampling" */
-CORE_IMAGE_EXPORT NSString * const kCIImageNearestSampling NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageNearestSampling NS_AVAILABLE(10_13, 11_0);
 
 
 /* A NSDictionary of metadata properties to pass to CIImage initialization methods.
@@ -93,7 +96,7 @@
  *   If this option is not specified, the properties will be set to CGImageSourceCopyPropertiesAtIndex.
  *   If this option is [NSNull null], the properties will be set to nil.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageProperties NS_AVAILABLE(10_8, 5_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageProperties NS_AVAILABLE(10_8, 5_0);
 
 
 /* A boolean value specifying whether the image should transformed according to orientation metadata properties.
@@ -104,33 +107,34 @@
  *   If this option not present or the value is @NO, then the image will not be transformed
  *   and the orientation metadata will left unaltered.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageApplyOrientationProperty NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageApplyOrientationProperty NS_AVAILABLE(10_13, 11_0);
 
 
-CORE_IMAGE_EXPORT NSString * const kCIImageTextureTarget NS_AVAILABLE_MAC(10_9);
-CORE_IMAGE_EXPORT NSString * const kCIImageTextureFormat NS_AVAILABLE_MAC(10_9);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageTextureTarget CI_GL_DEPRECATED_MAC(10_9,10_14);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageTextureFormat CI_GL_DEPRECATED_MAC(10_9,10_14);
 
 
-/* The kCIImageAuxiliaryDepth or kCIImageAuxiliaryDisparity keys can be passed to the methods:
+/* The kCIImageAuxiliaryDepth or kCIImageAuxiliaryDisparity or kCIImageAuxiliaryPortraitEffectsMatte keys can be passed to the methods:
  + [CIImage imageWithContentsOfURL:options:]
  + [CIImage imageWithData:options:]
- If the value of one of these keys is @YES, the auxiliary image be return instead of the primary image.
+ If the value of one of these keys is @YES, the auxiliary image be returned instead of the primary image.
  If an auxiliary image is not present, then nil will be returned.
  The returned image will be a half float monochrome image.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageAuxiliaryDepth NS_AVAILABLE(10_13, 11_0);
-CORE_IMAGE_EXPORT NSString * const kCIImageAuxiliaryDisparity NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDepth NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDisparity NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryPortraitEffectsMatte NS_AVAILABLE(10_14, 12_0);
 
 
 /* Creates a new image from the contents of 'image'. */
 + (CIImage *)imageWithCGImage:(CGImageRef)image;
 + (CIImage *)imageWithCGImage:(CGImageRef)image
-                      options:(nullable NSDictionary<NSString *,id> *)options;
+                      options:(nullable NSDictionary<CIImageOption, id> *)options;
 
 /* Creates a new image from the contents of 'layer'. */
 + (CIImage *)imageWithCGLayer:(CGLayerRef)layer NS_DEPRECATED_MAC(10_4,10_11);
 + (CIImage *)imageWithCGLayer:(CGLayerRef)layer
-                      options:(nullable NSDictionary<NSString *,id> *)options NS_DEPRECATED_MAC(10_4,10_11);
+                      options:(nullable NSDictionary<CIImageOption, id> *)options NS_DEPRECATED_MAC(10_4,10_11);
 
 /* Creates a new image whose bitmap data is from 'data'. Each row contains 'bytesPerRow'
  * bytes. The dimensions of the image are defined by 'size'. 'format' defines
@@ -150,7 +154,7 @@
 + (CIImage *)imageWithTexture:(unsigned int)name
                          size:(CGSize)size
                       flipped:(BOOL)flipped
-                   colorSpace:(nullable CGColorSpaceRef)colorSpace NS_AVAILABLE(10_4, 6_0);
+                   colorSpace:(nullable CGColorSpaceRef)colorSpace CI_GL_DEPRECATED(10_4,10_14, 6_0,12_0);
 
 /* In the options dictionary you can specify the following:
  * - kCIImageColorSpace which should be a CGColorSpaceRef or [NSNull null]
@@ -160,42 +164,37 @@
 + (CIImage *)imageWithTexture:(unsigned int)name
                          size:(CGSize)size
                       flipped:(BOOL)flipped
-                      options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE_MAC(10_9);
+                      options:(nullable NSDictionary<CIImageOption, id> *)options CI_GL_DEPRECATED_MAC(10_9,10_14);
 
 /* Creates a new image referencing the contents of the Metal texture object.
  * The texture type must be MTLTextureType2D and the texture format must be unsigned normalized or floating-point.
  * When rendering a CIImage referencing this Metal texture, there should not be any uncommitted Metal comand buffers writing to the texture. */
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 + (nullable CIImage *)imageWithMTLTexture:(id<MTLTexture>)texture
-                                  options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_11, 9_0);
-#else
-+ (CIImage *)imageWithMTLTexture:(id<MTLTexture>)texture
-                         options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_11, 9_0);
-#endif
+                                  options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 9_0);
 
 + (nullable CIImage *)imageWithContentsOfURL:(NSURL *)url;
 + (nullable CIImage *)imageWithContentsOfURL:(NSURL *)url
-                                     options:(nullable NSDictionary<NSString *,id> *)options;
+                                     options:(nullable NSDictionary<CIImageOption, id> *)options;
 
 + (nullable CIImage *)imageWithData:(NSData *)data;
 + (nullable CIImage *)imageWithData:(NSData *)data
-                            options:(nullable NSDictionary<NSString *,id> *)options;
+                            options:(nullable NSDictionary<CIImageOption, id> *)options;
 
 /* Creates a new image whose data is from the contents of a CVImageBuffer. */
 + (CIImage *)imageWithCVImageBuffer:(CVImageBufferRef)imageBuffer NS_AVAILABLE(10_4, 9_0);
 + (CIImage *)imageWithCVImageBuffer:(CVImageBufferRef)imageBuffer
-                            options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_4, 9_0);
+                            options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_4, 9_0);
 
 /* Creates a new image whose data is from the contents of a CVPixelBufferRef. */
 + (CIImage *)imageWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer NS_AVAILABLE(10_11, 5_0);
 + (CIImage *)imageWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer
-                            options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_11, 5_0);
+                            options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 5_0);
 
 #if !TARGET_OS_SIMULATOR
 /* Creates a new image from the contents of an IOSurface. */
 + (CIImage *)imageWithIOSurface:(IOSurfaceRef)surface NS_AVAILABLE(10_6, 5_0);
 + (CIImage *)imageWithIOSurface:(IOSurfaceRef)surface
-                        options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_6, 5_0);
+                        options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_6, 5_0);
 #endif
 
 /* Return or initialize a new image with an infinite amount of the color
@@ -209,17 +208,17 @@
 
 - (instancetype)initWithCGImage:(CGImageRef)image;
 - (instancetype)initWithCGImage:(CGImageRef)image
-                        options:(nullable NSDictionary<NSString *,id> *)options;
+                        options:(nullable NSDictionary<CIImageOption, id> *)options;
 
 - (instancetype)initWithCGLayer:(CGLayerRef)layer
     NS_DEPRECATED_MAC(10_4,10_11,"Use initWithCGImage: instead.");
 - (instancetype)initWithCGLayer:(CGLayerRef)layer
-                        options:(nullable NSDictionary<NSString *,id> *)options
+                        options:(nullable NSDictionary<CIImageOption, id> *)options
     NS_DEPRECATED_MAC(10_4,10_11,"Use initWithCGImage:options instead.");
 
 - (nullable instancetype)initWithData:(NSData *)data;
 - (nullable instancetype)initWithData:(NSData *)data
-                              options:(nullable NSDictionary<NSString *,id> *)options;
+                              options:(nullable NSDictionary<CIImageOption, id> *)options;
 
 - (instancetype)initWithBitmapData:(NSData *)data
                        bytesPerRow:(size_t)bytesPerRow
@@ -230,47 +229,42 @@
 - (instancetype)initWithTexture:(unsigned int)name
                            size:(CGSize)size
                         flipped:(BOOL)flipped
-                     colorSpace:(nullable CGColorSpaceRef)colorSpace NS_AVAILABLE(10_4, 6_0);
+                     colorSpace:(nullable CGColorSpaceRef)colorSpace CI_GL_DEPRECATED(10_4,10_14, 6_0,12_0);
 
 - (instancetype)initWithTexture:(unsigned int)name
                            size:(CGSize)size
                         flipped:(BOOL)flipped
-                        options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE_MAC(10_9);
+                        options:(nullable NSDictionary<CIImageOption, id> *)options CI_GL_DEPRECATED_MAC(10_9,10_14);
 
 // initWithMTLTexture will return nil if textureType is not MTLTextureType2D.
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 - (nullable instancetype)initWithMTLTexture:(id<MTLTexture>)texture
-                                    options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_11, 9_0);
-#else
-- (instancetype)initWithMTLTexture:(id<MTLTexture>)texture
-                           options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_11, 9_0);
-#endif
+                                    options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 9_0);
 
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)url;
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)url
-                                       options:(nullable NSDictionary<NSString *,id> *)options;
+                                       options:(nullable NSDictionary<CIImageOption, id> *)options;
 
 #if !TARGET_OS_SIMULATOR
 - (instancetype)initWithIOSurface:(IOSurfaceRef)surface NS_AVAILABLE(10_6, 5_0);
 
 - (instancetype)initWithIOSurface:(IOSurfaceRef)surface
-                          options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_6, 5_0);
+                          options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_6, 5_0);
 #endif
 
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 - (instancetype)initWithIOSurface:(IOSurfaceRef)surface
                             plane:(size_t)plane
                            format:(CIFormat)format
-                          options:(nullable NSDictionary<NSString *,id> *)options NS_DEPRECATED_MAC(10_9,10_11);
+                          options:(nullable NSDictionary<CIImageOption, id> *)options NS_DEPRECATED_MAC(10_9,10_11);
 #endif
 
 - (instancetype)initWithCVImageBuffer:(CVImageBufferRef)imageBuffer NS_AVAILABLE(10_4, 9_0);
 - (instancetype)initWithCVImageBuffer:(CVImageBufferRef)imageBuffer
-                              options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_4, 9_0);
+                              options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_4, 9_0);
 
 - (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer NS_AVAILABLE(10_11, 5_0);
 - (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer
-                              options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_11, 5_0);
+                              options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 5_0);
 
 - (instancetype)initWithColor:(CIColor *)color;
 
@@ -324,13 +318,11 @@
 
 /* Return a new image by color matching from the colorSpace to the context's working space.
  * This method will return nil if the CGColorSpace is not kCGColorSpaceModelRGB. */
-- (nullable CIImage *)imageByColorMatchingColorSpaceToWorkingSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0)
-  NS_SWIFT_NAME(matchedToWorkingSpace(from:));
+- (nullable CIImage *)imageByColorMatchingColorSpaceToWorkingSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by color matching from the context's working space to the colorSpace.
  * This method will return nil if the CGColorSpace is not kCGColorSpaceModelRGB. */
-- (nullable CIImage *)imageByColorMatchingWorkingSpaceToColorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0)
-  NS_SWIFT_NAME(matchedFromWorkingSpace(to:));
+- (nullable CIImage *)imageByColorMatchingWorkingSpaceToColorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by multiplying the receiver's RGB values by its alpha. */
 - (CIImage *)imageByPremultiplyingAlpha NS_AVAILABLE(10_12, 10_0);
@@ -348,12 +340,18 @@
 - (CIImage *)imageBySettingProperties:(NSDictionary*)properties NS_AVAILABLE(10_12, 10_0);
 
 /* Returns a new image by changing the receiver's sample mode to bilinear interpolation. */
-- (CIImage *)imageBySamplingLinear NS_AVAILABLE(10_13, 11_0)
-  NS_SWIFT_NAME(samplingLinear());
+- (CIImage *)imageBySamplingLinear NS_AVAILABLE(10_13, 11_0);
 
 /* Returns a new image by changing the receiver's sample mode to nearest neighbor. */
-- (CIImage *)imageBySamplingNearest NS_AVAILABLE(10_13, 11_0)
-  NS_SWIFT_NAME(samplingNearest());
+- (CIImage *)imageBySamplingNearest NS_AVAILABLE(10_13, 11_0);
+
+/* Returns a new image that inserts a intermediate that is cacheable
+ * according to the CIContext's kCIContextCacheIntermediates option.  */
+- (CIImage *)imageByInsertingIntermediate NS_AVAILABLE(10_14, 12_0);
+
+/* Returns a new image that inserts a intermediate that is cacheable
+ * independent of the CIContext's kCIContextCacheIntermediates option.  */
+- (CIImage *)imageByInsertingIntermediate:(BOOL)cache NS_AVAILABLE(10_14, 12_0);
 
 /* Return a rect the defines the bounds of non-(0,0,0,0) pixels */
 @property (NS_NONATOMIC_IOSONLY, readonly) CGRect extent;
@@ -383,10 +381,6 @@
  * Otherwise this property will be nil and calling [CIContext createCGImage:fromRect:] is recommended. */
 @property (nonatomic, readonly, nullable) CGImageRef CGImage NS_AVAILABLE(10_12,10_0);
 
-/* Returns a AVDepthData if the CIImage was created with [CIImage imageWithData] or [CIImage imageWithContentsOfURL] and.
- * one the options kCIImageAuxiliaryDepth or kCIImageAuxiliaryDisparity. */
-@property (nonatomic, readonly, nullable) AVDepthData *depthData NS_AVAILABLE(10_13,11_0);
-
 /* Returns the rectangle of 'image' that is required to render the
  * rectangle 'rect' of the receiver.  This may return a null rect. */
 - (CGRect)regionOfInterestForImage:(CIImage *)image
@@ -399,6 +393,8 @@
 
 /* Image auto adjustment keys. */
 
+typedef NSString * CIImageAutoAdjustmentOption NS_TYPED_ENUM;
+
 /* These are the options dictionary keys which can be specified when calling
  * the autoAdjustmentFiltersWithOptions: method.
  */
@@ -406,28 +402,28 @@
 /* If CFBoolean value is false then dont attempt to apply enhancement filters.
  * If not specified, the option is assumed to be present and true.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageAutoAdjustEnhance NS_AVAILABLE(10_8, 5_0);
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustEnhance NS_AVAILABLE(10_8, 5_0);
 
 /* If CFBoolean value is false then dont attempt to apply red eye filter.
  * If not specified, the option is assumed to be present and true.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageAutoAdjustRedEye NS_AVAILABLE(10_8, 5_0);
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustRedEye NS_AVAILABLE(10_8, 5_0);
 
 /* If value is an array of detected CIFeatures, then use these features
  * to determine the AutoAdjustEnhance and or AutoAdjustRedEye filters.
  * If not specified, receiver will call CIDetector.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageAutoAdjustFeatures NS_AVAILABLE(10_8, 5_0);
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustFeatures NS_AVAILABLE(10_8, 5_0);
 
 /* If CFBoolean value is false then don't attempt to apply crop filter.
  * If not specified, the option is assumed to be present and false.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageAutoAdjustCrop NS_AVAILABLE(10_10, 8_0);
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustCrop NS_AVAILABLE(10_10, 8_0);
 
 /* If CFBoolean value is false then don't attempt to apply auto-level.
  * If not specified, the option is assumed to be present and false.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageAutoAdjustLevel NS_AVAILABLE(10_10, 8_0);
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustLevel NS_AVAILABLE(10_10, 8_0);
 
 
 /* Return an array of filters to apply to an image to improve its
@@ -440,9 +436,46 @@
  * still be based on those of the sender image.
  */
 - (NSArray<CIFilter *> *)autoAdjustmentFilters NS_AVAILABLE(10_8, 5_0);
-- (NSArray<CIFilter *> *)autoAdjustmentFiltersWithOptions:(nullable NSDictionary<NSString *,id> *)options
+- (NSArray<CIFilter *> *)autoAdjustmentFiltersWithOptions:(nullable NSDictionary<CIImageAutoAdjustmentOption, id> *)options
     NS_AVAILABLE(10_8, 5_0);
 
 @end
 
+@interface CIImage (AVDepthData)
+
+/* Returns a AVDepthData if the CIImage was created with [CIImage imageWithData] or [CIImage imageWithContentsOfURL] and.
+ * one the options kCIImageAuxiliaryDepth or kCIImageAuxiliaryDisparity. */
+@property (nonatomic, readonly, nullable) AVDepthData *depthData NS_AVAILABLE(10_13,11_0);
+
+-(nullable instancetype) initWithDepthData:(AVDepthData *)data
+                                   options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_13, 11_0);
+
+-(nullable instancetype)initWithDepthData:(AVDepthData *)data NS_AVAILABLE(10_13, 11_0);
+
++(nullable instancetype)imageWithDepthData:(AVDepthData *)data
+                                   options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_13, 11_0);
+
++(nullable instancetype)imageWithDepthData:(AVDepthData *)data NS_AVAILABLE(10_13, 11_0);
+
+@end
+
+
+@interface CIImage (AVPortraitEffectsMatte)
+
+/* Returns a AVPortraitEffectsMatte if the CIImage was created with [CIImage imageWithData] or [CIImage imageWithContentsOfURL] and.
+ * one the options kCIImageAuxiliaryPortraitEffectsMatte. */
+@property (nonatomic, readonly, nullable) AVPortraitEffectsMatte *portraitEffectsMatte NS_AVAILABLE(10_14,12_0);
+
+-(nullable instancetype) initWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte
+                                             options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_14, 12_0);
+
+-(nullable instancetype)initWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte NS_AVAILABLE(10_13, 11_0);
+
++(nullable instancetype)imageWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte
+                                            options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_14, 12_0);
+
++(nullable instancetype)imageWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte NS_AVAILABLE(10_14, 12_0);
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageAccumulator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageAccumulator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageAccumulator.h	2018-04-30 15:04:17.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageAccumulator.h	2018-05-30 21:10:56.000000000 -0700
@@ -20,7 +20,6 @@
    If no color space is specified, no color matching is done. 
    The return values will be null if the format is unsupported or the extent is too big.
 */
-#if !defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH) && SWIFT_SDK_OVERLAY_COREIMAGE_EPOCH >= 2)
 + (nullable instancetype)imageAccumulatorWithExtent:(CGRect)extent
                                              format:(CIFormat)format;
 
@@ -36,23 +35,6 @@
                                  format:(CIFormat)format
                              colorSpace:(CGColorSpaceRef)colorSpace
 NS_AVAILABLE(10_7, 9_0);
-#else
-+ (instancetype)imageAccumulatorWithExtent:(CGRect)extent
-                                    format:(CIFormat)format;
-
-+ (instancetype)imageAccumulatorWithExtent:(CGRect)extent
-                                    format:(CIFormat)format
-                                colorSpace:(CGColorSpaceRef)colorSpace
-NS_AVAILABLE(10_7, 9_0);
-
-- (instancetype)initWithExtent:(CGRect)extent
-                        format:(CIFormat)format;
-
-- (instancetype)initWithExtent:(CGRect)extent
-                        format:(CIFormat)format
-                    colorSpace:(CGColorSpaceRef)colorSpace
-NS_AVAILABLE(10_7, 9_0);
-#endif
 
 /* Return the extent of the accumulator. */
 @property (readonly) CGRect extent;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h	2018-04-30 15:04:17.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h	2018-05-19 01:44:47.000000000 -0700
@@ -7,7 +7,7 @@
 
 #import <CoreImage/CIImage.h>
 
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 #import <IOSurface/IOSurface.h>
 #elif !TARGET_OS_SIMULATOR
 #import <IOSurface/IOSurfaceRef.h>
@@ -62,6 +62,7 @@
 
 // Override this class method if you want your any of the inputs to be in a specific supported CIPixelFormat.
 // The format must be one of kCIFormatBGRA8, kCIFormatRGBAh, kCIFormatRGBAf or kCIFormatR8.
+// On iOS 12 and macOS 10.14, the formats kCIFormatRh and kCIFormatRf are also supported.
 // If the requested inputFormat is 0, then the input will be a supported format that best
 // matches the rendering context's workingFormat.
 //
@@ -74,6 +75,7 @@
 
 // Override this class property if you want your processor's output to be in a specific supported CIPixelFormat.
 // The format must be one of kCIFormatBGRA8, kCIFormatRGBAh, kCIFormatRGBAf or kCIFormatR8.
+// On iOS 12 and macOS 10.14, the formats kCIFormatRh and kCIFormatRf are also supported.
 // If the outputFormat is 0, then the output will be a supported format that best
 // matches the rendering context's workingFormat.
 //
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2018-04-30 15:04:17.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2018-05-31 01:41:01.000000000 -0700
@@ -129,7 +129,7 @@
  * The function must take a __sample argument for each input image.
  * Additional arguments can be of type float, vec2, vec3, vec4, or __color.
  * The destination pixel location is obtained by calling destCoord().
- * The kernel should not call sample(), sampleCoord(), or samplerTransform().
+ * The kernel should not call sample(), samplerCoord(), or samplerTransform().
  * The function must return a vec4 pixel color.
  */
 NS_CLASS_AVAILABLE(10_11, 8_0)
@@ -167,7 +167,7 @@
  *
  * Additional arguments can be of type float, vec2, vec3, vec4.
  * The destination pixel location is obtained by calling destCoord().
- * The kernel should not call sample(), sampleCoord(), or samplerTransform().
+ * The kernel should not call sample(), samplerCoord(), or samplerTransform().
  * The function must return a vec2 source location.
  */
 NS_CLASS_AVAILABLE(10_11, 8_0)
@@ -214,7 +214,7 @@
  * The first argument represents the value of the source pixel and the second 
  * represents that of the old destination. The vec4 returned by the kernel will 
  * be the new destination color.
- * The kernel should not call sample(), sampleCoord(), or samplerTransform().
+ * The kernel should not call sample(), samplerCoord(), or samplerTransform().
  * The function must return a vec4 pixel color.
  */
 NS_CLASS_AVAILABLE(10_13, 11_0)
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernelMetalLib.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernelMetalLib.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernelMetalLib.h	2018-04-30 15:04:17.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernelMetalLib.h	2018-05-31 01:40:24.000000000 -0700
@@ -9,6 +9,14 @@
 #ifndef CIKERNELMETALLIB_H
 #define CIKERNELMETALLIB_H
 
+#ifndef __CIKERNEL_METAL_VERSION__ // if not explicitly defined already
+    #if (__ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__ >= 101400 || __ENVIRONMENT_IPHONE_OS_VERSION_MIN_REQUIRED__ >= 120000 || __ENVIRONMENT_TV_OS_VERSION_MIN_REQUIRED__ >= 120000)
+        #define __CIKERNEL_METAL_VERSION__ 200 // compatible w/ macOS 10.14/iOS 12.0/tvOS 12.0 or later
+    #else
+        #define __CIKERNEL_METAL_VERSION__ 100 // compatible w/ macOS 10.13/iOS 11.0/tvOS 11.0 or later
+    #endif
+#endif
+
 #include <metal_stdlib>
 
 namespace coreimage
@@ -17,6 +25,10 @@
     
     typedef float4 sample_t;
     
+#if __CIKERNEL_METAL_VERSION__ >= 200
+    typedef half4 sample_h;
+#endif
+    
     //MARK: - Sampler
     
     typedef struct
@@ -38,6 +50,21 @@
         inline float2 origin() const { return extent().xy; }
         inline float2 size() const { return extent().zw; }
         
+#if __CIKERNEL_METAL_VERSION__ >= 200
+        // Returns four samples (placed in CCW order starting with sample to the lower left) that would be used for bilinear interpolation when sampling at the position p,
+        // where p is specified in sampler space.
+        float4 gatherX(float2 p) const;
+        float4 gatherY(float2 p) const;
+        float4 gatherZ(float2 p) const;
+        float4 gatherW(float2 p) const;
+        
+        // Returns four (unordered) samples that would be used for bilinear interpolation when sampling at the position p, where p is specified in sampler space.
+        float4 gatherX_unordered(float2 p) const;
+        float4 gatherY_unordered(float2 p) const;
+        float4 gatherZ_unordered(float2 p) const;
+        float4 gatherW_unordered(float2 p) const;
+#endif
+        
     private:
         texture2d<float, access::sample> t;
         sampler s;
@@ -46,6 +73,48 @@
         
     } sampler;
     
+#if __CIKERNEL_METAL_VERSION__ >= 200
+    typedef struct
+    {
+        // Returns the pixel value produced from sampler at the position p, where p is specified in sampler space.
+        half4 sample(float2 p) const;
+        
+        // Returns the position in the coordinate space of the source that is associated with the position defined in working-space coordinates.
+        float2 transform(float2 p) const;
+        
+        // Returns the position, in sampler space, of the sampler that is associated with the current output pixel (that is, after any transformation matrix
+        // associated with sampler is applied). The sample space refers to the coordinate space of that you are texturing from. Note that if your source data is tiled,
+        // the sample coordinate will have an offset (dx/dy). You can convert a destination location to the sampler location using the transform function.
+        float2 coord() const;
+        
+        // Returns the extent of the sampler in world coordinates, as a four-element vector [x, y, width, height].
+        float4 extent() const;
+        
+        inline float2 origin() const { return extent().xy; }
+        inline float2 size() const { return extent().zw; }
+        
+        // Returns four samples (placed in CCW order starting with sample to the lower left) that would be used for bilinear interpolation when sampling at the position p,
+        // where p is specified in sampler space.
+        half4 gatherX(float2 p) const;
+        half4 gatherY(float2 p) const;
+        half4 gatherZ(float2 p) const;
+        half4 gatherW(float2 p) const;
+        
+        // Returns four (unordered) samples that would be used for bilinear interpolation when sampling at the position p, where p is specified in sampler space.
+        half4 gatherX_unordered(float2 p) const;
+        half4 gatherY_unordered(float2 p) const;
+        half4 gatherZ_unordered(float2 p) const;
+        half4 gatherW_unordered(float2 p) const;
+        
+    private:
+        texture2d<half, access::sample> t;
+        metal::sampler s;
+        constant float4x4& m;
+        float2 dc;
+        
+    } sampler_h;
+#endif
+    
     // Global equivalents of sampler struct member functions, to facilitate porting of non-Metal legacy CI kernels.
     
     // Equivalent to src.sample(p)
@@ -79,6 +148,47 @@
         
     } destination;
     
+#if __CIKERNEL_METAL_VERSION__ >= 200
+    namespace group
+    {
+        typedef struct
+        {
+            // Returns the position, in working space coordinates, of the pixel currently being computed.
+            // The destination space refers to the coordinate space of the image you are rendering.
+            inline float2 coord() const { return c; }
+            
+            // Writes 4 color values to the destination texture for the current 2x2 group of pixels.
+            void write(float4 v0, float4 v1, float4 v2, float4 v3);
+            
+        private:
+            float2 c;
+            uint2 gid;
+            float4 r;
+            float4x4 m;
+            texture2d<float, access::write> t;
+            
+        } __attribute__((packed)) destination;
+        
+        typedef struct
+        {
+            // Returns the position, in working space coordinates, of the pixel currently being computed.
+            // The destination space refers to the coordinate space of the image you are rendering.
+            inline float2 coord() const { return c; }
+            
+            // Writes 4 color values to the destination texture for the current 2x2 group of pixels.
+            void write(half4 v0, half4 v1, half4 v2, half4 v3);
+            
+        private:
+            float2 c;
+            uint2 gid;
+            float4 r;
+            float4x4 m;
+            texture2d<half, access::write> t;
+            
+        } __attribute__((packed)) destination_h;
+    }
+#endif
+    
     //MARK: - Common Functions
     
     float4 premultiply(float4 s);
@@ -87,6 +197,14 @@
     float3 srgb_to_linear(float3 s);
     float3 linear_to_srgb(float3 s);
     
+#if __CIKERNEL_METAL_VERSION__ >= 200
+    half4 premultiply(half4 s);
+    half4 unpremultiply(half4 s);
+
+    half3 srgb_to_linear(half3 s);
+    half3 linear_to_srgb(half3 s);
+#endif
+    
     //MARK: - Relational Functions
     
     // for each component, returns x < 0 ? y : z
@@ -95,6 +213,13 @@
     float3 compare(float3 x, float3 y, float3 z);
     float4 compare(float4 x, float4 y, float4 z);
     
+#if __CIKERNEL_METAL_VERSION__ >= 200
+    half   compare(half   x, half   y, half   z);
+    half2  compare(half2  x, half2  y, half2  z);
+    half3  compare(half3  x, half3  y, half3  z);
+    half4  compare(half4  x, half4  y, half4  z);
+#endif
+    
     //MARK: - Math Functions
     
     float2 cossin(float x);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRAWFilter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRAWFilter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRAWFilter.h	2018-04-30 16:18:48.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRAWFilter.h	2018-05-19 01:44:47.000000000 -0700
@@ -13,34 +13,36 @@
 @class NSDictionary;
 @class NSData;
 
+typedef NSString * CIRAWFilterOption NS_TYPED_ENUM;
+
 /** CIRAWFilter is a category of CIFilter which returns a CIFilter initialized with a RAW image. It allows the user to influence key aspects of the raw processing, such as white balance, exposure, sharpening or boost. */
 
 @interface CIFilter (CIRAWFilter)
 
 /** Returns a CIFilter that will in turn return a properly processed CIImage as "outputImage". */
-+ (CIFilter *)filterWithImageURL:(NSURL *)url options:(NSDictionary *)options NS_AVAILABLE(10_5, 10_0);
++ (CIFilter *)filterWithImageURL:(NSURL *)url options:(NSDictionary<CIRAWFilterOption, id> *)options NS_AVAILABLE(10_5, 10_0);
 
 /** Returns a CIFilter that will in turn return a properly processed CIImage as "outputImage".
 
  Note that when using this initializer, you should pass in a source type identifier hint (kCGImageSourceTypeIdentifierHint) key/value pair in order to help the decoder determine the file type, as otherwise confusion and incorrect results are possible. */
-+ (CIFilter *)filterWithImageData:(NSData *)data options:(NSDictionary *)options NS_AVAILABLE(10_5, 10_0);
++ (CIFilter *)filterWithImageData:(NSData *)data options:(NSDictionary<CIRAWFilterOption, id> *)options NS_AVAILABLE(10_5, 10_0);
 
 /** Returns a CIFilter that will in turn return a properly processed CIImage as "outputImage".
  
  Note that when using this initializer, you should pass in a CVPixelBufferRef with one of the following Raw pixel format types
     kCVPixelFormatType_14Bayer_GRBG, kCVPixelFormatType_14Bayer_RGGB, kCVPixelFormatType_14Bayer_BGGR, kCVPixelFormatType_14Bayer_GBRG
  as well as the root properties attachment from the CMSampleBufferRef. */
-+ (CIFilter *)filterWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer properties:(NSDictionary *)properties options:(NSDictionary *)options NS_AVAILABLE(10_12, 10_0);
++ (CIFilter *)filterWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer properties:(NSDictionary *)properties options:(NSDictionary<CIRAWFilterOption, id> *)options NS_AVAILABLE(10_12, 10_0);
 
 /** NSNumber (BOOL) : Setting Draft Mode to YES can improve image decoding speed without minimal loss of quality.
     The default value is NO. */
-CORE_IMAGE_EXPORT NSString *const kCIInputAllowDraftModeKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputAllowDraftModeKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSString: Version string representing the decoder version to be used. A newly initialized object defaults to the newest available decoder version for the given image type. User can request an alternative, older version in order to maintain compatibility with older releases. Must be one of kCISupportedDecoderVersions (below), otherwise a nil output image will be generated. */
-CORE_IMAGE_EXPORT NSString *const kCIInputDecoderVersionKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDecoderVersionKey NS_AVAILABLE(10_5, 10_0);
 
-/** NSArray (NSDictionary) : Array of all supported decoder versions for the given image type, sorted in increasingly newer order. Each entry is a NSDictionary with a number of key/value pairs. All entries would represent a valid version identifier to be passed in for kCIInputDecoderVersion. This value can be only read; setting this value will raise an exception. Currently, the only defined key is @"version" which has as a value an NSString uniquely describing a given decoder version. This string may not be suitable for user interface display. */
-CORE_IMAGE_EXPORT NSString *const kCISupportedDecoderVersionsKey NS_AVAILABLE(10_5, 10_0);
+/** NSArray : Array of all supported decoder versions for the given image type, sorted in increasingly newer order. Each entry is a NSString. All entries would represent a valid version identifier to be passed in for kCIInputDecoderVersion. This value can be only read; setting this value will raise an exception.*/
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCISupportedDecoderVersionsKey NS_AVAILABLE(10_5, 10_0);
 
 
 
@@ -49,94 +51,95 @@
 
 /** NSNumber (float) : A value controlling the amount of baseline exposure applied to the image.
  A value of 0 indicates no baseline exposure, i.e. linear response. Default varies from with camera settings. */
-CORE_IMAGE_EXPORT NSString *const kCIInputBaselineExposureKey NS_AVAILABLE(10_12, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBaselineExposureKey NS_AVAILABLE(10_12, 10_0);
 
 /** NSNumber (float) : A value in the range of 0...1, controlling the amount of boost applied to the image.
     A value of 0 indicates no boost, i.e. linear response. Default is 1, full boost. */
-CORE_IMAGE_EXPORT NSString *const kCIInputBoostKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The amount to boost the shadow areas of the image. Can be used to lighten details in shadows. 
     Has no effect if the image used for initialization was not RAW. */
-CORE_IMAGE_EXPORT NSString *const kCIInputBoostShadowAmountKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostShadowAmountKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (BOOL) : Setting DisableGamutMap to YES disables gamut mapping.
     The default value is NO. */
-CORE_IMAGE_EXPORT NSString *const kCIInputDisableGamutMapKey NS_AVAILABLE(10_12, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDisableGamutMapKey NS_AVAILABLE(10_12, 10_0);
 
 /** NSNumber (float): The X value of the chromaticity. You can always query this value and you'll get the current X value for neutral X,Y. */
-CORE_IMAGE_EXPORT NSString *const kCIInputNeutralChromaticityXKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityXKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float): The Y value of the chromaticity. You can always query this value and you'll get the current Y value for neutral X,Y. */
-CORE_IMAGE_EXPORT NSString *const kCIInputNeutralChromaticityYKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityYKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The color temperature to be considered neutral. You can always query this value and you'll get the current value for temperature. */
-CORE_IMAGE_EXPORT NSString *const kCIInputNeutralTemperatureKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTemperatureKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The tint to be considered neutral. You can always query this value and you'll get the current value for tint. */
-CORE_IMAGE_EXPORT NSString *const kCIInputNeutralTintKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTintKey NS_AVAILABLE(10_5, 10_0);
 
 /** CIVector : (x, y) location in geometric coordinates of the unrotated output image that should be used as neutral. 
     You can't query this value - it's undefined for reading. */
-CORE_IMAGE_EXPORT NSString *const kCIInputNeutralLocationKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralLocationKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The desired scale factor at which the image will be eventually drawn. Setting this value can greatly improve the drawing performance. A value of 1 would mean identity, values smaller than 1 will result in a smaller output image. Changing the Scale Factor with enabled Draft Mode may also improve performance. */
-CORE_IMAGE_EXPORT NSString *const kCIInputScaleFactorKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputScaleFactorKey NS_AVAILABLE(10_5, 10_0);
 
 
 
 
 /** NSNumber (BOOL) : Normally, an image is loaded in its proper orientation, given the associated metadata gives an indication about the orientation. For special purposes it may be useful to load the image in its physical orientation. The exact meaning of this is dependent on the image in question. The default value is NO. */
-CORE_IMAGE_EXPORT NSString *const kCIInputIgnoreImageOrientationKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputIgnoreImageOrientationKey NS_AVAILABLE(10_5, 10_0);
 
 
 /** NSNumber (int) : Overriding this value allows the user to change the orientation of the image. The valid values are in range 1...8 and follow the EXIF specification. Changing this value makes for instance rotation in 90-degree increments easy. The value is disregarded when the kCIInputIgnoreImageOrientationKey flag is set.
  */
-CORE_IMAGE_EXPORT NSString *const kCIInputImageOrientationKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputImageOrientationKey NS_AVAILABLE(10_5, 10_0);
 
 
 
 /** NSNumber (BOOL) : Determines if the default sharpening should be on. default = YES. Has no effect if the image used for initialization was not RAW. */
-CORE_IMAGE_EXPORT NSString *const kCIInputEnableSharpeningKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableSharpeningKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (BOOL) : Determines if progressive chromatic noise tracking (based on ISO and exposure time) should be used. default = YES. Has no effect if the image used for initialization was not RAW. */
-CORE_IMAGE_EXPORT NSString *const kCIInputEnableChromaticNoiseTrackingKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableChromaticNoiseTrackingKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT NSString *const kCIInputNoiseReductionAmountKey NS_AVAILABLE(10_7, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionAmountKey NS_AVAILABLE(10_7, 10_0);
 
 /** NSNumber (double) : The amount of moire reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT NSString *const kCIInputMoireAmountKey NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputMoireAmountKey NS_AVAILABLE(10_13, 11_0);
 
 /** NSNumber (BOOL) : Determines if the default vendor lens correction be on. default = YES if raw image used for initialization contains lens distortion parameters. */
-CORE_IMAGE_EXPORT NSString *const kCIInputEnableVendorLensCorrectionKey NS_AVAILABLE(10_10, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableVendorLensCorrectionKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of luminance noise reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT NSString *const kCIInputLuminanceNoiseReductionAmountKey NS_AVAILABLE(10_10, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLuminanceNoiseReductionAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of color noise reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT NSString *const kCIInputColorNoiseReductionAmountKey NS_AVAILABLE(10_10, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputColorNoiseReductionAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction sharpness applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT NSString *const kCIInputNoiseReductionSharpnessAmountKey NS_AVAILABLE(10_10, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionSharpnessAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction contrast applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT NSString *const kCIInputNoiseReductionContrastAmountKey NS_AVAILABLE(10_10, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionContrastAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction detail applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT NSString *const kCIInputNoiseReductionDetailAmountKey NS_AVAILABLE(10_10, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionDetailAmountKey NS_AVAILABLE(10_10, 10_0);
+
 
 
 
 /** CIFilter (id) : CIFilter to be applied to the RAW image while it is in linear space. */
-CORE_IMAGE_EXPORT NSString *const kCIInputLinearSpaceFilter NS_AVAILABLE(10_7, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLinearSpaceFilter NS_AVAILABLE(10_7, 10_0);
 
 /** CIVector containing the full native size of the unscaled image. The vector's X value is the width, Y is the height. 
     This is not affected by changing either kCIInputIgnoreImageOrientationKey or kCIInputImageOrientationKey. */
-CORE_IMAGE_EXPORT NSString *const kCIOutputNativeSizeKey NS_AVAILABLE(10_5, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIOutputNativeSizeKey NS_AVAILABLE(10_5, 10_0);
 
 /** Read-only NSSet containing a list of keys that affect the output image. 
     Depending on the RAW decoder version (kCIInputDecoderVersionKey) and the input image type, 
     some input keys might have no effect. */
-CORE_IMAGE_EXPORT NSString *const kCIActiveKeys NS_AVAILABLE(10_7, 10_0);
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIActiveKeys NS_AVAILABLE(10_7, 10_0);
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2018-04-30 16:19:17.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2018-05-31 01:41:01.000000000 -0700
@@ -83,7 +83,7 @@
                         height:(NSUInteger)height
                    pixelFormat:(MTLPixelFormat)pixelFormat
                  commandBuffer:(nullable id<MTLCommandBuffer>)commandBuffer
-            mtlTextureProvider:(id<MTLTexture> (^)(void))block;
+            mtlTextureProvider:(nullable id<MTLTexture> (^)(void))block;
 
 // MARK: OpenGL destination
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2018-02-22 20:49:52.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2018-05-18 21:33:15.000000000 -0700
@@ -1,8 +1,347 @@
 Name: CoreImage
-Classes:
 
-# CIImage
+#---------------------------------- Current -----------------------------------#
+
+Globals:
+  
+# CIFormat
+- Name: kCIFormatARGB8
+  SwiftName: ARGB8
+- Name: kCIFormatBGRA8
+  SwiftName: BGRA8
+- Name: kCIFormatRGBA8
+  SwiftName: RGBA8
+- Name: kCIFormatABGR8
+  SwiftName: ABGR8
+- Name: kCIFormatRGBAh
+  SwiftName: RGBAh
+- Name: kCIFormatRGBA16
+  SwiftName: RGBA16
+- Name: kCIFormatRGBAf
+  SwiftName: RGBAf
+- Name: kCIFormatA8
+  SwiftName: A8
+- Name: kCIFormatA16
+  SwiftName: A16
+- Name: kCIFormatAh
+  SwiftName: Ah
+- Name: kCIFormatAf
+  SwiftName: Af
+- Name: kCIFormatR8
+  SwiftName: R8
+- Name: kCIFormatR16
+  SwiftName: R16
+- Name: kCIFormatRh
+  SwiftName: Rh
+- Name: kCIFormatRf
+  SwiftName: Rf
+- Name: kCIFormatRG8
+  SwiftName: RG8
+- Name: kCIFormatRG16
+  SwiftName: RG16
+- Name: kCIFormatRGh
+  SwiftName: RGh
+- Name: kCIFormatRGf
+  SwiftName: RGf
+- Name: kCIFormatL8
+  SwiftName: L8
+- Name: kCIFormatL16
+  SwiftName: L16
+- Name: kCIFormatLh
+  SwiftName: Lh
+- Name: kCIFormatLf
+  SwiftName: Lf
+- Name: kCIFormatLA8
+  SwiftName: LA8
+- Name: kCIFormatLA16
+  SwiftName: LA16
+- Name: kCIFormatLAh
+  SwiftName: LAh
+- Name: kCIFormatLAf
+  SwiftName: LAf
+
+# CIFormat - Private
+- Name: kCIFormatNil
+  SwiftName: Nil
+- Name: kCIFormatXBGR8
+  SwiftName: XBGR8
+- Name: kCIFormatXRGB8
+  SwiftName: XRGB8
+- Name: kCIFormatBGRX8
+  SwiftName: BGRX8
+- Name: kCIFormatRGBX8
+  SwiftName: RGBX8
+- Name: kCIFormatARGB16
+  SwiftName: ARGB16
+- Name: kCIFormatARGBf
+  SwiftName: ARGBf
+- Name: kCIFormatI8
+  SwiftName: I8
+- Name: kCIFormatI16
+  SwiftName: I16
+- Name: kCIFormatIh
+  SwiftName: Ih
+- Name: kCIFormatIf
+  SwiftName: If
+- Name: kCIFormatRGB8
+  SwiftName: RGB8
+- Name: kCIFormatRGB16
+  SwiftName: RGB16
+- Name: kCIFormatRGBh
+  SwiftName: RGBh
+- Name: kCIFormatRGBf
+  SwiftName: RGBf
+- Name: kCIFormat420f
+  SwiftName: 420f
+- Name: kCIFormat420v
+  SwiftName: 420v
+- Name: kCIFormatYCbYCr8
+  SwiftName: YCbYCr8
+- Name: kCIFormatCbYCrY8
+  SwiftName: CbYCrY8
+- Name: kCIFormatYCbYCr8f
+  SwiftName: YCbYCr8f
+- Name: kCIFormatCbYCrY8f
+  SwiftName: CbYCrY8f
+- Name: kCIFormat444f601
+  SwiftName: 444f601
+- Name: kCIFormat444f709
+  SwiftName: 444f709
+- Name: kCIFormat444v601
+  SwiftName: 444v601
+- Name: kCIFormat444v709
+  SwiftName: 444v709
+- Name: kCIFormat420f601
+  SwiftName: 420f601
+- Name: kCIFormat420f709
+  SwiftName: 420f709
+- Name: kCIFormat420v601
+  SwiftName: 420v601
+- Name: kCIFormat420v709
+  SwiftName: 420v709
+- Name: kCIFormatRGBA14
+  SwiftName: RGBA14
+- Name: kCIFormatRGB10WideGamut
+  SwiftName: RGB10WideGamut
+- Name: kCIFormatA2RGB10
+  SwiftName: A2RGB10
+- Name: kCIFormatA2BGR10
+  SwiftName: A2BGR10
+
+# CIImageOption
+- Name: kCIImageColorSpace
+  SwiftName: colorSpace
+- Name: kCIImageNearestSampling
+  SwiftName: nearestSampling
+- Name: kCIImageProperties
+  SwiftName: properties
+- Name: kCIImageApplyOrientationProperty
+  SwiftName: applyOrientationProperty
+- Name: kCIImageTextureTarget
+  SwiftName: textureTarget
+- Name: kCIImageTextureFormat
+  SwiftName: textureFormat
+- Name: kCIImageAuxiliaryDepth
+  SwiftName: auxiliaryDepth
+- Name: kCIImageAuxiliaryDisparity
+  SwiftName: auxiliaryDisparity
+- Name: kCIImageAuxiliaryPortraitEffectsMatte
+  SwiftName: auxiliaryPortraitEffectsMatte
+
+# CIImageOptions - Private
+- Name: kCIImageFlipped
+  SwiftName: flipped
+- Name: kCIImagePremultiplied
+  SwiftName: premultiplied
+- Name: kCIImageAutoApplyVideoFilter
+  SwiftName: autoApplyVideoFilter
+- Name: kCIImageApplyGeometryCorrectionVideoFilter
+  SwiftName: applyGeometryCorrectionVideoFilter
+- Name: kCIImageApplyColorspaceCorrectionVideoFilter
+  SwiftName: applyColorspaceCorrectionVideoFilter
+- Name: kCIImageApplyColorCorrectionVideoFilter
+  SwiftName: applyColorCorrectionVideoFilter
+- Name: kCIImageApplyGammaCorrectionVideoFilter
+  SwiftName: applyGammaCorrectionVideoFilter
+- Name: kCIImageEdgesAreClear
+  SwiftName: edgesAreClear
+- Name: kCIImageClampToEdge
+  SwiftName: clampToEdge
+- Name: kCIImageEdgeRepeat
+  SwiftName: edgeRepeat
+- Name: kCIImageAlphaOne
+  SwiftName: alphaOne
+- Name: kCIImageOpaque
+  SwiftName: opaque
+- Name: kCIImageCacheHint
+  SwiftName: cacheHint
+- Name: kCIImageCacheImmediately
+  SwiftName: cacheImmediately
+- Name: kCIImageYCCMatrix
+  SwiftName: YCCMatrix
+- Name: kCIImageIgnorePixelFormatFor601Fixup
+  SwiftName: ignorePixelFormatFor601Fixup
+- Name: kCIImageAVDepthData
+  SwiftName: AVDepthData
+- Name: kCIImageAVPortraitEffectsMatte
+  SwiftName: AVPortraitEffectsMatte
+- Name: kCIImageTextScaleFactor
+  SwiftName: textScaleFactor
+
+# CIContextOption
+- Name: kCIContextOutputColorSpace
+  SwiftName: outputColorSpace
+- Name: kCIContextWorkingColorSpace
+  SwiftName: workingColorSpace
+- Name: kCIContextWorkingFormat
+  SwiftName: workingFormat
+- Name: kCIContextHighQualityDownsample
+  SwiftName: highQualityDownsample
+- Name: kCIContextOutputPremultiplied
+  SwiftName: outputPremultiplied
+- Name: kCIContextCacheIntermediates
+  SwiftName: cacheIntermediates
+- Name: kCIContextUseSoftwareRenderer
+  SwiftName: useSoftwareRenderer
+- Name: kCIContextPriorityRequestLow
+  SwiftName: priorityRequestLow
+
+# CIContextOption - Private
+- Name: kCIContextDisableSoftwareFallback
+  SwiftName: disableSoftwareFallback
+- Name: kCIContextQuality
+  SwiftName: quality
+- Name: kCIContextOpenGLShareContext
+  SwiftName: openGLShareContext
+- Name: kCIContextDefaultCGImageFormat
+  SwiftName: defaultCGImageFormat
+- Name: kCIContextParametricColorMatching
+  SwiftName: parametricColorMatching
+- Name: kCIContextColorCubeSize
+  SwiftName: colorCubeSize
+- Name: kCIContextInlineAffineTransforms
+  SwiftName: inlineAffineTransforms
+- Name: kCIContextEnableBlending
+  SwiftName: enableBlending
+- Name: kCIContextUseMetalRenderer
+  SwiftName: useMetalRenderer
+- Name: kCIContextAllowLowPower
+  SwiftName: allowLowPower
+- Name: kCIContextAllowClampToAlpha
+  SwiftName: allowClampToAlpha
+- Name: kCIContextIntermediateMemoryTarget
+  SwiftName: intermediateMemoryTarget
+- Name: kCIContextPriorityRequestHigh
+  SwiftName: priorityRequestHigh
+- Name: kCIContextAllowHalfPrecision
+  SwiftName: allowHalfPrecision
+- Name: kCIContextName
+  SwiftName: name
+
+# CIImageAutoAdjustmentOption
+- Name: kCIImageAutoAdjustEnhance
+  SwiftName: enhance
+- Name: kCIImageAutoAdjustRedEye
+  SwiftName: redEye
+- Name: kCIImageAutoAdjustFeatures
+  SwiftName: features
+- Name: kCIImageAutoAdjustCrop
+  SwiftName: crop
+- Name: kCIImageAutoAdjustLevel
+  SwiftName: level
+
+# CIRAWFilterOption
+- Name: kCIInputAllowDraftModeKey
+  SwiftName: allowDraftMode
+- Name: kCIInputDecoderVersionKey
+  SwiftName: decoderVersion
+- Name: kCISupportedDecoderVersionsKey
+  SwiftName: supportedDecoderVersions
+- Name: kCIInputBaselineExposureKey
+  SwiftName: baselineExposure
+- Name: kCIInputBoostKey
+  SwiftName: boostAmount
+- Name: kCIInputBoostShadowAmountKey
+  SwiftName: boostShadowAmount
+- Name: kCIInputDisableGamutMapKey
+  SwiftName: disableGamutMap
+- Name: kCIInputNeutralChromaticityXKey
+  SwiftName: neutralChromaticityX
+- Name: kCIInputNeutralChromaticityYKey
+  SwiftName: neutralChromaticityY
+- Name: kCIInputNeutralTemperatureKey
+  SwiftName: neutralTemperature
+- Name: kCIInputNeutralTintKey
+  SwiftName: neutralTint
+- Name: kCIInputNeutralLocationKey
+  SwiftName: neutralLocation
+- Name: kCIInputScaleFactorKey
+  SwiftName: scaleFactor
+- Name: kCIInputIgnoreImageOrientationKey
+  SwiftName: ignoreImageOrientation
+- Name: kCIInputImageOrientationKey
+  SwiftName: imageOrientation
+- Name: kCIInputEnableSharpeningKey
+  SwiftName: enableSharpening
+- Name: kCIInputEnableChromaticNoiseTrackingKey
+  SwiftName: enableChromaticNoiseTracking
+- Name: kCIInputNoiseReductionAmountKey
+  SwiftName: noiseReductionAmount
+- Name: kCIInputMoireAmountKey
+  SwiftName: moireAmount
+- Name: kCIInputEnableVendorLensCorrectionKey
+  SwiftName: enableVendorLensCorrection
+- Name: kCIInputLuminanceNoiseReductionAmountKey
+  SwiftName: luminanceNoiseReductionAmount
+- Name: kCIInputColorNoiseReductionAmountKey
+  SwiftName: colorNoiseReductionAmount
+- Name: kCIInputNoiseReductionSharpnessAmountKey
+  SwiftName: noiseReductionSharpnessAmount
+- Name: kCIInputNoiseReductionContrastAmountKey
+  SwiftName: noiseReductionContrastAmount
+- Name: kCIInputNoiseReductionDetailAmountKey
+  SwiftName: noiseReductionDetailAmount
+- Name: kCIInputLinearSpaceFilter
+  SwiftName: linearSpaceFilter
+- Name: kCIOutputNativeSizeKey
+  SwiftName: outputNativeSize
+- Name: kCIActiveKeys
+  SwiftName: activeKeys
+
+Classes:
 
+- Name: CIColor
+  Properties:
+  - Name: blackColor
+    PropertyKind: Class
+    SwiftName: black
+  - Name: whiteColor
+    PropertyKind: Class
+    SwiftName: white
+  - Name: grayColor
+    PropertyKind: Class
+    SwiftName: gray
+  - Name: redColor
+    PropertyKind: Class
+    SwiftName: red
+  - Name: greenColor
+    PropertyKind: Class
+    SwiftName: green
+  - Name: blueColor
+    PropertyKind: Class
+    SwiftName: blue
+  - Name: cyanColor
+    PropertyKind: Class
+    SwiftName: cyan
+  - Name: magentaColor
+    PropertyKind: Class
+    SwiftName: magenta
+  - Name: yellowColor
+    PropertyKind: Class
+    SwiftName: yellow
+  - Name: clearColor
+    PropertyKind: Class
+    SwiftName: clear
 - Name: CIImage
   Methods:
   - Selector: "imageByApplyingTransform:"
@@ -47,9 +386,27 @@
   - Selector: "imageByApplyingGaussianBlurWithSigma:"
     MethodKind: Instance
     SwiftName: "applyingGaussianBlur(sigma:)"
-
-# CIKernel
-
+  - Selector: "imageByColorMatchingColorSpaceToWorkingSpace:"
+    MethodKind: Instance
+    SwiftName: "matchedToWorkingSpace(from:)"
+  - Selector: "imageByColorMatchingWorkingSpaceToColorSpace:"
+    MethodKind: Instance
+    SwiftName: "matchedFromWorkingSpace(to:)"
+  - Selector: "imageBySamplingLinear"
+    MethodKind: Instance
+    SwiftName: "samplingLinear()"
+  - Selector: "imageBySamplingNearest"
+    MethodKind: Instance
+    SwiftName: "samplingNearest()"
+  - Selector: "imageByInsertingIntermediate"
+    MethodKind: Instance
+    SwiftName: "insertingIntermediate()"
+  - Selector: "imageByInsertingIntermediate:"
+    MethodKind: Instance
+    SwiftName: "insertingIntermediate(cache:)"
+  - Selector: "imageByTaggingWithColorSpace:"
+    MethodKind: Instance
+    SwiftName: "tagged(with:)"
 - Name: CIKernel
   Methods:
   - Selector: "kernelsWithString:"
@@ -64,9 +421,6 @@
     Parameters:
     - Position: 2
       Nullability: N
-
-# CIColorKernel
-
 - Name: CIColorKernel
   Methods:
   - Selector: "applyWithExtent:arguments:"
@@ -75,9 +429,6 @@
     Parameters:
     - Position: 1
       Nullability: N
-
-# CIWarpKernel
-
 - Name: CIWarpKernel
   Methods:
   - Selector: "applyWithExtent:roiCallback:inputImage:arguments:"
@@ -86,21 +437,21 @@
     Parameters:
     - Position: 3
       Nullability: N
-
-# CIBlendKernel
-
 - Name: CIBlendKernel
   Methods:
   - Selector: "applyWithForeground:background:"
     MethodKind: Instance
     SwiftName: "apply(foreground:background:)"
 
+#--------------------------------- Versioned ----------------------------------#
+
 SwiftVersions:
 
+#---------------------------------- Swift 3 -----------------------------------#
+
 - Version: 3
-  Classes:
 
-  # CIColor
+  Classes:
 
   - Name: CIColor
     Properties:
@@ -134,9 +485,6 @@
     - Name: clearColor
       PropertyKind: Class
       SwiftImportAsAccessors: true
-
-  # CIImage
-
   - Name: CIImage
     Methods:
     - Selector: "imageByApplyingTransform:"
@@ -172,9 +520,6 @@
     - Selector: "imageByApplyingGaussianBlurWithSigma:"
       MethodKind: Instance
       SwiftName: "applyingGaussianBlur(withSigma:)"
-
-  # CIKernel
-
   - Name: CIKernel
     Methods:
     - Selector: "kernelsWithString:"
@@ -189,9 +534,6 @@
       Parameters:
       - Position: 2
         Nullability: O
-
-  # CIColorKernel
-
   - Name: CIColorKernel
     Methods:
     - Selector: "applyWithExtent:arguments:"
@@ -200,9 +542,6 @@
       Parameters:
       - Position: 1
         Nullability: O
-
-  # CIWarpKernel
-
   - Name: CIWarpKernel
     Methods:
     - Selector: "applyWithExtent:roiCallback:inputImage:arguments:"
@@ -211,12 +550,595 @@
       Parameters:
       - Position: 3
         Nullability: O
-
-  # CIBlendKernel
-
   - Name: CIBlendKernel
     Methods:
     - Selector: "applyWithForeground:background:"
       MethodKind: Instance
       SwiftName: "apply(withForeground:background:)"
 
+#---------------------------------- Swift 4 -----------------------------------#
+
+- Version: 4
+  
+  Typedefs:
+
+  - Name: CIFormat
+    SwiftWrapper: none
+  - Name: CIImageOption
+    SwiftWrapper: none
+  - Name: CIImageAutoAdjustmentOption
+    SwiftWrapper: none
+  - Name: CIRAWFilterOption
+    SwiftWrapper: none
+  - Name: CIContextOption
+    SwiftWrapper: none
+  - Name: CIImageRepresentationOption
+    SwiftWrapper: none
+
+  Globals:
+    
+  # CIFormat
+  - Name: kCIFormatARGB8
+    SwiftName: kCIFormatARGB8
+  - Name: kCIFormatBGRA8
+    SwiftName: kCIFormatBGRA8
+  - Name: kCIFormatRGBA8
+    SwiftName: kCIFormatRGBA8
+  - Name: kCIFormatABGR8
+    SwiftName: kCIFormatABGR8
+  - Name: kCIFormatRGBAh
+    SwiftName: kCIFormatRGBAh
+  - Name: kCIFormatRGBA16
+    SwiftName: kCIFormatRGBA16
+  - Name: kCIFormatRGBAf
+    SwiftName: kCIFormatRGBAf
+  - Name: kCIFormatA8
+    SwiftName: kCIFormatA8
+  - Name: kCIFormatA16
+    SwiftName: kCIFormatA16
+  - Name: kCIFormatAh
+    SwiftName: kCIFormatAh
+  - Name: kCIFormatAf
+    SwiftName: kCIFormatAf
+  - Name: kCIFormatR8
+    SwiftName: kCIFormatR8
+  - Name: kCIFormatR16
+    SwiftName: kCIFormatR16
+  - Name: kCIFormatRh
+    SwiftName: kCIFormatRh
+  - Name: kCIFormatRf
+    SwiftName: kCIFormatRf
+  - Name: kCIFormatRG8
+    SwiftName: kCIFormatRG8
+  - Name: kCIFormatRG16
+    SwiftName: kCIFormatRG16
+  - Name: kCIFormatRGh
+    SwiftName: kCIFormatRGh
+  - Name: kCIFormatRGf
+    SwiftName: kCIFormatRGf
+  - Name: kCIFormatL8
+    SwiftName: kCIFormatL8
+  - Name: kCIFormatL16
+    SwiftName: kCIFormatL16
+  - Name: kCIFormatLh
+    SwiftName: kCIFormatLh
+  - Name: kCIFormatLf
+    SwiftName: kCIFormatLf
+  - Name: kCIFormatLA8
+    SwiftName: kCIFormatLA8
+  - Name: kCIFormatLA16
+    SwiftName: kCIFormatLA16
+  - Name: kCIFormatLAh
+    SwiftName: kCIFormatLAh
+  - Name: kCIFormatLAf
+    SwiftName: kCIFormatLAf
+
+  # CIFormat - Private
+  - Name: kCIFormatNil
+    SwiftName: kCIFormatNil
+  - Name: kCIFormatXBGR8
+    SwiftName: kCIFormatXBGR8
+  - Name: kCIFormatXRGB8
+    SwiftName: kCIFormatXRGB8
+  - Name: kCIFormatBGRX8
+    SwiftName: kCIFormatBGRX8
+  - Name: kCIFormatRGBX8
+    SwiftName: kCIFormatRGBX8
+  - Name: kCIFormatARGB16
+    SwiftName: kCIFormatARGB16
+  - Name: kCIFormatARGBf
+    SwiftName: kCIFormatARGBf
+  - Name: kCIFormatI8
+    SwiftName: kCIFormatI8
+  - Name: kCIFormatI16
+    SwiftName: kCIFormatI16
+  - Name: kCIFormatIh
+    SwiftName: kCIFormatIh
+  - Name: kCIFormatIf
+    SwiftName: kCIFormatIf
+  - Name: kCIFormatRGB8
+    SwiftName: kCIFormatRGB8
+  - Name: kCIFormatRGB16
+    SwiftName: kCIFormatRGB16
+  - Name: kCIFormatRGBh
+    SwiftName: kCIFormatRGBh
+  - Name: kCIFormatRGBf
+    SwiftName: kCIFormatRGBf
+  - Name: kCIFormat420f
+    SwiftName: kCIFormat420f
+  - Name: kCIFormat420v
+    SwiftName: kCIFormat420v
+  - Name: kCIFormatYCbYCr8
+    SwiftName: kCIFormatYCbYCr8
+  - Name: kCIFormatCbYCrY8
+    SwiftName: kCIFormatCbYCrY8
+  - Name: kCIFormatYCbYCr8f
+    SwiftName: kCIFormatYCbYCr8f
+  - Name: kCIFormatCbYCrY8f
+    SwiftName: kCIFormatCbYCrY8f
+  - Name: kCIFormat444f601
+    SwiftName: kCIFormat444f601
+  - Name: kCIFormat444f709
+    SwiftName: kCIFormat444f709
+  - Name: kCIFormat444v601
+    SwiftName: kCIFormat444v601
+  - Name: kCIFormat444v709
+    SwiftName: kCIFormat444v709
+  - Name: kCIFormat420f601
+    SwiftName: kCIFormat420f601
+  - Name: kCIFormat420f709
+    SwiftName: kCIFormat420f709
+  - Name: kCIFormat420v601
+    SwiftName: kCIFormat420v601
+  - Name: kCIFormat420v709
+    SwiftName: kCIFormat420v709
+  - Name: kCIFormatRGBA14
+    SwiftName: kCIFormatRGBA14
+  - Name: kCIFormatRGB10WideGamut
+    SwiftName: kCIFormatRGB10WideGamut
+  - Name: kCIFormatA2RGB10
+    SwiftName: kCIFormatA2RGB10
+  - Name: kCIFormatA2BGR10
+    SwiftName: kCIFormatA2BGR10
+
+  # CIImageOption
+  - Name: kCIImageColorSpace
+    SwiftName: kCIImageColorSpace
+  - Name: kCIImageNearestSampling
+    SwiftName: kCIImageNearestSampling
+  - Name: kCIImageProperties
+    SwiftName: kCIImageProperties
+  - Name: kCIImageApplyOrientationProperty
+    SwiftName: kCIImageApplyOrientationProperty
+  - Name: kCIImageTextureTarget
+    SwiftName: kCIImageTextureTarget
+  - Name: kCIImageTextureFormat
+    SwiftName: kCIImageTextureFormat
+  - Name: kCIImageAuxiliaryDepth
+    SwiftName: kCIImageAuxiliaryDepth
+  - Name: kCIImageAuxiliaryDisparity
+    SwiftName: kCIImageAuxiliaryDisparity
+  - Name: kCIImageAuxiliaryPortraitEffectsMatte
+    SwiftName: kCIImageAuxiliaryPortraitEffectsMatte
+
+  # CIImageOptions - Private
+  - Name: kCIImageFlipped
+    SwiftName: kCIImageFlipped
+  - Name: kCIImagePremultiplied
+    SwiftName: kCIImagePremultiplied
+  - Name: kCIImageAutoApplyVideoFilter
+    SwiftName: kCIImageAutoApplyVideoFilter
+  - Name: kCIImageApplyGeometryCorrectionVideoFilter
+    SwiftName: kCIImageApplyGeometryCorrectionVideoFilter
+  - Name: kCIImageApplyColorspaceCorrectionVideoFilter
+    SwiftName: kCIImageApplyColorspaceCorrectionVideoFilter
+  - Name: kCIImageApplyColorCorrectionVideoFilter
+    SwiftName: kCIImageApplyColorCorrectionVideoFilter
+  - Name: kCIImageApplyGammaCorrectionVideoFilter
+    SwiftName: kCIImageApplyGammaCorrectionVideoFilter
+  - Name: kCIImageEdgesAreClear
+    SwiftName: kCIImageEdgesAreClear
+  - Name: kCIImageClampToEdge
+    SwiftName: kCIImageClampToEdge
+  - Name: kCIImageEdgeRepeat
+    SwiftName: kCIImageEdgeRepeat
+  - Name: kCIImageAlphaOne
+    SwiftName: kCIImageAlphaOne
+  - Name: kCIImageOpaque
+    SwiftName: kCIImageOpaque
+  - Name: kCIImageCacheHint
+    SwiftName: kCIImageCacheHint
+  - Name: kCIImageCacheImmediately
+    SwiftName: kCIImageCacheImmediately
+  - Name: kCIImageYCCMatrix
+    SwiftName: kCIImageYCCMatrix
+  - Name: kCIImageIgnorePixelFormatFor601Fixup
+    SwiftName: kCIImageIgnorePixelFormatFor601Fixup
+  - Name: kCIImageAVDepthData
+    SwiftName: kCIImageAVDepthData
+  - Name: kCIImageAVPortraitEffectsMatte
+    SwiftName: kCIImageAVPortraitEffectsMatte
+  - Name: kCIImageTextScaleFactor
+    SwiftName: kCIImageTextScaleFactor
+
+  # CIContextOption
+  - Name: kCIContextOutputColorSpace
+    SwiftName: kCIContextOutputColorSpace
+  - Name: kCIContextWorkingColorSpace
+    SwiftName: kCIContextWorkingColorSpace
+  - Name: kCIContextWorkingFormat
+    SwiftName: kCIContextWorkingFormat
+  - Name: kCIContextHighQualityDownsample
+    SwiftName: kCIContextHighQualityDownsample
+  - Name: kCIContextOutputPremultiplied
+    SwiftName: kCIContextOutputPremultiplied
+  - Name: kCIContextCacheIntermediates
+    SwiftName: kCIContextCacheIntermediates
+  - Name: kCIContextUseSoftwareRenderer
+    SwiftName: kCIContextUseSoftwareRenderer
+  - Name: kCIContextPriorityRequestLow
+    SwiftName: kCIContextPriorityRequestLow
+
+  # CIContextOption - Private
+  - Name: kCIContextDisableSoftwareFallback
+    SwiftName: kCIContextDisableSoftwareFallback
+  - Name: kCIContextQuality
+    SwiftName: kCIContextQuality
+  - Name: kCIContextOpenGLShareContext
+    SwiftName: kCIContextOpenGLShareContext
+  - Name: kCIContextDefaultCGImageFormat
+    SwiftName: kCIContextDefaultCGImageFormat
+  - Name: kCIContextParametricColorMatching
+    SwiftName: kCIContextParametricColorMatching
+  - Name: kCIContextColorCubeSize
+    SwiftName: kCIContextColorCubeSize
+  - Name: kCIContextInlineAffineTransforms
+    SwiftName: kCIContextInlineAffineTransforms
+  - Name: kCIContextEnableBlending
+    SwiftName: kCIContextEnableBlending
+  - Name: kCIContextUseMetalRenderer
+    SwiftName: kCIContextUseMetalRenderer
+  - Name: kCIContextAllowLowPower
+    SwiftName: kCIContextAllowLowPower
+  - Name: kCIContextAllowClampToAlpha
+    SwiftName: kCIContextAllowClampToAlpha
+  - Name: kCIContextIntermediateMemoryTarget
+    SwiftName: kCIContextIntermediateMemoryTarget
+  - Name: kCIContextPriorityRequestHigh
+    SwiftName: kCIContextPriorityRequestHigh
+  - Name: kCIContextAllowHalfPrecision
+    SwiftName: kCIContextAllowHalfPrecision
+  - Name: kCIContextName
+    SwiftName: kCIContextName
+
+  # CIImageAutoAdjustmentOption
+  - Name: kCIImageAutoAdjustEnhance
+    SwiftName: kCIImageAutoAdjustEnhance
+  - Name: kCIImageAutoAdjustRedEye
+    SwiftName: kCIImageAutoAdjustRedEye
+  - Name: kCIImageAutoAdjustFeatures
+    SwiftName: kCIImageAutoAdjustFeatures
+  - Name: kCIImageAutoAdjustCrop
+    SwiftName: kCIImageAutoAdjustCrop
+  - Name: kCIImageAutoAdjustLevel
+    SwiftName: kCIImageAutoAdjustLevel
+
+  # CIRAWFilterOption
+  - Name: kCIInputAllowDraftModeKey
+    SwiftName: kCIInputAllowDraftModeKey
+  - Name: kCIInputDecoderVersionKey
+    SwiftName: kCIInputDecoderVersionKey
+  - Name: kCISupportedDecoderVersionsKey
+    SwiftName: kCISupportedDecoderVersionsKey
+  - Name: kCIInputBaselineExposureKey
+    SwiftName: kCIInputBaselineExposureKey
+  - Name: kCIInputBoostKey
+    SwiftName: kCIInputBoostKey
+  - Name: kCIInputBoostShadowAmountKey
+    SwiftName: kCIInputBoostShadowAmountKey
+  - Name: kCIInputDisableGamutMapKey
+    SwiftName: kCIInputDisableGamutMapKey
+  - Name: kCIInputNeutralChromaticityXKey
+    SwiftName: kCIInputNeutralChromaticityXKey
+  - Name: kCIInputNeutralChromaticityYKey
+    SwiftName: kCIInputNeutralChromaticityYKey
+  - Name: kCIInputNeutralTemperatureKey
+    SwiftName: kCIInputNeutralTemperatureKey
+  - Name: kCIInputNeutralTintKey
+    SwiftName: kCIInputNeutralTintKey
+  - Name: kCIInputNeutralLocationKey
+    SwiftName: kCIInputNeutralLocationKey
+  - Name: kCIInputScaleFactorKey
+    SwiftName: kCIInputScaleFactorKey
+  - Name: kCIInputIgnoreImageOrientationKey
+    SwiftName: kCIInputIgnoreImageOrientationKey
+  - Name: kCIInputImageOrientationKey
+    SwiftName: kCIInputImageOrientationKey
+  - Name: kCIInputEnableSharpeningKey
+    SwiftName: kCIInputEnableSharpeningKey
+  - Name: kCIInputEnableChromaticNoiseTrackingKey
+    SwiftName: kCIInputEnableChromaticNoiseTrackingKey
+  - Name: kCIInputNoiseReductionAmountKey
+    SwiftName: kCIInputNoiseReductionAmountKey
+  - Name: kCIInputMoireAmountKey
+    SwiftName: kCIInputMoireAmountKey
+  - Name: kCIInputEnableVendorLensCorrectionKey
+    SwiftName: kCIInputEnableVendorLensCorrectionKey
+  - Name: kCIInputLuminanceNoiseReductionAmountKey
+    SwiftName: kCIInputLuminanceNoiseReductionAmountKey
+  - Name: kCIInputColorNoiseReductionAmountKey
+    SwiftName: kCIInputColorNoiseReductionAmountKey
+  - Name: kCIInputNoiseReductionSharpnessAmountKey
+    SwiftName: kCIInputNoiseReductionSharpnessAmountKey
+  - Name: kCIInputNoiseReductionContrastAmountKey
+    SwiftName: kCIInputNoiseReductionContrastAmountKey
+  - Name: kCIInputNoiseReductionDetailAmountKey
+    SwiftName: kCIInputNoiseReductionDetailAmountKey
+  - Name: kCIInputLinearSpaceFilter
+    SwiftName: kCIInputLinearSpaceFilter
+  - Name: kCIOutputNativeSizeKey
+    SwiftName: kCIOutputNativeSizeKey
+  - Name: kCIActiveKeys
+    SwiftName: kCIActiveKeys
+
+  Classes:
+
+  - Name: CIContext
+    Methods:
+    - Selector: "contextWithCGLContext:pixelFormat:colorSpace:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 3
+        Type: "NSDictionary<NSString*,id> *"
+    - Selector: "contextWithCGLContext:pixelFormat:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 2
+        Type: "NSDictionary<NSString*,id> *"
+    - Selector: "contextWithCGContext:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString*,id> *"
+    - Selector: "contextWithOptions:"
+      MethodKind: Class
+      Parameters:
+      - Position: 0
+        Type: "NSDictionary<NSString*,id> *"
+    - Selector: "initWithOptions:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Type: "NSDictionary<NSString*,id> *"
+    - Selector: "contextWithEAGLContext:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 0
+        Type: "NSDictionary<NSString*,id> *"
+    - Selector: "contextWithMTLDevice:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 0
+        Type: "NSDictionary<NSString*,id> *"
+    - Selector: "contextForOfflineGPUAtIndex:colorSpace:options:sharedContext:"
+      MethodKind: Class
+      Parameters:
+      - Position: 2
+        Type: "NSDictionary<NSString*,id> *"
+    - Selector: "TIFFRepresentationOfImage:format:colorSpace:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 3
+        Type: "NSDictionary*"
+    - Selector: "JPEGRepresentationOfImage:colorSpace:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 2
+        Type: "NSDictionary*"
+    - Selector: "HEIFRepresentationOfImage:format:colorSpace:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 3
+        Type: "NSDictionary*"
+    - Selector: "PNGRepresentationOfImage:format:colorSpace:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 3
+        Type: "NSDictionary*"
+    - Selector: "writeTIFFRepresentationOfImage:toURL:format:colorSpace:options:error:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 4
+        Type: "NSDictionary*"
+    - Selector: "writePNGRepresentationOfImage:toURL:format:colorSpace:options:error:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 4
+        Type: "NSDictionary*"
+    - Selector: "writeJPEGRepresentationOfImage:toURL:colorSpace:options:error:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 3
+        Type: "NSDictionary*"
+    - Selector: "writeHEIFRepresentationOfImage:toURL:format:colorSpace:options:error:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 4
+        Type: "NSDictionary*"
+    # CIContext - Private
+    - Selector: "initWithCGContext:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Type: "NSDictionary *"
+    - Selector: "initWithCGLContext:pixelFormat:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 2
+        Type: "NSDictionary *"
+    - Selector: "initWithCGLContext:pixelFormat:colorSpace:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 3
+        Type: "NSDictionary*"
+    - Selector: "initWithEAGLContext:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary *"
+  - Name: CIImage
+    Methods:
+    - Selector: "imageWithCGImage:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "imageWithCGLayer:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "imageWithTexture:size:flipped:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 3
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "imageWithMTLTexture:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "imageWithContentsOfURL:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "imageWithData:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "imageWithCVImageBuffer:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "imageWithCVPixelBuffer:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "imageWithIOSurface:options:"
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithCGImage:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithCGLayer:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithData:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithTexture:size:flipped:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 3
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithMTLTexture:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithContentsOfURL:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithIOSurface:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithIOSurface:plane:format:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 3
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithCVImageBuffer:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "initWithCVPixelBuffer:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary<NSString *,id> *"
+    - Selector: "autoAdjustmentFiltersWithOptions:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Type: "NSDictionary<NSString *,id> *"
+    # CIImage - Private
+    - Selector: "imageWithContentsOfFile:options:"
+      MethodKind: Class
+      Parameters: 
+      - Position: 1
+        Type: "nullable NSDictionary<NSString *,id> *"
+    - Selector: "initWithContentsOfFile:options:"
+      MethodKind: Instance
+      Parameters: 
+      - Position: 1
+        Type: "nullable NSDictionary<NSString *,id> *"
+    - Selector: "imageWithBitmapData:bytesPerRow:size:format:options:"
+      MethodKind: Class
+      Parameters: 
+      - Position: 4
+        Type: "nullable NSDictionary<NSString *,id> *"
+    - Selector: "initWithBitmapData:bytesPerRow:size:format:options:"
+      MethodKind: Instance
+      Parameters: 
+      - Position: 4
+        Type: "nullable NSDictionary<NSString *,id> *"
+    - Selector: "imageWithTexture:size:options:"
+      MethodKind: Class
+      Parameters: 
+      - Position: 2
+        Type: "nullable NSDictionary<NSString *,id> *"
+    - Selector: "initWithTexture:size:options:"
+      MethodKind: Instance
+      Parameters: 
+      - Position: 2
+        Type: "nullable NSDictionary<NSString *,id> *"
+    - Selector: "imageWithAttributedString:format:options:"
+      MethodKind: Class
+      Parameters: 
+      - Position: 2
+        Type: "nullable NSDictionary<NSString *,id> *"
+
+  - Name: CIFilter
+    Methods:
+    - Selector: "filterWithImageURL:options:"  
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary *"
+    - Selector: "filterWithImageData:options:"  
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary *"
+    - Selector: "filterWithCVPixelBuffer:properties:options:"  
+      MethodKind: Class
+      Parameters:
+      - Position: 2
+        Type: "NSDictionary *"
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h	2018-04-30 15:04:17.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h	2018-05-30 21:10:56.000000000 -0700
@@ -34,8 +34,4 @@
 
 #endif /* __OBJC__ */
 
-#if __METAL_MACOS__ || __METAL_IOS__
-
 #import <CoreImage/CIKernelMetalLib.h>
-
-#endif /* __METAL_MACOS__ || __METAL_IOS__ */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h	2018-04-30 15:04:17.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h	2018-05-30 21:10:56.000000000 -0700
@@ -36,4 +36,15 @@
 #define CORE_IMAGE_CLASS_EXPORT __attribute__((visibility("default")))
 
 
+#ifdef CI_SILENCE_GL_DEPRECATION
+  #define CI_GL_DEPRECATED_IOS(from, to)  NS_AVAILABLE_IOS(from)
+  #define CI_GL_DEPRECATED_MAC(from, to)  NS_AVAILABLE_MAC(from)
+  #define CI_GL_DEPRECATED(fromM,toM, fromI,toI)  NS_AVAILABLE(fromM,fromI)
+#else
+  #define CI_GL_DEPRECATED_IOS(from, to)  NS_DEPRECATED_IOS(from, to, "Core Image OpenGLES API deprecated. (Define CI_SILENCE_GL_DEPRECATION to silence these warnings)")
+  #define CI_GL_DEPRECATED_MAC(from, to)  NS_DEPRECATED_MAC(from, to, "Core Image OpenGL API deprecated. (Define CI_SILENCE_GL_DEPRECATION to silence these warnings)")
+  #define CI_GL_DEPRECATED(fromM,toM, fromI,toI)  NS_DEPRECATED(fromM,toM, fromI,toI, "Core Image OpenGL API deprecated. (Define CI_SILENCE_GL_DEPRECATION to silence these warnings)")
+#endif
+
+
 #endif /* COREIMAGEDEFINES_H */

```