#OpenCL.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_ext.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_ext.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_ext.h	2017-06-10 20:06:44.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_ext.h	2017-06-30 00:12:26.000000000 -0400
@@ -292,6 +292,11 @@
 */
 
 
+/* 64-bit (cl_ulong) IOKit registryID for this device. May be zero for pure software devices. */
+#define CL_DEVICE_REGISTRY_ID_APPLE               0x10000030
+/* cl_bool that reports whether this device is removable or not (eGPU) */
+#define CL_DEVICE_REMOVABLE_APPLE                 0x10000031
+	
 #ifdef __cplusplus
 }
 #endif

```