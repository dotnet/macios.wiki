#Vision.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2020-06-18 04:00:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2020-07-01 06:11:47.000000000 -0400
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