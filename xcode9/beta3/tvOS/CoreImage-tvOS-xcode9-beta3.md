#CoreImage.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2017-06-11 01:53:26.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImage.h	2017-06-30 00:15:15.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreImage/CoreImageDefines.h>
 #import <CoreVideo/CoreVideo.h>
+#import <ImageIO/ImageIO.h>
 
 #if !TARGET_OS_IPHONE
 #import <IOSurface/IOSurface.h>
@@ -277,19 +278,22 @@
  * 'matrix' appended to it. */
 - (CIImage *)imageByApplyingTransform:(CGAffineTransform)matrix;
 
-/* Returns a new image representing the original image with a transform
- * appied to it based on an orientation value.
- * Orientation values from 1 to 8 as defined in the TIFF spec are supported.
- * See also the CGImagePropertyOrientation type for what the 1 to 8 values do.
+/* Returns a new image representing the original image with a transform applied to it based on an orientation value.
+ * CGImagePropertyOrientation enum values from 1 to 8 as defined in the TIFF spec are supported.
  * Returns original image if the image is of infinite extent. */
 - (CIImage *)imageByApplyingOrientation:(int)orientation NS_AVAILABLE(10_10, 8_0);
 
-/* Returns a CGAffineTransform for an orientation value that can be appied to an image.
- * Orientation values from 1 to 8 as defined in the TIFF spec are supported.
- * See also the CGImagePropertyOrientation type for what the 1 to 8 values do.
+/* Returns a CGAffineTransform for an orientation value that can be applied to an image.
+ * CGImagePropertyOrientation enum values from 1 to 8 as defined in the TIFF spec are supported.
  * Returns CGAffineTransformIdentity if the image is of infinite extent.*/
 - (CGAffineTransform)imageTransformForOrientation:(int)orientation NS_AVAILABLE(10_10, 8_0);
 
+/* Returns a new image representing the original image transformeded for the given CGImagePropertyOrientation */
+- (CIImage *)imageByApplyingCGOrientation:(CGImagePropertyOrientation)orientation NS_AVAILABLE(10_13, 11_0);
+
+/* Returns a CGAffineTransform for the CGImagePropertyOrientation value that can be applied to an image.*/
+- (CGAffineTransform)imageTransformForCGOrientation:(CGImagePropertyOrientation)orientation NS_AVAILABLE(10_13, 11_0);
+
 /* Return a new image formed by compositing the receiver image over 'dest'.
  * This is equivalent to the CISourceOverCompositing filter. */
 - (CIImage *)imageByCompositingOverImage:(CIImage *)dest NS_AVAILABLE(10_4, 8_0);
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2017-06-11 01:43:55.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2017-06-30 00:15:15.000000000 -0400
@@ -225,6 +225,22 @@
 /* The string argument should contain a program with one custom blend kernel. */
 + (nullable instancetype)kernelWithString:(NSString *)string;
 
+/* Apply the receiver CIBlendKernel to produce a new CIImage object
+ * by blending a foreground and background images.
+ *
+ * The 'extent' of the result image will be determined by the reciver and
+ * the extent of the forground and background images.  For most of the
+ * builtin blend kernels (as well as custom blend kernels) the result image
+ * extent will be the union of the forground and background image
+ * extents.
+ */
+- (nullable CIImage *)applyWithForeground:(CIImage*)foreground
+                               background:(CIImage*)background;
+
+@end
+
+@interface CIBlendKernel (BuiltIn)
+
 /* Core Image builtin blend kernels */
 
 /* Component-wise operators */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernelMetalLib.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernelMetalLib.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernelMetalLib.h	2017-06-11 01:53:26.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernelMetalLib.h	2017-06-30 03:48:34.000000000 -0400
@@ -6,6 +6,9 @@
 
 #if __METAL_MACOS__ || __METAL_IOS__
 
+#ifndef CIKERNELMETALLIB_H
+#define CIKERNELMETALLIB_H
+
 #include <metal_stdlib>
 
 namespace coreimage
@@ -100,4 +103,6 @@
 
 namespace ci = coreimage;
 
+#endif /* CIKERNELMETALLIB_H */
+
 #endif /* __METAL_MACOS__ || __METAL_IOS__ */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2017-06-11 01:43:55.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIRenderDestination.h	2017-06-30 00:15:15.000000000 -0400
@@ -129,7 +129,7 @@
 
 // This property will defualt to an appropriate value given
 // the object that the CIRenderDestination was initialized with.
-// This property can be  set to a different value if desired.
+// This property can be set to a different value if desired.
 @property CIRenderDestinationAlphaMode alphaMode;
 
 // The logical coordinate system of a CIRenderDestination is always cartesian:
@@ -167,7 +167,6 @@
 
 // Allow client to specify a CIBlendKernel (e.g. CIBlendKernel.sourceOver)
 // to be used on the destination.
-// Currently the blendKernel cannot be set if 'alphaMode' is unpremultiplied
 @property (nullable, nonatomic, retain) CIBlendKernel* blendKernel;
 
 // If true, then the blendKernel is applied in the destination's colorSpace.
@@ -186,16 +185,16 @@
     void *_priv;
 }
 
+// This property will return how much time a render spent executing kernels.
+@property (readonly) NSTimeInterval kernelExecutionTime;
+
 // This property will return how many passes the render requires.
 // If passCount is 1 than the render can be fully concatinated and no
 // intermediate buffers will be required.
 @property (readonly) NSInteger passCount;
 
-// This property will return how much time a render spent executing kernels.
-@property (readonly) NSTimeInterval kernelExecutionTime;
-
 // This property will return how many pixels a render produced executing kernels.
-@property (readonly) NSInteger kernelPixelsProcessed;
+@property (readonly) NSInteger pixelsProcessed;
 
 @end
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2017-06-11 01:53:26.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2017-06-30 03:48:34.000000000 -0400
@@ -1,7 +1,60 @@
 Name: CoreImage
+Classes:
+
+# CIImage
+
+- Name: CIImage
+  Methods:
+  - Selector: "imageByApplyingTransform:"
+    MethodKind: Instance
+    SwiftName: "transformed(by:)"    
+  - Selector: "imageByApplyingOrientation:"
+    MethodKind: Instance
+    SwiftName: "oriented(forExifOrientation:)"
+  - Selector: "imageTransformForOrientation:"
+    MethodKind: Instance
+    SwiftName: "orientationTransform(forExifOrientation:)"
+  - Selector: "imageByApplyingCGOrientation:"
+    MethodKind: Instance
+    SwiftName: "oriented(_:)"
+  - Selector: "imageTransformForCGOrientation:"
+    MethodKind: Instance
+    SwiftName: "orientationTransform(for:)"
+  - Selector: "imageByCompositingOverImage:"
+    MethodKind: Instance
+    SwiftName: "composited(over:)"
+  - Selector: "imageByCroppingToRect:"
+    MethodKind: Instance
+    SwiftName: "cropped(to:)"
+  - Selector: "imageByClampingToExtent"
+    MethodKind: Instance
+    SwiftName: "clampedToExtent()"
+  - Selector: "imageByClampingToRect:"
+    MethodKind: Instance
+    SwiftName: "clamped(to:)"
+  - Selector: "imageByApplyingFilter:withInputParameters:"
+    MethodKind: Instance
+    SwiftName: "applyingFilter(_:parameters:)"
+    Parameters:
+    - Position: 1
+      Nullability: N
+  - Selector: "imageByApplyingFilter:"
+    MethodKind: Instance
+    SwiftName: "applyingFilter(_:)"
+  - Selector: "imageBySettingAlphaOneInExtent:"
+    MethodKind: Instance
+    SwiftName: "settingAlphaOne(in:)"    
+  - Selector: "imageByApplyingGaussianBlurWithSigma:"
+    MethodKind: Instance
+    SwiftName: "applyingGaussianBlur(sigma:)"
+
 SwiftVersions:
+
 - Version: 3
   Classes:
+
+  # CIColor
+
   - Name: CIColor
     Properties:
     - Name: blackColor
@@ -34,3 +87,41 @@
     - Name: clearColor
       PropertyKind: Class
       SwiftImportAsAccessors: true
+
+  # CIImage
+
+  - Name: CIImage
+    Methods:
+    - Selector: "imageByApplyingTransform:"
+      MethodKind: Instance
+      SwiftName: "applying(_:)"    
+    - Selector: "imageByApplyingOrientation:"
+      MethodKind: Instance
+      SwiftName: "applyingOrientation(_:)"
+    - Selector: "imageTransformForOrientation:"
+      MethodKind: Instance
+      SwiftName: "imageTransform(forOrientation:)"
+    - Selector: "imageByCompositingOverImage:"
+      MethodKind: Instance
+      SwiftName: "compositingOverImage(_:)"
+    - Selector: "imageByCroppingToRect:"
+      MethodKind: Instance
+      SwiftName: "cropping(to:)"
+    - Selector: "imageByClampingToExtent"
+      MethodKind: Instance
+      SwiftName: "clampingToExtent()"
+    - Selector: "imageByClampingToRect:"
+      MethodKind: Instance
+      SwiftName: "clamping(to:)"
+    - Selector: "imageByApplyingFilter:withInputParameters:"
+      MethodKind: Instance
+      SwiftName: "applyingFilter(_:withInputParameters:)"
+      Parameters:
+      - Position: 1
+        Nullability: O
+    - Selector: "imageBySettingAlphaOneInExtent:"
+      MethodKind: Instance
+      SwiftName: "settingAlphaOne(inExtent:)"    
+    - Selector: "imageByApplyingGaussianBlurWithSigma:"
+      MethodKind: Instance
+      SwiftName: "applyingGaussianBlur(withSigma:)"

```