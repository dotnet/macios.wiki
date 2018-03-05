#ARKit.framework
## Alex

``` diff
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-02-10 22:54:42.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceImage.h	2018-02-25 00:48:54.000000000 -0500
@@ -18,7 +18,7 @@
  A reference image to be detected in the scene.
  */
 API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface ARReferenceImage : NSObject<NSCopying, NSSecureCoding>
+@interface ARReferenceImage : NSObject<NSCopying>
 
 /**
  An optional name used to identify the image.

```