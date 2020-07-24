# SceneKit.framework
https://github.com/xamarin/xamarin-macios/pull/9187

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h	2020-07-06 00:32:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h	2020-07-17 06:25:01.000000000 -0400
@@ -359,7 +359,7 @@
 + (instancetype)geometryElementWithBuffer:(id <MTLBuffer>)buffer
                             primitiveType:(SCNGeometryPrimitiveType)primitiveType
                            primitiveCount:(NSInteger)primitiveCount
-                            bytesPerIndex:(NSInteger)bytesPerIndex API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0), watchos(7.0));
+                            bytesPerIndex:(NSInteger)bytesPerIndex API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0), watchos(7.0));
 #endif
 
 /*!

```