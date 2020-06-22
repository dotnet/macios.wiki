#OSAKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSALanguage.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSALanguage.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSALanguage.h	2020-02-29 04:18:59.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSALanguage.h	2020-06-06 09:12:37.000000000 -0400
@@ -6,14 +6,17 @@
 */
 
 #import <Cocoa/Cocoa.h>
-#include <Carbon/Carbon.h>
+#if TARGET_OS_OSX
+#import <Carbon/Carbon.h>
+#endif
+
+NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class OSAScript;
 @class OSALanguageInstance;
 @class OSALanguagePrivate;
 
-NS_ASSUME_NONNULL_BEGIN
-
 // Language Options
 // ================
 
@@ -63,4 +66,5 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSALanguageInstance.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSALanguageInstance.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSALanguageInstance.h	2020-02-29 04:18:59.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSALanguageInstance.h	2020-06-06 09:12:37.000000000 -0400
@@ -9,11 +9,12 @@
 
 #if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_6
 
+NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
+
 @class OSALanguage;
 @class OSALanguageInstancePrivate;
 
-NS_ASSUME_NONNULL_BEGIN
-
 // OSALanguageInstance
 // ===================
 
@@ -37,6 +38,7 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScript.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScript.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScript.h	2020-02-29 04:18:59.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScript.h	2020-06-06 09:12:37.000000000 -0400
@@ -6,12 +6,15 @@
 */
 
 #import <Cocoa/Cocoa.h>
+#if TARGET_OS_OSX
 #import <Carbon/Carbon.h>
+#endif
 #import <OSAKit/OSALanguage.h>
 
-@class OSAScriptPrivate;
-
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
+
+@class OSAScriptPrivate;
 
 // Error Info Keys
 // ===============
@@ -119,4 +122,5 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScriptController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScriptController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScriptController.h	2020-02-29 04:18:59.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScriptController.h	2020-06-06 09:12:37.000000000 -0400
@@ -8,13 +8,14 @@
 
 #import <Cocoa/Cocoa.h>
 
+NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
+
 @class OSAScriptView;
 @class OSAScript;
 @class OSALanguage;
 @class OSAScriptControllerPrivate;
 
-NS_ASSUME_NONNULL_BEGIN
-
 typedef NS_ENUM(NSInteger, OSAScriptState)
 {
 	OSAScriptStopped,
@@ -51,4 +52,5 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScriptView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScriptView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScriptView.h	2020-02-29 04:18:59.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OSAKit.framework/Headers/OSAScriptView.h	2020-06-06 09:12:37.000000000 -0400
@@ -8,9 +8,10 @@
 
 #import <Cocoa/Cocoa.h>
 
-@class OSAScriptViewPrivate;
-
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
+
+@class OSAScriptViewPrivate;
 
 // OSAScriptView
 // =============
@@ -32,4 +33,5 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END

```