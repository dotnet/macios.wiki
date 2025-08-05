#Security.framework

``` diff
diff -ruN /Applications/Xcode_26.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h /Applications/Xcode_26.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h
--- /Applications/Xcode_26.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2025-07-16 00:26:32
+++ /Applications/Xcode_26.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2025-07-25 15:37:18
@@ -729,6 +729,7 @@
     CSSM_APPLE_PRIVATE_CSPDL_CODE_25 = 25,
     CSSM_APPLE_PRIVATE_CSPDL_CODE_26 = 26,
     CSSM_APPLE_PRIVATE_CSPDL_CODE_27 = 27,
+    CSSM_APPLE_PRIVATE_CSPDL_CODE_28 = 28,
 
 	/* Given a CSSM_KEY_PTR in any format, obtain the SHA-1 hash of the
 	 * associated key blob.

```