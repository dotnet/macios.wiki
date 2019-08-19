#SystemExtensions.framework

``` diff
diff -ruN /tmp/94691-22895/SystemExtensions.framework/Headers/SystemExtensions.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemExtensions.framework/Headers/SystemExtensions.h
--- /tmp/94691-22895/SystemExtensions.framework/Headers/SystemExtensions.h	2019-08-19 19:27:01.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemExtensions.framework/Headers/SystemExtensions.h	2019-08-05 01:05:41.000000000 -0400
@@ -47,6 +47,7 @@
     OSSystemExtensionErrorForbiddenBySystemPolicy,
     OSSystemExtensionErrorRequestCanceled,
     OSSystemExtensionErrorRequestSuperseded,
+    OSSystemExtensionErrorAuthorizationRequired,
 } NS_ENUM_AVAILABLE_MAC(10.15);
 
 typedef NS_ENUM(NSInteger, OSSystemExtensionReplacementAction) {

```