# CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/9052

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2020-03-06 13:50:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2020-06-18 10:41:57.000000000 -0400
@@ -73,6 +73,10 @@
  * The default value is @NO which instructs the context to use the highest power/performance device. */
 CORE_IMAGE_EXPORT CIContextOption const kCIContextAllowLowPower NS_AVAILABLE(10_12, 13_0);
 
+/* An NSString specifying a client-provided name for a context.
+ * This name will be used in QuickLook graphs and the output of CI_PRINT_TREE. */
+CORE_IMAGE_EXPORT CIContextOption const kCIContextName NS_AVAILABLE(10_14,12_0);
+
 
 #pragma mark - contextWithCGLContext
 
@@ -397,6 +401,7 @@
 CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationSemanticSegmentationTeethMatteImage NS_AVAILABLE(10_15, 13_0);
 
 
+
 /* Render a CIImage to TIFF data. Image must have a finite non-empty extent. */
 /* The CGColorSpace must be kCGColorSpaceModelRGB or kCGColorSpaceModelMonochrome */
 /* and must match the specified CIFormat. */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2020-05-02 22:37:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2020-06-11 00:12:00.000000000 -0400
@@ -232,6 +232,10 @@
 @end
 
 // CICategoryColorAdjustment
+@protocol CIColorAbsoluteDifference <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *inputImage2;
+@end
 @protocol CIColorClamp <CIFilter>
   @property (nonatomic, retain, nullable) CIImage *inputImage;
   @property (nonatomic, retain) CIVector *minComponents;
@@ -258,6 +262,13 @@
   @property (nonatomic, retain) CIVector *blueCoefficients;
   @property (nonatomic, retain) CIVector *alphaCoefficients;
 @end
+@protocol CIColorThreshold <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float threshold;
+@end
+@protocol CIColorThresholdOtsu <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+@end
 @protocol CIDepthToDisparity <CIFilter>
   @property (nonatomic, retain, nullable) CIImage *inputImage;
 @end
@@ -414,6 +425,114 @@
   @property (nonatomic, retain, nullable) CIImage *inputImage;
 @end
 
+// CICategoryDistortionEffect
+@protocol CIBumpDistortion <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float scale;
+@end
+@protocol CIBumpDistortionLinear <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float angle;
+  @property (nonatomic) float scale;
+@end
+@protocol CICircleSplashDistortion <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+@end
+@protocol CICircularWrap <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float angle;
+@end
+@protocol CIDisplacementDistortion <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *displacementImage;
+  @property (nonatomic) float scale;
+@end
+@protocol CIDroste <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint insetPoint0;
+  @property (nonatomic) CGPoint insetPoint1;
+  @property (nonatomic) float strands;
+  @property (nonatomic) float periodicity;
+  @property (nonatomic) float rotation;
+  @property (nonatomic) float zoom;
+@end
+@protocol CIGlassDistortion <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic, retain, nullable) CIImage *textureImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float scale;
+@end
+@protocol CIGlassLozenge <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint point0;
+  @property (nonatomic) CGPoint point1;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float refraction;
+@end
+@protocol CIHoleDistortion <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+@end
+@protocol CILightTunnel <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float rotation;
+  @property (nonatomic) float radius;
+@end
+@protocol CINinePartStretched <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint breakpoint0;
+  @property (nonatomic) CGPoint breakpoint1;
+  @property (nonatomic) CGPoint growAmount;
+@end
+@protocol CINinePartTiled <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint breakpoint0;
+  @property (nonatomic) CGPoint breakpoint1;
+  @property (nonatomic) CGPoint growAmount;
+  @property (nonatomic) bool flipYTiles;
+@end
+@protocol CIPinchDistortion <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float scale;
+@end
+@protocol CIStretchCrop <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint size;
+  @property (nonatomic) float cropAmount;
+  @property (nonatomic) float centerStretchAmount;
+@end
+@protocol CITorusLensDistortion <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float width;
+  @property (nonatomic) float refraction;
+@end
+@protocol CITwirlDistortion <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float angle;
+@end
+@protocol CIVortexDistortion <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGPoint center;
+  @property (nonatomic) float radius;
+  @property (nonatomic) float angle;
+@end
+
 // CICategoryTileEffect
 @protocol CIAffineClamp <CIFilter>
   @property (nonatomic, retain, nullable) CIImage *inputImage;
@@ -804,6 +923,46 @@
   @property (nonatomic) float amount;
 @end
 
+// CICategoryReduction
+@protocol CIAreaReductionFilter <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) CGRect extent;
+@end
+@protocol CIAreaAverage <CIAreaReductionFilter>
+@end
+@protocol CIAreaHistogram <CIAreaReductionFilter>
+  @property (nonatomic) float scale;
+  @property (nonatomic) NSInteger count;
+@end
+@protocol CIAreaMaximum <CIAreaReductionFilter>
+@end
+@protocol CIAreaMaximumAlpha <CIAreaReductionFilter>
+@end
+@protocol CIAreaMinimum <CIAreaReductionFilter>
+@end
+@protocol CIAreaMinimumAlpha <CIAreaReductionFilter>
+@end
+@protocol CIAreaMinMax <CIAreaReductionFilter>
+@end
+@protocol CIAreaMinMaxRed <CIAreaReductionFilter>
+@end
+@protocol CIColumnAverage <CIAreaReductionFilter>
+@end
+@protocol CIHistogramDisplay <CIFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) float height;
+  @property (nonatomic) float highLimit;
+  @property (nonatomic) float lowLimit;
+@end
+@protocol CIKMeans <CIAreaReductionFilter>
+  @property (nonatomic, retain, nullable) CIImage *inputMeans;
+  @property (nonatomic) NSInteger count;
+  @property (nonatomic) float passes;
+  @property (nonatomic) bool perceptual;
+@end
+@protocol CIRowAverage <CIAreaReductionFilter>
+@end
+
 
 NS_CLASS_AVAILABLE(10_15, 13_0)
 @interface CIFilter (Builtins)
@@ -883,10 +1042,13 @@
 + (CIFilter<CICompositeOperation>*) subtractBlendModeFilter;
 
 // CICategoryColorAdjustment
++ (CIFilter<CIColorAbsoluteDifference>*) colorAbsoluteDifferenceFilter NS_AVAILABLE(10_16, 14_0);
 + (CIFilter<CIColorClamp>*) colorClampFilter;
 + (CIFilter<CIColorControls>*) colorControlsFilter;
 + (CIFilter<CIColorMatrix>*) colorMatrixFilter;
 + (CIFilter<CIColorPolynomial>*) colorPolynomialFilter;
++ (CIFilter<CIColorThreshold>*) colorThresholdFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIColorThresholdOtsu>*) colorThresholdOtsuFilter NS_AVAILABLE(10_16, 14_0);
 + (CIFilter<CIDepthToDisparity>*) depthToDisparityFilter;
 + (CIFilter<CIDisparityToDepth>*) disparityToDepthFilter;
 + (CIFilter<CIExposureAdjust>*) exposureAdjustFilter;
@@ -932,6 +1094,25 @@
 + (CIFilter<CIVignetteEffect>*) vignetteEffectFilter;
 + (CIFilter<CIXRay>*) xRayFilter;
 
+// CICategoryDistortionEffect
++ (CIFilter<CIBumpDistortion>*) bumpDistortionFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIBumpDistortionLinear>*) bumpDistortionLinearFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CICircleSplashDistortion>*) circleSplashDistortionFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CICircularWrap>*) circularWrapFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIDisplacementDistortion>*) displacementDistortionFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIDroste>*) drosteFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIGlassDistortion>*) glassDistortionFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIGlassLozenge>*) glassLozengeFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIHoleDistortion>*) holeDistortionFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CILightTunnel>*) lightTunnelFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CINinePartStretched>*) ninePartStretchedFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CINinePartTiled>*) ninePartTiledFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIPinchDistortion>*) pinchDistortionFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIStretchCrop>*) stretchCropFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CITorusLensDistortion>*) torusLensDistortionFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CITwirlDistortion>*) twirlDistortionFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIVortexDistortion>*) vortexDistortionFilter NS_AVAILABLE(10_16, 14_0);
+
 // CICategoryTileEffect
 + (CIFilter<CIAffineClamp>*) affineClampFilter;
 + (CIFilter<CIAffineTile>*) affineTileFilter;
@@ -1014,6 +1195,20 @@
 + (CIFilter<CINoiseReduction>*) noiseReductionFilter;
 + (CIFilter<CIZoomBlur>*) zoomBlurFilter;
 
+// CICategoryReduction
++ (CIFilter<CIAreaAverage>*) areaAverageFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIAreaHistogram>*) areaHistogramFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIAreaMaximum>*) areaMaximumFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIAreaMaximumAlpha>*) areaMaximumAlphaFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIAreaMinimum>*) areaMinimumFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIAreaMinimumAlpha>*) areaMinimumAlphaFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIAreaMinMax>*) areaMinMaxFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIAreaMinMaxRed>*) areaMinMaxRedFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIColumnAverage>*) columnAverageFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIHistogramDisplay>*) histogramDisplayFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIKMeans>*) KMeansFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIRowAverage>*) rowAverageFilter NS_AVAILABLE(10_16, 14_0);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterGenerator.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterGenerator.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterGenerator.h	2020-02-29 03:21:55.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterGenerator.h	2020-06-18 10:41:58.000000000 -0400
@@ -15,13 +15,13 @@
 
 
 /** The key of the target object that is exported */
-CORE_IMAGE_EXPORT NSString *const kCIFilterGeneratorExportedKey;
+CORE_IMAGE_EXPORT NSString *const kCIFilterGeneratorExportedKey NS_AVAILABLE_MAC(10_5);
 
 /** Target object for the exported key */
-CORE_IMAGE_EXPORT NSString *const kCIFilterGeneratorExportedKeyTargetObject;
+CORE_IMAGE_EXPORT NSString *const kCIFilterGeneratorExportedKeyTargetObject NS_AVAILABLE_MAC(10_5);
 
 /** Name of the key under which it is exported. */
-CORE_IMAGE_EXPORT NSString *const kCIFilterGeneratorExportedKeyName;
+CORE_IMAGE_EXPORT NSString *const kCIFilterGeneratorExportedKeyName NS_AVAILABLE_MAC(10_5);
 
 
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterShape.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterShape.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterShape.h	2020-02-29 03:21:55.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterShape.h	2020-06-11 00:12:00.000000000 -0400
@@ -29,7 +29,7 @@
 /* Create a shape from the result of transforming the shape by 'm'. If
  * 'flag' is false the new shape will contain all pixels in the
  * transformed shape (and possibly some outside the transformed shape).
- * If 'flag' is false the new shape will contain a subset of the pixels
+ * If 'flag' is true the new shape will contain a subset of the pixels
  * in the transformed shape (but none of those outside the transformed
  * shape). */
 - (CIFilterShape *)transformBy:(CGAffineTransform)m interior:(BOOL)flag;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2020-03-06 13:50:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2020-06-11 00:12:00.000000000 -0400
@@ -130,6 +130,7 @@
 CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationTeethMatte NS_AVAILABLE(10_15, 13_0);
 
 
+
 /* Creates a new image from the contents of 'image'. */
 + (CIImage *)imageWithCGImage:(CGImageRef)image;
 + (CIImage *)imageWithCGImage:(CGImageRef)image
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2020-05-02 22:37:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2020-06-11 00:12:00.000000000 -0400
@@ -76,6 +76,11 @@
                               outputPixelFormat:(CIFormat)format
                                           error:(NSError **)error NS_AVAILABLE(10_13, 11_0);
 
+// This method will return an array of strings corresponding to names of all of the kernels
+// contained within the underlying Metal library in the associated NSData.
++ (NSArray<NSString *> *)kernelNamesFromMetalLibraryData:(NSData *)data NS_AVAILABLE(10_16,14_0);
+
+
 /* The name of the kernel. */
 @property (atomic, readonly) NSString *name  NS_AVAILABLE(10_4, 8_0);
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h	2020-02-29 03:21:54.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h	2020-06-11 00:12:00.000000000 -0400
@@ -8,6 +8,9 @@
 
 
 #import <Foundation/Foundation.h>
+
+#if TARGET_OS_OSX
+
 #import <CoreImage/CIPlugInInterface.h>
 #import <CoreImage/CoreImageDefines.h>
 
@@ -48,3 +51,5 @@
 + (void)loadNonExecutablePlugIn:(NSURL *)url NS_AVAILABLE_MAC(10_15);
 
 @end
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugInInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugInInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugInInterface.h	2020-02-29 03:21:55.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugInInterface.h	2020-06-11 00:12:00.000000000 -0400
@@ -6,6 +6,8 @@
  *
  */
 
+#if TARGET_OS_OSX
+
 /*!
     @header CIPlugInInterface
     @abstract   Definition of the plug-in registration protocol
@@ -28,3 +30,5 @@
 - (BOOL)load:(void *)host;
 
 @end
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2020-05-02 22:37:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2020-06-18 10:43:14.000000000 -0400
@@ -78,6 +78,9 @@
 // width, height and pixelFormat of the MTLTexture that will be returned by 'block'
 //
 // An optional MTLCommandBuffer can be specified, with which to use for rendering to the MTLTexture.
+// NOTE: Rendering to a texture initialized with a commandBuffer requires encoding all the commands to render an image into the specified buffer.
+// This may impact system responsiveness and may result in higher memory usage if the image requires many passes to render.
+// To avoid this impact, it is recommended to create a context using [CIContext contextWithMTLCommandQueue:] and create the CIRenderDestination without specifying a buffer.
 //
 // The destination's 'colorspace' property will default a CGColorSpace created with kCGColorSpaceSRGB,
 // kCGColorSpaceExtendedSRGB, or kCGColorSpaceGenericGrayGamma2_2.
@@ -227,8 +230,9 @@
 // MTLTexture-backed CIRenderDestinations are only supported by MTLTexture-backed CIContexts.
 // GLTexture-backed CIRenderDestinations are only supported by GLContext-backed CIContexts.
 //
-// This call will return as soon as all the work for the render is enqueued on the
+// For contexts that are initialized with a command queue, this call will return as soon as all the work for the render is enqueued on the
 // context's device.
+// Otherwise, it will return as soon as all the work is scheduled.
 //
 // In many situations, after issuing a render, the client can use the destination
 // or its backing object without waiting for the enqueued work to complete.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2020-02-22 21:11:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2020-06-18 03:05:59.000000000 -0400
@@ -199,6 +199,8 @@
   SwiftName: priorityRequestLow
 - Name: kCIContextAllowLowPower
   SwiftName: allowLowPower
+- Name: kCIContextName
+  SwiftName: name
 
 # CIContextOption - Private
 - Name: kCIContextDisableSoftwareFallback
@@ -227,8 +229,6 @@
   SwiftName: priorityRequestHigh
 - Name: kCIContextAllowHalfPrecision
   SwiftName: allowHalfPrecision
-- Name: kCIContextName
-  SwiftName: name
 
 # CIImageAutoAdjustmentOption
 - Name: kCIImageAutoAdjustEnhance
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h	2020-02-29 03:21:55.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h	2020-06-11 00:12:00.000000000 -0400
@@ -27,10 +27,8 @@
 #import <CoreImage/CIRAWFilter.h>
 #import <CoreImage/CIRenderDestination.h>
 #import <CoreImage/CIBarcodeDescriptor.h>
-#if !TARGET_OS_IPHONE
 #import <CoreImage/CIFilterGenerator.h>
 #import <CoreImage/CIPlugIn.h>
-#endif
 
 #endif /* __OBJC__ */
 

```