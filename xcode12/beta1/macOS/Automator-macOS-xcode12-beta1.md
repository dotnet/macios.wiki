#Automator.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAction.h	2020-02-29 05:21:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAction.h	2020-06-09 08:36:32.000000000 -0400
@@ -10,6 +10,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_UNAVAILABLE_BEGIN(ios)
+
 @class NSImage;
 
 typedef NS_ENUM(NSUInteger, AMLogLevel)
@@ -47,11 +49,6 @@
 - (nullable instancetype)initWithDefinition:(NSDictionary<NSString *, id> *__nullable)dict fromArchive:(BOOL)archived;
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)fileURL error:(NSError **)outError AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
 
-// Accessors
-#ifndef __LP64__
-- (NSMutableDictionary<NSString *, id> *)definition AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER_BUT_DEPRECATED;
-#endif
-
 @property (readonly, strong, nonatomic) NSString *name AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
 @property (readonly, nonatomic) BOOL ignoresInput AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
 
@@ -91,4 +88,6 @@
 
 @end
 
+API_UNAVAILABLE_END
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAppleScriptAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAppleScriptAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAppleScriptAction.h	2020-02-29 05:21:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAppleScriptAction.h	2020-06-09 08:36:32.000000000 -0400
@@ -11,6 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_UNAVAILABLE_BEGIN(ios)
+
 // AMAppleScriptAction
 
 NS_CLASS_AVAILABLE_MAC(10_4)
@@ -25,4 +27,6 @@
 
 @end
 
+API_UNAVAILABLE_END
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h	2020-02-29 05:21:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h	2020-06-09 08:36:33.000000000 -0400
@@ -10,6 +10,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_UNAVAILABLE_BEGIN(ios)
+
 @class NSView;
 
 // AMBundleAction
@@ -35,9 +37,10 @@
 
 // Accessors
 @property (nullable, readonly, strong, nonatomic) NSView *view;
-@property (readonly, strong, nonatomic) NSBundle *bundle;
 @property (nullable, strong, nonatomic) NSMutableDictionary<NSString *, id> *parameters;
 
 @end
 
+API_UNAVAILABLE_END
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMShellScriptAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMShellScriptAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMShellScriptAction.h	2020-02-29 05:21:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMShellScriptAction.h	2020-06-09 08:36:32.000000000 -0400
@@ -10,6 +10,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_UNAVAILABLE_BEGIN(ios)
+
 NS_CLASS_AVAILABLE_MAC(10_4)
 @interface AMShellScriptAction : AMBundleAction
 
@@ -27,4 +29,6 @@
 
 @end
 
+API_UNAVAILABLE_END
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflow.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflow.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflow.h	2020-02-29 05:21:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflow.h	2020-06-09 08:36:33.000000000 -0400
@@ -10,6 +10,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_UNAVAILABLE_BEGIN(ios)
+
 @class AMAction;
 @class AMWorkflowController;
 
@@ -18,8 +20,7 @@
 	@private
 	NSString *_uuid;
 	NSURL *_fileURL;
-	id _actions;
-	id _variables;
+	NSMutableArray<__kindof AMAction *> *_actions;
 	id _connectors;
 	__weak AMWorkflowController *_controller;
 	AM_UNUSED_FOR_ANALYZER id _options;
@@ -58,10 +59,12 @@
 - (void)moveActionAtIndex:(NSUInteger)startIndex toIndex:(NSUInteger)endIndex;
 
 @property (nullable, readonly, copy) NSURL *fileURL;
-@property (readonly, strong) NSArray<__kindof AMAction *> *actions;
+@property (readonly, nonatomic, strong) NSArray<__kindof AMAction *> *actions;
 @property (nullable, strong, nonatomic) id input;
 @property (nullable, readonly, strong, nonatomic) id output AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 @end
 
+API_UNAVAILABLE_END
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h	2020-02-29 05:21:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h	2020-06-09 08:36:32.000000000 -0400
@@ -13,6 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_UNAVAILABLE_BEGIN(ios)
+
 @class AMAction;
 @class AMWorkflow;
 @class AMWorkflowView;
@@ -110,4 +112,6 @@
 
 @end
 
+API_UNAVAILABLE_END
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h	2020-02-29 05:21:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h	2020-06-09 08:36:32.000000000 -0400
@@ -10,6 +10,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_UNAVAILABLE_BEGIN(ios)
+
 @class AMWorkflow;
 @class AMWorkflowController;
 
@@ -37,9 +39,11 @@
 
 @property (getter=isEditable, atomic) BOOL editable;
 
-// This property was labeled "strong" in 10.12, even though it was really implemented as "assign". In 10.3 and above, this is now labeled and correctly implemented as "weak".
+// This property was labeled "strong" in 10.12, even though it was really implemented as "assign". In 10.13 and above, this is now labeled and correctly implemented as "weak".
 @property (nullable, weak, nonatomic) AMWorkflowController *workflowController;
 
 @end
 
+API_UNAVAILABLE_END
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkspace.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkspace.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkspace.h	2020-02-29 05:21:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkspace.h	2020-06-09 08:36:32.000000000 -0400
@@ -7,6 +7,8 @@
 
 #import <Cocoa/Cocoa.h>
 
+API_UNAVAILABLE_BEGIN(ios)
+
 @interface AMWorkspace : NSObject
 {
 	@private
@@ -23,3 +25,5 @@
 - (id)runWorkflowAtPath:(NSString *)path withInput:(id)input error:(NSError **)error;
 
 @end
+
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h	2020-02-29 05:21:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h	2020-06-09 08:36:32.000000000 -0400
@@ -7,6 +7,8 @@
 
 #import <Foundation/Foundation.h> // NS_ENUM, NSString, ...
 
+API_UNAVAILABLE_BEGIN(ios)
+
 // Domain for all Automator Errors
 #define AMAutomatorErrorDomain @"com.apple.Automator"
 
@@ -54,9 +56,12 @@
 	AMActionXProtectError = -220, // The action could not be analyzed by XProtect
 	AMActionMalwareError = -221, // The action has been detected as malware by XProtect
 	AMActionThirdPartyActionsNotAllowedError = -222, // The is a third party action, and loading it has not been allowed by the user. The user must enabled loading of third party actions inside Automator.
+	AMActionXPCError = -223, // The remote process running the action has crashed.
 
 	// Data conversion errors
 	AMConversionNotPossibleError = -300, // Conversion not possible
 	AMConversionNoDataError = -301, // Conversion returns no data
 	AMConversionFailedError = -302 // Conversion failed (reason unknown)
 };
+
+API_UNAVAILABLE_END

```