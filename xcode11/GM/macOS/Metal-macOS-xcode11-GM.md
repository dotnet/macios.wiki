#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/7007

``` diff
diff -ruN /tmp/4000-14591/Metal.framework/Headers/MTLDevice.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /tmp/4000-14591/Metal.framework/Headers/MTLDevice.h	2019-09-10 16:31:36.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-08-30 02:50:17.000000000 -0400
@@ -170,8 +170,8 @@
     MTLGPUFamilyCommon2 = 3002,
     MTLGPUFamilyCommon3 = 3003,
     
-    MTLGPUFamilyiOSMac1 = 4001,
-    MTLGPUFamilyiOSMac2 = 4002,
+    MTLGPUFamilyMacCatalyst1 = 4001,
+    MTLGPUFamilyMacCatalyst2 = 4002,
 } API_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!

```