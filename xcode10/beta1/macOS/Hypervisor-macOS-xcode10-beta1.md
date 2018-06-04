#Hypervisor.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h	2018-03-05 22:31:17.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h	2018-05-25 17:08:25.000000000 -0700
@@ -162,7 +162,7 @@
 	size_t size) __HV_10_10;
 
 /*!
- * @function   hvvcpu_enable_native_msr
+ * @function   hv_vcpu_enable_native_msr
  * @abstract   Enables an MSR to be used natively by the VM
  * @param      vcpu    vCPU ID
  * @param      msr     ID of the MSR

```