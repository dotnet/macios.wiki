#CoreML.framework
https://github.com/xamarin/xamarin-macios/pull/6784

``` diff
diff -ruN /tmp/17156-27388/CoreML.framework/Headers/MLParameterKey.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h
--- /tmp/17156-27388/CoreML.framework/Headers/MLParameterKey.h	2019-07-17 15:20:21.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h	2019-07-12 11:20:15.000000000 -0400
@@ -43,9 +43,6 @@
 // Int64 parameter used to specify the seed to be used if shuffling data between epochs. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *seed;
 
-// Bool parameter used to specify whether an update should remove examples (applicable to kNN). Not adjustable in progress
-@property (class, readonly, nonatomic) MLParameterKey *removeExamples;
-
 // cannot construct MLParameterKey without parameters.
 - (instancetype)init NS_UNAVAILABLE;
 

```