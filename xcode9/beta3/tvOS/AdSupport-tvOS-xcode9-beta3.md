#AdSupport.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes	2017-06-09 18:51:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes	2017-06-28 04:01:31.000000000 -0400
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