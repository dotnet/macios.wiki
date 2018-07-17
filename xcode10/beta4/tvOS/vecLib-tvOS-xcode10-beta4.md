#vecLib.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementationTyped.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementationTyped.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementationTyped.h	2018-06-29 18:41:50.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/SolveImplementationTyped.h	2018-07-12 11:49:05.000000000 +0200
@@ -1091,29 +1091,29 @@
       SPARSE_PARAMETER_CHECK(Xm == Bm, SparseIterativeParameterError,
                              "Counts of X (%d) and B (%d) do not match.", Xm, Bm);
       return _SPARSE_VARIANT(_SparseCGSolve)(&method.options.cg, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           // For CG, trans is only ever false (and requires A==A^T anyway)
-          if(accumulate) SparseMultiplyAdd(A, X, Y);
-          else           SparseMultiply(A, X, Y);
+          if(accumulate) SparseMultiplyAdd(A, X_, Y);
+          else           SparseMultiply(A, X_, Y);
         }, NULL);
     case _SparseMethodGMRES:
       // For GMRES A must be square, so X and B must have matching dimensions
       SPARSE_PARAMETER_CHECK(Xm == Bm, SparseIterativeParameterError,
                              "Counts of X (%d) and B (%d) do not match.", Xm, Bm);
       return _SPARSE_VARIANT(_SparseGMRESSolve)(&method.options.gmres, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           // For GMRES, trans is only ever false
-          if(accumulate) SparseMultiplyAdd(A, X, Y);
-          else           SparseMultiply(A, X, Y);        }, NULL);
+          if(accumulate) SparseMultiplyAdd(A, X_, Y);
+          else           SparseMultiply(A, X_, Y);        }, NULL);
     case _SparseMethodLSMR:
       return _SPARSE_VARIANT(_SparseLSMRSolve)(&method.options.lsmr, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           if(accumulate) {
-            if(trans==CblasNoTrans) SparseMultiplyAdd(A, X, Y);
-            else                    SparseMultiplyAdd(SparseGetTranspose(A), X, Y);
+            if(trans==CblasNoTrans) SparseMultiplyAdd(A, X_, Y);
+            else                    SparseMultiplyAdd(SparseGetTranspose(A), X_, Y);
           } else {
-            if(trans==CblasNoTrans) SparseMultiply(A, X, Y);
-            else                    SparseMultiply(SparseGetTranspose(A), X, Y);
+            if(trans==CblasNoTrans) SparseMultiply(A, X_, Y);
+            else                    SparseMultiply(SparseGetTranspose(A), X_, Y);
           }
         }, NULL);
     default:
@@ -1187,9 +1187,9 @@
       SPARSE_PARAMETER_CHECK(Xm == Bm, SparseIterativeParameterError,
                              "Counts of X (%d) and B (%d) do not match.", Xm, Bm);
       return _SPARSE_VARIANT(_SparseCGSolve)(&method.options.cg, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
          ApplyOperator(accumulate, trans,
-           (_SPARSE_VARIANT(DenseVector)) { .count=X.rowCount, .data=X.data },
+           (_SPARSE_VARIANT(DenseVector)) { .count=X_.rowCount, .data=X_.data },
            (_SPARSE_VARIANT(DenseVector)) { .count=Y.rowCount, .data=Y.data }
            );
         }, NULL );
@@ -1198,17 +1198,17 @@
       SPARSE_PARAMETER_CHECK(Xm == Bm, SparseIterativeParameterError,
                              "Counts of X (%d) and B (%d) do not match.", Xm, Bm);
       return _SPARSE_VARIANT(_SparseGMRESSolve)(&method.options.gmres, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           ApplyOperator(accumulate, trans,
-            (_SPARSE_VARIANT(DenseVector)) { .count=X.rowCount, .data=X.data },
+            (_SPARSE_VARIANT(DenseVector)) { .count=X_.rowCount, .data=X_.data },
             (_SPARSE_VARIANT(DenseVector)) { .count=Y.rowCount, .data=Y.data }
             );
         }, NULL );
     case _SparseMethodLSMR:
       return _SPARSE_VARIANT(_SparseLSMRSolve)(&method.options.lsmr, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           ApplyOperator(accumulate, trans,
-            (_SPARSE_VARIANT(DenseVector)) { .count=X.rowCount, .data=X.data },
+            (_SPARSE_VARIANT(DenseVector)) { .count=X_.rowCount, .data=X_.data },
             (_SPARSE_VARIANT(DenseVector)) { .count=Y.rowCount, .data=Y.data }
             );
         }, NULL );
@@ -1255,29 +1255,29 @@
   switch(method.method) {
     case _SparseMethodCG:
       result = _SPARSE_VARIANT(_SparseCGSolve)(&method.options.cg, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           // For CG, trans is only ever false
-          if(accumulate) SparseMultiplyAdd(A, X, Y);
-          else           SparseMultiply(A, X, Y);
+          if(accumulate) SparseMultiplyAdd(A, X_, Y);
+          else           SparseMultiply(A, X_, Y);
         }, &P);
       break;
     case _SparseMethodGMRES:
       result = _SPARSE_VARIANT(_SparseGMRESSolve)(&method.options.gmres, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           // For GMRES, trans is only ever false
-          if(accumulate) SparseMultiplyAdd(A, X, Y);
-          else           SparseMultiply(A, X, Y);
+          if(accumulate) SparseMultiplyAdd(A, X_, Y);
+          else           SparseMultiply(A, X_, Y);
         }, &P);
       break;
     case _SparseMethodLSMR:
       result = _SPARSE_VARIANT(_SparseLSMRSolve)(&method.options.lsmr, &X, &B,
-      ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+      ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
         if(accumulate) {
-          if(trans==CblasNoTrans) SparseMultiplyAdd(A, X, Y);
-          else                    SparseMultiplyAdd(SparseGetTranspose(A), X, Y);
+          if(trans==CblasNoTrans) SparseMultiplyAdd(A, X_, Y);
+          else                    SparseMultiplyAdd(SparseGetTranspose(A), X_, Y);
         } else {
-          if(trans==CblasNoTrans) SparseMultiply(A, X, Y);
-          else                    SparseMultiply(SparseGetTranspose(A), X, Y);
+          if(trans==CblasNoTrans) SparseMultiply(A, X_, Y);
+          else                    SparseMultiply(SparseGetTranspose(A), X_, Y);
         }
       }, &P);
       break;
@@ -1327,30 +1327,30 @@
       SPARSE_PARAMETER_CHECK(Xm == Bm, SparseIterativeParameterError,
                              "Counts of X (%d) and B (%d) do not match.", Xm, Bm);
       return _SPARSE_VARIANT(_SparseCGSolve)(&method.options.cg, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           // For CG, trans is only ever false (and requires A==A^T anyway)
-          if(accumulate) SparseMultiplyAdd(A, X, Y);
-          else           SparseMultiply(A, X, Y);
+          if(accumulate) SparseMultiplyAdd(A, X_, Y);
+          else           SparseMultiply(A, X_, Y);
         }, &Preconditioner);
     case _SparseMethodGMRES:
       // For GMRES A must be square, so X and B must have matching dimensions
       SPARSE_PARAMETER_CHECK(Xm == Bm, SparseIterativeParameterError,
                              "Counts of X (%d) and B (%d) do not match.", Xm, Bm);
       return _SPARSE_VARIANT(_SparseGMRESSolve)(&method.options.gmres, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           // For GMRES, trans is only ever false
-          if(accumulate) SparseMultiplyAdd(A, X, Y);
-          else           SparseMultiply(A, X, Y);
+          if(accumulate) SparseMultiplyAdd(A, X_, Y);
+          else           SparseMultiply(A, X_, Y);
         }, &Preconditioner);
     case _SparseMethodLSMR:
       return _SPARSE_VARIANT(_SparseLSMRSolve)(&method.options.lsmr, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           if(accumulate) {
-            if(trans==CblasNoTrans) SparseMultiplyAdd(A, X, Y);
-            else                    SparseMultiplyAdd(SparseGetTranspose(A), X, Y);
+            if(trans==CblasNoTrans) SparseMultiplyAdd(A, X_, Y);
+            else                    SparseMultiplyAdd(SparseGetTranspose(A), X_, Y);
           } else {
-            if(trans==CblasNoTrans) SparseMultiply(A, X, Y);
-            else                    SparseMultiply(SparseGetTranspose(A), X, Y);
+            if(trans==CblasNoTrans) SparseMultiply(A, X_, Y);
+            else                    SparseMultiply(SparseGetTranspose(A), X_, Y);
           }
         }, &Preconditioner);
     default:
@@ -1429,9 +1429,9 @@
       SPARSE_PARAMETER_CHECK(Xm == Bm, SparseIterativeParameterError,
                              "Counts of X (%d) and B (%d) do not match.", Xm, Bm);
       return _SPARSE_VARIANT(_SparseCGSolve)(&method.options.cg, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           ApplyOperator(accumulate, trans,
-            (_SPARSE_VARIANT(DenseVector)) { .count=X.rowCount, .data=X.data },
+            (_SPARSE_VARIANT(DenseVector)) { .count=X_.rowCount, .data=X_.data },
             (_SPARSE_VARIANT(DenseVector)) { .count=Y.rowCount, .data=Y.data }
             );
         }, &Preconditioner );
@@ -1440,17 +1440,17 @@
       SPARSE_PARAMETER_CHECK(Xm == Bm, SparseIterativeParameterError,
                              "Counts of X (%d) and B (%d) do not match.", Xm, Bm);
       return _SPARSE_VARIANT(_SparseGMRESSolve)(&method.options.gmres, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           ApplyOperator(accumulate, trans,
-            (_SPARSE_VARIANT(DenseVector)) { .count=X.rowCount, .data=X.data },
+            (_SPARSE_VARIANT(DenseVector)) { .count=X_.rowCount, .data=X_.data },
             (_SPARSE_VARIANT(DenseVector)) { .count=Y.rowCount, .data=Y.data }
             );
           }, &Preconditioner );
     case _SparseMethodLSMR:
       return _SPARSE_VARIANT(_SparseLSMRSolve)(&method.options.lsmr, &X, &B,
-        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X, _SPARSE_VARIANT(DenseMatrix) Y) {
+        ^void(bool accumulate, enum CBLAS_TRANSPOSE trans, _SPARSE_VARIANT(DenseMatrix) X_, _SPARSE_VARIANT(DenseMatrix) Y) {
           ApplyOperator(accumulate, trans,
-            (_SPARSE_VARIANT(DenseVector)) { .count=X.rowCount, .data=X.data },
+            (_SPARSE_VARIANT(DenseVector)) { .count=X_.rowCount, .data=X_.data },
             (_SPARSE_VARIANT(DenseVector)) { .count=Y.rowCount, .data=Y.data }
             );
         }, &Preconditioner );

```