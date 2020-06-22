#GLKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMathTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMathTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMathTypes.h	2020-03-06 13:47:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMathTypes.h	2020-06-18 10:46:35.000000000 -0400
@@ -10,7 +10,7 @@
 
 #import <GLKit/GLKitBase.h>
 
-#if TARGET_OS_MAC && !TARGET_OS_IPHONE
+#if defined __i386__ || defined __x86_64__
 	#ifndef __SSE3__
 		#warning "SSE3 instruction set not enabled. GLKit math routines will be slower."
 	#else
@@ -153,8 +153,8 @@
 #else
 union _GLKQuaternion
 {
-    struct { GLKVector3 v; float s; };
     struct { float x, y, z, w; };
+    struct { GLKVector3 v; float s; };
     float q[4];
 } __attribute__((aligned(16)));
 typedef union _GLKQuaternion GLKQuaternion;    
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMatrix3.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMatrix3.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMatrix3.h	2020-03-06 13:47:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMatrix3.h	2020-06-18 10:46:35.000000000 -0400
@@ -114,9 +114,9 @@
                                             float m10, float m11, float m12,
                                             float m20, float m21, float m22)
 {
-    GLKMatrix3 m = { m00, m01, m02,
-                     m10, m11, m12,
-                     m20, m21, m22 };
+    GLKMatrix3 m = {{ m00, m01, m02,
+                      m10, m11, m12,
+                      m20, m21, m22 }};
     return m;
 }
 
@@ -124,25 +124,25 @@
                                                         float m10, float m11, float m12,
                                                         float m20, float m21, float m22)
 {
-    GLKMatrix3 m = { m00, m10, m20,
-                     m01, m11, m21,
-                     m02, m12, m22 };
+    GLKMatrix3 m = {{ m00, m10, m20,
+                      m01, m11, m21,
+                      m02, m12, m22 }};
     return m;
 }
 
 GLK_INLINE GLKMatrix3 GLKMatrix3MakeWithArray(float values[9])
 {
-    GLKMatrix3 m = { values[0], values[1], values[2],
-                     values[3], values[4], values[5],
-                     values[6], values[7], values[8] };
+    GLKMatrix3 m = {{ values[0], values[1], values[2],
+                      values[3], values[4], values[5],
+                      values[6], values[7], values[8] }};
     return m;
 }
 
 GLK_INLINE GLKMatrix3 GLKMatrix3MakeWithArrayAndTranspose(float values[9])
 {
-    GLKMatrix3 m = { values[0], values[3], values[6],
-                     values[1], values[4], values[7],
-                     values[2], values[5], values[8] };
+    GLKMatrix3 m = {{ values[0], values[3], values[6],
+                      values[1], values[4], values[7],
+                      values[2], values[5], values[8] }};
     return m;
 }
 
@@ -150,9 +150,9 @@
                                                     GLKVector3 row1, 
                                                     GLKVector3 row2)
 {
-    GLKMatrix3 m = { row0.v[0], row1.v[0], row2.v[0],
-                     row0.v[1], row1.v[1], row2.v[1],
-                     row0.v[2], row1.v[2], row2.v[2] };
+    GLKMatrix3 m = {{ row0.v[0], row1.v[0], row2.v[0],
+                      row0.v[1], row1.v[1], row2.v[1],
+                      row0.v[2], row1.v[2], row2.v[2] }};
     return m;
 }
 
@@ -160,9 +160,9 @@
                                                        GLKVector3 column1, 
                                                        GLKVector3 column2)
 {
-    GLKMatrix3 m = { column0.v[0], column0.v[1], column0.v[2],
-                     column1.v[0], column1.v[1], column1.v[2],
-                     column2.v[0], column2.v[1], column2.v[2] };
+    GLKMatrix3 m = {{ column0.v[0], column0.v[1], column0.v[2],
+                      column1.v[0], column1.v[1], column1.v[2],
+                      column2.v[0], column2.v[1], column2.v[2] }};
     return m;
 }
 
@@ -180,17 +180,17 @@
     float _2z = z + z;
     float _2w = w + w;
     
-    GLKMatrix3 m = { 1.0f - _2y * y - _2z * z,
-                    _2x * y + _2w * z,
-                    _2x * z - _2w * y,
-
-                    _2x * y - _2w * z,
-                    1.0f - _2x * x - _2z * z,
-                    _2y * z + _2w * x,
-
-                    _2x * z + _2w * y,
-                    _2y * z - _2w * x,
-                    1.0f - _2x * x - _2y * y };
+    GLKMatrix3 m = {{ 1.0f - _2y * y - _2z * z,
+                     _2x * y + _2w * z,
+                     _2x * z - _2w * y,
+ 
+                     _2x * y - _2w * z,
+                     1.0f - _2x * x - _2z * z,
+                     _2y * z + _2w * x,
+ 
+                     _2x * z + _2w * y,
+                     _2y * z - _2w * x,
+                     1.0f - _2x * x - _2y * y }};
     
     return m;
 }
@@ -211,17 +211,17 @@
     float cosp = 1.0f - cos;
     float sin = sinf(radians);
     
-    GLKMatrix3 m = { cos + cosp * v.v[0] * v.v[0],
-                     cosp * v.v[0] * v.v[1] + v.v[2] * sin,
-                     cosp * v.v[0] * v.v[2] - v.v[1] * sin,
-
-                     cosp * v.v[0] * v.v[1] - v.v[2] * sin,
-                     cos + cosp * v.v[1] * v.v[1],
-                     cosp * v.v[1] * v.v[2] + v.v[0] * sin,
-
-                     cosp * v.v[0] * v.v[2] + v.v[1] * sin,
-                     cosp * v.v[1] * v.v[2] - v.v[0] * sin,
-                     cos + cosp * v.v[2] * v.v[2] };
+    GLKMatrix3 m = {{ cos + cosp * v.v[0] * v.v[0],
+                      cosp * v.v[0] * v.v[1] + v.v[2] * sin,
+                      cosp * v.v[0] * v.v[2] - v.v[1] * sin,
+ 
+                      cosp * v.v[0] * v.v[1] - v.v[2] * sin,
+                      cos + cosp * v.v[1] * v.v[1],
+                      cosp * v.v[1] * v.v[2] + v.v[0] * sin,
+ 
+                      cosp * v.v[0] * v.v[2] + v.v[1] * sin,
+                      cosp * v.v[1] * v.v[2] - v.v[0] * sin,
+                      cos + cosp * v.v[2] * v.v[2] }};
     
     return m;
 }
@@ -231,9 +231,9 @@
     float cos = cosf(radians);
     float sin = sinf(radians);
     
-    GLKMatrix3 m = { 1.0f, 0.0f, 0.0f,
+    GLKMatrix3 m = {{ 1.0f, 0.0f, 0.0f,
                      0.0f, cos, sin,
-                     0.0f, -sin, cos };
+                     0.0f, -sin, cos }};
     
     return m;
 }
@@ -243,9 +243,9 @@
     float cos = cosf(radians);
     float sin = sinf(radians);
     
-    GLKMatrix3 m = { cos, 0.0f, -sin,
-                     0.0f, 1.0f, 0.0f,
-                     sin, 0.0f, cos };
+    GLKMatrix3 m = {{ cos, 0.0f, -sin,
+                      0.0f, 1.0f, 0.0f,
+                      sin, 0.0f, cos }};
     
     return m;
 }
@@ -255,29 +255,29 @@
     float cos = cosf(radians);
     float sin = sinf(radians);
     
-    GLKMatrix3 m = { cos, sin, 0.0f,
-                     -sin, cos, 0.0f,
-                     0.0f, 0.0f, 1.0f };
+    GLKMatrix3 m = {{ cos, sin, 0.0f,
+                      -sin, cos, 0.0f,
+                      0.0f, 0.0f, 1.0f }};
     
     return m;
 }
 
 GLK_INLINE GLKMatrix2 GLKMatrix3GetMatrix2(GLKMatrix3 matrix)
 {
-    GLKMatrix2 m = { matrix.m[0], matrix.m[1],
-                     matrix.m[3], matrix.m[4] };
+    GLKMatrix2 m = {{ matrix.m[0], matrix.m[1],
+                      matrix.m[3], matrix.m[4] }};
     return m;
 }
 
 GLK_INLINE GLKVector3 GLKMatrix3GetRow(GLKMatrix3 matrix, int row)
 {
-    GLKVector3 v = { matrix.m[row], matrix.m[3 + row], matrix.m[6 + row] };
+    GLKVector3 v = {{ matrix.m[row], matrix.m[3 + row], matrix.m[6 + row] }};
     return v;
 }
 
 GLK_INLINE GLKVector3 GLKMatrix3GetColumn(GLKMatrix3 matrix, int column)
 {
-    GLKVector3 v = { matrix.m[column * 3 + 0], matrix.m[column * 3 + 1], matrix.m[column * 3 + 2] };
+    GLKVector3 v = {{ matrix.m[column * 3 + 0], matrix.m[column * 3 + 1], matrix.m[column * 3 + 2] }};
     return v;
 }
 
@@ -301,9 +301,9 @@
     
 GLK_INLINE GLKMatrix3 GLKMatrix3Transpose(GLKMatrix3 matrix)
 {
-    GLKMatrix3 m = { matrix.m[0], matrix.m[3], matrix.m[6],
-                     matrix.m[1], matrix.m[4], matrix.m[7],
-                     matrix.m[2], matrix.m[5], matrix.m[8] };
+    GLKMatrix3 m = {{ matrix.m[0], matrix.m[3], matrix.m[6],
+                      matrix.m[1], matrix.m[4], matrix.m[7],
+                      matrix.m[2], matrix.m[5], matrix.m[8] }};
     return m;
 }
  
@@ -455,25 +455,25 @@
     
 GLK_INLINE GLKMatrix3 GLKMatrix3Scale(GLKMatrix3 matrix, float sx, float sy, float sz)
 {
-    GLKMatrix3 m = { matrix.m[0] * sx, matrix.m[1] * sx, matrix.m[2] * sx,
-                     matrix.m[3] * sy, matrix.m[4] * sy, matrix.m[5] * sy,
-                     matrix.m[6] * sz, matrix.m[7] * sz, matrix.m[8] * sz };
+    GLKMatrix3 m = {{ matrix.m[0] * sx, matrix.m[1] * sx, matrix.m[2] * sx,
+                      matrix.m[3] * sy, matrix.m[4] * sy, matrix.m[5] * sy,
+                      matrix.m[6] * sz, matrix.m[7] * sz, matrix.m[8] * sz }};
     return m;
 }
 
 GLK_INLINE GLKMatrix3 GLKMatrix3ScaleWithVector3(GLKMatrix3 matrix, GLKVector3 scaleVector)
 {
-    GLKMatrix3 m = { matrix.m[0] * scaleVector.v[0], matrix.m[1] * scaleVector.v[0], matrix.m[2] * scaleVector.v[0],
-                     matrix.m[3] * scaleVector.v[1], matrix.m[4] * scaleVector.v[1], matrix.m[5] * scaleVector.v[1],
-                     matrix.m[6] * scaleVector.v[2], matrix.m[7] * scaleVector.v[2], matrix.m[8] * scaleVector.v[2] };
+    GLKMatrix3 m = {{ matrix.m[0] * scaleVector.v[0], matrix.m[1] * scaleVector.v[0], matrix.m[2] * scaleVector.v[0],
+                      matrix.m[3] * scaleVector.v[1], matrix.m[4] * scaleVector.v[1], matrix.m[5] * scaleVector.v[1],
+                      matrix.m[6] * scaleVector.v[2], matrix.m[7] * scaleVector.v[2], matrix.m[8] * scaleVector.v[2] }};
     return m;
 }
 
 GLK_INLINE GLKMatrix3 GLKMatrix3ScaleWithVector4(GLKMatrix3 matrix, GLKVector4 scaleVector)
 {
-    GLKMatrix3 m = { matrix.m[0] * scaleVector.v[0], matrix.m[1] * scaleVector.v[0], matrix.m[2] * scaleVector.v[0],
-                     matrix.m[3] * scaleVector.v[1], matrix.m[4] * scaleVector.v[1], matrix.m[5] * scaleVector.v[1],
-                     matrix.m[6] * scaleVector.v[2], matrix.m[7] * scaleVector.v[2], matrix.m[8] * scaleVector.v[2] };
+    GLKMatrix3 m = {{ matrix.m[0] * scaleVector.v[0], matrix.m[1] * scaleVector.v[0], matrix.m[2] * scaleVector.v[0],
+                      matrix.m[3] * scaleVector.v[1], matrix.m[4] * scaleVector.v[1], matrix.m[5] * scaleVector.v[1],
+                      matrix.m[6] * scaleVector.v[2], matrix.m[7] * scaleVector.v[2], matrix.m[8] * scaleVector.v[2] }};
     return m;
 }
 
@@ -515,9 +515,9 @@
 
 GLK_INLINE GLKVector3 GLKMatrix3MultiplyVector3(GLKMatrix3 matrixLeft, GLKVector3 vectorRight)
 {
-    GLKVector3 v = { matrixLeft.m[0] * vectorRight.v[0] + matrixLeft.m[3] * vectorRight.v[1] + matrixLeft.m[6] * vectorRight.v[2],
-                     matrixLeft.m[1] * vectorRight.v[0] + matrixLeft.m[4] * vectorRight.v[1] + matrixLeft.m[7] * vectorRight.v[2],
-                     matrixLeft.m[2] * vectorRight.v[0] + matrixLeft.m[5] * vectorRight.v[1] + matrixLeft.m[8] * vectorRight.v[2] };
+    GLKVector3 v = {{ matrixLeft.m[0] * vectorRight.v[0] + matrixLeft.m[3] * vectorRight.v[1] + matrixLeft.m[6] * vectorRight.v[2],
+                      matrixLeft.m[1] * vectorRight.v[0] + matrixLeft.m[4] * vectorRight.v[1] + matrixLeft.m[7] * vectorRight.v[2],
+                      matrixLeft.m[2] * vectorRight.v[0] + matrixLeft.m[5] * vectorRight.v[1] + matrixLeft.m[8] * vectorRight.v[2] }};
     return v;
 }
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMatrix4.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMatrix4.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMatrix4.h	2020-05-02 22:36:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKMatrix4.h	2020-06-18 10:41:23.000000000 -0400
@@ -218,10 +218,10 @@
                                             float m20, float m21, float m22, float m23,
                                             float m30, float m31, float m32, float m33)
 {
-    GLKMatrix4 m = { m00, m01, m02, m03,
-                     m10, m11, m12, m13,
-                     m20, m21, m22, m23,
-                     m30, m31, m32, m33 };
+    GLKMatrix4 m = {{ m00, m01, m02, m03,
+                      m10, m11, m12, m13,
+                      m20, m21, m22, m23,
+                      m30, m31, m32, m33 }};
     return m;
 }
 
@@ -230,19 +230,19 @@
                                                         float m20, float m21, float m22, float m23,
                                                         float m30, float m31, float m32, float m33)
 {
-    GLKMatrix4 m = { m00, m10, m20, m30,
-                     m01, m11, m21, m31,
-                     m02, m12, m22, m32,
-                     m03, m13, m23, m33 };
+    GLKMatrix4 m = {{ m00, m10, m20, m30,
+                      m01, m11, m21, m31,
+                      m02, m12, m22, m32,
+                      m03, m13, m23, m33 }};
     return m;
 }
     
 GLK_INLINE GLKMatrix4 GLKMatrix4MakeWithArray(float values[16])
 {
-    GLKMatrix4 m = { values[0], values[1], values[2], values[3],
-                     values[4], values[5], values[6], values[7],
-                     values[8], values[9], values[10], values[11],
-                     values[12], values[13], values[14], values[15] };
+    GLKMatrix4 m = {{ values[0], values[1], values[2], values[3],
+                      values[4], values[5], values[6], values[7],
+                      values[8], values[9], values[10], values[11],
+                      values[12], values[13], values[14], values[15] }};
     return m;
 }
  
@@ -252,10 +252,10 @@
     float32x4x4_t m = vld4q_f32(values);
     return *(GLKMatrix4 *)&m;
 #else
-    GLKMatrix4 m = { values[0], values[4], values[8], values[12],
-                     values[1], values[5], values[9], values[13],
-                     values[2], values[6], values[10], values[14],
-                     values[3], values[7], values[11], values[15] };
+    GLKMatrix4 m = {{ values[0], values[4], values[8], values[12],
+                      values[1], values[5], values[9], values[13],
+                      values[2], values[6], values[10], values[14],
+                      values[3], values[7], values[11], values[15] }};
     return m;
 #endif
 }
@@ -265,10 +265,10 @@
                                                     GLKVector4 row2,
                                                     GLKVector4 row3)
 {
-    GLKMatrix4 m = { row0.v[0], row1.v[0], row2.v[0], row3.v[0],
-                     row0.v[1], row1.v[1], row2.v[1], row3.v[1],
-                     row0.v[2], row1.v[2], row2.v[2], row3.v[2],
-                     row0.v[3], row1.v[3], row2.v[3], row3.v[3] };
+    GLKMatrix4 m = {{ row0.v[0], row1.v[0], row2.v[0], row3.v[0],
+                      row0.v[1], row1.v[1], row2.v[1], row3.v[1],
+                      row0.v[2], row1.v[2], row2.v[2], row3.v[2],
+                      row0.v[3], row1.v[3], row2.v[3], row3.v[3] }};
     return m;
 }
 
@@ -292,10 +292,10 @@
     *((__m128*)&m.m[12]) = *(__m128*)&column3;
     return m;
 #else
-    GLKMatrix4 m = { column0.v[0], column0.v[1], column0.v[2], column0.v[3],
-                     column1.v[0], column1.v[1], column1.v[2], column1.v[3],
-                     column2.v[0], column2.v[1], column2.v[2], column2.v[3],
-                     column3.v[0], column3.v[1], column3.v[2], column3.v[3] };
+    GLKMatrix4 m = {{ column0.v[0], column0.v[1], column0.v[2], column0.v[3],
+                      column1.v[0], column1.v[1], column1.v[2], column1.v[3],
+                      column2.v[0], column2.v[1], column2.v[2], column2.v[3],
+                      column3.v[0], column3.v[1], column3.v[2], column3.v[3] }};
     return m;
 #endif
 }
@@ -314,22 +314,22 @@
     float _2z = z + z;
     float _2w = w + w;
     
-    GLKMatrix4 m = { 1.0f - _2y * y - _2z * z,
-                     _2x * y + _2w * z,
-                     _2x * z - _2w * y,
-                     0.0f,
-                     _2x * y - _2w * z,
-                     1.0f - _2x * x - _2z * z,
-                     _2y * z + _2w * x,
-                     0.0f,
-                     _2x * z + _2w * y,
-                     _2y * z - _2w * x,
-                     1.0f - _2x * x - _2y * y,
-                     0.0f,
-                     0.0f,
-                     0.0f,
-                     0.0f,
-                     1.0f };
+    GLKMatrix4 m = {{ 1.0f - _2y * y - _2z * z,
+                      _2x * y + _2w * z,
+                      _2x * z - _2w * y,
+                      0.0f,
+                      _2x * y - _2w * z,
+                      1.0f - _2x * x - _2z * z,
+                      _2y * z + _2w * x,
+                      0.0f,
+                      _2x * z + _2w * y,
+                      _2y * z - _2w * x,
+                      1.0f - _2x * x - _2y * y,
+                      0.0f,
+                      0.0f,
+                      0.0f,
+                      0.0f,
+                      1.0f }};
     
     return m;
 }
@@ -359,22 +359,22 @@
     float cosp = 1.0f - cos;
     float sin = sinf(radians);
     
-    GLKMatrix4 m = { cos + cosp * v.v[0] * v.v[0],
-                     cosp * v.v[0] * v.v[1] + v.v[2] * sin,
-                     cosp * v.v[0] * v.v[2] - v.v[1] * sin,
-                     0.0f,
-                     cosp * v.v[0] * v.v[1] - v.v[2] * sin,
-                     cos + cosp * v.v[1] * v.v[1],
-                     cosp * v.v[1] * v.v[2] + v.v[0] * sin,
-                     0.0f,
-                     cosp * v.v[0] * v.v[2] + v.v[1] * sin,
-                     cosp * v.v[1] * v.v[2] - v.v[0] * sin,
-                     cos + cosp * v.v[2] * v.v[2],
-                     0.0f,
-                     0.0f,
-                     0.0f,
-                     0.0f,
-                     1.0f };
+    GLKMatrix4 m = {{ cos + cosp * v.v[0] * v.v[0],
+                      cosp * v.v[0] * v.v[1] + v.v[2] * sin,
+                      cosp * v.v[0] * v.v[2] - v.v[1] * sin,
+                      0.0f,
+                      cosp * v.v[0] * v.v[1] - v.v[2] * sin,
+                      cos + cosp * v.v[1] * v.v[1],
+                      cosp * v.v[1] * v.v[2] + v.v[0] * sin,
+                      0.0f,
+                      cosp * v.v[0] * v.v[2] + v.v[1] * sin,
+                      cosp * v.v[1] * v.v[2] - v.v[0] * sin,
+                      cos + cosp * v.v[2] * v.v[2],
+                      0.0f,
+                      0.0f,
+                      0.0f,
+                      0.0f,
+                      1.0f }};
 
     return m;
 }
@@ -384,10 +384,10 @@
     float cos = cosf(radians);
     float sin = sinf(radians);
     
-    GLKMatrix4 m = { 1.0f, 0.0f, 0.0f, 0.0f,
-                     0.0f, cos, sin, 0.0f,
-                     0.0f, -sin, cos, 0.0f,
-                     0.0f, 0.0f, 0.0f, 1.0f };
+    GLKMatrix4 m = {{ 1.0f, 0.0f, 0.0f, 0.0f,
+                      0.0f, cos, sin, 0.0f,
+                      0.0f, -sin, cos, 0.0f,
+                      0.0f, 0.0f, 0.0f, 1.0f }};
     
     return m;
 }
@@ -397,10 +397,10 @@
     float cos = cosf(radians);
     float sin = sinf(radians);
     
-    GLKMatrix4 m = { cos, 0.0f, -sin, 0.0f,
-                     0.0f, 1.0f, 0.0f, 0.0f,
-                     sin, 0.0f, cos, 0.0f,
-                     0.0f, 0.0f, 0.0f, 1.0f };
+    GLKMatrix4 m = {{ cos, 0.0f, -sin, 0.0f,
+                      0.0f, 1.0f, 0.0f, 0.0f,
+                      sin, 0.0f, cos, 0.0f,
+                      0.0f, 0.0f, 0.0f, 1.0f }};
     
     return m;
 }
@@ -410,10 +410,10 @@
     float cos = cosf(radians);
     float sin = sinf(radians);
     
-    GLKMatrix4 m = { cos, sin, 0.0f, 0.0f,
-                     -sin, cos, 0.0f, 0.0f,
-                     0.0f, 0.0f, 1.0f, 0.0f,
-                     0.0f, 0.0f, 0.0f, 1.0f };
+    GLKMatrix4 m = {{ cos, sin, 0.0f, 0.0f,
+                      -sin, cos, 0.0f, 0.0f,
+                      0.0f, 0.0f, 1.0f, 0.0f,
+                      0.0f, 0.0f, 0.0f, 1.0f }};
     
     return m;
 }
@@ -422,10 +422,10 @@
 {
     float cotan = 1.0f / tanf(fovyRadians / 2.0f);
     
-    GLKMatrix4 m = { cotan / aspect, 0.0f, 0.0f, 0.0f,
-                     0.0f, cotan, 0.0f, 0.0f,
-                     0.0f, 0.0f, (farZ + nearZ) / (nearZ - farZ), -1.0f,
-                     0.0f, 0.0f, (2.0f * farZ * nearZ) / (nearZ - farZ), 0.0f };
+    GLKMatrix4 m = {{ cotan / aspect, 0.0f, 0.0f, 0.0f,
+                      0.0f, cotan, 0.0f, 0.0f,
+                      0.0f, 0.0f, (farZ + nearZ) / (nearZ - farZ), -1.0f,
+                      0.0f, 0.0f, (2.0f * farZ * nearZ) / (nearZ - farZ), 0.0f }};
     
     return m;
 }
@@ -441,10 +441,10 @@
     float fan = farZ + nearZ;
     float fsn = farZ - nearZ;
     
-    GLKMatrix4 m = { 2.0f * nearZ / rsl, 0.0f, 0.0f, 0.0f,
-                     0.0f, 2.0f * nearZ / tsb, 0.0f, 0.0f,
-                     ral / rsl, tab / tsb, -fan / fsn, -1.0f,
-                     0.0f, 0.0f, (-2.0f * farZ * nearZ) / fsn, 0.0f };
+    GLKMatrix4 m = {{ 2.0f * nearZ / rsl, 0.0f, 0.0f, 0.0f,
+                      0.0f, 2.0f * nearZ / tsb, 0.0f, 0.0f,
+                      ral / rsl, tab / tsb, -fan / fsn, -1.0f,
+                      0.0f, 0.0f, (-2.0f * farZ * nearZ) / fsn, 0.0f }};
     
     return m;
 }
@@ -460,10 +460,10 @@
     float fan = farZ + nearZ;
     float fsn = farZ - nearZ;
     
-    GLKMatrix4 m = { 2.0f / rsl, 0.0f, 0.0f, 0.0f,
-                     0.0f, 2.0f / tsb, 0.0f, 0.0f,
-                     0.0f, 0.0f, -2.0f / fsn, 0.0f,
-                     -ral / rsl, -tab / tsb, -fan / fsn, 1.0f };
+    GLKMatrix4 m = {{ 2.0f / rsl, 0.0f, 0.0f, 0.0f,
+                      0.0f, 2.0f / tsb, 0.0f, 0.0f,
+                      0.0f, 0.0f, -2.0f / fsn, 0.0f,
+                      -ral / rsl, -tab / tsb, -fan / fsn, 1.0f }};
                      
     return m;
 }
@@ -472,42 +472,42 @@
                                                   float centerX, float centerY, float centerZ,
                                                   float upX, float upY, float upZ)
 {
-    GLKVector3 ev = { eyeX, eyeY, eyeZ };
-    GLKVector3 cv = { centerX, centerY, centerZ };
-    GLKVector3 uv = { upX, upY, upZ };
+    GLKVector3 ev = {{ eyeX, eyeY, eyeZ }};
+    GLKVector3 cv = {{ centerX, centerY, centerZ }};
+    GLKVector3 uv = {{ upX, upY, upZ }};
     GLKVector3 n = GLKVector3Normalize(GLKVector3Add(ev, GLKVector3Negate(cv)));
     GLKVector3 u = GLKVector3Normalize(GLKVector3CrossProduct(uv, n));
     GLKVector3 v = GLKVector3CrossProduct(n, u);
     
-    GLKMatrix4 m = { u.v[0], v.v[0], n.v[0], 0.0f,
-                     u.v[1], v.v[1], n.v[1], 0.0f,
-                     u.v[2], v.v[2], n.v[2], 0.0f,
-                     GLKVector3DotProduct(GLKVector3Negate(u), ev),
-                     GLKVector3DotProduct(GLKVector3Negate(v), ev),
-                     GLKVector3DotProduct(GLKVector3Negate(n), ev),
-                     1.0f };
+    GLKMatrix4 m = {{ u.v[0], v.v[0], n.v[0], 0.0f,
+                      u.v[1], v.v[1], n.v[1], 0.0f,
+                      u.v[2], v.v[2], n.v[2], 0.0f,
+                      GLKVector3DotProduct(GLKVector3Negate(u), ev),
+                      GLKVector3DotProduct(GLKVector3Negate(v), ev),
+                      GLKVector3DotProduct(GLKVector3Negate(n), ev),
+                      1.0f }};
     
     return m;
 }
   
 GLK_INLINE GLKMatrix3 GLKMatrix4GetMatrix3(GLKMatrix4 matrix)
 {
-    GLKMatrix3 m = { matrix.m[0], matrix.m[1], matrix.m[2],
-                     matrix.m[4], matrix.m[5], matrix.m[6],
-                     matrix.m[8], matrix.m[9], matrix.m[10] };
+    GLKMatrix3 m = {{ matrix.m[0], matrix.m[1], matrix.m[2],
+                      matrix.m[4], matrix.m[5], matrix.m[6],
+                      matrix.m[8], matrix.m[9], matrix.m[10] }};
     return m;
 }
 
 GLK_INLINE GLKMatrix2 GLKMatrix4GetMatrix2(GLKMatrix4 matrix)
 {
-    GLKMatrix2 m = { matrix.m[0], matrix.m[1],
-                     matrix.m[4], matrix.m[5] };
+    GLKMatrix2 m = {{ matrix.m[0], matrix.m[1],
+                      matrix.m[4], matrix.m[5] }};
     return m;
 }
 
 GLK_INLINE GLKVector4 GLKMatrix4GetRow(GLKMatrix4 matrix, int row)
 {
-    GLKVector4 v = { matrix.m[row], matrix.m[4 + row], matrix.m[8 + row], matrix.m[12 + row] };
+    GLKVector4 v = {{ matrix.m[row], matrix.m[4 + row], matrix.m[8 + row], matrix.m[12 + row] }};
     return v;
 }
 
@@ -520,7 +520,7 @@
     __m128 v = _mm_load_ps(&matrix.m[column * 4]);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { matrix.m[column * 4 + 0], matrix.m[column * 4 + 1], matrix.m[column * 4 + 2], matrix.m[column * 4 + 3] };
+    GLKVector4 v = {{ matrix.m[column * 4 + 0], matrix.m[column * 4 + 1], matrix.m[column * 4 + 2], matrix.m[column * 4 + 3] }};
     return v;
 #endif
 }
@@ -560,10 +560,10 @@
     float32x4x4_t m = vld4q_f32(matrix.m);
     return *(GLKMatrix4 *)&m;
 #else
-    GLKMatrix4 m = { matrix.m[0], matrix.m[4], matrix.m[8], matrix.m[12],
-                     matrix.m[1], matrix.m[5], matrix.m[9], matrix.m[13],
-                     matrix.m[2], matrix.m[6], matrix.m[10], matrix.m[14],
-                     matrix.m[3], matrix.m[7], matrix.m[11], matrix.m[15] };
+    GLKMatrix4 m = {{ matrix.m[0], matrix.m[4], matrix.m[8], matrix.m[12],
+                      matrix.m[1], matrix.m[5], matrix.m[9], matrix.m[13],
+                      matrix.m[2], matrix.m[6], matrix.m[10], matrix.m[14],
+                      matrix.m[3], matrix.m[7], matrix.m[11], matrix.m[15] }};
     return m;
 #endif
 }
@@ -762,37 +762,37 @@
     
 GLK_INLINE GLKMatrix4 GLKMatrix4Translate(GLKMatrix4 matrix, float tx, float ty, float tz)
 {
-    GLKMatrix4 m = { matrix.m[0], matrix.m[1], matrix.m[2], matrix.m[3],
-                     matrix.m[4], matrix.m[5], matrix.m[6], matrix.m[7],
-                     matrix.m[8], matrix.m[9], matrix.m[10], matrix.m[11],
-                     matrix.m[0] * tx + matrix.m[4] * ty + matrix.m[8] * tz + matrix.m[12],
-                     matrix.m[1] * tx + matrix.m[5] * ty + matrix.m[9] * tz + matrix.m[13],
-                     matrix.m[2] * tx + matrix.m[6] * ty + matrix.m[10] * tz + matrix.m[14],
-                     matrix.m[3] * tx + matrix.m[7] * ty + matrix.m[11] * tz + matrix.m[15] };
+    GLKMatrix4 m = {{ matrix.m[0], matrix.m[1], matrix.m[2], matrix.m[3],
+                      matrix.m[4], matrix.m[5], matrix.m[6], matrix.m[7],
+                      matrix.m[8], matrix.m[9], matrix.m[10], matrix.m[11],
+                      matrix.m[0] * tx + matrix.m[4] * ty + matrix.m[8] * tz + matrix.m[12],
+                      matrix.m[1] * tx + matrix.m[5] * ty + matrix.m[9] * tz + matrix.m[13],
+                      matrix.m[2] * tx + matrix.m[6] * ty + matrix.m[10] * tz + matrix.m[14],
+                      matrix.m[3] * tx + matrix.m[7] * ty + matrix.m[11] * tz + matrix.m[15] }};
     return m;
 }
  
 GLK_INLINE GLKMatrix4 GLKMatrix4TranslateWithVector3(GLKMatrix4 matrix, GLKVector3 translationVector)
 {
-    GLKMatrix4 m = { matrix.m[0], matrix.m[1], matrix.m[2], matrix.m[3],
-                     matrix.m[4], matrix.m[5], matrix.m[6], matrix.m[7],
-                     matrix.m[8], matrix.m[9], matrix.m[10], matrix.m[11],
-                     matrix.m[0] * translationVector.v[0] + matrix.m[4] * translationVector.v[1] + matrix.m[8] * translationVector.v[2] + matrix.m[12],
-                     matrix.m[1] * translationVector.v[0] + matrix.m[5] * translationVector.v[1] + matrix.m[9] * translationVector.v[2] + matrix.m[13],
-                     matrix.m[2] * translationVector.v[0] + matrix.m[6] * translationVector.v[1] + matrix.m[10] * translationVector.v[2] + matrix.m[14],
-                     matrix.m[3] * translationVector.v[0] + matrix.m[7] * translationVector.v[1] + matrix.m[11] * translationVector.v[2] + matrix.m[15] };
+    GLKMatrix4 m = {{ matrix.m[0], matrix.m[1], matrix.m[2], matrix.m[3],
+                      matrix.m[4], matrix.m[5], matrix.m[6], matrix.m[7],
+                      matrix.m[8], matrix.m[9], matrix.m[10], matrix.m[11],
+                      matrix.m[0] * translationVector.v[0] + matrix.m[4] * translationVector.v[1] + matrix.m[8] * translationVector.v[2] + matrix.m[12],
+                      matrix.m[1] * translationVector.v[0] + matrix.m[5] * translationVector.v[1] + matrix.m[9] * translationVector.v[2] + matrix.m[13],
+                      matrix.m[2] * translationVector.v[0] + matrix.m[6] * translationVector.v[1] + matrix.m[10] * translationVector.v[2] + matrix.m[14],
+                      matrix.m[3] * translationVector.v[0] + matrix.m[7] * translationVector.v[1] + matrix.m[11] * translationVector.v[2] + matrix.m[15] }};
     return m;
 }
     
 GLK_INLINE GLKMatrix4 GLKMatrix4TranslateWithVector4(GLKMatrix4 matrix, GLKVector4 translationVector)
 {
-    GLKMatrix4 m = { matrix.m[0], matrix.m[1], matrix.m[2], matrix.m[3],
-                     matrix.m[4], matrix.m[5], matrix.m[6], matrix.m[7],
-                     matrix.m[8], matrix.m[9], matrix.m[10], matrix.m[11],
-                     matrix.m[0] * translationVector.v[0] + matrix.m[4] * translationVector.v[1] + matrix.m[8] * translationVector.v[2] + matrix.m[12],
-                     matrix.m[1] * translationVector.v[0] + matrix.m[5] * translationVector.v[1] + matrix.m[9] * translationVector.v[2] + matrix.m[13],
-                     matrix.m[2] * translationVector.v[0] + matrix.m[6] * translationVector.v[1] + matrix.m[10] * translationVector.v[2] + matrix.m[14],
-                     matrix.m[3] * translationVector.v[0] + matrix.m[7] * translationVector.v[1] + matrix.m[11] * translationVector.v[2] + matrix.m[15] };
+    GLKMatrix4 m = {{ matrix.m[0], matrix.m[1], matrix.m[2], matrix.m[3],
+                      matrix.m[4], matrix.m[5], matrix.m[6], matrix.m[7],
+                      matrix.m[8], matrix.m[9], matrix.m[10], matrix.m[11],
+                      matrix.m[0] * translationVector.v[0] + matrix.m[4] * translationVector.v[1] + matrix.m[8] * translationVector.v[2] + matrix.m[12],
+                      matrix.m[1] * translationVector.v[0] + matrix.m[5] * translationVector.v[1] + matrix.m[9] * translationVector.v[2] + matrix.m[13],
+                      matrix.m[2] * translationVector.v[0] + matrix.m[6] * translationVector.v[1] + matrix.m[10] * translationVector.v[2] + matrix.m[14],
+                      matrix.m[3] * translationVector.v[0] + matrix.m[7] * translationVector.v[1] + matrix.m[11] * translationVector.v[2] + matrix.m[15] }};
     return m;
 }
     
@@ -818,10 +818,10 @@
 	    
     return m;
 #else
-    GLKMatrix4 m = { matrix.m[0] * sx, matrix.m[1] * sx, matrix.m[2] * sx, matrix.m[3] * sx,
-                     matrix.m[4] * sy, matrix.m[5] * sy, matrix.m[6] * sy, matrix.m[7] * sy,
-                     matrix.m[8] * sz, matrix.m[9] * sz, matrix.m[10] * sz, matrix.m[11] * sz,
-                     matrix.m[12], matrix.m[13], matrix.m[14], matrix.m[15] };
+    GLKMatrix4 m = {{ matrix.m[0] * sx, matrix.m[1] * sx, matrix.m[2] * sx, matrix.m[3] * sx,
+                      matrix.m[4] * sy, matrix.m[5] * sy, matrix.m[6] * sy, matrix.m[7] * sy,
+                      matrix.m[8] * sz, matrix.m[9] * sz, matrix.m[10] * sz, matrix.m[11] * sz,
+                      matrix.m[12], matrix.m[13], matrix.m[14], matrix.m[15] }};
     return m;
 #endif
 }
@@ -848,10 +848,10 @@
 	    
     return m;
 #else
-    GLKMatrix4 m = { matrix.m[0] * scaleVector.v[0], matrix.m[1] * scaleVector.v[0], matrix.m[2] * scaleVector.v[0], matrix.m[3] * scaleVector.v[0],
-                     matrix.m[4] * scaleVector.v[1], matrix.m[5] * scaleVector.v[1], matrix.m[6] * scaleVector.v[1], matrix.m[7] * scaleVector.v[1],
-                     matrix.m[8] * scaleVector.v[2], matrix.m[9] * scaleVector.v[2], matrix.m[10] * scaleVector.v[2], matrix.m[11] * scaleVector.v[2],
-                     matrix.m[12], matrix.m[13], matrix.m[14], matrix.m[15] };
+    GLKMatrix4 m = {{ matrix.m[0] * scaleVector.v[0], matrix.m[1] * scaleVector.v[0], matrix.m[2] * scaleVector.v[0], matrix.m[3] * scaleVector.v[0],
+                      matrix.m[4] * scaleVector.v[1], matrix.m[5] * scaleVector.v[1], matrix.m[6] * scaleVector.v[1], matrix.m[7] * scaleVector.v[1],
+                      matrix.m[8] * scaleVector.v[2], matrix.m[9] * scaleVector.v[2], matrix.m[10] * scaleVector.v[2], matrix.m[11] * scaleVector.v[2],
+                      matrix.m[12], matrix.m[13], matrix.m[14], matrix.m[15] }};
     return m;
 #endif
 }
@@ -878,10 +878,10 @@
 	    
     return m;
 #else
-    GLKMatrix4 m = { matrix.m[0] * scaleVector.v[0], matrix.m[1] * scaleVector.v[0], matrix.m[2] * scaleVector.v[0], matrix.m[3] * scaleVector.v[0],
-                     matrix.m[4] * scaleVector.v[1], matrix.m[5] * scaleVector.v[1], matrix.m[6] * scaleVector.v[1], matrix.m[7] * scaleVector.v[1],
-                     matrix.m[8] * scaleVector.v[2], matrix.m[9] * scaleVector.v[2], matrix.m[10] * scaleVector.v[2], matrix.m[11] * scaleVector.v[2],
-                     matrix.m[12], matrix.m[13], matrix.m[14], matrix.m[15] };
+    GLKMatrix4 m = {{ matrix.m[0] * scaleVector.v[0], matrix.m[1] * scaleVector.v[0], matrix.m[2] * scaleVector.v[0], matrix.m[3] * scaleVector.v[0],
+                      matrix.m[4] * scaleVector.v[1], matrix.m[5] * scaleVector.v[1], matrix.m[6] * scaleVector.v[1], matrix.m[7] * scaleVector.v[1],
+                      matrix.m[8] * scaleVector.v[2], matrix.m[9] * scaleVector.v[2], matrix.m[10] * scaleVector.v[2], matrix.m[11] * scaleVector.v[2],
+                      matrix.m[12], matrix.m[13], matrix.m[14], matrix.m[15] }};
     return m;
 #endif
 }
@@ -990,10 +990,10 @@
 	*(__m128*)&ret = r;
     return ret;
 #else
-    GLKVector4 v = { matrixLeft.m[0] * vectorRight.v[0] + matrixLeft.m[4] * vectorRight.v[1] + matrixLeft.m[8] * vectorRight.v[2] + matrixLeft.m[12] * vectorRight.v[3],
-                     matrixLeft.m[1] * vectorRight.v[0] + matrixLeft.m[5] * vectorRight.v[1] + matrixLeft.m[9] * vectorRight.v[2] + matrixLeft.m[13] * vectorRight.v[3],
-                     matrixLeft.m[2] * vectorRight.v[0] + matrixLeft.m[6] * vectorRight.v[1] + matrixLeft.m[10] * vectorRight.v[2] + matrixLeft.m[14] * vectorRight.v[3],
-                     matrixLeft.m[3] * vectorRight.v[0] + matrixLeft.m[7] * vectorRight.v[1] + matrixLeft.m[11] * vectorRight.v[2] + matrixLeft.m[15] * vectorRight.v[3] };
+    GLKVector4 v = {{ matrixLeft.m[0] * vectorRight.v[0] + matrixLeft.m[4] * vectorRight.v[1] + matrixLeft.m[8] * vectorRight.v[2] + matrixLeft.m[12] * vectorRight.v[3],
+                      matrixLeft.m[1] * vectorRight.v[0] + matrixLeft.m[5] * vectorRight.v[1] + matrixLeft.m[9] * vectorRight.v[2] + matrixLeft.m[13] * vectorRight.v[3],
+                      matrixLeft.m[2] * vectorRight.v[0] + matrixLeft.m[6] * vectorRight.v[1] + matrixLeft.m[10] * vectorRight.v[2] + matrixLeft.m[14] * vectorRight.v[3],
+                      matrixLeft.m[3] * vectorRight.v[0] + matrixLeft.m[7] * vectorRight.v[1] + matrixLeft.m[11] * vectorRight.v[2] + matrixLeft.m[15] * vectorRight.v[3] }};
     return v;
 #endif
 }
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKQuaternion.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKQuaternion.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKQuaternion.h	2020-03-06 13:49:10.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKQuaternion.h	2020-06-18 10:48:06.000000000 -0400
@@ -90,13 +90,13 @@
     
 GLK_INLINE GLKQuaternion GLKQuaternionMake(float x, float y, float z, float w)
 {
-    GLKQuaternion q = { x, y, z, w };
+    GLKQuaternion q = {{ x, y, z, w }};
     return q;
 }
 
 GLK_INLINE GLKQuaternion GLKQuaternionMakeWithVector3(GLKVector3 vector, float scalar)
 {
-    GLKQuaternion q = { vector.v[0], vector.v[1], vector.v[2], scalar };
+    GLKQuaternion q = {{ vector.v[0], vector.v[1], vector.v[2], scalar }};
     return q;
 }
     
@@ -106,7 +106,7 @@
     __m128 v = _mm_load_ps(values);
     return *(GLKQuaternion *)&v;
 #else
-    GLKQuaternion q = { values[0], values[1], values[2], values[3] };
+    GLKQuaternion q = {{ values[0], values[1], values[2], values[3] }};
     return q;
 #endif
 }
@@ -115,7 +115,7 @@
 {
     float halfAngle = radians * 0.5f;
     float scale = sinf(halfAngle);
-    GLKQuaternion q = { scale * x, scale * y, scale * z, cosf(halfAngle) };
+    GLKQuaternion q = {{ scale * x, scale * y, scale * z, cosf(halfAngle) }};
     return q;
 }
     
@@ -134,10 +134,10 @@
     __m128 v = _mm_load_ps(&quaternionLeft.q[0]) + _mm_load_ps(&quaternionRight.q[0]);
     return *(GLKQuaternion *)&v;
 #else
-    GLKQuaternion q = { quaternionLeft.q[0] + quaternionRight.q[0],
-                        quaternionLeft.q[1] + quaternionRight.q[1],
-                        quaternionLeft.q[2] + quaternionRight.q[2],
-                        quaternionLeft.q[3] + quaternionRight.q[3] };
+    GLKQuaternion q = {{ quaternionLeft.q[0] + quaternionRight.q[0],
+                         quaternionLeft.q[1] + quaternionRight.q[1],
+                         quaternionLeft.q[2] + quaternionRight.q[2],
+                         quaternionLeft.q[3] + quaternionRight.q[3] }};
     return q;
 #endif
 }
@@ -152,10 +152,10 @@
     __m128 v = _mm_load_ps(&quaternionLeft.q[0]) - _mm_load_ps(&quaternionRight.q[0]);
     return *(GLKQuaternion *)&v;
 #else
-    GLKQuaternion q = { quaternionLeft.q[0] - quaternionRight.q[0],
-                        quaternionLeft.q[1] - quaternionRight.q[1],
-                        quaternionLeft.q[2] - quaternionRight.q[2],
-                        quaternionLeft.q[3] - quaternionRight.q[3] };
+    GLKQuaternion q = {{ quaternionLeft.q[0] - quaternionRight.q[0],
+                         quaternionLeft.q[1] - quaternionRight.q[1],
+                         quaternionLeft.q[2] - quaternionRight.q[2],
+                         quaternionLeft.q[3] - quaternionRight.q[3] }};
     return q;
 #endif
 }
@@ -191,25 +191,25 @@
     return *(GLKQuaternion *)&r;
 #else
 
-    GLKQuaternion q = { quaternionLeft.q[3] * quaternionRight.q[0] +
-                        quaternionLeft.q[0] * quaternionRight.q[3] +
-                        quaternionLeft.q[1] * quaternionRight.q[2] -
-                        quaternionLeft.q[2] * quaternionRight.q[1],
-        
-                        quaternionLeft.q[3] * quaternionRight.q[1] +
-                        quaternionLeft.q[1] * quaternionRight.q[3] +
-                        quaternionLeft.q[2] * quaternionRight.q[0] -
-                        quaternionLeft.q[0] * quaternionRight.q[2],
-        
-                        quaternionLeft.q[3] * quaternionRight.q[2] +
-                        quaternionLeft.q[2] * quaternionRight.q[3] +
-                        quaternionLeft.q[0] * quaternionRight.q[1] -
-                        quaternionLeft.q[1] * quaternionRight.q[0],
-        
-                        quaternionLeft.q[3] * quaternionRight.q[3] -
-                        quaternionLeft.q[0] * quaternionRight.q[0] -
-                        quaternionLeft.q[1] * quaternionRight.q[1] -
-                        quaternionLeft.q[2] * quaternionRight.q[2] };
+    GLKQuaternion q = {{ quaternionLeft.q[3] * quaternionRight.q[0] +
+                         quaternionLeft.q[0] * quaternionRight.q[3] +
+                         quaternionLeft.q[1] * quaternionRight.q[2] -
+                         quaternionLeft.q[2] * quaternionRight.q[1],
+         
+                         quaternionLeft.q[3] * quaternionRight.q[1] +
+                         quaternionLeft.q[1] * quaternionRight.q[3] +
+                         quaternionLeft.q[2] * quaternionRight.q[0] -
+                         quaternionLeft.q[0] * quaternionRight.q[2],
+         
+                         quaternionLeft.q[3] * quaternionRight.q[2] +
+                         quaternionLeft.q[2] * quaternionRight.q[3] +
+                         quaternionLeft.q[0] * quaternionRight.q[1] -
+                         quaternionLeft.q[1] * quaternionRight.q[0],
+         
+                         quaternionLeft.q[3] * quaternionRight.q[3] -
+                         quaternionLeft.q[0] * quaternionRight.q[0] -
+                         quaternionLeft.q[1] * quaternionRight.q[1] -
+                         quaternionLeft.q[2] * quaternionRight.q[2] }};
     return q;
 #endif
 }
@@ -258,7 +258,7 @@
     
     return *(GLKQuaternion *)&v;
 #else
-    GLKQuaternion q = { -quaternion.q[0], -quaternion.q[1], -quaternion.q[2], quaternion.q[3] };
+    GLKQuaternion q = {{ -quaternion.q[0], -quaternion.q[1], -quaternion.q[2], quaternion.q[3] }};
     return q;
 #endif
 }
@@ -295,7 +295,7 @@
                           quaternion.q[1] * quaternion.q[1] +
                           quaternion.q[2] * quaternion.q[2] +
                           quaternion.q[3] * quaternion.q[3]);
-    GLKQuaternion q = { -quaternion.q[0] * scale, -quaternion.q[1] * scale, -quaternion.q[2] * scale, quaternion.q[3] * scale };
+    GLKQuaternion q = {{ -quaternion.q[0] * scale, -quaternion.q[1] * scale, -quaternion.q[2] * scale, quaternion.q[3] * scale }};
     return q;
 #endif
 }
@@ -312,7 +312,7 @@
     __m128 v = q * _mm_set1_ps(scale);
     return *(GLKQuaternion *)&v;
 #else
-    GLKQuaternion q = { quaternion.q[0] * scale, quaternion.q[1] * scale, quaternion.q[2] * scale, quaternion.q[3] * scale };
+    GLKQuaternion q = {{ quaternion.q[0] * scale, quaternion.q[1] * scale, quaternion.q[2] * scale, quaternion.q[3] * scale }};
     return q;
 #endif
 }
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector2.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector2.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector2.h	2020-05-02 22:39:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector2.h	2020-06-18 10:42:43.000000000 -0400
@@ -93,7 +93,7 @@
     
 GLK_INLINE GLKVector2 GLKVector2Make(float x, float y)
 {
-    GLKVector2 v = { x, y };
+    GLKVector2 v = {{ x, y }};
     return v;
 }
     
@@ -107,7 +107,7 @@
     v = _mm_loadl_pi(v, (__m64 *)values);
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { values[0], values[1] };
+    GLKVector2 v = {{ values[0], values[1] }};
     return v;
 #endif
 }
@@ -122,7 +122,7 @@
     v = _mm_sub_ps(_mm_setzero_ps(), _mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vector));
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { -vector.v[0] , -vector.v[1] };
+    GLKVector2 v = {{ -vector.v[0] , -vector.v[1] }};
     return v;
 #endif
 }
@@ -138,8 +138,8 @@
     v = _mm_add_ps(_mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vectorLeft), _mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vectorRight));
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { vectorLeft.v[0] + vectorRight.v[0],
-                     vectorLeft.v[1] + vectorRight.v[1] };
+    GLKVector2 v = {{ vectorLeft.v[0] + vectorRight.v[0],
+                      vectorLeft.v[1] + vectorRight.v[1] }};
     return v;
 #endif
 }
@@ -155,8 +155,8 @@
     v = _mm_sub_ps(_mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vectorLeft), _mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vectorRight));
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { vectorLeft.v[0] - vectorRight.v[0],
-                     vectorLeft.v[1] - vectorRight.v[1] };
+    GLKVector2 v = {{ vectorLeft.v[0] - vectorRight.v[0],
+                      vectorLeft.v[1] - vectorRight.v[1] }};
     return v;
 #endif
 }
@@ -172,8 +172,8 @@
     v = _mm_mul_ps(_mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vectorLeft), _mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vectorRight));
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { vectorLeft.v[0] * vectorRight.v[0],
-                     vectorLeft.v[1] * vectorRight.v[1] };
+    GLKVector2 v = {{ vectorLeft.v[0] * vectorRight.v[0],
+                      vectorLeft.v[1] * vectorRight.v[1] }};
     return v;
 #endif
 }
@@ -193,8 +193,8 @@
     v = _mm_div_ps(_mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vectorLeft), _mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vectorRight));
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { vectorLeft.v[0] / vectorRight.v[0],
-                     vectorLeft.v[1] / vectorRight.v[1] };
+    GLKVector2 v = {{ vectorLeft.v[0] / vectorRight.v[0],
+                      vectorLeft.v[1] / vectorRight.v[1] }};
     return v;
 #endif
 }
@@ -210,8 +210,8 @@
     v = _mm_add_ps(_mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vector), _mm_set1_ps(value));
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { vector.v[0] + value,
-                     vector.v[1] + value };
+    GLKVector2 v = {{ vector.v[0] + value,
+                      vector.v[1] + value }};
     return v;
 #endif
 }
@@ -227,8 +227,8 @@
     v = _mm_sub_ps(_mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vector), _mm_set1_ps(value));
     return *(GLKVector2 *)&v;
 #else    
-    GLKVector2 v = { vector.v[0] - value,
-                     vector.v[1] - value };
+    GLKVector2 v = {{ vector.v[0] - value,
+                      vector.v[1] - value }};
     return v;
 #endif
 }
@@ -244,8 +244,8 @@
     v = _mm_mul_ps(_mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vector), _mm_set1_ps(value));
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { vector.v[0] * value,
-                     vector.v[1] * value };
+    GLKVector2 v = {{ vector.v[0] * value,
+                      vector.v[1] * value }};
     return v;
 #endif
 }
@@ -264,8 +264,8 @@
     v = _mm_div_ps(_mm_loadl_pi(_mm_setzero_ps(), (__m64 *)&vector), _mm_set1_ps(value));
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { vector.v[0] / value,
-                     vector.v[1] / value };
+    GLKVector2 v = {{ vector.v[0] / value,
+                      vector.v[1] / value }};
     return v;
 #endif
 }
@@ -463,8 +463,8 @@
     float32x2_t v = vadd_f32(*(float32x2_t *)&vectorStart, vDiff);
     return *(GLKVector2 *)&v;
 #else
-    GLKVector2 v = { vectorStart.v[0] + ((vectorEnd.v[0] - vectorStart.v[0]) * t),
-                     vectorStart.v[1] + ((vectorEnd.v[1] - vectorStart.v[1]) * t) };
+    GLKVector2 v = {{ vectorStart.v[0] + ((vectorEnd.v[0] - vectorStart.v[0]) * t),
+                      vectorStart.v[1] + ((vectorEnd.v[1] - vectorStart.v[1]) * t) }};
     return v;
 #endif
 }
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector3.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector3.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector3.h	2020-05-02 22:36:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector3.h	2020-06-18 10:42:42.000000000 -0400
@@ -91,83 +91,83 @@
     
 GLK_INLINE GLKVector3 GLKVector3Make(float x, float y, float z)
 {
-    GLKVector3 v = { x, y, z };
+    GLKVector3 v = {{ x, y, z }};
     return v;
 }
 
 GLK_INLINE GLKVector3 GLKVector3MakeWithArray(float values[3])
 {
-    GLKVector3 v = { values[0], values[1], values[2] };
+    GLKVector3 v = {{ values[0], values[1], values[2] }};
     return v;
 }
    
 GLK_INLINE GLKVector3 GLKVector3Negate(GLKVector3 vector)
 {
-    GLKVector3 v = { -vector.v[0], -vector.v[1], -vector.v[2] };
+    GLKVector3 v = {{ -vector.v[0], -vector.v[1], -vector.v[2] }};
     return v;
 }
     
 GLK_INLINE GLKVector3 GLKVector3Add(GLKVector3 vectorLeft, GLKVector3 vectorRight)
 {
-    GLKVector3 v = { vectorLeft.v[0] + vectorRight.v[0],
-                     vectorLeft.v[1] + vectorRight.v[1],
-                     vectorLeft.v[2] + vectorRight.v[2] };
+    GLKVector3 v = {{ vectorLeft.v[0] + vectorRight.v[0],
+                      vectorLeft.v[1] + vectorRight.v[1],
+                      vectorLeft.v[2] + vectorRight.v[2] }};
     return v;
 }
 
 GLK_INLINE GLKVector3 GLKVector3Subtract(GLKVector3 vectorLeft, GLKVector3 vectorRight)
 {
-    GLKVector3 v = { vectorLeft.v[0] - vectorRight.v[0],
-                     vectorLeft.v[1] - vectorRight.v[1],
-                     vectorLeft.v[2] - vectorRight.v[2] };
+    GLKVector3 v = {{ vectorLeft.v[0] - vectorRight.v[0],
+                      vectorLeft.v[1] - vectorRight.v[1],
+                      vectorLeft.v[2] - vectorRight.v[2] }};
     return v;
 }
 
 GLK_INLINE GLKVector3 GLKVector3Multiply(GLKVector3 vectorLeft, GLKVector3 vectorRight)
 {
-    GLKVector3 v = { vectorLeft.v[0] * vectorRight.v[0],
-                     vectorLeft.v[1] * vectorRight.v[1],
-                     vectorLeft.v[2] * vectorRight.v[2] };
+    GLKVector3 v = {{ vectorLeft.v[0] * vectorRight.v[0],
+                      vectorLeft.v[1] * vectorRight.v[1],
+                      vectorLeft.v[2] * vectorRight.v[2] }};
     return v;
 }
 
 GLK_INLINE GLKVector3 GLKVector3Divide(GLKVector3 vectorLeft, GLKVector3 vectorRight)
 {
-    GLKVector3 v = { vectorLeft.v[0] / vectorRight.v[0],
-                     vectorLeft.v[1] / vectorRight.v[1],
-                     vectorLeft.v[2] / vectorRight.v[2] };
+    GLKVector3 v = {{ vectorLeft.v[0] / vectorRight.v[0],
+                      vectorLeft.v[1] / vectorRight.v[1],
+                      vectorLeft.v[2] / vectorRight.v[2] }};
     return v;
 }
 
 GLK_INLINE GLKVector3 GLKVector3AddScalar(GLKVector3 vector, float value)
 {
-    GLKVector3 v = { vector.v[0] + value,
-                     vector.v[1] + value,
-                     vector.v[2] + value };
+    GLKVector3 v = {{ vector.v[0] + value,
+                      vector.v[1] + value,
+                      vector.v[2] + value }};
     return v;
 }
 
 GLK_INLINE GLKVector3 GLKVector3SubtractScalar(GLKVector3 vector, float value)
 {
-    GLKVector3 v = { vector.v[0] - value,
-                     vector.v[1] - value,
-                     vector.v[2] - value };
+    GLKVector3 v = {{ vector.v[0] - value,
+                      vector.v[1] - value,
+                      vector.v[2] - value }};
     return v;    
 }
 
 GLK_INLINE GLKVector3 GLKVector3MultiplyScalar(GLKVector3 vector, float value)
 {
-    GLKVector3 v = { vector.v[0] * value,
-                     vector.v[1] * value,
-                     vector.v[2] * value };
+    GLKVector3 v = {{ vector.v[0] * value,
+                      vector.v[1] * value,
+                      vector.v[2] * value }};
     return v;   
 }
 
 GLK_INLINE GLKVector3 GLKVector3DivideScalar(GLKVector3 vector, float value)
 {
-    GLKVector3 v = { vector.v[0] / value,
-                     vector.v[1] / value,
-                     vector.v[2] / value };
+    GLKVector3 v = {{ vector.v[0] / value,
+                      vector.v[1] / value,
+                      vector.v[2] / value }};
     return v;
 }
     
@@ -258,7 +258,7 @@
 GLK_INLINE GLKVector3 GLKVector3Normalize(GLKVector3 vector)
 {
     float scale = 1.0f / GLKVector3Length(vector);
-    GLKVector3 v = { vector.v[0] * scale, vector.v[1] * scale, vector.v[2] * scale };
+    GLKVector3 v = {{ vector.v[0] * scale, vector.v[1] * scale, vector.v[2] * scale }};
     return v;
 }
     
@@ -279,17 +279,17 @@
     
 GLK_INLINE GLKVector3 GLKVector3Lerp(GLKVector3 vectorStart, GLKVector3 vectorEnd, float t)
 {
-    GLKVector3 v = { vectorStart.v[0] + ((vectorEnd.v[0] - vectorStart.v[0]) * t),
-                     vectorStart.v[1] + ((vectorEnd.v[1] - vectorStart.v[1]) * t),
-                     vectorStart.v[2] + ((vectorEnd.v[2] - vectorStart.v[2]) * t) };
+    GLKVector3 v = {{ vectorStart.v[0] + ((vectorEnd.v[0] - vectorStart.v[0]) * t),
+                      vectorStart.v[1] + ((vectorEnd.v[1] - vectorStart.v[1]) * t),
+                      vectorStart.v[2] + ((vectorEnd.v[2] - vectorStart.v[2]) * t) }};
     return v;
 }
  
 GLK_INLINE GLKVector3 GLKVector3CrossProduct(GLKVector3 vectorLeft, GLKVector3 vectorRight)
 {
-    GLKVector3 v = { vectorLeft.v[1] * vectorRight.v[2] - vectorLeft.v[2] * vectorRight.v[1],
-                     vectorLeft.v[2] * vectorRight.v[0] - vectorLeft.v[0] * vectorRight.v[2],
-                     vectorLeft.v[0] * vectorRight.v[1] - vectorLeft.v[1] * vectorRight.v[0] };
+    GLKVector3 v = {{ vectorLeft.v[1] * vectorRight.v[2] - vectorLeft.v[2] * vectorRight.v[1],
+                      vectorLeft.v[2] * vectorRight.v[0] - vectorLeft.v[0] * vectorRight.v[2],
+                      vectorLeft.v[0] * vectorRight.v[1] - vectorLeft.v[1] * vectorRight.v[0] }};
     return v;
 }
         
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector4.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector4.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector4.h	2020-03-06 13:47:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GLKit.framework/Headers/GLKVector4.h	2020-06-18 10:48:06.000000000 -0400
@@ -100,7 +100,7 @@
     
 GLK_INLINE GLKVector4 GLKVector4Make(float x, float y, float z, float w)
 {
-    GLKVector4 v = { x, y, z, w };
+    GLKVector4 v = {{ x, y, z, w }};
     return v;
 }
 
@@ -113,14 +113,14 @@
     __m128 v = _mm_load_ps(values);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { values[0], values[1], values[2], values[3] };
+    GLKVector4 v = {{ values[0], values[1], values[2], values[3] }};
     return v;
 #endif
 }
     
 GLK_INLINE GLKVector4 GLKVector4MakeWithVector3(GLKVector3 vector, float w)
 {
-    GLKVector4 v = { vector.v[0], vector.v[1], vector.v[2], w };
+    GLKVector4 v = {{ vector.v[0], vector.v[1], vector.v[2], w }};
     return v;
 }
     
@@ -133,7 +133,7 @@
     __m128 v = _mm_set1_ps(0) - _mm_load_ps(&vector.v[0]);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { -vector.v[0], -vector.v[1], -vector.v[2], -vector.v[3] };
+    GLKVector4 v = {{ -vector.v[0], -vector.v[1], -vector.v[2], -vector.v[3] }};
     return v;
 #endif
 }
@@ -148,10 +148,10 @@
     __m128 v = _mm_load_ps(&vectorLeft.v[0]) + _mm_load_ps(&vectorRight.v[0]);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { vectorLeft.v[0] + vectorRight.v[0],
-                     vectorLeft.v[1] + vectorRight.v[1],
-                     vectorLeft.v[2] + vectorRight.v[2],
-                     vectorLeft.v[3] + vectorRight.v[3] };
+    GLKVector4 v = {{ vectorLeft.v[0] + vectorRight.v[0],
+                      vectorLeft.v[1] + vectorRight.v[1],
+                      vectorLeft.v[2] + vectorRight.v[2],
+                      vectorLeft.v[3] + vectorRight.v[3] }};
     return v;
 #endif
 }
@@ -166,10 +166,10 @@
     __m128 v = _mm_load_ps(&vectorLeft.v[0]) - _mm_load_ps(&vectorRight.v[0]);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { vectorLeft.v[0] - vectorRight.v[0],
-                     vectorLeft.v[1] - vectorRight.v[1],
-                     vectorLeft.v[2] - vectorRight.v[2],
-                     vectorLeft.v[3] - vectorRight.v[3] };
+    GLKVector4 v = {{ vectorLeft.v[0] - vectorRight.v[0],
+                      vectorLeft.v[1] - vectorRight.v[1],
+                      vectorLeft.v[2] - vectorRight.v[2],
+                      vectorLeft.v[3] - vectorRight.v[3] }};
     return v;
 #endif
 }
@@ -184,10 +184,10 @@
     __m128 v = _mm_load_ps(&vectorLeft.v[0]) * _mm_load_ps(&vectorRight.v[0]);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { vectorLeft.v[0] * vectorRight.v[0],
-                     vectorLeft.v[1] * vectorRight.v[1],
-                     vectorLeft.v[2] * vectorRight.v[2],
-                     vectorLeft.v[3] * vectorRight.v[3] };
+    GLKVector4 v = {{ vectorLeft.v[0] * vectorRight.v[0],
+                      vectorLeft.v[1] * vectorRight.v[1],
+                      vectorLeft.v[2] * vectorRight.v[2],
+                      vectorLeft.v[3] * vectorRight.v[3] }};
     return v;
 #endif
 }
@@ -206,10 +206,10 @@
     __m128 v = _mm_load_ps(&vectorLeft.v[0]) / _mm_load_ps(&vectorRight.v[0]);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { vectorLeft.v[0] / vectorRight.v[0],
-                     vectorLeft.v[1] / vectorRight.v[1],
-                     vectorLeft.v[2] / vectorRight.v[2],
-                     vectorLeft.v[3] / vectorRight.v[3] };
+    GLKVector4 v = {{ vectorLeft.v[0] / vectorRight.v[0],
+                      vectorLeft.v[1] / vectorRight.v[1],
+                      vectorLeft.v[2] / vectorRight.v[2],
+                      vectorLeft.v[3] / vectorRight.v[3] }};
     return v;
 #endif
 }
@@ -224,10 +224,10 @@
     __m128 v = _mm_load_ps(&vector.v[0]) + _mm_set1_ps(value);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { vector.v[0] + value,
-                     vector.v[1] + value,
-                     vector.v[2] + value,
-                     vector.v[3] + value };
+    GLKVector4 v = {{ vector.v[0] + value,
+                      vector.v[1] + value,
+                      vector.v[2] + value,
+                      vector.v[3] + value }};
     return v;
 #endif
 }
@@ -242,10 +242,10 @@
     __m128 v = _mm_load_ps(&vector.v[0]) - _mm_set1_ps(value);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { vector.v[0] - value,
-                     vector.v[1] - value,
-                     vector.v[2] - value,
-                     vector.v[3] - value };
+    GLKVector4 v = {{ vector.v[0] - value,
+                      vector.v[1] - value,
+                      vector.v[2] - value,
+                      vector.v[3] - value }};
     return v;
 #endif
 }
@@ -260,10 +260,10 @@
     __m128 v = _mm_load_ps(&vector.v[0]) * _mm_set1_ps(value);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { vector.v[0] * value,
-                     vector.v[1] * value,
-                     vector.v[2] * value,
-                     vector.v[3] * value };
+    GLKVector4 v = {{ vector.v[0] * value,
+                      vector.v[1] * value,
+                      vector.v[2] * value,
+                      vector.v[3] * value }};
     return v;   
 #endif
 }
@@ -281,10 +281,10 @@
     __m128 v = _mm_load_ps(&vector.v[0]) / _mm_set1_ps(value);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { vector.v[0] / value,
-                     vector.v[1] / value,
-                     vector.v[2] / value,
-                     vector.v[3] / value };
+    GLKVector4 v = {{ vector.v[0] / value,
+                      vector.v[1] / value,
+                      vector.v[2] / value,
+                      vector.v[3] / value }};
     return v;
 #endif
 }
@@ -539,10 +539,10 @@
     const __m128 v = s + (_mm_load_ps(&vectorEnd.v[0]) - s) * _mm_set1_ps(t);
     return *(GLKVector4 *)&v;
 #else
-    GLKVector4 v = { vectorStart.v[0] + ((vectorEnd.v[0] - vectorStart.v[0]) * t),
-                     vectorStart.v[1] + ((vectorEnd.v[1] - vectorStart.v[1]) * t),
-                     vectorStart.v[2] + ((vectorEnd.v[2] - vectorStart.v[2]) * t),
-                     vectorStart.v[3] + ((vectorEnd.v[3] - vectorStart.v[3]) * t) };
+    GLKVector4 v = {{ vectorStart.v[0] + ((vectorEnd.v[0] - vectorStart.v[0]) * t),
+                      vectorStart.v[1] + ((vectorEnd.v[1] - vectorStart.v[1]) * t),
+                      vectorStart.v[2] + ((vectorEnd.v[2] - vectorStart.v[2]) * t),
+                      vectorStart.v[3] + ((vectorEnd.v[3] - vectorStart.v[3]) * t) }};
     return v;
 #endif
 }
@@ -565,10 +565,10 @@
     vLeft1 = _mm_and_ps(vLeft1, _mm_load_ps((float *)mask));
     return *(GLKVector4 *)&vLeft1;
 #else
-    GLKVector4 v = { vectorLeft.v[1] * vectorRight.v[2] - vectorLeft.v[2] * vectorRight.v[1],
-                     vectorLeft.v[2] * vectorRight.v[0] - vectorLeft.v[0] * vectorRight.v[2],
-                     vectorLeft.v[0] * vectorRight.v[1] - vectorLeft.v[1] * vectorRight.v[0],
-                     0.0f };
+    GLKVector4 v = {{ vectorLeft.v[1] * vectorRight.v[2] - vectorLeft.v[2] * vectorRight.v[1],
+                      vectorLeft.v[2] * vectorRight.v[0] - vectorLeft.v[0] * vectorRight.v[2],
+                      vectorLeft.v[0] * vectorRight.v[1] - vectorLeft.v[1] * vectorRight.v[0],
+                      0.0f }};
     return v;
 #endif
 }

```