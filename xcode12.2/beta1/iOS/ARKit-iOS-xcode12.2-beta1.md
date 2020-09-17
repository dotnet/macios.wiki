#ARKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeleton.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeleton.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeleton.h	2020-08-21 13:01:31.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeleton.h	2020-09-13 14:54:08.000000000 -0400
@@ -8,7 +8,7 @@
 #import <ARKit/ARSkeletonDefinition.h>
 #import <simd/simd.h>
 #import <Foundation/Foundation.h>
-typedef NSString *VNRecognizedPointKey;
+#import <Vision/Vision.h>
 
 NS_ASSUME_NONNULL_BEGIN
 

```