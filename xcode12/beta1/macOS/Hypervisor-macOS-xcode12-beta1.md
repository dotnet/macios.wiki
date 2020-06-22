#Hypervisor.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/Hypervisor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/Hypervisor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/Hypervisor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/Hypervisor.h	2020-06-06 06:02:06.000000000 -0400
@@ -0,0 +1,13 @@
+/*
+ *  Hypervisor.h
+ *  Hypervisor Framework
+ *
+ *  Copyright (c) 2019-2020 Apple Inc. All rights reserved.
+ */
+
+#pragma once
+
+#include <Hypervisor/hv.h>
+#include <Hypervisor/hv_error.h>
+#include <Hypervisor/hv_types.h>
+#include <Hypervisor/hv_vmx.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h	2020-03-05 01:24:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h	2020-06-06 06:02:06.000000000 -0400
@@ -8,20 +8,19 @@
 #ifndef __HYPERVISOR_HV__
 #define __HYPERVISOR_HV__
 
-#include <stdbool.h>
-#include <sys/types.h>
-#include <Availability.h>
 
+#include <Hypervisor/hv_base.h>
 #include <Hypervisor/hv_error.h>
 #include <Hypervisor/hv_types.h>
 #include <Hypervisor/hv_arch_x86.h>
 
-#define __HV_10_10 __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_NA)
-#define __HV_10_15 __OSX_AVAILABLE_STARTING(__MAC_10_15, __IPHONE_NA)
+#define __HV_10_10 __API_AVAILABLE(macos(10.10))
+#define __HV_10_15 __API_AVAILABLE(macos(10.15))
+#define __HV_10_16 __API_AVAILABLE(macos(10.16))
 
-#ifdef __cplusplus
-extern "C" {
-#endif
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
 
 /*!
  * @function   hv_capability
@@ -246,10 +245,10 @@
 
 /*!
  * @function   hv_vcpu_enable_native_msr
- * @abstract   Enables an MSR to be used natively by the VM
+ * @abstract   Enables an MSR to be used natively by the vCPU
  * @param      vcpu    vCPU ID
  * @param      msr     ID of the MSR
- * @param      enable  Enable or disable the native use of the MSR
+ * @param      enable  Enable or disable the guest use of the MSR
  * @result     0 on success or error code
  * @discussion
  *             See Documentation for a list of supported MSRs
@@ -260,6 +259,34 @@
 	bool enable) __HV_10_10;
 
 /*!
+ * @function   hv_vcpu_enable_managed_msr
+ * @abstract   Enables an MSR to be used by the vCPU
+ * @param      vcpu    vCPU ID
+ * @param      msr     ID of the MSR
+ * @param      enable  Enable or disable the guest use of the MSR
+ * @result     0 on success or error code
+ * @discussion
+ *             See Documentation for a list of supported MSRs
+ *
+ *             Must be called by the owning thread
+ */
+extern hv_return_t hv_vcpu_enable_managed_msr(hv_vcpuid_t vcpu, uint32_t msr, bool enable) __HV_10_16;
+
+/*!
+ * @function   hv_vcpu_set_msr_access
+ * @abstract   Controls the guest access to a managed MSR
+ * @param      vcpu    vCPU ID
+ * @param      msr     ID of the MSR
+ * @param      flags   Enable or disable the guest use of the MSR
+ * @result     0 on success or error code
+ * @discussion
+ *             See Documentation for a list of supported MSRs
+ *
+ *             Must be called by the owning thread
+ */
+extern hv_return_t hv_vcpu_set_msr_access(hv_vcpuid_t vcpu, uint32_t msr, hv_msr_flags_t flags) __HV_10_16;
+
+/*!
  * @function   hv_vcpu_read_msr
  * @abstract   Returns the current value of an MSR of a vCPU
  * @param      vcpu   vCPU ID
@@ -310,12 +337,19 @@
  * @abstract   Executes a vCPU
  * @param      vcpu  vCPU ID
  * @result     0 on success or error code
+ * @deprecated Use hv_vcpu_run_until(..., HV_DEADLINE_FOREVER) instead.
  * @discussion
- *             Call blocks until the next VMEXIT of the vCPU
+ *             Call blocks until the next VMEXIT of the vCPU, even if the
+ *             VMEXIT was transparently handled. vm_vcpu_run_until()
+ *             only returns on unhandled VMEXITs.
+ *
+ *             Use hv_vcpu_run_until(..., HV_DEADLINE_FOREVER) for
+ *             an alternative that does not block on transparently handled
+ *             VMEXITs instead.
  *
  *             Must be called by the owning thread
  */
-extern hv_return_t hv_vcpu_run(hv_vcpuid_t vcpu) __HV_10_10;
+extern hv_return_t hv_vcpu_run(hv_vcpuid_t vcpu);
 
 /*!
  * @function   hv_vcpu_run_until
@@ -323,13 +357,25 @@
  * @param      vcpu      vCPU ID
  * @param      deadline  The timer deadline in mach absolute time units.
  * @result     0 on success or error code
- *
+ * @discussion
  *             This call blocks until the next VMEXIT or until the given
- *             deadline expires. This call uses the VMX preemption timer, and
- *             returns HV_UNSUPPORTED if the hardware doesn't support it.
+ *             deadline expires. The special value HV_DEADLINE_FOREVER
+ *             specifies a deadline that never expires.
+ *
+ *             If a deadline other than HV_DEADLINE_FOREVER is specified,
+ *             this call uses the VMX preemption timer, and returns
+ *             HV_UNSUPPORTED if the hardware does not support it.
+ *
+ *             This function supersedes hv_vcpu_run(). Unlike hv_vcpu_run(),
+ *             hv_vcpu_run_until() does not return on VMEXITs that were
+ *             handled transparently (e.g. EPT violations in mapped regions).
  *
  *             Must be called by the owning thread
  */
+enum {
+    HV_DEADLINE_FOREVER = (~0ull)
+} __HV_10_16;
+
 extern hv_return_t hv_vcpu_run_until(hv_vcpuid_t vcpu,
 	uint64_t deadline) __HV_10_15;
 
@@ -350,15 +396,18 @@
  * @param      time  Pointer to execution time value (written on success)
  * @result     0 on success or error code
  * @discussion
- *             Must be called by the owning thread!
+ *             Must be called by the owning thread
  */
 extern hv_return_t hv_vcpu_get_exec_time(hv_vcpuid_t vcpu,
 	uint64_t *time) __HV_10_10;
 
-#ifdef __cplusplus
-}
-#endif
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
 
 #undef __HV_10_10
+#undef __HV_10_15
+#undef __HV_10_16
+
 
 #endif /* __HYPERVISOR_HV__ */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h	2020-03-05 01:24:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h	2020-06-06 06:02:06.000000000 -0400
@@ -8,12 +8,13 @@
 #ifndef __HYPERVISOR_HV_ARCH_VMX__
 #define __HYPERVISOR_HV_ARCH_VMX__
 
+
 #define	__VMCS_HOST_RSP	0x00006c14
 
 #ifndef __ASSEMBLER__
-#ifdef __cplusplus
-extern "C" {
-#endif
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
 
 enum {
 	VMCS_VPID							= 0x00000000,
@@ -60,6 +61,7 @@
 	VMCS_CTRL_VIRT_EXC_INFO_ADDR		= 0x0000202a,
 	VMCS_CTRL_XSS_EXITING_BITMAP		= 0x0000202c,
 	VMCS_CTRL_ENCLS_EXITING_BITMAP		= 0x0000202e,
+	VMCS_CTRL_SPP_TABLE			        = 0x00002030,
 	VMCS_CTRL_TSC_MULTIPLIER			= 0x00002032,
 	VMCS_GUEST_PHYSICAL_ADDRESS			= 0x00002400,
 	VMCS_GUEST_LINK_POINTER				= 0x00002800,
@@ -72,6 +74,7 @@
 	VMCS_GUEST_PDPTE2					= 0x0000280e,
 	VMCS_GUEST_PDPTE3					= 0x00002810,
 	VMCS_GUEST_IA32_BNDCFGS				= 0x00002812,
+	VMCS_GUEST_IA32_RTIT_CTL			= 0x00002814,
 	VMCS_HOST_IA32_PAT					= 0x00002c00,
 	VMCS_HOST_IA32_EFER					= 0x00002c02,
 	VMCS_HOST_IA32_PERF_GLOBAL_CTRL		= 0x00002c04,
@@ -119,7 +122,8 @@
 	VMCS_GUEST_GS_AR					= 0x0000481e,
 	VMCS_GUEST_LDTR_AR					= 0x00004820,
 	VMCS_GUEST_TR_AR					= 0x00004822,
-	VMCS_GUEST_IGNORE_IRQ				= 0x00004824,
+	VMCS_GUEST_INTERRUPTIBILITY			= 0x00004824,
+	VMCS_GUEST_IGNORE_IRQ = VMCS_GUEST_INTERRUPTIBILITY,
 	VMCS_GUEST_ACTIVITY_STATE			= 0x00004826,
 	VMCS_GUEST_SMBASE					= 0x00004828,
 	VMCS_GUEST_IA32_SYSENTER_CS			= 0x0000482a,
@@ -222,9 +226,18 @@
 	CPU_BASED2_INVPCID					= (1u << 12),
 	CPU_BASED2_VMFUNC					= (1u << 13),
 	CPU_BASED2_VMCS_SHADOW				= (1u << 14),
+	CPU_BASED2_ENCLS_EXIT_MAP			= (1u << 15),
 	CPU_BASED2_RDSEED					= (1u << 16),
+	CPU_BASED2_PML						= (1u << 17),
 	CPU_BASED2_EPT_VE					= (1u << 18),
+	CPU_BASED2_PT_CONCEAL_VMX			= (1u << 19),
 	CPU_BASED2_XSAVES_XRSTORS			= (1u << 20),
+	CPU_BASED2_EPT_MODE_BASED_EXEC		= (1u << 22),
+	CPU_BASED2_EPT_SUBPAGE_WRITE		= (1u << 23),
+	CPU_BASED2_PT_GUEST_PHYSICAL		= (1u << 24),
+	CPU_BASED2_TSC_SCALING				= (1u << 25),
+	CPU_BASED2_USER_WAIT_PAUSE			= (1u << 26),
+	CPU_BASED2_ENCLV_EXIT_MAP			= (1u << 28),
 
 	VMX_EPT_VPID_SUPPORT_AD				= (1u << 21),
 	VMX_EPT_VPID_SUPPORT_EXONLY			= (1u << 0),
@@ -238,6 +251,10 @@
 	VMEXIT_SAVE_EFER					= (1u << 20),
 	VMEXIT_LOAD_EFER					= (1u << 21),
 	VMEXIT_SAVE_VMX_TIMER				= (1u << 22),
+	VMEXIT_CLEAR_IA32_BNDCFGS			= (1u << 23),
+	VMEXIT_PT_CONCEAL_VMX				= (1u << 24),
+	VMEXIT_CLEAR_IA32_RTIT_CTL			= (1u << 25),
+	VMEXIT_LOAD_CET_STATE				= (1u << 28),
 
 	VMENTRY_LOAD_DBG_CONTROLS			= (1u << 2),
 	VMENTRY_GUEST_IA32E					= (1u << 9),
@@ -245,7 +262,11 @@
 	VMENTRY_DEACTIVATE_DUAL_MONITOR		= (1u << 11),
 	VMENTRY_LOAD_IA32_PERF_GLOBAL_CTRL	= (1u << 13),
 	VMENTRY_LOAD_IA32_PAT				= (1u << 14),
-	VMENTRY_LOAD_EFER					= (1u << 15)
+	VMENTRY_LOAD_EFER					= (1u << 15),
+	VMENTRY_LOAD_IA32_BNDCFGS			= (1u << 16),
+	VMENTRY_PT_CONCEAL_VMX				= (1u << 17),
+	VMENTRY_LOAD_IA32_RTIT_CTL			= (1u << 18),
+	VMENTRY_LOAD_CET_STATE				= (1u << 20),
 };
 
 enum {
@@ -306,11 +327,18 @@
 	VMX_REASON_RDRAND					= 57,
 	VMX_REASON_INVPCID					= 58,
 	VMX_REASON_VMFUNC					= 59,
+	VMX_REASON_ENCLS					= 60,
 	VMX_REASON_RDSEED					= 61,
+	VMX_REASON_PML_FULL					= 62,
 	VMX_REASON_XSAVES					= 63,
-	VMX_REASON_XRSTORS					= 64
+	VMX_REASON_XRSTORS					= 64,
+	VMX_REASON_SPP_EVENT				= 66,
+	VMX_REASON_UMWAIT					= 67,
+	VMX_REASON_TPAUSE					= 68
 };
 
+// See: "Format of the IDT-Vectoring Information Field"
+
 enum {
 	IRQ_INFO_EXT_IRQ					= (0u << 8),
 	IRQ_INFO_NMI						= (2u << 8),
@@ -318,14 +346,22 @@
 	IRQ_INFO_SOFT_IRQ					= (4u << 8),
 	IRQ_INFO_PRIV_SOFT_EXC				= (5u << 8),
 	IRQ_INFO_SOFT_EXC					= (6u << 8),
+	IRQ_INFO_TYPE_MASK					= (7u << 8),
 
 	IRQ_INFO_ERROR_VALID				= (1u << 11),
 	IRQ_INFO_VALID						= (1u << 31)
 };
 
-#ifdef __cplusplus
-}
-#endif
+#define GUEST_INTRBILITY_STI_BLOCKING	(1ull << 0)
+#define GUEST_INTRBILITY_MOVSS_BLOCKING	(1ull << 1)
+#define GUEST_INTRBILITY_SMI_BLOCKING	(1ull << 2)
+#define GUEST_INTRBILITY_NMI_BLOCKING	(1ull << 3)
+
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
+
 #endif	/* ifndef __ASSEMBLER__ */
 
+
 #endif /* __HYPERVISOR_HV_ARCH_VMX__ */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_x86.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_x86.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_x86.h	2020-03-05 01:24:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_x86.h	2020-06-06 06:02:06.000000000 -0400
@@ -8,6 +8,7 @@
 #ifndef __HYPERVISOR_HV_ARCH_X86__
 #define __HYPERVISOR_HV_ARCH_X86__
 
+
 /*
  * Note the #defines here enable access to the symbols from assembler source files.
  */
@@ -65,9 +66,10 @@
 #define __HV_X86_REGISTERS_MAX	51
 
 #ifndef __ASSEMBLER__
-#ifdef __cplusplus
-extern "C" {
-#endif
+
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
 
 /*!
  * @enum       hv_x86_reg_t
@@ -128,10 +130,12 @@
 	HV_X86_REGISTERS_MAX	= __HV_X86_REGISTERS_MAX
 } hv_x86_reg_t;
 
-#ifdef __cplusplus
-}
-#endif
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
+
 #endif	/* ifndef __ASSEMBLER */
 
+
 #endif /* __HYPERVISOR_HV_ARCH_X86__ */
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_base.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_base.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_base.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_base.h	2020-06-06 06:02:06.000000000 -0400
@@ -0,0 +1,15 @@
+/*
+ *  hv_base.h
+ *  Hypervisor Framework
+ *
+ *  Copyright (c) 2019 Apple Inc. All rights reserved.
+ */
+
+#pragma once
+
+#include <stdbool.h>
+#include <stdint.h>
+#include <os/availability.h>
+#include <os/base.h>
+#include <sys/cdefs.h>
+#include <sys/types.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h	2020-03-05 01:24:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h	2020-06-06 06:02:06.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- *  hv_return.h
+ *  hv_error.h
  *  Hypervisor Framework
  *
  *  Copyright (c) 2013 Apple Inc. All rights reserved.
@@ -8,11 +8,13 @@
 #ifndef __HYPERVISOR_HV_RETURN__
 #define __HYPERVISOR_HV_RETURN__
 
+
+#include <Hypervisor/hv_base.h>
 #include <mach/error.h>
 
-#ifdef __cplusplus
-extern "C" {
-#endif
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
 
 #define err_sub_hypervisor err_sub(0xba5)
 #define err_common_hypervisor (err_local | err_sub_hypervisor)
@@ -33,8 +35,9 @@
 
 typedef mach_error_t hv_return_t;
 
-#ifdef __cplusplus
-}
-#endif
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
+
 
 #endif /* __HYPERVISOR_HV_RETURN__ */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h	2020-03-05 01:24:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h	2020-06-06 06:02:06.000000000 -0400
@@ -2,17 +2,18 @@
  *  hv_types.h
  *  Hypervisor Framework
  *
- *  Copyright (c) 2013-2019 Apple Inc. All rights reserved.
+ *  Copyright (c) 2020 Apple Inc. All rights reserved.
  */
 
 #ifndef __HYPERVISOR_HV_TYPES__
 #define __HYPERVISOR_HV_TYPES__
 
-#include <stdint.h>
 
-#ifdef __cplusplus
-extern "C" {
-#endif
+#include <Hypervisor/hv_base.h>
+
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
 
 /*!
  * @enum       hv_capability_t
@@ -74,6 +75,18 @@
 typedef uint64_t hv_memory_flags_t;
 
 /*!
+ * @enum       hv_msr_flags_t
+ * @abstract   Native MSR permissions for hv_vm_enable_managed_msr()
+ */
+enum {
+    HV_MSR_NONE = 0,
+    HV_MSR_READ = (1u << 0),
+    HV_MSR_WRITE = (1u << 1),
+};
+
+typedef uint32_t hv_msr_flags_t;
+
+/*!
  * @typedef    hv_vcpu_id_t
  * @abstract   Type of a vCPU ID
  */
@@ -91,8 +104,9 @@
  */
 typedef uint64_t hv_gpaddr_t;
 
-#ifdef __cplusplus
-}
-#endif
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
+
 
 #endif /* __HYPERVISOR_HV_TYPES__ */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h	2020-03-05 01:24:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h	2020-06-06 06:02:06.000000000 -0400
@@ -2,12 +2,13 @@
  *  hv_vmx.h
  *  Hypervisor Framework
  *
- *  Copyright (c) 2013 Apple Inc. All rights reserved.
+ *  Copyright (c) 2020 Apple Inc. All rights reserved.
  */
 
 #ifndef __HYPERVISOR_HV_VMX__
 #define __HYPERVISOR_HV_VMX__
 
+
 #include <Availability.h>
 
 #include <Hypervisor/hv_error.h>
@@ -15,11 +16,13 @@
 #include <Hypervisor/hv_arch_x86.h>
 #include <Hypervisor/hv_arch_vmx.h>
 
-#define __HV_10_10 __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_NA)
+#define __HV_10_10 __API_AVAILABLE(macos(10.10))
+#define __HV_10_15 __API_AVAILABLE(macos(10.15))
+#define __HV_10_16 __API_AVAILABLE(macos(10.16))
+
+OS_ASSUME_NONNULL_BEGIN
 
-#ifdef __cplusplus
-extern "C" {
-#endif
+__BEGIN_DECLS
 
 /*!
  * @function   hv_vmx_vcpu_read_vmcs
@@ -110,7 +113,7 @@
 
 /*!
  * @typedef    hv_vmx_capability_t
- * @abstract   Enum type of VMX cabability fields
+ * @abstract   Enum type of VMX capability fields
  */
 typedef enum {
 	HV_VMX_CAP_PINBASED = 0,         /* pin-based VMX capabilities */
@@ -118,11 +121,23 @@
 	HV_VMX_CAP_PROCBASED2 = 2,       /* second. proc.-based VMX capabilities */
 	HV_VMX_CAP_ENTRY = 3,            /* VM-entry VMX capabilities */
 	HV_VMX_CAP_EXIT = 4,             /* VM-exit VMX capabilities */
+	HV_VMX_CAP_BASIC = 5,            /* Basic VMX capabilities */
+	HV_VMX_CAP_TRUE_PINBASED = 6,	 /* hw pin-based VMX capabilities */
+	HV_VMX_CAP_TRUE_PROCBASED = 7,	 /* hw primary proc.-based VMX capabilities */
+	HV_VMX_CAP_TRUE_ENTRY = 8,		 /* hw VM-entry VMX capabilities */
+	HV_VMX_CAP_TRUE_EXIT = 9,		 /* hw VM-exit VMX capabilities */
+	HV_VMX_CAP_MISC = 10,            /* Miscellaneous VMX capabilities */
+	HV_VMX_CAP_CR0_FIXED0 = 11,      /* CR0 allowed zero bits */
+	HV_VMX_CAP_CR0_FIXED1 = 12,      /* CR0 allowed one bits */
+	HV_VMX_CAP_CR4_FIXED0 = 13,      /* CR4 allowed zero bits */
+	HV_VMX_CAP_CR4_FIXED1 = 14,      /* CR4 allowed one bits */
+	HV_VMX_CAP_VMCS_ENUM = 15,       /* VMCS enumeration */
+	HV_VMX_CAP_EPT_VPID_CAP = 16,    /* EPT/VPID capabilities */
 	HV_VMX_CAP_PREEMPTION_TIMER = 32 /* VMX preemption timer frequency */
 } hv_vmx_capability_t;
 
 /*!
- * @function   hv_vmx_vcpu_read_capability
+ * @function   hv_vmx_read_capability
  * @abstract   Returns the VMX capabilities of the host processor
  * @param      field  ID of the VMX capability field to be read
  * @param      value  Pointer to the capability field value (written on success)
@@ -135,6 +150,35 @@
 	uint64_t *value) __HV_10_10;
 
 /*!
+ * @typedef    hv_vmx_msr_info_t
+ * @abstract   Enum type of MSR information fields
+ */
+enum {
+	HV_VMX_INFO_MSR_IA32_ARCH_CAPABILITIES = 0,
+	HV_VMX_INFO_MSR_IA32_PERF_CAPABILITIES = 1,
+	HV_VMX_VALID_MSR_IA32_PERFEVNTSEL = 2,
+	HV_VMX_VALID_MSR_IA32_FIXED_CTR_CTRL = 3,
+	HV_VMX_VALID_MSR_IA32_PERF_GLOBAL_CTRL = 4,
+	HV_VMX_VALID_MSR_IA32_PERF_GLOBAL_STATUS = 5,
+	HV_VMX_VALID_MSR_IA32_DEBUGCTL = 6,
+	HV_VMX_VALID_MSR_IA32_SPEC_CTRL = 7,
+	HV_VMX_NEED_MSR_IA32_SPEC_CTRL = 8,
+};
+
+typedef uint64_t hv_vmx_msr_info_t;
+
+/*!
+ * @function   hv_vmx_get_msr_info
+ * @abstract   Returns information about guest MSR configuration
+ * @param      field  ID of the MSR to be examined
+ * @param      value  Pointer to the info field value (written on success)
+ * @result     0 on success or error code
+ * @discussion
+ *             See Documentation for info that can be requested.
+ */
+extern hv_return_t hv_vmx_get_msr_info(hv_vmx_msr_info_t field, uint64_t *value) __HV_10_16;
+
+/*!
  * @function   hv_vmx_vcpu_set_apic_address
  * @abstract   Set the address of the guest APIC for a vCPU in the
  *             guest physical address space of the VM
@@ -147,10 +191,13 @@
 extern hv_return_t hv_vmx_vcpu_set_apic_address(hv_vcpuid_t vcpu,
 	hv_gpaddr_t gpa) __HV_10_10;
 
-#ifdef __cplusplus
-}
-#endif
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
 
 #undef __HV_10_10
+#undef __HV_10_15
+#undef __HV_10_16
+
 
 #endif /* __HYPERVISOR_HV_VMX__ */

```