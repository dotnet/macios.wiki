#Quartz.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/Quartz.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/Quartz.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/Quartz.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Headers/Quartz.apinotes	2018-06-26 04:32:41.000000000 -0400
@@ -0,0 +1,14 @@
+---
+Name: Quartz
+SwiftVersions:
+- Version: 4
+  Protocols:
+  - Name: QLPreviewingController
+    Methods:
+    - Selector: 'preparePreviewOfSearchableItemWithIdentifier:queryString:completionHandler:'
+      MethodKind: Instance
+      SwiftName: 'preparePreviewOfSearchableItem(withIdentifier:queryString:completionHandler:)'
+      Parameters:
+      - Position: 1
+        Nullability: N
+    

```