#CoreML.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelMetadataKeys.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelMetadataKeys.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelMetadataKeys.h	2017-07-18 00:12:20.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelMetadataKeys.h	2017-07-28 04:47:16.000000000 -0400
@@ -26,4 +26,6 @@
 /// License information for the model
 extern MLModelMetadataKey const MLModelLicenseKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
+/// Any additional pertinent information specified by the model creator
+extern MLModelMetadataKey const MLModelCreatorDefinedKey API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h	2017-07-18 00:12:20.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLMultiArrayConstraint.h	2017-07-28 04:47:16.000000000 -0400
@@ -13,6 +13,7 @@
 /*!
  * Constraint describing expected MLMultiArray properties
  */
+API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0))
 @interface MLMultiArrayConstraint : NSObject
 
 /// Required shape of array

```