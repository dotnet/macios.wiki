#CoreLocation.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h
--- /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h	2022-05-31 15:04:33.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLPlacemark.h	2022-06-17 11:27:02.000000000 -0400
@@ -31,6 +31,9 @@
     CLPlacemarkInternal *_internal;
 }
 
+- (instancetype)init API_UNAVAILABLE(ios, macos, tvos, watchos);
++ (instancetype)new API_UNAVAILABLE(ios, macos, tvos, watchos);
+
 /*
  * initWithPlacemark:
  *

```