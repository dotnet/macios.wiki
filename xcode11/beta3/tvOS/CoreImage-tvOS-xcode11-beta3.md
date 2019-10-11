# CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/7216

``` diff
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIColor.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIColor.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIColor.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIColor.h	2019-06-28 06:33:52.000000000 -0400
@@ -29,8 +29,8 @@
 
 /* Create a new color object in a given colorspace. 
  * Will return null if the colorspace is not kCGColorSpaceModelRGB. */
-+ (nullable instancetype)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.12), ios(10.0));
-+ (nullable instancetype)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.12), ios(10.0));
++ (nullable instancetype)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
++ (nullable instancetype)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Create a new color object, 'representation' should be a string in one of
  * the formats returned by the stringRepresentation method. */
@@ -44,12 +44,12 @@
    which is kCGColorSpaceSRGB or, if running on OSX before 10.10,
    kCGColorSpaceGenericRGB. */
 - (instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a;
-- (instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b API_AVAILABLE(macos(10.11), ios(9.0));
+- (instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b NS_AVAILABLE(10_11, 9_0);
 
 /* Initialize a new color object in a given colorspace.
  * Will return null if the colorspace is not kCGColorSpaceModelRGB. */
-- (nullable instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.12), ios(10.0));
-- (nullable instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.12), ios(10.0));
+- (nullable instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
+- (nullable instancetype)initWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Return the number of color components (including alpha). */
 @property (readonly) size_t numberOfComponents;
@@ -75,16 +75,16 @@
 @property (readonly) NSString *stringRepresentation;
 
 /* Convenience constant CIColors in the sRGB colorspace. */
-@property (class, strong, readonly) CIColor *blackColor   API_AVAILABLE(macos(10.12), ios(10.0));
-@property (class, strong, readonly) CIColor *whiteColor   API_AVAILABLE(macos(10.12), ios(10.0));
-@property (class, strong, readonly) CIColor *grayColor    API_AVAILABLE(macos(10.12), ios(10.0));
-@property (class, strong, readonly) CIColor *redColor     API_AVAILABLE(macos(10.12), ios(10.0));
-@property (class, strong, readonly) CIColor *greenColor   API_AVAILABLE(macos(10.12), ios(10.0));
-@property (class, strong, readonly) CIColor *blueColor    API_AVAILABLE(macos(10.12), ios(10.0));
-@property (class, strong, readonly) CIColor *cyanColor    API_AVAILABLE(macos(10.12), ios(10.0));
-@property (class, strong, readonly) CIColor *magentaColor API_AVAILABLE(macos(10.12), ios(10.0));
-@property (class, strong, readonly) CIColor *yellowColor  API_AVAILABLE(macos(10.12), ios(10.0));
-@property (class, strong, readonly) CIColor *clearColor   API_AVAILABLE(macos(10.12), ios(10.0));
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
 
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIContext.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIContext.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2019-06-28 06:35:20.000000000 -0400
@@ -43,22 +43,22 @@
  *   RGBA8 is used if app is linked against OSX 10.12 SDK or earlier.
  *   RGBAh is used if app is linked against OSX 10.13 SDK or later.
  * On OSX the supported values for this key are RGBA8, RGBAh and RGBAf. If not specified, RGBAh is used. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextWorkingFormat API_AVAILABLE(macos(10.4), ios(8.0));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextWorkingFormat NS_AVAILABLE(10_4,8_0);
 
 /* A boolean NSNumber controlling the quality of affine downsample operations.
  * @YES implies that more quality is desired.
  * On iOS the default value is @NO.
  * On OSX the default value is @YES. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextHighQualityDownsample API_AVAILABLE(macos(10.11), ios(9.0));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextHighQualityDownsample NS_AVAILABLE(10_11,9_0);
 
 /* A boolean NSNumber controlling whether output renders produce alpha-premultiplied pixels.
  * The default value is @YES. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextOutputPremultiplied API_AVAILABLE(macos(10.4), ios(7.0));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextOutputPremultiplied NS_AVAILABLE(10_4,7_0);
 
 /* A boolean NSNumber controlling how intermediate buffers are cached.
  * If @NO, the context will empty intermediates during and after renders.
  * The default value is @YES. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextCacheIntermediates API_AVAILABLE(macos(10.12), ios(10.0));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextCacheIntermediates NS_AVAILABLE(10_12,10_0);
 
 /* An NSNumber with a boolean value. When @YES the context will use
  * software rendering on macOS. */
@@ -66,12 +66,12 @@
 
 /* An NSNumber with a boolean value. When @YES the context will use 
  * low priority rendering on the GPU. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextPriorityRequestLow API_AVAILABLE(macos(10.12), ios(8.0));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextPriorityRequestLow NS_AVAILABLE(10_12, 8_0);
 
 /* A boolean value specifying whether or not to allow use of low-power devices for GPU rendering.
  * If @YES, the context will use a low power GPU if available and the high power device is not already in use.
  * The default value is @NO which instructs the context to use the highest power/performance device. */
-CORE_IMAGE_EXPORT CIContextOption const kCIContextAllowLowPower API_AVAILABLE(macos(10.12), ios(13.0));
+CORE_IMAGE_EXPORT CIContextOption const kCIContextAllowLowPower NS_AVAILABLE(10_12, 13_0);
 
 
 #pragma mark - contextWithCGLContext
@@ -112,7 +112,7 @@
  */
 + (CIContext *)contextWithCGContext:(CGContextRef)cgctx
                             options:(nullable NSDictionary<CIContextOption, id> *)options
-    API_AVAILABLE(macos(10.4), ios(9.0));
+    NS_AVAILABLE(10_4,9_0);
 
 
 #pragma mark - context without specifying a destination
@@ -127,14 +127,14 @@
  */
 
 + (CIContext *)contextWithOptions:(nullable NSDictionary<CIContextOption, id> *)options
-    API_AVAILABLE(macos(10.4), ios(5.0));
+    NS_AVAILABLE(10_4,5_0);
 
-+ (CIContext *)context API_AVAILABLE(macos(10.4), ios(5.0));
++ (CIContext *)context NS_AVAILABLE(10_4,5_0);
 
 - (instancetype)initWithOptions:(nullable NSDictionary<CIContextOption, id> *)options
-API_AVAILABLE(macos(10.4), ios(5.0));
+NS_AVAILABLE(10_4,5_0);
 
-- (instancetype)init API_AVAILABLE(macos(10.4), ios(5.0));
+- (instancetype)init NS_AVAILABLE(10_4,5_0);
 
 
 #pragma mark - contextWithEAGLContext
@@ -161,21 +161,21 @@
 /* If a system has more than one MTLDevice, then you can create a CIContext
  * that uses a specific device. If a client wishes to use the default MTLDevice
  * then call [CIContext contextWithOptions:] instead. */
-+ (CIContext *)contextWithMTLDevice:(id<MTLDevice>)device API_AVAILABLE(macos(10.11), ios(9.0));
++ (CIContext *)contextWithMTLDevice:(id<MTLDevice>)device NS_AVAILABLE(10_11,9_0);
 
 + (CIContext *)contextWithMTLDevice:(id<MTLDevice>)device
                             options:(nullable NSDictionary<CIContextOption, id> *)options
-    API_AVAILABLE(macos(10.11), ios(9.0));
+    NS_AVAILABLE(10_11,9_0);
 
 
 #pragma mark - properties
 
 // The working color space of the CIContext
 // The property will be null if the context was created with color management disabled.
-@property (nullable, nonatomic, readonly) CGColorSpaceRef workingColorSpace API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nullable, nonatomic, readonly) CGColorSpaceRef workingColorSpace NS_AVAILABLE(10_11,9_0);
 
 // The working pixel format of the CIContext used for intermediate buffers
-@property (nonatomic, readonly) CIFormat workingFormat API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, readonly) CIFormat workingFormat NS_AVAILABLE(10_11,9_0);
 
 
 #pragma mark - render methods
@@ -227,7 +227,7 @@
 - (void)render:(CIImage *)image
    toIOSurface:(IOSurfaceRef)surface
 		bounds:(CGRect)bounds
-	colorSpace:(nullable CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.6), ios(5.0));
+	colorSpace:(nullable CGColorSpaceRef)colorSpace NS_AVAILABLE(10_6,5_0);
 #endif
 
 /* Render 'image' into the given CVPixelBuffer. 
@@ -237,7 +237,7 @@
  *   CI will color match to the context's output colorspace.
  */
 - (void)render:(CIImage *)image 
-toCVPixelBuffer:(CVPixelBufferRef)buffer API_AVAILABLE(macos(10.11), ios(5.0));
+toCVPixelBuffer:(CVPixelBufferRef)buffer NS_AVAILABLE(10_11,5_0);
 
 /* Render 'image' to the given CVPixelBufferRef.
  * The 'bounds' parameter has the following behavior:
@@ -251,7 +251,7 @@
 - (void)render:(CIImage *)image
 toCVPixelBuffer:(CVPixelBufferRef)buffer
         bounds:(CGRect)bounds
-    colorSpace:(nullable CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.11), ios(5.0));
+    colorSpace:(nullable CGColorSpaceRef)colorSpace NS_AVAILABLE(10_11,5_0);
 
 /* Render 'bounds' of 'image' to a Metal texture, optionally specifying what command buffer to use.
  * Texture type must be MTLTexture2D.
@@ -260,7 +260,7 @@
   toMTLTexture:(id<MTLTexture>)texture
  commandBuffer:(nullable id<MTLCommandBuffer>)commandBuffer
         bounds:(CGRect)bounds
-    colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.11), ios(9.0));
+    colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_11,9_0);
 
 
 #pragma mark -
@@ -273,7 +273,7 @@
 
 /* Frees any cached data (such as temporary images) associated with the
  * context. This also runs the garbage collector. */
-- (void)clearCaches API_AVAILABLE(macos(10.4), ios(10.0));
+- (void)clearCaches NS_AVAILABLE(10_4,10_0);
 
 /* Returns the maximum dimension for input images that can be processed 
  * on the context. */
@@ -322,7 +322,7 @@
                               format:(CIFormat)format
                           colorSpace:(nullable CGColorSpaceRef)colorSpace
                             deferred:(BOOL)deferred
-CF_RETURNS_RETAINED API_AVAILABLE(macos(10.12), ios(10.0));
+CF_RETURNS_RETAINED NS_AVAILABLE(10_12,10_0);
 
 @end
 
@@ -356,33 +356,33 @@
 @interface CIContext (ImageRepresentation)
 
 // The value for kCIImageRepresentationAVDepthData should be an AVDepthData object. */
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVDepthData API_AVAILABLE(macos(10.13), ios(11.0));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVDepthData NS_AVAILABLE(10_13,11_0);
 
 // The value for kCIImageRepresentationDepthImage should be a monochome CIImage object. */
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDepthImage API_AVAILABLE(macos(10.13), ios(11.0));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDepthImage NS_AVAILABLE(10_13,11_0);
 
 // The value for kCIImageRepresentationDisparityImage should be a monochome CIImage object. */
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDisparityImage API_AVAILABLE(macos(10.13), ios(11.0));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationDisparityImage NS_AVAILABLE(10_13,11_0);
 
 
 // The value for kCIImageRepresentationAVPortraitEffectsMatte should be an AVPortraitEffectsMatte object. */
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVPortraitEffectsMatte API_AVAILABLE(macos(10.14), ios(12.0));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVPortraitEffectsMatte NS_AVAILABLE(10_14,12_0);
 
 // The value for kCIImageRepresentationPortraitEffectsMatteImage should be a monochome CIImage object. */
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationPortraitEffectsMatteImage API_AVAILABLE(macos(10.14), ios(12.0));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationPortraitEffectsMatteImage NS_AVAILABLE(10_14,12_0);
 
 
 // The value for kCIImageRepresentationAVSemanticSegmentationMattes should be an array of AVSemanticSegmentationMatte objects. */
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVSemanticSegmentationMattes API_AVAILABLE(macos(10.15), ios(13.0));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationAVSemanticSegmentationMattes NS_AVAILABLE(10_15, 13_0);
 
 // The value for kCIImageRepresentationSemanticSegmentationSkinMatteImage should be a monochome CIImage object. */
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationSemanticSegmentationSkinMatteImage API_AVAILABLE(macos(10.15), ios(13.0));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationSemanticSegmentationSkinMatteImage NS_AVAILABLE(10_15, 13_0);
 
 // The value for kCIImageRepresentationSemanticSegmentationHairMatteImage should be a monochome CIImage object. */
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationSemanticSegmentationHairMatteImage API_AVAILABLE(macos(10.15), ios(13.0));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationSemanticSegmentationHairMatteImage NS_AVAILABLE(10_15, 13_0);
 
 // The value for kCIImageRepresentationSemanticSegmentationTeethMatteImage should be a monochome CIImage object. */
-CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationSemanticSegmentationTeethMatteImage API_AVAILABLE(macos(10.15), ios(13.0));
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationSemanticSegmentationTeethMatteImage NS_AVAILABLE(10_15, 13_0);
 
 
 /* Render a CIImage to TIFF data. Image must have a finite non-empty extent. */
@@ -392,7 +392,7 @@
 - (nullable NSData*) TIFFRepresentationOfImage:(CIImage*)image
                                         format:(CIFormat)format
                                     colorSpace:(CGColorSpaceRef)colorSpace
-                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options API_AVAILABLE(macos(10.12), ios(10.0));
+                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to JPEG data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome. */
@@ -400,7 +400,7 @@
 /* and the depth, disparity, and matte options. */
 - (nullable NSData*) JPEGRepresentationOfImage:(CIImage*)image
                                     colorSpace:(CGColorSpaceRef)colorSpace
-                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options API_AVAILABLE(macos(10.12), ios(10.0));
+                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to HEIF data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -410,7 +410,7 @@
 - (nullable NSData*) HEIFRepresentationOfImage:(CIImage*)image
                                         format:(CIFormat)format
                                     colorSpace:(CGColorSpaceRef)colorSpace
-                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options API_AVAILABLE(macos(10.13_4), ios(11.0));
+                                       options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_13_4,11_0);
 
 /* Render a CIImage to PNG data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -419,7 +419,7 @@
 - (nullable NSData*) PNGRepresentationOfImage:(CIImage*)image
                                        format:(CIFormat)format
                                    colorSpace:(CGColorSpaceRef)colorSpace
-                                      options:(NSDictionary<CIImageRepresentationOption, id>*)options API_AVAILABLE(macos(10.13), ios(11.0));
+                                      options:(NSDictionary<CIImageRepresentationOption, id>*)options NS_AVAILABLE(10_13,11_0);
 
 /* Render a CIImage to TIFF file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -430,7 +430,7 @@
                                  format:(CIFormat)format
                              colorSpace:(CGColorSpaceRef)colorSpace 
                                 options:(NSDictionary<CIImageRepresentationOption, id>*)options
-                                  error:(NSError **)errorPtr API_AVAILABLE(macos(10.12), ios(10.0));
+                                  error:(NSError **)errorPtr NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to PNG file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -441,7 +441,7 @@
                                 format:(CIFormat)format
                             colorSpace:(CGColorSpaceRef)colorSpace
                                options:(NSDictionary<CIImageRepresentationOption, id>*)options
-                                 error:(NSError **)errorPtr API_AVAILABLE(macos(10.13), ios(11.0));
+                                 error:(NSError **)errorPtr NS_AVAILABLE(10_13,11_0);
 
 /* Render a CIImage to JPEG file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome. */
@@ -451,7 +451,7 @@
                                   toURL:(NSURL*)url
                              colorSpace:(CGColorSpaceRef)colorSpace
                                 options:(NSDictionary<CIImageRepresentationOption, id>*)options
-                                  error:(NSError **)errorPtr API_AVAILABLE(macos(10.12), ios(10.0));
+                                  error:(NSError **)errorPtr NS_AVAILABLE(10_12,10_0);
 
 /* Render a CIImage to HEIF file. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
@@ -463,7 +463,7 @@
                                  format:(CIFormat)format
                              colorSpace:(CGColorSpaceRef)colorSpace
                                 options:(NSDictionary<CIImageRepresentationOption, id>*)options
-                                  error:(NSError **)errorPtr API_AVAILABLE(macos(10.13_4), ios(11.0));
+                                  error:(NSError **)errorPtr NS_AVAILABLE(10_13_4,11_0);
 
 
 @end
@@ -478,14 +478,14 @@
  *
  */
 
-- (nullable CIFilter *) depthBlurEffectFilterForImageURL:(NSURL *)url options:(nullable NSDictionary *)options API_AVAILABLE(macos(10.14), ios(12.0));
+- (nullable CIFilter *) depthBlurEffectFilterForImageURL:(NSURL *)url options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
 
 /* This is the same as the method above expect it uses NSData to instantiate the image data
  * instead of the contents of a NSURL.
  *
  */
 
-- (nullable CIFilter *) depthBlurEffectFilterForImageData:(NSData *)data options:(nullable NSDictionary *)options API_AVAILABLE(macos(10.14), ios(12.0));
+- (nullable CIFilter *) depthBlurEffectFilterForImageData:(NSData *)data options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
 
 
 /* Create and CIFilter instance for 'image' that can be used to apply the CIDepthBlurEffect.
@@ -503,14 +503,14 @@
                                        disparityImage:(CIImage *)disparityImage
                                  portraitEffectsMatte:(nullable CIImage *)portraitEffectsMatte
                                           orientation:(CGImagePropertyOrientation)orientation
-                                              options:(nullable NSDictionary *)options API_AVAILABLE(macos(10.14), ios(12.0));
+                                              options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
 
 - (nullable CIFilter *) depthBlurEffectFilterForImage:(CIImage *)image
                                        disparityImage:(CIImage *)disparityImage
                                  portraitEffectsMatte:(nullable CIImage *)portraitEffectsMatte
                              hairSemanticSegmentation:(nullable CIImage *)hairSemanticSegmentation
                                           orientation:(CGImagePropertyOrientation)orientation
-                                              options:(nullable NSDictionary *)options API_AVAILABLE(macos(10.15), ios(13.0));
+                                              options:(nullable NSDictionary *)options NS_AVAILABLE(10_15,13_0);
 
 
 @end
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIDetector.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIDetector.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIDetector.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIDetector.h	2019-06-28 06:30:58.000000000 -0400
@@ -35,19 +35,19 @@
 + (nullable CIDetector *)detectorOfType:(NSString*)type
                                 context:(nullable CIContext *)context
                                 options:(nullable NSDictionary<NSString *,id> *)options
-    API_AVAILABLE(macos(10.7), ios(5.0));
+    NS_AVAILABLE(10_7, 5_0);
 
 /** Returns an array of CIFeature instances in the given image.
  The array is sorted by confidence, highest confidence first. */
 - (NSArray<CIFeature *> *)featuresInImage:(CIImage *)image
-    API_AVAILABLE(macos(10.7), ios(5.0));
+    NS_AVAILABLE(10_7, 5_0);
 
 /** Returns an array of CIFeature instances in the given image.
  The array is sorted by confidence, highest confidence first.
  The options dictionary can contain a CIDetectorImageOrientation key value. */
 - (NSArray<CIFeature *> *)featuresInImage:(CIImage *)image
                                   options:(nullable NSDictionary<NSString *,id> *)options
-    API_AVAILABLE(macos(10.8), ios(5.0));
+    NS_AVAILABLE(10_8, 5_0);
 
 @end
 
@@ -55,33 +55,33 @@
 // Types to be used for +[CIDetector detectorOfType:context:options:]
 
 /* Specifies a detector type for face recognition. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorTypeFace API_AVAILABLE(macos(10.7), ios(5.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTypeFace NS_AVAILABLE(10_7, 5_0);
 
 /* Specifies a detector type for rectangle detection. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorTypeRectangle API_AVAILABLE(macos(10.10), ios(8.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTypeRectangle NS_AVAILABLE(10_10, 8_0);
 
 /* Specifies a detector type for barcode detection. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorTypeQRCode API_AVAILABLE(macos(10.10), ios(8.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTypeQRCode NS_AVAILABLE(10_10, 8_0);
 
 /* Specifies a detector type for text detection. */
 #if __OBJC2__
-CORE_IMAGE_EXPORT NSString* const CIDetectorTypeText API_AVAILABLE(macos(10.11), ios(9.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTypeText NS_AVAILABLE(10_11, 9_0);
 #endif
 
 // Options that can be used with +[CIDetector detectorOfType:context:options:]
 
 /* The key in the options dictionary used to specify a accuracy / performance tradeoff to be used. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracy API_AVAILABLE(macos(10.7), ios(5.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracy NS_AVAILABLE(10_7, 5_0);
 
 /* These are values to be used with the CIDetectorAccuracy key when created a CIDetector.
  There is a performance / accuracy tradeoff to be made. The default value will work well for most
  situations, but using these the detector will favour performance over accuracy or
  accuracy over performance. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracyLow API_AVAILABLE(macos(10.7), ios(5.0)); /* Lower accuracy, higher performance */
-CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracyHigh API_AVAILABLE(macos(10.7), ios(5.0)); /* Lower performance, higher accuracy */
+CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracyLow NS_AVAILABLE(10_7, 5_0); /* Lower accuracy, higher performance */
+CORE_IMAGE_EXPORT NSString* const CIDetectorAccuracyHigh NS_AVAILABLE(10_7, 5_0); /* Lower performance, higher accuracy */
 
 /*The key in the options dictionary used to specify that feature tracking should be used. */
-CORE_IMAGE_EXPORT NSString* const CIDetectorTracking API_AVAILABLE(macos(10.8), ios(6.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorTracking NS_AVAILABLE(10_8, 6_0);
 
 /* The key in the options dictionary used to specify the minimum size that the
  detector will recognize as a feature. */
@@ -98,16 +98,16 @@
 /* For text detector, the value for this key is an float NSNumber
  from 0.0 ... 1.0 that represents a percentage of height of an input image.
  valid values range: 0.0 <= CIDetectorMinFeatureSize <= 1.0. The default value is 10/(height of input image). */
-CORE_IMAGE_EXPORT NSString* const CIDetectorMinFeatureSize API_AVAILABLE(macos(10.8), ios(6.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorMinFeatureSize NS_AVAILABLE(10_8, 6_0);
 
 /* For rectangle detector, the value for this key is an integer NSNumber
  from 1 ... 256 that represents the maximum number of features to return. 
  valid value range: 1 <= CIDetectorMaxFeatureCount <= 256. The default value is 1.
  */
-CORE_IMAGE_EXPORT NSString* const CIDetectorMaxFeatureCount API_AVAILABLE(macos(10.12), ios(10.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorMaxFeatureCount NS_AVAILABLE(10_12, 10_0);
 
 /* The key in the options dictionary used to specify number of angles, the value for this key is one of 1, 3, 5, 7, 9, 11.*/
-CORE_IMAGE_EXPORT NSString* const CIDetectorNumberOfAngles API_AVAILABLE(macos(10.11), ios(9.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorNumberOfAngles NS_AVAILABLE(10_11, 9_0);
 
 // Options that can be used with -[CIDetector featuresInImage:options:]
 
@@ -115,20 +115,20 @@
  found in kCGImagePropertyOrientation.  If present, the detection will be done
  based on that orientation but the coordinates in the returned features will
  still be based on those of the image. */
-CORE_IMAGE_EXPORT NSString *const CIDetectorImageOrientation API_AVAILABLE(macos(10.8), ios(5.0));
+CORE_IMAGE_EXPORT NSString *const CIDetectorImageOrientation NS_AVAILABLE(10_8, 5_0);
 
 /* The value for this key is a bool NSNumber. If true, facial expressions, such as blinking and closed eyes are extracted */
-CORE_IMAGE_EXPORT NSString *const CIDetectorEyeBlink API_AVAILABLE(macos(10.9), ios(7.0));
+CORE_IMAGE_EXPORT NSString *const CIDetectorEyeBlink NS_AVAILABLE(10_9, 7_0);
 
 
 /* The value for this key is a bool NSNumber. If true, facial expressions, such as smile are extracted */
-CORE_IMAGE_EXPORT NSString *const CIDetectorSmile API_AVAILABLE(macos(10.9), ios(7.0));
+CORE_IMAGE_EXPORT NSString *const CIDetectorSmile NS_AVAILABLE(10_9, 7_0);
 
 /* The value for this key is a float NSNumber. Specifies the per frame focal length.  */
-CORE_IMAGE_EXPORT NSString* const CIDetectorFocalLength API_AVAILABLE(macos(10.10), ios(8.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorFocalLength NS_AVAILABLE(10_10, 8_0);
 
 /* The value for this key is a float NSNumber. Specifies the aspect ratio of the rectangle detected.  */
-CORE_IMAGE_EXPORT NSString* const CIDetectorAspectRatio API_AVAILABLE(macos(10.10), ios(8.0));
+CORE_IMAGE_EXPORT NSString* const CIDetectorAspectRatio NS_AVAILABLE(10_10, 8_0);
 
 #if __OBJC2__
 /* The value for this key is a bool NSNumber. Controls whether the text detector should detect subfeatures or not. The default value is NO */
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIFeature.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFeature.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIFeature.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFeature.h	2019-06-28 06:33:50.000000000 -0400
@@ -129,7 +129,7 @@
 
 @property (nullable, readonly) NSString* messageString;
 
-@property (nullable, readonly) CIQRCodeDescriptor *symbolDescriptor API_AVAILABLE(macos(10.13), ios(11.0));
+@property (nullable, readonly) CIQRCodeDescriptor *symbolDescriptor NS_AVAILABLE(10_13, 11_0);
 
 @end
 
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIFilter.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilter.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIFilter.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilter.h	2019-06-28 06:33:52.000000000 -0400
@@ -21,14 +21,14 @@
 CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterDisplayName;
 
 /** Description of the filter intended for UI display (eg. localized) */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeDescription API_AVAILABLE(macos(10.5), ios(9.0));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeDescription NS_AVAILABLE(10_5, 9_0);
 
 /** The version of OS X and iOS a filter was first available in. */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterAvailable_Mac API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterAvailable_iOS API_AVAILABLE(macos(10.11), ios(9.0));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterAvailable_Mac NS_AVAILABLE(10_11, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterAvailable_iOS NS_AVAILABLE(10_11, 9_0);
 
 /** URL for the reference documentation of the filter. See localizedReferenceDocumentationForFilterName. */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeReferenceDocumentation API_AVAILABLE(macos(10.5), ios(9.0));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeReferenceDocumentation NS_AVAILABLE(10_5, 9_0);
 
 /** Array of filter category names (see below) */
 CORE_IMAGE_EXPORT NSString * const kCIAttributeFilterCategories;
@@ -66,19 +66,19 @@
 
 /** Key to request the desired set of controls in a filter UIView. The defined values for this key are:
     CIUISetBasic, CIUISetIntermediate, CIUISetAdvanced and CIUISetDevelopment. */
-CORE_IMAGE_EXPORT NSString * const kCIUIParameterSet API_AVAILABLE(macos(10.5), ios(9.0));
+CORE_IMAGE_EXPORT NSString * const kCIUIParameterSet NS_AVAILABLE(10_5, 9_0);
 
 /** Constant for requesting controls that are appropiate in an basic user scenario, meaning the bare minimum of settings to control the filter. */
-CORE_IMAGE_EXPORT NSString * const kCIUISetBasic API_AVAILABLE(macos(10.5), ios(9.0));
+CORE_IMAGE_EXPORT NSString * const kCIUISetBasic NS_AVAILABLE(10_5, 9_0);
 
 /** Constant for requesting controls that are appropiate in an intermediate user scenario. */
-CORE_IMAGE_EXPORT NSString * const kCIUISetIntermediate API_AVAILABLE(macos(10.5), ios(9.0));
+CORE_IMAGE_EXPORT NSString * const kCIUISetIntermediate NS_AVAILABLE(10_5, 9_0);
 
 /** Constant for requesting controls that are appropiate in an advanced user scenario. */
-CORE_IMAGE_EXPORT NSString * const kCIUISetAdvanced API_AVAILABLE(macos(10.5), ios(9.0));
+CORE_IMAGE_EXPORT NSString * const kCIUISetAdvanced NS_AVAILABLE(10_5, 9_0);
 
 /** Constant for requesting controls that should only be visible for development purposes. */
-CORE_IMAGE_EXPORT NSString * const kCIUISetDevelopment API_AVAILABLE(macos(10.5), ios(9.0));
+CORE_IMAGE_EXPORT NSString * const kCIUISetDevelopment NS_AVAILABLE(10_5, 9_0);
 
 
 /* Types for numbers */
@@ -89,10 +89,10 @@
 CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeBoolean;
 
 /** Indicates that the key uses integer values. */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeInteger API_AVAILABLE(macos(10.5), ios(5.0));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeInteger NS_AVAILABLE(10_5, 5_0);
 
 /** Indicates that the key uses non negative integer values. */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeCount API_AVAILABLE(macos(10.5), ios(5.0));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeCount NS_AVAILABLE(10_5, 5_0);
 
 /* Types for 2-element vectors */
 CORE_IMAGE_EXPORT NSString * const kCIAttributeTypePosition;
@@ -105,15 +105,15 @@
 CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeRectangle;
 
 /* Types for colors */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeOpaqueColor API_AVAILABLE(macos(10.4), ios(9.0));
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeColor API_AVAILABLE(macos(10.11), ios(5.0));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeOpaqueColor NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeColor NS_AVAILABLE(10_11, 5_0);
 
 /* Types for images */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeGradient API_AVAILABLE(macos(10.4), ios(9.0));
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeImage API_AVAILABLE(macos(10.11), ios(5.0));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeGradient NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeImage NS_AVAILABLE(10_11, 5_0);
 
 /* Types for NSValue of CGAffineTransform */
-CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeTransform API_AVAILABLE(macos(10.11), ios(5.0));
+CORE_IMAGE_EXPORT NSString * const kCIAttributeTypeTransform NS_AVAILABLE(10_11, 5_0);
 
 
 /* Categories */
@@ -126,7 +126,7 @@
 CORE_IMAGE_EXPORT NSString * const kCICategoryTransition;
 CORE_IMAGE_EXPORT NSString * const kCICategoryTileEffect;
 CORE_IMAGE_EXPORT NSString * const kCICategoryGenerator;
-CORE_IMAGE_EXPORT NSString * const kCICategoryReduction API_AVAILABLE(macos(10.5), ios(5.0));
+CORE_IMAGE_EXPORT NSString * const kCICategoryReduction NS_AVAILABLE(10_5, 5_0);
 CORE_IMAGE_EXPORT NSString * const kCICategoryGradient;
 CORE_IMAGE_EXPORT NSString * const kCICategoryStylize;
 CORE_IMAGE_EXPORT NSString * const kCICategorySharpen;
@@ -137,7 +137,7 @@
 CORE_IMAGE_EXPORT NSString * const kCICategoryNonSquarePixels;
 CORE_IMAGE_EXPORT NSString * const kCICategoryHighDynamicRange;
 CORE_IMAGE_EXPORT NSString * const kCICategoryBuiltIn;
-CORE_IMAGE_EXPORT NSString * const kCICategoryFilterGenerator API_AVAILABLE(macos(10.5), ios(9.0));
+CORE_IMAGE_EXPORT NSString * const kCICategoryFilterGenerator NS_AVAILABLE(10_5, 9_0);
 
 
 /* Options keys for [CIFilter apply:arguments:options:] and [CIFilter apply:...] methods. */
@@ -154,37 +154,37 @@
 
 /* common filter parameter keys */
 
-CORE_IMAGE_EXPORT NSString * const kCIOutputImageKey API_AVAILABLE(macos(10.5), ios(5.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputBackgroundImageKey API_AVAILABLE(macos(10.5), ios(5.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputImageKey API_AVAILABLE(macos(10.5), ios(5.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputDepthImageKey API_AVAILABLE(macos(10.13), ios(11.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputDisparityImageKey API_AVAILABLE(macos(10.13), ios(11.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputAmountKey API_AVAILABLE(macos(10.14), ios(12.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputTimeKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputTransformKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputScaleKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputAspectRatioKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputCenterKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputRadiusKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputAngleKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputRefractionKey API_AVAILABLE(macos(10.5), ios(9.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputWidthKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputSharpnessKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputIntensityKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputEVKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputSaturationKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputColorKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputBrightnessKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputContrastKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputBiasKey API_AVAILABLE(macos(10.5), ios(9.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputWeightsKey API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputGradientImageKey API_AVAILABLE(macos(10.5), ios(9.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputMaskImageKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputMatteImageKey API_AVAILABLE(macos(10.14), ios(12.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputShadingImageKey API_AVAILABLE(macos(10.5), ios(9.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputTargetImageKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputExtentKey API_AVAILABLE(macos(10.5), ios(7.0));
-CORE_IMAGE_EXPORT NSString * const kCIInputVersionKey API_AVAILABLE(macos(10.11), ios(6.0));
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
 
-@property (readonly, nonatomic, nullable) CIImage *outputImage API_AVAILABLE(macos(10.10), ios(5.0));
+@property (readonly, nonatomic, nullable) CIImage *outputImage NS_AVAILABLE(10_10, 5_0);
 
 /* The name of the filter. On OSX and iOS 10, this property is read-write.
  * This can be useful when using CIFilters with CoreAnimation or SceneKit.
@@ -208,8 +208,8 @@
  * a unique path such as "filters.myExposureFilter.inputEV" could be used.
  * CALayer animations may also access filter attributes via key-paths. */
 @property (nonatomic, copy) NSString *name;
-- (NSString *)name API_AVAILABLE(macos(10.5), ios(5.0));
-- (void)setName:(NSString *)aString API_AVAILABLE(macos(10.5), ios(10.0));
+- (NSString *)name NS_AVAILABLE(10_5,5_0);
+- (void)setName:(NSString *)aString NS_AVAILABLE(10_5,10_0);
 
 /* The 'enabled' property is used only by CoreAnimation and is animatable.
  * In Core Animation, a CIFilter only applied to its input when this
@@ -283,7 +283,7 @@
  On OSX, any of the filter input parameters not specified in the dictionary will be undefined.
  On iOS, any of the filter input parameters not specified in the dictionary will be set to default values. */
 + (nullable CIFilter *)filterWithName:(NSString *)name
-                  withInputParameters:(nullable NSDictionary<NSString *,id> *)params API_AVAILABLE(macos(10.10), ios(8.0));
+                  withInputParameters:(nullable NSDictionary<NSString *,id> *)params NS_AVAILABLE(10_10, 8_0);
 
 /** Returns an array containing all published filter names in a category. */
 + (NSArray<NSString *> *)filterNamesInCategory:(nullable NSString *)category;
@@ -301,21 +301,21 @@
 */
 + (void)registerFilterName:(NSString *)name
                constructor:(id<CIFilterConstructor>)anObject
-           classAttributes:(NSDictionary<NSString *,id> *)attributes API_AVAILABLE(macos(10.4), ios(9.0));
+           classAttributes:(NSDictionary<NSString *,id> *)attributes NS_AVAILABLE(10_4, 9_0);
 
 /** Returns the localized name of a filter for display in the UI. */
-+ (nullable NSString *)localizedNameForFilterName:(NSString *)filterName API_AVAILABLE(macos(10.4), ios(9.0));
++ (nullable NSString *)localizedNameForFilterName:(NSString *)filterName NS_AVAILABLE(10_4, 9_0);
 
 /** Returns the localized name of a category for display in the UI. */
-+ (NSString *)localizedNameForCategory:(NSString *)category API_AVAILABLE(macos(10.4), ios(9.0));
++ (NSString *)localizedNameForCategory:(NSString *)category NS_AVAILABLE(10_4, 9_0);
 
 /** Returns the localized description of a filter for display in the UI. */
-+ (nullable NSString *)localizedDescriptionForFilterName:(NSString *)filterName API_AVAILABLE(macos(10.4), ios(9.0));
++ (nullable NSString *)localizedDescriptionForFilterName:(NSString *)filterName NS_AVAILABLE(10_4, 9_0);
 
 /** Returns the URL to the localized reference documentation describing the filter.
 
  The URL can be a local file or a remote document on a webserver. It is possible, that this method returns nil (like filters that predate this feature). A client of this API has to handle this case gracefully. */
-+ (nullable NSURL *)localizedReferenceDocumentationForFilterName:(NSString *)filterName API_AVAILABLE(macos(10.4), ios(9.0));
++ (nullable NSURL *)localizedReferenceDocumentationForFilterName:(NSString *)filterName NS_AVAILABLE(10_4, 9_0);
 
 @end
 
@@ -333,14 +333,14 @@
  */
 + (nullable NSData*)serializedXMPFromFilters:(NSArray<CIFilter *> *)filters
                             inputImageExtent:(CGRect)extent
-    API_AVAILABLE(macos(10.9), ios(6.0));
+    NS_AVAILABLE(10_9, 6_0);
 
 /* Return an array of CIFilters de-serialized from XMP data.
  */
 + (NSArray<CIFilter *> *)filterArrayFromSerializedXMP:(NSData *)xmpData
                                      inputImageExtent:(CGRect)extent
                                                 error:(NSError **)outError
-    API_AVAILABLE(macos(10.9), ios(6.0));
+    NS_AVAILABLE(10_9, 6_0);
 
 @end
 
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIFilterBuiltins.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIFilterBuiltins.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2019-06-28 06:33:49.000000000 -0400
@@ -94,6 +94,13 @@
 @end
 
 // CICategoryGeometryAdjustment
+@protocol CIFourCoordinateGeometryFilter <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint topLeft;
+  @property (nonatomic) CGPoint topRight;
+  @property (nonatomic) CGPoint bottomRight;
+  @property (nonatomic) CGPoint bottomLeft;
+@end
 @protocol CIBicubicScaleTransform <CIFilter>
   @property (nonatomic, retain, nullable) CIImage *inputImage;
   @property (nonatomic) float scale;
@@ -107,17 +114,21 @@
   @property (nonatomic) float spatialSigma;
   @property (nonatomic) float lumaSigma;
 @end
+@protocol CIKeystoneCorrectionCombined <CIFourCoordinateGeometryFilter>
+  @property (nonatomic) float focalLength;
+@end
+@protocol CIKeystoneCorrectionHorizontal <CIFourCoordinateGeometryFilter>
+  @property (nonatomic) float focalLength;
+@end
+@protocol CIKeystoneCorrectionVertical <CIFourCoordinateGeometryFilter>
+  @property (nonatomic) float focalLength;
+@end
 @protocol CILanczosScaleTransform <CIFilter>
   @property (nonatomic, retain, nullable) CIImage *inputImage;
   @property (nonatomic) float scale;
   @property (nonatomic) float aspectRatio;
 @end
-@protocol CIPerspectiveCorrection <CIFilter>
-  @property (nonatomic, retain, nullable) CIImage *inputImage;
-  @property (nonatomic) CGPoint topLeft;
-  @property (nonatomic) CGPoint topRight;
-  @property (nonatomic) CGPoint bottomRight;
-  @property (nonatomic) CGPoint bottomLeft;
+@protocol CIPerspectiveCorrection <CIFourCoordinateGeometryFilter>
   @property (nonatomic) bool crop;
 @end
 @protocol CIPerspectiveRotate <CIFilter>
@@ -127,20 +138,10 @@
   @property (nonatomic) float yaw;
   @property (nonatomic) float roll;
 @end
-@protocol CIPerspectiveTransform <CIFilter>
-  @property (nonatomic, retain, nullable) CIImage *inputImage;
-  @property (nonatomic) CGPoint topLeft;
-  @property (nonatomic) CGPoint topRight;
-  @property (nonatomic) CGPoint bottomRight;
-  @property (nonatomic) CGPoint bottomLeft;
+@protocol CIPerspectiveTransform <CIFourCoordinateGeometryFilter>
 @end
-@protocol CIPerspectiveTransformWithExtent <CIFilter>
-  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@protocol CIPerspectiveTransformWithExtent <CIFourCoordinateGeometryFilter>
   @property (nonatomic) CGRect extent;
-  @property (nonatomic) CGPoint topLeft;
-  @property (nonatomic) CGPoint topRight;
-  @property (nonatomic) CGPoint bottomRight;
-  @property (nonatomic) CGPoint bottomLeft;
 @end
 @protocol CIStraighten <CIFilter>
   @property (nonatomic, retain, nullable) CIImage *inputImage;
@@ -460,30 +461,6 @@
   @property (nonatomic) CGPoint center;
   @property (nonatomic) float angle;
 @end
-@protocol CIKeystoneCorrectionVertical <CIFilter>
-  @property (nonatomic, retain, nullable) CIImage *inputImage;
-  @property (nonatomic) float focalLength;
-  @property (nonatomic) CGPoint topLeft;
-  @property (nonatomic) CGPoint topRight;
-  @property (nonatomic) CGPoint bottomRight;
-  @property (nonatomic) CGPoint bottomLeft;
-@end
-@protocol CIKeystoneCorrectionHorizontal <CIFilter>
-  @property (nonatomic, retain, nullable) CIImage *inputImage;
-  @property (nonatomic) float focalLength;
-  @property (nonatomic) CGPoint topLeft;
-  @property (nonatomic) CGPoint topRight;
-  @property (nonatomic) CGPoint bottomRight;
-  @property (nonatomic) CGPoint bottomLeft;
-@end
-@protocol CIKeystoneCorrectionCombined <CIFilter>
-  @property (nonatomic, retain, nullable) CIImage *inputImage;
-  @property (nonatomic) float focalLength;
-  @property (nonatomic) CGPoint topLeft;
-  @property (nonatomic) CGPoint topRight;
-  @property (nonatomic) CGPoint bottomRight;
-  @property (nonatomic) CGPoint bottomLeft;
-@end
 @protocol CIOpTile <CIFilter>
   @property (nonatomic, retain, nullable) CIImage *inputImage;
   @property (nonatomic) CGPoint center;
@@ -598,6 +575,11 @@
 @end
 @protocol CIRandomGenerator <CIFilter>
 @end
+@protocol CIRoundedRectangleGenerator <CIFilter>
+  @property (nonatomic) CGRect extent;
+  @property (nonatomic) float radius;
+  @property (nonatomic, retain) CIColor *color;
+@end
 @protocol CIStarShineGenerator <CIFilter>
   @property (nonatomic) CGPoint center;
   @property (nonatomic, retain) CIColor *color;
@@ -979,6 +961,7 @@
 + (CIFilter<CIPDF417BarcodeGenerator>*) PDF417BarcodeGenerator;
 + (CIFilter<CIQRCodeGenerator>*) QRCodeGenerator;
 + (CIFilter<CIRandomGenerator>*) randomGeneratorFilter;
++ (CIFilter<CIRoundedRectangleGenerator>*) roundedRectangleGeneratorFilter;
 + (CIFilter<CIStarShineGenerator>*) starShineGeneratorFilter;
 + (CIFilter<CIStripesGenerator>*) stripesGeneratorFilter;
 + (CIFilter<CISunbeamsGenerator>*) sunbeamsGeneratorFilter;
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIImage.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIImage.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2019-06-28 06:35:20.000000000 -0400
@@ -38,39 +38,39 @@
 
 typedef int CIFormat NS_TYPED_ENUM;
 
-CORE_IMAGE_EXPORT CIFormat kCIFormatARGB8 API_AVAILABLE(macos(10.4), ios(6.0));
+CORE_IMAGE_EXPORT CIFormat kCIFormatARGB8 NS_AVAILABLE(10_4, 6_0);
 CORE_IMAGE_EXPORT CIFormat kCIFormatBGRA8;
 CORE_IMAGE_EXPORT CIFormat kCIFormatRGBA8;
-CORE_IMAGE_EXPORT CIFormat kCIFormatABGR8 API_AVAILABLE(macos(10.11), ios(9.0));
+CORE_IMAGE_EXPORT CIFormat kCIFormatABGR8 NS_AVAILABLE(10_11, 9_0);
 
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGBAh API_AVAILABLE(macos(10.4), ios(6.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGBA16 API_AVAILABLE(macos(10.4), ios(10.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGBAf API_AVAILABLE(macos(10.4), ios(7.0));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatA8 API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatA16 API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatAh API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatAf API_AVAILABLE(macos(10.11), ios(9.0));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatR8 API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatR16 API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRh API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRf API_AVAILABLE(macos(10.11), ios(9.0));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatRG8 API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRG16 API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGh API_AVAILABLE(macos(10.11), ios(9.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatRGf API_AVAILABLE(macos(10.11), ios(9.0));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatL8 API_AVAILABLE(macos(10.12), ios(10.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatL16 API_AVAILABLE(macos(10.12), ios(10.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLh API_AVAILABLE(macos(10.12), ios(10.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLf API_AVAILABLE(macos(10.12), ios(10.0));
-
-CORE_IMAGE_EXPORT CIFormat kCIFormatLA8 API_AVAILABLE(macos(10.12), ios(10.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLA16 API_AVAILABLE(macos(10.12), ios(10.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLAh API_AVAILABLE(macos(10.12), ios(10.0));
-CORE_IMAGE_EXPORT CIFormat kCIFormatLAf API_AVAILABLE(macos(10.12), ios(10.0));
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
@@ -89,7 +89,7 @@
 
 /* A boolean value specifying whether the image should sampled using "nearest neighbor" 
  * behavior.  If not specified, the image will be sampled using "linear sampling" */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageNearestSampling API_AVAILABLE(macos(10.13), ios(11.0));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageNearestSampling NS_AVAILABLE(10_13, 11_0);
 
 
 /* A NSDictionary of metadata properties to pass to CIImage initialization methods.
@@ -97,7 +97,7 @@
  *   If this option is not specified, the properties will be set to CGImageSourceCopyPropertiesAtIndex.
  *   If this option is [NSNull null], the properties will be set to nil.
  */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageProperties API_AVAILABLE(macos(10.8), ios(5.0));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageProperties NS_AVAILABLE(10_8, 5_0);
 
 
 /* A boolean value specifying whether the image should transformed according to orientation metadata properties.
@@ -108,7 +108,7 @@
  *   If this option not present or the value is @NO, then the image will not be transformed
  *   and the orientation metadata will left unaltered.
  */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageApplyOrientationProperty API_AVAILABLE(macos(10.13), ios(11.0));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageApplyOrientationProperty NS_AVAILABLE(10_13, 11_0);
 
 
 CORE_IMAGE_EXPORT CIImageOption const kCIImageTextureTarget CI_GL_DEPRECATED_MAC(10_9,10_14);
@@ -122,12 +122,12 @@
  If an auxiliary image is not present, then nil will be returned.
  The returned image will be a half float monochrome image.
  */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDepth API_AVAILABLE(macos(10.13), ios(11.0));
-CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDisparity API_AVAILABLE(macos(10.13), ios(11.0));
-CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryPortraitEffectsMatte API_AVAILABLE(macos(10.14), ios(12.0));
-CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationSkinMatte API_AVAILABLE(macos(10.15), ios(13.0));
-CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationHairMatte API_AVAILABLE(macos(10.15), ios(13.0));
-CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationTeethMatte API_AVAILABLE(macos(10.15), ios(13.0));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDepth NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryDisparity NS_AVAILABLE(10_13, 11_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliaryPortraitEffectsMatte NS_AVAILABLE(10_14, 12_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationSkinMatte NS_AVAILABLE(10_15, 13_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationHairMatte NS_AVAILABLE(10_15, 13_0);
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationTeethMatte NS_AVAILABLE(10_15, 13_0);
 
 
 /* Creates a new image from the contents of 'image'. */
@@ -138,7 +138,7 @@
 /* Creates a new image from the contents of 'source'. */
 + (CIImage *)imageWithCGImageSource:(CGImageSourceRef)source
                               index:(size_t)index
-                            options:(nullable NSDictionary<CIImageOption, id> *)dict API_AVAILABLE(macos(10.15), ios(13.0));
+                            options:(nullable NSDictionary<CIImageOption, id> *)dict NS_AVAILABLE(10_15, 13_0);
 
 /* Creates a new image from the contents of 'layer'. */
 + (CIImage *)imageWithCGLayer:(CGLayerRef)layer NS_DEPRECATED_MAC(10_4,10_11);
@@ -179,7 +179,7 @@
  * The texture type must be MTLTextureType2D and the texture format must be unsigned normalized or floating-point.
  * When rendering a CIImage referencing this Metal texture, there should not be any uncommitted Metal comand buffers writing to the texture. */
 + (nullable CIImage *)imageWithMTLTexture:(id<MTLTexture>)texture
-                                  options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(macos(10.11), ios(9.0));
+                                  options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 9_0);
 
 + (nullable CIImage *)imageWithContentsOfURL:(NSURL *)url;
 + (nullable CIImage *)imageWithContentsOfURL:(NSURL *)url
@@ -190,20 +190,20 @@
                             options:(nullable NSDictionary<CIImageOption, id> *)options;
 
 /* Creates a new image whose data is from the contents of a CVImageBuffer. */
-+ (CIImage *)imageWithCVImageBuffer:(CVImageBufferRef)imageBuffer API_AVAILABLE(macos(10.4), ios(9.0));
++ (CIImage *)imageWithCVImageBuffer:(CVImageBufferRef)imageBuffer NS_AVAILABLE(10_4, 9_0);
 + (CIImage *)imageWithCVImageBuffer:(CVImageBufferRef)imageBuffer
-                            options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(macos(10.4), ios(9.0));
+                            options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_4, 9_0);
 
 /* Creates a new image whose data is from the contents of a CVPixelBufferRef. */
-+ (CIImage *)imageWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer API_AVAILABLE(macos(10.11), ios(5.0));
++ (CIImage *)imageWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer NS_AVAILABLE(10_11, 5_0);
 + (CIImage *)imageWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer
-                            options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(macos(10.11), ios(5.0));
+                            options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 5_0);
 
 #if COREIMAGE_SUPPORTS_IOSURFACE
 /* Creates a new image from the contents of an IOSurface. */
-+ (CIImage *)imageWithIOSurface:(IOSurfaceRef)surface API_AVAILABLE(macos(10.6), ios(5.0));
++ (CIImage *)imageWithIOSurface:(IOSurfaceRef)surface NS_AVAILABLE(10_6, 5_0);
 + (CIImage *)imageWithIOSurface:(IOSurfaceRef)surface
-                        options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(macos(10.6), ios(5.0));
+                        options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_6, 5_0);
 #endif
 
 /* Return or initialize a new image with an infinite amount of the color
@@ -214,16 +214,16 @@
 + (CIImage *)emptyImage;
 
 /* Convenience constant color CIImages in the sRGB colorspace. */
-@property (class, strong, readonly) CIImage *blackImage   API_AVAILABLE(macos(10.15), ios(13.0));
-@property (class, strong, readonly) CIImage *whiteImage   API_AVAILABLE(macos(10.15), ios(13.0));
-@property (class, strong, readonly) CIImage *grayImage    API_AVAILABLE(macos(10.15), ios(13.0));
-@property (class, strong, readonly) CIImage *redImage     API_AVAILABLE(macos(10.15), ios(13.0));
-@property (class, strong, readonly) CIImage *greenImage   API_AVAILABLE(macos(10.15), ios(13.0));
-@property (class, strong, readonly) CIImage *blueImage    API_AVAILABLE(macos(10.15), ios(13.0));
-@property (class, strong, readonly) CIImage *cyanImage    API_AVAILABLE(macos(10.15), ios(13.0));
-@property (class, strong, readonly) CIImage *magentaImage API_AVAILABLE(macos(10.15), ios(13.0));
-@property (class, strong, readonly) CIImage *yellowImage  API_AVAILABLE(macos(10.15), ios(13.0));
-@property (class, strong, readonly) CIImage *clearImage   API_AVAILABLE(macos(10.15), ios(13.0));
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
 
 /* Initializers. */
 
@@ -233,7 +233,7 @@
 
 - (instancetype) initWithCGImageSource:(CGImageSourceRef)source
                                  index:(size_t)index
-                               options:(nullable NSDictionary<CIImageOption, id> *)dict API_AVAILABLE(macos(10.15), ios(13.0));
+                               options:(nullable NSDictionary<CIImageOption, id> *)dict NS_AVAILABLE(10_15, 13_0);
 
 - (instancetype)initWithCGLayer:(CGLayerRef)layer
     NS_DEPRECATED_MAC(10_4,10_11,"Use initWithCGImage: instead.");
@@ -263,17 +263,17 @@
 
 // initWithMTLTexture will return nil if textureType is not MTLTextureType2D.
 - (nullable instancetype)initWithMTLTexture:(id<MTLTexture>)texture
-                                    options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(macos(10.11), ios(9.0));
+                                    options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 9_0);
 
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)url;
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)url
                                        options:(nullable NSDictionary<CIImageOption, id> *)options;
 
 #if COREIMAGE_SUPPORTS_IOSURFACE
-- (instancetype)initWithIOSurface:(IOSurfaceRef)surface API_AVAILABLE(macos(10.6), ios(5.0));
+- (instancetype)initWithIOSurface:(IOSurfaceRef)surface NS_AVAILABLE(10_6, 5_0);
 
 - (instancetype)initWithIOSurface:(IOSurfaceRef)surface
-                          options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(macos(10.6), ios(5.0));
+                          options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_6, 5_0);
 #endif
 
 #if TARGET_OS_OSX
@@ -283,13 +283,13 @@
                           options:(nullable NSDictionary<CIImageOption, id> *)options NS_DEPRECATED_MAC(10_9,10_11);
 #endif
 
-- (instancetype)initWithCVImageBuffer:(CVImageBufferRef)imageBuffer API_AVAILABLE(macos(10.4), ios(9.0));
+- (instancetype)initWithCVImageBuffer:(CVImageBufferRef)imageBuffer NS_AVAILABLE(10_4, 9_0);
 - (instancetype)initWithCVImageBuffer:(CVImageBufferRef)imageBuffer
-                              options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(macos(10.4), ios(9.0));
+                              options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_4, 9_0);
 
-- (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer API_AVAILABLE(macos(10.11), ios(5.0));
+- (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer NS_AVAILABLE(10_11, 5_0);
 - (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer
-                              options:(nullable NSDictionary<CIImageOption, id> *)options API_AVAILABLE(macos(10.11), ios(5.0));
+                              options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE(10_11, 5_0);
 
 - (instancetype)initWithColor:(CIColor *)color;
 
@@ -297,86 +297,90 @@
  * 'matrix' appended to it. */
 - (CIImage *)imageByApplyingTransform:(CGAffineTransform)matrix;
 
+// specifying true or false here will override the context's kCIContextHighQualityDownsample setting.
+- (CIImage *)imageByApplyingTransform:(CGAffineTransform)matrix
+                highQualityDownsample:(BOOL)highQualityDownsample NS_AVAILABLE(10_12, 10_0);
+
 /* Returns a new image representing the original image with a transform applied to it based on an orientation value.
  * CGImagePropertyOrientation enum values from 1 to 8 as defined in the TIFF spec are supported.
  * Returns original image if the image is of infinite extent. */
-- (CIImage *)imageByApplyingOrientation:(int)orientation API_AVAILABLE(macos(10.10), ios(8.0));
+- (CIImage *)imageByApplyingOrientation:(int)orientation NS_AVAILABLE(10_10, 8_0);
 
 /* Returns a CGAffineTransform for an orientation value that can be applied to an image.
  * CGImagePropertyOrientation enum values from 1 to 8 as defined in the TIFF spec are supported.
  * Returns CGAffineTransformIdentity if the image is of infinite extent.*/
-- (CGAffineTransform)imageTransformForOrientation:(int)orientation API_AVAILABLE(macos(10.10), ios(8.0));
+- (CGAffineTransform)imageTransformForOrientation:(int)orientation NS_AVAILABLE(10_10, 8_0);
 
 /* Returns a new image representing the original image transformeded for the given CGImagePropertyOrientation */
-- (CIImage *)imageByApplyingCGOrientation:(CGImagePropertyOrientation)orientation API_AVAILABLE(macos(10.13), ios(11.0));
+- (CIImage *)imageByApplyingCGOrientation:(CGImagePropertyOrientation)orientation NS_AVAILABLE(10_13, 11_0);
 
 /* Returns a CGAffineTransform for the CGImagePropertyOrientation value that can be applied to an image.*/
-- (CGAffineTransform)imageTransformForCGOrientation:(CGImagePropertyOrientation)orientation API_AVAILABLE(macos(10.13), ios(11.0));
+- (CGAffineTransform)imageTransformForCGOrientation:(CGImagePropertyOrientation)orientation NS_AVAILABLE(10_13, 11_0);
 
 /* Return a new image formed by compositing the receiver image over 'dest'.
  * This is equivalent to the CISourceOverCompositing filter. */
-- (CIImage *)imageByCompositingOverImage:(CIImage *)dest API_AVAILABLE(macos(10.4), ios(8.0));
+- (CIImage *)imageByCompositingOverImage:(CIImage *)dest NS_AVAILABLE(10_4, 8_0);
 
 /* Return a new image cropped to a rectangle. */
 - (CIImage *)imageByCroppingToRect:(CGRect)rect;
 
 /* Return a new infinite image by replicating the edge pixels of the receiver image. */
-- (CIImage *)imageByClampingToExtent API_AVAILABLE(macos(10.10), ios(8.0));
+- (CIImage *)imageByClampingToExtent NS_AVAILABLE(10_10, 8_0);
 
 /* Return a new infinite image by replicating the edge pixels of a rectangle.
  * This is equivalent to the CICrop filter. */
-- (CIImage *)imageByClampingToRect:(CGRect)rect API_AVAILABLE(macos(10.12), ios(10.0));
+- (CIImage *)imageByClampingToRect:(CGRect)rect NS_AVAILABLE(10_12, 10_0);
 
 /* A convenience method for applying a filter to an image.
  * The method returns outputImage of the filter after setting the
  * filter's inputImage to the method receiver and other parameters
  * from the key/value pairs of 'params'. */
 - (CIImage *)imageByApplyingFilter:(NSString *)filterName
-               withInputParameters:(nullable NSDictionary<NSString *,id> *)params API_AVAILABLE(macos(10.10), ios(8.0));
+               withInputParameters:(nullable NSDictionary<NSString *,id> *)params NS_AVAILABLE(10_10, 8_0);
 
 /* A convenience method for applying a filter to an image.
  * The method returns outputImage of the filter after setting the
  * filter's inputImage to the method receiver and any other parameters
  * from the filter's defaults. */
-- (CIImage *)imageByApplyingFilter:(NSString *)filterName API_AVAILABLE(macos(10.13), ios(11.0));
+- (CIImage *)imageByApplyingFilter:(NSString *)filterName NS_AVAILABLE(10_13, 11_0);
 
 
 /* Return a new image by color matching from the colorSpace to the context's working space.
  * This method will return nil if the CGColorSpace is not kCGColorSpaceModelRGB. */
-- (nullable CIImage *)imageByColorMatchingColorSpaceToWorkingSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.12), ios(10.0));
+- (nullable CIImage *)imageByColorMatchingColorSpaceToWorkingSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by color matching from the context's working space to the colorSpace.
  * This method will return nil if the CGColorSpace is not kCGColorSpaceModelRGB. */
-- (nullable CIImage *)imageByColorMatchingWorkingSpaceToColorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.12), ios(10.0));
+- (nullable CIImage *)imageByColorMatchingWorkingSpaceToColorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by multiplying the receiver's RGB values by its alpha. */
-- (CIImage *)imageByPremultiplyingAlpha API_AVAILABLE(macos(10.12), ios(10.0));
+- (CIImage *)imageByPremultiplyingAlpha NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by dividing the receiver's RGB values by its alpha. */
-- (CIImage *)imageByUnpremultiplyingAlpha API_AVAILABLE(macos(10.12), ios(10.0));
+- (CIImage *)imageByUnpremultiplyingAlpha NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image with alpha set to 1 within the rectangle and 0 outside. */
-- (CIImage *)imageBySettingAlphaOneInExtent:(CGRect)extent API_AVAILABLE(macos(10.12), ios(10.0));
+- (CIImage *)imageBySettingAlphaOneInExtent:(CGRect)extent NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by applying a gaussian blur to the receiver. */
-- (CIImage *)imageByApplyingGaussianBlurWithSigma:(double)sigma API_AVAILABLE(macos(10.12), ios(10.0));
+- (CIImage *)imageByApplyingGaussianBlurWithSigma:(double)sigma NS_AVAILABLE(10_12, 10_0);
 
 /* Return a new image by changing the recevier's properties. */
-- (CIImage *)imageBySettingProperties:(NSDictionary*)properties API_AVAILABLE(macos(10.12), ios(10.0));
+- (CIImage *)imageBySettingProperties:(NSDictionary*)properties NS_AVAILABLE(10_12, 10_0);
 
 /* Returns a new image by changing the receiver's sample mode to bilinear interpolation. */
-- (CIImage *)imageBySamplingLinear API_AVAILABLE(macos(10.13), ios(11.0));
+- (CIImage *)imageBySamplingLinear NS_AVAILABLE(10_13, 11_0);
 
 /* Returns a new image by changing the receiver's sample mode to nearest neighbor. */
-- (CIImage *)imageBySamplingNearest API_AVAILABLE(macos(10.13), ios(11.0));
+- (CIImage *)imageBySamplingNearest NS_AVAILABLE(10_13, 11_0);
 
 /* Returns a new image that inserts a intermediate that is cacheable
  * according to the CIContext's kCIContextCacheIntermediates option.  */
-- (CIImage *)imageByInsertingIntermediate API_AVAILABLE(macos(10.14), ios(12.0));
+- (CIImage *)imageByInsertingIntermediate NS_AVAILABLE(10_14, 12_0);
 
 /* Returns a new image that inserts a intermediate that is cacheable
  * independent of the CIContext's kCIContextCacheIntermediates option.  */
-- (CIImage *)imageByInsertingIntermediate:(BOOL)cache API_AVAILABLE(macos(10.14), ios(12.0));
+- (CIImage *)imageByInsertingIntermediate:(BOOL)cache NS_AVAILABLE(10_14, 12_0);
 
 /* Return a rect the defines the bounds of non-(0,0,0,0) pixels */
 @property (NS_NONATOMIC_IOSONLY, readonly) CGRect extent;
@@ -384,32 +388,32 @@
 /* Returns the metadata properties of an image. If the image is the
  * output of one or more CIFilters, then the metadata of the root inputImage
  * will be returned. See also kCIImageProperties. */
-@property (atomic, readonly) NSDictionary<NSString *,id> *properties API_AVAILABLE(macos(10.8), ios(5.0));
+@property (atomic, readonly) NSDictionary<NSString *,id> *properties NS_AVAILABLE(10_8, 5_0);
 
 /* Return the Domain of Definition of the image. */
 @property (atomic, readonly) CIFilterShape *definition NS_AVAILABLE_MAC(10_4);
 
 /* Returns the URL of the image when the image was created using the imageWithContentsOfURL APIs.
  * This method will return nil, if the URL cannot be determined. */
-@property (atomic, readonly, nullable) NSURL *url API_AVAILABLE(macos(10.4), ios(9.0));
+@property (atomic, readonly, nullable) NSURL *url NS_AVAILABLE(10_4, 9_0);
 
 /* Returns if possible the color space of the image it was defined in.
  * This method will return nil, if the color space cannot be determined. */
-@property (atomic, readonly, nullable) CGColorSpaceRef colorSpace API_AVAILABLE(macos(10.4), ios(9.0)) CF_RETURNS_NOT_RETAINED;
+@property (atomic, readonly, nullable) CGColorSpaceRef colorSpace NS_AVAILABLE(10_4, 9_0) CF_RETURNS_NOT_RETAINED;
 
 /* Returns a CVPixelBufferRef if the CIImage was created with [CIImage imageWithCVPixelBuffer] and no options.
  * Otherwise this property will be nil and calling [CIContext render:toCVPixelBuffer:] is recommended.
  * Modifying the contents of this pixelBuffer will cause the CIImage to render with undefined results. */
-@property (nonatomic, readonly, nullable) CVPixelBufferRef pixelBuffer API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, readonly, nullable) CVPixelBufferRef pixelBuffer NS_AVAILABLE(10_12, 10_0);
 
 /* Returns a CGImageRef if the CIImage was created with [CIImage imageWithCGImage] or [CIImage imageWithContentsOfURL] and no options.
  * Otherwise this property will be nil and calling [CIContext createCGImage:fromRect:] is recommended. */
-@property (nonatomic, readonly, nullable) CGImageRef CGImage API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, readonly, nullable) CGImageRef CGImage NS_AVAILABLE(10_12,10_0);
 
 /* Returns the rectangle of 'image' that is required to render the
  * rectangle 'rect' of the receiver.  This may return a null rect. */
 - (CGRect)regionOfInterestForImage:(CIImage *)image
-                            inRect:(CGRect)rect API_AVAILABLE(macos(10.11), ios(6.0));
+                            inRect:(CGRect)rect NS_AVAILABLE(10_11, 6_0);
 
 @end
 
@@ -427,28 +431,28 @@
 /* If CFBoolean value is false then dont attempt to apply enhancement filters.
  * If not specified, the option is assumed to be present and true.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustEnhance API_AVAILABLE(macos(10.8), ios(5.0));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustEnhance NS_AVAILABLE(10_8, 5_0);
 
 /* If CFBoolean value is false then dont attempt to apply red eye filter.
  * If not specified, the option is assumed to be present and true.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustRedEye API_AVAILABLE(macos(10.8), ios(5.0));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustRedEye NS_AVAILABLE(10_8, 5_0);
 
 /* If value is an array of detected CIFeatures, then use these features
  * to determine the AutoAdjustEnhance and or AutoAdjustRedEye filters.
  * If not specified, receiver will call CIDetector.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustFeatures API_AVAILABLE(macos(10.8), ios(5.0));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustFeatures NS_AVAILABLE(10_8, 5_0);
 
 /* If CFBoolean value is false then don't attempt to apply crop filter.
  * If not specified, the option is assumed to be present and false.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustCrop API_AVAILABLE(macos(10.10), ios(8.0));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustCrop NS_AVAILABLE(10_10, 8_0);
 
 /* If CFBoolean value is false then don't attempt to apply auto-level.
  * If not specified, the option is assumed to be present and false.
  */
-CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustLevel API_AVAILABLE(macos(10.10), ios(8.0));
+CORE_IMAGE_EXPORT CIImageAutoAdjustmentOption const kCIImageAutoAdjustLevel NS_AVAILABLE(10_10, 8_0);
 
 
 /* Return an array of filters to apply to an image to improve its
@@ -460,9 +464,9 @@
  * based on that orientation but any coordinates in the returned filters will
  * still be based on those of the sender image.
  */
-- (NSArray<CIFilter *> *)autoAdjustmentFilters API_AVAILABLE(macos(10.8), ios(5.0));
+- (NSArray<CIFilter *> *)autoAdjustmentFilters NS_AVAILABLE(10_8, 5_0);
 - (NSArray<CIFilter *> *)autoAdjustmentFiltersWithOptions:(nullable NSDictionary<CIImageAutoAdjustmentOption, id> *)options
-    API_AVAILABLE(macos(10.8), ios(5.0));
+    NS_AVAILABLE(10_8, 5_0);
 
 @end
 
@@ -470,17 +474,17 @@
 
 /* Returns a AVDepthData if the CIImage was created with [CIImage imageWithData] or [CIImage imageWithContentsOfURL] and.
  * one the options kCIImageAuxiliaryDepth or kCIImageAuxiliaryDisparity. */
-@property (nonatomic, readonly, nullable) AVDepthData *depthData API_AVAILABLE(macos(10.13), ios(11.0));
+@property (nonatomic, readonly, nullable) AVDepthData *depthData NS_AVAILABLE(10_13,11_0);
 
 -(nullable instancetype) initWithDepthData:(AVDepthData *)data
-                                   options:(nullable NSDictionary<NSString *,id> *)options API_AVAILABLE(macos(10.13), ios(11.0));
+                                   options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_13, 11_0);
 
--(nullable instancetype)initWithDepthData:(AVDepthData *)data API_AVAILABLE(macos(10.13), ios(11.0));
+-(nullable instancetype)initWithDepthData:(AVDepthData *)data NS_AVAILABLE(10_13, 11_0);
 
 +(nullable instancetype)imageWithDepthData:(AVDepthData *)data
-                                   options:(nullable NSDictionary<NSString *,id> *)options API_AVAILABLE(macos(10.13), ios(11.0));
+                                   options:(nullable NSDictionary<NSString *,id> *)options NS_AVAILABLE(10_13, 11_0);
 
-+(nullable instancetype)imageWithDepthData:(AVDepthData *)data API_AVAILABLE(macos(10.13), ios(11.0));
++(nullable instancetype)imageWithDepthData:(AVDepthData *)data NS_AVAILABLE(10_13, 11_0);
 
 @end
 
@@ -489,17 +493,17 @@
 
 /* Returns a AVPortraitEffectsMatte if the CIImage was created with [CIImage imageWithData] or [CIImage imageWithContentsOfURL] and.
  * one the options kCIImageAuxiliaryPortraitEffectsMatte. */
-@property (nonatomic, readonly, nullable) AVPortraitEffectsMatte *portraitEffectsMatte API_AVAILABLE(macos(10.14), ios(12.0));
+@property (nonatomic, readonly, nullable) AVPortraitEffectsMatte *portraitEffectsMatte NS_AVAILABLE(10_14,12_0);
 
 -(nullable instancetype) initWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte
-                                             options:(nullable NSDictionary<CIImageOption,id> *)options API_AVAILABLE(macos(10.14), ios(12.0));
+                                             options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_14, 12_0);
 
--(nullable instancetype)initWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte API_AVAILABLE(macos(10.13), ios(11.0));
+-(nullable instancetype)initWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte NS_AVAILABLE(10_13, 11_0);
 
 +(nullable instancetype)imageWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte
-                                            options:(nullable NSDictionary<CIImageOption,id> *)options API_AVAILABLE(macos(10.14), ios(12.0));
+                                            options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_14, 12_0);
 
-+(nullable instancetype)imageWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte API_AVAILABLE(macos(10.14), ios(12.0));
++(nullable instancetype)imageWithPortaitEffectsMatte:(AVPortraitEffectsMatte *)matte NS_AVAILABLE(10_14, 12_0);
 
 @end
 
@@ -507,17 +511,17 @@
 
 /* Returns a AVSemanticSegmentationMatte if the CIImage was created with [CIImage imageWithData] or [CIImage imageWithContentsOfURL] and.
  * one the options like kCIImageAuxiliarySemanticSegmentationSkinMatte. */
-@property (nonatomic, readonly, nullable) AVSemanticSegmentationMatte *semanticSegmentationMatte API_AVAILABLE(macos(10.15), ios(13.0));
+@property (nonatomic, readonly, nullable) AVSemanticSegmentationMatte *semanticSegmentationMatte NS_AVAILABLE(10_15, 13_0);
 
 -(nullable instancetype)initWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte
-                                                  options:(nullable NSDictionary<CIImageOption,id> *)options API_AVAILABLE(macos(10.15), ios(13.0));
+                                                  options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_15, 13_0);
 
--(nullable instancetype)initWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte API_AVAILABLE(macos(10.15), ios(13.0));
+-(nullable instancetype)initWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte NS_AVAILABLE(10_15, 13_0);
 
 +(nullable instancetype)imageWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte
-                                                   options:(nullable NSDictionary<CIImageOption,id> *)options API_AVAILABLE(macos(10.15), ios(13.0));
+                                                   options:(nullable NSDictionary<CIImageOption,id> *)options NS_AVAILABLE(10_15, 13_0);
 
-+(nullable instancetype)imageWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte API_AVAILABLE(macos(10.15), ios(13.0));
++(nullable instancetype)imageWithSemanticSegmentationMatte:(AVSemanticSegmentationMatte *)matte NS_AVAILABLE(10_15, 13_0);
 
 
 @end
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIImageAccumulator.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageAccumulator.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIImageAccumulator.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageAccumulator.h	2019-06-28 06:30:57.000000000 -0400
@@ -26,7 +26,7 @@
 + (nullable instancetype)imageAccumulatorWithExtent:(CGRect)extent
                                              format:(CIFormat)format
                                          colorSpace:(CGColorSpaceRef)colorSpace
-API_AVAILABLE(macos(10.7), ios(9.0));
+NS_AVAILABLE(10_7, 9_0);
 
 - (nullable instancetype)initWithExtent:(CGRect)extent
                                  format:(CIFormat)format;
@@ -34,7 +34,7 @@
 - (nullable instancetype)initWithExtent:(CGRect)extent
                                  format:(CIFormat)format
                              colorSpace:(CGColorSpaceRef)colorSpace
-API_AVAILABLE(macos(10.7), ios(9.0));
+NS_AVAILABLE(10_7, 9_0);
 
 /* Return the extent of the accumulator. */
 @property (readonly) CGRect extent;
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIImageProcessor.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIImageProcessor.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h	2019-06-28 09:41:01.000000000 -0400
@@ -95,9 +95,9 @@
 // If not overridden, false is returned.
 //
 #if __has_feature(objc_class_property)
-@property (class, readonly) bool outputIsOpaque API_AVAILABLE(macos(10.13), ios(11.0));
+@property (class, readonly) bool outputIsOpaque NS_AVAILABLE(10_13, 11_0);
 #else
-+ (bool)outputIsOpaque API_AVAILABLE(macos(10.13), ios(11.0));
++ (bool)outputIsOpaque NS_AVAILABLE(10_13, 11_0);
 #endif
 
 // Override this class property to return false if you want your processor to be given
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIImageProvider.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProvider.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIImageProvider.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProvider.h	2019-06-28 06:30:57.000000000 -0400
@@ -22,7 +22,7 @@
 							 format:(CIFormat)f
 						 colorSpace:(nullable CGColorSpaceRef)cs
                             options:(nullable NSDictionary<CIImageOption,id> *)options
-    API_AVAILABLE(macos(10.4), ios(9.0));
+    NS_AVAILABLE(10_4, 9_0);
 
 - (instancetype)initWithImageProvider:(id)p
                                  size:(size_t)width
@@ -30,7 +30,7 @@
                                format:(CIFormat)f
                            colorSpace:(nullable CGColorSpaceRef)cs
                               options:(nullable NSDictionary<CIImageOption,id> *)options
-    API_AVAILABLE(macos(10.4), ios(9.0));
+    NS_AVAILABLE(10_4, 9_0);
 
 @end
 
@@ -74,11 +74,11 @@
  *
  *   NSNull, then provideImageData: can be called for any possible origin and size.
  */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageProviderTileSize API_AVAILABLE(macos(10.4), ios(9.0));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageProviderTileSize NS_AVAILABLE(10_4, 9_0);
 
 /* The object passed when the provideImageData: method is called.
  * It is retained until the image is deallocated.
  */
-CORE_IMAGE_EXPORT CIImageOption const kCIImageProviderUserInfo API_AVAILABLE(macos(10.4), ios(9.0));
+CORE_IMAGE_EXPORT CIImageOption const kCIImageProviderUserInfo NS_AVAILABLE(10_4, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIKernel.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIKernel.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2019-06-28 09:39:02.000000000 -0400
@@ -69,15 +69,15 @@
  */
 + (nullable instancetype)kernelWithFunctionName:(NSString *)name
                            fromMetalLibraryData:(NSData *)data
-                                          error:(NSError **)error API_AVAILABLE(macos(10.13), ios(11.0));
+                                          error:(NSError **)error NS_AVAILABLE(10_13, 11_0);
 
 + (nullable instancetype)kernelWithFunctionName:(NSString *)name
                            fromMetalLibraryData:(NSData *)data
                               outputPixelFormat:(CIFormat)format
-                                          error:(NSError **)error API_AVAILABLE(macos(10.13), ios(11.0));
+                                          error:(NSError **)error NS_AVAILABLE(10_13, 11_0);
 
 /* The name of the kernel. */
-@property (atomic, readonly) NSString *name  API_AVAILABLE(macos(10.4), ios(8.0));
+@property (atomic, readonly) NSString *name  NS_AVAILABLE(10_4, 8_0);
 
 /* Sets the selector used by Core Image to ask what rectangles of a kernel's input images
  * are needed to produce a desired rectangle of the kernel's output image.
@@ -97,7 +97,7 @@
  * The method should return the rectangle of the index'th input image that is needed to produce destRect.
  * Returning CGRectNull indicates that the index'th input image is not needed to produce destRect.
  */
-- (void)setROISelector:(SEL)method  API_AVAILABLE(macos(10.4), ios(9.0));
+- (void)setROISelector:(SEL)method  NS_AVAILABLE(10_4, 9_0);
 
 /* Apply the receiver CIKernel to produce a new CIImage object.
  *
@@ -114,7 +114,7 @@
  */
 - (nullable CIImage *)applyWithExtent:(CGRect)extent
                           roiCallback:(CIKernelROICallback)callback
-                            arguments:(nullable NSArray<id> *)args  API_AVAILABLE(macos(10.11), ios(8.0));
+                            arguments:(nullable NSArray<id> *)args  NS_AVAILABLE(10_11, 8_0);
 @end
 
 
@@ -248,7 +248,7 @@
  */
 - (nullable CIImage *)applyWithForeground:(CIImage*)foreground
                                background:(CIImage*)background
-                               colorSpace:(CGColorSpaceRef)colorSpace API_AVAILABLE(macos(10.15), ios(13.0));
+                               colorSpace:(CGColorSpaceRef)colorSpace NS_AVAILABLE(10_15, 13_0);
 
 @end
 
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIRAWFilter.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRAWFilter.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIRAWFilter.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRAWFilter.h	2019-06-24 22:49:17.000000000 -0400
@@ -20,32 +20,32 @@
 @interface CIFilter (CIRAWFilter)
 
 /** Returns a CIFilter that will in turn return a properly processed CIImage as "outputImage". */
-+ (CIFilter *)filterWithImageURL:(NSURL *)url options:(NSDictionary<CIRAWFilterOption, id> *)options API_AVAILABLE(macos(10.5), ios(10.0));
++ (CIFilter *)filterWithImageURL:(NSURL *)url options:(NSDictionary<CIRAWFilterOption, id> *)options NS_AVAILABLE(10_5, 10_0);
 
 /** Returns a CIFilter that will in turn return a properly processed CIImage as "outputImage".
 
  Note that when using this initializer, you should pass in a source type identifier hint (kCGImageSourceTypeIdentifierHint) key/value pair in order to help the decoder determine the file type, as otherwise confusion and incorrect results are possible. */
-+ (CIFilter *)filterWithImageData:(NSData *)data options:(NSDictionary<CIRAWFilterOption, id> *)options API_AVAILABLE(macos(10.5), ios(10.0));
++ (CIFilter *)filterWithImageData:(NSData *)data options:(NSDictionary<CIRAWFilterOption, id> *)options NS_AVAILABLE(10_5, 10_0);
 
 /** Returns a CIFilter that will in turn return a properly processed CIImage as "outputImage".
  
  Note that when using this initializer, you should pass in a CVPixelBufferRef with one of the following Raw pixel format types
     kCVPixelFormatType_14Bayer_GRBG, kCVPixelFormatType_14Bayer_RGGB, kCVPixelFormatType_14Bayer_BGGR, kCVPixelFormatType_14Bayer_GBRG
  as well as the root properties attachment from the CMSampleBufferRef. */
-+ (CIFilter *)filterWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer properties:(NSDictionary *)properties options:(NSDictionary<CIRAWFilterOption, id> *)options API_AVAILABLE(macos(10.12), ios(10.0));
++ (CIFilter *)filterWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer properties:(NSDictionary *)properties options:(NSDictionary<CIRAWFilterOption, id> *)options NS_AVAILABLE(10_12, 10_0);
 
 /** Returns a NSArray containing the names of all supported RAW cameras. */
-+ (NSArray<NSString*> *) supportedRawCameraModels API_AVAILABLE(macos(10.15), ios(13.0));
++ (NSArray<NSString*> *) supportedRawCameraModels NS_AVAILABLE(10_15,13_0);
 
 /** NSNumber (BOOL) : Setting Draft Mode to YES can improve image decoding speed without minimal loss of quality.
     The default value is NO. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputAllowDraftModeKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputAllowDraftModeKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSString: Version string representing the decoder version to be used. A newly initialized object defaults to the newest available decoder version for the given image type. User can request an alternative, older version in order to maintain compatibility with older releases. Must be one of kCISupportedDecoderVersions (below), otherwise a nil output image will be generated. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDecoderVersionKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDecoderVersionKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSArray : Array of all supported decoder versions for the given image type, sorted in increasingly newer order. Each entry is a NSString. All entries would represent a valid version identifier to be passed in for kCIInputDecoderVersion. This value can be only read; setting this value will raise an exception.*/
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCISupportedDecoderVersionsKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCISupportedDecoderVersionsKey NS_AVAILABLE(10_5, 10_0);
 
 
 
@@ -54,95 +54,99 @@
 
 /** NSNumber (float) : A value controlling the amount of baseline exposure applied to the image.
  A value of 0 indicates no baseline exposure, i.e. linear response. Default varies from with camera settings. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBaselineExposureKey API_AVAILABLE(macos(10.12), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBaselineExposureKey NS_AVAILABLE(10_12, 10_0);
 
 /** NSNumber (float) : A value in the range of 0...1, controlling the amount of boost applied to the image.
     A value of 0 indicates no boost, i.e. linear response. Default is 1, full boost. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The amount to boost the shadow areas of the image. Can be used to lighten details in shadows. 
     Has no effect if the image used for initialization was not RAW. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostShadowAmountKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputBoostShadowAmountKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (BOOL) : Setting DisableGamutMap to YES disables gamut mapping.
     The default value is NO. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDisableGamutMapKey API_AVAILABLE(macos(10.12), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputDisableGamutMapKey NS_AVAILABLE(10_12, 10_0);
 
 /** NSNumber (float): The X value of the chromaticity. You can always query this value and you'll get the current X value for neutral X,Y. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityXKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityXKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float): The Y value of the chromaticity. You can always query this value and you'll get the current Y value for neutral X,Y. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityYKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralChromaticityYKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The color temperature to be considered neutral. You can always query this value and you'll get the current value for temperature. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTemperatureKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTemperatureKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The tint to be considered neutral. You can always query this value and you'll get the current value for tint. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTintKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralTintKey NS_AVAILABLE(10_5, 10_0);
 
 /** CIVector : (x, y) location in geometric coordinates of the unrotated output image that should be used as neutral. 
     You can't query this value - it's undefined for reading. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralLocationKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNeutralLocationKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (float) : The desired scale factor at which the image will be eventually drawn. Setting this value can greatly improve the drawing performance. A value of 1 would mean identity, values smaller than 1 will result in a smaller output image. Changing the Scale Factor with enabled Draft Mode may also improve performance. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputScaleFactorKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputScaleFactorKey NS_AVAILABLE(10_5, 10_0);
 
 
 
 
 /** NSNumber (BOOL) : Normally, an image is loaded in its proper orientation, given the associated metadata gives an indication about the orientation. For special purposes it may be useful to load the image in its physical orientation. The exact meaning of this is dependent on the image in question. The default value is NO. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputIgnoreImageOrientationKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputIgnoreImageOrientationKey NS_AVAILABLE(10_5, 10_0);
 
 
 /** NSNumber (int) : Overriding this value allows the user to change the orientation of the image. The valid values are in range 1...8 and follow the EXIF specification. Changing this value makes for instance rotation in 90-degree increments easy. The value is disregarded when the kCIInputIgnoreImageOrientationKey flag is set.
  */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputImageOrientationKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputImageOrientationKey NS_AVAILABLE(10_5, 10_0);
 
 
 
 /** NSNumber (BOOL) : Determines if the default sharpening should be on. default = YES. Has no effect if the image used for initialization was not RAW. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableSharpeningKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableSharpeningKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (BOOL) : Determines if progressive chromatic noise tracking (based on ISO and exposure time) should be used. default = YES. Has no effect if the image used for initialization was not RAW. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableChromaticNoiseTrackingKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableChromaticNoiseTrackingKey NS_AVAILABLE(10_5, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionAmountKey API_AVAILABLE(macos(10.7), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionAmountKey NS_AVAILABLE(10_7, 10_0);
 
 /** NSNumber (double) : The amount of moire reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputMoireAmountKey API_AVAILABLE(macos(10.13), ios(11.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputMoireAmountKey NS_AVAILABLE(10_13, 11_0);
 
 /** NSNumber (BOOL) : Determines if the default vendor lens correction be on. default = YES if raw image used for initialization contains lens distortion parameters. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableVendorLensCorrectionKey API_AVAILABLE(macos(10.10), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputEnableVendorLensCorrectionKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of luminance noise reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLuminanceNoiseReductionAmountKey API_AVAILABLE(macos(10.10), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLuminanceNoiseReductionAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of color noise reduction applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputColorNoiseReductionAmountKey API_AVAILABLE(macos(10.10), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputColorNoiseReductionAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction sharpness applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionSharpnessAmountKey API_AVAILABLE(macos(10.10), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionSharpnessAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction contrast applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionContrastAmountKey API_AVAILABLE(macos(10.10), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionContrastAmountKey NS_AVAILABLE(10_10, 10_0);
 
 /** NSNumber (double) : The amount of noise reduction detail applied. Range is 0 to 1. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionDetailAmountKey API_AVAILABLE(macos(10.10), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputNoiseReductionDetailAmountKey NS_AVAILABLE(10_10, 10_0);
+
+
+/** NSNumber (BOOL) : Allows the output to have an Extended Dynamic Range with values greater than 1 possible */
+CORE_IMAGE_EXPORT NSString *const kCIInputEnableEDRModeKey NS_AVAILABLE(10_14, 12_0);
 
 
 
 
 /** CIFilter (id) : CIFilter to be applied to the RAW image while it is in linear space. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLinearSpaceFilter API_AVAILABLE(macos(10.7), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIInputLinearSpaceFilter NS_AVAILABLE(10_7, 10_0);
 
 /** CIVector containing the full native size of the unscaled image. The vector's X value is the width, Y is the height. 
     This is not affected by changing either kCIInputIgnoreImageOrientationKey or kCIInputImageOrientationKey. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIOutputNativeSizeKey API_AVAILABLE(macos(10.5), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIOutputNativeSizeKey NS_AVAILABLE(10_5, 10_0);
 
 /** Read-only NSSet containing a list of keys that affect the output image. 
     Depending on the RAW decoder version (kCIInputDecoderVersionKey) and the input image type, 
     some input keys might have no effect. */
-CORE_IMAGE_EXPORT CIRAWFilterOption const kCIActiveKeys API_AVAILABLE(macos(10.7), ios(10.0));
+CORE_IMAGE_EXPORT CIRAWFilterOption const kCIActiveKeys NS_AVAILABLE(10_7, 10_0);
 
 @end
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIRenderDestination.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIRenderDestination.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2019-06-28 06:33:50.000000000 -0400
@@ -244,14 +244,14 @@
                                     fromRect:(CGRect)fromRect
                                toDestination:(CIRenderDestination*)destination
                                      atPoint:(CGPoint)atPoint
-                                       error:(NSError**)error API_AVAILABLE(macos(10.13), ios(11.0));
+                                       error:(NSError**)error NS_AVAILABLE(10_13, 11_0);
 
 // Renders an image to a destination so that point (0,0) of image.
 // is placed at point (0,0) of the destination.
 //
 - (nullable CIRenderTask*) startTaskToRender:(CIImage*)image
                                toDestination:(CIRenderDestination*)destination
-                                       error:(NSError**)error API_AVAILABLE(macos(10.13), ios(11.0));
+                                       error:(NSError**)error NS_AVAILABLE(10_13, 11_0);
 
 
 // This is an optional call which can be used to "warm up" a CIContext so that
@@ -264,13 +264,13 @@
               fromRect:(CGRect)fromRect
          toDestination:(CIRenderDestination*)destination
                atPoint:(CGPoint)atPoint
-                 error:(NSError**)error API_AVAILABLE(macos(10.13), ios(11.0));
+                 error:(NSError**)error NS_AVAILABLE(10_13, 11_0);
 
 // Fill the entire destination with black (0,0,0,1) if its alphaMode is None
 // or clear (0,0,0,0) if its alphaMode is Premultiplied or Unpremultiplied.
 //
 - (nullable CIRenderTask*) startTaskToClear:(CIRenderDestination*)destination
-                                      error:(NSError**)error API_AVAILABLE(macos(10.13), ios(11.0));
+                                      error:(NSError**)error NS_AVAILABLE(10_13, 11_0);
 
 @end
 
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CISampler.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CISampler.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CISampler.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CISampler.h	2019-06-28 06:30:57.000000000 -0400
@@ -62,18 +62,18 @@
 
 /* Sampler options. */
 
-CORE_IMAGE_EXPORT NSString *const kCISamplerAffineMatrix API_AVAILABLE(macos(10.4), ios(9.0));
-CORE_IMAGE_EXPORT NSString *const kCISamplerWrapMode API_AVAILABLE(macos(10.4), ios(9.0));
-CORE_IMAGE_EXPORT NSString *const kCISamplerFilterMode API_AVAILABLE(macos(10.4), ios(9.0));
+CORE_IMAGE_EXPORT NSString *const kCISamplerAffineMatrix NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerWrapMode NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerFilterMode NS_AVAILABLE(10_4, 9_0);
 
-CORE_IMAGE_EXPORT NSString *const kCISamplerWrapBlack API_AVAILABLE(macos(10.4), ios(9.0));
-CORE_IMAGE_EXPORT NSString *const kCISamplerWrapClamp API_AVAILABLE(macos(10.4), ios(9.0));
-CORE_IMAGE_EXPORT NSString *const kCISamplerFilterNearest API_AVAILABLE(macos(10.4), ios(9.0));
-CORE_IMAGE_EXPORT NSString *const kCISamplerFilterLinear API_AVAILABLE(macos(10.4), ios(9.0));
+CORE_IMAGE_EXPORT NSString *const kCISamplerWrapBlack NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerWrapClamp NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerFilterNearest NS_AVAILABLE(10_4, 9_0);
+CORE_IMAGE_EXPORT NSString *const kCISamplerFilterLinear NS_AVAILABLE(10_4, 9_0);
 
 /* If used, the value of the kCISamplerColorSpace key be must be an RGB CGColorSpaceRef.
  * Using this option specifies that samples should be converted to this color space before being passed to a kernel. 
  * If not specified, samples will be passed to the kernel in the working color space of the rendering CIContext. */
-CORE_IMAGE_EXPORT NSString *const kCISamplerColorSpace API_AVAILABLE(macos(10.4), ios(9.0));
+CORE_IMAGE_EXPORT NSString *const kCISamplerColorSpace NS_AVAILABLE(10_4, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CIVector.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIVector.h
--- /tmp/1499-6498/CoreImage.framework/Headers/CIVector.h	2019-07-02 15:24:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIVector.h	2019-06-28 06:30:58.000000000 -0400
@@ -32,13 +32,13 @@
 + (instancetype)vectorWithX:(CGFloat)x Y:(CGFloat)y Z:(CGFloat)z W:(CGFloat)w;
 
 /* the CGPoint x and y values are stored in the first X and Y values of the CIVector. */
-+ (instancetype)vectorWithCGPoint:(CGPoint)p API_AVAILABLE(macos(10.9), ios(5.0));
++ (instancetype)vectorWithCGPoint:(CGPoint)p NS_AVAILABLE(10_9, 5_0);
 
 /* the CGRect x, y, width, height values are stored in the first X, Y, Z, W values of the CIVector. */
-+ (instancetype)vectorWithCGRect:(CGRect)r API_AVAILABLE(macos(10.9), ios(5.0));
++ (instancetype)vectorWithCGRect:(CGRect)r NS_AVAILABLE(10_9, 5_0);
 
 /* the CGAffineTransform's six values are stored in the first six values of the CIVector. */
-+ (instancetype)vectorWithCGAffineTransform:(CGAffineTransform)t API_AVAILABLE(macos(10.9), ios(5.0));
++ (instancetype)vectorWithCGAffineTransform:(CGAffineTransform)t NS_AVAILABLE(10_9, 5_0);
 
 + (instancetype)vectorWithString:(NSString *)representation;
 
@@ -50,9 +50,9 @@
 - (instancetype)initWithX:(CGFloat)x Y:(CGFloat)y;
 - (instancetype)initWithX:(CGFloat)x Y:(CGFloat)y Z:(CGFloat)z;
 - (instancetype)initWithX:(CGFloat)x Y:(CGFloat)y Z:(CGFloat)z W:(CGFloat)w;
-- (instancetype)initWithCGPoint:(CGPoint)p API_AVAILABLE(macos(10.9), ios(5.0));
-- (instancetype)initWithCGRect:(CGRect)r API_AVAILABLE(macos(10.9), ios(5.0));
-- (instancetype)initWithCGAffineTransform:(CGAffineTransform)r API_AVAILABLE(macos(10.9), ios(5.0));
+- (instancetype)initWithCGPoint:(CGPoint)p NS_AVAILABLE(10_9, 5_0);
+- (instancetype)initWithCGRect:(CGRect)r NS_AVAILABLE(10_9, 5_0);
+- (instancetype)initWithCGAffineTransform:(CGAffineTransform)r NS_AVAILABLE(10_9, 5_0);
 
 - (instancetype)initWithString:(NSString *)representation;
 
@@ -70,9 +70,9 @@
 @property (readonly) CGFloat Y;
 @property (readonly) CGFloat Z;
 @property (readonly) CGFloat W;
-@property (readonly) CGPoint CGPointValue API_AVAILABLE(macos(10.9), ios(5.0));
-@property (readonly) CGRect CGRectValue API_AVAILABLE(macos(10.9), ios(5.0));
-@property (readonly) CGAffineTransform CGAffineTransformValue API_AVAILABLE(macos(10.9), ios(5.0));
+@property (readonly) CGPoint CGPointValue NS_AVAILABLE(10_9, 5_0);
+@property (readonly) CGRect CGRectValue NS_AVAILABLE(10_9, 5_0);
+@property (readonly) CGAffineTransform CGAffineTransformValue NS_AVAILABLE(10_9, 5_0);
 
 /* Returns a formatted string with the components of the vector.
  * The string is suitable for passing to [CIVector vectorWithString:].
diff -ruN /tmp/1499-6498/CoreImage.framework/Headers/CoreImage.apinotes /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes
--- /tmp/1499-6498/CoreImage.framework/Headers/CoreImage.apinotes	2019-06-08 19:33:23.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2019-06-24 22:48:45.000000000 -0400
@@ -107,6 +107,8 @@
   SwiftName: RGBA14
 - Name: kCIFormatRGB10WideGamut
   SwiftName: RGB10WideGamut
+- Name: kCIFormatARGB10WideGamut
+  SwiftName: ARGB10WideGamut
 - Name: kCIFormatA2RGB10
   SwiftName: A2RGB10
 - Name: kCIFormatA2BGR10
@@ -368,6 +370,9 @@
   - Selector: "imageByApplyingTransform:"
     MethodKind: Instance
     SwiftName: "transformed(by:)"    
+  - Selector: "imageByApplyingTransform:highQualityDownsample:"
+    MethodKind: Instance
+    SwiftName: "transformed(by:highQualityDownsample:)"    
   - Selector: "imageByApplyingOrientation:"
     MethodKind: Instance
     SwiftName: "oriented(forExifOrientation:)"
@@ -712,6 +717,8 @@
     SwiftName: kCIFormatRGBA14
   - Name: kCIFormatRGB10WideGamut
     SwiftName: kCIFormatRGB10WideGamut
+  - Name: kCIFormatARGB10WideGamut
+    SwiftName: kCIFormatARGB10WideGamut
   - Name: kCIFormatA2RGB10
     SwiftName: kCIFormatA2RGB10
   - Name: kCIFormatA2BGR10

```