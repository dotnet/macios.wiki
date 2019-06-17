#ImageIO.framework

``` diff
diff -ruN /tmp/67513-15552/ImageIO.framework/Headers/CGImageProperties.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h
--- /tmp/67513-15552/ImageIO.framework/Headers/CGImageProperties.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h	2019-06-14 02:38:03.000000000 -0400
@@ -112,6 +112,9 @@
 
 IMAGEIO_EXTERN const CFStringRef kCGImagePropertyProfileName  IMAGEIO_AVAILABLE_STARTING(10.4, 4.0);
 
+/* The value of this key is kCFBooleanTrue if the image is marked as a Memoji sticker */
+IMAGEIO_EXTERN const CFStringRef kCGImagePropertyIsSticker  IMAGEIO_AVAILABLE_STARTING(10.15, 13.0);
+
 /* For HEIF images: the value of this key is kCFBooleanTrue if the image at the given index is the primary image.
  */
 IMAGEIO_EXTERN const CFStringRef kCGImagePropertyPrimaryImage     IMAGEIO_AVAILABLE_STARTING(10.13, 11.0);

```