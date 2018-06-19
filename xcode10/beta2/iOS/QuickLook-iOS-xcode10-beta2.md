#QuickLook.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QuickLook.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QuickLook.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QuickLook.apinotes	2018-05-23 03:47:38.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QuickLook.apinotes	2018-06-10 00:47:26.000000000 -0400
@@ -6,3 +6,14 @@
   - Selector: 'canPreviewItem:'
     SwiftName: canPreview(_:)
     MethodKind: Class
+SwiftVersions:
+#
+# Swift 4 and below specific conversions
+#
+- Version: 4
+  Protocols:
+  - Name: QLPreviewControllerDelegate
+    Methods:
+    - Selector: 'previewController:transitionImageForPreviewItem:contentRect:'
+      MethodKind: Instance
+      NullabilityOfRet: N

```