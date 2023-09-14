#SensitiveContentAnalysis.framework
https://github.com/xamarin/xamarin-macios/pull/19020

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensitiveContentAnalysis.framework/Headers/SensitiveContentAnalysis.h /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensitiveContentAnalysis.framework/Headers/SensitiveContentAnalysis.h
--- /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensitiveContentAnalysis.framework/Headers/SensitiveContentAnalysis.h	2023-06-23 16:37:26
+++ /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SensitiveContentAnalysis.framework/Headers/SensitiveContentAnalysis.h	2023-07-19 02:04:22
@@ -7,6 +7,6 @@
 
 #import <Foundation/Foundation.h>
 
-#if (!TARGET_OS_TV && !TARGET_OS_XR)
+#if (!TARGET_OS_TV && !TARGET_OS_VISION)
 #import <SensitiveContentAnalysis/SCSensitivityAnalyzer.h>
 #endif // !TARGET_OS_TV

```