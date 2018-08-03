#CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/4564

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2018-06-14 08:50:01.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2018-06-29 12:41:16.000000000 -0400
@@ -443,4 +443,34 @@
 
 @end
 
+@interface CIContext (CIDepthBlurEffect)
+
+/* Create and CIFilter instance for 'image' that can be used to apply the CIDepthBlurEffect.
+ *
+ * The receiver context is user to render the image in order to get the facial landmarks
+ *
+ * The 'options' parameter is reserved for future use.
+ *
+ */
+
+- (nullable CIFilter *) depthBlurEffectFilterForImageURL:(NSURL *)url options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
+
+
+/* Create and CIFilter instance for 'image' that can be used to apply the CIDepthBlurEffect.
+ *
+ * The receiver context is user to render the image in order to get the facial landmarks
+ *
+ * The 'orientation' parameter should be CGImagePropertyOrientation enum value
+ * as defined in the TIFF spec.
+*/
+
+- (nullable CIFilter *) depthBlurEffectFilterForImage:(CIImage *)image
+                                       disparityImage:(CIImage *)disparityImage
+                                 portraitEffectsMatte:(nullable CIImage *)portraitEffectsMatte
+                                          orientation:(CGImagePropertyOrientation)orientation
+                                              options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
+
+@end
+
+
 NS_ASSUME_NONNULL_END

```