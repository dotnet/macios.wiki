# CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/9052

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2020-03-06 13:50:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2020-06-18 10:41:57.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2020-05-02 22:37:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2020-06-11 00:12:00.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterGenerator.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterGenerator.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterGenerator.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterGenerator.h	2020-06-18 10:41:58.000000000 -0400
@@ -0,0 +1,152 @@
+/* CoreImage - CIFilterGenerator.h
+
+ Copyright (c) 2015 Apple, Inc.
+   All rights reserved. */
+
+#import <CoreImage/CoreImageDefines.h>
+#import <CoreImage/CIFilterConstructor.h>
+
+
+@class NSURL;
+@class NSDictionary;
+@class CIFilter;
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+/** The key of the target object that is exported */
+CORE_IMAGE_EXPORT NSString *const kCIFilterGeneratorExportedKey NS_AVAILABLE_MAC(10_5);
+
+/** Target object for the exported key */
+CORE_IMAGE_EXPORT NSString *const kCIFilterGeneratorExportedKeyTargetObject NS_AVAILABLE_MAC(10_5);
+
+/** Name of the key under which it is exported. */
+CORE_IMAGE_EXPORT NSString *const kCIFilterGeneratorExportedKeyName NS_AVAILABLE_MAC(10_5);
+
+
+
+/** The goal is to CIFilters to be connected and form a single CIFilter for ease of reusability.
+ 
+ The CIFilterGenerator allows developers to create complex effects built out of one or more CIFilter and reuse them without changing code. The resulting CIFilterGenerator can be written into a file for which we introduce a new file type (extension). A CIFilterGenerator can be created from the API or more conveniently through an editor view that we provide.
+ CIFilterGenerator files can be put into the Image Units folders on the system and they will be loaded when the user invokes one of the loadPlugIns methods. They will be registered by their filename or if present by an attribute in its description.
+ */
+NS_CLASS_AVAILABLE_MAC(10_5)
+@interface CIFilterGenerator : NSObject <NSSecureCoding, NSCopying, CIFilterConstructor>
+{
+    @private struct CIFilterGeneratorStruct *_filterGeneratorStruct;
+}
+
+/** This creates an empty CIFilterGenerator in which you connect filters and images. */
++ (CIFilterGenerator *)filterGenerator;
+
+
+/** Create a CIFilterGenerator with the contents of the file.
+ @result   CIFilterGenerator object. If the file could not be read it returns nil.
+*/
++ (nullable CIFilterGenerator *)filterGeneratorWithContentsOfURL:(NSURL *)aURL;
+
+
+/** Initializes a CIFilterGenerator with the contents of the file.
+
+ @result   CIFilterGenerator object. If the file could not be read it returns nil.
+*/
+- (nullable id)initWithContentsOfURL:(NSURL *)aURL;
+
+
+/** Connect two objects into the filter chain.
+
+ This method connects two object in the filter chain. For instance you can connect the outputImage key of a CISepiaTone filter object to the inputImage key of another CIFilter.
+ @param   sourceObject  A CIFilter, CIImage, NSString, or NSURL describing the path to the image
+ @param   sourceKey     For KVC access to the source object. Can be nil which means that the source object will be used directly.
+ @param   targetObject  The object that you link the source object to.
+ @param   targetKey     The key that you assign the source object to.
+*/
+- (void)connectObject:(id)sourceObject
+			  withKey:(nullable NSString *)sourceKey
+			 toObject:(id)targetObject
+			  withKey:(NSString *)targetKey;
+
+
+/** Removes the connection between two objects in the filter chain.
+    
+ Use this method to disconnect two objects that you connected using the connectObject:withKey:toObject:withKey: method.
+ @param      sourceObject A CIFilter or CIImage or an NSString or an NSURL describing the path to the image
+ @param      sourceKey For KVC access to the source object. Can be nil which means that the source object will be used directly.
+ @param      targetObject The object that you linked the source object to.
+ @param      targetKey The key that you assigned the source object to.
+*/
+- (void)disconnectObject:(id)sourceObject
+                 withKey:(NSString *)sourceKey
+                toObject:(id)targetObject
+                 withKey:(NSString *)targetKey;
+
+
+/** This methods allows you to export an input or output key of an object in the filter chain to be available through the inputKeys or outputKeys API when converted into a CIFilter
+ 
+ When you create a CIFilter from the CIFilterGenerator, you might want the client of the filter being able to set some of the paramters of the filter chain. To do so these parameters have to be exported as keys much like the inputKeys and outputKeys of all CIFilters.
+ @param      key The key path that is to be exported from the target object (eg. inputImage)
+ @param      targetObject The object of which the key is to be exported (eg the filter).
+ @param      exportedKeyName The name under which you want the new key to be available. This parameter can be nil in which case the original key name will be used. This name has to be unique. If a key being exported is an inputKey of the filter it will be exported as an input key and the other way around for output keys.
+*/
+- (void)exportKey:(NSString *)key
+       fromObject:(id)targetObject
+         withName:(nullable NSString *)exportedKeyName;
+
+
+/** Removes a key that was exported before using exportKey:fromObject:withName:
+ 
+ Use this method when you want to remove a prior exported key. It will not show up under inputKeys or outputKeys anymore.
+ @param      exportedKeyName Name of the key that was exported.
+*/
+- (void)removeExportedKey:(NSString *)exportedKeyName;
+
+
+/** An array of the exported keys.
+ 
+ Use this method to get an NSArray of all the keys that you have exported using exportKey:fromObject:withName: or that were exported before written to a file from which you read the filter chain.
+ @result     An array of dictionaries that describe the exported key and target object. See CIExportedKey, CIExportedKeyTargetObject and CIExportedKeyName for keys used in the dictionary.
+*/
+@property (readonly, nonatomic) NSDictionary *exportedKeys;
+
+
+/** Set a new dictionary of attributes for an exported key.
+    
+ By default, the exported key inherits the attributes from its original key and target object. Use this method to for instance change the default value or lower the maximum allowed value. 
+ */
+- (void)setAttributes:(NSDictionary *)attributes
+       forExportedKey:(NSString *)key;
+
+
+/** Retrieve or Set the class attributes that will be used to register the filter using the registerFilterName method.
+ Make sure you set the class attributes before using the registerFilterName method.
+ See CIFilter for a description of the classAttributes that are needed to register a filter. 
+*/
+@property (retain, nonatomic) NSDictionary * classAttributes;
+
+
+/** Create a CIFilter object based on this filter chain.
+ 
+ This method creates a CIFilter from the filter chain where the topology of the chain is immutable, meaning that changes to the filter chain will not be reflected in the filter. The filter will have the input and output keys that were exported as described above.
+*/
+- (CIFilter *)filter;
+
+
+/** Register the resulting filter of the chain in the CIFilter repository.
+ 
+ This method allows you to register the filter chain as a named filter in the filter repository. You can then create a CIFilter object from it using the filterWithName: method. Make sure you set the class attributes first - see CIFilter for a description of the classAttributes that are needed to register a filter.
+ When registering Core Image automatically adds the kCIFilterGeneratorCategory to the filters categories. The kCIFilterGeneratorCategory is purely for identification purpose and will not be exposed in the filter browser as a seperate category.
+ 
+ @param      name The name under which the filter will be registered. This name has to be unique. 
+*/
+- (void)registerFilterName:(NSString *)name;
+
+
+/** Write the CIFilterGenerator into a file
+ @result     Returns true when the chain with written our succesfully 
+*/
+- (BOOL)writeToURL:(NSURL *)aURL atomically:(BOOL)flag;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterShape.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterShape.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterShape.h	2020-03-06 13:48:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterShape.h	2020-06-18 10:47:08.000000000 -0400
@@ -29,7 +29,7 @@
 /* Create a shape from the result of transforming the shape by 'm'. If
  * 'flag' is false the new shape will contain all pixels in the
  * transformed shape (and possibly some outside the transformed shape).
- * If 'flag' is false the new shape will contain a subset of the pixels
+ * If 'flag' is true the new shape will contain a subset of the pixels
  * in the transformed shape (but none of those outside the transformed
  * shape). */
 - (CIFilterShape *)transformBy:(CGAffineTransform)m interior:(BOOL)flag;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2020-03-06 13:50:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2020-06-11 00:12:00.000000000 -0400
@@ -130,6 +130,7 @@
 CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationTeethMatte NS_AVAILABLE(10_15, 13_0);
 
 
+
 /* Creates a new image from the contents of 'image'. */
 + (CIImage *)imageWithCGImage:(CGImageRef)image;
 + (CIImage *)imageWithCGImage:(CGImageRef)image
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2020-05-02 22:37:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2020-06-11 00:12:00.000000000 -0400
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
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugIn.h	2020-06-18 10:47:08.000000000 -0400
@@ -0,0 +1,55 @@
+//
+//  CIPlugIn.h
+//
+//
+//  Created on Fri May 14 2004.
+//  Copyright (c) 2004 Apple Computer. All rights reserved.
+//
+
+
+#import <Foundation/Foundation.h>
+
+#if TARGET_OS_OSX
+
+#import <CoreImage/CIPlugInInterface.h>
+#import <CoreImage/CoreImageDefines.h>
+
+
+
+/**
+ The CIPlugIn class is responsible for loading Image Units.
+ 
+ The implementation of the CIPlugIn objects is private.
+ An application can, however, call the 2 public class method to load plug-ins.
+ 
+ Loading executable CIFilter plugins is deprecated starting in macOS 10.15.
+ */
+
+NS_CLASS_AVAILABLE_MAC(10_4)
+@interface CIPlugIn : NSObject {
+    void *_priv[8];
+}
+
+/** This call will scan for plugins with the extension .plugin in
+ 		/Library/Graphics/Image Units
+        ~Library/Graphics/Image Units
+ If called more than once, newly added plug-ins will be loaded but you cannot remove a plug-in and its filters. */
++ (void)loadAllPlugIns NS_DEPRECATED_MAC(10_4, 10_15);
+
+/** Same as loadAllPlugIns does not load filters that contain executable code. */
++ (void)loadNonExecutablePlugIns;
+
+/** Loads a plug-in specified by its URL. */
++ (void)loadPlugIn:(NSURL *)url allowNonExecutable:(BOOL)allowNonExecutable NS_DEPRECATED_MAC(10_4, 10_7);
+
+/** Loads a plug-in specified by its URL.
+ If allowExecutableCode is NO, filters containing executable code will not be loaded. If YES, any kind of filter will be loaded. */
++ (void)loadPlugIn:(NSURL *)url allowExecutableCode:(BOOL)allowExecutableCode NS_DEPRECATED_MAC(10_7, 10_15);
+
+/** Loads a non-executable plug-in specified by its URL.
+ If the filters containing executable code, it will not be loaded. */
++ (void)loadNonExecutablePlugIn:(NSURL *)url NS_AVAILABLE_MAC(10_15);
+
+@end
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugInInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugInInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugInInterface.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIPlugInInterface.h	2020-06-18 10:47:08.000000000 -0400
@@ -0,0 +1,34 @@
+/*
+ *  CIPlugInInterface.h
+ *
+ *
+ *  Copyright (c) 2004 Apple Computer. All rights reserved.
+ *
+ */
+
+#if TARGET_OS_OSX
+
+/*!
+    @header CIPlugInInterface
+    @abstract   Definition of the plug-in registration protocol
+    @discussion The principal class of a CIPlugIn must support the CIPlugInRegistration protocol
+*/
+
+/*!
+    @protocol   CIPlugInRegistration
+    @abstract   This protocol defines the calls made by the host to the CIPlugIn when initializing it
+    @discussion The principal class of a CIPlugIn must support the CIPlugInRegistration protocol
+*/
+@protocol CIPlugInRegistration
+
+/*!
+    @method     load
+    @abstract   the plugin gets a chance to do custom initialization (like registration check ) here
+    @discussion Load gets called once by the host when the first filter from the plug-in gets instantiated. Return of true means that the plugIn successfully initialized
+    @param      host    for future use only
+*/
+- (BOOL)load:(void *)host;
+
+@end
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2020-05-02 22:37:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2020-06-18 10:43:14.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2020-02-22 21:11:19.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2020-06-18 03:05:59.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h	2020-03-06 13:48:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.h	2020-06-18 10:47:08.000000000 -0400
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