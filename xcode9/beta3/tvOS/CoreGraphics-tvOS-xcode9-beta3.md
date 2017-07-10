#CoreGraphics.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2017-06-09 18:24:06.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2017-06-27 18:42:01.000000000 -0400
@@ -279,4 +279,13 @@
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
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFont.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFont.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFont.h	2017-06-09 20:51:01.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFont.h	2017-06-28 01:38:21.000000000 -0400
@@ -69,7 +69,7 @@
 /* Return the font defined by the data provided by `provider', or NULL if
    the font can't be created. */
 
-CG_EXTERN CGFontRef __nullable CGFontCreateWithDataProvider(
+CG_EXTERN CGFontRef cg_nullable CGFontCreateWithDataProvider(
     CGDataProviderRef cg_nullable provider)
     CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2017-06-09 20:51:01.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2017-06-28 01:55:38.000000000 -0400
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
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes	2017-06-14 04:29:07.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes	2017-06-28 03:54:02.000000000 -0400
@@ -427,6 +427,7 @@
 # CGFont
 - Name: CGFontCreateWithDataProvider
   SwiftName: CGFont.init(_:)
+  NullabilityOfRet: O
 - Name: CGFontCreateWithFontName
   SwiftName: CGFont.init(_:)
 - Name: CGFontCopyPostScriptName
@@ -773,3 +774,10 @@
 # The below are not available in Swift
 - Name: CGGlypDeprecatedEnum
   Availability: nonswift
+  
+SwiftVersions:
+- Version: 3
+  Functions:
+  - Name: CGFontCreateWithDataProvider
+    SwiftName: CGFont.init(_:)
+    NullabilityOfRet: N

```