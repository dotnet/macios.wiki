# SpriteKit.framework
https://github.com/xamarin/xamarin-macios/pull/6577

``` diff
diff -ruN /tmp/68177-12107/SpriteKit.framework/Headers/SKAttribute.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAttribute.h
--- /tmp/68177-12107/SpriteKit.framework/Headers/SKAttribute.h	2019-06-05 16:44:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAttribute.h	2019-06-01 13:41:50.000000000 -0700
@@ -11,6 +11,8 @@
 #import <SpriteKit/SpriteKitBase.h>
 #import <simd/simd.h>
 
+extern unsigned short floatToHalfFloat(float f);
+
 NS_ASSUME_NONNULL_BEGIN
 
 typedef NS_ENUM(NSInteger, SKAttributeType) {

```