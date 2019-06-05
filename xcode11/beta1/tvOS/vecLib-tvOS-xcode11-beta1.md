#vecLib.framework

``` diff
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h	2019-05-31 00:58:45.000000000 -0700
@@ -6,10 +6,6 @@
 #include <stddef.h>
 #include <stdint.h>
 
-#ifdef __cplusplus
-extern "C" {
-#endif
-
 // Availability
 #if __has_include( <Availability.h> )
 #include <Availability.h>
@@ -17,6 +13,10 @@
 #define __API_AVAILABLE(...)
 #endif
 
+#ifdef __cplusplus
+extern "C" {
+#endif
+
 // Nullability
 #if __has_feature(assume_nonnull)
   _Pragma("clang assume_nonnull begin")
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h	2019-05-31 00:58:44.000000000 -0700
@@ -249,10 +249,33 @@
 # include <cblas.h>
 #endif
 
-#if __has_include(<os/object.h>)
-# include <os/object.h>
+// Due to changes in the implementation of OS_ENUM that would break ABI,
+// we now define our own SPARSE_ENUM instead.
+// Note that as specifying an enum_extensibility attribute causes Swift to import things
+// differently compared to previous versions of Sparse, we disable it here to avoid
+// breaking backwards compatability.
+#if __has_attribute(enum_extensibility) && !defined(__swift__)
+#  define __SPARSE_ENUM_ATTR __attribute__((enum_extensibility(open)))
+#  define __SPARSE_ENUM_ATTR_CLOSED __attribute__((enum_extensibility(closed)))
 #else
-# define OS_ENUM(_name, _type, ...) enum { __VA_ARGS__ }; typedef _type _name##_t
+#  define __SPARSE_ENUM_ATTR
+#  define __SPARSE_ENUM_ATTR_CLOSED
+#endif // __has_attribute(enum_extensibility)
+
+#if __has_feature(objc_fixed_enum) || __has_extension(cxx_strong_enums)
+# define SPARSE_ENUM(_name, _type, ...) \
+         typedef enum : _type { __VA_ARGS__ } _name##_t
+# define SPARSE_CLOSED_ENUM(_name, _type, ...) \
+         typedef enum : _type { __VA_ARGS__ } \
+             __SPARSE_ENUM_ATTR_CLOSED _name##_t
+#else
+# define __SPARSE_ENUM_C_FALLBACK(_name, _type, ...) \
+         typedef _type _name##_t; enum _name { __VA_ARGS__ }
+# define SPARSE_ENUM(_name, _type, ...) \
+         typedef _type _name##_t; enum { __VA_ARGS__ }
+# define SPARSE_CLOSED_ENUM(_name, _type, ...) \
+         __SPARSE_ENUM_C_FALLBACK(_name, _type, ## __VA_ARGS__) \
+         __SPARSE_ENUM_ATTR_CLOSED
 #endif
 
 #if __has_include(<os/availability.h>)
@@ -287,7 +310,7 @@
  *  @constant SparseSymmetric A symmetric sparse matrix.  The SparseTriangle_t
  *    field indicates which triangle (upper or lower) is used to represent
  *    the matrix.                                                             */
-OS_ENUM(SparseKind, unsigned int,
+SPARSE_ENUM(SparseKind, unsigned int,
   SparseOrdinary       = 0,
   SparseTriangular     = 1,
   SparseUnitTriangular = 2,
@@ -308,7 +331,7 @@
  *            be used, and the upper triangle is implicitly zero.
  *            For symmetric matrices, indicates that the lower triangle is to
  *            be used; the upper triangle is implicitly defined by reflection.*/
-OS_ENUM(SparseTriangle, unsigned char,
+SPARSE_CLOSED_ENUM(SparseTriangle, unsigned char,
   SparseUpperTriangle = 0,
   SparseLowerTriangle = 1
 );
@@ -717,7 +740,7 @@
  *  @constant SparseParameterError        Error in user-supplied parameter.
  *  @constant SparseStatusReleased        Factorization object has been freed.
  */
-OS_ENUM(SparseStatus, int,
+SPARSE_ENUM(SparseStatus, int,
   SparseStatusOK            =  0,
   SparseFactorizationFailed = -1,
   SparseMatrixIsSingular    = -2,
@@ -743,7 +766,7 @@
  *  @constant SparseFactorizationCholeskyAtA
  *              QR factorization without storing Q (equivalent to A^TA = R^T R).
  */
-OS_ENUM(SparseFactorization, uint8_t,
+SPARSE_ENUM(SparseFactorization, uint8_t,
   SparseFactorizationCholesky = 0,
   SparseFactorizationLDLT = 1,
   SparseFactorizationLDLTUnpivoted = 2,
@@ -757,7 +780,7 @@
  *
  *  @constant SparseDefaultControl  Use default values.
  */
-OS_ENUM(SparseControl, uint32_t,
+SPARSE_ENUM(SparseControl, uint32_t,
   SparseDefaultControl = 0
 );
 
@@ -795,7 +818,7 @@
  *  @constant SparseOrderCOLAMD
  *              Column AMD ordering for A^T A. Not valid for symmetric
  *              factorizations (use AMD instead).                             */
-OS_ENUM(SparseOrder, uint8_t,
+SPARSE_ENUM(SparseOrder, uint8_t,
   SparseOrderDefault = 0,
   SparseOrderUser = 1,
   SparseOrderAMD = 2,
@@ -813,7 +836,7 @@
  *              scaling.
  *  @constant SparseScalingEquilibriationInf
  *              Norm equilibriation scaling using inf norm.                   */
-OS_ENUM(SparseScaling, uint8_t,
+SPARSE_ENUM(SparseScaling, uint8_t,
   SparseScalingDefault = 0,
   SparseScalingUser = 1,
   SparseScalingEquilibriationInf = 2,
@@ -1144,7 +1167,7 @@
  *    R factor subfactor, valid for QR and CholeskyAtA only.
  *  @constant SparseSubfactorRP
  *    Half-solve subfactor, valid for QR and CholeskyAtA only.                   */
-OS_ENUM(SparseSubfactor, uint8_t,
+SPARSE_ENUM(SparseSubfactor, uint8_t,
         SparseSubfactorInvalid = 0,
         SparseSubfactorP = 1,
         SparseSubfactorS = 2,
@@ -2987,7 +3010,7 @@
  *    Diagonal scaling preconditioner D_ii = 1.0 / || A_i ||_2, where A_i is
  *    i-th column of A.
  */
-OS_ENUM(SparsePreconditioner, int,
+SPARSE_ENUM(SparsePreconditioner, int,
   SparsePreconditionerNone = 0,
   SparsePreconditionerUser = 1,
   SparsePreconditionerDiagonal = 2,
@@ -3093,7 +3116,7 @@
  *    unlikely.
  *  @const SparseIterativeInternalError
  *    Some internal failure occured (e.g. memory allocation failed).          */
-OS_ENUM(SparseIterativeStatus, int,
+SPARSE_ENUM(SparseIterativeStatus, int,
   SparseIterativeConverged = 0,
   SparseIterativeMaxIterations = 1,
   SparseIterativeParameterError = -1,
@@ -3198,7 +3221,7 @@
  *    Use standard restarted GMRES. This method is not flexible.
  *  @const SparseVariantFGMRES
  *    Use Flexible GMRES. This method is flexible.                            */
-OS_ENUM(SparseGMRESVariant, uint8_t,
+SPARSE_ENUM(SparseGMRESVariant, uint8_t,
   SparseVariantDQGMRES = 0,
   SparseVariantGMRES = 1,
   SparseVariantFGMRES = 2
@@ -3275,11 +3298,11 @@
  *      || A^Tb - A^TAx ||_2 < rtol * || A^Tb - A^TAx_0 ||_2 + atol.
  *
  *  @const SparseLSMRCTFongSaunders
- *    Use the convergence test of Fond and Saunders:
+ *    Use the convergence test of Fong and Saunders:
  *      Either || b-Ax ||_2 < btol * || b ||_2 + atol * || A ||_2 || x ||_2
  *      or     || A^T (b-Ax) ||_2 < atol * || A ||_2 * || A-bx ||_2
  *      or     Estimated condition of matrix >= conditionLimit                */
-OS_ENUM(SparseLSMRConvergenceTest, int,
+SPARSE_ENUM(SparseLSMRConvergenceTest, int,
   SparseLSMRCTDefault = 0,
   SparseLSMRCTFongSaunders = 1,
 );
@@ -3301,7 +3324,7 @@
  *  For square, full rank unsymmetric or indefinite equations, use GMRES instead.
  *
  *  LSMR is described in the following paper:
- *  [1] D.C.-L. Fond and M.A. Saunders (2011), "LSMR: An iterative algoirthm for
+ *  [1] D.C.-L. Fong and M.A. Saunders (2011), "LSMR: An iterative algoirthm for
  *      sparse least-squares problems", SIAM J. Scientific Computing 33(5),
  *      pp 2950--2971.
  *
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementation.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementation.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementation.h	2019-06-01 13:40:55.000000000 -0700
@@ -218,7 +218,7 @@
 #endif /* SPARSE_CHECK_CONSISTENT_DS_VEC_OUT_PLACE */
 
 /* Iterative Methods */
-OS_ENUM(_SparseIterativeMethod, int,
+SPARSE_ENUM(_SparseIterativeMethod, int,
   /*! @abstract Conjugate Gradient */
   _SparseMethodCG = 0,
   /*! @abstract GMRES or variant */
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementationTyped.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementationTyped.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementationTyped.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementationTyped.h	2019-06-01 22:40:46.000000000 -0700
@@ -299,6 +299,7 @@
   SPARSE_PARAMETER_CHECK(workspace, _SPARSE_VARIANT(_SparseNullMatrix),
                          "Failed to allocate workspace of size %ld.\n", rowCount*sizeof(int));
   _SPARSE_VARIANT(SparseMatrix) result =  _SPARSE_VARIANT(_SparseConvertFromCoordinate)(rowCount, columnCount, blockCount, blockSize, attributes, row, column, data, storage, workspace);
+  result.structure.columnStarts = (long *)storage; // redundant to assignment in _SparseConvertFromCoordinate call, used to suppress static analyzer warning
   free(workspace);
   result.structure.attributes._allocatedBySparse = true;
   return result;
@@ -352,10 +353,10 @@
   int m = A.structure.blockSize * ((A.structure.attributes.transpose) ? A.structure.columnCount : A.structure.rowCount);
   int n = A.structure.blockSize * ((A.structure.attributes.transpose) ? A.structure.rowCount : A.structure.columnCount);
   SPARSE_PARAMETER_CHECK(n == x.count, /* No result */,
-                         "Matix dimensions (%dx%d) do not match x vector dimensions %dx%d\n",
+                         "Matrix dimensions (%dx%d) do not match x vector dimensions %dx%d\n",
                          m, n, x.count, 1);
   SPARSE_PARAMETER_CHECK(m == y.count, /* No result */,
-                         "Matix dimensions (%dx%d) do not match y vector dimensions %dx%d\n",
+                         "Matrix dimensions (%dx%d) do not match y vector dimensions %dx%d\n",
                          m, n, y.count, 1);
   _SPARSE_VARIANT(_SparseSpMV)(alpha, A, _SPARSE_VARIANT(_DenseMatrixFromVector)(x),
                                false, _SPARSE_VARIANT(_DenseMatrixFromVector)(y));
@@ -401,10 +402,10 @@
   int m = A.structure.blockSize * ((A.structure.attributes.transpose) ? A.structure.columnCount : A.structure.rowCount);
   int n = A.structure.blockSize * ((A.structure.attributes.transpose) ? A.structure.rowCount : A.structure.columnCount);
   SPARSE_PARAMETER_CHECK(n == x.count, /* No result */,
-                         "Matix dimensions (%dx%d) do not match x vector dimensions %dx%d\n",
+                         "Matrix dimensions (%dx%d) do not match x vector dimensions %dx%d\n",
                          m, n, x.count, 1);
   SPARSE_PARAMETER_CHECK(m == y.count, /* No result */,
-                         "Matix dimensions (%dx%d) do not match y vector dimensions %dx%d\n",
+                         "Matrix dimensions (%dx%d) do not match y vector dimensions %dx%d\n",
                          m, n, y.count, 1);
   _SPARSE_VARIANT(_SparseSpMV)(alpha, A, _SPARSE_VARIANT(_DenseMatrixFromVector)(x),
                                true, _SPARSE_VARIANT(_DenseMatrixFromVector)(y));
@@ -519,7 +520,6 @@
   }
   result.userFactorStorage = userFactorStorage; // Flag whether we should free memory on destruction or not
   if(!userWorkspace) options.free(workspace); // If we allocated workspace, free it
-  if(result.status < 0 && !userFactorStorage) options.free(factorStorage); // free anything we allocated on error
   return result;
 }
 
@@ -1582,12 +1582,12 @@
 
 static inline SPARSE_PUBLIC_INTERFACE
 void SparseCleanup(_SPARSE_VARIANT(SparseOpaqueFactorization) toFree) {
-  if (toFree.status >= 0) _SPARSE_VARIANT(_SparseDestroyOpaqueNumeric)(&toFree);
+  _SPARSE_VARIANT(_SparseDestroyOpaqueNumeric)(&toFree);
 }
 
 static inline SPARSE_PUBLIC_INTERFACE
 void SparseCleanup(_SPARSE_VARIANT(SparseOpaqueSubfactor) toFree) {
-  if (toFree.factor.status >= 0) _SPARSE_VARIANT(_SparseDestroyOpaqueNumeric)(&toFree.factor);
+  _SPARSE_VARIANT(_SparseDestroyOpaqueNumeric)(&toFree.factor);
 }
 
 static inline SPARSE_PUBLIC_INTERFACE
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h	2019-05-31 00:58:45.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   Basic Algebraic Operations for AltiVec
  
-     Version:    vecLib-671.250
+     Version:    vecLib-728.0
  
      Copyright:  Copyright (c) 1999-2019 by Apple Inc. All rights reserved.
  
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h	2019-06-01 13:43:25.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   Algebraic and logical operations on large operands.
  
-     Version:    vecLib-671.250
+     Version:    vecLib-728.0
  
      Copyright:  Copyright (c) 1999-2019 by Apple Inc. All rights reserved.
  
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h	2019-06-01 22:40:46.000000000 -0700
@@ -3,7 +3,7 @@
 
     Contains:   AltiVec DSP Interfaces
 
-    Version:    vecLib-671.250
+    Version:    vecLib-728.0
 
     Copyright:  Copyright (c) 2000-2019 by Apple Inc. All rights reserved.
 
@@ -238,8 +238,8 @@
     vDSP_Version0 is a major version number.
     vDSP_Version1 is a minor version number.
 */
-#define vDSP_Version0   671
-#define vDSP_Version1   250
+#define vDSP_Version0   728
+#define vDSP_Version1   0
 
 
 /*  Define types:
@@ -6071,7 +6071,7 @@
         These compute:
 
             for (n = 0; n < N; ++n)
-                C[n] = (A[n] - B[n]) * (C[n] - D[n]);
+                E[n] = (A[n] - B[n]) * (C[n] - D[n]);
     */
 
 
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h	2019-06-01 22:40:46.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-671.250
+     Version:    vecLib-728.0
  
      Copyright:  Copyright (c) 2000-2019 by Apple Inc. All rights reserved.
  
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h	2019-05-31 00:58:45.000000000 -0700
@@ -1,5 +1,5 @@
 /*
-vForce.h (from vecLib-671.250)
+vForce.h (from vecLib-728.0)
 Copyright (c) 1999-2019 by Apple Inc. All rights reserved.
 
 @APPLE_LICENSE_HEADER_START@
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h	2019-06-01 22:38:49.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-671.250
+     Version:    vecLib-728.0
  
      Copyright:  Copyright (c) 2000-2019 by Apple Inc. All rights reserved.
  
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h	2019-06-01 22:40:46.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-671.250
+     Version:    vecLib-728.0
  
      Copyright:  Copyright (c) 2000-2019 by Apple Inc. All rights reserved.
  
@@ -87,12 +87,11 @@
 #endif	/* defined _AltiVecPIMLanguageExtensionsAreEnabled */
 
 #elif defined(__i386__) || defined(__x86_64__)
+#include <immintrin.h>
 #ifdef __SSE__
 #if defined(__GNUC__)
-#include <xmmintrin.h>
 typedef float                   vFloat          __attribute__ ((__vector_size__ (16)));
 #else /* not __GNUC__ */
-#include <xmmintrin.h>
 typedef __m128                          vFloat;
 #endif /* __GNUC__ */
 #endif  /* defined(__SSE__) */
@@ -102,7 +101,6 @@
     
     #if defined(__GNUC__)
         #if defined(__GNUC_MINOR__) && (((__GNUC__ == 3) && (__GNUC_MINOR__ <= 3)) || (__GNUC__ < 3))
-            #include <xmmintrin.h>
             typedef __m128i vUInt8;
             typedef __m128i vSInt8;
             typedef __m128i vUInt16;
@@ -114,7 +112,6 @@
             typedef __m128i vSInt64;
             typedef __m128d vDouble;
         #else /* gcc-3.5 or later */
-            #include <emmintrin.h>
             typedef unsigned char           vUInt8          __attribute__ ((__vector_size__ (16)));
             typedef char                    vSInt8          __attribute__ ((__vector_size__ (16)));
             typedef unsigned short          vUInt16         __attribute__ ((__vector_size__ (16)));
@@ -127,7 +124,6 @@
             typedef double                  vDouble         __attribute__ ((__vector_size__ (16)));
         #endif /* __GNUC__ <= 3.3 */
     #else /* not __GNUC__ */
-        #include <emmintrin.h>
         typedef __m128i                         vUInt8;
         typedef __m128i                         vSInt8;
         typedef __m128i                         vUInt16;
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h	2019-05-31 01:00:17.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   vector and matrix functions for AltiVec
  
-     Version:    vecLib-671.250
+     Version:    vecLib-728.0
  
      Copyright:  Copyright (c) 1999-2019 by Apple Inc. All rights reserved.
  
diff -ruN /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h
--- /tmp/64254-22290/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h	2019-06-05 16:03:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h	2019-05-19 17:57:19.000000000 -0700
@@ -1,4 +1,4 @@
-/*  vfp.h (from vecLib-671.250)
+/*  vfp.h (from vecLib-728.0)
  *  Copyright (c) 1999-2019 by Apple Inc. All rights reserved.
  *
  *  Overview:
@@ -25,6 +25,7 @@
 
 #include "vecLibTypes.h"
 #include <stdint.h>
+
 #include <os/availability.h>
 
 #ifdef __cplusplus

```