# CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/9191

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2020-07-01 15:08:43.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2020-07-16 19:36:03.000000000 -0400
@@ -1042,13 +1042,13 @@
 + (CIFilter<CICompositeOperation>*) subtractBlendModeFilter;
 
 // CICategoryColorAdjustment
-+ (CIFilter<CIColorAbsoluteDifference>*) colorAbsoluteDifferenceFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIColorAbsoluteDifference>*) colorAbsoluteDifferenceFilter NS_AVAILABLE(11_0, 14_0);
 + (CIFilter<CIColorClamp>*) colorClampFilter;
 + (CIFilter<CIColorControls>*) colorControlsFilter;
 + (CIFilter<CIColorMatrix>*) colorMatrixFilter;
 + (CIFilter<CIColorPolynomial>*) colorPolynomialFilter;
-+ (CIFilter<CIColorThreshold>*) colorThresholdFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIColorThresholdOtsu>*) colorThresholdOtsuFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIColorThreshold>*) colorThresholdFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIColorThresholdOtsu>*) colorThresholdOtsuFilter NS_AVAILABLE(11_0, 14_0);
 + (CIFilter<CIDepthToDisparity>*) depthToDisparityFilter;
 + (CIFilter<CIDisparityToDepth>*) disparityToDepthFilter;
 + (CIFilter<CIExposureAdjust>*) exposureAdjustFilter;
@@ -1095,23 +1095,23 @@
 + (CIFilter<CIXRay>*) xRayFilter;
 
 // CICategoryDistortionEffect
-+ (CIFilter<CIBumpDistortion>*) bumpDistortionFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIBumpDistortionLinear>*) bumpDistortionLinearFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CICircleSplashDistortion>*) circleSplashDistortionFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CICircularWrap>*) circularWrapFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIDisplacementDistortion>*) displacementDistortionFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIDroste>*) drosteFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIGlassDistortion>*) glassDistortionFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIGlassLozenge>*) glassLozengeFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIHoleDistortion>*) holeDistortionFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CILightTunnel>*) lightTunnelFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CINinePartStretched>*) ninePartStretchedFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CINinePartTiled>*) ninePartTiledFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIPinchDistortion>*) pinchDistortionFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIStretchCrop>*) stretchCropFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CITorusLensDistortion>*) torusLensDistortionFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CITwirlDistortion>*) twirlDistortionFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIVortexDistortion>*) vortexDistortionFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIBumpDistortion>*) bumpDistortionFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIBumpDistortionLinear>*) bumpDistortionLinearFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CICircleSplashDistortion>*) circleSplashDistortionFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CICircularWrap>*) circularWrapFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIDisplacementDistortion>*) displacementDistortionFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIDroste>*) drosteFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIGlassDistortion>*) glassDistortionFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIGlassLozenge>*) glassLozengeFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIHoleDistortion>*) holeDistortionFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CILightTunnel>*) lightTunnelFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CINinePartStretched>*) ninePartStretchedFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CINinePartTiled>*) ninePartTiledFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIPinchDistortion>*) pinchDistortionFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIStretchCrop>*) stretchCropFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CITorusLensDistortion>*) torusLensDistortionFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CITwirlDistortion>*) twirlDistortionFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIVortexDistortion>*) vortexDistortionFilter NS_AVAILABLE(11_0, 14_0);
 
 // CICategoryTileEffect
 + (CIFilter<CIAffineClamp>*) affineClampFilter;
@@ -1196,18 +1196,18 @@
 + (CIFilter<CIZoomBlur>*) zoomBlurFilter;
 
 // CICategoryReduction
-+ (CIFilter<CIAreaAverage>*) areaAverageFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIAreaHistogram>*) areaHistogramFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIAreaMaximum>*) areaMaximumFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIAreaMaximumAlpha>*) areaMaximumAlphaFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIAreaMinimum>*) areaMinimumFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIAreaMinimumAlpha>*) areaMinimumAlphaFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIAreaMinMax>*) areaMinMaxFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIAreaMinMaxRed>*) areaMinMaxRedFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIColumnAverage>*) columnAverageFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIHistogramDisplay>*) histogramDisplayFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIKMeans>*) KMeansFilter NS_AVAILABLE(10_16, 14_0);
-+ (CIFilter<CIRowAverage>*) rowAverageFilter NS_AVAILABLE(10_16, 14_0);
++ (CIFilter<CIAreaAverage>*) areaAverageFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIAreaHistogram>*) areaHistogramFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIAreaMaximum>*) areaMaximumFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIAreaMaximumAlpha>*) areaMaximumAlphaFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIAreaMinimum>*) areaMinimumFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIAreaMinimumAlpha>*) areaMinimumAlphaFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIAreaMinMax>*) areaMinMaxFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIAreaMinMaxRed>*) areaMinMaxRedFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIColumnAverage>*) columnAverageFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIHistogramDisplay>*) histogramDisplayFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIKMeans>*) KMeansFilter NS_AVAILABLE(11_0, 14_0);
++ (CIFilter<CIRowAverage>*) rowAverageFilter NS_AVAILABLE(11_0, 14_0);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2020-06-11 00:12:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2020-07-17 21:42:25.000000000 -0400
@@ -78,7 +78,7 @@
 
 // This method will return an array of strings corresponding to names of all of the kernels
 // contained within the underlying Metal library in the associated NSData.
-+ (NSArray<NSString *> *)kernelNamesFromMetalLibraryData:(NSData *)data NS_AVAILABLE(10_16,14_0);
++ (NSArray<NSString *> *)kernelNamesFromMetalLibraryData:(NSData *)data NS_AVAILABLE(11_0,14_0);
 
 
 /* The name of the kernel. */

```