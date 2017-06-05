#WatchConnectivity.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h	2016-09-23 22:09:35.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h	2017-05-25 08:55:56.000000000 -0400
@@ -34,7 +34,7 @@
 + (BOOL)isSupported;
 
 /** Use the default session for all transferring of content and state monitoring. */
-+ (WCSession *)defaultSession;
+@property (class, readonly) WCSession *defaultSession;
 
 /** Use the default session instead. */
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WatchConnectivity.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WatchConnectivity.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WatchConnectivity.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WatchConnectivity.apinotes	2017-05-19 23:46:16.000000000 -0400
@@ -0,0 +1,19 @@
+#
+# Swift 3 specific notes are at the end of the file.
+# The following are notes applicable to Swift 3 and greater
+#
+Name: WatchConnectivity
+Tags:
+- Name: WCErrorCode
+  NSErrorDomain: WCErrorDomain
+#
+# Swift 3 specific conversions
+#
+SwiftVersions:
+- Version: 3
+  Classes:
+  - Name: WCSession
+    Properties:
+    - Name: defaultSession
+      PropertyKind: Class
+      SwiftImportAsAccessors: true

```