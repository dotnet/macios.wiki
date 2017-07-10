#AdSupport.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes	2017-06-09 20:43:24.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes	2017-06-29 02:30:19.000000000 -0400
@@ -1,15 +1,14 @@
 Name: AdSupport
 Tags:
 SwiftVersions:
-- Version: 3
+- Version: 3.0
   Classes:
-    - Name: ASIdentifierManager
-      Methods:
-            - Selector: "sharedManager"
-              MethodKind: Class
-              NullabilityOfRet: U
-      Properties:
-            - Name: "advertisingIdentifier"
-              PropertyKind: Instance
-              Nullability: U
-
+  - Name: ASIdentifierManager
+    Methods:
+      - Selector: "sharedManager"
+        MethodKind:     Class
+        NullabilityOfRet: O
+    Properties:
+      - Name: advertisingIdentifier
+        PropertyKind:   Instance
+        Nullability: O

```