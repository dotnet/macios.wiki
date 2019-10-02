#Metal.framework

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-08-13 03:26:28.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-09-27 13:39:38.000000000 -0400
@@ -130,8 +130,8 @@
     MTLGPUFamilyCommon2 = 3002,
     MTLGPUFamilyCommon3 = 3003,
     
-    MTLGPUFamilyiOSMac1 = 4001,
-    MTLGPUFamilyiOSMac2 = 4002,
+    MTLGPUFamilyMacCatalyst1 = 4001,
+    MTLGPUFamilyMacCatalyst2 = 4002,
 } API_AVAILABLE(macos(10.15), ios(13.0));
 
 

```