#vecLib.framework

``` diff
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h	2017-10-06 22:11:05.000000000 -0400
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h	2018-02-22 15:26:23.000000000 -0500
@@ -4461,15 +4461,10 @@
 # pragma clang assume_nonnull end
 #endif
 
-#if   __MAC_OS_X_VERSION_MIN_REQUIRED  >= __MAC_10_13   || \
-      __IPHONE_OS_VERSION_MIN_REQUIRED >= __IPHONE_11_0 || \
-      __WATCH_OS_VERSION_MIN_REQUIRED  >= __WATCHOS_4_0 || \
-      __TV_OS_VERSION_MIN_REQUIRED     >= __TVOS_11_0
-# if defined SPARSE_INCLUDED_VIA_ACCELERATE /* Included via Accelerate */
-#  include <vecLib/Sparse/SolveImplementation.h>
-# else /* Standalone environments */
-#  include "SolveImplementation.h"
-# endif
+#if defined SPARSE_INCLUDED_VIA_ACCELERATE /* Included via Accelerate */
+# include <vecLib/Sparse/SolveImplementation.h>
+#else /* Standalone environments */
+# include "SolveImplementation.h"
 #endif
 
 #endif /* __has_attribute(overloadable) */

```