#CoreGraphics.framework
## Alex

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2017-08-04 22:16:23.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2018-01-10 22:59:23.000000000 -0500
@@ -76,6 +76,20 @@
 # endif /* defined(__LP64__) */
 #endif /* !defined(CG_EXTERN_64) */
 
+/* Definition of `CG_SKYLIGHT_EXTERN_64` */
+
+#if !defined(CG_SKYLIGHT_EXTERN_64)
+# if defined(__LP64__)
+#  define CG_SKYLIGHT_EXTERN_64 CG_EXTERN
+# else /* !defined(__LP64__) */
+#  if defined(CG_BUILDING_CG)
+#    define CG_SKYLIGHT_EXTERN_64 CG_EXTERN
+#  else /* !defined(CG_BUILDING_CG) */
+#    define CG_SKYLIGHT_EXTERN_64 CG_LOCAL
+#  endif /* !defined(CG_BUILDING_CG) */
+# endif /* defined(__LP64__) */
+#endif /* !defined(CG_EXTERN_64) */
+
 /* Definition of `CG_EXTERN_32` */
 
 #if !defined(CG_EXTERN_32)
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2017-10-25 17:09:02.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2018-01-11 10:22:47.000000000 -0500
@@ -32,6 +32,7 @@
 
 typedef CF_ENUM(uint32_t, CGImageByteOrderInfo) {
     kCGImageByteOrderMask     = 0x7000,
+    kCGImageByteOrderDefault  = (0 << 12),
     kCGImageByteOrder16Little = (1 << 12),
     kCGImageByteOrder32Little = (2 << 12),
     kCGImageByteOrder16Big    = (3 << 12),
@@ -45,7 +46,7 @@
     kCGBitmapFloatComponents = (1 << 8),
 
     kCGBitmapByteOrderMask     = kCGImageByteOrderMask,
-    kCGBitmapByteOrderDefault  = (0 << 12),
+    kCGBitmapByteOrderDefault  = kCGImageByteOrderDefault,
     kCGBitmapByteOrder16Little = kCGImageByteOrder16Little,
     kCGBitmapByteOrder32Little = kCGImageByteOrder32Little,
     kCGBitmapByteOrder16Big    = kCGImageByteOrder16Big,

```