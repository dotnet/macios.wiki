#ImageIO.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageSource.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageSource.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageSource.h	2018-06-14 04:59:59.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageSource.h	2018-06-29 10:31:21.000000000 -0400
@@ -100,7 +100,7 @@
 IMAGEIO_EXTERN const CFStringRef kCGImageSourceCreateThumbnailWithTransform  IMAGEIO_AVAILABLE_STARTING(10.4, 4.0);
 
 /* Specifies that, if possible, an image should be returned as scaled down (in height and width) by a specified factor.
- * The resulting image will be smaller and have reduced spacial quality but will otherwise have the same characteristics
+ * The resulting image will be smaller and have reduced spatial quality but will otherwise have the same characteristics
  * as the full size normal image.
  * If the specified scaling factor is not supported, a larger or full size normal image will be returned.
  * Supported file formats are JPEG, HEIF, TIFF, and PNG.

```