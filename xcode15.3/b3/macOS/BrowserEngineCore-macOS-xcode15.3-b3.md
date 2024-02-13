#BrowserEngineCore.framework

``` diff
diff -ruN /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h /Applications/Xcode_15.3.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h
--- /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h	2024-01-27 18:54:41
+++ /Applications/Xcode_15.3.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMacros.h	2024-02-07 16:55:06
@@ -18,4 +18,12 @@
 
 #define BROWSERENGINE_TEXTINPUT_AVAILABILITY API_AVAILABLE(ios(17.4))
 
+#ifndef BROWSERENGINE_FINAL
+    #if defined(__has_attribute) && __has_attribute(objc_subclassing_restricted)
+        #define BROWSERENGINE_FINAL __attribute__((objc_subclassing_restricted))
+    #else
+        #define BROWSERENGINE_FINAL
+    #endif
+#endif
+
 #endif /* BrowserEngineCoreMacros_h */
diff -ruN /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMemory.h /Applications/Xcode_15.3.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMemory.h
--- /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMemory.h	2024-01-27 18:54:41
+++ /Applications/Xcode_15.3.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEMemory.h	2024-02-06 02:03:05
@@ -14,11 +14,12 @@
 #if TARGET_CPU_ARM64
 
 /*
-    We export this symbol, but this function should never be called direclty.
+    We export this symbol, but this function should never be called directly.
     Call be_memory_inline_jit_restrict_rwx_to_rw_with_witness directly.
 */
+__SWIFT_UNAVAILABLE
 __API_AVAILABLE(macos(14.3), ios(17.4))
-__API_UNAVAILABLE(tvos, watchos, driverkit)
+__API_UNAVAILABLE(tvos, watchos, driverkit, macCatalyst)
 __attribute__((preserve_all))
 __attribute__((optnone))
 __attribute__((noinline))
@@ -26,11 +27,12 @@
 BROWSERENGINE_EXPORT void be_memory_inline_jit_restrict_rwx_to_rw_with_witness_impl(void);
 
 /*
-    We export this symbol, but this function should never be called direclty.
+    We export this symbol, but this function should never be called directly.
     Call be_memory_inline_jit_restrict_rwx_to_rx_with_witness directly.
 */
+__SWIFT_UNAVAILABLE
 __API_AVAILABLE(macos(14.3), ios(17.4))
-__API_UNAVAILABLE(tvos, watchos, driverkit)
+__API_UNAVAILABLE(tvos, watchos, driverkit, macCatalyst)
 __attribute__((preserve_all))
 __attribute__((optnone))
 __attribute__((noinline))
@@ -41,8 +43,9 @@
     Returns true iff the inlinable version of the jit_write_protect API
     is available.
 */
+__SWIFT_UNAVAILABLE
 __API_AVAILABLE(macos(14.3), ios(17.4))
-__API_UNAVAILABLE(tvos, watchos, driverkit)
+__API_UNAVAILABLE(tvos, watchos, driverkit, macCatalyst)
 __attribute__((noinline))
 BROWSERENGINE_EXPORT int be_memory_inline_jit_restrict_with_witness_supported(void);
 
@@ -51,12 +54,12 @@
 // Ensure that your implementation does not use this diversifier for anything else.
 #define BE_JIT_WRITE_PROTECT_TAG 0x4a4954l
 
-#define JWP_STRINGIZE(exp) #exp
-#define JWP_STRINGIZE_VALUE_OF(exp) JWP_STRINGIZE(exp)
-#define JWP_SYMBOL_STRING(name) "_" #name
+#define _BE_STRINGIZE(exp) #exp
+#define _BE_STRINGIZE_VALUE_OF(exp) _BE_STRINGIZE(exp)
+#define _BE_SYMBOL_STRING(name) "_" #name
 
 /*
-    These functions that can toggle jit R^X permissions, while enforcing
+    These functions that can toggle JIT R^X permissions, while enforcing
     control flow integrity using PAC. This function is intended to be used
     only in performance-critical sections of code. Please consult the documentation
     extensively before relying on this API.
@@ -64,32 +67,24 @@
     This function should always be inlined. It will sign the return lr pointer
     as a witness using PAC, and then call into the implementation.
 
-    This implementation is not permitted to be inlined into users' binaries
+    This implementation is not permitted to be inlined into app binaries
     because the instruction sequence required may change in the future.
 
     Instead, we use a custom calling convention. This serves two purposes:
-    1) Performance. The effects of this call can be precisely modelled, so
+    1) Performance. The effects of this call can be precisely modeled, so
         the performance is as close as possible to the case where we can
         inline this body directly.
     2) Security. This calling convention greatly reduces the chances of spilling
         an important value to the stack. See below.
 
-    General notes on using this function securely:
+    In support of this function's security goals, users of this function must
+        confirm the following:
 
-    If an attacker has a general PAC bypass, then this function does not present
-    a meaningful security boundary, so we will only consider the case where an
-    attacker has a zero-diversified PAC bypass or some other kind of limited bypass.
-
-    The goal of W^X is to prevent the attacker from upgrading their weak PAC bypass
-    by writing a PAC signing gadget into the JIT region.
-
-    In support of this goal, users of this function must confirm the following:
-
-    1) Users must not emit general PAC signing gadgets.
+    1) You must not emit general PAC signing gadgets.
     2) The critical section defined by calls to these two functions must not
         loop on any induction variable that is spilled to the stack, or otherwise
         spill any important values there. An attacker can control these values.
-        If any values must be spilled or loaded from the heap, they should be signed
+        If any values must be spilled or loaded from the heap or stack, they should be signed
         outside the critical section, and authenticated inside.
     3) Do not create a gadget that is overly general. For example, wrapping this
         function inside a body like this is very bad:
@@ -103,12 +98,13 @@
 
         Each use of this function should be maximally inlined to reduce the power
         that attackers gain by manipulating calls to it.
- 
+
     There is an additional clang attribute that can help you detect these spills. Please
     look at the WebKit source code for an example.
 */
+__SWIFT_UNAVAILABLE
 __API_AVAILABLE(macos(14.3), ios(17.4))
-__API_UNAVAILABLE(tvos, watchos, driverkit)
+__API_UNAVAILABLE(tvos, watchos, driverkit, macCatalyst)
 __attribute__((preserve_all))
 __attribute__((always_inline))
 __attribute__((visibility("hidden")))
@@ -117,16 +113,14 @@
 void be_memory_inline_jit_restrict_rwx_to_rw_with_witness(void)
 {
     __asm__ volatile (
-    "adr x17, %=f" "\n"
+    "adr x0, %=f" "\n"
 
-    "movz x16, #" JWP_STRINGIZE_VALUE_OF(((BE_JIT_WRITE_PROTECT_TAG >>  0) & 0xFFFF)) ", lsl #0 \n"
-    "movk x16, #" JWP_STRINGIZE_VALUE_OF(((BE_JIT_WRITE_PROTECT_TAG >> 16) & 0xFFFF)) ", lsl #16\n"
+    "movz x1, #" _BE_STRINGIZE_VALUE_OF(((BE_JIT_WRITE_PROTECT_TAG >>  0) & 0xFFFF)) ", lsl #0 \n"
+    "movk x1, #" _BE_STRINGIZE_VALUE_OF(((BE_JIT_WRITE_PROTECT_TAG >> 16) & 0xFFFF)) ", lsl #16\n"
 
-    "pacib1716" "\n"
-    "mov x0, x17" "\n"
-    "mov x1, x16" "\n"
+    "pacib x0, x1" "\n"
 
-    "bl " JWP_SYMBOL_STRING(be_memory_inline_jit_restrict_rwx_to_rw_with_witness_impl) "\n"
+    "bl " _BE_SYMBOL_STRING(be_memory_inline_jit_restrict_rwx_to_rw_with_witness_impl) "\n"
     "%=:" "\n"
     "nop" "\n"
     : /* no output */
@@ -138,8 +132,9 @@
 /*
  See @be_memory_inline_jit_restrict_rwx_to_rw_with_witness
  */
+ __SWIFT_UNAVAILABLE
 __API_AVAILABLE(macos(14.3), ios(17.4))
-__API_UNAVAILABLE(tvos, watchos, driverkit)
+__API_UNAVAILABLE(tvos, watchos, driverkit, macCatalyst)
 __attribute__((preserve_all))
 __attribute__((always_inline))
 __attribute__((visibility("hidden")))
@@ -148,7 +143,7 @@
 void be_memory_inline_jit_restrict_rwx_to_rx_with_witness(void)
 {
     __asm__ volatile (
-    "bl " JWP_SYMBOL_STRING(be_memory_inline_jit_restrict_rwx_to_rx_with_witness_impl) "\n"
+    "bl " _BE_SYMBOL_STRING(be_memory_inline_jit_restrict_rwx_to_rx_with_witness_impl) "\n"
     "%=:" "\n"
     "nop" "\n"
     : /* no output */
@@ -157,9 +152,9 @@
     );
 }
 
-#undef JWP_STRINGIZE
-#undef JWP_STRINGIZE_VALUE_OF
-#undef JWP_SYMBOL_STRING
+#undef _BE_STRINGIZE
+#undef _BE_STRINGIZE_VALUE_OF
+#undef _BE_SYMBOL_STRING
 
 #endif // TARGET_CPU_ARM64
 #endif // TARGET_OS_OSX || TARGET_OS_IOS

```