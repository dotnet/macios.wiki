#AdSupport.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes	2017-06-09 18:51:34.000000000 -0400
@@ -0,0 +1,15 @@
+Name: AdSupport
+Tags:
+SwiftVersions:
+- Version: 3
+  Classes:
+    - Name: ASIdentifierManager
+      Methods:
+            - Selector: "sharedManager"
+              MethodKind: Class
+              NullabilityOfRet: U
+      Properties:
+            - Name: "advertisingIdentifier"
+              PropertyKind: Instance
+              Nullability: U
+

```