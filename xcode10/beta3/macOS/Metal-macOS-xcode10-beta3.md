#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/4562

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2018-06-12 02:39:47.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2018-06-26 04:10:28.000000000 -0400
@@ -34,9 +34,6 @@
 } API_AVAILABLE(macos(10.11), ios(8.0));
 
 
-// Forward declare this for source compatibility until drivers are updated.
-@protocol MTLSharedTextureHandle;
-
 API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios)
 @interface MTLSharedTextureHandle : NSObject <NSSecureCoding>
 {

```