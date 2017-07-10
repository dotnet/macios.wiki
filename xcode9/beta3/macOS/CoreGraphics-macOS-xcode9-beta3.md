#CoreGraphics.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2017-06-11 19:50:38.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2017-06-29 23:57:20.000000000 -0400
@@ -299,4 +299,13 @@
 # define CG_NULLABLE_ARRAY
 #endif
 
+/* Definition of the `CG_BOXABLE'. */
+
+#if defined(__has_attribute) && __has_attribute(objc_boxable)
+# define CG_BOXABLE __attribute__((objc_boxable))
+#else
+# define CG_BOXABLE
+#endif
+
+
 #endif /* CGBASE_H_ */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h	2017-06-11 19:50:38.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h	2017-06-29 23:57:20.000000000 -0400
@@ -102,6 +102,13 @@
     CGScrollEventUnit units, uint32_t wheelCount, int32_t wheel1, ...)
     CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
 
+/* A non-variadic variant version of SLEventCreateScrollWheelEvent. */
+
+CG_EXTERN CGEventRef __nullable CGEventCreateScrollWheelEvent2(
+    CGEventSourceRef __nullable source,
+    CGScrollEventUnit units, uint32_t wheelCount, int32_t wheel1, int32_t wheel2, int32_t wheel3)
+    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_NA);
+
 /* Return a copy of `event'. */
 
 CG_EXTERN CGEventRef __nullable CGEventCreateCopy(CGEventRef __nullable event)
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2017-06-09 20:51:01.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2017-06-28 01:55:38.000000000 -0400
@@ -16,12 +16,12 @@
 CF_ASSUME_NONNULL_BEGIN
 
 /* Points. */
-
-struct CGPoint {
+struct
+CGPoint {
     CGFloat x;
     CGFloat y;
 };
-typedef struct CGPoint CGPoint;
+typedef struct CG_BOXABLE CGPoint CGPoint;
 
 /* Sizes. */
 
@@ -29,7 +29,7 @@
     CGFloat width;
     CGFloat height;
 };
-typedef struct CGSize CGSize;
+typedef struct CG_BOXABLE CGSize CGSize;
 
 /* Vectors. */
 
@@ -39,7 +39,7 @@
     CGFloat dx;
     CGFloat dy;
 };
-typedef struct CGVector CGVector;
+typedef struct CG_BOXABLE CGVector CGVector;
 
 /* Rectangles. */
 
@@ -47,7 +47,7 @@
     CGPoint origin;
     CGSize size;
 };
-typedef struct CGRect CGRect;
+typedef struct CG_BOXABLE CGRect CGRect;
 
 /* Rectangle edges. */
 

```