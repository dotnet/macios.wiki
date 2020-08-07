#CoreAudio.framework
https://github.com/xamarin/xamarin-macios/pull/9325

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h	2020-06-09 03:04:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h	2020-07-17 02:24:40.000000000 -0400
@@ -44,8 +44,6 @@
 {
 #endif
 
-#pragma GCC visibility push(hidden)
-
 //==================================================================================================
 #pragma mark    Types
 
@@ -349,8 +347,6 @@
 
 //==================================================================================================
 
-#pragma GCC visibility pop
-
 #if defined(__cplusplus)
 }
 #endif

```