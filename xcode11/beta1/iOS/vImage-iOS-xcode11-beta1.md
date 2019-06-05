#vImage.framework

``` diff
diff -ruN /tmp/56682-11169/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h
--- /tmp/56682-11169/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h	2019-06-05 16:01:27.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h	2019-05-31 00:58:43.000000000 -0700
@@ -43,7 +43,7 @@
 #if __has_attribute(nonnull)
 #   define VIMAGE_NON_NULL(...)         __attribute__ ((nonnull(__VA_ARGS__)))
 #else
-#   define VIMAGE_NON_NULL(...)         
+#   define VIMAGE_NON_NULL(...)
 #endif
 
 /*!

```