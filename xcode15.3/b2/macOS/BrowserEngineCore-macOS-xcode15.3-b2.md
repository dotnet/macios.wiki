#BrowserEngineCore.framework

``` diff
diff -ruN /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h
--- /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h	2024-01-11 22:21:54
+++ /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h	2024-01-27 18:54:41
@@ -16,5 +16,6 @@
 #define BROWSERENGINE_EXPORT BROWSERENGINE_EXTERN
 #define BROWSERENGINE_IMPORT BROWSERENGINE_EXTERN
 
+#define BROWSERENGINE_TEXTINPUT_AVAILABILITY API_AVAILABLE(ios(17.4))
 
 #endif /* BrowserEngineCoreMacros_h */
diff -ruN /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMemory.h /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMemory.h
--- /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMemory.h	1969-12-31 19:00:00
+++ /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMemory.h	2024-01-27 18:54:41
@@ -0,0 +1,168 @@
+//
+//  BEMemory.h
+//
+
+#ifndef BEMemory_h
+#define BEMemory_h
+
+#include <Availability.h>
+#include <BrowserEngineCore/BEMacros.h>
+#include <TargetConditionals.h>
+#include <os/base.h>
+
+#if TARGET_OS_OSX || TARGET_OS_IOS
+#if TARGET_CPU_ARM64
+
+/*
+    We export this symbol, but this function should never be called direclty.
+    Call be_memory_inline_jit_restrict_rwx_to_rw_with_witness directly.
+*/
+__API_AVAILABLE(macos(14.3), ios(17.4))
+__API_UNAVAILABLE(tvos, watchos, driverkit)
+__attribute__((preserve_all))
+__attribute__((optnone))
+__attribute__((noinline))
+__attribute__((direct_call_only))
+BROWSERENGINE_EXPORT void be_memory_inline_jit_restrict_rwx_to_rw_with_witness_impl(void);
+
+/*
+    We export this symbol, but this function should never be called direclty.
+    Call be_memory_inline_jit_restrict_rwx_to_rx_with_witness directly.
+*/
+__API_AVAILABLE(macos(14.3), ios(17.4))
+__API_UNAVAILABLE(tvos, watchos, driverkit)
+__attribute__((preserve_all))
+__attribute__((optnone))
+__attribute__((noinline))
+__attribute__((direct_call_only))
+BROWSERENGINE_EXPORT void be_memory_inline_jit_restrict_rwx_to_rx_with_witness_impl(void);
+
+/*
+    Returns true iff the inlinable version of the jit_write_protect API
+    is available.
+*/
+__API_AVAILABLE(macos(14.3), ios(17.4))
+__API_UNAVAILABLE(tvos, watchos, driverkit)
+__attribute__((noinline))
+BROWSERENGINE_EXPORT int be_memory_inline_jit_restrict_with_witness_supported(void);
+
+// This is the globally unique diversifier used in the implementation
+// of be_memory_inline_jit_restrict_rwx_to_rw_with_witness_impl
+// Ensure that your implementation does not use this diversifier for anything else.
+#define BE_JIT_WRITE_PROTECT_TAG 0x4a4954l
+
+#define JWP_STRINGIZE(exp) #exp
+#define JWP_STRINGIZE_VALUE_OF(exp) JWP_STRINGIZE(exp)
+#define JWP_SYMBOL_STRING(name) "_" #name
+
+/*
+    These functions that can toggle jit R^X permissions, while enforcing
+    control flow integrity using PAC. This function is intended to be used
+    only in performance-critical sections of code. Please consult the documentation
+    extensively before relying on this API.
+
+    This function should always be inlined. It will sign the return lr pointer
+    as a witness using PAC, and then call into the implementation.
+
+    This implementation is not permitted to be inlined into users' binaries
+    because the instruction sequence required may change in the future.
+
+    Instead, we use a custom calling convention. This serves two purposes:
+    1) Performance. The effects of this call can be precisely modelled, so
+        the performance is as close as possible to the case where we can
+        inline this body directly.
+    2) Security. This calling convention greatly reduces the chances of spilling
+        an important value to the stack. See below.
+
+    General notes on using this function securely:
+
+    If an attacker has a general PAC bypass, then this function does not present
+    a meaningful security boundary, so we will only consider the case where an
+    attacker has a zero-diversified PAC bypass or some other kind of limited bypass.
+
+    The goal of W^X is to prevent the attacker from upgrading their weak PAC bypass
+    by writing a PAC signing gadget into the JIT region.
+
+    In support of this goal, users of this function must confirm the following:
+
+    1) Users must not emit general PAC signing gadgets.
+    2) The critical section defined by calls to these two functions must not
+        loop on any induction variable that is spilled to the stack, or otherwise
+        spill any important values there. An attacker can control these values.
+        If any values must be spilled or loaded from the heap, they should be signed
+        outside the critical section, and authenticated inside.
+    3) Do not create a gadget that is overly general. For example, wrapping this
+        function inside a body like this is very bad:
+
+        NEVER_INLINE void myFunction() {
+        if (variableFromStackOrHeap)
+            be_memory_inline_jit_restrict_rwx_to_rx_with_witness();
+        else
+            be_memory_inline_jit_restrict_rwx_to_rw_with_witness();
+        }
+
+        Each use of this function should be maximally inlined to reduce the power
+        that attackers gain by manipulating calls to it.
+ 
+    There is an additional clang attribute that can help you detect these spills. Please
+    look at the WebKit source code for an example.
+*/
+__API_AVAILABLE(macos(14.3), ios(17.4))
+__API_UNAVAILABLE(tvos, watchos, driverkit)
+__attribute__((preserve_all))
+__attribute__((always_inline))
+__attribute__((visibility("hidden")))
+__attribute__((direct_call_only))
+inline
+void be_memory_inline_jit_restrict_rwx_to_rw_with_witness(void)
+{
+    __asm__ volatile (
+    "adr x17, %=f" "\n"
+
+    "movz x16, #" JWP_STRINGIZE_VALUE_OF(((BE_JIT_WRITE_PROTECT_TAG >>  0) & 0xFFFF)) ", lsl #0 \n"
+    "movk x16, #" JWP_STRINGIZE_VALUE_OF(((BE_JIT_WRITE_PROTECT_TAG >> 16) & 0xFFFF)) ", lsl #16\n"
+
+    "pacib1716" "\n"
+    "mov x0, x17" "\n"
+    "mov x1, x16" "\n"
+
+    "bl " JWP_SYMBOL_STRING(be_memory_inline_jit_restrict_rwx_to_rw_with_witness_impl) "\n"
+    "%=:" "\n"
+    "nop" "\n"
+    : /* no output */
+    : /* no input */
+    : "r0", "r1", "r2", "r3", "r4", "r5", "r6", "r7", "r8", "r16", "r17", "lr", "memory", "cc"
+    );
+}
+
+/*
+ See @be_memory_inline_jit_restrict_rwx_to_rw_with_witness
+ */
+__API_AVAILABLE(macos(14.3), ios(17.4))
+__API_UNAVAILABLE(tvos, watchos, driverkit)
+__attribute__((preserve_all))
+__attribute__((always_inline))
+__attribute__((visibility("hidden")))
+__attribute__((direct_call_only))
+inline
+void be_memory_inline_jit_restrict_rwx_to_rx_with_witness(void)
+{
+    __asm__ volatile (
+    "bl " JWP_SYMBOL_STRING(be_memory_inline_jit_restrict_rwx_to_rx_with_witness_impl) "\n"
+    "%=:" "\n"
+    "nop" "\n"
+    : /* no output */
+    : /* no input */
+    : "r0", "r1", "r2", "r3", "r4", "r5", "r6", "r7", "r8", "r16", "r17", "lr", "memory", "cc"
+    );
+}
+
+#undef JWP_STRINGIZE
+#undef JWP_STRINGIZE_VALUE_OF
+#undef JWP_SYMBOL_STRING
+
+#endif // TARGET_CPU_ARM64
+#endif // TARGET_OS_OSX || TARGET_OS_IOS
+
+
+#endif /* BEMemory_h */
diff -ruN /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h
--- /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h	2024-01-11 22:21:54
+++ /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h	2024-01-27 18:54:41
@@ -5,3 +5,4 @@
 #import <Foundation/Foundation.h>
 
 #import <BrowserEngineCore/BEMacros.h>
+#import <BrowserEngineCore/BEMemory.h>

```