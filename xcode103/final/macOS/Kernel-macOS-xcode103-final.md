#Kernel.framework

``` diff
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/IOKit/bluetooth/Bluetooth.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/bluetooth/Bluetooth.h
--- /tmp/28951-8561/Kernel.framework/Headers/IOKit/bluetooth/Bluetooth.h	2019-07-22 14:16:55.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/bluetooth/Bluetooth.h	2019-06-23 23:39:32.000000000 -0500
@@ -1312,6 +1312,14 @@
 	BluetoothHCILinkQuality			qualityValue;
 };
 
+typedef	uint8_t										        BluetoothHCIEncryptionKeySize;
+typedef struct BluetoothHCIEncryptionKeySizeInfo			BluetoothHCIEncryptionKeySizeInfo;
+struct BluetoothHCIEncryptionKeySizeInfo
+{
+	BluetoothConnectionHandle		        handle;
+	BluetoothHCIEncryptionKeySize			keySize;
+};
+        
 typedef uint8_t	BluetoothHCIRole;
 typedef struct	BluetoothHCIRoleInfo					BluetoothHCIRoleInfo;
 struct BluetoothHCIRoleInfo
@@ -1705,7 +1713,8 @@
 	kBluetoothTransportTypeUSB		= 0x01,
 	kBluetoothTransportTypePCCard	= 0x02,
 	kBluetoothTransportTypePCICard	= 0x03,
-	kBluetoothTransportTypeUART		= 0x04
+	kBluetoothTransportTypeUART		= 0x04,
+    kBluetoothTransportTypePCIe     = 0x05
 };
 
 // Inquiries
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/IOKit/graphics/GTraceTypes.hpp /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/GTraceTypes.hpp
--- /tmp/28951-8561/Kernel.framework/Headers/IOKit/graphics/GTraceTypes.hpp	2019-03-11 22:50:56.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/GTraceTypes.hpp	2019-06-20 20:58:24.000000000 -0500
@@ -50,6 +50,14 @@
 #define GPACKBITS(shift, value) \
     (MAKEGTRACEARG(value) & ((1ULL << (shift)) - 1))
 
+/* GPACKBIT
+ * value: boolean value
+ * bitidx: index of bit in uint64_t result; valid range: [0, 63] */
+#define GPACKBIT(bitidx, value) \
+    MAKEGTRACEARG((static_cast<bool>(value)) ? (1ULL << (bitidx)) : 0)
+#define GUNPACKBIT(bitidx, value) \
+    static_cast<bool>(MAKEGTRACEARG(value) & (1ULL << (bitidx)))
+
 /* GPACKUINT8T
  * value: uint8_t value
  * ui8idx: index of uint8_t in uint64_t result; valid range: [0, 7] */
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h
--- /tmp/28951-8561/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2019-07-22 14:16:55.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2019-06-20 20:58:24.000000000 -0500
@@ -464,6 +464,9 @@
     virtual bool didTerminate( IOService * provider, IOOptionBits options, bool * defer ) APPLE_KEXT_OVERRIDE;
     virtual void free() APPLE_KEXT_OVERRIDE;
     virtual IOWorkLoop * getWorkLoop() const APPLE_KEXT_OVERRIDE;
+#ifndef _OPEN_SOURCE_
+    virtual IOReturn setProperties(OSObject* properties) APPLE_KEXT_OVERRIDE;
+#endif
 
     IOWorkLoop * getGraphicsSystemWorkLoop() const;
     IOWorkLoop * getControllerWorkLoop() const;
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h
--- /tmp/28951-8561/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2019-07-22 14:16:55.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2019-06-20 20:58:24.000000000 -0500
@@ -911,6 +911,7 @@
     kConnectionEnable                   = 'enab',
     kConnectionCheckEnable              = 'cena',
     kConnectionProbe                    = 'prob',
+    kConnectionIgnore                   = '\0igr',
     kConnectionChanged                  = 'chng',
     kConnectionPower                    = 'powr',
     kConnectionPostWake                 = 'pwak',
@@ -1230,7 +1231,7 @@
     // MCCS
     kIOFBMCCSInterruptType                  = 'mccs',
     // early vram notification
-    kIOFBWakeInterruptType                  = 'vwak'
+    kIOFBWakeInterruptType                  = 'vwak',
 };
 
 // IOAppleTimingID's
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/i386/_mcontext.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/_mcontext.h
--- /tmp/28951-8561/Kernel.framework/Headers/i386/_mcontext.h	2019-07-22 14:16:54.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/_mcontext.h	2019-06-20 20:48:08.000000000 -0500
@@ -101,6 +101,14 @@
 	_STRUCT_X86_FLOAT_STATE64       __fs;
 };
 
+#define _STRUCT_MCONTEXT64_FULL      struct __darwin_mcontext64_full
+_STRUCT_MCONTEXT64_FULL
+{
+	_STRUCT_X86_EXCEPTION_STATE64   __es;
+	_STRUCT_X86_THREAD_FULL_STATE64 __ss;
+	_STRUCT_X86_FLOAT_STATE64       __fs;
+};
+
 #define _STRUCT_MCONTEXT_AVX64  struct __darwin_mcontext_avx64
 _STRUCT_MCONTEXT_AVX64
 {
@@ -109,6 +117,14 @@
 	_STRUCT_X86_AVX_STATE64         __fs;
 };
 
+#define _STRUCT_MCONTEXT_AVX64_FULL  struct __darwin_mcontext_avx64_full
+_STRUCT_MCONTEXT_AVX64_FULL
+{
+	_STRUCT_X86_EXCEPTION_STATE64   __es;
+	_STRUCT_X86_THREAD_FULL_STATE64 __ss;
+	_STRUCT_X86_AVX_STATE64         __fs;
+};
+
 #if defined(_STRUCT_X86_AVX512_STATE64)
 #define _STRUCT_MCONTEXT_AVX512_64      struct __darwin_mcontext_avx512_64
 _STRUCT_MCONTEXT_AVX512_64
@@ -117,6 +133,14 @@
 	_STRUCT_X86_THREAD_STATE64      __ss;
 	_STRUCT_X86_AVX512_STATE64      __fs;
 };
+
+#define _STRUCT_MCONTEXT_AVX512_64_FULL      struct __darwin_mcontext_avx512_64_full
+_STRUCT_MCONTEXT_AVX512_64_FULL
+{
+	_STRUCT_X86_EXCEPTION_STATE64   __es;
+	_STRUCT_X86_THREAD_FULL_STATE64 __ss;
+	_STRUCT_X86_AVX512_STATE64      __fs;
+};
 #endif /* _STRUCT_X86_AVX512_STATE64 */
 
 #else /* !__DARWIN_UNIX03 */
@@ -128,6 +152,14 @@
 	_STRUCT_X86_FLOAT_STATE64       fs;
 };
 
+#define _STRUCT_MCONTEXT64_FULL      struct mcontext64_full
+_STRUCT_MCONTEXT64_FULL
+{
+	_STRUCT_X86_EXCEPTION_STATE64   es;
+	_STRUCT_X86_THREAD_FULL_STATE64 ss;
+	_STRUCT_X86_FLOAT_STATE64       fs;
+};
+
 #define _STRUCT_MCONTEXT_AVX64  struct mcontext_avx64
 _STRUCT_MCONTEXT_AVX64
 {
@@ -136,6 +168,14 @@
 	_STRUCT_X86_AVX_STATE64         fs;
 };
 
+#define _STRUCT_MCONTEXT_AVX64_FULL  struct mcontext_avx64_full
+_STRUCT_MCONTEXT_AVX64_FULL
+{
+	_STRUCT_X86_EXCEPTION_STATE64   es;
+	_STRUCT_X86_THREAD_FULL_STATE64 ss;
+	_STRUCT_X86_AVX_STATE64         fs;
+};
+
 #if defined(_STRUCT_X86_AVX512_STATE64)
 #define _STRUCT_MCONTEXT_AVX512_64      struct mcontext_avx512_64
 _STRUCT_MCONTEXT_AVX512_64
@@ -144,6 +184,14 @@
 	_STRUCT_X86_THREAD_STATE64      ss;
 	_STRUCT_X86_AVX512_STATE64      fs;
 };
+
+#define _STRUCT_MCONTEXT_AVX512_64_FULL      struct mcontext_avx512_64_full
+_STRUCT_MCONTEXT_AVX512_64_FULL
+{
+	_STRUCT_X86_EXCEPTION_STATE64   es;
+	_STRUCT_X86_THREAD_FULL_STATE64 ss;
+	_STRUCT_X86_AVX512_STATE64      fs;
+};
 #endif /* _STRUCT_X86_AVX512_STATE64 */
 
 #endif /* __DARWIN_UNIX03 */
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/i386/cpuid.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h
--- /tmp/28951-8561/Kernel.framework/Headers/i386/cpuid.h	2019-07-22 14:16:54.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h	2019-06-20 20:48:08.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2006 Apple Computer, Inc. All rights reserved.
+ * Copyright (c) 2000-2019 Apple Computer, Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
@@ -39,6 +39,7 @@
 
 #include <sys/appleapiopts.h>
 
+
 #ifdef __APPLE_API_PRIVATE
 
 #define CPUID_VID_INTEL         "GenuineIntel"
@@ -125,34 +126,61 @@
  */
 #define CPUID_LEAF7_FEATURE_RDWRFSGS _Bit(0)    /* FS/GS base read/write */
 #define CPUID_LEAF7_FEATURE_TSCOFF   _Bit(1)    /* TSC thread offset */
+#define CPUID_LEAF7_FEATURE_SGX      _Bit(2)    /* Software Guard eXtensions */
 #define CPUID_LEAF7_FEATURE_BMI1     _Bit(3)    /* Bit Manipulation Instrs, set 1 */
 #define CPUID_LEAF7_FEATURE_HLE      _Bit(4)    /* Hardware Lock Elision*/
 #define CPUID_LEAF7_FEATURE_AVX2     _Bit(5)    /* AVX2 Instructions */
+#define CPUID_LEAF7_FEATURE_FDPEO    _Bit(6)    /* x87 FPU Data Pointer updated only on x87 exceptions */
 #define CPUID_LEAF7_FEATURE_SMEP     _Bit(7)    /* Supervisor Mode Execute Protect */
 #define CPUID_LEAF7_FEATURE_BMI2     _Bit(8)    /* Bit Manipulation Instrs, set 2 */
 #define CPUID_LEAF7_FEATURE_ERMS     _Bit(9)    /* Enhanced Rep Movsb/Stosb */
 #define CPUID_LEAF7_FEATURE_INVPCID  _Bit(10)   /* INVPCID intruction, TDB */
 #define CPUID_LEAF7_FEATURE_RTM      _Bit(11)   /* RTM */
-#define CPUID_LEAF7_FEATURE_RDSEED   _Bit(18)   /* RDSEED Instruction */
-#define CPUID_LEAF7_FEATURE_ADX      _Bit(19)   /* ADX Instructions */
-#define CPUID_LEAF7_FEATURE_SMAP     _Bit(20)   /* Supervisor Mode Access Protect */
-#define CPUID_LEAF7_FEATURE_SGX      _Bit(2)    /* Software Guard eXtensions */
 #define CPUID_LEAF7_FEATURE_PQM      _Bit(12)   /* Platform Qos Monitoring */
 #define CPUID_LEAF7_FEATURE_FPU_CSDS _Bit(13)   /* FPU CS/DS deprecation */
 #define CPUID_LEAF7_FEATURE_MPX      _Bit(14)   /* Memory Protection eXtensions */
 #define CPUID_LEAF7_FEATURE_PQE      _Bit(15)   /* Platform Qos Enforcement */
-#define CPUID_LEAF7_FEATURE_CLFSOPT  _Bit(23)   /* CLFSOPT */
-#define CPUID_LEAF7_FEATURE_IPT      _Bit(25)   /* Intel Processor Trace */
-#define CPUID_LEAF7_FEATURE_SHA      _Bit(29)   /* SHA instructions */
 #define CPUID_LEAF7_FEATURE_AVX512F  _Bit(16)   /* AVX512F instructions */
 #define CPUID_LEAF7_FEATURE_AVX512DQ _Bit(17)   /* AVX512DQ instructions */
+#define CPUID_LEAF7_FEATURE_RDSEED   _Bit(18)   /* RDSEED Instruction */
+#define CPUID_LEAF7_FEATURE_ADX      _Bit(19)   /* ADX Instructions */
+#define CPUID_LEAF7_FEATURE_SMAP     _Bit(20)   /* Supervisor Mode Access Protect */
 #define CPUID_LEAF7_FEATURE_AVX512IFMA _Bit(21) /* AVX512IFMA instructions */
+#define CPUID_LEAF7_FEATURE_CLFSOPT  _Bit(23)   /* CLFSOPT */
+#define CPUID_LEAF7_FEATURE_CLWB     _Bit(24)   /* CLWB */
+#define CPUID_LEAF7_FEATURE_IPT      _Bit(25)   /* Intel Processor Trace */
 #define CPUID_LEAF7_FEATURE_AVX512CD _Bit(28)   /* AVX512CD instructions */
+#define CPUID_LEAF7_FEATURE_SHA      _Bit(29)   /* SHA instructions */
 #define CPUID_LEAF7_FEATURE_AVX512BW _Bit(30)   /* AVX512BW instructions */
 #define CPUID_LEAF7_FEATURE_AVX512VL _Bit(31)   /* AVX512VL instructions */
 
 #define CPUID_LEAF7_FEATURE_PREFETCHWT1 _HBit(0)/* Prefetch Write/T1 hint */
 #define CPUID_LEAF7_FEATURE_AVX512VBMI  _HBit(1)/* AVX512VBMI instructions */
+#define CPUID_LEAF7_FEATURE_UMIP        _HBit(2) /* User Mode Instruction Prevention */
+#define CPUID_LEAF7_FEATURE_PKU         _HBit(3) /* Protection Keys for Usermode */
+#define CPUID_LEAF7_FEATURE_OSPKE       _HBit(4) /* OS has enabled PKE */
+#define CPUID_LEAF7_FEATURE_WAITPKG     _HBit(5) /* WAITPKG instructions */
+#define CPUID_LEAF7_FEATURE_GFNI        _HBit(8) /* Galois Field New Instructions */
+#define CPUID_LEAF7_FEATURE_AVX512VPCDQ _HBit(14) /* AVX512 VPOPCNTDQ instruction */
+#define CPUID_LEAF7_FEATURE_RDPID       _HBit(22) /* RDPID and IA32_TSC_AUX */
+#define CPUID_LEAF7_FEATURE_CLDEMOTE    _HBit(25) /* Cache line demote */
+#define CPUID_LEAF7_FEATURE_MOVDIRI     _HBit(27) /* MOVDIRI instruction */
+#define CPUID_LEAF7_FEATURE_MOVDIRI64B  _HBit(28) /* MOVDIRI64B instruction */
+#define CPUID_LEAF7_FEATURE_SGXLC       _HBit(30) /* SGX Launch Configuration */
+
+/*
+ * Values in EDX returned by CPUID Leaf 7, subleaf 0
+ */
+#define CPUID_LEAF7_EXTFEATURE_AVX5124VNNIW     _Bit(2)         /* AVX512_4VNNIW */
+#define CPUID_LEAF7_EXTFEATURE_AVX5124FMAPS     _Bit(3)         /* AVX512_4FMAPS */
+#define CPUID_LEAF7_EXTFEATURE_MDCLEAR          _Bit(10)        /* Overloaded VERW / L1D_FLUSH */
+#define CPUID_LEAF7_EXTFEATURE_TSXFA            _Bit(13)        /* TSX RTM_FORCE_ABORT MSR */
+#define CPUID_LEAF7_EXTFEATURE_IBRS             _Bit(26)        /* IBRS / IBPB */
+#define CPUID_LEAF7_EXTFEATURE_STIBP            _Bit(27)        /* Single Thread Indirect Branch Predictors */
+#define CPUID_LEAF7_EXTFEATURE_L1DF             _Bit(28)        /* L1D_FLUSH MSR */
+#define CPUID_LEAF7_EXTFEATURE_ACAPMSR          _Bit(29)        /* ARCH_CAP MSR */
+#define CPUID_LEAF7_EXTFEATURE_CCAPMSR          _Bit(30)        /* CORE_CAP MSR */
+#define CPUID_LEAF7_EXTFEATURE_SSBD             _Bit(31)        /* Speculative Store Bypass Disable */
 
 /*
  * The CPUID_EXTFEATURE_XXX values define 64-bit values
@@ -227,7 +255,7 @@
 #define CPUID_MODEL_SKYLAKE_W           0x55
 #define PLATID_XEON_SP_1                0x00
 #define PLATID_XEON_SP_2                0x07
-#define IS_XEON_SP(platid)              ((platid) == PLATID_XEON_SP_1 || (platid) == PLATID_XEON_SP_2)
+#define PLATID_MAYBE_XEON_SP            0x01
 #define CPUID_MODEL_KABYLAKE            0x8E
 #define CPUID_MODEL_KABYLAKE_ULT        0x8E
 #define CPUID_MODEL_KABYLAKE_ULX        0x8E
@@ -409,6 +437,7 @@
 	cpuid_arch_perf_leaf_t  *cpuid_arch_perf_leafp;
 	cpuid_xsave_leaf_t      *cpuid_xsave_leafp;
 	uint64_t                cpuid_leaf7_features;
+	uint64_t                cpuid_leaf7_extfeatures;
 	cpuid_tsc_leaf_t        cpuid_tsc_leaf;
 	cpuid_xsave_leaf_t      cpuid_xsave_leaf[2];
 } i386_cpu_info_t;
@@ -429,10 +458,12 @@
 extern char *           cpuid_get_feature_names(uint64_t, char *, unsigned);
 extern char *           cpuid_get_extfeature_names(uint64_t, char *, unsigned);
 extern char *           cpuid_get_leaf7_feature_names(uint64_t, char *, unsigned);
+extern char *           cpuid_get_leaf7_extfeature_names(uint64_t, char *, unsigned);
 
 extern uint64_t         cpuid_features(void);
 extern uint64_t         cpuid_extfeatures(void);
 extern uint64_t         cpuid_leaf7_features(void);
+extern uint64_t         cpuid_leaf7_extfeatures(void);
 extern uint32_t         cpuid_family(void);
 extern uint32_t         cpuid_cpufamily(void);
 
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/i386/machine_routines.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/machine_routines.h
--- /tmp/28951-8561/Kernel.framework/Headers/i386/machine_routines.h	2019-07-22 14:16:54.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/machine_routines.h	2019-06-20 20:48:08.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2009 Apple Inc. All rights reserved.
+ * Copyright (c) 2000-2019 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/i386/proc_reg.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/proc_reg.h
--- /tmp/28951-8561/Kernel.framework/Headers/i386/proc_reg.h	2019-07-22 14:16:54.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/proc_reg.h	2019-06-20 20:48:08.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2012 Apple Inc. All rights reserved.
+ * Copyright (c) 2000-2019 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
@@ -446,7 +446,7 @@
 	__asm__ volatile("wrmsr" : : "c" (msr), "a" (lo), "d" (hi))
 
 #define rdtsc(lo, hi) \
-	__asm__ volatile("lfence; rdtsc; lfence" : "=a" (lo), "=d" (hi))
+	__asm__ volatile("lfence; rdtsc" : "=a" (lo), "=d" (hi))
 
 #define rdtsc_nofence(lo, hi) \
 	__asm__ volatile("rdtsc" : "=a" (lo), "=d" (hi))
@@ -544,6 +544,17 @@
 #define MSR_IA32_MPERF                          0xE7
 #define MSR_IA32_APERF                          0xE8
 
+#define MSR_IA32_ARCH_CAPABILITIES              0x10a
+#define         MSR_IA32_ARCH_CAPABILITIES_RDCL_NO      (1ULL << 0)
+#define         MSR_IA32_ARCH_CAPABILITIES_IBRS_ALL     (1ULL << 1)
+#define         MSR_IA32_ARCH_CAPABILITIES_RSBA         (1ULL << 2)
+#define         MSR_IA32_ARCH_CAPABILITIES_L1DF_NO      (1ULL << 3)
+#define         MSR_IA32_ARCH_CAPABILITIES_SSB_NO       (1ULL << 4)
+#define         MSR_IA32_ARCH_CAPABILITIES_MDS_NO       (1ULL << 5)
+
+#define MSR_IA32_TSX_FORCE_ABORT                0x10f
+#define         MSR_IA32_TSXFA_RTM_FORCE_ABORT  (1ULL << 0)     /* Bit 0 */
+
 #define MSR_IA32_BBL_CR_CTL                     0x119
 
 #define MSR_IA32_SYSENTER_CS                    0x174
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/kern/thread.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread.h
--- /tmp/28951-8561/Kernel.framework/Headers/kern/thread.h	2019-07-22 14:16:53.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread.h	2019-06-20 20:48:09.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2016 Apple Inc. All rights reserved.
+ * Copyright (c) 2000-2019 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/libkern/c++/OSSymbol.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSSymbol.h
--- /tmp/28951-8561/Kernel.framework/Headers/libkern/c++/OSSymbol.h	2019-07-22 14:16:58.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSSymbol.h	2019-06-20 20:48:09.000000000 -0500
@@ -304,6 +304,43 @@
  */
 	static const OSSymbol * withCStringNoCopy(const char * cString);
 
+/*!
+ * @function existingSymbolForString
+ *
+ * @abstract
+ * Returns an existing OSSymbol for the given OSString.
+ *
+ * @param aString   The OSString Object to look up.
+ *
+ * @result
+ * An existing instance of OSSymbol representing
+ * the same characters as <code>aString</code>;
+ * <code>NULL</code> if none is found.
+ *
+ * @discussion
+ * The returned OSSymbol object is returned with an incremented refcount
+ * that needs to be released.
+ */
+	static const OSSymbol* existingSymbolForString(const OSString *aString);
+
+/*!
+ * @function existingSymbolForCString
+ *
+ * @abstract
+ * Returns an existing OSSymbol for the given C string.
+ *
+ * @param aCString   The C string to look up.
+ *
+ * @result
+ * An existing instance of OSSymbol representing
+ * the same characters as <code>aString</code>;
+ * <code>NULL</code> if none is found.
+ *
+ * @discussion
+ * The returned OSSymbol object is returned with an incremented refcount
+ * that needs to be released.
+ */
+	static const OSSymbol* existingSymbolForCString(const char *aCString);
 
 /*!
  * @function isEqualTo
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/libkern/version.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/version.h
--- /tmp/28951-8561/Kernel.framework/Headers/libkern/version.h	2019-07-22 14:16:58.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/version.h	2019-06-20 20:48:09.000000000 -0500
@@ -35,7 +35,7 @@
 /* VERSION_MINOR, version_minor is an integer that represents the minor version
  * of the kernel
  */
-#define VERSION_MINOR		5
+#define VERSION_MINOR		7
 
 /* VERSION_VARIANT, version_variant is a string that contains the revision,
  * stage, and prerelease level of the kernel
@@ -67,7 +67,7 @@
 #define	OSTYPE		"Darwin"
 
 /* OSRELEASE, osrelease, is a string as returned by uname -r */
-#define OSRELEASE	"18.5.0"
+#define OSRELEASE	"18.7.0"
 
 #ifndef ASSEMBLER
 
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/mach/i386/_structs.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/_structs.h
--- /tmp/28951-8561/Kernel.framework/Headers/mach/i386/_structs.h	2019-07-22 14:16:57.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/_structs.h	2019-06-20 20:48:10.000000000 -0500
@@ -688,6 +688,7 @@
 	__uint64_t			__ds;
 	__uint64_t			__es;
 	__uint64_t			__ss;
+	__uint64_t			__gsbase;
 };
 #else /* !__DARWIN_UNIX03 */
 #define	_STRUCT_X86_THREAD_FULL_STATE64	struct x86_thread_full_state64
@@ -697,6 +698,7 @@
 	__uint64_t			ds;
 	__uint64_t			es;
 	__uint64_t			ss;
+	__uint64_t			gsbase;
 };
 #endif /* !__DARWIN_UNIX03 */
 
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/mach/machine/sdt.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/sdt.h
--- /tmp/28951-8561/Kernel.framework/Headers/mach/machine/sdt.h	2019-07-22 14:16:57.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/sdt.h	2019-06-20 20:48:10.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2007 Apple Inc. All rights reserved.
+ * Copyright (c) 2007-2019 Apple Inc. All rights reserved.
  */
 /*
  * CDDL HEADER START
@@ -245,6 +245,12 @@
 #define DTRACE_PHYSLAT3(name, type1, arg1, type2, arg2, type3, arg3)            \
 	DTRACE_PROBE3(__sdt_, name, arg1, arg2, arg3);
 
+#define DTRACE_PHYSLAT4(name, type1, arg1, type2, arg2, type3, arg3, type4, arg4)        \
+	DTRACE_PROBE4(__sdt_, name, arg1, arg2, arg3, arg4);
+
+#define DTRACE_PHYSLAT5(name, type1, arg1, type2, arg2, type3, arg3, type4, arg4, type5, arg5)  \
+	DTRACE_PROBE5(__sdt_, name, arg1, arg2, arg3, arg4, arg5);
+
 #define DTRACE_VM(name)                                                 \
 	DTRACE_PROBE(__vminfo_, name)
 
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/mach/vm_param.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_param.h
--- /tmp/28951-8561/Kernel.framework/Headers/mach/vm_param.h	2019-07-22 14:16:57.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_param.h	2019-06-20 20:48:12.000000000 -0500
@@ -245,6 +245,15 @@
  */
 #define ANON_CHUNK_SIZE (128ULL * 1024 * 1024) /* 128MB */
 
+/*
+ * The 'medium' malloc allocator would like its regions
+ * to be chunked up into MALLOC_MEDIUM_CHUNK_SIZE chunks
+ * and backed by different objects. This avoids contention
+ * on a single large object and showed solid improvements on high
+ * core machines with workloads involving video and graphics processing.
+ */
+#define MALLOC_MEDIUM_CHUNK_SIZE (8ULL * 1024 * 1024) /* 8 MB */
+
 
 extern vm_size_t        page_size;
 extern vm_size_t        page_mask;
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/net/if_media.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/if_media.h
--- /tmp/28951-8561/Kernel.framework/Headers/net/if_media.h	2019-07-22 14:16:54.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/if_media.h	2019-06-20 20:48:13.000000000 -0500
@@ -25,12 +25,12 @@
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
  */
-/*	$NetBSD: if_media.h,v 1.3 1997/03/26 01:19:27 thorpej Exp $	*/
+/* $NetBSD: if_media.h,v 1.3 1997/03/26 01:19:27 thorpej Exp $ */
 /* $FreeBSD: src/sys/net/if_media.h,v 1.9.2.1 2001/07/04 00:12:38 brooks Exp $ */
 
 /*
  * Copyright (c) 1997
- *	Jonathan Stone and Jason R. Thorpe.  All rights reserved.
+ * Jonathan Stone and Jason R. Thorpe.  All rights reserved.
  *
  * This software is derived from information provided by Matt Thomas.
  *
@@ -44,8 +44,8 @@
  *    documentation and/or other materials provided with the distribution.
  * 3. All advertising materials mentioning features or use of this software
  *    must display the following acknowledgement:
- *	This product includes software developed by Jonathan Stone
- *	and Jason R. Thorpe for the NetBSD Project.
+ *    This product includes software developed by Jonathan Stone
+ *     and Jason R. Thorpe for the NetBSD Project.
  * 4. The names of the authors may not be used to endorse or promote products
  *    derived from this software without specific prior written permission.
  *
@@ -83,17 +83,26 @@
  * if_media Options word:
  *	Bits	Use
  *	----	-------
- *	0-4	    Media subtype
- *	5-7     Media type
+ *	0-4	Media variant
+ *	5-7	Media type
  *	8-15	Type specific options
- *	16-19	RFU
+ *	16-19	Extended media variant bits
  *	20-27	Shared (global) options
  *	28-31	Instance
  */
 
 /*
  * Ethernet
+ *
+ * In order to use more than 31 subtypes, Ethernet uses the extended media
+ * variant bits
+ *
+ * The extended media variant bits are not backward compatible so they
+ * must not be used by kernel extensions like ifnet and drivers that
+ * are to be deployed on older system versions
  */
+#define IFM_X(x) IFM_X_SUBTYPE(x)   /* internal shorthand */
+
 #define IFM_ETHER       0x00000020
 #define IFM_10_T        3               /* 10BaseT - RJ45 */
 #define IFM_10_2        4               /* 10Base2 - Thinnet */
@@ -123,23 +132,94 @@
 #define IFM_10G_CR1     28              /* 10GBase-CR1 Twinax splitter */
 #define IFM_10G_ER      29              /* 10GBase-ER */
 #define IFM_20G_KR2     30              /* 20GBase-KR2 backplane */
-#define IFM_25G_CR      31              /* 25GBase-CR */
-#define IFM_25G_KR      32              /* 25GBase-KR */
-#define IFM_25G_SR      33              /* 25GBase-SR */
-#define IFM_25G_LR      34              /* 25GBase-LR */
-#define IFM_40G_CR4     35              /* 40GBase-CR4 */
-#define IFM_40G_SR4     36              /* 40GBase-SR4 */
-#define IFM_40G_LR4     37              /* 40GBase-LR4 */
-#define IFM_40G_KR4     38              /* 40GBase-KR4 */
-#define IFM_50G_CR2     39              /* 50GBase-CR2 */
-#define IFM_50G_KR2     40              /* 50GBase-KR2 */
-#define IFM_50G_SR2     41              /* 50GBase-SR2 */
-#define IFM_50G_LR2     42              /* 50GBase-LR2 */
-#define IFM_56G_R4      43              /* 56GBase-R4 */
-#define IFM_100G_CR4    44              /* 100GBase-CR4 */
-#define IFM_100G_SR4    45              /* 100GBase-SR4 */
-#define IFM_100G_KR4    46              /* 100GBase-KR4 */
-#define IFM_100G_LR4    47              /* 100GBase-LR4 */
+#define IFM_OTHER       31              /* Other: one of the following */
+
+/* following types are not visible to old binaries using the low bits of IFM_TMASK */
+#define IFM_2500_SX     IFM_X(32)       /* 2500BaseSX - multi-mode fiber */
+#define IFM_10G_TWINAX  IFM_X(33)       /* 10GBase Twinax copper */
+#define IFM_10G_TWINAX_LONG     IFM_X(34)       /* 10GBase Twinax Long copper */
+#define IFM_10G_LRM     IFM_X(35)       /* 10GBase-LRM 850nm Multi-mode */
+#define IFM_2500_KX     IFM_X(36)       /* 2500Base-KX backplane */
+#define IFM_40G_CR4     IFM_X(37)       /* 40GBase-CR4 */
+#define IFM_40G_SR4     IFM_X(38)       /* 40GBase-SR4 */
+#define IFM_50G_PCIE    IFM_X(39)       /* 50G Ethernet over PCIE */
+#define IFM_25G_PCIE    IFM_X(40)       /* 25G Ethernet over PCIE */
+#define IFM_1000_SGMII  IFM_X(41)       /* 1G media interface */
+#define IFM_10G_SFI     IFM_X(42)       /* 10G media interface */
+#define IFM_40G_XLPPI   IFM_X(43)       /* 40G media interface */
+#define IFM_40G_LR4     IFM_X(44)       /* 40GBase-LR4 */
+#define IFM_40G_KR4     IFM_X(45)       /* 40GBase-KR4 */
+#define IFM_100G_CR4    IFM_X(47)       /* 100GBase-CR4 */
+#define IFM_100G_SR4    IFM_X(48)       /* 100GBase-SR4 */
+#define IFM_100G_KR4    IFM_X(49)       /* 100GBase-KR4 */
+#define IFM_100G_LR4    IFM_X(50)       /* 100GBase-LR4 */
+#define IFM_56G_R4      IFM_X(51)       /* 56GBase-R4 */
+#define IFM_100_T       IFM_X(52)       /* 100BaseT - RJ45 */
+#define IFM_25G_CR      IFM_X(53)       /* 25GBase-CR */
+#define IFM_25G_KR      IFM_X(54)       /* 25GBase-KR */
+#define IFM_25G_SR      IFM_X(55)       /* 25GBase-SR */
+#define IFM_50G_CR2     IFM_X(56)       /* 50GBase-CR2 */
+#define IFM_50G_KR2     IFM_X(57)       /* 50GBase-KR2 */
+#define IFM_25G_LR      IFM_X(58)       /* 25GBase-LR */
+#define IFM_10G_AOC     IFM_X(59)       /* 10G active optical cable */
+#define IFM_25G_ACC     IFM_X(60)       /* 25G active copper cable */
+#define IFM_25G_AOC     IFM_X(61)       /* 25G active optical cable */
+#define IFM_100_SGMII   IFM_X(62)       /* 100M media interface */
+#define IFM_2500_X      IFM_X(63)       /* 2500BaseX */
+#define IFM_5000_KR     IFM_X(64)       /* 5GBase-KR backplane */
+#define IFM_25G_T       IFM_X(65)       /* 25GBase-T - RJ45 */
+#define IFM_25G_CR_S    IFM_X(66)       /* 25GBase-CR (short) */
+#define IFM_25G_CR1     IFM_X(67)       /* 25GBase-CR1 DA cable */
+#define IFM_25G_KR_S    IFM_X(68)       /* 25GBase-KR (short) */
+#define IFM_5000_KR_S   IFM_X(69)       /* 5GBase-KR backplane (short) */
+#define IFM_5000_KR1    IFM_X(70)       /* 5GBase-KR backplane */
+#define IFM_25G_AUI     IFM_X(71)       /* 25G-AUI-C2C (chip to chip) */
+#define IFM_40G_XLAUI   IFM_X(72)       /* 40G-XLAUI */
+#define IFM_40G_XLAUI_AC IFM_X(73)      /* 40G active copper/optical */
+#define IFM_40G_ER4     IFM_X(74)       /* 40GBase-ER4 */
+#define IFM_50G_SR2     IFM_X(75)       /* 50GBase-SR2 */
+#define IFM_50G_LR2     IFM_X(76)       /* 50GBase-LR2 */
+#define IFM_50G_LAUI2_AC IFM_X(77)      /* 50G active copper/optical */
+#define IFM_50G_LAUI2   IFM_X(78)       /* 50G-LAUI2 */
+#define IFM_50G_AUI2_AC IFM_X(79)       /* 50G active copper/optical */
+#define IFM_50G_AUI2    IFM_X(80)       /* 50G-AUI2 */
+#define IFM_50G_CP      IFM_X(81)       /* 50GBase-CP */
+#define IFM_50G_SR      IFM_X(82)       /* 50GBase-SR */
+#define IFM_50G_LR      IFM_X(83)       /* 50GBase-LR */
+#define IFM_50G_FR      IFM_X(84)       /* 50GBase-FR */
+#define IFM_50G_KR_PAM4 IFM_X(85)       /* 50GBase-KR PAM4 */
+#define IFM_25G_KR1     IFM_X(86)       /* 25GBase-KR1 */
+#define IFM_50G_AUI1_AC IFM_X(87)       /* 50G active copper/optical */
+#define IFM_50G_AUI1    IFM_X(88)       /* 50G-AUI1 */
+#define IFM_100G_CAUI4_AC IFM_X(89)     /* 100G-CAUI4 active copper/optical */
+#define IFM_100G_CAUI4 IFM_X(90)        /* 100G-CAUI4 */
+#define IFM_100G_AUI4_AC IFM_X(91)      /* 100G-AUI4 active copper/optical */
+#define IFM_100G_AUI4   IFM_X(92)       /* 100G-AUI4 */
+#define IFM_100G_CR_PAM4 IFM_X(93)      /* 100GBase-CR PAM4 */
+#define IFM_100G_KR_PAM4 IFM_X(94)      /* 100GBase-CR PAM4 */
+#define IFM_100G_CP2    IFM_X(95)       /* 100GBase-CP2 */
+#define IFM_100G_SR2    IFM_X(96)       /* 100GBase-SR2 */
+#define IFM_100G_DR     IFM_X(97)       /* 100GBase-DR */
+#define IFM_100G_KR2_PAM4 IFM_X(98)     /* 100GBase-KR2 PAM4 */
+#define IFM_100G_CAUI2_AC IFM_X(99)     /* 100G-CAUI2 active copper/optical */
+#define IFM_100G_CAUI2  IFM_X(100)      /* 100G-CAUI2 */
+#define IFM_100G_AUI2_AC IFM_X(101)     /* 100G-AUI2 active copper/optical */
+#define IFM_100G_AUI2   IFM_X(102)      /* 100G-AUI2 */
+#define IFM_200G_CR4_PAM4 IFM_X(103)    /* 200GBase-CR4 PAM4 */
+#define IFM_200G_SR4    IFM_X(104)      /* 200GBase-SR4 */
+#define IFM_200G_FR4    IFM_X(105)      /* 200GBase-FR4 */
+#define IFM_200G_LR4    IFM_X(106)      /* 200GBase-LR4 */
+#define IFM_200G_DR4    IFM_X(107)      /* 200GBase-DR4 */
+#define IFM_200G_KR4_PAM4 IFM_X(108)    /* 200GBase-KR4 PAM4 */
+#define IFM_200G_AUI4_AC IFM_X(109)     /* 200G-AUI4 active copper/optical */
+#define IFM_200G_AUI4   IFM_X(110)      /* 200G-AUI4 */
+#define IFM_200G_AUI8_AC IFM_X(111)     /* 200G-AUI8 active copper/optical */
+#define IFM_200G_AUI8   IFM_X(112)      /* 200G-AUI8 */
+#define IFM_400G_FR8    IFM_X(113)      /* 400GBase-FR8 */
+#define IFM_400G_LR8    IFM_X(114)      /* 400GBase-LR8 */
+#define IFM_400G_DR4    IFM_X(115)      /* 400GBase-DR4 */
+#define IFM_400G_AUI8_AC IFM_X(116)     /* 400G-AUI8 active copper/optical */
+#define IFM_400G_AUI8   IFM_X(117)      /* 400G-AUI8 */
 
 /*
  * Token ring
@@ -200,14 +280,23 @@
 #define IFM_LOOP        0x08000000      /* Put hardware in loopback */
 
 /*
+ * Macros to access bits of extended media sub-types (media variants)
+ */
+#define IFM_TMASK_COMPAT        0x0000001f      /* Lower bits of media sub-type */
+#define IFM_TMASK_EXT           0x000f0000      /* For extended media sub-type */
+#define IFM_TMASK_EXT_SHIFT     11              /* to extract high bits */
+#define IFM_X_SUBTYPE(x) (((x) & IFM_TMASK_COMPAT) | \
+	(((x) & (IFM_TMASK_EXT >> IFM_TMASK_EXT_SHIFT)) << IFM_TMASK_EXT_SHIFT))
+
+/*
  * Masks
  */
-#define IFM_NMASK       0x000000e0      /* Network type */
-#define IFM_TMASK       0x0000001f      /* Media sub-type */
-#define IFM_IMASK       0xf0000000      /* Instance */
-#define IFM_ISHIFT      28              /* Instance shift */
-#define IFM_OMASK       0x0000ff00      /* Type specific options */
-#define IFM_GMASK       0x0ff00000      /* Global options */
+#define IFM_NMASK       0x000000e0              /* Network type */
+#define IFM_TMASK       (IFM_TMASK_COMPAT|IFM_TMASK_EXT)    /* Media sub-type */
+#define IFM_IMASK       0xf0000000               /* Instance */
+#define IFM_ISHIFT      28                      /* Instance shift */
+#define IFM_OMASK       0x0000ff00              /* Type specific options */
+#define IFM_GMASK       0x0ff00000              /* Global options */
 
 /*
  * Status bits
@@ -219,11 +308,12 @@
 /*
  * Macros to extract various bits of information from the media word.
  */
+
 #define IFM_TYPE(x)         ((x) & IFM_NMASK)
 #define IFM_SUBTYPE(x)      ((x) & IFM_TMASK)
 #define IFM_TYPE_OPTIONS(x) ((x) & IFM_OMASK)
 #define IFM_INST(x)         (((x) & IFM_IMASK) >> IFM_ISHIFT)
-#define IFM_OPTIONS(x)  ((x) & (IFM_OMASK|IFM_GMASK))
+#define IFM_OPTIONS(x)      ((x) & (IFM_OMASK|IFM_GMASK))
 
 #define IFM_INST_MAX    IFM_INST(IFM_IMASK)
 
@@ -253,53 +343,122 @@
     { 0, NULL },                                    \
 }
 
-#define IFM_SUBTYPE_ETHERNET_DESCRIPTIONS {         \
-    { IFM_10_T,     "10baseT/UTP" },                \
-    { IFM_10_2,     "10base2/BNC" },                \
-    { IFM_10_5,     "10base5/AUI" },                \
-    { IFM_100_TX,   "100baseTX"   },                \
-    { IFM_100_FX,   "100baseFX"   },                \
-    { IFM_100_T4,   "100baseT4"   },                \
-    { IFM_100_VG,   "100baseVG"   },                \
-    { IFM_100_T2,   "100baseT2"   },                \
-    { IFM_1000_SX,  "1000baseSX"  },                \
-    { IFM_10_STP,   "10baseSTP"   },                \
-    { IFM_10_FL,    "10baseFL"    },                \
-    { IFM_1000_LX,  "1000baseLX"  },                \
-    { IFM_1000_CX,  "1000baseCX"  },                \
-    { IFM_1000_T,   "1000baseT"   },                \
-    { IFM_HPNA_1,   "HomePNA1"    },                \
-    { IFM_10G_SR,   "10GbaseSR"   },                \
-    { IFM_10G_LR,   "10GbaseLR"   },                \
-    { IFM_10G_CX4,  "10GbaseCX4"  },                \
-    { IFM_10G_T,    "10GbaseT"    },                \
-    { IFM_2500_T,   "2500baseT"   },                \
-    { IFM_5000_T,   "5000baseT"   },                \
-    { IFM_1000_CX_SGMII,    "1000Base-CX-SGMII" },  \
-    { IFM_1000_KX,  "1000Base-KX" },                \
-    { IFM_10G_KX4,  "10GBase-KX4" },                \
-    { IFM_10G_KR,   "10GBase-KR" },                 \
-    { IFM_10G_CR1,  "10GBase-CR1" },                \
-    { IFM_10G_ER,   "10GBase-ER" },                 \
-    { IFM_20G_KR2,  "20GBase-KR2" },                \
-    { IFM_25G_CR,   "25GBase-CR" },                 \
-    { IFM_25G_KR,   "25GBase-KR" },                 \
-    { IFM_25G_SR,   "25GBase-SR" },                 \
-    { IFM_25G_LR,   "25GBase-LR" },                 \
-    { IFM_40G_CR4,  "40Gbase-CR4" },                \
-    { IFM_40G_SR4,  "40Gbase-SR4" },                \
-    { IFM_40G_LR4,  "40Gbase-LR4" },                \
-    { IFM_40G_KR4,  "40Gbase-KR4" },                \
-    { IFM_50G_CR2,  "50GBase-CR2" },                \
-    { IFM_50G_KR2,  "50GBase-KR2" },                \
-    { IFM_50G_SR2,  "50GBase-SR2" },                \
-    { IFM_50G_LR2,  "50GBase-LR2" },                \
-    { IFM_56G_R4,   "56GBase-R4" },                 \
-    { IFM_100G_CR4, "100GBase-CR4" },               \
-    { IFM_100G_SR4, "100GBase-SR4" },               \
-    { IFM_100G_KR4, "100GBase-KR4" },               \
-    { IFM_100G_LR4, "100GBase-LR4" },               \
-    { 0, NULL },                                    \
+#define IFM_SUBTYPE_ETHERNET_DESCRIPTIONS {                             \
+    { IFM_10_T,                 "10baseT/UTP" },                        \
+    { IFM_10_2,                 "10base2/BNC" },                        \
+    { IFM_10_5,                 "10base5/AUI" },                        \
+    { IFM_100_TX,               "100baseTX" },                          \
+    { IFM_100_FX,               "100baseFX" },                          \
+    { IFM_100_T4,               "100baseT4" },                          \
+    { IFM_100_VG,               "100baseVG" },                          \
+    { IFM_100_T2,               "100baseT2" },                          \
+    { IFM_10_STP,               "10baseSTP" },                          \
+    { IFM_10_FL,                "10baseFL" },                           \
+    { IFM_1000_SX,              "1000baseSX" },                         \
+    { IFM_1000_LX,              "1000baseLX" },                         \
+    { IFM_1000_CX,              "1000baseCX" },                         \
+    { IFM_1000_T,               "1000baseT" },                          \
+    { IFM_HPNA_1,               "homePNA" },                            \
+    { IFM_10G_LR,               "10Gbase-LR" },                         \
+    { IFM_10G_SR,               "10Gbase-SR" },                         \
+    { IFM_10G_CX4,              "10Gbase-CX4" },                        \
+    { IFM_2500_SX,              "2500BaseSX" },                         \
+    { IFM_10G_LRM,              "10Gbase-LRM" },                        \
+    { IFM_10G_TWINAX,           "10Gbase-Twinax" },                     \
+    { IFM_10G_TWINAX_LONG,      "10Gbase-Twinax-Long" },                \
+    { IFM_10G_T,                "10Gbase-T" },                          \
+    { IFM_40G_CR4,              "40Gbase-CR4" },                        \
+    { IFM_40G_SR4,              "40Gbase-SR4" },                        \
+    { IFM_40G_LR4,              "40Gbase-LR4" },                        \
+    { IFM_1000_KX,              "1000Base-KX" },                        \
+    { IFM_OTHER,                "Other" },                              \
+    { IFM_10G_KX4,              "10GBase-KX4" },                        \
+    { IFM_10G_KR,               "10GBase-KR" },                         \
+    { IFM_10G_CR1,              "10GBase-CR1" },                        \
+    { IFM_20G_KR2,              "20GBase-KR2" },                        \
+    { IFM_2500_KX,              "2500Base-KX" },                        \
+    { IFM_2500_T,               "2500Base-T" },                         \
+    { IFM_5000_T,               "5000Base-T" },                         \
+    { IFM_50G_PCIE,             "PCIExpress-50G" },                     \
+    { IFM_25G_PCIE,             "PCIExpress-25G" },                     \
+    { IFM_1000_SGMII,           "1000Base-SGMII" },                     \
+    { IFM_10G_SFI,              "10GBase-SFI" },                        \
+    { IFM_40G_XLPPI,            "40GBase-XLPPI" },                      \
+    { IFM_1000_CX_SGMII,        "1000Base-CX-SGMII" },                  \
+    { IFM_40G_KR4,              "40GBase-KR4" },                        \
+    { IFM_10G_ER,               "10GBase-ER" },                         \
+    { IFM_100G_CR4,             "100GBase-CR4" },                       \
+    { IFM_100G_SR4,             "100GBase-SR4" },                       \
+    { IFM_100G_KR4,             "100GBase-KR4" },                       \
+    { IFM_100G_LR4,             "100GBase-LR4" },                       \
+    { IFM_56G_R4,               "56GBase-R4" },                         \
+    { IFM_100_T,                "100BaseT" },                           \
+    { IFM_25G_CR,               "25GBase-CR" },                         \
+    { IFM_25G_KR,               "25GBase-KR" },                         \
+    { IFM_25G_SR,               "25GBase-SR" },                         \
+    { IFM_50G_CR2,              "50GBase-CR2" },                        \
+    { IFM_50G_KR2,              "50GBase-KR2" },                        \
+    { IFM_25G_LR,               "25GBase-LR" },                         \
+    { IFM_10G_AOC,              "10GBase-AOC" },                        \
+    { IFM_25G_ACC,              "25GBase-ACC" },                        \
+    { IFM_25G_AOC,              "25GBase-AOC" },                        \
+    { IFM_100_SGMII,            "100M-SGMII" },                         \
+    { IFM_2500_X,               "2500Base-X" },                         \
+    { IFM_5000_KR,              "5000Base-KR" },                        \
+    { IFM_25G_T,                "25GBase-T" },                          \
+    { IFM_25G_CR_S,             "25GBase-CR-S" },                       \
+    { IFM_25G_CR1,              "25GBase-CR1" },                        \
+    { IFM_25G_KR_S,             "25GBase-KR-S" },                       \
+    { IFM_5000_KR_S,            "5000Base-KR-S" },                      \
+    { IFM_5000_KR1,             "5000Base-KR1" },                       \
+    { IFM_25G_AUI,              "25G-AUI" },                            \
+    { IFM_40G_XLAUI,            "40G-XLAUI" },                          \
+    { IFM_40G_XLAUI_AC,         "40G-XLAUI-AC" },                       \
+    { IFM_40G_ER4,              "40GBase-ER4" },                        \
+    { IFM_50G_SR2,              "50GBase-SR2" },                        \
+    { IFM_50G_LR2,              "50GBase-LR2" },                        \
+    { IFM_50G_LAUI2_AC,         "50G-LAUI2-AC" },                       \
+    { IFM_50G_LAUI2,            "50G-LAUI2" },                          \
+    { IFM_50G_AUI2_AC,          "50G-AUI2-AC" },                        \
+    { IFM_50G_AUI2,             "50G-AUI2" },                           \
+    { IFM_50G_CP,               "50GBase-CP" },                         \
+    { IFM_50G_SR,               "50GBase-SR" },                         \
+    { IFM_50G_LR,               "50GBase-LR" },                         \
+    { IFM_50G_FR,               "50GBase-FR" },                         \
+    { IFM_50G_KR_PAM4,          "50GBase-KR-PAM4" },                    \
+    { IFM_25G_KR1,              "25GBase-KR1" },                        \
+    { IFM_50G_AUI1_AC,          "50G-AUI1-AC" },                        \
+    { IFM_50G_AUI1,             "50G-AUI1" },                           \
+    { IFM_100G_CAUI4_AC,        "100G-CAUI4-AC" },                      \
+    { IFM_100G_CAUI4,           "100G-CAUI4" },                         \
+    { IFM_100G_AUI4_AC,         "100G-AUI4-AC" },                       \
+    { IFM_100G_AUI4,            "100G-AUI4" },                          \
+    { IFM_100G_CR_PAM4,         "100GBase-CR-PAM4" },                   \
+    { IFM_100G_KR_PAM4,         "100GBase-KR-PAM4" },                   \
+    { IFM_100G_CP2,             "100GBase-CP2" },                       \
+    { IFM_100G_SR2,             "100GBase-SR2" },                       \
+    { IFM_100G_DR,              "100GBase-DR" },                        \
+    { IFM_100G_KR2_PAM4,        "100GBase-KR2-PAM4" },                  \
+    { IFM_100G_CAUI2_AC,        "100G-CAUI2-AC" },                      \
+    { IFM_100G_CAUI2,           "100G-CAUI2" },                         \
+    { IFM_100G_AUI2_AC,         "100G-AUI2-AC" },                       \
+    { IFM_100G_AUI2,            "100G-AUI2" },                          \
+    { IFM_200G_CR4_PAM4,        "200GBase-CR4-PAM4" },                  \
+    { IFM_200G_SR4,             "200GBase-SR4" },                       \
+    { IFM_200G_FR4,             "200GBase-FR4" },                       \
+    { IFM_200G_LR4,             "200GBase-LR4" },                       \
+    { IFM_200G_DR4,             "200GBase-DR4" },                       \
+    { IFM_200G_KR4_PAM4,        "200GBase-KR4-PAM4" },                  \
+    { IFM_200G_AUI4_AC,         "200G-AUI4-AC" },                       \
+    { IFM_200G_AUI4,            "200G-AUI4" },                          \
+    { IFM_200G_AUI8_AC,         "200G-AUI8-AC" },                       \
+    { IFM_200G_AUI8,            "200G-AUI8" },                          \
+    { IFM_400G_FR8,             "400GBase-FR8" },                       \
+    { IFM_400G_LR8,             "400GBase-LR8" },                       \
+    { IFM_400G_DR4,             "400GBase-DR4" },                       \
+    { IFM_400G_AUI8_AC,         "400G-AUI8-AC" },                       \
+    { IFM_400G_AUI8,            "400G-AUI8" },                          \
+    { 0, NULL },                                                        \
 }
 
 #define IFM_SUBTYPE_ETHERNET_ALIASES {              \
@@ -408,7 +567,7 @@
     { IFM_FDX,      "full-duplex" },                \
     { IFM_HDX,      "half-duplex" },                \
     { IFM_FLOW,     "flow-control" },               \
-    { IFM_EEE,	    "energy-efficient-ethernet" },  \
+    { IFM_EEE,      "energy-efficient-ethernet" },  \
     { IFM_FLAG0,    "flag0" },                      \
     { IFM_FLAG1,    "flag1" },                      \
     { IFM_FLAG2,    "flag2" },                      \
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/sys/kdebug.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h
--- /tmp/28951-8561/Kernel.framework/Headers/sys/kdebug.h	2019-07-22 14:16:57.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2019-06-20 20:48:16.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2016 Apple Inc. All rights reserved.
+ * Copyright (c) 2000-2019 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
@@ -187,6 +187,15 @@
 #define DBG_MACH_THREAD_GROUP   0xA6 /* Thread groups */
 #define DBG_MACH_COALITION      0xA7 /* Coalitions */
 #define DBG_MACH_SHAREDREGION   0xA8 /* Shared region */
+#define DBG_MACH_IO             0xAA /* I/O */
+
+/* Codes for DBG_MACH_IO */
+#define DBC_MACH_IO_MMIO_READ           0x1
+#define DBC_MACH_IO_MMIO_WRITE          0x2
+#define DBC_MACH_IO_PHYS_READ           0x3
+#define DBC_MACH_IO_PHYS_WRITE          0x4
+#define DBC_MACH_IO_PORTIO_READ         0x5
+#define DBC_MACH_IO_PORTIO_WRITE        0x6
 
 /* Interrupt type bits for DBG_MACH_EXCP_INTR */
 #define DBG_INTR_TYPE_UNKNOWN   0x0     /* default/unknown interrupt */
@@ -781,6 +790,7 @@
 /* Subclasses for the user space allocator */
 #define DBG_UMALLOC_EXTERNAL                    0x1
 #define DBG_UMALLOC_INTERNAL                    0x2
+
 /**********************************************************************/
 
 #define KDBG_MIGCODE(msgid) ((DBG_MIG << KDBG_CLASS_OFFSET) | \
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/sys/kdebugevents.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h
--- /tmp/28951-8561/Kernel.framework/Headers/sys/kdebugevents.h	2019-07-22 14:16:57.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h	2019-06-20 20:48:16.000000000 -0500
@@ -1748,6 +1748,9 @@
         {0x5310294, "CPUPM_IDLE_EXIT1"},
         {0x5310298, "CPUPM_PST_QOS_CONT"},
         {0x531029c, "CPUPM_MID"},
+        {0x53102a0, "CPUPM_PST_LOAD_CAPTURE"},
+        {0x53102a4, "CPUPM_PSTATE_HWP_MODE"},
+        {0x53102a8, "CPUPM_PST_WR_REASON"},
         {0x5330000, "HIBERNATE"},
         {0x5330004, "HIBERNATE_WRITE_IMAGE"},
         {0x5330008, "HIBERNATE_MACHINE_INIT"},
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/sys/posix_shm.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/posix_shm.h
--- /tmp/28951-8561/Kernel.framework/Headers/sys/posix_shm.h	2019-07-22 14:16:57.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/posix_shm.h	2019-06-20 20:48:16.000000000 -0500
@@ -53,30 +53,15 @@
 #define PSHMNAMLEN      31      /* maximum name segment length we bother with */
 
 struct pshminfo {
-	unsigned int    pshm_flags;
-	unsigned int    pshm_usecount;
-	off_t           pshm_length;
-	mode_t          pshm_mode;
-	uid_t           pshm_uid;
-	gid_t           pshm_gid;
-	char            pshm_name[PSHMNAMLEN + 1];      /* segment name */
-	void *          pshm_memobject;
-#if DIAGNOSTIC
-	unsigned int    pshm_readcount;
-	unsigned int    pshm_writecount;
-	struct proc *   pshm_proc;
-#endif /* DIAGNOSTIC */
-	struct label *  pshm_label;
+	unsigned int pshm_flags;
+	unsigned int pshm_usecount;
+	off_t        pshm_length;
+	mode_t       pshm_mode;
+	uid_t        pshm_uid;
+	gid_t        pshm_gid;
+	char         pshm_name[PSHMNAMLEN + 1];
+	void         *pshm_memobject;
+	struct label *pshm_label;
 };
-#define PSHMINFO_NULL (struct pshminfo *)0
-
-#define PSHM_NONE       1
-#define PSHM_DEFINED    2
-#define PSHM_ALLOCATED  4
-#define PSHM_MAPPED     8
-#define PSHM_INUSE      0x10
-#define PSHM_REMOVED    0x20
-#define PSHM_INCREATE   0x40
-#define PSHM_INDELETE   0x80
 
 #endif
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/sys/socketvar.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/socketvar.h
--- /tmp/28951-8561/Kernel.framework/Headers/sys/socketvar.h	2019-07-22 14:16:57.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/socketvar.h	2019-06-20 20:48:17.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2017 Apple Inc. All rights reserved.
+ * Copyright (c) 2000-2019 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/sys/sockio.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sockio.h
--- /tmp/28951-8561/Kernel.framework/Headers/sys/sockio.h	2019-07-22 14:16:56.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sockio.h	2019-06-20 20:48:17.000000000 -0500
@@ -106,7 +106,13 @@
 #define SIOCGIFPHYS     _IOWR('i', 53, struct ifreq)    /* get IF wire */
 #define SIOCSIFPHYS      _IOW('i', 54, struct ifreq)    /* set IF wire */
 #define SIOCSIFMEDIA    _IOWR('i', 55, struct ifreq)    /* set net media */
-#define SIOCGIFMEDIA    _IOWR('i', 56, struct ifmediareq) /* get net media */
+
+/*
+ * The command SIOCGIFMEDIA does not allow a process to access the extended
+ * media subtype and extended subtype values are returned as IFM_OTHER.
+ */
+#define SIOCGIFMEDIA    _IOWR('i', 56, struct ifmediareq) /* get compatible net media  */
+
 #define SIOCSIFGENERIC   _IOW('i', 57, struct ifreq)    /* generic IF set op */
 #define SIOCGIFGENERIC  _IOWR('i', 58, struct ifreq)    /* generic IF get op */
 #define SIOCRSLVMULTI   _IOWR('i', 59, struct rslvmulti_req)
@@ -124,6 +130,15 @@
 #define SIOCSIFBOND      _IOW('i', 70, struct ifreq)    /* set bond if config */
 #define SIOCGIFBOND     _IOWR('i', 71, struct ifreq)    /* get bond if config */
 
+/*
+ * The command SIOCGIFXMEDIA is meant to be used by processes only to be able
+ * to access the extended media subtypes with the extended IFM_TMASK.
+ *
+ * An ifnet must not implement SIOCGIFXMEDIA as it gets the extended
+ * media subtypes by simply compiling with <net/if_media.h>
+ */
+#define SIOCGIFXMEDIA   _IOWR('i', 72, struct ifmediareq) /* get net extended media */
+
 
 #define SIOCSIFCAP       _IOW('i', 90, struct ifreq)    /* set IF features */
 #define SIOCGIFCAP      _IOWR('i', 91, struct ifreq)    /* get IF features */
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/sys/syscall.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h
--- /tmp/28951-8561/Kernel.framework/Headers/sys/syscall.h	2019-07-22 14:16:57.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2019-06-20 20:48:17.000000000 -0500
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4903.251.3/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4903.270.47/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSCALL_H_
diff -ruN /tmp/28951-8561/Kernel.framework/Headers/sys/sysproto.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h
--- /tmp/28951-8561/Kernel.framework/Headers/sys/sysproto.h	2019-07-22 14:16:56.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2019-06-20 20:48:17.000000000 -0500
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4903.251.3/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4903.270.47/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSPROTO_H_

```