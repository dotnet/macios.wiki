#CoreML.framework
https://github.com/xamarin/xamarin-macios/pull/6784

``` diff
diff -ruN /tmp/27796-23240/CoreML.framework/Headers/MLParameterKey.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h
--- /tmp/27796-23240/CoreML.framework/Headers/MLParameterKey.h	2019-07-17 15:23:04.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLParameterKey.h	2019-07-11 10:42:10.000000000 -0400
@@ -43,9 +43,6 @@
 // Int64 parameter used to specify the seed to be used if shuffling data between epochs. Adjustable at load-time
 @property (class, readonly, nonatomic) MLParameterKey *seed;
 
-// Bool parameter used to specify whether an update should remove examples (applicable to kNN). Not adjustable in progress
-@property (class, readonly, nonatomic) MLParameterKey *removeExamples;
-
 // cannot construct MLParameterKey without parameters.
 - (instancetype)init NS_UNAVAILABLE;
 

```