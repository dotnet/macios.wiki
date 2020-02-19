#ColorSync.framework

``` diff
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h	2020-01-25 23:31:15.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h	2020-02-09 08:19:30.000000000 -0500
@@ -105,7 +105,7 @@
                                          ColorSyncDataLayout dstLayout, size_t dstBytesPerRow,
                                          const void* src, ColorSyncDataDepth srcDepth,
                                          ColorSyncDataLayout srcLayout, size_t srcBytesPerRow,
-                                         __nullable CFDictionaryRef options) CS_AVAILABLE_BUT_DEPRECATED(10.4, 10.14) CS_UNAVAILABLE_EMBEDDED;
+                                         __nullable CFDictionaryRef options) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   transform         - transform to be used for converting color
     *   width             - width of the image in pixels

```