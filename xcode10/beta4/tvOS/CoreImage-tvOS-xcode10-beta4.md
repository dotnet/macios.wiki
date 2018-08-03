#CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/4564

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2018-06-29 18:41:16.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2018-07-12 06:47:06.000000000 +0200
@@ -449,12 +449,19 @@
  *
  * The receiver context is user to render the image in order to get the facial landmarks
  *
- * The 'options' parameter is reserved for future use.
+ * The 'options' parameter is a key value/pair reserved for future use.
  *
  */
 
 - (nullable CIFilter *) depthBlurEffectFilterForImageURL:(NSURL *)url options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
 
+/* This is the same as the method above expect it uses NSData to instantiate the image data
+ * instead of the contents of a NSURL.
+ *
+ */
+
+- (nullable CIFilter *) depthBlurEffectFilterForImageData:(NSData *)data options:(nullable NSDictionary *)options NS_AVAILABLE(10_14,12_0);
+
 
 /* Create and CIFilter instance for 'image' that can be used to apply the CIDepthBlurEffect.
  *
@@ -462,7 +469,10 @@
  *
  * The 'orientation' parameter should be CGImagePropertyOrientation enum value
  * as defined in the TIFF spec.
-*/
+ *
+ * The 'options' parameter is a key value/pair reserved for future use.
+ *
+ */
 
 - (nullable CIFilter *) depthBlurEffectFilterForImage:(CIImage *)image
                                        disparityImage:(CIImage *)disparityImage

```