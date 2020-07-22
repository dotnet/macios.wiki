#JavaRuntimeSupport.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDefines.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDefines.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDefines.h	2020-06-09 04:20:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDefines.h	2020-07-17 06:24:02.000000000 -0400
@@ -23,6 +23,6 @@
  * API last used in Java 11 is getting marked as JRS_DEPRECATED_2020_11
  */
 
-#define JRS_DEPRECATED_2020 API_DEPRECATED("This functionality is longer supported as it does not seem to be used in Java 7+. It may be removed in a future version of macOS.", macos(10.10, 10.16))
-#define JRS_DEPRECATED_2020_7 API_DEPRECATED("This functionality is no longer supported as it does not seem to be used in Java 8+. It may be removed in a future version of macOS.", macos(10.10, 10.16))
-#define JRS_DEPRECATED_2020_11 API_DEPRECATED("This functionality is no longer supported as it does not seem to be used in modern versions of Java. It may be removed in a future version of macOS.", macos(10.10, 10.16))
+#define JRS_DEPRECATED_2020 API_DEPRECATED("This functionality is longer supported as it does not seem to be used in Java 7+. It may be removed in a future version of macOS.", macos(10.10, 11.0))
+#define JRS_DEPRECATED_2020_7 API_DEPRECATED("This functionality is no longer supported as it does not seem to be used in Java 8+. It may be removed in a future version of macOS.", macos(10.10, 11.0))
+#define JRS_DEPRECATED_2020_11 API_DEPRECATED("This functionality is no longer supported as it does not seem to be used in modern versions of Java. It may be removed in a future version of macOS.", macos(10.10, 11.0))
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h	2020-06-09 04:20:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h	2020-07-17 06:24:02.000000000 -0400
@@ -8,7 +8,7 @@
 JRS_BEGIN_DECLS
 
 JRS_EXPORT char *JRSCopyOSName(void) JRS_DEPRECATED_2020_7;
-JRS_EXPORT char *JRSCopyOSVersion(void) API_DEPRECATED_WITH_REPLACEMENT("[[NSProcessInfo processInfo] operatingSystemVersion]", macos(10.10, 10.16));
+JRS_EXPORT char *JRSCopyOSVersion(void) API_DEPRECATED_WITH_REPLACEMENT("[[NSProcessInfo processInfo] operatingSystemVersion]", macos(10.10, 11.0));
 JRS_EXPORT char *JRSCopyOSJavaSupportVersion(void) JRS_DEPRECATED_2020;
 
 JRS_END_DECLS

```