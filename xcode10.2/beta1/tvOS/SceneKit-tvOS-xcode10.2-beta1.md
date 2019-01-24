#SceneKit.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKit.apinotes /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKit.apinotes
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKit.apinotes	2018-10-08 13:35:56.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKit.apinotes	2019-01-12 21:12:49.000000000 -0500
@@ -256,16 +256,13 @@
     SwiftName: 'init(data:semantic:vectorCount:usesFloatComponents:componentsPerVector:bytesPerComponent:dataOffset:dataStride:)'
   - Selector: 'geometrySourceWithTextureCoordinates:count:'
     MethodKind: Class
-    Availability: nonswift
-    AvailabilityMsg: "Use init(textureCoordinates:) instead"
+    SwiftPrivate: true
   - Selector: 'geometrySourceWithNormals:count:'
     MethodKind: Class
-    Availability: nonswift
-    AvailabilityMsg: "Use init(normals:) instead"
+    SwiftPrivate: true
   - Selector: 'geometrySourceWithVertices:count:'
     MethodKind: Class
-    Availability: nonswift
-    AvailabilityMsg: "Use init(vertices:) instead"
+    SwiftPrivate: true
   Properties:
   - Name: floatComponents
     SwiftName: usesFloatComponents

```