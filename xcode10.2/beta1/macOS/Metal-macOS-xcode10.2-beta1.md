#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/5500

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2018-09-26 00:03:01.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2019-01-16 03:51:02.000000000 -0500
@@ -24,6 +24,20 @@
 } API_AVAILABLE(macos(10.14), ios(12.0));
 
 
+/*!
+ @abstract The data layout required for specifying an indirect command buffer execution range.
+ */
+typedef struct
+{
+    uint32_t location;
+    uint32_t length;
+}  MTLIndirectCommandBufferExecutionRange API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios);
+
+MTL_INLINE MTLIndirectCommandBufferExecutionRange MTLIndirectCommandBufferExecutionRangeMake(uint32_t location, uint32_t length) API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios)
+{
+    MTLIndirectCommandBufferExecutionRange icbRange = {location, length};
+    return icbRange;
+}
 
 /*!
  @abstract

```