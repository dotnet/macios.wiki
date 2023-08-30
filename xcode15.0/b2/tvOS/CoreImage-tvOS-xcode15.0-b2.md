#CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/18874

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h
--- /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2023-05-31 03:49:27
+++ /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIFilterBuiltins.h	2023-06-10 01:50:53
@@ -414,6 +414,7 @@
 @end
 @protocol CIPhotoEffect <CIFilter>
   @property (nonatomic, retain, nullable) CIImage *inputImage;
+  @property (nonatomic) bool extrapolate NS_AVAILABLE(14_0, 17_0);
 @end
 @protocol CISepiaTone <CIFilter>
   @property (nonatomic, retain, nullable) CIImage *inputImage;
@@ -661,6 +662,11 @@
 @protocol CIBarcodeGenerator <CIFilter>
   @property (nonatomic, retain) CIBarcodeDescriptor *barcodeDescriptor;
 @end
+@protocol CIBlurredRectangleGenerator <CIFilter>
+  @property (nonatomic) CGRect extent;
+  @property (nonatomic) float sigma;
+  @property (nonatomic, retain) CIColor *color;
+@end
 @protocol CICheckerboardGenerator <CIFilter>
   @property (nonatomic) CGPoint center;
   @property (nonatomic, retain) CIColor *color0;
@@ -1181,6 +1187,7 @@
 + (CIFilter<CIAttributedTextImageGenerator>*) attributedTextImageGeneratorFilter;
 + (CIFilter<CIAztecCodeGenerator>*) aztecCodeGeneratorFilter;
 + (CIFilter<CIBarcodeGenerator>*) barcodeGeneratorFilter;
++ (CIFilter<CIBlurredRectangleGenerator>*) blurredRectangleGeneratorFilter NS_AVAILABLE(14_0, 17_0);
 + (CIFilter<CICheckerboardGenerator>*) checkerboardGeneratorFilter;
 + (CIFilter<CICode128BarcodeGenerator>*) code128BarcodeGeneratorFilter;
 + (CIFilter<CILenticularHaloGenerator>*) lenticularHaloGeneratorFilter;

```
