#StoreKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.apinotes	2017-05-19 21:48:55.000000000 -0400
@@ -0,0 +1,11 @@
+---
+Name: StoreKit
+Classes:
+- Name: SKPaymentQueue
+  Methods:
+  - Selector: 'resumeDownloads:'
+    MethodKind: Instance
+    SwiftName: 'resume(_:)'
+Tags:
+- Name: SKErrorCode
+  NSErrorDomain: SKErrorDomain

```