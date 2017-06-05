#SecurityFoundation.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SecurityFoundation.framework/Headers/SecurityFoundation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SecurityFoundation.framework/Headers/SecurityFoundation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SecurityFoundation.framework/Headers/SecurityFoundation.h	2016-10-09 19:35:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SecurityFoundation.framework/Headers/SecurityFoundation.h	2017-05-26 22:44:58.000000000 -0400
@@ -21,4 +21,6 @@
  * @APPLE_LICENSE_HEADER_END@
  */
 
+#if TARGET_OS_OSX
 #include <SecurityFoundation/SFAuthorization.h>
+#endif

```