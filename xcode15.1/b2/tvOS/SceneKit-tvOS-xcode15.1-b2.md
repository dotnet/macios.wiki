#SceneKit.framework

``` diff
diff -ruN /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKit.apinotes /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKit.apinotes
--- /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKit.apinotes	2023-08-05 12:09:31
+++ /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKit.apinotes	2023-10-13 14:03:49
@@ -23,20 +23,6 @@
   Availability: nonswift
   AvailabilityMsg: "Use 'SCNVector4.init(float4)' instead"
 
-Protocols:
-# The below are methods for which overlays provide better implementations
-- Name: SCNBoundingVolume
-  Methods:
-  - Selector: 'getBoundingBoxMin:max:'
-    SwiftPrivate: true
-    MethodKind: Instance
-  - Selector: 'setBoundingBoxMin:max:'
-    SwiftPrivate: true
-    MethodKind: Instance
-  - Selector: 'getBoundingSphereCenter:radius:'
-    SwiftPrivate: true
-    MethodKind: Instance
-
 #
 # New wrapper types will be made for these typedefs, and we want to nest them
 #
@@ -194,6 +180,18 @@
   - Selector: 'handleUnbindingOfSymbol:usingBlock:'
     MethodKind: Instance
     SwiftName: handleUnbinding(ofSymbol:handler:)
+# The below are methods for which overlays provide better implementations
+- Name: SCNBoundingVolume
+  Methods:
+  - Selector: 'getBoundingBoxMin:max:'
+    SwiftPrivate: true
+    MethodKind: Instance
+  - Selector: 'setBoundingBoxMin:max:'
+    SwiftPrivate: true
+    MethodKind: Instance
+  - Selector: 'getBoundingSphereCenter:radius:'
+    SwiftPrivate: true
+    MethodKind: Instance
 
 Classes:
 - Name: SCNAction

```