#Hypervisor.framework

``` diff
diff -ruN /tmp/70810-24984/Hypervisor.framework/Headers/hv.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h
--- /tmp/70810-24984/Hypervisor.framework/Headers/hv.h	2019-06-05 16:45:38.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h	2019-05-24 17:58:01.000000000 -0700
@@ -2,7 +2,7 @@
  *  hv.h
  *  Hypervisor Framework
  *
- *  Copyright (c) 2013 Apple Inc. All rights reserved.
+ *  Copyright (c) 2013-2019 Apple Inc. All rights reserved.
  */
 
 #ifndef __HYPERVISOR_HV__
@@ -17,12 +17,22 @@
 #include <Hypervisor/hv_arch_x86.h>
 
 #define __HV_10_10 __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_NA)
+#define __HV_10_15 __OSX_AVAILABLE_STARTING(__MAC_10_15, __IPHONE_NA)
 
 #ifdef __cplusplus
 extern "C" {
 #endif
 
 /*!
+ * @function   hv_capability
+ * @abstract   Enumerate supported hypervisor capabilities
+ * @param      capability  ID of the capability
+ * @result     0 on success or error code
+ */
+extern hv_return_t hv_capability(hv_capability_t capability,
+    uint64_t *value) __HV_10_15;
+
+/*!
  * @function   hv_vm_create
  * @abstract   Creates a VM instance for the current task
  * @param      flags  RESERVED
@@ -38,6 +48,23 @@
 extern hv_return_t hv_vm_destroy(void) __HV_10_10;
 
 /*!
+ * @function   hv_vm_space_create
+ * @abstract   Creates an additional guest address space for the current task
+ * @param      asid  Pointer to the addresss space ID (written on success)
+ * @result     0 on success or error code
+ */
+extern hv_return_t hv_vm_space_create(hv_vm_space_t *asid) __HV_10_15;
+
+/*!
+ * @function   hv_vm_space_destroy
+ * @abstract   Destroys the address space instance associated with the
+ *             current task
+ * @param      asid  address space ID
+ * @result     0 on success or error code
+ */
+extern hv_return_t hv_vm_space_destroy(hv_vm_space_t asid) __HV_10_15;
+
+/*!
  * @function   hv_vm_map
  * @abstract   Maps a region in the virtual address space of the current task
  *             into the guest physical address space of the VM
@@ -46,6 +73,8 @@
  * @param      size   Size in bytes of the region to be mapped
  * @param      flags  READ, WRITE and EXECUTE permissions of the region
  * @result     0 on success or error code
+ * @discussion
+ *             Operates on the default address space
  */
 extern hv_return_t hv_vm_map(hv_uvaddr_t uva, hv_gpaddr_t gpa, size_t size,
 	hv_memory_flags_t flags) __HV_10_10;
@@ -56,6 +85,8 @@
  * @param      gpa   Page aligned address in the guest physical address space
  * @param      size  Size in bytes of the region to be unmapped
  * @result     0 on success or error code
+ * @discussion
+ *             Operates on the default address space
  */
 extern hv_return_t hv_vm_unmap(hv_gpaddr_t gpa, size_t size) __HV_10_10;
 
@@ -67,11 +98,51 @@
  * @param      size  Size in bytes of the region to be modified
  * @param      flags New READ, WRITE and EXECUTE permissions of the region
  * @result     0 on success or error code
+ * @discussion
+ *             Operates on the default address space
  */
 extern hv_return_t hv_vm_protect(hv_gpaddr_t gpa, size_t size,
 	hv_memory_flags_t flags) __HV_10_10;
 
 /*!
+ * @function   hv_vm_map_space
+ * @abstract   Maps a region in the virtual address space of the current task
+ *             into a guest physical address space of the VM
+ * @param      asid   Address space ID
+ * @param      uva    Page aligned virtual address in the current task
+ * @param      gpa    Page aligned address in the guest physical address space
+ * @param      size   Size in bytes of the region to be mapped
+ * @param      flags  READ, WRITE and EXECUTE permissions of the region
+ * @result     0 on success or error code
+ */
+extern hv_return_t hv_vm_map_space(hv_vm_space_t asid, hv_uvaddr_t uva,
+	hv_gpaddr_t gpa, size_t size, hv_memory_flags_t flags) __HV_10_15;
+
+/*!
+ * @function   hv_vm_unmap_space
+ * @abstract   Unmaps a region in a guest physical address space of the VM
+ * @param      asid  Address space ID
+ * @param      gpa   Page aligned address in the guest physical address space
+ * @param      size  Size in bytes of the region to be unmapped
+ * @result     0 on success or error code
+ */
+extern hv_return_t hv_vm_unmap_space(hv_vm_space_t asid, hv_gpaddr_t gpa,
+	size_t size) __HV_10_15;
+
+/*!
+ * @function   hv_vm_protect_space
+ * @abstract   Modifies the permissions of a region in a guest physical
+ *             address space of the VM
+ * @param      asid  Address space ID
+ * @param      gpa   Page aligned address in the guest physical address space
+ * @param      size  Size in bytes of the region to be modified
+ * @param      flags New READ, WRITE and EXECUTE permissions of the region
+ * @result     0 on success or error code
+ */
+extern hv_return_t hv_vm_protect_space(hv_vm_space_t asid, hv_gpaddr_t gpa,
+	size_t size, hv_memory_flags_t flags) __HV_10_15;
+
+/*!
  * @function   hv_vm_sync_tsc
  * @abstract   Synchronizes guest TSC across all vCPUs
  * @param      tsc  Guest TSC value
@@ -100,6 +171,18 @@
 extern hv_return_t hv_vcpu_destroy(hv_vcpuid_t vcpu) __HV_10_10;
 
 /*!
+ * @function   hv_vcpu_set_space
+ * @abstract   Associates the vCPU instance with an allocated address space
+ * @param      vcpu  vCPU ID
+ * @param      asid  address space ID
+ * @result     0 on success or error code
+ * @discussion
+ *             Must be called by the owning thread
+ */
+extern hv_return_t hv_vcpu_set_space(hv_vcpuid_t vcpu, hv_vm_space_t asid)
+	__HV_10_15;
+
+/*!
  * @function   hv_vcpu_read_register
  * @abstract   Returns the current value of an architectural x86 register
  *             of a vCPU
@@ -235,6 +318,22 @@
 extern hv_return_t hv_vcpu_run(hv_vcpuid_t vcpu) __HV_10_10;
 
 /*!
+ * @function   hv_vcpu_run_until
+ * @abstract   Executes a vCPU until the given deadline.
+ * @param      vcpu      vCPU ID
+ * @param      deadline  The timer deadline in mach absolute time units.
+ * @result     0 on success or error code
+ *
+ *             This call blocks until the next VMEXIT or until the given
+ *             deadline expires. This call uses the VMX preemption timer, and
+ *             returns HV_UNSUPPORTED if the hardware doesn't support it.
+ *
+ *             Must be called by the owning thread
+ */
+extern hv_return_t hv_vcpu_run_until(hv_vcpuid_t vcpu,
+	uint64_t deadline) __HV_10_15;
+
+/*!
  * @function   hv_vcpu_interrupt
  * @abstract   Forces an immediate VMEXIT of a set of vCPUs of the VM
  * @param      vcpus       Pointer to a list of vCPU IDs
diff -ruN /tmp/70810-24984/Hypervisor.framework/Headers/hv_arch_vmx.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h
--- /tmp/70810-24984/Hypervisor.framework/Headers/hv_arch_vmx.h	2019-06-05 16:45:38.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h	2019-05-24 17:58:01.000000000 -0700
@@ -25,6 +25,7 @@
 	VMCS_GUEST_LDTR						= 0x0000080c,
 	VMCS_GUEST_TR						= 0x0000080e,
 	VMCS_GUEST_INT_STATUS				= 0x00000810,
+	VMCS_GUESTPML_INDEX					= 0x00000812,
 	VMCS_HOST_ES						= 0x00000c00,
 	VMCS_HOST_CS						= 0x00000c02,
 	VMCS_HOST_SS						= 0x00000c04,
@@ -39,6 +40,7 @@
 	VMCS_CTRL_VMEXIT_MSR_LOAD_ADDR		= 0x00002008,
 	VMCS_CTRL_VMENTRY_MSR_LOAD_ADDR		= 0x0000200a,
 	VMCS_CTRL_EXECUTIVE_VMCS_PTR		= 0x0000200c,
+	VMCS_CTRL_PML_ADDR					= 0x0000200e,
 	VMCS_CTRL_TSC_OFFSET				= 0x00002010,
 	VMCS_CTRL_VIRTUAL_APIC				= 0x00002012,
 	VMCS_CTRL_APIC_ACCESS				= 0x00002014,
@@ -54,6 +56,8 @@
 	VMCS_CTRL_VMWRITE_BITMAP_ADDR		= 0x00002028,
 	VMCS_CTRL_VIRT_EXC_INFO_ADDR		= 0x0000202a,
 	VMCS_CTRL_XSS_EXITING_BITMAP		= 0x0000202c,
+	VMCS_CTRL_ENCLS_EXITING_BITMAP		= 0x0000202e,
+	VMCS_CTRL_TSC_MULTIPLIER			= 0x00002032,
 	VMCS_GUEST_PHYSICAL_ADDRESS			= 0x00002400,
 	VMCS_GUEST_LINK_POINTER				= 0x00002800,
 	VMCS_GUEST_IA32_DEBUGCTL			= 0x00002802,
@@ -64,6 +68,7 @@
 	VMCS_GUEST_PDPTE1					= 0x0000280c,
 	VMCS_GUEST_PDPTE2					= 0x0000280e,
 	VMCS_GUEST_PDPTE3					= 0x00002810,
+	VMCS_GUEST_IA32_BNDCFGS				= 0x00002812,
 	VMCS_HOST_IA32_PAT					= 0x00002c00,
 	VMCS_HOST_IA32_EFER					= 0x00002c02,
 	VMCS_HOST_IA32_PERF_GLOBAL_CTRL		= 0x00002c04,
diff -ruN /tmp/70810-24984/Hypervisor.framework/Headers/hv_types.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h
--- /tmp/70810-24984/Hypervisor.framework/Headers/hv_types.h	2019-06-05 16:45:38.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h	2019-05-24 17:58:01.000000000 -0700
@@ -2,7 +2,7 @@
  *  hv_types.h
  *  Hypervisor Framework
  *
- *  Copyright (c) 2013 Apple Inc. All rights reserved.
+ *  Copyright (c) 2013-2019 Apple Inc. All rights reserved.
  */
 
 #ifndef __HYPERVISOR_HV_TYPES__
@@ -15,6 +15,27 @@
 #endif
 
 /*!
+ * @enum       hv_capability_t
+ * @abstract   Capability IDs
+ */
+enum {
+	HV_CAP_VCPUMAX,
+	HV_CAP_ADDRSPACEMAX
+};
+
+typedef uint64_t hv_capability_t;
+
+/*!
+ * @typedef    hv_vm_space_t
+ * @abstract   Type of a guest address space
+ */
+enum {
+	HV_VM_SPACE_DEFAULT = (0ull)
+};
+
+typedef unsigned hv_vm_space_t;
+
+/*!
  * @enum       hv_vm_options_t
  * @abstract   Options for hv_vm_create()
  */
diff -ruN /tmp/70810-24984/Hypervisor.framework/Headers/hv_vmx.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h
--- /tmp/70810-24984/Hypervisor.framework/Headers/hv_vmx.h	2019-06-05 16:45:38.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h	2019-05-24 17:58:02.000000000 -0700
@@ -52,6 +52,63 @@
 	uint64_t value) __HV_10_10;
 
 /*!
+ * @function   hv_vmx_vcpu_read_shadow_vmcs
+ * @abstract   Returns the current value of a shadow VMCS field of a vCPU
+ * @param      vcpu   vCPU ID
+ * @param      field  ID of the shadow VMCS field to be read
+ * @param      value  Pointer to the shadow VMCS field value (written on success)
+ * @result     0 on success or error code
+ * @discussion
+ *             See Documentation for a list of supported shadow VMCS fields
+ *
+ *             Must be called by the owning thread
+ */
+extern hv_return_t hv_vmx_vcpu_read_shadow_vmcs(hv_vcpuid_t vcpu,
+	uint32_t field, uint64_t *value) __HV_10_15;
+
+/*!
+ * @function   hv_vmx_vcpu_write_shadow_vmcs
+ * @abstract   Set the value of a shadow VMCS field of a vCPU
+ * @param      vcpu   vCPU ID
+ * @param      field  ID of the shadow VMCS field to be written
+ * @param      value  Value of the shadow VMCS field to be written
+ * @result     0 on success or error code
+ * @discussion
+ *             See Documentation for a list of supported shadow VMCS fields
+ *
+ *             Must be called by the owning thread
+ */
+extern hv_return_t hv_vmx_vcpu_write_shadow_vmcs(hv_vcpuid_t vcpu,
+	uint32_t field, uint64_t value) __HV_10_15;
+
+/*!
+ * @enum       hv_shadow_flags_t
+ * @abstract   Shadow VMCS permissions for hv_vcpu_vmx_set_shadow_access()
+ */
+enum {
+	HV_SHADOW_VMCS_NONE  = 0,
+	HV_SHADOW_VMCS_READ  = (1ull << 0),
+	HV_SHADOW_VMCS_WRITE = (1ull << 1),
+};
+
+typedef uint64_t hv_shadow_flags_t;
+
+/*!
+ * @function   hv_vmx_vcpu_set_shadow_access
+ * @abstract   Set the access permissions of a shadow VMCS field of a vCPU
+ * @param      vcpu   vCPU ID
+ * @param      field  ID of the shadow VMCS field
+ * @param      flags  New READ, WRITE permissions for the shadow VMCS field
+ * @result     0 on success or error code
+ * @discussion
+ *             See Documentation for a list of supported shadow VMCS fields
+ *
+ *             Must be called by the owning thread
+ */
+extern hv_return_t hv_vmx_vcpu_set_shadow_access(hv_vcpuid_t vcpu,
+	uint32_t field, hv_shadow_flags_t flags) __HV_10_15;
+
+/*!
  * @typedef    hv_vmx_capability_t
  * @abstract   Enum type of VMX cabability fields
  */

```