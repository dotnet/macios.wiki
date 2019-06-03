#JavaRuntimeSupport.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSLocalization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSLocalization.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSLocalization.h	2018-08-17 20:16:22.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSLocalization.h	2019-05-18 22:22:17.000000000 -0400
@@ -3,6 +3,6 @@
 //  Copyright 2008-2011 Apple Inc. All rights reserved.
 //
 
-char *JRSCopyPrimaryLanguage();
+char *JRSCopyPrimaryLanguage(void);
 char *JRSCopyCanonicalLanguageForPrimaryLanguage(const char *primaryLanguage);
 void JRSSetDefaultLocalization(const char *primaryLanguage);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h	2018-08-17 20:16:22.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h	2019-05-18 22:22:17.000000000 -0400
@@ -3,6 +3,6 @@
 //  Copyright 2008-2011 Apple Inc. All rights reserved.
 //
 
-char *JRSCopyOSName();
-char *JRSCopyOSVersion();
-char *JRSCopyOSJavaSupportVersion();
+char *JRSCopyOSName(void);
+char *JRSCopyOSVersion(void);
+char *JRSCopyOSJavaSupportVersion(void);

```