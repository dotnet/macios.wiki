#Vision.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2020-06-18 03:05:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2020-07-01 03:41:57.000000000 -0400
@@ -71,6 +71,14 @@
     SwiftName: "__boundingBox"
     SwiftPrivate: true
     NullabilityOfRet: N
+    
+- Name: VNContour
+  Properties:
+  - Name: normalizedPoints
+    PropertyKind: Instance
+    SwiftName: __normalizedPoints
+    SwiftPrivate: true
+    Nullability: N
 
 
 SwiftVersions:

```