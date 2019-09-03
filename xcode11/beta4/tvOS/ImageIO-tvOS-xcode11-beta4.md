# ImageIO.framework
https://github.com/xamarin/xamarin-macios/pull/6897

``` diff
diff -ruN /tmp/25765-3964/ImageIO.framework/Headers/CGImageProperties.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h
--- /tmp/25765-3964/ImageIO.framework/Headers/CGImageProperties.h	2019-07-17 15:22:44.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h	2019-07-11 10:31:27.000000000 -0400
@@ -112,9 +112,6 @@
 
 IMAGEIO_EXTERN const CFStringRef kCGImagePropertyProfileName  IMAGEIO_AVAILABLE_STARTING(10.4, 4.0);
 
-/* The value of this key is kCFBooleanTrue if the image is marked as a Memoji sticker */
-IMAGEIO_EXTERN const CFStringRef kCGImagePropertyIsSticker  IMAGEIO_AVAILABLE_STARTING(10.15, 13.0);
-
 /* For HEIF images: the value of this key is kCFBooleanTrue if the image at the given index is the primary image.
  */
 IMAGEIO_EXTERN const CFStringRef kCGImagePropertyPrimaryImage     IMAGEIO_AVAILABLE_STARTING(10.13, 11.0);

```