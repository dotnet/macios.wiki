#OpenDirectory.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenDirectory.framework/Headers/ODSession.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenDirectory.framework/Headers/ODSession.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenDirectory.framework/Headers/ODSession.h	2017-06-26 20:07:38.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenDirectory.framework/Headers/ODSession.h	2017-07-14 21:48:20.000000000 -0400
@@ -21,7 +21,11 @@
  * @APPLE_LICENSE_HEADER_END@
  */
 
+#import <Foundation/NSObjCRuntime.h> // FOUNDATION_EXPORT
+#import <objc/NSObject.h> // NSObject
+
 @class SFAuthorization;
+@class NSDictionary, NSError, NSArray;
 
 /*!
     @const      ODSessionProxyAddress

```