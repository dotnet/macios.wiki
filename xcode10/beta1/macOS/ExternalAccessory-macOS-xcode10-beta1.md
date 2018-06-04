#ExternalAccessory.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h	2017-10-17 18:29:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h	2018-05-15 12:14:45.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <ExternalAccessory/ExternalAccessoryDefines.h> // EA_EXTERN
 
 NS_ASSUME_NONNULL_BEGIN
 

```