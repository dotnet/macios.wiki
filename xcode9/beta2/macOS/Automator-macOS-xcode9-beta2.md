#Automator.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h	2017-05-16 18:42:48.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h	2017-06-10 21:06:15.000000000 -0400
@@ -6,12 +6,12 @@
 */
 
 // Domain for all Automator Errors
-extern NSString *const AMAutomatorErrorDomain;
+#define AMAutomatorErrorDomain @"com.apple.Automator"
 
 // NSError keys in userInfo
 
 // AMAction, returns a pointer to the action which caused the error
-extern NSString *const AMActionErrorKey;
+#define AMActionErrorKey @"AMActionErrorKey"
 
 // NSError codes in AMAutomatorErrorDomain
 typedef NS_ENUM(NSInteger, AMErrorCode) {

```