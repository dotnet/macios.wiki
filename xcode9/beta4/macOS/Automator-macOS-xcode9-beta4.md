#Automator.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h	2017-06-24 14:37:59.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h	2017-07-13 01:50:22.000000000 -0400
@@ -6,6 +6,9 @@
 */
 
 #import <Foundation/Foundation.h>
+
+#import <AppKit/NSController.h>
+
 #import <Automator/AMAttributesForAnalyzer.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h	2017-06-24 14:37:59.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h	2017-07-13 01:50:22.000000000 -0400
@@ -5,6 +5,8 @@
     Public header file.
 */
 
+#import <Foundation/Foundation.h>  // NS_ENUM, NSString, ...
+
 // Domain for all Automator Errors
 #define AMAutomatorErrorDomain @"com.apple.Automator"
 

```