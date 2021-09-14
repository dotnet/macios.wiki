#JavaScriptCore.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h	2021-08-07 05:23:11.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h	2021-08-03 21:52:55.000000000 -0400
@@ -66,8 +66,6 @@
  @constant     kJSTypedArrayTypeUint32Array          Uint32Array
  @constant     kJSTypedArrayTypeFloat32Array         Float32Array
  @constant     kJSTypedArrayTypeFloat64Array         Float64Array
- @constant     kJSTypedArrayTypeBigInt64Array        BigInt64Array
- @constant     kJSTypedArrayTypeBigUint64Array       BigUint64Array
  @constant     kJSTypedArrayTypeArrayBuffer          ArrayBuffer
  @constant     kJSTypedArrayTypeNone                 Not a Typed Array
 
@@ -84,8 +82,6 @@
     kJSTypedArrayTypeFloat64Array,
     kJSTypedArrayTypeArrayBuffer,
     kJSTypedArrayTypeNone,
-    kJSTypedArrayTypeBigInt64Array,
-    kJSTypedArrayTypeBigUint64Array,
 } JSTypedArrayType API_AVAILABLE(macos(10.12), ios(10.0));
 
 #ifdef __cplusplus

```