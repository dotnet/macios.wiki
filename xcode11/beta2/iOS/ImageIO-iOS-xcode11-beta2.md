# ImageIO.framework
https://github.com/xamarin/xamarin-macios/pull/6897

``` diff
diff -ruN /tmp/59035-583/ImageIO.framework/Headers/CGImageProperties.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h
--- /tmp/59035-583/ImageIO.framework/Headers/CGImageProperties.h	2019-06-17 14:06:54.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h	2019-06-14 02:38:03.000000000 -0400
@@ -112,6 +112,9 @@
 
 IMAGEIO_EXTERN const CFStringRef kCGImagePropertyProfileName  IMAGEIO_AVAILABLE_STARTING(10.4, 4.0);
 
+/* The value of this key is kCFBooleanTrue if the image is marked as a Memoji sticker */
+IMAGEIO_EXTERN const CFStringRef kCGImagePropertyIsSticker  IMAGEIO_AVAILABLE_STARTING(10.15, 13.0);
+
 /* For HEIF images: the value of this key is kCFBooleanTrue if the image at the given index is the primary image.
  */
 IMAGEIO_EXTERN const CFStringRef kCGImagePropertyPrimaryImage     IMAGEIO_AVAILABLE_STARTING(10.13, 11.0);

```