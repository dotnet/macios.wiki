#Hypervisor.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/Hypervisor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/Hypervisor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/Hypervisor.h	2020-06-06 06:02:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/Hypervisor.h	2020-07-17 02:24:41.000000000 -0400
@@ -7,7 +7,15 @@
 
 #pragma once
 
+#if defined(__arm64__)
+#include <Hypervisor/hv_vcpu.h>
+#include <Hypervisor/hv_vcpu_config.h>
+#include <Hypervisor/hv_vcpu_types.h>
+#include <Hypervisor/hv_vm.h>
+#include <Hypervisor/hv_vm_types.h>
+#elif defined(__x86_64__)
 #include <Hypervisor/hv.h>
 #include <Hypervisor/hv_error.h>
 #include <Hypervisor/hv_types.h>
 #include <Hypervisor/hv_vmx.h>
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h	2020-06-06 06:02:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h	2020-07-17 06:22:43.000000000 -0400
@@ -8,6 +8,7 @@
 #ifndef __HYPERVISOR_HV__
 #define __HYPERVISOR_HV__
 
+#ifdef __x86_64__
 
 #include <Hypervisor/hv_base.h>
 #include <Hypervisor/hv_error.h>
@@ -16,7 +17,7 @@
 
 #define __HV_10_10 __API_AVAILABLE(macos(10.10))
 #define __HV_10_15 __API_AVAILABLE(macos(10.15))
-#define __HV_10_16 __API_AVAILABLE(macos(10.16))
+#define __HV_10_16 __API_AVAILABLE(macos(11.0))
 
 OS_ASSUME_NONNULL_BEGIN
 
@@ -409,5 +410,6 @@
 #undef __HV_10_15
 #undef __HV_10_16
 
+#endif /* __x86_64__ */
 
 #endif /* __HYPERVISOR_HV__ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h	2020-06-06 06:02:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h	2020-07-17 02:24:41.000000000 -0400
@@ -8,6 +8,7 @@
 #ifndef __HYPERVISOR_HV_ARCH_VMX__
 #define __HYPERVISOR_HV_ARCH_VMX__
 
+#ifdef __x86_64__
 
 #define	__VMCS_HOST_RSP	0x00006c14
 
@@ -175,7 +176,8 @@
 	VMCS_HOST_IA32_SYSENTER_EIP			= 0x00006c12,
 	VMCS_HOST_RSP						= __VMCS_HOST_RSP,
 	VMCS_HOST_RIP						= 0x00006c16,
-	VMCS_MAX							= 0x00006c18
+	VMCS_MAX							= 0x00006d00,
+    VMCS_INVALID                        = VMCS_MAX
 };
 
 enum {
@@ -363,5 +365,6 @@
 
 #endif	/* ifndef __ASSEMBLER__ */
 
+#endif /* __x86_64__ */
 
 #endif /* __HYPERVISOR_HV_ARCH_VMX__ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_x86.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_x86.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_x86.h	2020-06-06 06:02:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_x86.h	2020-07-17 02:24:41.000000000 -0400
@@ -8,6 +8,7 @@
 #ifndef __HYPERVISOR_HV_ARCH_X86__
 #define __HYPERVISOR_HV_ARCH_X86__
 
+#ifdef __x86_64__
 
 /*
  * Note the #defines here enable access to the symbols from assembler source files.
@@ -136,6 +137,7 @@
 
 #endif	/* ifndef __ASSEMBLER */
 
+#endif /* __x86_64__ */
 
 #endif /* __HYPERVISOR_HV_ARCH_X86__ */
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h	2020-06-06 06:02:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h	2020-07-17 02:24:41.000000000 -0400
@@ -8,6 +8,7 @@
 #ifndef __HYPERVISOR_HV_RETURN__
 #define __HYPERVISOR_HV_RETURN__
 
+#ifdef __x86_64__
 
 #include <Hypervisor/hv_base.h>
 #include <mach/error.h>
@@ -39,5 +40,6 @@
 
 OS_ASSUME_NONNULL_END
 
+#endif /* __x86_64__ */
 
 #endif /* __HYPERVISOR_HV_RETURN__ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h	2020-06-06 06:02:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_types.h	2020-07-17 02:24:41.000000000 -0400
@@ -8,6 +8,7 @@
 #ifndef __HYPERVISOR_HV_TYPES__
 #define __HYPERVISOR_HV_TYPES__
 
+#ifdef __x86_64__
 
 #include <Hypervisor/hv_base.h>
 
@@ -56,7 +57,8 @@
  * @abstract   Options for hv_vcpu_create()
  */
 enum {
-	HV_VCPU_DEFAULT = (0ull)
+	HV_VCPU_DEFAULT = (0ull),
+	HV_VCPU_ACCEL_RDPMC = (1ull << 0),
 };
 
 typedef uint64_t hv_vcpu_options_t;
@@ -108,5 +110,6 @@
 
 OS_ASSUME_NONNULL_END
 
+#endif /* __x86_64__ */
 
 #endif /* __HYPERVISOR_HV_TYPES__ */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu.h	2020-07-17 06:22:43.000000000 -0400
@@ -0,0 +1,300 @@
+/*
+ *  hv_vcpu.h
+ *  Hypervisor Framework
+ *
+ *  Copyright (c) 2018-2020 Apple Inc. All rights reserved.
+ */
+
+#pragma once
+
+#ifdef __arm64__
+
+#include <Hypervisor/hv_base.h>
+#include <Hypervisor/hv_vcpu_types.h>
+
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
+
+/*!
+ * @function   hv_vcpu_create
+ * @abstract   Creates a vCPU instance for the current thread
+ * @param      vcpu   Pointer to the ID of the vCPU instance (written on success)
+ * @param      exit   Pointer to pointer to the vcpu exit information
+ *                    (written on success)
+ * @param      config Configuration.
+ * @result     0 on success or error code
+ * @discussion Each thread can only have one vCPU associated at a time.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_create(hv_vcpu_t *vcpu, hv_vcpu_exit_t * _Nonnull * _Nonnull exit,
+    hv_vcpu_config_t _Nullable config);
+
+/*!
+ * @function   hv_vcpu_destroy
+ * @abstract   Destroys the vCPU instance associated with the current thread
+ * @param      vcpu  ID of the vCPU instance
+ * @result     0 on success or error code
+ * @discussion
+ *             Must be called by the owning thread
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_destroy(hv_vcpu_t vcpu);
+
+/*!
+ * @function   hv_vcpu_get_reg
+ * @abstract   Returns the current value of a vCPU register.
+ * @param      vcpu    ID of the vCPU instance
+ * @param      reg  ID of the register.
+ * @param      value   Pointer to the register value.
+ * @result     0 on success or error code
+ * @discussion
+ *             Must be called by the owning thread
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_get_reg(hv_vcpu_t vcpu, hv_reg_t reg, uint64_t *value);
+
+/*!
+ * @function   hv_vcpu_set_reg
+ * @abstract   Sets the value of a vCPU register.
+ * @param      vcpu    ID of the vCPU instance
+ * @param      reg  ID of the register.
+ * @param      value  The register value.
+ * @result     0 on success or error code
+ * @discussion
+ *             Must be called by the owning thread
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_set_reg(hv_vcpu_t vcpu, hv_reg_t reg, uint64_t value);
+
+/*!
+ * @function   hv_vcpu_get_simd_fp_reg
+ * @abstract   Returns the current value of a vCPU SIMD&FP register
+ * @param      vcpu    ID of the vCPU instance
+ * @param      reg  ID of the SIMD&FP register.
+ * @param      value   Pointer to the register value.
+ * @result     0 on success or error code
+ * @discussion
+ *             Must be called by the owning thread
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_get_simd_fp_reg(hv_vcpu_t vcpu, hv_simd_fp_reg_t reg, __uint128_t *value);
+
+/*!
+ * @function   hv_vcpu_set_simd_fp_reg
+ * @abstract   Sets the value of a vCPU SIMD&FP register
+ * @param      vcpu    ID of the vCPU instance
+ * @param      reg  ID of the register.
+ * @param      value  The register value.
+ * @result     0 on success or error code
+ * @discussion
+ *             Must be called by the owning thread
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_set_simd_fp_reg(hv_vcpu_t vcpu, hv_simd_fp_reg_t reg, __uint128_t value);
+
+/*!
+ * @function   hv_vcpu_get_sys_reg
+ * @abstract   Returns the current value of a vCPU system register
+ * @param      vcpu    ID of the vCPU instance
+ * @param      reg  ID of the system register.
+ * @param      value   Pointer to the system register value.
+ * @result     0 on success or error code
+ * @discussion
+ *             Must be called by the owning thread
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_get_sys_reg(hv_vcpu_t vcpu, hv_sys_reg_t reg, uint64_t *value);
+
+/*!
+ * @function   hv_vcpu_set_sys_reg
+ * @abstract   Sets the value of a vCPU system register
+ * @param      vcpu    ID of the vCPU instance
+ * @param      reg  ID of the system register.
+ * @param      value  The system register value.
+ * @result     0 on success or error code
+ * @discussion
+ *             Must be called by the owning thread
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_set_sys_reg(hv_vcpu_t vcpu, hv_sys_reg_t reg, uint64_t value);
+
+/*!
+ * @function   hv_vcpu_get_pending_interrupt.
+ * @abstract   Gets pending interrupts for a vcpu.
+ * @param      vcpu ID of the vcpu instance.
+ * @param      type Interrupt type.
+ * @param      pending Returns whether the interrupt is pending or not.
+ * @discussion
+ *             Must be called by the owning thread.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_get_pending_interrupt(hv_vcpu_t vcpu, hv_interrupt_type_t type, bool *pending);
+
+/*!
+ * @function   hv_vcpu_set_pending_interrupt.
+ * @abstract   Sets pending interrupts for a vcpu.
+ * @param      vcpu ID of the vcpu instance.
+ * @param      type Interrupt type.
+ * @param      pending Whether the interrupt is pending or not.
+ * @discussion
+ *             Must be called by the owning thread.
+ *             The pending interrupts automatically cleared after hv_vcpu_run returns. It is expected that
+ *             hv_vcpu_set_pending_interrupt be called before every hv_vcpu_run to set pending interrupts.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_set_pending_interrupt(hv_vcpu_t vcpu, hv_interrupt_type_t type, bool pending);
+
+/*!
+ * @function hv_vcpu_get_trap_debug_exceptions.
+ * @abstract Get whether debug exceptions in the guest are trapped to the host.
+ * @param    vcpu ID of the vcpu instance.
+ * @param    value Pointer to the result.
+ * @discussion
+ *             Must be called by the owning thread.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_get_trap_debug_exceptions(hv_vcpu_t vcpu, bool *value);
+
+/*!
+ * @function hv_vcpu_set_trap_debug_exceptions.
+ * @abstract Set whether debug exceptions in the guest are trapped to the host.
+ * @param    vcpu ID of the vcpu instance.
+ * @param    value If true, debug exceptions in the guest are trapped to the host
+ * @discussion
+ *             Must be called by the owning thread.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_set_trap_debug_exceptions(hv_vcpu_t vcpu, bool value);
+
+/*!
+ * @function hv_vcpu_get_trap_debug_reg_accesses.
+ * @abstract Get whether debug register accesses in the guest are trapped to the host.
+ * @param    vcpu ID of the vcpu instance.
+ * @param    value Pointer to the result.
+ * @discussion
+ *             Must be called by the owning thread.
+ *             This includes the DBGBCR<n>_EL1, DBGBVR<n>_EL1, DBGWCR<n>_EL1,
+ *             DBGWVR<n>_EL1 and MDSCR_EL1 registers.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_get_trap_debug_reg_accesses(hv_vcpu_t vcpu, bool *value);
+
+/*!
+ * @function hv_vcpu_set_trap_debug_reg_accesses.
+ * @abstract Set whether debug register accesses in the guest are trapped to the host.
+ * @param    vcpu ID of the vcpu instance.
+ * @param    value If true, debug register accesses in the guest are trapped to the host.
+ * @discussion
+ *             Must be called by the owning thread.
+ *             This includes the DBGBCR<n>_EL1, DBGBVR<n>_EL1, DBGWCR<n>_EL1,
+ *             DBGWVR<n>_EL1 and MDSCR_EL1 registers.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_set_trap_debug_reg_accesses(hv_vcpu_t vcpu, bool value);
+
+/*!
+ * @function   hv_vcpu_run
+ * @abstract   Executes a vCPU
+ * @param      vcpu  ID of the vCPU instance
+ * @result     0 on success or error code
+ * @discussion
+ *             Call blocks until the next exit from the vCPU or the
+ *             execution is canceled using hv_vcpus_exit.
+ *
+ *             Must be called by the owning thread
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_run(hv_vcpu_t vcpu);
+
+/*!
+ * @function   hv_vcpus_exit
+ * @abstract   Forces an immediate exit of a set of vcpus of the VM.
+ * @param      vcpus       Pointer to a list of vcpu IDs
+ * @param      vcpu_count  Number of vcpus in the list
+ * @result     0 on success or error code
+ * @discussion
+ *             If a vcpu is not running, the next time hv_vcpu_run is called for the corresponding
+ *             vcpu, it will return immediately without entering the guest.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpus_exit(hv_vcpu_t *vcpus, uint32_t vcpu_count);
+
+/*!
+ * @function   hv_vcpu_get_exec_time
+ * @abstract   Returns the cumulative execution time of a vCPU in units of
+ *             mach_absolute_time()
+ * @param      vcpu  vCPU ID
+ * @param      time  Pointer to execution time value (written on success)
+ * @result     0 on success or error code
+ * @discussion
+ *             Must be called by the owning thread
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_get_exec_time(hv_vcpu_t vcpu, uint64_t *time);
+
+/*!
+ * @function   hv_vcpu_unmask_vtimer
+ * @abstract   Called to indicate that the guest has completed servicing the
+ *             last VTimer interrupt.
+ * @param      vcpu  vCPU ID
+ * @result     0 on success or error code
+ * @discussion
+ *             After hv_vcpu_run() returns with the exit reason
+ *             HV_EXIT_REASON_VTIMER_ACTIVATED, it will not exit with this
+ *             reason again until after hv_vcpu_unmask_vtimer() is called,
+ *             even when hv_vcpu_run() is called with the VTimer interrupt in a
+ *             pending state.
+ *
+ *             After receiving a HV_EXIT_REASON_VTIMER_ACTIVATED exit reason,
+ *             the caller of hv_vcpu_run() is expected to make the interrupt
+ *             corresponding to the VTimer pending in the guest's virtual
+ *             interrupt controller and to be able to detect when
+ *             the guest has completed servicing this interrupt. For example,
+ *             when emulating a GIC, this function should be called when
+ *             deactivating an interrupt whose ID matches that of the VTimer.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vcpu_unmask_vtimer(hv_vcpu_t vcpu);
+
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu_config.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu_config.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu_config.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu_config.h	2020-07-17 06:22:43.000000000 -0400
@@ -0,0 +1,63 @@
+/*
+ *  hv_vcpu_config.h
+ *  Hypervisor Framework
+ *
+ *  Copyright (c) 2018-2020 Apple Inc. All rights reserved.
+ */
+
+#pragma once
+
+#ifdef __arm64__
+
+#include <Hypervisor/hv_base.h>
+#include <Hypervisor/hv_vcpu_types.h>
+
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
+
+/*!
+ * @function   hv_vcpu_config_create
+ * @abstract   Creates a vcpu configuration object.
+ * @result     A new vcpu configuration object. This should be released with os_release
+ *             when no longer used.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT OS_OBJECT_RETURNS_RETAINED OS_WARN_RESULT
+hv_vcpu_config_t
+hv_vcpu_config_create(void);
+
+/*!
+ * @function   hv_feature_reg
+ * @abstract   ARM feature register.
+ */
+OS_ENUM(hv_feature_reg, uint32_t,
+    HV_FEATURE_REG_ID_AA64DFR0_EL1,
+    HV_FEATURE_REG_ID_AA64DFR1_EL1,
+    HV_FEATURE_REG_ID_AA64ISAR0_EL1,
+    HV_FEATURE_REG_ID_AA64ISAR1_EL1,
+    HV_FEATURE_REG_ID_AA64MMFR0_EL1,
+    HV_FEATURE_REG_ID_AA64MMFR1_EL1,
+    HV_FEATURE_REG_ID_AA64MMFR2_EL1,
+    HV_FEATURE_REG_ID_AA64PFR0_EL1,
+    HV_FEATURE_REG_ID_AA64PFR1_EL1,
+);
+
+/*!
+ * @function  hv_vcpu_config_get_feature_reg
+ * @abstract  For a vcpu configuration, return the given feature register value.
+ * @param     config Configuration.
+ * @param     feature_reg The feature register.
+ * @param     value Pointer to the feature register value.
+ * @result    0 on success or error code.
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t hv_vcpu_config_get_feature_reg(hv_vcpu_config_t config,
+    hv_feature_reg_t feature_reg, uint64_t *value);
+
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu_types.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vcpu_types.h	2020-07-17 02:24:41.000000000 -0400
@@ -0,0 +1,300 @@
+/*
+ *  hv_vcpu_types.h
+ *  Hypervisor Framework
+ *
+ *  Copyright (c) 2018-2020 Apple Inc. All rights reserved.
+ */
+
+#pragma once
+
+#ifdef __arm64__
+
+#include <Hypervisor/hv_base.h>
+#include <Hypervisor/hv_vm_types.h>
+#include <arm64/hv/hv_kern_types.h>
+#include <os/object.h>
+
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
+
+/*!
+* @typedef hv_vcpu_config_t
+*
+* @abstract
+* Configuration for hv_vcpu_create().
+*/
+#if OS_OBJECT_USE_OBJC
+OS_OBJECT_DECL(hv_vcpu_config);
+#else // OS_OBJECT_USE_OBJC
+typedef struct hv_vcpu_config_s *hv_vcpu_config_t;
+#endif // OS_OBJECT_USE_OBJC
+
+/*!
+ * @typedef    hv_vcpu_t
+ * @abstract   Type of a vcpu instance ID
+ */
+typedef uint64_t hv_vcpu_t;
+
+/*!
+ * @enum hv_exit_reason_t
+ * @abstract Events that can trigger a guest exit to the VMM
+ */
+OS_ENUM(hv_exit_reason, uint32_t,
+    /*! asynchronous exit requested explicitly by hv_vcpus_exit() call */
+    HV_EXIT_REASON_CANCELED,
+    /*! synchronous exception to EL2 triggered by the guest */
+    HV_EXIT_REASON_EXCEPTION,
+    /*!
+     * ARM Generic VTimer became pending since the last hv_vcpu_run() call
+     * returned. The caller is expected to make the interrupt corresponding to
+     * the VTimer pending in the guest's interrupt controller.
+     *
+     * The VCPU will not exit with this status again until after the next call
+     * to hv_vcpu_unmask_vtimer(), which should be called during a trap of
+     * the EOI for the guest's VTimer interrupt handler.
+     */
+    HV_EXIT_REASON_VTIMER_ACTIVATED,
+    /*!
+     * Unable to determine exit reason: this should not happen under normal
+     * operation.
+     */
+    HV_EXIT_REASON_UNKNOWN
+);
+
+/*!
+ * @typedef    hv_exception_syndrome_t
+ * @abstract   Type of a vcpu exception syndrome (Corresponds to ESR_EL2).
+ */
+typedef uint32_t hv_exception_syndrome_t;
+
+/*!
+ * @typedef    hv_exception_address_t
+ * @abstract   Type of a vcpu exception virtual address. (Corresponds to FAR_EL2).
+ */
+typedef uint64_t hv_exception_address_t;
+
+/*!
+ * @typedef    hv_vcpu_exit_t
+ * @abstract   Contains information about an exit from the vcpu to the host.
+ */
+typedef struct {
+    hv_exit_reason_t reason;
+    struct {
+        hv_exception_syndrome_t syndrome;
+        hv_exception_address_t virtual_address;
+        hv_ipa_t physical_address;
+    } exception;
+} hv_vcpu_exit_t;
+
+/*!
+ @abstract   Type of an ARM register.
+ @discussion
+             Represents the X0-X30 GPRs, the Program Counter (PC), the Floating-point Control
+             and Status registers (FPCR and FPSR), and the Current Program Status Register (CPSR).
+ */
+OS_ENUM(hv_reg, uint32_t,
+    HV_REG_X0,
+    HV_REG_X1,
+    HV_REG_X2,
+    HV_REG_X3,
+    HV_REG_X4,
+    HV_REG_X5,
+    HV_REG_X6,
+    HV_REG_X7,
+    HV_REG_X8,
+    HV_REG_X9,
+    HV_REG_X10,
+    HV_REG_X11,
+    HV_REG_X12,
+    HV_REG_X13,
+    HV_REG_X14,
+    HV_REG_X15,
+    HV_REG_X16,
+    HV_REG_X17,
+    HV_REG_X18,
+    HV_REG_X19,
+    HV_REG_X20,
+    HV_REG_X21,
+    HV_REG_X22,
+    HV_REG_X23,
+    HV_REG_X24,
+    HV_REG_X25,
+    HV_REG_X26,
+    HV_REG_X27,
+    HV_REG_X28,
+    HV_REG_X29,
+    HV_REG_FP = HV_REG_X29,
+    HV_REG_X30,
+    HV_REG_LR = HV_REG_X30,
+    HV_REG_PC,
+    HV_REG_FPCR,
+    HV_REG_FPSR,
+    HV_REG_CPSR,
+);
+
+/*!
+ @abstract    Type of an ARM FP&SIMD register.
+ */
+OS_ENUM(hv_simd_fp_reg, uint32_t,
+    HV_SIMD_FP_REG_Q0,
+    HV_SIMD_FP_REG_Q1,
+    HV_SIMD_FP_REG_Q2,
+    HV_SIMD_FP_REG_Q3,
+    HV_SIMD_FP_REG_Q4,
+    HV_SIMD_FP_REG_Q5,
+    HV_SIMD_FP_REG_Q6,
+    HV_SIMD_FP_REG_Q7,
+    HV_SIMD_FP_REG_Q8,
+    HV_SIMD_FP_REG_Q9,
+    HV_SIMD_FP_REG_Q10,
+    HV_SIMD_FP_REG_Q11,
+    HV_SIMD_FP_REG_Q12,
+    HV_SIMD_FP_REG_Q13,
+    HV_SIMD_FP_REG_Q14,
+    HV_SIMD_FP_REG_Q15,
+    HV_SIMD_FP_REG_Q16,
+    HV_SIMD_FP_REG_Q17,
+    HV_SIMD_FP_REG_Q18,
+    HV_SIMD_FP_REG_Q19,
+    HV_SIMD_FP_REG_Q20,
+    HV_SIMD_FP_REG_Q21,
+    HV_SIMD_FP_REG_Q22,
+    HV_SIMD_FP_REG_Q23,
+    HV_SIMD_FP_REG_Q24,
+    HV_SIMD_FP_REG_Q25,
+    HV_SIMD_FP_REG_Q26,
+    HV_SIMD_FP_REG_Q27,
+    HV_SIMD_FP_REG_Q28,
+    HV_SIMD_FP_REG_Q29,
+    HV_SIMD_FP_REG_Q30,
+    HV_SIMD_FP_REG_Q31,
+);
+
+/*!
+ @abstract    Type of an ARM system register.
+*/
+OS_ENUM(hv_sys_reg, uint16_t,
+    HV_SYS_REG_DBGBVR0_EL1 = 0x8004,
+    HV_SYS_REG_DBGBCR0_EL1 = 0x8005,
+    HV_SYS_REG_DBGWVR0_EL1 = 0x8006,
+    HV_SYS_REG_DBGWCR0_EL1 = 0x8007,
+    HV_SYS_REG_DBGBVR1_EL1 = 0x800c,
+    HV_SYS_REG_DBGBCR1_EL1 = 0x800d,
+    HV_SYS_REG_DBGWVR1_EL1 = 0x800e,
+    HV_SYS_REG_DBGWCR1_EL1 = 0x800f,
+    HV_SYS_REG_MDCCINT_EL1 = 0x8010,
+    HV_SYS_REG_MDSCR_EL1 = 0x8012,
+    HV_SYS_REG_DBGBVR2_EL1 = 0x8014,
+    HV_SYS_REG_DBGBCR2_EL1 = 0x8015,
+    HV_SYS_REG_DBGWVR2_EL1 = 0x8016,
+    HV_SYS_REG_DBGWCR2_EL1 = 0x8017,
+    HV_SYS_REG_DBGBVR3_EL1 = 0x801c,
+    HV_SYS_REG_DBGBCR3_EL1 = 0x801d,
+    HV_SYS_REG_DBGWVR3_EL1 = 0x801e,
+    HV_SYS_REG_DBGWCR3_EL1 = 0x801f,
+    HV_SYS_REG_DBGBVR4_EL1 = 0x8024,
+    HV_SYS_REG_DBGBCR4_EL1 = 0x8025,
+    HV_SYS_REG_DBGWVR4_EL1 = 0x8026,
+    HV_SYS_REG_DBGWCR4_EL1 = 0x8027,
+    HV_SYS_REG_DBGBVR5_EL1 = 0x802c,
+    HV_SYS_REG_DBGBCR5_EL1 = 0x802d,
+    HV_SYS_REG_DBGWVR5_EL1 = 0x802e,
+    HV_SYS_REG_DBGWCR5_EL1 = 0x802f,
+    HV_SYS_REG_DBGBVR6_EL1 = 0x8034,
+    HV_SYS_REG_DBGBCR6_EL1 = 0x8035,
+    HV_SYS_REG_DBGWVR6_EL1 = 0x8036,
+    HV_SYS_REG_DBGWCR6_EL1 = 0x8037,
+    HV_SYS_REG_DBGBVR7_EL1 = 0x803c,
+    HV_SYS_REG_DBGBCR7_EL1 = 0x803d,
+    HV_SYS_REG_DBGWVR7_EL1 = 0x803e,
+    HV_SYS_REG_DBGWCR7_EL1 = 0x803f,
+    HV_SYS_REG_DBGBVR8_EL1 = 0x8044,
+    HV_SYS_REG_DBGBCR8_EL1 = 0x8045,
+    HV_SYS_REG_DBGWVR8_EL1 = 0x8046,
+    HV_SYS_REG_DBGWCR8_EL1 = 0x8047,
+    HV_SYS_REG_DBGBVR9_EL1 = 0x804c,
+    HV_SYS_REG_DBGBCR9_EL1 = 0x804d,
+    HV_SYS_REG_DBGWVR9_EL1 = 0x804e,
+    HV_SYS_REG_DBGWCR9_EL1 = 0x804f,
+    HV_SYS_REG_DBGBVR10_EL1 = 0x8054,
+    HV_SYS_REG_DBGBCR10_EL1 = 0x8055,
+    HV_SYS_REG_DBGWVR10_EL1 = 0x8056,
+    HV_SYS_REG_DBGWCR10_EL1 = 0x8057,
+    HV_SYS_REG_DBGBVR11_EL1 = 0x805c,
+    HV_SYS_REG_DBGBCR11_EL1 = 0x805d,
+    HV_SYS_REG_DBGWVR11_EL1 = 0x805e,
+    HV_SYS_REG_DBGWCR11_EL1 = 0x805f,
+    HV_SYS_REG_DBGBVR12_EL1 = 0x8064,
+    HV_SYS_REG_DBGBCR12_EL1 = 0x8065,
+    HV_SYS_REG_DBGWVR12_EL1 = 0x8066,
+    HV_SYS_REG_DBGWCR12_EL1 = 0x8067,
+    HV_SYS_REG_DBGBVR13_EL1 = 0x806c,
+    HV_SYS_REG_DBGBCR13_EL1 = 0x806d,
+    HV_SYS_REG_DBGWVR13_EL1 = 0x806e,
+    HV_SYS_REG_DBGWCR13_EL1 = 0x806f,
+    HV_SYS_REG_DBGBVR14_EL1 = 0x8074,
+    HV_SYS_REG_DBGBCR14_EL1 = 0x8075,
+    HV_SYS_REG_DBGWVR14_EL1 = 0x8076,
+    HV_SYS_REG_DBGWCR14_EL1 = 0x8077,
+    HV_SYS_REG_DBGBVR15_EL1 = 0x807c,
+    HV_SYS_REG_DBGBCR15_EL1 = 0x807d,
+    HV_SYS_REG_DBGWVR15_EL1 = 0x807e,
+    HV_SYS_REG_DBGWCR15_EL1 = 0x807f,
+    HV_SYS_REG_MIDR_EL1 = 0xc000,
+    HV_SYS_REG_MPIDR_EL1 = 0xc005,
+    HV_SYS_REG_SCTLR_EL1 = 0xc080,
+    HV_SYS_REG_CPACR_EL1 = 0xc082,
+    HV_SYS_REG_TTBR0_EL1 = 0xc100,
+    HV_SYS_REG_TTBR1_EL1 = 0xc101,
+    HV_SYS_REG_TCR_EL1 = 0xc102,
+    HV_SYS_REG_APIAKEYLO_EL1 = 0xc108,
+    HV_SYS_REG_APIAKEYHI_EL1 = 0xc109,
+    HV_SYS_REG_APIBKEYLO_EL1 = 0xc10a,
+    HV_SYS_REG_APIBKEYHI_EL1 = 0xc10b,
+    HV_SYS_REG_APDAKEYLO_EL1 = 0xc110,
+    HV_SYS_REG_APDAKEYHI_EL1 = 0xc111,
+    HV_SYS_REG_APDBKEYLO_EL1 = 0xc112,
+    HV_SYS_REG_APDBKEYHI_EL1 = 0xc113,
+    HV_SYS_REG_APGAKEYLO_EL1 = 0xc118,
+    HV_SYS_REG_APGAKEYHI_EL1 = 0xc119,
+    HV_SYS_REG_SPSR_EL1 = 0xc200,
+    HV_SYS_REG_ELR_EL1 = 0xc201,
+    HV_SYS_REG_SP_EL0 = 0xc208,
+    HV_SYS_REG_AFSR0_EL1 = 0xc288,
+    HV_SYS_REG_AFSR1_EL1 = 0xc289,
+    HV_SYS_REG_ESR_EL1 = 0xc290,
+    HV_SYS_REG_FAR_EL1 = 0xc300,
+    HV_SYS_REG_PAR_EL1 = 0xc3a0,
+    HV_SYS_REG_MAIR_EL1 = 0xc510,
+    HV_SYS_REG_AMAIR_EL1 = 0xc518,
+    HV_SYS_REG_VBAR_EL1 = 0xc600,
+    HV_SYS_REG_CONTEXTIDR_EL1 = 0xc681,
+    HV_SYS_REG_TPIDR_EL1 = 0xc684,
+    HV_SYS_REG_CNTKCTL_EL1 = 0xc708,
+    HV_SYS_REG_CSSELR_EL1 = 0xd000,
+    HV_SYS_REG_TPIDR_EL0 = 0xde82,
+    HV_SYS_REG_TPIDRRO_EL0 = 0xde83,
+    HV_SYS_REG_CNTV_CTL_EL0 = 0xdf19,
+    HV_SYS_REG_CNTV_CVAL_EL0 = 0xdf1a,
+    HV_SYS_REG_SP_EL1 = 0xe208,
+);
+
+/*!
+ @abstract    Injected interrupt type.
+ @discussion  Passed to hv_vcpu_get_interrupt_level and hv_vcpu_set_interrupt_level to get
+              and set virtual interrupt levels.
+*/
+OS_ENUM(hv_interrupt_type, uint32_t,
+    /*! Corresponds to an ARM IRQ .*/
+    HV_INTERRUPT_TYPE_IRQ,
+
+    /*! Corresponds to an ARM FIQ. */
+    HV_INTERRUPT_TYPE_FIQ,
+);
+
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vm.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vm.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vm.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vm.h	2020-07-17 06:22:43.000000000 -0400
@@ -0,0 +1,96 @@
+/*
+ *  hv_vm.h
+ *  Hypervisor Framework
+ *
+ *  Copyright (c) 2018-2020 Apple Inc. All rights reserved.
+ */
+
+#pragma once
+
+#ifdef __arm64__
+
+#include <Hypervisor/hv_base.h>
+#include <Hypervisor/hv_vm_types.h>
+
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
+
+/*!
+ * @function   hv_vm_get_max_vcpu_count
+ * @abstract   Return the max number of vcpus supported.
+ * @param      max_vcpu_count  pointer to the max vcpu count.
+ * @result     0 on success or error code
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vm_get_max_vcpu_count(uint32_t *max_vcpu_count);
+
+/*!
+ * @function   hv_vm_create
+ * @abstract   Creates a VM instance for the current process.
+ * @param      config Configuration. Pass NULL for the default configuration.
+ * @result     0 on success or error code
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vm_create(hv_vm_config_t _Nullable config);
+
+/*!
+ * @function   hv_vm_destroy
+ * @abstract   Destroys the VM instance associated with the current process.
+ * @result     0 on success or error code
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vm_destroy(void);
+
+/*!
+ * @function   hv_vm_map
+ * @abstract   Maps a region in the virtual address space of the current process
+ *             into the guest physical address space of the VM.
+ * @param      addr   Page aligned virtual address in the current process
+ * @param      ipa    Page aligned address in the guest physical address space
+ * @param      size   Size in bytes of the region to be mapped (must be a multiple of the page size)
+ * @param      flags  READ, WRITE and EXECUTE permissions of the region
+ * @result     0 on success or error code
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vm_map(void *addr, hv_ipa_t ipa, size_t size, hv_memory_flags_t flags);
+
+/*!
+ * @function   hv_vm_unmap
+ * @abstract   Unmaps a region in the guest physical address space of the VM.
+ * @param      ipa   Page aligned address in the guest physical address space
+ * @param      size  Size in bytes of the region to be unmapped (must be a multiple of the page size)
+ * @result     0 on success or error code
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vm_unmap(hv_ipa_t ipa, size_t size);
+
+/*!
+ * @function   hv_vm_protect
+ * @abstract   Modifies the permissions of a region in the guest physical
+ *             address space of the VM.
+ * @param      ipa    Page aligned address in the guest physical address space
+ * @param      size   Size in bytes of the region to be modified (must be a multiple of the page size)
+ * @param      flags  New READ, WRITE and EXECUTE permissions of the region
+ * @result     0 on success or error code
+ */
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
+OS_EXPORT
+hv_return_t
+hv_vm_protect(hv_ipa_t ipa, size_t size, hv_memory_flags_t flags);
+
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vm_types.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vm_types.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vm_types.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vm_types.h	2020-07-17 02:24:41.000000000 -0400
@@ -0,0 +1,48 @@
+/*
+ *  hv_vm_types.h
+ *  Hypervisor Framework
+ *
+ *  Copyright (c) 2018-2020 Apple Inc. All rights reserved.
+ */
+
+#pragma once
+
+#ifdef __arm64__
+
+#include <Hypervisor/hv_base.h>
+#include <arm64/hv/hv_kern_types.h>
+
+OS_ASSUME_NONNULL_BEGIN
+
+__BEGIN_DECLS
+
+/*!
+* @typedef hv_vm_config_t
+*
+* @abstract
+* Configuration for hv_vm_create().
+*/
+#if OS_OBJECT_USE_OBJC
+OS_OBJECT_DECL(hv_vm_config);
+#else // OS_OBJECT_USE_OBJC
+typedef struct hv_vm_config_s *hv_vm_config_t;
+#endif // OS_OBJECT_USE_OBJC
+
+/*!
+ * @typedef    hv_ipa_t
+ * @abstract   Type of an Intermediate Physical Address (a guest physical address)
+ */
+typedef uint64_t hv_ipa_t;
+
+/*!
+ * @enum       hv_memory_flags_t
+ * @abstract   Guest physical memory region permissions for hv_vm_map()
+ *             and hv_vm_protect()
+ */
+typedef uint64_t hv_memory_flags_t;
+
+__END_DECLS
+
+OS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h	2020-06-06 06:02:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h	2020-07-17 06:22:43.000000000 -0400
@@ -8,6 +8,7 @@
 #ifndef __HYPERVISOR_HV_VMX__
 #define __HYPERVISOR_HV_VMX__
 
+#ifdef __x86_64__
 
 #include <Availability.h>
 
@@ -18,7 +19,7 @@
 
 #define __HV_10_10 __API_AVAILABLE(macos(10.10))
 #define __HV_10_15 __API_AVAILABLE(macos(10.15))
-#define __HV_10_16 __API_AVAILABLE(macos(10.16))
+#define __HV_10_16 __API_AVAILABLE(macos(11.0))
 
 OS_ASSUME_NONNULL_BEGIN
 
@@ -47,7 +48,18 @@
  * @param      value  Value of the VMCS field to be written
  * @result     0 on success or error code
  * @discussion
- *             See Documentation for a list of supported VMCS fields
+ *             Writes to the given VMCS field.
+ *
+ *             The masks returned by hv_vmx_vcpu_get_cap_write_vmcs
+ *             will apply, see its documentation for the semantics of these
+ *             masks.
+ *             When writing, any bits that do not correspond to the
+ *             masks may cause this function to fail. For fields that are
+ *             scalar values instead of bit fields, the caller may assume
+ *             that the masks are set appropriately to allow for any
+ *             scalar within the allowed range.
+ *
+ *             See Documentation for a list of supported VMCS fields.
  *
  *             Must be called by the owning thread
  */
@@ -55,6 +67,36 @@
 	uint64_t value) __HV_10_10;
 
 /*!
+ * @function   hv_vmx_vcpu_get_cap_write_vmcs
+ * @abstract   Returns the allowed-0 and allowed-1 masks for a VMCS field of a vCPU
+ * @param      vcpu   vCPU ID
+ * @param      field  ID of the VMCS field for which to return capabilities
+ * @param      allowed_0  Pointer to the VMCS allowed 0 mask (written on success)
+ * @param      allowed_1  Pointer to the VMCS allowed 1 mask (written on success)
+ * @result     0 on success or error code
+ * @discussion
+ *             Returns the constraints imposed by the Hypervisor framework on
+ *             the given VMCS field, in the form of allowed_0 and allowed_1 masks,
+ *             indicating what bit values may be set when writing the given VMCS field.
+ *
+ *             When writing to a VMCS field, the caller is allowed to set bits that are
+ *             0 in its allowed_0 mask to 0, and bits that are 1 in its allowed_1 mask
+ *             to 1. This means:
+ *
+ *             allowed_0 = 0, allowed_1 = 0 -> must be NOT SET
+ *             allowed_0 = 0, allowed_1 = 1 -> can be either
+ *             allowed_0 = 1, allowed_1 = 0 -> undefined (should not happen)
+ *             allowed_0 = 1, allowed_1 = 1 -> must be SET
+ *
+ *             See Documentation for a list of supported VMCS fields
+ *
+ *             Must be called by the owning thread
+ */
+extern hv_return_t hv_vmx_vcpu_get_cap_write_vmcs(hv_vcpuid_t vcpu, uint32_t field,
+    uint64_t *allowed_0, uint64_t *allowed_1) __HV_10_16;
+
+
+/*!
  * @function   hv_vmx_vcpu_read_shadow_vmcs
  * @abstract   Returns the current value of a shadow VMCS field of a vCPU
  * @param      vcpu   vCPU ID
@@ -199,5 +241,6 @@
 #undef __HV_10_15
 #undef __HV_10_16
 
+#endif /* __x86_64__ */
 
 #endif /* __HYPERVISOR_HV_VMX__ */

```