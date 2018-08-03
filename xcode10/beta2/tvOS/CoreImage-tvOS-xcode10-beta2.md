#CoreImage.framework
https://github.com/xamarin/xamarin-macios/pull/4564

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2018-05-31 04:41:01.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIKernel.h	2018-06-14 08:50:02.000000000 -0400
@@ -52,14 +52,14 @@
  * On OSX after 10.10, the array will contain instances of CIKernel, CIColorKernel or CIWarpKernel classes.
  * On iOS, the array will contain instances of CIKernel, CIColorKernel or CIWarpKernel classes.
  */
-+ (nullable NSArray<CIKernel *> *)kernelsWithString:(NSString *)string  NS_AVAILABLE(10_4, 8_0);
++ (nullable NSArray<CIKernel *> *)kernelsWithString:(NSString *)string  CIKL_DEPRECATED(10_4,10_14, 8_0,12_0);
 
 /* The string argument should contain a program with one kernel.
  * On OSX 10.10 and before, this returns a CIKernel object.
  * On OSX after 10.10, this returns a CIKernel, CIColorKernel, or CIWarpKernel object.
  * On iOS this returns a CIKernel, CIColorKernel, or CIWarpKernel object.
  */
-+ (nullable instancetype)kernelWithString:(NSString *)string  NS_AVAILABLE(10_10, 8_0);
++ (nullable instancetype)kernelWithString:(NSString *)string  CIKL_DEPRECATED(10_10,10_14, 8_0,12_0);
 
 /* The data argument should represent a metallib file compiled with the Core Image Standard Library
  * and contain the given function written in the Metal Shading Language.
@@ -142,7 +142,7 @@
  * On iOS9 [CIColorKernel kernelWithString:] will return a CIColorKernel object or nil.
  * On OS X [CIColorKernel kernelWithString:] will return a CIColorKernel object or nil.
  */
-+ (nullable instancetype)kernelWithString:(NSString *)string;
++ (nullable instancetype)kernelWithString:(NSString *)string  CIKL_DEPRECATED(10_10,10_14, 8_0,12_0);
 
 /* Apply the receiver CIColorKernel to produce a new CIImage object.
  *
@@ -180,7 +180,7 @@
  * On iOS9 [CIWarpKernel kernelWithString:] will return a CIWarpKernel object or nil.
  * On OS X [CIWarpKernel kernelWithString:] will return a CIWarpKernel object or nil.
  */
-+ (nullable instancetype)kernelWithString:(NSString *)string;
++ (nullable instancetype)kernelWithString:(NSString *)string  CIKL_DEPRECATED(10_10,10_14, 8_0,12_0);
 
 /* Apply the receiver CIWarpKernel to produce a new CIImage object.
  *
@@ -223,7 +223,7 @@
 }
 
 /* The string argument should contain a program with one custom blend kernel. */
-+ (nullable instancetype)kernelWithString:(NSString *)string;
++ (nullable instancetype)kernelWithString:(NSString *)string  CIKL_DEPRECATED(10_10,10_14, 8_0,12_0);
 
 /* Apply the receiver CIBlendKernel to produce a new CIImage object
  * by blending a foreground and background images.
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2018-05-19 00:33:15.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImage.apinotes	2018-06-11 01:12:12.000000000 -0400
@@ -442,6 +442,11 @@
   - Selector: "applyWithForeground:background:"
     MethodKind: Instance
     SwiftName: "apply(foreground:background:)"
+- Name: CIFilter
+  Methods:
+  - Selector: "filterWithName:withInputParameters:" 
+    MethodKind: Class
+    SwiftName: "init(name:parameters:)"
 
 #--------------------------------- Versioned ----------------------------------#
 
@@ -889,241 +894,241 @@
       MethodKind: Class
       Parameters:
       - Position: 3
-        Type: "NSDictionary<NSString*,id> *"
+        Type: "NSDictionary<NSString*,id> * _Nullable"
     - Selector: "contextWithCGLContext:pixelFormat:options:"
       MethodKind: Class
       Parameters:
       - Position: 2
-        Type: "NSDictionary<NSString*,id> *"
+        Type: "NSDictionary<NSString*,id> * _Nullable"
     - Selector: "contextWithCGContext:options:"
       MethodKind: Class
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString*,id> *"
+        Type: "NSDictionary<NSString*,id> * _Nullable"
     - Selector: "contextWithOptions:"
       MethodKind: Class
       Parameters:
       - Position: 0
-        Type: "NSDictionary<NSString*,id> *"
+        Type: "NSDictionary<NSString*,id> * _Nullable"
     - Selector: "initWithOptions:"
       MethodKind: Instance
       Parameters:
       - Position: 0
-        Type: "NSDictionary<NSString*,id> *"
+        Type: "NSDictionary<NSString*,id> * _Nullable"
     - Selector: "contextWithEAGLContext:options:"
       MethodKind: Class
       Parameters:
-      - Position: 0
-        Type: "NSDictionary<NSString*,id> *"
+      - Position: 1
+        Type: "NSDictionary<NSString*,id> * _Nullable"
     - Selector: "contextWithMTLDevice:options:"
       MethodKind: Class
       Parameters:
-      - Position: 0
-        Type: "NSDictionary<NSString*,id> *"
+      - Position: 1
+        Type: "NSDictionary<NSString*,id> * _Nullable"
     - Selector: "contextForOfflineGPUAtIndex:colorSpace:options:sharedContext:"
       MethodKind: Class
       Parameters:
       - Position: 2
-        Type: "NSDictionary<NSString*,id> *"
+        Type: "NSDictionary<NSString*,id> * _Nullable"
     - Selector: "TIFFRepresentationOfImage:format:colorSpace:options:"
       MethodKind: Instance
       Parameters:
       - Position: 3
-        Type: "NSDictionary*"
+        Type: "NSDictionary * _Nonnull"
     - Selector: "JPEGRepresentationOfImage:colorSpace:options:"
       MethodKind: Instance
       Parameters:
       - Position: 2
-        Type: "NSDictionary*"
+        Type: "NSDictionary * _Nonnull"
     - Selector: "HEIFRepresentationOfImage:format:colorSpace:options:"
       MethodKind: Instance
       Parameters:
       - Position: 3
-        Type: "NSDictionary*"
+        Type: "NSDictionary * _Nonnull"
     - Selector: "PNGRepresentationOfImage:format:colorSpace:options:"
       MethodKind: Instance
       Parameters:
       - Position: 3
-        Type: "NSDictionary*"
+        Type: "NSDictionary * _Nonnull"
     - Selector: "writeTIFFRepresentationOfImage:toURL:format:colorSpace:options:error:"
       MethodKind: Instance
       Parameters:
       - Position: 4
-        Type: "NSDictionary*"
+        Type: "NSDictionary * _Nonnull"
     - Selector: "writePNGRepresentationOfImage:toURL:format:colorSpace:options:error:"
       MethodKind: Instance
       Parameters:
       - Position: 4
-        Type: "NSDictionary*"
+        Type: "NSDictionary * _Nonnull"
     - Selector: "writeJPEGRepresentationOfImage:toURL:colorSpace:options:error:"
       MethodKind: Instance
       Parameters:
       - Position: 3
-        Type: "NSDictionary*"
+        Type: "NSDictionary * _Nonnull"
     - Selector: "writeHEIFRepresentationOfImage:toURL:format:colorSpace:options:error:"
       MethodKind: Instance
       Parameters:
       - Position: 4
-        Type: "NSDictionary*"
+        Type: "NSDictionary * _Nonnull"
     # CIContext - Private
     - Selector: "initWithCGContext:options:"
       MethodKind: Instance
       Parameters:
-      - Position: 0
-        Type: "NSDictionary *"
+      - Position: 1
+        Type: "NSDictionary * _Nullable"
     - Selector: "initWithCGLContext:pixelFormat:options:"
       MethodKind: Instance
       Parameters:
       - Position: 2
-        Type: "NSDictionary *"
+        Type: "NSDictionary * _Nullable"
     - Selector: "initWithCGLContext:pixelFormat:colorSpace:options:"
       MethodKind: Instance
       Parameters:
       - Position: 3
-        Type: "NSDictionary*"
+        Type: "NSDictionary* _Nullable"
     - Selector: "initWithEAGLContext:options:"
       MethodKind: Instance
       Parameters:
       - Position: 1
-        Type: "NSDictionary *"
+        Type: "NSDictionary * _Nullable"
   - Name: CIImage
     Methods:
     - Selector: "imageWithCGImage:options:"
       MethodKind: Class
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithCGLayer:options:"
       MethodKind: Class
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithTexture:size:flipped:options:"
       MethodKind: Class
       Parameters:
       - Position: 3
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithMTLTexture:options:"
       MethodKind: Class
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithContentsOfURL:options:"
       MethodKind: Class
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithData:options:"
       MethodKind: Class
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithCVImageBuffer:options:"
       MethodKind: Class
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithCVPixelBuffer:options:"
       MethodKind: Class
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithIOSurface:options:"
       MethodKind: Class
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithCGImage:options:"
       MethodKind: Instance
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithCGLayer:options:"
       MethodKind: Instance
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithData:options:"
       MethodKind: Instance
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithTexture:size:flipped:options:"
       MethodKind: Instance
       Parameters:
       - Position: 3
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithMTLTexture:options:"
       MethodKind: Instance
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithContentsOfURL:options:"
       MethodKind: Instance
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithIOSurface:options:"
       MethodKind: Instance
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithIOSurface:plane:format:options:"
       MethodKind: Instance
       Parameters:
       - Position: 3
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithCVImageBuffer:options:"
       MethodKind: Instance
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithCVPixelBuffer:options:"
       MethodKind: Instance
       Parameters:
       - Position: 1
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "autoAdjustmentFiltersWithOptions:"
       MethodKind: Instance
       Parameters:
       - Position: 0
-        Type: "NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     # CIImage - Private
     - Selector: "imageWithContentsOfFile:options:"
       MethodKind: Class
       Parameters: 
       - Position: 1
-        Type: "nullable NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithContentsOfFile:options:"
       MethodKind: Instance
       Parameters: 
       - Position: 1
-        Type: "nullable NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithBitmapData:bytesPerRow:size:format:options:"
       MethodKind: Class
       Parameters: 
       - Position: 4
-        Type: "nullable NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithBitmapData:bytesPerRow:size:format:options:"
       MethodKind: Instance
       Parameters: 
       - Position: 4
-        Type: "nullable NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithTexture:size:options:"
       MethodKind: Class
       Parameters: 
       - Position: 2
-        Type: "nullable NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "initWithTexture:size:options:"
       MethodKind: Instance
       Parameters: 
       - Position: 2
-        Type: "nullable NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
     - Selector: "imageWithAttributedString:format:options:"
       MethodKind: Class
       Parameters: 
       - Position: 2
-        Type: "nullable NSDictionary<NSString *,id> *"
+        Type: "NSDictionary<NSString *,id> * _Nullable"
 
   - Name: CIFilter
     Methods:
@@ -1142,3 +1147,6 @@
       Parameters:
       - Position: 2
         Type: "NSDictionary *"
+    - Selector: "filterWithName:withInputParameters:" 
+      MethodKind: Class
+      SwiftName: "init?(name:withInputParameters:)"
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h	2018-05-31 00:10:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CoreImageDefines.h	2018-06-14 00:57:10.000000000 -0400
@@ -40,10 +40,12 @@
   #define CI_GL_DEPRECATED_IOS(from, to)  NS_AVAILABLE_IOS(from)
   #define CI_GL_DEPRECATED_MAC(from, to)  NS_AVAILABLE_MAC(from)
   #define CI_GL_DEPRECATED(fromM,toM, fromI,toI)  NS_AVAILABLE(fromM,fromI)
+  #define CIKL_DEPRECATED(fromM,toM, fromI,toI)  NS_AVAILABLE(fromM,fromI)
 #else
   #define CI_GL_DEPRECATED_IOS(from, to)  NS_DEPRECATED_IOS(from, to, "Core Image OpenGLES API deprecated. (Define CI_SILENCE_GL_DEPRECATION to silence these warnings)")
   #define CI_GL_DEPRECATED_MAC(from, to)  NS_DEPRECATED_MAC(from, to, "Core Image OpenGL API deprecated. (Define CI_SILENCE_GL_DEPRECATION to silence these warnings)")
   #define CI_GL_DEPRECATED(fromM,toM, fromI,toI)  NS_DEPRECATED(fromM,toM, fromI,toI, "Core Image OpenGL API deprecated. (Define CI_SILENCE_GL_DEPRECATION to silence these warnings)")
+  #define CIKL_DEPRECATED(fromM,toM, fromI,toI)  NS_DEPRECATED(fromM,toM, fromI,toI, "Core Image Kernel Language API deprecated. (Define CI_SILENCE_GL_DEPRECATION to silence these warnings)")
 #endif
 
 

```