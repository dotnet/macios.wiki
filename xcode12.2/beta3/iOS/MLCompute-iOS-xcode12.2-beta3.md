#MLCompute.framework

``` diff
diff -ruN /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h /Applications/Xcode_12.2.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h
--- /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h	2020-09-24 04:09:19.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h	2020-10-08 11:52:13.000000000 -0400
@@ -12,7 +12,6 @@
 @interface MLCTensorOptimizerDeviceData : NSObject<NSCopying>
 
 + (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init;
 
 @end
 

```