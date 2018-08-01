#CoreGraphics.framework
https://github.com/xamarin/xamarin-macios/pull/4547

``` diff
 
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
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h	2018-04-25 16:02:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h	2018-05-30 21:11:22.000000000 -0700
@@ -23,14 +23,14 @@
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDocument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDocument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDocument.h	2018-03-13 23:53:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDocument.h	2018-05-19 01:44:03.000000000 -0700
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFObject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFObject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFObject.h	2018-04-27 18:41:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFObject.h	2018-05-31 01:40:24.000000000 -0700

```