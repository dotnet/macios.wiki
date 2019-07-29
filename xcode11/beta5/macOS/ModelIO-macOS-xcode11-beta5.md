#ModelIO.framework

``` diff
diff -ruN /tmp/16603-10181/ModelIO.framework/Headers/ModelIO.apinotes /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ModelIO.framework/Headers/ModelIO.apinotes
--- /tmp/16603-10181/ModelIO.framework/Headers/ModelIO.apinotes	2019-07-06 06:16:44.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ModelIO.framework/Headers/ModelIO.apinotes	2019-07-20 08:14:44.000000000 -0400
@@ -41,3 +41,17 @@
   - Selector: 'double4x4AtTime:'
     MethodKind: Instance
     SwiftName: 'double4x4Value(atTime:)'
+- Name: MDLAnimatedQuaternion
+  Methods:
+  - Selector: 'setFloatQuaternion:atTime:'
+    MethodKind: Instance
+    SwiftName: 'setFloatQuaternion(_:atTime:)'
+  - Selector: 'setDoubleQuaternion:atTime:'
+    MethodKind: Instance
+    SwiftName: 'setDoubleQuaternion(_:atTime:)'
+  - Selector: 'floatQuaternionAtTime:'
+    MethodKind: Instance
+    SwiftName: 'floatQuaternionValue(atTime:)'
+  - Selector: 'doubleQuaternionAtTime:'
+    MethodKind: Instance
+    SwiftName: 'doubleQuaternionValue(atTime:)'

```