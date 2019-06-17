#TVServices.framework

``` diff
diff -ruN /tmp/67513-15552/TVServices.framework/Headers/TVTopShelfItem.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItem.h
--- /tmp/67513-15552/TVServices.framework/Headers/TVTopShelfItem.h	2019-06-17 14:08:02.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfItem.h	2019-06-13 23:50:45.000000000 -0400
@@ -16,13 +16,9 @@
 typedef NS_OPTIONS(NSUInteger, TVTopShelfItemImageTraits)
 {
     /// Variant used when the device is running in 1x.
-    ///
-    /// This trait implies the sRGB color space.
     TVTopShelfItemImageTraitScreenScale1x = 1 << 0,
 
     /// Variant used when the device is running in 2x.
-    ///
-    /// This trait implies the P3 color space.
     TVTopShelfItemImageTraitScreenScale2x = 2 << 0
 } API_AVAILABLE(tvos(13.0)) NS_SWIFT_NAME(TVTopShelfItem.ImageTraits);
 

```