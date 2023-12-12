#LaunchServices.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSConstants.h /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSConstants.h
--- /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSConstants.h	2023-05-26 21:46:37
+++ /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSConstants.h	2023-06-10 02:36:11
@@ -18,7 +18,7 @@
 /* ======================================================================================================== */
 /* LaunchServices Constants                                                                                 */
 /* ======================================================================================================== */
-/* -10400 .. -10449 now reserved for LS */
+/*  -10300 .. -10399, -10400 .. -10449, -10650..-10699, -10810 .. -10829 are all reserved for LS */
 
 CF_ENUM(OSStatus) {
   kLSNo32BitEnvironmentErr      = -10386, /* i386 is no longer supported*/
@@ -50,6 +50,11 @@
   kLSNoExecutableErr            = -10827, /* The executable is missing*/
   kLSNoClassicEnvironmentErr    = -10828, /* The Classic environment was required but is not available*/
   kLSMultipleSessionsNotSupportedErr = -10829, /* The app cannot run simultaneously in two different sessions*/
+
+
+
+  kLSLaunchFailedBecauseLaunchConstraintsWereViolated = -10350,	/* a launch failed because the constraints LS found when registering the application were violated at launch time */
+
 };
 
 typedef CF_OPTIONS(OptionBits, LSRolesMask) {

```
