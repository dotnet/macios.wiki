#ARKit.framework

## pramit PR7324

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2019-09-19 11:07:56.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2019-09-27 07:01:29.000000000 -0400
@@ -45,7 +45,10 @@
     ARErrorCodeInvalidConfiguration          API_AVAILABLE(ios(12.0)) = 303,
     
     /** Collaboration data is not available. */
-    ARErrorCodeCollaborationDataUnavailable  API_AVAILABLE(ios(13.0)) = 304,
+    ARErrorCodeCollaborationDataUnavailable  API_DEPRECATED_WITH_REPLACEMENT("ARErrorCodeInvalidCollaborationData", ios(13.0, 13.2)) = 304,
+
+    /** Invalid collaboration data.*/
+    ARErrorCodeInvalidCollaborationData      API_AVAILABLE(ios(13.2)) = 304,
     
     /** Insufficient features. */
     ARErrorCodeInsufficientFeatures          API_AVAILABLE(ios(12.0)) = 400,

```
