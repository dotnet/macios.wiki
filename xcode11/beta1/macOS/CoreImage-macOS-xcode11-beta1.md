#CoreImage.framework

``` diff
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIColor.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIColor.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIColor.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIColor.h	2019-06-01 13:40:16.000000000 -0700
@@ -29,8 +29,8 @@
 
 /* Create a new color object in a given colorspace. 
  * Will return null if the colorspace is not kCGColorSpaceModelRGB. */
-+ (nullable instancetype)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-+ (nullable instancetype)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(mac(10.12), ios(mac(10.12)));
++ (nullable instancetype)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
++ (nullable instancetype)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Create a new color object, 'representation' should be a string in one of
  * the formats returned by the stringRepresentation method. */
@@ -44,12 +44,12 @@
    which is kCGColorSpaceSRGB or, if running on OSX before 10.10,
    kCGColorSpaceGenericRGB. */
 - (instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a;
-- (instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+- (instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b NS_AVAILABLE(10_11, 9_0);
 
 /* Initialize a new color object in a given colorspace.
  * Will return null if the colorspace is not kCGColorSpaceModelRGB. */
-- (nullable instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-- (nullable instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (nullable instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
+- (nullable instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Return the number of color components (including alpha). */
 @property (readonly) size_t numberOfComponents;
@@ -75,16 +75,16 @@
 @property (readonly) NSString *stringRepresentation;
 
 /* Convenience constant CIColors in the sRGB colorspace. */
-@property (class, strong, readonly) CIColor *blackColor   API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-@property (class, strong, readonly) CIColor *whiteColor   API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-@property (class, strong, readonly) CIColor *grayColor    API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-@property (class, strong, readonly) CIColor *redColor     API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-@property (class, strong, readonly) CIColor *greenColor   API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-@property (class, strong, readonly) CIColor *blueColor    API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-@property (class, strong, readonly) CIColor *cyanColor    API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-@property (class, strong, readonly) CIColor *magentaColor API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-@property (class, strong, readonly) CIColor *yellowColor  API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-@property (class, strong, readonly) CIColor *clearColor   API_AVAILABLE(mac(10.12), ios(mac(10.12)));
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
 
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIContext.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIContext.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2019-06-01 13:44:14.000000000 -0700
@@ -7,7 +7,7 @@
 #import <CoreImage/CoreImageDefines.h>
 #import <CoreVideo/CoreVideo.h>
 
-#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_UIKITFORMAC)
  #import <OpenGLES/EAGL.h>
 #elif TARGET_OS_OSX
  #import <OpenGL/CGLTypes.h>
@@ -39,26 +39,26 @@
 CORE_IMAGE_EXPORT CIContextOption const kCIContextWorkingColorSpace;
 
 /* An NSNumber with a CIFormat value defining the pixel format to use for intermediate buffers.
-* On iOS GPU the supported values for this key are RGBA8 and RGBAh. If not specified RGBA8 us used.
-* On iOS CPU the only supported value for this key is RGBAf. If not specified RGBAf us used.
-* On OSX GPU the supported values for this key are RGBA8, RGBAh and RGBAf. If not specified RGBAh us used.
-* On OSX CPU the supported values for this key are RGBA8, RGBAh and RGBAf. If not specified RGBAh us used. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextWorkingFormat API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+ * On iOS the supported values for this key are RGBA8 and RGBAh. If not specified:
+ *   RGBA8 is used if app is linked against OSX 10.12 SDK or earlier.
+ *   RGBAh is used if app is linked against OSX 10.13 SDK or later.
+ * On OSX the supported values for this key are RGBA8, RGBAh and RGBAf. If not specified, RGBAh is used. */
+CORE_IMAGE_EXPORT CIContextOption const kCIContextWorkingFormat NS_AVAILABLE(10_4,8_0);
 
 /* A boolean NSNumber controlling the quality of affine downsample operations.
  * @YES implies that more quality is desired.
  * On iOS the default value is @NO.
  * On OSX the default value is @YES. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextHighQualityDownsample API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextHighQualityDownsample NS_AVAILABLE(10_11,9_0);
 
 /* A boolean NSNumber controlling whether output renders produce alpha-premultiplied pixels.
  * The default value is @YES. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextOutputPremultiplied API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextOutputPremultiplied NS_AVAILABLE(10_4,7_0);
 
 /* A boolean NSNumber controlling how intermediate buffers are cached.
  * If @NO, the context will empty intermediates during and after renders.
  * The default value is @YES. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextCacheIntermediates API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextCacheIntermediates NS_AVAILABLE(10_12,10_0);
 
 /* An NSNumber with a boolean value. When @YES the context will use
  * software rendering on macOS. */
@@ -66,7 +66,12 @@
 
 /* An NSNumber with a boolean value. When @YES the context will use 
  * low priority rendering on the GPU. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextPriorityRequestLow API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextPriorityRequestLow NS_AVAILABLE(10_12, 8_0);
+
+/* A boolean value specifying whether or not to allow use of low-power devices for GPU rendering.
+ * If @YES, the context will use a low power GPU if available and the high power device is not already in use.
+ * The default value is @NO which instructs the context to use the highest power/performance device. */
+CORE_IMAGE_EXPORT CIContextOption const kCIContextAllowLowPower NS_AVAILABLE(10_12, 13_0);
 
 
 #pragma mark - contextWithCGLContext
@@ -107,7 +112,7 @@
  */
 + (CIContext *)contextWithCGContext:(CGContextRef)cgctx
                             options:(nullable NSDictionary<CIContextOption, id> *)options
-    API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+    NS_AVAILABLE(10_4,9_0);
 
 
 #pragma mark - context without specifying a destination
@@ -122,14 +127,14 @@
  */
 
 + (CIContext *)contextWithOptions:(nullable NSDictionary<CIContextOption, id> *)options
-    API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+    NS_AVAILABLE(10_4,5_0);
 
-+ (CIContext *)context API_AVAILABLE(mac(10.4), ios(mac(10.4)));
++ (CIContext *)context NS_AVAILABLE(10_4,5_0);
 
 - (instancetype)initWithOptions:(nullable NSDictionary<CIContextOption, id> *)options
-API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+NS_AVAILABLE(10_4,5_0);
 
-- (instancetype)init API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+- (instancetype)init NS_AVAILABLE(10_4,5_0);
 
 
 #pragma mark - contextWithEAGLContext
@@ -141,7 +146,7 @@
  *
  * The [context drawImage:...] render methods will render to the EAGLContext.
  */
-#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_UIKITFORMAC)
 + (CIContext *)contextWithEAGLContext:(EAGLContext *)eaglContext
     CI_GL_DEPRECATED_IOS(5_0,12_0);
 
@@ -156,21 +161,21 @@
 /* If a system has more than one MTLDevice, then you can create a CIContext
  * that uses a specific device. If a client wishes to use the default MTLDevice
  * then call [CIContext contextWithOptions:] instead. */
-+ (CIContext *)contextWithMTLDevice:(id<MTLDevice>)device API_AVAILABLE(mac(10.11), ios(mac(10.11)));
++ (CIContext *)contextWithMTLDevice:(id<MTLDevice>)device NS_AVAILABLE(10_11,9_0);
 
 + (CIContext *)contextWithMTLDevice:(id<MTLDevice>)device
                             options:(nullable NSDictionary<CIContextOption, id> *)options
-    API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+    NS_AVAILABLE(10_11,9_0);
 
 
 #pragma mark - properties
 
 // The working color space of the CIContext
 // The property will be null if the context was created with color management disabled.
-@property (nullable, nonatomic, readonly) CGColorSpaceRef workingColorSpace API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property (nullable, nonatomic, readonly) CGColorSpaceRef workingColorSpace NS_AVAILABLE(10_11,9_0);
 
 // The working pixel format of the CIContext used for intermediate buffers
-@property (nonatomic, readonly) CIFormat workingFormat API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property (nonatomic, readonly) CIFormat workingFormat NS_AVAILABLE(10_11,9_0);
 
 
 #pragma mark - render methods
@@ -187,42 +192,6 @@
            inRect:(CGRect)inRect
          fromRect:(CGRect)fromRect;
 
-/* Render the region 'fromRect' of image 'image' into a temporary buffer using
- * the context, then create and return a new CoreGraphics image with
- * the results. The caller is responsible for releasing the returned image.
- * The return value will be null if size is empty or too big. */
-- (nullable CGImageRef)createCGImage:(CIImage *)image
-                            fromRect:(CGRect)fromRect
-CF_RETURNS_RETAINED;
-
-/* Create a new CGImage from the specified subrect of the image. If
- * non-nil the new image will be created in the specified format and colorspace.
- * The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome
- * and must match the specified CIFormat.
- * This will return null if fromRect is empty or infinite or the format isn't supported.
- */
-- (nullable CGImageRef)createCGImage:(CIImage *)image
-                            fromRect:(CGRect)fromRect
-                              format:(CIFormat)format
-                          colorSpace:(nullable CGColorSpaceRef)colorSpace
-CF_RETURNS_RETAINED;
-
-/* Create a new CGImage from the specified subrect of the image.
- * The new CGImageRef will be created in the specified format and colorspace.
- * The return value will be null if fromRect is empty or infinite.
- * The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome
- * and must match the specified CIFormat.
- * This will return null if fromRect is empty or infinite or the format isn't supported.
- * If deferred is NO, then the CIImage will be rendered once when this method is called.
- * If deferred is YES, then the CIImage will be rendered whenever the CGImage is rendered.
- */
-- (nullable CGImageRef)createCGImage:(CIImage *)image
-                            fromRect:(CGRect)fromRect
-                              format:(CIFormat)format
-                          colorSpace:(nullable CGColorSpaceRef)colorSpace
-                            deferred:(BOOL)deferred
-CF_RETURNS_RETAINED API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-
 /* Create a CoreGraphics layer object suitable for creating content for
  * subsequently rendering into this CI context. The 'info' parameter is
  * passed into CGLayerCreate () as the auxiliaryInfo dictionary.
@@ -248,7 +217,7 @@
 		format:(CIFormat)format
 	colorSpace:(nullable CGColorSpaceRef)colorSpace;
 
-#if !TARGET_OS_SIMULATOR
+#if COREIMAGE_SUPPORTS_IOSURFACE
 /* Render 'image' to the given IOSurface.
  * The 'bounds' parameter has the following behavior:
  *    The 'image' is rendered into 'surface' so that
@@ -258,7 +227,7 @@
 - (void)render:(CIImage *)image
    toIOSurface:(IOSurfaceRef)surface
 		bounds:(CGRect)bounds
-	colorSpace:(nullable CGColorSpaceRef)colorSpace API_AVAILABLE(mac(10.6), ios(mac(10.6)));
+	colorSpace:(nullable CGColorSpaceRef)colorSpace NS_AVAILABLE(10_6,5_0);
 #endif
 
 /* Render 'image' into the given CVPixelBuffer. 
@@ -268,7 +237,7 @@
  *   CI will color match to the context's output colorspace.
  */
 - (void)render:(CIImage *)image 
-toCVPixelBuffer:(CVPixelBufferRef)buffer API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+toCVPixelBuffer:(CVPixelBufferRef)buffer NS_AVAILABLE(10_11,5_0);
 
 /* Render 'image' to the given CVPixelBufferRef.
  * The 'bounds' parameter has the following behavior:
@@ -282,7 +251,7 @@
 - (void)render:(CIImage *)image
 toCVPixelBuffer:(CVPixelBufferRef)buffer
         bounds:(CGRect)bounds
-    colorSpace:(nullable CGColorSpaceRef)colorSpace API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+    colorSpace:(nullable CGColorSpaceRef)colorSpace NS_AVAILABLE(10_11,5_0);
 
 /* Render 'bounds' of 'image' to a Metal texture, optionally specifying what command buffer to use.
  * Texture type must be MTLTexture2D.
@@ -291,7 +260,7 @@
   toMTLTexture:(id<MTLTexture>)texture
  commandBuffer:(nullable id<MTLCommandBuffer>)commandBuffer
         bounds:(CGRect)bounds
-    colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+    colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_11,9_0);
 
 
 #pragma mark -
@@ -304,7 +273,7 @@
 
 /* Frees any cached data (such as temporary images) associated with the
  * context. This also runs the garbage collector. */
-- (void)clearCaches API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+- (void)clearCaches NS_AVAILABLE(10_4,10_0);
 
 /* Returns the maximum dimension for input images that can be processed 
  * on the context. */
@@ -317,6 +286,47 @@
 @end
 
 
+@interface CIContext (createCGImage)
+
+/* Render the region 'fromRect' of image 'image' into a temporary buffer using
+ * the context, then create and return a new CoreGraphics image with
+ * the results. The caller is responsible for releasing the returned image.
+ * The return value will be null if size is empty or too big. */
+- (nullable CGImageRef)createCGImage:(CIImage *)image
+                            fromRect:(CGRect)fromRect
+CF_RETURNS_RETAINED;
+
+/* Create a new CGImage from the specified subrect of the image. If
+ * non-nil the new image will be created in the specified format and colorspace.
+ * The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome
+ * and must match the specified CIFormat.
+ * This will return null if fromRect is empty or infinite or the format isn't supported.
+ */
+- (nullable CGImageRef)createCGImage:(CIImage *)image
+                            fromRect:(CGRect)fromRect
+                              format:(CIFormat)format
+                          colorSpace:(nullable CGColorSpaceRef)colorSpace
+CF_RETURNS_RETAINED;
+
+/* Create a new CGImage from the specified subrect of the image.
+ * The new CGImageRef will be created in the specified format and colorspace.
+ * The return value will be null if fromRect is empty or infinite.
+ * The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome
+ * and must match the specified CIFormat.
+ * This will return null if fromRect is empty or infinite or the format isn't supported.
+ * If deferred is NO, then the CIImage will be rendered once when this method is called.
+ * If deferred is YES, then the CIImage will be rendered whenever the CGImage is rendered.
+ */
+- (nullable CGImageRef)createCGImage:(CIImage *)image
+                            fromRect:(CGRect)fromRect
+                              format:(CIFormat)format
+                          colorSpace:(nullable CGColorSpaceRef)colorSpace
+                            deferred:(BOOL)deferred
+CF_RETURNS_RETAINED NS_AVAILABLE(10_12,10_0);
+
+@end
+
+
 @interface CIContext (OfflineGPUSupport)
 
 /* Not all GPUs will be driving a display. If they are offline we can still use them
@@ -345,12 +355,12 @@
 
 @interface CIContext (ImageRepresentation)
 
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVDepthData API_AVAILABLE(mac(10.13), ios(mac(10.13)));
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDepthImage API_AVAILABLE(mac(10.13), ios(mac(10.13)));
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDisparityImage API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVDepthData NS_AVAILABLE(10_13,11_0);
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDepthImage NS_AVAILABLE(10_13,11_0);
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDisparityImage NS_AVAILABLE(10_13,11_0);
 
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVPortraitEffectsMatte API_AVAILABLE(mac(10.14), ios(mac(10.14)));
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationPortraitEffectsMatteImage API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVPortraitEffectsMatte NS_AVAILABLE(10_14,12_0);
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationPortraitEffectsMatteImage NS_AVAILABLE(10_14,12_0);
 
 /* Render a CIImage to TIFF data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -359,7 +369,7 @@
 - (nullable NSData*) TIFFRepresentationOfImage:(CIImage*)image
                                         format:(CIFormat)format
                                     colorSpace:(CGColorSpaceRef)colorSpace
-                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to JPEG data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome. */
@@ -369,7 +379,7 @@
 /* kCIImageRepresentationPortraitEffectsMatteImage. */
 - (nullable NSData*) JPEGRepresentationOfImage:(CIImage*)image
                                     colorSpace:(CGColorSpaceRef)colorSpace
-                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to HEIF data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -381,7 +391,7 @@
 - (nullable NSData*) HEIFRepresentationOfImage:(CIImage*)image
                                         format:(CIFormat)format
                                     colorSpace:(CGColorSpaceRef)colorSpace
-                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options API_AVAILABLE(mac(10.13_4), ios(mac(10.13_4)));
+                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_13_4,11_0);
 
 /* Render a CIImage to PNG data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -390,7 +400,7 @@
 - (nullable NSData*) PNGRepresentationOfImage:(CIImage*)image
                                        format:(CIFormat)format
                                    colorSpace:(CGColorSpaceRef)colorSpace
-                                      options:(NSDictionary<CIImageRepresentationOption, id>*)options API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                                      options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_13,11_0);
 
 /* Render a CIImage to TIFF file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -401,7 +411,7 @@
                                  format:(CIFormat)format
                              colorSpace:(CGColorSpaceRef)colorSpace 
                                 options:(NSDictionary<CIImageRepresentationOption, id>*)options
-                                  error:(NSError **)errorPtr API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+                                  error:(NSError **)errorPtr NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to PNG file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -412,7 +422,7 @@
                                 format:(CIFormat)format
                             colorSpace:(CGColorSpaceRef)colorSpace
                                options:(NSDictionary<CIImageRepresentationOption, id>*)options
-                                 error:(NSError **)errorPtr API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                                 error:(NSError **)errorPtr NS_AVAILABLE(10_13,11_0);
 
 /* Render a CIImage to JPEG file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome. */
@@ -424,7 +434,7 @@
                                   toURL:(NSURL*)url
                              colorSpace:(CGColorSpaceRef)colorSpace
                                 options:(NSDictionary<CIImageRepresentationOption, id>*)options
-                                  error:(NSError **)errorPtr API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+                                  error:(NSError **)errorPtr NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to HEIF file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -438,7 +448,7 @@
                                  format:(CIFormat)format
                              colorSpace:(CGColorSpaceRef)colorSpace
                                 options:(NSDictionary<CIImageRepresentationOption, id>*)options
-                                  error:(NSError **)errorPtr API_AVAILABLE(mac(10.13_4), ios(mac(10.13_4)));
+                                  error:(NSError **)errorPtr NS_AVAILABLE(10_13_4,11_0);
 
 
 @end
@@ -453,14 +463,14 @@
  *
  */
 
-- (nullable CIFilter *) depthBlurEffectFilterForImageURL:(NSURL *)url options:(nullable NSDictionary *)options API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+- (nullable CIFilter *) depthBlurEffectFilterForImageURL:(NSURL *)url options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
 
 /* This is the same as the method above expect it uses NSData to instantiate the image data
  * instead of the contents of a NSURL.
  *
  */
 
-- (nullable CIFilter *) depthBlurEffectFilterForImageData:(NSData *)data options:(nullable NSDictionary *)options API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+- (nullable CIFilter *) depthBlurEffectFilterForImageData:(NSData *)data options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
 
 
 /* Create and CIFilter instance for 'image' that can be used to apply the CIDepthBlurEffect.
@@ -478,7 +488,15 @@
                                        disparityImage:(CIImage *)disparityImage
                                  portraitEffectsMatte:(nullable CIImage *)portraitEffectsMatte
                                           orientation:(CGImagePropertyOrientation)orientation
-                                              options:(nullable NSDictionary *)options API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+                                              options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
+
+- (nullable CIFilter *) depthBlurEffectFilterForImage:(CIImage *)image
+                                       disparityImage:(CIImage *)disparityImage
+                                 portraitEffectsMatte:(nullable CIImage *)portraitEffectsMatte
+                             hairSemanticSegmentation:(nullable CIImage *)hairSemanticSegmentation
+                                          orientation:(CGImagePropertyOrientation)orientation
+                                              options:(nullable NSDictionary *)options NS_AVAILABLE(10_15,13_0);
+
 
 @end
 
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIDetector.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIDetector.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIDetector.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIDetector.h	2019-06-01 22:40:05.000000000 -0700
@@ -35,19 +35,19 @@
 + (nullable CIDetector *)detectorOfType:(NSString*)type
                                 context:(nullable CIContext *)context
                                 options:(nullable NSDictionary<NSString *,id> *)options
-    API_AVAILABLE(mac(10.7), ios(mac(10.7)));
+    NS_AVAILABLE(10_7, 5_0);
 
 /** Returns an array of CIFeature instances in the given image.
  The array is sorted by confidence, highest confidence first. */
 - (NSArray<CIFeature *> *)featuresInImage:(CIImage *)image
-    API_AVAILABLE(mac(10.7), ios(mac(10.7)));
+    NS_AVAILABLE(10_7, 5_0);
 
 /** Returns an array of CIFeature instances in the given image.
  The array is sorted by confidence, highest confidence first.
  The options dictionary can contain a CIDetectorImageOrientation key value. */
 - (NSArray<CIFeature *> *)featuresInImage:(CIImage *)image
                                   options:(nullable NSDictionary<NSString *,id> *)options
-    API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+    NS_AVAILABLE(10_8, 5_0);
 
 @end
 
@@ -55,33 +55,33 @@
 // Types to be used for +[CIDetector detectorOfType:context:options:]
 
 /* Specifies a detector type for face recognition. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorTypeFace API_AVAILABLE(mac(10.7), ios(mac(10.7)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTypeFace NS_AVAILABLE(10_7, 5_0);
 
 /* Specifies a detector type for rectangle detection. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorTypeRectangle API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTypeRectangle NS_AVAILABLE(10_10, 8_0);
 
 /* Specifies a detector type for barcode detection. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorTypeQRCode API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTypeQRCode NS_AVAILABLE(10_10, 8_0);
 
 /* Specifies a detector type for text detection. */
 #if __OBJC2__
-CORE_IMAGE_EXPORT NSString* const CIDetectorTypeText API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTypeText NS_AVAILABLE(10_11, 9_0);
 #endif
 
 // Options that can be used with +[CIDetector detectorOfType:context:options:]
 
 /* The key in the options dictionary used to specify a accuracy / performance tradeoff to be used. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracy API_AVAILABLE(mac(10.7), ios(mac(10.7)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracy NS_AVAILABLE(10_7, 5_0);
 
 /* These are values to be used with the CIDetectorAccuracy key when created a CIDetector.
  There is a performance / accuracy tradeoff to be made. The default value will work well for most
  situations, but using these the detector will favour performance over accuracy or
  accuracy over performance. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracyLow API_AVAILABLE(mac(10.7), ios(mac(10.7))); /* Lower accuracy, higher performance */
-CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracyHigh API_AVAILABLE(mac(10.7), ios(mac(10.7))); /* Lower performance, higher accuracy */
+CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracyLow NS_AVAILABLE(10_7, 5_0); /* Lower accuracy, higher performance */
+CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracyHigh NS_AVAILABLE(10_7, 5_0); /* Lower performance, higher accuracy */
 
 /*The key in the options dictionary used to specify that feature tracking should be used. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorTracking API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTracking NS_AVAILABLE(10_8, 6_0);
 
 /* The key in the options dictionary used to specify the minimum size that the
  detector will recognize as a feature. */
@@ -98,16 +98,16 @@
 /* For text detector, the value for this key is an float NSNumber
  from 0.0 ... 1.0 that represents a percentage of height of an input image.
  valid values range: 0.0 <= CIDetectorMinFeatureSize <= 1.0. The default value is 10/(height of input image). */
-CORE_IMAGE_EXPORT NSString* const CIDetectorMinFeatureSize API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorMinFeatureSize NS_AVAILABLE(10_8, 6_0);
 
 /* For rectangle detector, the value for this key is an integer NSNumber
  from 1 ... 256 that represents the maximum number of features to return. 
  valid value range: 1 <= CIDetectorMaxFeatureCount <= 256. The default value is 1.
  */
-CORE_IMAGE_EXPORT NSString* const CIDetectorMaxFeatureCount API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorMaxFeatureCount NS_AVAILABLE(10_12, 10_0);
 
 /* The key in the options dictionary used to specify number of angles, the value for this key is one of 1, 3, 5, 7, 9, 11.*/
-CORE_IMAGE_EXPORT NSString* const CIDetectorNumberOfAngles API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorNumberOfAngles NS_AVAILABLE(10_11, 9_0);
 
 // Options that can be used with -[CIDetector featuresInImage:options:]
 
@@ -115,20 +115,20 @@
  found in kCGImagePropertyOrientation.  If present, the detection will be done
  based on that orientation but the coordinates in the returned features will
  still be based on those of the image. */
-CORE_IMAGE_EXPORT NSString *const CIDetectorImageOrientation API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+CORE_IMAGE_EXPORT NSString *const CIDetectorImageOrientation NS_AVAILABLE(10_8, 5_0);
 
 /* The value for this key is a bool NSNumber. If true, facial expressions, such as blinking and closed eyes are extracted */
-CORE_IMAGE_EXPORT NSString *const CIDetectorEyeBlink API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CORE_IMAGE_EXPORT NSString *const CIDetectorEyeBlink NS_AVAILABLE(10_9, 7_0);
 
 
 /* The value for this key is a bool NSNumber. If true, facial expressions, such as smile are extracted */
-CORE_IMAGE_EXPORT NSString *const CIDetectorSmile API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CORE_IMAGE_EXPORT NSString *const CIDetectorSmile NS_AVAILABLE(10_9, 7_0);
 
 /* The value for this key is a float NSNumber. Specifies the per frame focal length.  */
-CORE_IMAGE_EXPORT NSString* const CIDetectorFocalLength API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorFocalLength NS_AVAILABLE(10_10, 8_0);
 
 /* The value for this key is a float NSNumber. Specifies the aspect ratio of the rectangle detected.  */
-CORE_IMAGE_EXPORT NSString* const CIDetectorAspectRatio API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT NSString* const CIDetectorAspectRatio NS_AVAILABLE(10_10, 8_0);
 
 #if __OBJC2__
 /* The value for this key is a bool NSNumber. Controls whether the text detector should detect subfeatures or not. The default value is NO */
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIFeature.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFeature.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIFeature.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFeature.h	2019-05-18 18:35:59.000000000 -0700
@@ -129,7 +129,7 @@
 
 @property (nullable, readonly) NSString* messageString;
 
-@property (nullable, readonly) CIQRCodeDescriptor *symbolDescriptor API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+@property (nullable, readonly) CIQRCodeDescriptor *symbolDescriptor NS_AVAILABLE(10_13, 11_0);
 
 @end
 
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIFilter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilter.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIFilter.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilter.h	2019-06-01 22:40:06.000000000 -0700
@@ -21,14 +21,14 @@
 CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterDisplayName;
 
 /** Description of the filter intended for UI display (eg. localized) */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeDescription API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeDescription NS_AVAILABLE(10_5, 9_0);
 
 /** The version of OS X and iOS a filter was first available in. */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterAvailable_Mac API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterAvailable_iOS API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterAvailable_Mac NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterAvailable_iOS NS_AVAILABLE(10_11, 9_0);
 
 /** URL for the reference documentation of the filter. See localizedReferenceDocumentationForFilterName. */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeReferenceDocumentation API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeReferenceDocumentation NS_AVAILABLE(10_5, 9_0);
 
 /** Array of filter category names (see below) */
 CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterCategories;
@@ -66,19 +66,19 @@
 
 /** Key to request the desired set of controls in a filter UIView. The defined values for this key are:
     CIUISetBasic, CIUISetIntermediate, CIUISetAdvanced and CIUISetDevelopment. */
-CORE_IMAGE_EXPORT NSString * const kCIUIParameterSet API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCIUIParameterSet NS_AVAILABLE(10_5, 9_0);
 
 /** Constant for requesting controls that are appropiate in an basic user scenario, meaning the bare minimum of settings to control the filter. */
-CORE_IMAGE_EXPORT NSString * const kCIUISetBasic API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCIUISetBasic NS_AVAILABLE(10_5, 9_0);
 
 /** Constant for requesting controls that are appropiate in an intermediate user scenario. */
-CORE_IMAGE_EXPORT NSString * const kCIUISetIntermediate API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCIUISetIntermediate NS_AVAILABLE(10_5, 9_0);
 
 /** Constant for requesting controls that are appropiate in an advanced user scenario. */
-CORE_IMAGE_EXPORT NSString * const kCIUISetAdvanced API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCIUISetAdvanced NS_AVAILABLE(10_5, 9_0);
 
 /** Constant for requesting controls that should only be visible for development purposes. */
-CORE_IMAGE_EXPORT NSString * const kCIUISetDevelopment API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCIUISetDevelopment NS_AVAILABLE(10_5, 9_0);
 
 
 /* Types for numbers */
@@ -89,10 +89,10 @@
 CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeBoolean;
 
 /** Indicates that the key uses integer values. */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeInteger API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeInteger NS_AVAILABLE(10_5, 5_0);
 
 /** Indicates that the key uses non negative integer values. */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeCount API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeCount NS_AVAILABLE(10_5, 5_0);
 
 /* Types for 2-element vectors */
 CORE_IMAGE_EXPORT NSString * const kCIAttributeTypePosition;
@@ -105,15 +105,15 @@
 CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeRectangle;
 
 /* Types for colors */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeOpaqueColor API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeColor API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeOpaqueColor NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeColor NS_AVAILABLE(10_11, 5_0);
 
 /* Types for images */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeGradient API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeImage API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeGradient NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeImage NS_AVAILABLE(10_11, 5_0);
 
 /* Types for NSValue of CGAffineTransform */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeTransform API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeTransform NS_AVAILABLE(10_11, 5_0);
 
 
 /* Categories */
@@ -126,7 +126,7 @@
 CORE_IMAGE_EXPORT NSString * const kCICategoryTransition;
 CORE_IMAGE_EXPORT NSString * const kCICategoryTileEffect;
 CORE_IMAGE_EXPORT NSString * const kCICategoryGenerator;
-CORE_IMAGE_EXPORT NSString * const kCICategoryReduction API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCICategoryReduction NS_AVAILABLE(10_5, 5_0);
 CORE_IMAGE_EXPORT NSString * const kCICategoryGradient;
 CORE_IMAGE_EXPORT NSString * const kCICategoryStylize;
 CORE_IMAGE_EXPORT NSString * const kCICategorySharpen;
@@ -137,7 +137,7 @@
 CORE_IMAGE_EXPORT NSString * const kCICategoryNonSquarePixels;
 CORE_IMAGE_EXPORT NSString * const kCICategoryHighDynamicRange;
 CORE_IMAGE_EXPORT NSString * const kCICategoryBuiltIn;
-CORE_IMAGE_EXPORT NSString * const kCICategoryFilterGenerator API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT NSString * const kCICategoryFilterGenerator NS_AVAILABLE(10_5, 9_0);
 
 
 /* Options keys for [CIFilter apply:arguments:options:] and [CIFilter apply:...] methods. */
@@ -154,37 +154,37 @@
 
 /* common filter parameter keys */
 
-CORE_IMAGE_EXPORT NSString * const kCIOutputImageKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputBackgroundImageKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputImageKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputDepthImageKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
-CORE_IMAGE_EXPORT NSString * const kCIInputDisparityImageKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
-CORE_IMAGE_EXPORT NSString * const kCIInputAmountKey API_AVAILABLE(mac(10.14), ios(mac(10.14)));
-CORE_IMAGE_EXPORT NSString * const kCIInputTimeKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputTransformKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputScaleKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputAspectRatioKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputCenterKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputRadiusKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputAngleKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputRefractionKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputWidthKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputSharpnessKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputIntensityKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputEVKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputSaturationKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputColorKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputBrightnessKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputContrastKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputBiasKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputWeightsKey API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT NSString * const kCIInputGradientImageKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputMaskImageKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputMatteImageKey API_AVAILABLE(mac(10.14), ios(mac(10.14)));
-CORE_IMAGE_EXPORT NSString * const kCIInputShadingImageKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputTargetImageKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputExtentKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-CORE_IMAGE_EXPORT NSString * const kCIInputVersionKey API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORE_IMAGE_EXPORT NSString * const kCIOutputImageKey NS_AVAILABLE(10_5, 5_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputBackgroundImageKey NS_AVAILABLE(10_5, 5_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputImageKey NS_AVAILABLE(10_5, 5_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputDepthImageKey NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputDisparityImageKey NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputAmountKey NS_AVAILABLE(10_14, 12_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputTimeKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputTransformKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputScaleKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputAspectRatioKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputCenterKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputRadiusKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputAngleKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputRefractionKey NS_AVAILABLE(10_5, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputWidthKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputSharpnessKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputIntensityKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputEVKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputSaturationKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputColorKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputBrightnessKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputContrastKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputBiasKey NS_AVAILABLE(10_5, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputWeightsKey NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputGradientImageKey NS_AVAILABLE(10_5, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputMaskImageKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputMatteImageKey NS_AVAILABLE(10_14, 12_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputShadingImageKey NS_AVAILABLE(10_5, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputTargetImageKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputExtentKey NS_AVAILABLE(10_5, 7_0);
+CORE_IMAGE_EXPORT NSString * const kCIInputVersionKey NS_AVAILABLE(10_11, 6_0);
 
 
 @class CIKernel, CIImage;
@@ -200,7 +200,7 @@
     void *_priv[8];
 }
 
-@property (readonly, nonatomic, nullable) CIImage *outputImage API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+@property (readonly, nonatomic, nullable) CIImage *outputImage NS_AVAILABLE(10_10, 5_0);
 
 /* The name of the filter. On OSX and iOS 10, this property is read-write.
  * This can be useful when using CIFilters with CoreAnimation or SceneKit.
@@ -208,8 +208,8 @@
  * a unique path such as "filters.myExposureFilter.inputEV" could be used.
  * CALayer animations may also access filter attributes via key-paths. */
 @property (nonatomic, copy) NSString *name;
-- (NSString *)name API_AVAILABLE(mac(10.5), ios(mac(10.5)));
-- (void)setName:(NSString *)aString API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+- (NSString *)name NS_AVAILABLE(10_5,5_0);
+- (void)setName:(NSString *)aString NS_AVAILABLE(10_5,10_0);
 
 /* The 'enabled' property is used only by CoreAnimation and is animatable.
  * In Core Animation, a CIFilter only applied to its input when this
@@ -249,6 +249,19 @@
 @end
 
 
+@protocol CIFilter
+
+    @property (readonly, nonatomic, nullable) CIImage *outputImage;
+
+    @optional
+
+    // CIFilter subclasses can implement 'customAttributes' to return a dictionary
+    // containing key/value pairs describing the filter. (see description of keys below)
+    + (nullable NSDictionary<NSString *,id>*) customAttributes;
+
+@end
+
+
 /** Methods to register a filter and get access to the list of registered filters
  Use these methods to create filters and find filters. */
 @interface CIFilter (CIFilterRegistry)
@@ -270,7 +283,7 @@
  On OSX, any of the filter input parameters not specified in the dictionary will be undefined.
  On iOS, any of the filter input parameters not specified in the dictionary will be set to default values. */
 + (nullable CIFilter *)filterWithName:(NSString *)name
-                  withInputParameters:(nullable NSDictionary<NSString *,id> *)params API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+                  withInputParameters:(nullable NSDictionary<NSString *,id> *)params NS_AVAILABLE(10_10, 8_0);
 
 /** Returns an array containing all published filter names in a category. */
 + (NSArray<NSString *> *)filterNamesInCategory:(nullable NSString *)category;
@@ -288,21 +301,21 @@
 */
 + (void)registerFilterName:(NSString *)name
                constructor:(id<CIFilterConstructor>)anObject
-           classAttributes:(NSDictionary<NSString *,id> *)attributes API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+           classAttributes:(NSDictionary<NSString *,id> *)attributes NS_AVAILABLE(10_4, 9_0);
 
 /** Returns the localized name of a filter for display in the UI. */
-+ (nullable NSString *)localizedNameForFilterName:(NSString *)filterName API_AVAILABLE(mac(10.4), ios(mac(10.4)));
++ (nullable NSString *)localizedNameForFilterName:(NSString *)filterName NS_AVAILABLE(10_4, 9_0);
 
 /** Returns the localized name of a category for display in the UI. */
-+ (NSString *)localizedNameForCategory:(NSString *)category API_AVAILABLE(mac(10.4), ios(mac(10.4)));
++ (NSString *)localizedNameForCategory:(NSString *)category NS_AVAILABLE(10_4, 9_0);
 
 /** Returns the localized description of a filter for display in the UI. */
-+ (nullable NSString *)localizedDescriptionForFilterName:(NSString *)filterName API_AVAILABLE(mac(10.4), ios(mac(10.4)));
++ (nullable NSString *)localizedDescriptionForFilterName:(NSString *)filterName NS_AVAILABLE(10_4, 9_0);
 
 /** Returns the URL to the localized reference documentation describing the filter.
 
  The URL can be a local file or a remote document on a webserver. It is possible, that this method returns nil (like filters that predate this feature). A client of this API has to handle this case gracefully. */
-+ (nullable NSURL *)localizedReferenceDocumentationForFilterName:(NSString *)filterName API_AVAILABLE(mac(10.4), ios(mac(10.4)));
++ (nullable NSURL *)localizedReferenceDocumentationForFilterName:(NSString *)filterName NS_AVAILABLE(10_4, 9_0);
 
 @end
 
@@ -320,14 +333,14 @@
  */
 + (nullable NSData*)serializedXMPFromFilters:(NSArray<CIFilter *> *)filters
                             inputImageExtent:(CGRect)extent
-    API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+    NS_AVAILABLE(10_9, 6_0);
 
 /* Return an array of CIFilters de-serialized from XMP data.
  */
 + (NSArray<CIFilter *> *)filterArrayFromSerializedXMP:(NSData *)xmpData
                                      inputImageExtent:(CGRect)extent
                                                 error:(NSError **)outError
-    API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+    NS_AVAILABLE(10_9, 6_0);
 
 @end
 
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIFilterBuiltins.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIFilterBuiltins.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2019-06-01 22:38:17.000000000 -0700
@@ -0,0 +1,999 @@
+
+#if TARGET_OS_OSX || TARGET_OS_IOS || TARGET_OS_TV
+
+#import <CoreImage/CIFilter.h>
+@class CIVector;
+@class CIColor;
+@class CIBarcodeDescriptor;
+@class MLModel;
+
+NS_ASSUME_NONNULL_BEGIN
+
+// CICategoryGradient
+@protocol CIGaussianGradient <CIFilter>
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic, retain) CIColor *color0;
+  @property (nonatomic, retain) CIColor *color1;
+  @property (nonatomic) float radius;
+@end
+@protocol CIHueSaturationValueGradient <CIFilter>
+  @property (nonatomic) float value;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float softness;
+  @property (nonatomic) float dither;
+  @property (nonatomic, nullable) CGColorSpaceRef colorSpace;
+@end
+@protocol CILinearGradient <CIFilter>
+  @property (nonatomic) CGPoint point0;
+  @property (nonatomic) CGPoint point1;
+  @property (nonatomic, retain) CIColor *color0;
+  @property (nonatomic, retain) CIColor *color1;
+@end
+@protocol CIRadialGradient <CIFilter>
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius0;
+  @property (nonatomic) float radius1;
+  @property (nonatomic, retain) CIColor *color0;
+  @property (nonatomic, retain) CIColor *color1;
+@end
+@protocol CISmoothLinearGradient <CIFilter>
+  @property (nonatomic) CGPoint point0;
+  @property (nonatomic) CGPoint point1;
+  @property (nonatomic, retain) CIColor *color0;
+  @property (nonatomic, retain) CIColor *color1;
+@end
+
+// CICategorySharpen
+@protocol CISharpenLuminance <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float sharpness;
+  @property (nonatomic) float radius;
+@end
+@protocol CIUnsharpMask <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float intensity;
+@end
+
+// CICategoryHalftoneEffect
+@protocol CICircularScreen <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float width;
+  @property (nonatomic) float sharpness;
+@end
+@protocol CICMYKHalftone <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float width;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float sharpness;
+  @property (nonatomic) float grayComponentReplacement;
+  @property (nonatomic) float underColorRemoval;
+@end
+@protocol CIDotScreen <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+  @property (nonatomic) float sharpness;
+@end
+@protocol CIHatchedScreen <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+  @property (nonatomic) float sharpness;
+@end
+@protocol CILineScreen <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+  @property (nonatomic) float sharpness;
+@end
+
+// CICategoryGeometryAdjustment
+@protocol CIBicubicScaleTransform <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float scale;
+  @property (nonatomic) float aspectRatio;
+  @property (nonatomic) float parameterB;
+  @property (nonatomic) float parameterC;
+@end
+@protocol CIEdgePreserveUpsample <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *smallImage;
+  @property (nonatomic) float spatialSigma;
+  @property (nonatomic) float lumaSigma;
+@end
+@protocol CILanczosScaleTransform <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float scale;
+  @property (nonatomic) float aspectRatio;
+@end
+@protocol CIPerspectiveCorrection <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint topLeft;
+  @property (nonatomic) CGPoint topRight;
+  @property (nonatomic) CGPoint bottomRight;
+  @property (nonatomic) CGPoint bottomLeft;
+  @property (nonatomic) bool crop;
+@end
+@protocol CIPerspectiveTransform <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint topLeft;
+  @property (nonatomic) CGPoint topRight;
+  @property (nonatomic) CGPoint bottomRight;
+  @property (nonatomic) CGPoint bottomLeft;
+@end
+@protocol CIPerspectiveTransformWithExtent <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGRect extent;
+  @property (nonatomic) CGPoint topLeft;
+  @property (nonatomic) CGPoint topRight;
+  @property (nonatomic) CGPoint bottomRight;
+  @property (nonatomic) CGPoint bottomLeft;
+@end
+@protocol CIStraighten <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float angle;
+@end
+
+// CICategoryTransition
+@protocol CITransitionFilter <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *targetImage;
+  @property (nonatomic) float time;
+@end
+@protocol CIAccordionFoldTransition <CITransitionFilter>
+  @property (nonatomic) float bottomHeight;
+  @property (nonatomic) float numberOfFolds;
+  @property (nonatomic) float foldShadowAmount;
+@end
+@protocol CIBarsSwipeTransition <CITransitionFilter>
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+  @property (nonatomic) float barOffset;
+@end
+@protocol CICopyMachineTransition <CITransitionFilter>
+  @property (nonatomic) CGRect extent;
+  @property (nonatomic, retain) CIColor *color;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+  @property (nonatomic) float opacity;
+@end
+@protocol CIDisintegrateWithMaskTransition <CITransitionFilter>
+  @property (nonatomic, retain, nullable) CIImage *maskImage;
+  @property (nonatomic) float shadowRadius;
+  @property (nonatomic) float shadowDensity;
+  @property (nonatomic) CGPoint shadowOffset;
+@end
+@protocol CIDissolveTransition <CITransitionFilter>
+@end
+@protocol CIFlashTransition <CITransitionFilter>
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) CGRect extent;
+  @property (nonatomic, retain) CIColor *color;
+  @property (nonatomic) float maxStriationRadius;
+  @property (nonatomic) float striationStrength;
+  @property (nonatomic) float striationContrast;
+  @property (nonatomic) float fadeThreshold;
+@end
+@protocol CIModTransition <CITransitionFilter>
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float compression;
+@end
+@protocol CIPageCurlTransition <CITransitionFilter>
+  @property (nonatomic, retain, nullable) CIImage *backsideImage;
+  @property (nonatomic, retain, nullable) CIImage *shadingImage;
+  @property (nonatomic) CGRect extent;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float radius;
+@end
+@protocol CIPageCurlWithShadowTransition <CITransitionFilter>
+  @property (nonatomic, retain, nullable) CIImage *backsideImage;
+  @property (nonatomic) CGRect extent;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float shadowSize;
+  @property (nonatomic) float shadowAmount;
+  @property (nonatomic) CGRect shadowExtent;
+@end
+@protocol CIRippleTransition <CITransitionFilter>
+  @property (nonatomic, retain, nullable) CIImage *shadingImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) CGRect extent;
+  @property (nonatomic) float width;
+  @property (nonatomic) float scale;
+@end
+@protocol CISwipeTransition <CITransitionFilter>
+  @property (nonatomic) CGRect extent;
+  @property (nonatomic, retain) CIColor *color;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+  @property (nonatomic) float opacity;
+@end
+
+// CICategoryCompositeOperation
+@protocol CICompositeOperation <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *backgroundImage;
+@end
+
+// CICategoryColorAdjustment
+@protocol CIColorClamp <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIVector *minComponents;
+  @property (nonatomic, retain) CIVector *maxComponents;
+@end
+@protocol CIColorControls <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float saturation;
+  @property (nonatomic) float brightness;
+  @property (nonatomic) float contrast;
+@end
+@protocol CIColorMatrix <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIVector *RVector;
+  @property (nonatomic, retain) CIVector *GVector;
+  @property (nonatomic, retain) CIVector *BVector;
+  @property (nonatomic, retain) CIVector *AVector;
+  @property (nonatomic, retain) CIVector *biasVector;
+@end
+@protocol CIColorPolynomial <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIVector *redCoefficients;
+  @property (nonatomic, retain) CIVector *greenCoefficients;
+  @property (nonatomic, retain) CIVector *blueCoefficients;
+  @property (nonatomic, retain) CIVector *alphaCoefficients;
+@end
+@protocol CIDepthToDisparity <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIDisparityToDepth <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIExposureAdjust <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float EV;
+@end
+@protocol CIGammaAdjust <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float power;
+@end
+@protocol CIHueAdjust <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float angle;
+@end
+@protocol CILinearToSRGBToneCurve <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CISRGBToneCurveToLinear <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CITemperatureAndTint <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint neutral;
+  @property (nonatomic) CGPoint targetNeutral;
+@end
+@protocol CIToneCurve <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint point0;
+  @property (nonatomic) CGPoint point1;
+  @property (nonatomic) CGPoint point2;
+  @property (nonatomic) CGPoint point3;
+  @property (nonatomic) CGPoint point4;
+@end
+@protocol CIVibrance <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float amount;
+@end
+@protocol CIWhitePointAdjust <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIColor *color;
+@end
+
+// CICategoryColorEffect
+@protocol CIColorCrossPolynomial <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIVector *redCoefficients;
+  @property (nonatomic, retain) CIVector *greenCoefficients;
+  @property (nonatomic, retain) CIVector *blueCoefficients;
+@end
+@protocol CIColorCube <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float cubeDimension;
+  @property (nonatomic, retain) NSData *cubeData;
+@end
+@protocol CIColorCubesMixedWithMask <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *maskImage;
+  @property (nonatomic) float cubeDimension;
+  @property (nonatomic, retain) NSData *cube0Data;
+  @property (nonatomic, retain) NSData *cube1Data;
+  @property (nonatomic, nullable) CGColorSpaceRef colorSpace;
+@end
+@protocol CIColorCubeWithColorSpace <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float cubeDimension;
+  @property (nonatomic, retain) NSData *cubeData;
+  @property (nonatomic, nullable) CGColorSpaceRef colorSpace;
+@end
+@protocol CIColorCurves <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) NSData *curvesData;
+  @property (nonatomic, retain) CIVector *curvesDomain;
+  @property (nonatomic, nullable) CGColorSpaceRef colorSpace;
+@end
+@protocol CIColorInvert <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIColorMap <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *gradientImage;
+@end
+@protocol CIColorMonochrome <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIColor *color;
+  @property (nonatomic) float intensity;
+@end
+@protocol CIColorPosterize <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float levels;
+@end
+@protocol CIDither <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float intensity;
+@end
+@protocol CIDocumentEnhancer <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float amount;
+@end
+@protocol CIFalseColor <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIColor *color0;
+  @property (nonatomic, retain) CIColor *color1;
+@end
+@protocol CILabDeltaE <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *image2;
+@end
+@protocol CIMaskToAlpha <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIMaximumComponent <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIMinimumComponent <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIPaletteCentroid <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *paletteImage;
+  @property (nonatomic) bool perceptual;
+@end
+@protocol CIPalettize <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *paletteImage;
+  @property (nonatomic) bool perceptual;
+@end
+@protocol CIPhotoEffect <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CISepiaTone <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float intensity;
+@end
+@protocol CIThermal <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIVignette <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float intensity;
+  @property (nonatomic) float radius;
+@end
+@protocol CIVignetteEffect <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float intensity;
+  @property (nonatomic) float falloff;
+@end
+@protocol CIXRay <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+
+// CICategoryTileEffect
+@protocol CIAffineClamp <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGAffineTransform transform;
+@end
+@protocol CIAffineTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGAffineTransform transform;
+@end
+@protocol CIEightfoldReflectedTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+@end
+@protocol CIFourfoldReflectedTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+  @property (nonatomic) float acuteAngle;
+@end
+@protocol CIFourfoldRotatedTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+@end
+@protocol CIFourfoldTranslatedTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+  @property (nonatomic) float acuteAngle;
+@end
+@protocol CIGlideReflectedTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+@end
+@protocol CIKaleidoscope <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) NSInteger count;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+@end
+@protocol CIOpTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float scale;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+@end
+@protocol CIParallelogramTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float acuteAngle;
+  @property (nonatomic) float width;
+@end
+@protocol CIPerspectiveTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint topLeft;
+  @property (nonatomic) CGPoint topRight;
+  @property (nonatomic) CGPoint bottomRight;
+  @property (nonatomic) CGPoint bottomLeft;
+@end
+@protocol CISixfoldReflectedTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+@end
+@protocol CISixfoldRotatedTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+@end
+@protocol CITriangleKaleidoscope <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint point;
+  @property (nonatomic) float size;
+  @property (nonatomic) float rotation;
+  @property (nonatomic) float decay;
+@end
+@protocol CITriangleTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+@end
+@protocol CITwelvefoldReflectedTile <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float width;
+@end
+
+// CICategoryGenerator
+@protocol CIAttributedTextImageGenerator <CIFilter>
+  @property (nonatomic, retain) NSAttributedString *text;
+  @property (nonatomic) float scaleFactor;
+@end
+@protocol CIAztecCodeGenerator <CIFilter>
+  @property (nonatomic, retain) NSData *message;
+  @property (nonatomic) float correctionLevel;
+  @property (nonatomic) float layers;
+  @property (nonatomic) float compactStyle;
+@end
+@protocol CIBarcodeGenerator <CIFilter>
+  @property (nonatomic, retain) CIBarcodeDescriptor *barcodeDescriptor;
+@end
+@protocol CICheckerboardGenerator <CIFilter>
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic, retain) CIColor *color0;
+  @property (nonatomic, retain) CIColor *color1;
+  @property (nonatomic) float width;
+  @property (nonatomic) float sharpness;
+@end
+@protocol CICode128BarcodeGenerator <CIFilter>
+  @property (nonatomic, retain) NSData *message;
+  @property (nonatomic) float quietSpace;
+  @property (nonatomic) float barcodeHeight;
+@end
+@protocol CILenticularHaloGenerator <CIFilter>
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic, retain) CIColor *color;
+  @property (nonatomic) float haloRadius;
+  @property (nonatomic) float haloWidth;
+  @property (nonatomic) float haloOverlap;
+  @property (nonatomic) float striationStrength;
+  @property (nonatomic) float striationContrast;
+  @property (nonatomic) float time;
+@end
+@protocol CIMeshGenerator <CIFilter>
+  @property (nonatomic) float width;
+  @property (nonatomic, retain) CIColor *color;
+  @property (nonatomic, retain) NSArray *mesh;
+@end
+@protocol CIPDF417BarcodeGenerator <CIFilter>
+  @property (nonatomic, retain) NSData *message;
+  @property (nonatomic) float minWidth;
+  @property (nonatomic) float maxWidth;
+  @property (nonatomic) float minHeight;
+  @property (nonatomic) float maxHeight;
+  @property (nonatomic) float dataColumns;
+  @property (nonatomic) float rows;
+  @property (nonatomic) float preferredAspectRatio;
+  @property (nonatomic) float compactionMode;
+  @property (nonatomic) float compactStyle;
+  @property (nonatomic) float correctionLevel;
+  @property (nonatomic) float alwaysSpecifyCompaction;
+@end
+@protocol CIQRCodeGenerator <CIFilter>
+  @property (nonatomic, retain) NSData *message;
+  @property (nonatomic, retain) NSString *correctionLevel;
+@end
+@protocol CIRandomGenerator <CIFilter>
+@end
+@protocol CIStarShineGenerator <CIFilter>
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic, retain) CIColor *color;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float crossScale;
+  @property (nonatomic) float crossAngle;
+  @property (nonatomic) float crossOpacity;
+  @property (nonatomic) float crossWidth;
+  @property (nonatomic) float epsilon;
+@end
+@protocol CIStripesGenerator <CIFilter>
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic, retain) CIColor *color0;
+  @property (nonatomic, retain) CIColor *color1;
+  @property (nonatomic) float width;
+  @property (nonatomic) float sharpness;
+@end
+@protocol CISunbeamsGenerator <CIFilter>
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic, retain) CIColor *color;
+  @property (nonatomic) float sunRadius;
+  @property (nonatomic) float maxStriationRadius;
+  @property (nonatomic) float striationStrength;
+  @property (nonatomic) float striationContrast;
+  @property (nonatomic) float time;
+@end
+@protocol CITextImageGenerator <CIFilter>
+  @property (nonatomic, retain) NSString *text;
+  @property (nonatomic, retain) NSString *fontName;
+  @property (nonatomic) float fontSize;
+  @property (nonatomic) float scaleFactor;
+@end
+
+// CICategoryStylize
+@protocol CIBlendWithMask <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *backgroundImage;
+  @property (nonatomic, retain, nullable) CIImage *maskImage;
+@end
+@protocol CIBloom <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float intensity;
+@end
+@protocol CIComicEffect <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIConvolution <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIVector *weights;
+  @property (nonatomic) float bias;
+@end
+@protocol CICoreMLModel <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) MLModel *model;
+  @property (nonatomic) float headIndex;
+  @property (nonatomic) bool softmaxNormalization;
+@end
+@protocol CICrystallize <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+  @property (nonatomic) CGPoint center;
+@end
+@protocol CIDepthOfField <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint point0;
+  @property (nonatomic) CGPoint point1;
+  @property (nonatomic) float saturation;
+  @property (nonatomic) float unsharpMaskRadius;
+  @property (nonatomic) float unsharpMaskIntensity;
+  @property (nonatomic) float radius;
+@end
+@protocol CIEdges <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float intensity;
+@end
+@protocol CIEdgeWork <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+@end
+@protocol CIGloom <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float intensity;
+@end
+@protocol CIHeightFieldFromMask <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+@end
+@protocol CIHexagonalPixellate <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float scale;
+@end
+@protocol CIHighlightShadowAdjust <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float shadowAmount;
+  @property (nonatomic) float highlightAmount;
+@end
+@protocol CILineOverlay <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float NRNoiseLevel;
+  @property (nonatomic) float NRSharpness;
+  @property (nonatomic) float edgeIntensity;
+  @property (nonatomic) float threshold;
+  @property (nonatomic) float contrast;
+@end
+@protocol CIMix <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *backgroundImage;
+  @property (nonatomic) float amount;
+@end
+@protocol CIPixellate <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float scale;
+@end
+@protocol CIPointillize <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+  @property (nonatomic) CGPoint center;
+@end
+@protocol CISaliencyMap <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIShadedMaterial <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *shadingImage;
+  @property (nonatomic) float scale;
+@end
+@protocol CISpotColor <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIColor *centerColor1;
+  @property (nonatomic, retain) CIColor *replacementColor1;
+  @property (nonatomic) float closeness1;
+  @property (nonatomic) float contrast1;
+  @property (nonatomic, retain) CIColor *centerColor2;
+  @property (nonatomic, retain) CIColor *replacementColor2;
+  @property (nonatomic) float closeness2;
+  @property (nonatomic) float contrast2;
+  @property (nonatomic, retain) CIColor *centerColor3;
+  @property (nonatomic, retain) CIColor *replacementColor3;
+  @property (nonatomic) float closeness3;
+  @property (nonatomic) float contrast3;
+@end
+@protocol CISpotLight <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain) CIVector *lightPosition;
+  @property (nonatomic, retain) CIVector *lightPointsAt;
+  @property (nonatomic) float brightness;
+  @property (nonatomic) float concentration;
+  @property (nonatomic, retain) CIColor *color;
+@end
+
+// CICategoryBlur
+@protocol CIBokehBlur <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float ringAmount;
+  @property (nonatomic) float ringSize;
+  @property (nonatomic) float softness;
+@end
+@protocol CIBoxBlur <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+@end
+@protocol CIDiscBlur <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+@end
+@protocol CIGaussianBlur <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+@end
+@protocol CIMaskedVariableBlur <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *mask;
+  @property (nonatomic) float radius;
+@end
+@protocol CIMedian <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
+@protocol CIMorphologyGradient <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+@end
+@protocol CIMorphologyMaximum <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+@end
+@protocol CIMorphologyMinimum <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+@end
+@protocol CIMorphologyRectangleMaximum <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float width;
+  @property (nonatomic) float height;
+@end
+@protocol CIMorphologyRectangleMinimum <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float width;
+  @property (nonatomic) float height;
+@end
+@protocol CIMotionBlur <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float angle;
+@end
+@protocol CINoiseReduction <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float noiseLevel;
+  @property (nonatomic) float sharpness;
+@end
+@protocol CIZoomBlur <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float amount;
+@end
+
+
+NS_CLASS_AVAILABLE(10_15, 13_0)
+@interface CIFilter (Builtins)
+
+// CICategoryGradient
++ (CIFilter<CIGaussianGradient>*) gaussianGradientFilter;
++ (CIFilter<CIHueSaturationValueGradient>*) hueSaturationValueGradientFilter;
++ (CIFilter<CILinearGradient>*) linearGradientFilter;
++ (CIFilter<CIRadialGradient>*) radialGradientFilter;
++ (CIFilter<CISmoothLinearGradient>*) smoothLinearGradientFilter;
+
+// CICategorySharpen
++ (CIFilter<CISharpenLuminance>*) sharpenLuminanceFilter;
++ (CIFilter<CIUnsharpMask>*) unsharpMaskFilter;
+
+// CICategoryHalftoneEffect
++ (CIFilter<CICircularScreen>*) circularScreenFilter;
++ (CIFilter<CICMYKHalftone>*) CMYKHalftone;
++ (CIFilter<CIDotScreen>*) dotScreenFilter;
++ (CIFilter<CIHatchedScreen>*) hatchedScreenFilter;
++ (CIFilter<CILineScreen>*) lineScreenFilter;
+
+// CICategoryGeometryAdjustment
++ (CIFilter<CIBicubicScaleTransform>*) bicubicScaleTransformFilter;
++ (CIFilter<CIEdgePreserveUpsample>*) edgePreserveUpsampleFilter;
++ (CIFilter<CILanczosScaleTransform>*) lanczosScaleTransformFilter;
++ (CIFilter<CIPerspectiveCorrection>*) perspectiveCorrectionFilter;
++ (CIFilter<CIPerspectiveTransform>*) perspectiveTransformFilter;
++ (CIFilter<CIPerspectiveTransformWithExtent>*) perspectiveTransformWithExtentFilter;
++ (CIFilter<CIStraighten>*) straightenFilter;
+
+// CICategoryTransition
++ (CIFilter<CIAccordionFoldTransition>*) accordionFoldTransitionFilter;
++ (CIFilter<CIBarsSwipeTransition>*) barsSwipeTransitionFilter;
++ (CIFilter<CICopyMachineTransition>*) copyMachineTransitionFilter NS_RETURNS_NOT_RETAINED;
++ (CIFilter<CIDisintegrateWithMaskTransition>*) disintegrateWithMaskTransitionFilter;
++ (CIFilter<CIDissolveTransition>*) dissolveTransitionFilter;
++ (CIFilter<CIFlashTransition>*) flashTransitionFilter;
++ (CIFilter<CIModTransition>*) modTransitionFilter;
++ (CIFilter<CIPageCurlTransition>*) pageCurlTransitionFilter;
++ (CIFilter<CIPageCurlWithShadowTransition>*) pageCurlWithShadowTransitionFilter;
++ (CIFilter<CIRippleTransition>*) rippleTransitionFilter;
++ (CIFilter<CISwipeTransition>*) swipeTransitionFilter;
+
+// CICategoryCompositeOperation
++ (CIFilter<CICompositeOperation>*) additionCompositingFilter;
++ (CIFilter<CICompositeOperation>*) colorBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) colorBurnBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) colorDodgeBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) darkenBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) differenceBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) divideBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) exclusionBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) hardLightBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) hueBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) lightenBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) linearBurnBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) linearDodgeBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) luminosityBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) maximumCompositingFilter;
++ (CIFilter<CICompositeOperation>*) minimumCompositingFilter;
++ (CIFilter<CICompositeOperation>*) multiplyBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) multiplyCompositingFilter;
++ (CIFilter<CICompositeOperation>*) overlayBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) pinLightBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) saturationBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) screenBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) softLightBlendModeFilter;
++ (CIFilter<CICompositeOperation>*) sourceAtopCompositingFilter;
++ (CIFilter<CICompositeOperation>*) sourceInCompositingFilter;
++ (CIFilter<CICompositeOperation>*) sourceOutCompositingFilter;
++ (CIFilter<CICompositeOperation>*) sourceOverCompositingFilter;
++ (CIFilter<CICompositeOperation>*) subtractBlendModeFilter;
+
+// CICategoryColorAdjustment
++ (CIFilter<CIColorClamp>*) colorClampFilter;
++ (CIFilter<CIColorControls>*) colorControlsFilter;
++ (CIFilter<CIColorMatrix>*) colorMatrixFilter;
++ (CIFilter<CIColorPolynomial>*) colorPolynomialFilter;
++ (CIFilter<CIDepthToDisparity>*) depthToDisparityFilter;
++ (CIFilter<CIDisparityToDepth>*) disparityToDepthFilter;
++ (CIFilter<CIExposureAdjust>*) exposureAdjustFilter;
++ (CIFilter<CIGammaAdjust>*) gammaAdjustFilter;
++ (CIFilter<CIHueAdjust>*) hueAdjustFilter;
++ (CIFilter<CILinearToSRGBToneCurve>*) linearToSRGBToneCurveFilter;
++ (CIFilter<CISRGBToneCurveToLinear>*) sRGBToneCurveToLinearFilter;
++ (CIFilter<CITemperatureAndTint>*) temperatureAndTintFilter;
++ (CIFilter<CIToneCurve>*) toneCurveFilter;
++ (CIFilter<CIVibrance>*) vibranceFilter;
++ (CIFilter<CIWhitePointAdjust>*) whitePointAdjustFilter;
+
+// CICategoryColorEffect
++ (CIFilter<CIColorCrossPolynomial>*) colorCrossPolynomialFilter;
++ (CIFilter<CIColorCube>*) colorCubeFilter;
++ (CIFilter<CIColorCubesMixedWithMask>*) colorCubesMixedWithMaskFilter;
++ (CIFilter<CIColorCubeWithColorSpace>*) colorCubeWithColorSpaceFilter;
++ (CIFilter<CIColorCurves>*) colorCurvesFilter;
++ (CIFilter<CIColorInvert>*) colorInvertFilter;
++ (CIFilter<CIColorMap>*) colorMapFilter;
++ (CIFilter<CIColorMonochrome>*) colorMonochromeFilter;
++ (CIFilter<CIColorPosterize>*) colorPosterizeFilter;
++ (CIFilter<CIDither>*) ditherFilter;
++ (CIFilter<CIDocumentEnhancer>*) documentEnhancerFilter;
++ (CIFilter<CIFalseColor>*) falseColorFilter;
++ (CIFilter<CILabDeltaE>*) LabDeltaE;
++ (CIFilter<CIMaskToAlpha>*) maskToAlphaFilter;
++ (CIFilter<CIMaximumComponent>*) maximumComponentFilter;
++ (CIFilter<CIMinimumComponent>*) minimumComponentFilter;
++ (CIFilter<CIPaletteCentroid>*) paletteCentroidFilter;
++ (CIFilter<CIPalettize>*) palettizeFilter;
++ (CIFilter<CIPhotoEffect>*) photoEffectChromeFilter;
++ (CIFilter<CIPhotoEffect>*) photoEffectFadeFilter;
++ (CIFilter<CIPhotoEffect>*) photoEffectInstantFilter;
++ (CIFilter<CIPhotoEffect>*) photoEffectMonoFilter;
++ (CIFilter<CIPhotoEffect>*) photoEffectNoirFilter;
++ (CIFilter<CIPhotoEffect>*) photoEffectProcessFilter;
++ (CIFilter<CIPhotoEffect>*) photoEffectTonalFilter;
++ (CIFilter<CIPhotoEffect>*) photoEffectTransferFilter;
++ (CIFilter<CISepiaTone>*) sepiaToneFilter;
++ (CIFilter<CIThermal>*) thermalFilter;
++ (CIFilter<CIVignette>*) vignetteFilter;
++ (CIFilter<CIVignetteEffect>*) vignetteEffectFilter;
++ (CIFilter<CIXRay>*) xRayFilter;
+
+// CICategoryTileEffect
++ (CIFilter<CIAffineClamp>*) affineClampFilter;
++ (CIFilter<CIAffineTile>*) affineTileFilter;
++ (CIFilter<CIEightfoldReflectedTile>*) eightfoldReflectedTileFilter;
++ (CIFilter<CIFourfoldReflectedTile>*) fourfoldReflectedTileFilter;
++ (CIFilter<CIFourfoldRotatedTile>*) fourfoldRotatedTileFilter;
++ (CIFilter<CIFourfoldTranslatedTile>*) fourfoldTranslatedTileFilter;
++ (CIFilter<CIGlideReflectedTile>*) glideReflectedTileFilter;
++ (CIFilter<CIKaleidoscope>*) kaleidoscopeFilter;
++ (CIFilter<CIOpTile>*) opTileFilter;
++ (CIFilter<CIParallelogramTile>*) parallelogramTileFilter;
++ (CIFilter<CIPerspectiveTile>*) perspectiveTileFilter;
++ (CIFilter<CISixfoldReflectedTile>*) sixfoldReflectedTileFilter;
++ (CIFilter<CISixfoldRotatedTile>*) sixfoldRotatedTileFilter;
++ (CIFilter<CITriangleKaleidoscope>*) triangleKaleidoscopeFilter;
++ (CIFilter<CITriangleTile>*) triangleTileFilter;
++ (CIFilter<CITwelvefoldReflectedTile>*) twelvefoldReflectedTileFilter;
+
+// CICategoryGenerator
++ (CIFilter<CIAttributedTextImageGenerator>*) attributedTextImageGeneratorFilter;
++ (CIFilter<CIAztecCodeGenerator>*) aztecCodeGeneratorFilter;
++ (CIFilter<CIBarcodeGenerator>*) barcodeGeneratorFilter;
++ (CIFilter<CICheckerboardGenerator>*) checkerboardGeneratorFilter;
++ (CIFilter<CICode128BarcodeGenerator>*) code128BarcodeGeneratorFilter;
++ (CIFilter<CILenticularHaloGenerator>*) lenticularHaloGeneratorFilter;
++ (CIFilter<CIMeshGenerator>*) meshGeneratorFilter;
++ (CIFilter<CIPDF417BarcodeGenerator>*) PDF417BarcodeGenerator;
++ (CIFilter<CIQRCodeGenerator>*) QRCodeGenerator;
++ (CIFilter<CIRandomGenerator>*) randomGeneratorFilter;
++ (CIFilter<CIStarShineGenerator>*) starShineGeneratorFilter;
++ (CIFilter<CIStripesGenerator>*) stripesGeneratorFilter;
++ (CIFilter<CISunbeamsGenerator>*) sunbeamsGeneratorFilter;
++ (CIFilter<CITextImageGenerator>*) textImageGeneratorFilter;
+
+// CICategoryStylize
++ (CIFilter<CIBlendWithMask>*) blendWithAlphaMaskFilter;
++ (CIFilter<CIBlendWithMask>*) blendWithBlueMaskFilter;
++ (CIFilter<CIBlendWithMask>*) blendWithMaskFilter;
++ (CIFilter<CIBlendWithMask>*) blendWithRedMaskFilter;
++ (CIFilter<CIBloom>*) bloomFilter;
++ (CIFilter<CIComicEffect>*) comicEffectFilter;
++ (CIFilter<CIConvolution>*) convolution3X3Filter;
++ (CIFilter<CIConvolution>*) convolution5X5Filter;
++ (CIFilter<CIConvolution>*) convolution7X7Filter;
++ (CIFilter<CIConvolution>*) convolution9HorizontalFilter;
++ (CIFilter<CIConvolution>*) convolution9VerticalFilter;
++ (CIFilter<CICoreMLModel>*) coreMLModelFilter;
++ (CIFilter<CICrystallize>*) crystallizeFilter;
++ (CIFilter<CIDepthOfField>*) depthOfFieldFilter;
++ (CIFilter<CIEdges>*) edgesFilter;
++ (CIFilter<CIEdgeWork>*) edgeWorkFilter;
++ (CIFilter<CIGloom>*) gloomFilter;
++ (CIFilter<CIHeightFieldFromMask>*) heightFieldFromMaskFilter;
++ (CIFilter<CIHexagonalPixellate>*) hexagonalPixellateFilter;
++ (CIFilter<CIHighlightShadowAdjust>*) highlightShadowAdjustFilter;
++ (CIFilter<CILineOverlay>*) lineOverlayFilter;
++ (CIFilter<CIMix>*) mixFilter;
++ (CIFilter<CIPixellate>*) pixellateFilter;
++ (CIFilter<CIPointillize>*) pointillizeFilter;
++ (CIFilter<CISaliencyMap>*) saliencyMapFilter;
++ (CIFilter<CIShadedMaterial>*) shadedMaterialFilter;
++ (CIFilter<CISpotColor>*) spotColorFilter;
++ (CIFilter<CISpotLight>*) spotLightFilter;
+
+// CICategoryBlur
++ (CIFilter<CIBokehBlur>*) bokehBlurFilter;
++ (CIFilter<CIBoxBlur>*) boxBlurFilter;
++ (CIFilter<CIDiscBlur>*) discBlurFilter;
++ (CIFilter<CIGaussianBlur>*) gaussianBlurFilter;
++ (CIFilter<CIMaskedVariableBlur>*) maskedVariableBlurFilter;
++ (CIFilter<CIMedian>*) medianFilter;
++ (CIFilter<CIMorphologyGradient>*) morphologyGradientFilter;
++ (CIFilter<CIMorphologyMaximum>*) morphologyMaximumFilter;
++ (CIFilter<CIMorphologyMinimum>*) morphologyMinimumFilter;
++ (CIFilter<CIMorphologyRectangleMaximum>*) morphologyRectangleMaximumFilter;
++ (CIFilter<CIMorphologyRectangleMinimum>*) morphologyRectangleMinimumFilter;
++ (CIFilter<CIMotionBlur>*) motionBlurFilter;
++ (CIFilter<CINoiseReduction>*) noiseReductionFilter;
++ (CIFilter<CIZoomBlur>*) zoomBlurFilter;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // TARGET_OS_OSX || TARGET_OS_IOS || TARGET_OS_TV
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIImage.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIImage.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2019-06-01 22:41:26.000000000 -0700
@@ -12,7 +12,7 @@
 
 #if TARGET_OS_OSX
 #import <IOSurface/IOSurface.h>
-#elif !TARGET_OS_SIMULATOR
+#elif COREIMAGE_SUPPORTS_IOSURFACE
 #import <IOSurface/IOSurfaceRef.h>
 #endif
 
@@ -21,13 +21,14 @@
 @class CIContext, CIFilterShape, CIColor, CIFilter;
 @class AVDepthData;
 @class AVPortraitEffectsMatte;
+@class AVSemanticSegmentationMatte;
 
 @protocol MTLTexture;
 
 NS_CLASS_AVAILABLE(10_4, 5_0)
 @interface CIImage : NSObject <NSSecureCoding, NSCopying>
 {
-#if TARGET_OS_OSX || 0
+#if TARGET_OS_OSX || TARGET_OS_UIKITFORMAC
     void *_state;
 #endif
 	void *_priv;
@@ -37,39 +38,39 @@
 
 typedef int CIFormat NS_TYPED_ENUM;
 
-CORE_IMAGE_EXPORT CIFormat kCIFormatARGB8 API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+CORE_IMAGE_EXPORT CIFormat kCIFormatARGB8 NS_AVAILABLE(10_4, 6_0);
 CORE_IMAGE_EXPORT CIFormat kCIFormatBGRA8;
 CORE_IMAGE_EXPORT CIFormat kCIFormatRGBA8;
-CORE_IMAGE_EXPORT CIFormat kCIFormatABGR8 API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORE_IMAGE_EXPORT CIFormat kCIFormatABGR8 NS_AVAILABLE(10_11, 9_0);
 
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGBAh API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGBA16 API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGBAf API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatA8 API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatA16 API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatAh API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatAf API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatR8 API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatR16 API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRh API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRf API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatRG8 API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRG16 API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGh API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGf API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatL8 API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatL16 API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLh API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLf API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatLA8 API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLA16 API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLAh API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLAf API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+CORE_IMAGE_EXPORT CIFormat kCIFormatRGBAh NS_AVAILABLE(10_4, 6_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatRGBA16 NS_AVAILABLE(10_4, 10_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatRGBAf NS_AVAILABLE(10_4, 7_0);
+
+CORE_IMAGE_EXPORT CIFormat kCIFormatA8 NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatA16 NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatAh NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatAf NS_AVAILABLE(10_11, 9_0);
+
+CORE_IMAGE_EXPORT CIFormat kCIFormatR8 NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatR16 NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatRh NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatRf NS_AVAILABLE(10_11, 9_0);
+
+CORE_IMAGE_EXPORT CIFormat kCIFormatRG8 NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatRG16 NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatRGh NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatRGf NS_AVAILABLE(10_11, 9_0);
+
+CORE_IMAGE_EXPORT CIFormat kCIFormatL8 NS_AVAILABLE(10_12, 10_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatL16 NS_AVAILABLE(10_12, 10_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatLh NS_AVAILABLE(10_12, 10_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatLf NS_AVAILABLE(10_12, 10_0);
+
+CORE_IMAGE_EXPORT CIFormat kCIFormatLA8 NS_AVAILABLE(10_12, 10_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatLA16 NS_AVAILABLE(10_12, 10_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatLAh NS_AVAILABLE(10_12, 10_0);
+CORE_IMAGE_EXPORT CIFormat kCIFormatLAf NS_AVAILABLE(10_12, 10_0);
 
 
 /* Image options dictionary keys.
@@ -88,7 +89,7 @@
 
 /* A boolean value specifying whether the image should sampled using "nearest neighbor" 
  * behavior.  If not specified, the image will be sampled using "linear sampling" */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageNearestSampling API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageNearestSampling NS_AVAILABLE(10_13, 11_0);
 
 
 /* A NSDictionary of metadata properties to pass to CIImage initialization methods.
@@ -96,7 +97,7 @@
  *   If this option is not specified, the properties will be set to CGImageSourceCopyPropertiesAtIndex.
  *   If this option is [NSNull null], the properties will be set to nil.
  */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageProperties API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageProperties NS_AVAILABLE(10_8, 5_0);
 
 
 /* A boolean value specifying whether the image should transformed according to orientation metadata properties.
@@ -107,7 +108,7 @@
  *   If this option not present or the value is @NO, then the image will not be transformed
  *   and the orientation metadata will left unaltered.
  */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageApplyOrientationProperty API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageApplyOrientationProperty NS_AVAILABLE(10_13, 11_0);
 
 
 CORE_IMAGE_EXPORT CIImageOption const kCIImageTextureTarget CI_GL_DEPRECATED_MAC(10_9,10_14);
@@ -121,9 +122,12 @@
  If an auxiliary image is not present, then nil will be returned.
  The returned image will be a half float monochrome image.
  */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDepth API_AVAILABLE(mac(10.13), ios(mac(10.13)));
-CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDisparity API_AVAILABLE(mac(10.13), ios(mac(10.13)));
-CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryPortraitEffectsMatte API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDepth NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDisparity NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryPortraitEffectsMatte NS_AVAILABLE(10_14, 12_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationSkinMatte NS_AVAILABLE(10_15, 13_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationHairMatte NS_AVAILABLE(10_15, 13_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationTeethMatte NS_AVAILABLE(10_15, 13_0);
 
 
 /* Creates a new image from the contents of 'image'. */
@@ -131,6 +135,11 @@
 + (CIImage *)imageWithCGImage:(CGImageRef)image
                       options:(nullable NSDictionary<CIImageOption, id> *)options;
 
+/* Creates a new image from the contents of 'source'. */
++ (CIImage *)imageWithCGImageSource:(CGImageSourceRef)source
+                              index:(size_t)index
+                            options:(nullable NSDictionary<CIImageOption, id> *)dict NS_AVAILABLE(10_15, 13_0);
+
 /* Creates a new image from the contents of 'layer'. */
 + (CIImage *)imageWithCGLayer:(CGLayerRef)layer NS_DEPRECATED_MAC(10_4,10_11);
 + (CIImage *)imageWithCGLayer:(CGLayerRef)layer
@@ -170,7 +179,7 @@
  * The texture type must be MTLTextureType2D and the texture format must be unsigned normalized or floating-point.
  * When rendering a CIImage referencing this Metal texture, there should not be any uncommitted Metal comand buffers writing to the texture. */
 + (nullable CIImage *)imageWithMTLTexture:(id<MTLTexture>)texture
-                                  options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+                                  options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 9_0);
 
 + (nullable CIImage *)imageWithContentsOfURL:(NSURL *)url;
 + (nullable CIImage *)imageWithContentsOfURL:(NSURL *)url
@@ -181,20 +190,20 @@
                             options:(nullable NSDictionary<CIImageOption, id> *)options;
 
 /* Creates a new image whose data is from the contents of a CVImageBuffer. */
-+ (CIImage *)imageWithCVImageBuffer:(CVImageBufferRef)imageBuffer API_AVAILABLE(mac(10.4), ios(mac(10.4)));
++ (CIImage *)imageWithCVImageBuffer:(CVImageBufferRef)imageBuffer NS_AVAILABLE(10_4, 9_0);
 + (CIImage *)imageWithCVImageBuffer:(CVImageBufferRef)imageBuffer
-                            options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+                            options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_4, 9_0);
 
 /* Creates a new image whose data is from the contents of a CVPixelBufferRef. */
-+ (CIImage *)imageWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer API_AVAILABLE(mac(10.11), ios(mac(10.11)));
++ (CIImage *)imageWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer NS_AVAILABLE(10_11, 5_0);
 + (CIImage *)imageWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer
-                            options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+                            options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 5_0);
 
-#if !TARGET_OS_SIMULATOR
+#if COREIMAGE_SUPPORTS_IOSURFACE
 /* Creates a new image from the contents of an IOSurface. */
-+ (CIImage *)imageWithIOSurface:(IOSurfaceRef)surface API_AVAILABLE(mac(10.6), ios(mac(10.6)));
++ (CIImage *)imageWithIOSurface:(IOSurfaceRef)surface NS_AVAILABLE(10_6, 5_0);
 + (CIImage *)imageWithIOSurface:(IOSurfaceRef)surface
-                        options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(mac(10.6), ios(mac(10.6)));
+                        options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_6, 5_0);
 #endif
 
 /* Return or initialize a new image with an infinite amount of the color
@@ -204,12 +213,28 @@
 /* Create an empty Image. */
 + (CIImage *)emptyImage;
 
+/* Convenience constant color CIImages in the sRGB colorspace. */
+@property (class, strong, readonly) CIImage *blackImage   NS_AVAILABLE(10_15, 13_0);
+@property (class, strong, readonly) CIImage *whiteImage   NS_AVAILABLE(10_15, 13_0);
+@property (class, strong, readonly) CIImage *grayImage    NS_AVAILABLE(10_15, 13_0);
+@property (class, strong, readonly) CIImage *redImage     NS_AVAILABLE(10_15, 13_0);
+@property (class, strong, readonly) CIImage *greenImage   NS_AVAILABLE(10_15, 13_0);
+@property (class, strong, readonly) CIImage *blueImage    NS_AVAILABLE(10_15, 13_0);
+@property (class, strong, readonly) CIImage *cyanImage    NS_AVAILABLE(10_15, 13_0);
+@property (class, strong, readonly) CIImage *magentaImage NS_AVAILABLE(10_15, 13_0);
+@property (class, strong, readonly) CIImage *yellowImage  NS_AVAILABLE(10_15, 13_0);
+@property (class, strong, readonly) CIImage *clearImage   NS_AVAILABLE(10_15, 13_0);
+
 /* Initializers. */
 
 - (instancetype)initWithCGImage:(CGImageRef)image;
 - (instancetype)initWithCGImage:(CGImageRef)image
                         options:(nullable NSDictionary<CIImageOption, id> *)options;
 
+- (instancetype) initWithCGImageSource:(CGImageSourceRef)source
+                                 index:(size_t)index
+                               options:(nullable NSDictionary<CIImageOption, id> *)dict NS_AVAILABLE(10_15, 13_0);
+
 - (instancetype)initWithCGLayer:(CGLayerRef)layer
     NS_DEPRECATED_MAC(10_4,10_11,"Use initWithCGImage: instead.");
 - (instancetype)initWithCGLayer:(CGLayerRef)layer
@@ -238,17 +263,17 @@
 
 // initWithMTLTexture will return nil if textureType is not MTLTextureType2D.
 - (nullable instancetype)initWithMTLTexture:(id<MTLTexture>)texture
-                                    options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+                                    options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 9_0);
 
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)url;
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)url
                                        options:(nullable NSDictionary<CIImageOption, id> *)options;
 
-#if !TARGET_OS_SIMULATOR
-- (instancetype)initWithIOSurface:(IOSurfaceRef)surface API_AVAILABLE(mac(10.6), ios(mac(10.6)));
+#if COREIMAGE_SUPPORTS_IOSURFACE
+- (instancetype)initWithIOSurface:(IOSurfaceRef)surface NS_AVAILABLE(10_6, 5_0);
 
 - (instancetype)initWithIOSurface:(IOSurfaceRef)surface
-                          options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(mac(10.6), ios(mac(10.6)));
+                          options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_6, 5_0);
 #endif
 
 #if TARGET_OS_OSX
@@ -258,13 +283,13 @@
                           options:(nullable NSDictionary<CIImageOption, id> *)options NS_DEPRECATED_MAC(10_9,10_11);
 #endif
 
-- (instancetype)initWithCVImageBuffer:(CVImageBufferRef)imageBuffer API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+- (instancetype)initWithCVImageBuffer:(CVImageBufferRef)imageBuffer NS_AVAILABLE(10_4, 9_0);
 - (instancetype)initWithCVImageBuffer:(CVImageBufferRef)imageBuffer
-                              options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+                              options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_4, 9_0);
 
-- (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+- (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer NS_AVAILABLE(10_11, 5_0);
 - (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer
-                              options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+                              options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 5_0);
 
 - (instancetype)initWithColor:(CIColor *)color;
 
@@ -275,83 +300,83 @@
 /* Returns a new image representing the original image with a transform applied to it based on an orientation value.
  * CGImagePropertyOrientation enum values from 1 to 8 as defined in the TIFF spec are supported.
  * Returns original image if the image is of infinite extent. */
-- (CIImage *)imageByApplyingOrientation:(int)orientation API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (CIImage *)imageByApplyingOrientation:(int)orientation NS_AVAILABLE(10_10, 8_0);
 
 /* Returns a CGAffineTransform for an orientation value that can be applied to an image.
  * CGImagePropertyOrientation enum values from 1 to 8 as defined in the TIFF spec are supported.
  * Returns CGAffineTransformIdentity if the image is of infinite extent.*/
-- (CGAffineTransform)imageTransformForOrientation:(int)orientation API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (CGAffineTransform)imageTransformForOrientation:(int)orientation NS_AVAILABLE(10_10, 8_0);
 
 /* Returns a new image representing the original image transformeded for the given CGImagePropertyOrientation */
-- (CIImage *)imageByApplyingCGOrientation:(CGImagePropertyOrientation)orientation API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+- (CIImage *)imageByApplyingCGOrientation:(CGImagePropertyOrientation)orientation NS_AVAILABLE(10_13, 11_0);
 
 /* Returns a CGAffineTransform for the CGImagePropertyOrientation value that can be applied to an image.*/
-- (CGAffineTransform)imageTransformForCGOrientation:(CGImagePropertyOrientation)orientation API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+- (CGAffineTransform)imageTransformForCGOrientation:(CGImagePropertyOrientation)orientation NS_AVAILABLE(10_13, 11_0);
 
 /* Return a new image formed by compositing the receiver image over 'dest'.
  * This is equivalent to the CISourceOverCompositing filter. */
-- (CIImage *)imageByCompositingOverImage:(CIImage *)dest API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+- (CIImage *)imageByCompositingOverImage:(CIImage *)dest NS_AVAILABLE(10_4, 8_0);
 
 /* Return a new image cropped to a rectangle. */
 - (CIImage *)imageByCroppingToRect:(CGRect)rect;
 
 /* Return a new infinite image by replicating the edge pixels of the receiver image. */
-- (CIImage *)imageByClampingToExtent API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+- (CIImage *)imageByClampingToExtent NS_AVAILABLE(10_10, 8_0);
 
 /* Return a new infinite image by replicating the edge pixels of a rectangle.
  * This is equivalent to the CICrop filter. */
-- (CIImage *)imageByClampingToRect:(CGRect)rect API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (CIImage *)imageByClampingToRect:(CGRect)rect NS_AVAILABLE(10_12, 10_0);
 
 /* A convenience method for applying a filter to an image.
  * The method returns outputImage of the filter after setting the
  * filter's inputImage to the method receiver and other parameters
  * from the key/value pairs of 'params'. */
 - (CIImage *)imageByApplyingFilter:(NSString *)filterName
-               withInputParameters:(nullable NSDictionary<NSString *,id> *)params API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+               withInputParameters:(nullable NSDictionary<NSString *,id> *)params NS_AVAILABLE(10_10, 8_0);
 
 /* A convenience method for applying a filter to an image.
  * The method returns outputImage of the filter after setting the
  * filter's inputImage to the method receiver and any other parameters
  * from the filter's defaults. */
-- (CIImage *)imageByApplyingFilter:(NSString *)filterName API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+- (CIImage *)imageByApplyingFilter:(NSString *)filterName NS_AVAILABLE(10_13, 11_0);
 
 
 /* Return a new image by color matching from the colorSpace to the context's working space.
  * This method will return nil if the CGColorSpace is not kCGColorSpaceModelRGB. */
-- (nullable CIImage *)imageByColorMatchingColorSpaceToWorkingSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (nullable CIImage *)imageByColorMatchingColorSpaceToWorkingSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by color matching from the context's working space to the colorSpace.
  * This method will return nil if the CGColorSpace is not kCGColorSpaceModelRGB. */
-- (nullable CIImage *)imageByColorMatchingWorkingSpaceToColorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (nullable CIImage *)imageByColorMatchingWorkingSpaceToColorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by multiplying the receiver's RGB values by its alpha. */
-- (CIImage *)imageByPremultiplyingAlpha API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (CIImage *)imageByPremultiplyingAlpha NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by dividing the receiver's RGB values by its alpha. */
-- (CIImage *)imageByUnpremultiplyingAlpha API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (CIImage *)imageByUnpremultiplyingAlpha NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image with alpha set to 1 within the rectangle and 0 outside. */
-- (CIImage *)imageBySettingAlphaOneInExtent:(CGRect)extent API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (CIImage *)imageBySettingAlphaOneInExtent:(CGRect)extent NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by applying a gaussian blur to the receiver. */
-- (CIImage *)imageByApplyingGaussianBlurWithSigma:(double)sigma API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (CIImage *)imageByApplyingGaussianBlurWithSigma:(double)sigma NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by changing the recevier's properties. */
-- (CIImage *)imageBySettingProperties:(NSDictionary*)properties API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (CIImage *)imageBySettingProperties:(NSDictionary*)properties NS_AVAILABLE(10_12, 10_0);
 
 /* Returns a new image by changing the receiver's sample mode to bilinear interpolation. */
-- (CIImage *)imageBySamplingLinear API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+- (CIImage *)imageBySamplingLinear NS_AVAILABLE(10_13, 11_0);
 
 /* Returns a new image by changing the receiver's sample mode to nearest neighbor. */
-- (CIImage *)imageBySamplingNearest API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+- (CIImage *)imageBySamplingNearest NS_AVAILABLE(10_13, 11_0);
 
 /* Returns a new image that inserts a intermediate that is cacheable
  * according to the CIContext's kCIContextCacheIntermediates option.  */
-- (CIImage *)imageByInsertingIntermediate API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+- (CIImage *)imageByInsertingIntermediate NS_AVAILABLE(10_14, 12_0);
 
 /* Returns a new image that inserts a intermediate that is cacheable
  * independent of the CIContext's kCIContextCacheIntermediates option.  */
-- (CIImage *)imageByInsertingIntermediate:(BOOL)cache API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+- (CIImage *)imageByInsertingIntermediate:(BOOL)cache NS_AVAILABLE(10_14, 12_0);
 
 /* Return a rect the defines the bounds of non-(0,0,0,0) pixels */
 @property (NS_NONATOMIC_IOSONLY, readonly) CGRect extent;
@@ -359,32 +384,32 @@
 /* Returns the metadata properties of an image. If the image is the
  * output of one or more CIFilters, then the metadata of the root inputImage
  * will be returned. See also kCIImageProperties. */
-@property (atomic, readonly) NSDictionary<NSString *,id> *properties API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property (atomic, readonly) NSDictionary<NSString *,id> *properties NS_AVAILABLE(10_8, 5_0);
 
 /* Return the Domain of Definition of the image. */
 @property (atomic, readonly) CIFilterShape *definition NS_AVAILABLE_MAC(10_4);
 
 /* Returns the URL of the image when the image was created using the imageWithContentsOfURL APIs.
  * This method will return nil, if the URL cannot be determined. */
-@property (atomic, readonly, nullable) NSURL *url API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+@property (atomic, readonly, nullable) NSURL *url NS_AVAILABLE(10_4, 9_0);
 
 /* Returns if possible the color space of the image it was defined in.
  * This method will return nil, if the color space cannot be determined. */
-@property (atomic, readonly, nullable) CGColorSpaceRef colorSpace API_AVAILABLE(mac(10.4), ios(mac(10.4))) CF_RETURNS_NOT_RETAINED;
+@property (atomic, readonly, nullable) CGColorSpaceRef colorSpace NS_AVAILABLE(10_4, 9_0) CF_RETURNS_NOT_RETAINED;
 
 /* Returns a CVPixelBufferRef if the CIImage was created with [CIImage imageWithCVPixelBuffer] and no options.
  * Otherwise this property will be nil and calling [CIContext render:toCVPixelBuffer:] is recommended.
  * Modifying the contents of this pixelBuffer will cause the CIImage to render with undefined results. */
-@property (nonatomic, readonly, nullable) CVPixelBufferRef pixelBuffer API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+@property (nonatomic, readonly, nullable) CVPixelBufferRef pixelBuffer NS_AVAILABLE(10_12, 10_0);
 
 /* Returns a CGImageRef if the CIImage was created with [CIImage imageWithCGImage] or [CIImage imageWithContentsOfURL] and no options.
  * Otherwise this property will be nil and calling [CIContext createCGImage:fromRect:] is recommended. */
-@property (nonatomic, readonly, nullable) CGImageRef CGImage API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+@property (nonatomic, readonly, nullable) CGImageRef CGImage NS_AVAILABLE(10_12,10_0);
 
 /* Returns the rectangle of 'image' that is required to render the
  * rectangle 'rect' of the receiver.  This may return a null rect. */
 - (CGRect)regionOfInterestForImage:(CIImage *)image
-                            inRect:(CGRect)rect API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+                            inRect:(CGRect)rect NS_AVAILABLE(10_11, 6_0);
 
 @end
 
@@ -402,28 +427,28 @@
 /* If CFBoolean value is false then dont attempt to apply enhancement filters.
  * If not specified, the option is assumed to be present and true.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustEnhance API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustEnhance NS_AVAILABLE(10_8, 5_0);
 
 /* If CFBoolean value is false then dont attempt to apply red eye filter.
  * If not specified, the option is assumed to be present and true.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustRedEye API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustRedEye NS_AVAILABLE(10_8, 5_0);
 
 /* If value is an array of detected CIFeatures, then use these features
  * to determine the AutoAdjustEnhance and or AutoAdjustRedEye filters.
  * If not specified, receiver will call CIDetector.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustFeatures API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustFeatures NS_AVAILABLE(10_8, 5_0);
 
 /* If CFBoolean value is false then don't attempt to apply crop filter.
  * If not specified, the option is assumed to be present and false.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustCrop API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustCrop NS_AVAILABLE(10_10, 8_0);
 
 /* If CFBoolean value is false then don't attempt to apply auto-level.
  * If not specified, the option is assumed to be present and false.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustLevel API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustLevel NS_AVAILABLE(10_10, 8_0);
 
 
 /* Return an array of filters to apply to an image to improve its
@@ -435,9 +460,9 @@
  * based on that orientation but any coordinates in the returned filters will
  * still be based on those of the sender image.
  */
-- (NSArray<CIFilter *> *)autoAdjustmentFilters API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (NSArray<CIFilter *> *)autoAdjustmentFilters NS_AVAILABLE(10_8, 5_0);
 - (NSArray<CIFilter *> *)autoAdjustmentFiltersWithOptions:(nullable NSDictionary<CIImageAutoAdjustmentOption, id> *)options
-    API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+    NS_AVAILABLE(10_8, 5_0);
 
 @end
 
@@ -445,17 +470,17 @@
 
 /* Returns a AVDepthData if the CIImage was created with [CIImage imageWithData] or [CIImage imageWithContentsOfURL] and.
  * one the options kCIImageAuxiliaryDepth or kCIImageAuxiliaryDisparity. */
-@property (nonatomic, readonly, nullable) AVDepthData *depthData API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+@property (nonatomic, readonly, nullable) AVDepthData *depthData NS_AVAILABLE(10_13,11_0);
 
 -(nullable instancetype) initWithDepthData:(AVDepthData *)data
-                                   options:(nullable NSDictionary<NSString *,id> *)options API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                                   options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_13, 11_0);
 
--(nullable instancetype)initWithDepthData:(AVDepthData *)data API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+-(nullable instancetype)initWithDepthData:(AVDepthData *)data NS_AVAILABLE(10_13, 11_0);
 
 +(nullable instancetype)imageWithDepthData:(AVDepthData *)data
-                                   options:(nullable NSDictionary<NSString *,id> *)options API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                                   options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_13, 11_0);
 
-+(nullable instancetype)imageWithDepthData:(AVDepthData *)data API_AVAILABLE(mac(10.13), ios(mac(10.13)));
++(nullable instancetype)imageWithDepthData:(AVDepthData *)data NS_AVAILABLE(10_13, 11_0);
 
 @end
 
@@ -464,18 +489,38 @@
 
 /* Returns a AVPortraitEffectsMatte if the CIImage was created with [CIImage imageWithData] or [CIImage imageWithContentsOfURL] and.
  * one the options kCIImageAuxiliaryPortraitEffectsMatte. */
-@property (nonatomic, readonly, nullable) AVPortraitEffectsMatte *portraitEffectsMatte API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+@property (nonatomic, readonly, nullable) AVPortraitEffectsMatte *portraitEffectsMatte NS_AVAILABLE(10_14,12_0);
 
 -(nullable instancetype) initWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte
-                                             options:(nullable NSDictionary<CIImageOption,id> *)options API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+                                             options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_14, 12_0);
 
--(nullable instancetype)initWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+-(nullable instancetype)initWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte NS_AVAILABLE(10_13, 11_0);
 
 +(nullable instancetype)imageWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte
-                                            options:(nullable NSDictionary<CIImageOption,id> *)options API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+                                            options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_14, 12_0);
 
-+(nullable instancetype)imageWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte API_AVAILABLE(mac(10.14), ios(mac(10.14)));
++(nullable instancetype)imageWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte NS_AVAILABLE(10_14, 12_0);
 
 @end
 
+@interface CIImage (AVSemanticSegmentationMatte)
+
+/* Returns a AVSemanticSegmentationMatte if the CIImage was created with [CIImage imageWithData] or [CIImage imageWithContentsOfURL] and.
+ * one the options like kCIImageAuxiliarySemanticSegmentationSkinMatte. */
+@property (nonatomic, readonly, nullable) AVSemanticSegmentationMatte *semanticSegmentationMatte NS_AVAILABLE(10_15, 13_0);
+
+-(nullable instancetype)initWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte
+                                                  options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_15, 13_0);
+
+-(nullable instancetype)initWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte NS_AVAILABLE(10_15, 13_0);
+
++(nullable instancetype)imageWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte
+                                                   options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_15, 13_0);
+
++(nullable instancetype)imageWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte NS_AVAILABLE(10_15, 13_0);
+
+
+@end
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIImageAccumulator.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageAccumulator.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIImageAccumulator.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageAccumulator.h	2019-05-18 18:35:59.000000000 -0700
@@ -26,7 +26,7 @@
 + (nullable instancetype)imageAccumulatorWithExtent:(CGRect)extent
                                              format:(CIFormat)format
                                          colorSpace:(CGColorSpaceRef)colorSpace
-API_AVAILABLE(mac(10.7), ios(mac(10.7)));
+NS_AVAILABLE(10_7, 9_0);
 
 - (nullable instancetype)initWithExtent:(CGRect)extent
                                  format:(CIFormat)format;
@@ -34,7 +34,7 @@
 - (nullable instancetype)initWithExtent:(CGRect)extent
                                  format:(CIFormat)format
                              colorSpace:(CGColorSpaceRef)colorSpace
-API_AVAILABLE(mac(10.7), ios(mac(10.7)));
+NS_AVAILABLE(10_7, 9_0);
 
 /* Return the extent of the accumulator. */
 @property (readonly) CGRect extent;
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIImageProcessor.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIImageProcessor.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h	2019-06-01 13:42:45.000000000 -0700
@@ -95,9 +95,9 @@
 // If not overridden, false is returned.
 //
 #if __has_feature(objc_class_property)
-@property (class, readonly) bool outputIsOpaque API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+@property (class, readonly) bool outputIsOpaque NS_AVAILABLE(10_13, 11_0);
 #else
-+ (bool)outputIsOpaque API_AVAILABLE(mac(10.13), ios(mac(10.13)));
++ (bool)outputIsOpaque NS_AVAILABLE(10_13, 11_0);
 #endif
 
 // Override this class property to return false if you want your processor to be given
@@ -150,7 +150,7 @@
 // This memory must not be modified by the block.
 @property (readonly, nonatomic) const void *baseAddress NS_RETURNS_INNER_POINTER;
 
-#if !TARGET_OS_SIMULATOR
+#if COREIMAGE_SUPPORTS_IOSURFACE
 // An input IOSurface that the processor block can read from.
 // This surface must not be modified by the block.
 @property (nonatomic, readonly) IOSurfaceRef surface;
@@ -184,7 +184,7 @@
 // The base address of the output buffer that the processor block can write output pixels to.
 @property (readonly, nonatomic) void *baseAddress NS_RETURNS_INNER_POINTER;
 
-#if !TARGET_OS_SIMULATOR
+#if COREIMAGE_SUPPORTS_IOSURFACE
 // An output IOSurface that the processor block can write to.
 @property (nonatomic, readonly) IOSurfaceRef surface;
 #endif
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIImageProvider.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProvider.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIImageProvider.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProvider.h	2019-05-18 18:35:59.000000000 -0700
@@ -21,16 +21,16 @@
                                    :(size_t)height
 							 format:(CIFormat)f
 						 colorSpace:(nullable CGColorSpaceRef)cs
-                            options:(nullable NSDictionary<NSString *,id> *)options
-    API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+                            options:(nullable NSDictionary<CIImageOption,id> *)options
+    NS_AVAILABLE(10_4, 9_0);
 
 - (instancetype)initWithImageProvider:(id)p
                                  size:(size_t)width
                                      :(size_t)height
                                format:(CIFormat)f
                            colorSpace:(nullable CGColorSpaceRef)cs
-                              options:(nullable NSDictionary<NSString *,id> *)options
-    API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+                              options:(nullable NSDictionary<CIImageOption,id> *)options
+    NS_AVAILABLE(10_4, 9_0);
 
 @end
 
@@ -74,11 +74,11 @@
  *
  *   NSNull, then provideImageData: can be called for any possible origin and size.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageProviderTileSize API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageProviderTileSize NS_AVAILABLE(10_4, 9_0);
 
 /* The object passed when the provideImageData: method is called.
  * It is retained until the image is deallocated.
  */
-CORE_IMAGE_EXPORT NSString * const kCIImageProviderUserInfo API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageProviderUserInfo NS_AVAILABLE(10_4, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIKernel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIKernel.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2019-06-01 13:42:45.000000000 -0700
@@ -69,15 +69,15 @@
  */
 + (nullable instancetype)kernelWithFunctionName:(NSString *)name
                            fromMetalLibraryData:(NSData *)data
-                                          error:(NSError **)error API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                                          error:(NSError **)error NS_AVAILABLE(10_13, 11_0);
 
 + (nullable instancetype)kernelWithFunctionName:(NSString *)name
                            fromMetalLibraryData:(NSData *)data
                               outputPixelFormat:(CIFormat)format
-                                          error:(NSError **)error API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                                          error:(NSError **)error NS_AVAILABLE(10_13, 11_0);
 
 /* The name of the kernel. */
-@property (atomic, readonly) NSString *name  API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+@property (atomic, readonly) NSString *name  NS_AVAILABLE(10_4, 8_0);
 
 /* Sets the selector used by Core Image to ask what rectangles of a kernel's input images
  * are needed to produce a desired rectangle of the kernel's output image.
@@ -97,7 +97,7 @@
  * The method should return the rectangle of the index'th input image that is needed to produce destRect.
  * Returning CGRectNull indicates that the index'th input image is not needed to produce destRect.
  */
-- (void)setROISelector:(SEL)method  API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+- (void)setROISelector:(SEL)method  NS_AVAILABLE(10_4, 9_0);
 
 /* Apply the receiver CIKernel to produce a new CIImage object.
  *
@@ -114,7 +114,7 @@
  */
 - (nullable CIImage *)applyWithExtent:(CGRect)extent
                           roiCallback:(CIKernelROICallback)callback
-                            arguments:(nullable NSArray<id> *)args  API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+                            arguments:(nullable NSArray<id> *)args  NS_AVAILABLE(10_11, 8_0);
 @end
 
 
@@ -237,6 +237,19 @@
 - (nullable CIImage *)applyWithForeground:(CIImage*)foreground
                                background:(CIImage*)background;
 
+/* Apply the receiver CIBlendKernel to produce a new CIImage object
+ * by blending a foreground and background images in the specifid colorspace.
+ *
+ * The 'extent' of the result image will be determined by the reciver and
+ * the extent of the forground and background images.  For most of the
+ * builtin blend kernels (as well as custom blend kernels) the result image
+ * extent will be the union of the forground and background image
+ * extents.
+ */
+- (nullable CIImage *)applyWithForeground:(CIImage*)foreground
+                               background:(CIImage*)background
+                               colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_15, 13_0);
+
 @end
 
 @interface CIBlendKernel (BuiltIn)
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIPlugIn.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIPlugIn.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h	2019-05-18 18:35:59.000000000 -0700
@@ -18,7 +18,10 @@
  
  The implementation of the CIPlugIn objects is private.
  An application can, however, call the 2 public class method to load plug-ins.
+ 
+ Loading executable CIFilter plugins is deprecated starting in macOS 10.15.
  */
+
 NS_CLASS_AVAILABLE_MAC(10_4)
 @interface CIPlugIn : NSObject {
     void *_priv[8];
@@ -28,18 +31,20 @@
  		/Library/Graphics/Image Units
         ~Library/Graphics/Image Units
  If called more than once, newly added plug-ins will be loaded but you cannot remove a plug-in and its filters. */
-+ (void)loadAllPlugIns;
++ (void)loadAllPlugIns NS_DEPRECATED_MAC(10_4, 10_15);
 
 /** Same as loadAllPlugIns does not load filters that contain executable code. */
 + (void)loadNonExecutablePlugIns;
 
 /** Loads a plug-in specified by its URL. */
-+ (void)loadPlugIn:(NSURL *)url allowNonExecutable:(BOOL)allowNonExecutable
-AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7;
++ (void)loadPlugIn:(NSURL *)url allowNonExecutable:(BOOL)allowNonExecutable NS_DEPRECATED_MAC(10_4, 10_7);
 
 /** Loads a plug-in specified by its URL.
- 
  If allowExecutableCode is NO, filters containing executable code will not be loaded. If YES, any kind of filter will be loaded. */
-+ (void)loadPlugIn:(NSURL *)url allowExecutableCode:(BOOL)allowExecutableCode NS_AVAILABLE_MAC(10_7);
++ (void)loadPlugIn:(NSURL *)url allowExecutableCode:(BOOL)allowExecutableCode NS_DEPRECATED_MAC(10_7, 10_15);
+
+/** Loads a non-executable plug-in specified by its URL.
+ If the filters containing executable code, it will not be loaded. */
++ (void)loadNonExecutablePlugIn:(NSURL *)url NS_AVAILABLE_MAC(10_15);
 
 @end
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIRAWFilter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRAWFilter.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIRAWFilter.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRAWFilter.h	2019-06-01 13:40:15.000000000 -0700
@@ -20,29 +20,32 @@
 @interface CIFilter (CIRAWFilter)
 
 /** Returns a CIFilter that will in turn return a properly processed CIImage as "outputImage". */
-+ (CIFilter *)filterWithImageURL:(NSURL *)url options:(NSDictionary<CIRAWFilterOption, id> *)options API_AVAILABLE(mac(10.5), ios(mac(10.5)));
++ (CIFilter *)filterWithImageURL:(NSURL *)url options:(NSDictionary<CIRAWFilterOption, id> *)options NS_AVAILABLE(10_5, 10_0);
 
 /** Returns a CIFilter that will in turn return a properly processed CIImage as "outputImage".
 
  Note that when using this initializer, you should pass in a source type identifier hint (kCGImageSourceTypeIdentifierHint) key/value pair in order to help the decoder determine the file type, as otherwise confusion and incorrect results are possible. */
-+ (CIFilter *)filterWithImageData:(NSData *)data options:(NSDictionary<CIRAWFilterOption, id> *)options API_AVAILABLE(mac(10.5), ios(mac(10.5)));
++ (CIFilter *)filterWithImageData:(NSData *)data options:(NSDictionary<CIRAWFilterOption, id> *)options NS_AVAILABLE(10_5, 10_0);
 
 /** Returns a CIFilter that will in turn return a properly processed CIImage as "outputImage".
  
  Note that when using this initializer, you should pass in a CVPixelBufferRef with one of the following Raw pixel format types
     kCVPixelFormatType_14Bayer_GRBG, kCVPixelFormatType_14Bayer_RGGB, kCVPixelFormatType_14Bayer_BGGR, kCVPixelFormatType_14Bayer_GBRG
  as well as the root properties attachment from the CMSampleBufferRef. */
-+ (CIFilter *)filterWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer properties:(NSDictionary *)properties options:(NSDictionary<CIRAWFilterOption, id> *)options API_AVAILABLE(mac(10.12), ios(mac(10.12)));
++ (CIFilter *)filterWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer properties:(NSDictionary *)properties options:(NSDictionary<CIRAWFilterOption, id> *)options NS_AVAILABLE(10_12, 10_0);
+
+/** Returns a NSArray containing the names of all supported RAW cameras. */
++ (NSArray<NSString*> *) supportedRawCameraModels NS_AVAILABLE(10_15,13_0);
 
 /** NSNumber (BOOL) : Setting Draft Mode to YES can improve image decoding speed without minimal loss of quality.
     The default value is NO. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputAllowDraftModeKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputAllowDraftModeKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSString: Version string representing the decoder version to be used. A newly initialized object defaults to the newest available decoder version for the given image type. User can request an alternative, older version in order to maintain compatibility with older releases. Must be one of kCISupportedDecoderVersions (below), otherwise a nil output image will be generated. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDecoderVersionKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDecoderVersionKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSArray : Array of all supported decoder versions for the given image type, sorted in increasingly newer order. Each entry is a NSString. All entries would represent a valid version identifier to be passed in for kCIInputDecoderVersion. This value can be only read; setting this value will raise an exception.*/
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCISupportedDecoderVersionsKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCISupportedDecoderVersionsKey NS_AVAILABLE(10_5, 10_0);
 
 
 
@@ -51,95 +54,95 @@
 
 /** NSNumber (float) : A value controlling the amount of baseline exposure applied to the image.
  A value of 0 indicates no baseline exposure, i.e. linear response. Default varies from with camera settings. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBaselineExposureKey API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBaselineExposureKey NS_AVAILABLE(10_12, 10_0);
 
 /** NSNumber (float) : A value in the range of 0...1, controlling the amount of boost applied to the image.
     A value of 0 indicates no boost, i.e. linear response. Default is 1, full boost. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The amount to boost the shadow areas of the image. Can be used to lighten details in shadows. 
     Has no effect if the image used for initialization was not RAW. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostShadowAmountKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostShadowAmountKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (BOOL) : Setting DisableGamutMap to YES disables gamut mapping.
     The default value is NO. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDisableGamutMapKey API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDisableGamutMapKey NS_AVAILABLE(10_12, 10_0);
 
 /** NSNumber (float): The X value of the chromaticity. You can always query this value and you'll get the current X value for neutral X,Y. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityXKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityXKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float): The Y value of the chromaticity. You can always query this value and you'll get the current Y value for neutral X,Y. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityYKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityYKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The color temperature to be considered neutral. You can always query this value and you'll get the current value for temperature. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTemperatureKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTemperatureKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The tint to be considered neutral. You can always query this value and you'll get the current value for tint. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTintKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTintKey NS_AVAILABLE(10_5, 10_0);
 
 /** CIVector : (x, y) location in geometric coordinates of the unrotated output image that should be used as neutral. 
     You can't query this value - it's undefined for reading. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralLocationKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralLocationKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The desired scale factor at which the image will be eventually drawn. Setting this value can greatly improve the drawing performance. A value of 1 would mean identity, values smaller than 1 will result in a smaller output image. Changing the Scale Factor with enabled Draft Mode may also improve performance. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputScaleFactorKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputScaleFactorKey NS_AVAILABLE(10_5, 10_0);
 
 
 
 
 /** NSNumber (BOOL) : Normally, an image is loaded in its proper orientation, given the associated metadata gives an indication about the orientation. For special purposes it may be useful to load the image in its physical orientation. The exact meaning of this is dependent on the image in question. The default value is NO. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputIgnoreImageOrientationKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputIgnoreImageOrientationKey NS_AVAILABLE(10_5, 10_0);
 
 
 /** NSNumber (int) : Overriding this value allows the user to change the orientation of the image. The valid values are in range 1...8 and follow the EXIF specification. Changing this value makes for instance rotation in 90-degree increments easy. The value is disregarded when the kCIInputIgnoreImageOrientationKey flag is set.
  */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputImageOrientationKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputImageOrientationKey NS_AVAILABLE(10_5, 10_0);
 
 
 
 /** NSNumber (BOOL) : Determines if the default sharpening should be on. default = YES. Has no effect if the image used for initialization was not RAW. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableSharpeningKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableSharpeningKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (BOOL) : Determines if progressive chromatic noise tracking (based on ISO and exposure time) should be used. default = YES. Has no effect if the image used for initialization was not RAW. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableChromaticNoiseTrackingKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableChromaticNoiseTrackingKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionAmountKey API_AVAILABLE(mac(10.7), ios(mac(10.7)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionAmountKey NS_AVAILABLE(10_7, 10_0);
 
 /** NSNumber (double) : The amount of moire reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputMoireAmountKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputMoireAmountKey NS_AVAILABLE(10_13, 11_0);
 
 /** NSNumber (BOOL) : Determines if the default vendor lens correction be on. default = YES if raw image used for initialization contains lens distortion parameters. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableVendorLensCorrectionKey API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableVendorLensCorrectionKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of luminance noise reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLuminanceNoiseReductionAmountKey API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLuminanceNoiseReductionAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of color noise reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputColorNoiseReductionAmountKey API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputColorNoiseReductionAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction sharpness applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionSharpnessAmountKey API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionSharpnessAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction contrast applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionContrastAmountKey API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionContrastAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction detail applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionDetailAmountKey API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionDetailAmountKey NS_AVAILABLE(10_10, 10_0);
 
 
 
 
 /** CIFilter (id) : CIFilter to be applied to the RAW image while it is in linear space. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLinearSpaceFilter API_AVAILABLE(mac(10.7), ios(mac(10.7)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLinearSpaceFilter NS_AVAILABLE(10_7, 10_0);
 
 /** CIVector containing the full native size of the unscaled image. The vector's X value is the width, Y is the height. 
     This is not affected by changing either kCIInputIgnoreImageOrientationKey or kCIInputImageOrientationKey. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIOutputNativeSizeKey API_AVAILABLE(mac(10.5), ios(mac(10.5)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIOutputNativeSizeKey NS_AVAILABLE(10_5, 10_0);
 
 /** Read-only NSSet containing a list of keys that affect the output image. 
     Depending on the RAW decoder version (kCIInputDecoderVersionKey) and the input image type, 
     some input keys might have no effect. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIActiveKeys API_AVAILABLE(mac(10.7), ios(mac(10.7)));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIActiveKeys NS_AVAILABLE(10_7, 10_0);
 
 @end
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIRenderDestination.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIRenderDestination.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2019-06-01 22:38:18.000000000 -0700
@@ -12,7 +12,7 @@
 #import <CoreImage/CIContext.h>
 #import <CoreImage/CIKernel.h>
 #import <CoreVideo/CoreVideo.h>
-#if !TARGET_OS_SIMULATOR
+#if COREIMAGE_SUPPORTS_IOSURFACE
 #import <IOSurface/IOSurfaceObjC.h>
 #endif
 #import <Metal/MTLPixelFormat.h>
@@ -44,7 +44,7 @@
 
 // MARK: Surface destinations
 
-#if !TARGET_OS_SIMULATOR
+#if COREIMAGE_SUPPORTS_IOSURFACE
 // Create a CIRenderDestination based on an IOSurface object.
 //
 // The destination's 'colorspace' property will default a CGColorSpace created by,
@@ -145,7 +145,7 @@
 // pixel centered on the logical coordinate (0.5,0.5)
 //
 // If 'flipped' is true, then the base address of the backing stores the
-// pixel centered on the logical coordinate (pixelsWide-0.5,0.5)
+// pixel centered on the logical coordinate (0.5,height-0.5)
 //
 @property (getter=isFlipped) BOOL flipped;
 
@@ -244,14 +244,14 @@
                                     fromRect:(CGRect)fromRect
                                toDestination:(CIRenderDestination*)destination
                                      atPoint:(CGPoint)atPoint
-                                       error:(NSError**)error API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                                       error:(NSError**)error NS_AVAILABLE(10_13, 11_0);
 
 // Renders an image to a destination so that point (0,0) of image.
 // is placed at point (0,0) of the destination.
 //
 - (nullable CIRenderTask*) startTaskToRender:(CIImage*)image
                                toDestination:(CIRenderDestination*)destination
-                                       error:(NSError**)error API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                                       error:(NSError**)error NS_AVAILABLE(10_13, 11_0);
 
 
 // This is an optional call which can be used to "warm up" a CIContext so that
@@ -264,13 +264,13 @@
               fromRect:(CGRect)fromRect
          toDestination:(CIRenderDestination*)destination
                atPoint:(CGPoint)atPoint
-                 error:(NSError**)error API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                 error:(NSError**)error NS_AVAILABLE(10_13, 11_0);
 
 // Fill the entire destination with black (0,0,0,1) if its alphaMode is None
 // or clear (0,0,0,0) if its alphaMode is Premultiplied or Unpremultiplied.
 //
 - (nullable CIRenderTask*) startTaskToClear:(CIRenderDestination*)destination
-                                      error:(NSError**)error API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+                                      error:(NSError**)error NS_AVAILABLE(10_13, 11_0);
 
 @end
 
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CISampler.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CISampler.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CISampler.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CISampler.h	2019-05-18 18:35:59.000000000 -0700
@@ -62,18 +62,18 @@
 
 /* Sampler options. */
 
-CORE_IMAGE_EXPORT NSString *const kCISamplerAffineMatrix API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-CORE_IMAGE_EXPORT NSString *const kCISamplerWrapMode API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-CORE_IMAGE_EXPORT NSString *const kCISamplerFilterMode API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+CORE_IMAGE_EXPORT NSString *const kCISamplerAffineMatrix NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerWrapMode NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerFilterMode NS_AVAILABLE(10_4, 9_0);
 
-CORE_IMAGE_EXPORT NSString *const kCISamplerWrapBlack API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-CORE_IMAGE_EXPORT NSString *const kCISamplerWrapClamp API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-CORE_IMAGE_EXPORT NSString *const kCISamplerFilterNearest API_AVAILABLE(mac(10.4), ios(mac(10.4)));
-CORE_IMAGE_EXPORT NSString *const kCISamplerFilterLinear API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+CORE_IMAGE_EXPORT NSString *const kCISamplerWrapBlack NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerWrapClamp NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerFilterNearest NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerFilterLinear NS_AVAILABLE(10_4, 9_0);
 
 /* If used, the value of the kCISamplerColorSpace key be must be an RGB CGColorSpaceRef.
  * Using this option specifies that samples should be converted to this color space before being passed to a kernel. 
  * If not specified, samples will be passed to the kernel in the working color space of the rendering CIContext. */
-CORE_IMAGE_EXPORT NSString *const kCISamplerColorSpace API_AVAILABLE(mac(10.4), ios(mac(10.4)));
+CORE_IMAGE_EXPORT NSString *const kCISamplerColorSpace NS_AVAILABLE(10_4, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CIVector.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIVector.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CIVector.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIVector.h	2019-05-18 18:36:00.000000000 -0700
@@ -32,13 +32,13 @@
 + (instancetype)vectorWithX:(CGFloat)x Y:(CGFloat)y Z:(CGFloat)z W:(CGFloat)w;
 
 /* the CGPoint x and y values are stored in the first X and Y values of the CIVector. */
-+ (instancetype)vectorWithCGPoint:(CGPoint)p API_AVAILABLE(mac(10.9), ios(mac(10.9)));
++ (instancetype)vectorWithCGPoint:(CGPoint)p NS_AVAILABLE(10_9, 5_0);
 
 /* the CGRect x, y, width, height values are stored in the first X, Y, Z, W values of the CIVector. */
-+ (instancetype)vectorWithCGRect:(CGRect)r API_AVAILABLE(mac(10.9), ios(mac(10.9)));
++ (instancetype)vectorWithCGRect:(CGRect)r NS_AVAILABLE(10_9, 5_0);
 
 /* the CGAffineTransform's six values are stored in the first six values of the CIVector. */
-+ (instancetype)vectorWithCGAffineTransform:(CGAffineTransform)t API_AVAILABLE(mac(10.9), ios(mac(10.9)));
++ (instancetype)vectorWithCGAffineTransform:(CGAffineTransform)t NS_AVAILABLE(10_9, 5_0);
 
 + (instancetype)vectorWithString:(NSString *)representation;
 
@@ -50,9 +50,9 @@
 - (instancetype)initWithX:(CGFloat)x Y:(CGFloat)y;
 - (instancetype)initWithX:(CGFloat)x Y:(CGFloat)y Z:(CGFloat)z;
 - (instancetype)initWithX:(CGFloat)x Y:(CGFloat)y Z:(CGFloat)z W:(CGFloat)w;
-- (instancetype)initWithCGPoint:(CGPoint)p API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (instancetype)initWithCGRect:(CGRect)r API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (instancetype)initWithCGAffineTransform:(CGAffineTransform)r API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (instancetype)initWithCGPoint:(CGPoint)p NS_AVAILABLE(10_9, 5_0);
+- (instancetype)initWithCGRect:(CGRect)r NS_AVAILABLE(10_9, 5_0);
+- (instancetype)initWithCGAffineTransform:(CGAffineTransform)r NS_AVAILABLE(10_9, 5_0);
 
 - (instancetype)initWithString:(NSString *)representation;
 
@@ -70,9 +70,9 @@
 @property (readonly) CGFloat Y;
 @property (readonly) CGFloat Z;
 @property (readonly) CGFloat W;
-@property (readonly) CGPoint CGPointValue API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-@property (readonly) CGRect CGRectValue API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-@property (readonly) CGAffineTransform CGAffineTransformValue API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+@property (readonly) CGPoint CGPointValue NS_AVAILABLE(10_9, 5_0);
+@property (readonly) CGRect CGRectValue NS_AVAILABLE(10_9, 5_0);
+@property (readonly) CGAffineTransform CGAffineTransformValue NS_AVAILABLE(10_9, 5_0);
 
 /* Returns a formatted string with the components of the vector.
  * The string is suitable for passing to [CIVector vectorWithString:].
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CoreImage.apinotes /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes
--- /tmp/59329-18111/CoreImage.framework/Headers/CoreImage.apinotes	2019-03-13 17:27:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2019-05-19 21:15:00.000000000 -0700
@@ -103,22 +103,6 @@
   SwiftName: YCbYCr8f
 - Name: kCIFormatCbYCrY8f
   SwiftName: CbYCrY8f
-- Name: kCIFormat444f601
-  SwiftName: 444f601
-- Name: kCIFormat444f709
-  SwiftName: 444f709
-- Name: kCIFormat444v601
-  SwiftName: 444v601
-- Name: kCIFormat444v709
-  SwiftName: 444v709
-- Name: kCIFormat420f601
-  SwiftName: 420f601
-- Name: kCIFormat420f709
-  SwiftName: 420f709
-- Name: kCIFormat420v601
-  SwiftName: 420v601
-- Name: kCIFormat420v709
-  SwiftName: 420v709
 - Name: kCIFormatRGBA14
   SwiftName: RGBA14
 - Name: kCIFormatRGB10WideGamut
@@ -147,6 +131,12 @@
   SwiftName: auxiliaryDisparity
 - Name: kCIImageAuxiliaryPortraitEffectsMatte
   SwiftName: auxiliaryPortraitEffectsMatte
+- Name: kCIImageAuxiliarySemanticSegmentationSkinMatte
+  SwiftName: auxiliarySemanticSegmentationSkinMatte
+- Name: kCIImageAuxiliarySemanticSegmentationHairMatte
+  SwiftName: auxiliarySemanticSegmentationHairMatte
+- Name: kCIImageAuxiliarySemanticSegmentationTeethMatte
+  SwiftName: auxiliarySemanticSegmentationTeethMatte
 
 # CIImageOptions - Private
 - Name: kCIImageFlipped
@@ -205,6 +195,8 @@
   SwiftName: useSoftwareRenderer
 - Name: kCIContextPriorityRequestLow
   SwiftName: priorityRequestLow
+- Name: kCIContextAllowLowPower
+  SwiftName: allowLowPower
 
 # CIContextOption - Private
 - Name: kCIContextDisableSoftwareFallback
@@ -225,8 +217,6 @@
   SwiftName: enableBlending
 - Name: kCIContextUseMetalRenderer
   SwiftName: useMetalRenderer
-- Name: kCIContextAllowLowPower
-  SwiftName: allowLowPower
 - Name: kCIContextAllowClampToAlpha
   SwiftName: allowClampToAlpha
 - Name: kCIContextIntermediateMemoryTarget
@@ -343,6 +333,37 @@
     PropertyKind: Class
     SwiftName: clear
 - Name: CIImage
+  Properties:
+  - Name: blackImage
+    PropertyKind: Class
+    SwiftName: black
+  - Name: whiteImage
+    PropertyKind: Class
+    SwiftName: white
+  - Name: grayImage
+    PropertyKind: Class
+    SwiftName: gray
+  - Name: redImage
+    PropertyKind: Class
+    SwiftName: red
+  - Name: greenImage
+    PropertyKind: Class
+    SwiftName: green
+  - Name: blueImage
+    PropertyKind: Class
+    SwiftName: blue
+  - Name: cyanImage
+    PropertyKind: Class
+    SwiftName: cyan
+  - Name: magentaImage
+    PropertyKind: Class
+    SwiftName: magenta
+  - Name: yellowImage
+    PropertyKind: Class
+    SwiftName: yellow
+  - Name: clearImage
+    PropertyKind: Class
+    SwiftName: clear
   Methods:
   - Selector: "imageByApplyingTransform:"
     MethodKind: Instance
@@ -442,6 +463,9 @@
   - Selector: "applyWithForeground:background:"
     MethodKind: Instance
     SwiftName: "apply(foreground:background:)"
+  - Selector: "applyWithForeground:background:colorSpace:"
+    MethodKind: Instance
+    SwiftName: "apply(foreground:background:colorSpace:)"
 - Name: CIFilter
   Methods:
   - Selector: "filterWithName:withInputParameters:" 
@@ -560,6 +584,9 @@
     - Selector: "applyWithForeground:background:"
       MethodKind: Instance
       SwiftName: "apply(withForeground:background:)"
+    - Selector: "applyWithForeground:background:colorSpace:"
+      MethodKind: Instance
+      SwiftName: "apply(foreground:background:colorSpace:)"
 
 #---------------------------------- Swift 4 -----------------------------------#
 
@@ -681,22 +708,6 @@
     SwiftName: kCIFormatYCbYCr8f
   - Name: kCIFormatCbYCrY8f
     SwiftName: kCIFormatCbYCrY8f
-  - Name: kCIFormat444f601
-    SwiftName: kCIFormat444f601
-  - Name: kCIFormat444f709
-    SwiftName: kCIFormat444f709
-  - Name: kCIFormat444v601
-    SwiftName: kCIFormat444v601
-  - Name: kCIFormat444v709
-    SwiftName: kCIFormat444v709
-  - Name: kCIFormat420f601
-    SwiftName: kCIFormat420f601
-  - Name: kCIFormat420f709
-    SwiftName: kCIFormat420f709
-  - Name: kCIFormat420v601
-    SwiftName: kCIFormat420v601
-  - Name: kCIFormat420v709
-    SwiftName: kCIFormat420v709
   - Name: kCIFormatRGBA14
     SwiftName: kCIFormatRGBA14
   - Name: kCIFormatRGB10WideGamut
diff -ruN /tmp/59329-18111/CoreImage.framework/Headers/CoreImageDefines.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h
--- /tmp/59329-18111/CoreImage.framework/Headers/CoreImageDefines.h	2019-06-05 16:02:26.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h	2019-05-18 18:35:59.000000000 -0700
@@ -48,5 +48,10 @@
   #define CIKL_DEPRECATED(fromM,toM, fromI,toI)  NS_DEPRECATED(fromM,toM, fromI,toI, "Core Image Kernel Language API deprecated. (Define CI_SILENCE_GL_DEPRECATION to silence these warnings)")
 #endif
 
+#if TARGET_OS_MAC || !TARGET_OS_SIMULATOR || defined(__IPHONE_13_0)
+  #define COREIMAGE_SUPPORTS_IOSURFACE 1
+#else
+  #define COREIMAGE_SUPPORTS_IOSURFACE 0
+#endif
 
 #endif /* COREIMAGEDEFINES_H */

```