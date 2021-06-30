#ARKit.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2021-06-02 12:48:09.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2021-06-22 17:37:48.000000000 -0400
@@ -53,9 +53,6 @@
     
     /** Invalid configuration. */
     ARErrorCodeInvalidConfiguration          API_AVAILABLE(ios(12.0)) = 303,
-    
-    /** Collaboration data is not available. */
-    ARErrorCodeCollaborationDataUnavailable  API_DEPRECATED_WITH_REPLACEMENT("ARErrorCodeInvalidCollaborationData", ios(13.0, 13.2)) = 304,
 
     /** Invalid collaboration data.*/
     ARErrorCodeInvalidCollaborationData      API_AVAILABLE(ios(13.2)) = 304,

```
