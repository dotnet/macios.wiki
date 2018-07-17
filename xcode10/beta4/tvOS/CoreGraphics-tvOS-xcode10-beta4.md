#CoreGraphics.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBitmapContext.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBitmapContext.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBitmapContext.h	2018-06-29 16:30:37.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBitmapContext.h	2018-07-12 11:49:09.000000000 +0200
@@ -24,17 +24,18 @@
 /* Create a bitmap context. The context draws into a bitmap which is `width'
    pixels wide and `height' pixels high. The number of components for each
    pixel is specified by `space', which may also specify a destination color
-   profile. The number of bits for each component of a pixel is specified by
-   `bitsPerComponent'. The number of bytes per pixel is equal to
-   `(bitsPerComponent * number of components + 7)/8'. Each row of the bitmap
-   consists of `bytesPerRow' bytes, which must be at least `width * bytes
-   per pixel' bytes; in addition, `bytesPerRow' must be an integer multiple
-   of the number of bytes per pixel. `data', if non-NULL, points to a block
-   of memory at least `bytesPerRow * height' bytes. If `data' is NULL, the
-   context will allocate the data itself; this data will be freed when the
-   context is deallocated. `bitmapInfo' specifies whether the bitmap should
-   contain an alpha channel and how it's to be generated, along with whether
-   the components are floating-point or integer. If `releaseCallback' is
+   profile. Note that the only legal case when `space' can be NULL is when
+   alpha is specified as kCGImageAlphaOnly. The number of bits for each
+   component of a pixel is specified by `bitsPerComponent'. The number of bytes
+   per pixel is equal to `(bitsPerComponent * number of components + 7)/8'.
+   Each row of the bitmap consists of `bytesPerRow' bytes, which must be at
+   least `width * bytes per pixel' bytes; in addition, `bytesPerRow' must be
+   an integer multiple of the number of bytes per pixel. `data', if non-NULL,
+   points to a block of memory at least `bytesPerRow * height' bytes. If `data'
+   is NULL, the context will allocate the data itself; this data will be freed
+   when the context is deallocated. `bitmapInfo' specifies whether the bitmap
+   should contain an alpha channel and how it's to be generated, along with
+   whether the components are floating-point or integer. If `releaseCallback' is
    non-NULL, it is called when the context is freed with `releaseInfo' and
    `data' as arguments. */
 
@@ -48,17 +49,18 @@
 /* Create a bitmap context. The context draws into a bitmap which is `width'
    pixels wide and `height' pixels high. The number of components for each
    pixel is specified by `space', which may also specify a destination color
-   profile. The number of bits for each component of a pixel is specified by
-   `bitsPerComponent'. The number of bytes per pixel is equal to
-   `(bitsPerComponent * number of components + 7)/8'. Each row of the bitmap
-   consists of `bytesPerRow' bytes, which must be at least `width * bytes
-   per pixel' bytes; in addition, `bytesPerRow' must be an integer multiple
-   of the number of bytes per pixel. `data', if non-NULL, points to a block
-   of memory at least `bytesPerRow * height' bytes. If `data' is NULL, the
-   data for context is allocated automatically and freed when the context is
-   deallocated. `bitmapInfo' specifies whether the bitmap should contain an
-   alpha channel and how it's to be generated, along with whether the
-   components are floating-point or integer. */
+   profile.  Note that the only legal case when `space' can be NULL is when
+   alpha is specified as kCGImageAlphaOnly.The number of bits for each component
+   of a pixel is specified by `bitsPerComponent'. The number of bytes per pixel
+   is equal to `(bitsPerComponent * number of components + 7)/8'. Each row of
+   the bitmap consists of `bytesPerRow' bytes, which must be at least
+   `width * bytes per pixel' bytes; in addition, `bytesPerRow' must be an
+   integer multiple of the number of bytes per pixel. `data', if non-NULL,
+   points to a block of memory at least `bytesPerRow * height' bytes.
+   If `data' is NULL, the data for context is allocated automatically and freed
+   when the context is deallocated. `bitmapInfo' specifies whether the bitmap
+   should contain an alpha channel and how it's to be generated, along with
+   whether the components are floating-point or integer. */
 
 CG_EXTERN CGContextRef __nullable CGBitmapContextCreate(void * __nullable data,
     size_t width, size_t height, size_t bitsPerComponent, size_t bytesPerRow,

```