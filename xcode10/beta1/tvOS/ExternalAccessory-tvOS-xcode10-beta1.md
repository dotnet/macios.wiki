#ExternalAccessory.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h	2018-04-25 17:20:58.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h	2018-05-30 21:10:57.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <ExternalAccessory/ExternalAccessoryDefines.h> // EA_EXTERN
 
 NS_ASSUME_NONNULL_BEGIN
 

```