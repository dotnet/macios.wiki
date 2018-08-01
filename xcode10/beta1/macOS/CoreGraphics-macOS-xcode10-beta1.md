#CoreGraphics.framework
https://github.com/xamarin/xamarin-macios/pull/4547

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFArray.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFArray.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFArray.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFArray.h	2018-05-31 01:40:05.000000000 -0700
@@ -58,42 +58,60 @@
 
 /* Look up the object at `index' in `array' and, if it's a stream, return it
    in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFArrayGetStream(CGPDFArrayRef cg_nullable array,
     size_t index, CGPDFStreamRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
+
+/* The block function for `CGPDFArrayApplyBlock'. `index' is the current
+   iterator index, `value' is the CGPDFObject at this index. If the block
+   returns true, the iteration of the array will continue, otherwise if
+   the block returns false, the iterator will stop and return early. */
+
+typedef bool (^CGPDFArrayApplierBlock)(size_t index,
+    CGPDFObjectRef value, void * __nullable info);
+
+/* Enumerate all of the objects in `array', calling the block-function `block' once
+   for each value in the array. Passes the current iterator index, the current
+   value, and `info' to `block'. If `block' returns true, iteration will continue
+   over all values. If `block' returns false, iteration will stop and return
+   early. */
+
+CG_EXTERN void CGPDFArrayApplyBlock(CGPDFArrayRef cg_nullable array,
+    CGPDFArrayApplierBlock cg_nullable block, void * __nullable info)
+    CG_AVAILABLE_STARTING(10.14, 12.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h	2018-04-25 16:02:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h	2018-05-30 21:11:22.000000000 -0700
@@ -105,7 +105,26 @@
 
 CG_EXTERN void CGPDFDictionaryApplyFunction(CGPDFDictionaryRef cg_nullable dict,
     CGPDFDictionaryApplierFunction cg_nullable function, void * __nullable info)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
+
+/* The block function for `CGPDFDictionaryApplyBlock'. `key' is the current
+   key, `value' is the value for `key', and `info' is the parameter passed
+   to `CGPDFDictionaryApplyBlock'. If the block returns true, the iteration
+   of the dictionary will continue, otherwise if the block returns false,
+   the iterator will stop and return early. */
+
+typedef bool (^CGPDFDictionaryApplierBlock)(const char * key,
+    CGPDFObjectRef value, void * __nullable info);
+
+/* Enumerate all of the keys in `dict', calling the block-function `block' once
+   for each key/value pair. Passes the current key, the associated value, and
+   `info' to `block'. If `block' returns true, iteration will continue over all
+   key/value pairs. If `block' returns false, iteration will stop and return
+   early. */
+
+CG_EXTERN void CGPDFDictionaryApplyBlock(CGPDFDictionaryRef cg_nullable dict,
+    CGPDFDictionaryApplierBlock cg_nullable block, void * __nullable info)
+    CG_AVAILABLE_STARTING(10.14, 12.0);
 
 CF_ASSUME_NONNULL_END
 
```