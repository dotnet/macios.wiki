# CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/9886

``` diff
diff -ruN /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2020-09-09 11:29:55.000000000 -0400
+++ /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2020-09-30 21:19:32.000000000 -0400
@@ -400,6 +400,8 @@
 // The value for kCIImageRepresentationSemanticSegmentationTeethMatteImage should be a monochome CIImage object. */
 CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationSemanticSegmentationTeethMatteImage NS_AVAILABLE(10_15, 13_0);
 
+// The value for kCIImageRepresentationSemanticSegmentationGlassesMatteImage should be a monochome CIImage object. */
+CORE_IMAGE_EXPORT CIImageRepresentationOption const kCIImageRepresentationSemanticSegmentationGlassesMatteImage NS_AVAILABLE(11_0, 14_1);
 
 
 
@@ -530,6 +532,14 @@
                                           orientation:(CGImagePropertyOrientation)orientation
                                               options:(nullable NSDictionary *)options NS_AVAILABLE(10_15,13_0);
 
+- (nullable CIFilter *) depthBlurEffectFilterForImage:(CIImage *)image
+                                       disparityImage:(CIImage *)disparityImage
+                                 portraitEffectsMatte:(nullable CIImage *)portraitEffectsMatte
+                             hairSemanticSegmentation:(nullable CIImage *)hairSemanticSegmentation
+                                         glassesMatte:(nullable CIImage *)glassesMatte
+                                              gainMap:(nullable CIImage *)gainMap
+                                          orientation:(CGImagePropertyOrientation)orientation
+                                              options:(nullable NSDictionary *)options NS_AVAILABLE(11_0,14_1);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h
--- /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2020-09-09 11:31:57.000000000 -0400
+++ /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2020-09-30 21:19:32.000000000 -0400
@@ -87,6 +87,16 @@
  * If [NSNull null] then dont color manage the image. */
 CORE_IMAGE_EXPORT CIImageOption const kCIImageColorSpace;
 
+/* A boolean value specifying whether an image returned by [CIImage with...] should have kernels
+ * applied that will tone map to standard dynamic range (SDR).
+ * The option will only have an effect if the image has a CGColorSpace that is high dynamic range (HDR).
+ * This option can be useful if further usage of an image is not prepared for HDR values.
+ *   If the value for this option is @YES, then the HDR input image will be tone mapped to working space SDR.
+ *   If the value for this option is @NO, then the HDR  input image will be linearized to unclamped working space.
+ *   If this option is not specified, then it will behave as if @NO was specified.
+ */
+CORE_IMAGE_EXPORT CIImageOption const kCIImageToneMapHDRtoSDR NS_AVAILABLE(11_0, 14_1);
+
 /* A boolean value specifying whether the image should sampled using "nearest neighbor" 
  * behavior.  If not specified, the image will be sampled using "linear sampling" */
 CORE_IMAGE_EXPORT CIImageOption const kCIImageNearestSampling NS_AVAILABLE(10_13, 11_0);
@@ -129,6 +139,7 @@
 CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationHairMatte NS_AVAILABLE(10_15, 13_0);
 CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationTeethMatte NS_AVAILABLE(10_15, 13_0);
 
+CORE_IMAGE_EXPORT CIImageOption const kCIImageAuxiliarySemanticSegmentationGlassesMatte NS_AVAILABLE(11_0, 14_1);
 
 
 /* Creates a new image from the contents of 'image'. */
diff -ruN /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes
--- /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2020-09-09 07:19:53.000000000 -0400
+++ /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2020-09-30 18:53:31.000000000 -0400
@@ -139,6 +139,8 @@
   SwiftName: auxiliarySemanticSegmentationHairMatte
 - Name: kCIImageAuxiliarySemanticSegmentationTeethMatte
   SwiftName: auxiliarySemanticSegmentationTeethMatte
+- Name: kCIImageAuxiliarySemanticSegmentationGlassesMatte
+  SwiftName: auxiliarySemanticSegmentationGlassesMatte
 
 # CIImageOptions - Private
 - Name: kCIImageFlipped
@@ -179,6 +181,8 @@
   SwiftName: AVPortraitEffectsMatte
 - Name: kCIImageTextScaleFactor
   SwiftName: textScaleFactor
+- Name: kCIImageAuxiliaryHDRGainMap
+  SwiftName: auxiliaryHDRGainMap
 
 # CIContextOption
 - Name: kCIContextOutputColorSpace

```