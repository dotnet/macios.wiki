#Security.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Security.framework/Headers/Security.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Security.framework/Headers/Security.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Security.framework/Headers/Security.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Security.framework/Headers/Security.apinotes	2018-06-13 02:07:56.000000000 -0400
@@ -0,0 +1,8 @@
+Name: Security
+SwiftVersions:
+  - Version: 4
+    Functions:
+      - Name: SecTrustEvaluate
+        Parameters:
+          - Position: 1
+            Nullability: O

```