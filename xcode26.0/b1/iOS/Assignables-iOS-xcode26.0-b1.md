#Assignables.framework

``` diff
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Assignables.framework/Headers/Assignables.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Assignables.framework/Headers/Assignables.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Assignables.framework/Headers/Assignables.h	2025-04-19 13:36:15
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Assignables.framework/Headers/Assignables.h	2025-05-25 04:13:49
@@ -7,3 +7,9 @@
 
 
 #import <Foundation/Foundation.h>
+
+//! Project version number for Assignables.
+__attribute__((visibility("hidden"))) double AssignablesVersionNumber;
+
+//! Project version string for Assignables.
+__attribute__((visibility("hidden"))) extern const unsigned char AssignablesVersionString[];

```