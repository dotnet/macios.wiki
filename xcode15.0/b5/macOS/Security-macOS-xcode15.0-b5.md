#Security.framework
https://github.com/xamarin/xamarin-macios/pull/19021

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/Authorization.h /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/Authorization.h
--- /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/Authorization.h	2023-06-30 02:09:37
+++ /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/Authorization.h	2023-07-20 00:36:33
@@ -115,7 +115,8 @@
 	kAuthorizationFlagPartialRights			= (1 << 2),
 	kAuthorizationFlagDestroyRights			= (1 << 3),
 	kAuthorizationFlagPreAuthorize			= (1 << 4),
-	
+    kAuthorizationFlagSkipInternalAuth      = (1 << 9),
+
 	// private bits (do not use)
 	kAuthorizationFlagNoData                = (1 << 20)
 };

```