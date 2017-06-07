#Automator.framework
## not bound
``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAction.h	2016-07-30 21:39:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAction.h	2017-05-16 18:42:48.000000000 -0400
@@ -12,41 +12,37 @@
 
 @class NSImage;
 
-// AMAction
-// =======
-
-
 typedef NS_ENUM(NSUInteger, AMLogLevel) {
-	AMLogLevelDebug = 0, 
-	AMLogLevelInfo = 1, 
-	AMLogLevelWarn = 2, 
+	AMLogLevelDebug = 0,
+	AMLogLevelInfo = 1,
+	AMLogLevelWarn = 2,
 	AMLogLevelError = 3
 };
 
 NS_CLASS_AVAILABLE_MAC(10_4)
 @interface AMAction : NSObject {
-@private
-    NSMutableDictionary *_definition;
-    AM_UNUSED_FOR_ANALYZER NSDictionary *_argumentsWithOutlets;
-    NSString *_currentInput;
-    NSString *_error;
-    NSString *_output;
-    id _currentRunner;
-    AMAction *_loopParent;
-	NSString *_actionDescription;
+   @private
+	NSMutableDictionary *_definition;
+	AM_UNUSED_FOR_ANALYZER NSDictionary *_argumentsWithOutlets;
+	AM_UNUSED_FOR_ANALYZER NSString *_currentInput;
+	NSString *_error;
+	NSString *_output;
+	__weak id _currentRunner;
+	__weak AMAction *_loopParent;
+	AM_UNUSED_FOR_ANALYZER NSString *_actionDescription;
 	NSImage *_icon;
 	NSUInteger _relevance;
-	BOOL _showsRelevance;
+	AM_UNUSED_FOR_ANALYZER BOOL _showsRelevance;
 	BOOL _stopped;
-		
+
 	id _future;
-	id _future2;
-	id _future3;
+	__weak id _future2;
+	__weak id _future3;
 	id _future4;
 }
 
 // Construction
-- (nullable instancetype)initWithDefinition:(NSDictionary<NSString *, id> *)dict fromArchive:(BOOL)archived;
+- (nullable instancetype)initWithDefinition:(NSDictionary<NSString *, id> *__nullable)dict fromArchive:(BOOL)archived;
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)fileURL error:(NSError **)outError AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
 
 // Accessors
@@ -54,18 +50,18 @@
 - (NSMutableDictionary<NSString *, id> *)definition AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER_BUT_DEPRECATED;
 #endif
 
-@property (readonly, strong) NSString *name AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
-@property (readonly) BOOL ignoresInput AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
+@property (readonly, strong, nonatomic) NSString *name AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
+@property (readonly, nonatomic) BOOL ignoresInput AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
 
 // The selected[Input, Output]Type must be a UTI in the action's Info.plist.  Set these to nil to restore default behavior.
-@property (nullable, strong) NSString *selectedInputType AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
-@property (nullable, strong) NSString *selectedOutputType AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+@property (nullable, strong, nonatomic) NSString *selectedInputType AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+@property (nullable, strong, nonatomic) NSString *selectedOutputType AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 // Values from 0 to 1 are used to show or determinate progress
-@property CGFloat progressValue AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+@property (atomic) CGFloat progressValue AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 // Operations
-- (nullable id)runWithInput:(nullable id)input fromAction:(nullable AMAction *)anAction error:(NSDictionary<NSString *, id> * __nullable * __nullable)errorInfo AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER_BUT_DEPRECATED;
+- (nullable id)runWithInput:(nullable id)input fromAction:(nullable AMAction *)anAction error:(NSDictionary<NSString *, id> *__nullable *__nullable)errorInfo AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER_BUT_DEPRECATED;
 - (nullable id)runWithInput:(nullable id)input error:(NSError **)error AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 - (void)runAsynchronouslyWithInput:(nullable id)input AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
@@ -74,7 +70,7 @@
 - (void)didFinishRunningWithError:(nullable NSDictionary<NSString *, id> *)errorInfo AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER_BUT_DEPRECATED;
 - (void)finishRunningWithError:(nullable NSError *)error AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-@property (nullable, strong) id output AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
+@property (nullable, strong, nonatomic) id output AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
 
 - (void)stop;
 - (void)reset;
@@ -87,9 +83,9 @@
 - (void)updateParameters;
 - (void)parametersUpdated;
 
-- (void)logMessageWithLevel:(AMLogLevel)level format:(NSString *)format, ... NS_FORMAT_FUNCTION (2,3) AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+- (void)logMessageWithLevel:(AMLogLevel)level format:(NSString *)format, ... NS_FORMAT_FUNCTION(2, 3) AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-@property (getter=isStopped, readonly) BOOL stopped;
+@property (readonly, nonatomic, getter=isStopped) BOOL stopped;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAppleScriptAction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAppleScriptAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAppleScriptAction.h	2016-07-30 21:39:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMAppleScriptAction.h	2017-05-16 18:42:48.000000000 -0400
@@ -12,16 +12,15 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // AMAppleScriptAction
-// ==================
 
 NS_CLASS_AVAILABLE_MAC(10_4)
 @interface AMAppleScriptAction : AMBundleAction {
-@private
-    IBOutlet OSAScript *_script;
+   @private
+	IBOutlet OSAScript *_script;
 }
 
 // Accessors
-@property (strong) OSAScript *script;
+@property (copy, nonatomic, nullable) OSAScript *script;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h	2016-07-30 21:39:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h	2017-05-16 18:42:48.000000000 -0400
@@ -13,16 +13,14 @@
 @class NSView;
 
 // AMBundleAction
-// =============
 
 NS_CLASS_AVAILABLE_MAC(10_4)
-@interface AMBundleAction : AMAction <NSCoding, NSCopying> 
-{
-@private
-	IBOutlet NSView *_view;
+@interface AMBundleAction : AMAction <NSCoding, NSCopying> {
+   @private
+	__weak NSView *_view;
 	NSBundle *_bundle;
 	NSArray *_topLevelObjects;
-	
+
 	AM_UNUSED_FOR_ANALYZER id _reserved;
 	AM_UNUSED_FOR_ANALYZER id _reserved2;
 	AM_UNUSED_FOR_ANALYZER id _reserved3;
@@ -31,12 +29,13 @@
 
 // Operations
 - (void)awakeFromBundle;
-@property (readonly) BOOL hasView;
+
+@property (readonly, nonatomic) BOOL hasView;
 
 // Accessors
-@property (nullable, readonly, strong) NSView *view;
-@property (readonly, strong) NSBundle *bundle;
-@property (nullable, strong) NSMutableDictionary<NSString *, id> *parameters;
+@property (nullable, readonly, strong, nonatomic) NSView *view;
+@property (readonly, strong, nonatomic) NSBundle *bundle;
+@property (nullable, strong, nonatomic) NSMutableDictionary<NSString *, id> *parameters;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMShellScriptAction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMShellScriptAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMShellScriptAction.h	2016-07-30 21:39:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMShellScriptAction.h	2017-05-16 18:42:48.000000000 -0400
@@ -8,23 +8,22 @@
 #import <Foundation/Foundation.h>
 #import <Automator/AMBundleAction.h>
 
-
 NS_ASSUME_NONNULL_BEGIN
 
 NS_CLASS_AVAILABLE_MAC(10_4)
-@interface AMShellScriptAction : AMBundleAction 
+@interface AMShellScriptAction : AMBundleAction
 
 // If you want to automatically have the class remap '\r' to '\n'
 // before passing it to your shell script, override this to return YES (default=NO).
-@property (readonly) BOOL remapLineEndings;
+@property (readonly, atomic) BOOL remapLineEndings;
 
 // Use this string (default=@"\n") to join multiple fields
 // e.g., use @"\0" for null-terminated strings for use with xargs -0
-@property (readonly, copy) NSString *inputFieldSeparator;
+@property (readonly, copy, atomic) NSString *inputFieldSeparator;
 
 // If non-nil, use this string (default=inputFieldSeparator) to break the text output
 // into multiple fields, which will be return as an NSArray
-@property (readonly, copy) NSString *outputFieldSeparator;
+@property (readonly, copy, atomic) NSString *outputFieldSeparator;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflow.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflow.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflow.h	2016-07-30 21:39:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflow.h	2017-05-16 18:42:48.000000000 -0400
@@ -13,16 +13,15 @@
 @class AMAction;
 @class AMWorkflowController;
 
-@interface AMWorkflow : NSObject <NSCopying>
-{
-@private
+@interface AMWorkflow : NSObject <NSCopying> {
+   @private
 	NSString *_uuid;
 	NSURL *_fileURL;
 	id _actions;
 	id _variables;
 	id _connectors;
-	AMWorkflowController *_controller;
-	id _options;
+	__weak AMWorkflowController *_controller;
+	AM_UNUSED_FOR_ANALYZER id _options;
 	id _input;
 	id _scriptingRunData;
 	id _owningApplication;
@@ -35,7 +34,7 @@
 	NSUInteger _updateCount;
 	id _inputType;
 	id _outputType;
-	
+
 	id _future;
 	AM_UNUSED_FOR_ANALYZER id _future2;
 	AM_UNUSED_FOR_ANALYZER id _future3;
@@ -50,7 +49,7 @@
 - (BOOL)writeToURL:(NSURL *)fileURL error:(NSError **)outError;
 
 - (BOOL)setValue:(nullable id)value forVariableWithName:(NSString *)variableName;
-- (id)valueForVariableWithName:(NSString *)variableName;
+- (nullable id)valueForVariableWithName:(NSString *)variableName;
 
 - (void)addAction:(AMAction *)action;
 - (void)removeAction:(AMAction *)action;
@@ -58,9 +57,9 @@
 - (void)moveActionAtIndex:(NSUInteger)startIndex toIndex:(NSUInteger)endIndex;
 
 @property (nullable, readonly, copy) NSURL *fileURL;
-@property (readonly, retain) NSArray<__kindof AMAction *> *actions;
-@property (nullable, readwrite, retain) id input;
-@property (nullable, readonly, retain) id output AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+@property (readonly, strong) NSArray<__kindof AMAction *> *actions;
+@property (nullable, strong, nonatomic) id input;
+@property (nullable, readonly, strong, nonatomic) id output AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h	2016-07-30 21:39:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h	2017-05-16 18:42:48.000000000 -0400
@@ -14,72 +14,71 @@
 @class AMWorkflow;
 @class AMWorkflowView;
 
-@interface AMWorkflowController : NSController 
-{
-@public
-	IBOutlet AMWorkflowView *workflowView;
-	
-@private
-	AMWorkflow			*_workflow;
-	id					_runner;
-	id					_runnerInterface;
-	AM_UNUSED_FOR_ANALYZER id	_eventMonitor;
-	id					_delegate;
+@protocol AMWorkflowControllerDelegate;
+
+@interface AMWorkflowController : NSController {
+   @public
+	AMWorkflowView *workflowView;
+
+   @private
+	AMWorkflow *_workflow;
+	id _runner;
+	AM_UNUSED_FOR_ANALYZER id _runnerInterface;
+	AM_UNUSED_FOR_ANALYZER id _eventMonitor;
+	__weak id<AMWorkflowControllerDelegate> _delegate;
 	struct __AMWorkflowControllerFlags {
-		NSUInteger shouldRunLocally:1;
-		NSUInteger isRunningLocally:1;
-		NSUInteger shouldDisplayProgressInMenuBar:1;
-        NSUInteger reserved:29;
-    } _flags;
+		NSUInteger shouldRunLocally : 1;
+		NSUInteger isRunningLocally : 1;
+		NSUInteger shouldDisplayProgressInMenuBar : 1;
+		NSUInteger reserved : 29;
+	} _flags;
 	struct __AMWorkflowControllerDelegateRespondTo {
-		NSUInteger workflowControllerDidAddWorkflow:1;
-		NSUInteger workflowControllerDidRemoveWorkflow:1;
-        NSUInteger workflowControllerWillRun:1;
-		NSUInteger workflowControllerWillStep:1;
-		NSUInteger workflowControllerWillStop:1;
-		NSUInteger workflowControllerWillPause:1;
-        NSUInteger workflowControllerDidRun:1;
-		NSUInteger workflowControllerDidStep:1;
-		NSUInteger workflowControllerDidStop:1;
-		NSUInteger workflowControllerDidPause:1;
-        NSUInteger workflowControllerWillRunAction:1;
-        NSUInteger workflowControllerDidRunAction:1;
-		NSUInteger workflowControllerDidError:1;
-		NSUInteger workflowControllerDidLogMessageOfTypeFromAction:1;
-		NSUInteger workflowControllerWillRunConversion:1;
-		NSUInteger workflowControllerDidRunConversion:1;
-		NSUInteger workflowControllerDidResumeWithAction:1;
-        NSUInteger reserved:19;
-    } _delegateRespondTo;
-	
-	id _future;
+		NSUInteger workflowControllerDidAddWorkflow : 1;
+		NSUInteger workflowControllerDidRemoveWorkflow : 1;
+		NSUInteger workflowControllerWillRun : 1;
+		NSUInteger workflowControllerWillStep : 1;
+		NSUInteger workflowControllerWillStop : 1;
+		NSUInteger workflowControllerWillPause : 1;
+		NSUInteger workflowControllerDidRun : 1;
+		NSUInteger workflowControllerDidStep : 1;
+		NSUInteger workflowControllerDidStop : 1;
+		NSUInteger workflowControllerDidPause : 1;
+		NSUInteger workflowControllerWillRunAction : 1;
+		NSUInteger workflowControllerDidRunAction : 1;
+		NSUInteger workflowControllerDidError : 1;
+		NSUInteger workflowControllerDidLogMessageOfTypeFromAction : 1;
+		NSUInteger workflowControllerWillRunConversion : 1;
+		NSUInteger workflowControllerDidRunConversion : 1;
+		NSUInteger workflowControllerDidResumeWithAction : 1;
+		NSUInteger reserved : 19;
+	} _delegateRespondTo;
+
+	AM_UNUSED_FOR_ANALYZER id _future;
 	AM_UNUSED_FOR_ANALYZER id _future2;
 	AM_UNUSED_FOR_ANALYZER id _future3;
 	AM_UNUSED_FOR_ANALYZER id _future4;
 }
 
-@property (nullable, strong) AMWorkflow *workflow;
-@property (nullable, strong) AMWorkflowView *workflowView;
-@property (nullable, assign) id delegate;
-
-@property (readonly) BOOL canRun;
-@property (getter=isRunning, readonly) BOOL running;
+@property (nullable, strong, nonatomic) AMWorkflow *workflow;
+@property (nullable, strong, nonatomic) IBOutlet AMWorkflowView *workflowView;
+@property (nullable, weak, nonatomic) id<AMWorkflowControllerDelegate> delegate;
+
+@property (readonly, nonatomic) BOOL canRun;
+@property (readonly, nonatomic, getter=isRunning) BOOL running;
+@property (readonly, nonatomic, getter=isPaused) BOOL paused;
 
 - (IBAction)run:(id)sender;
 - (IBAction)stop:(id)sender;
 
-@property (getter=isPaused, readonly) BOOL paused;
 - (IBAction)pause:(id)sender;
 - (IBAction)step:(id)sender;
 - (IBAction)reset:(id)sender;
 
 @end
 
-//================================================================================
-//	AMWorkflowControllerDelegate protocol
-//================================================================================
+@protocol AMWorkflowControllerDelegate <NSObject>
 
-@interface NSObject(AMWorkflowControllerDelegate)
+@optional
 - (void)workflowControllerWillRun:(AMWorkflowController *)controller;
 - (void)workflowControllerWillStop:(AMWorkflowController *)controller;
 - (void)workflowControllerDidRun:(AMWorkflowController *)controller;
@@ -87,6 +86,7 @@
 - (void)workflowController:(AMWorkflowController *)controller willRunAction:(AMAction *)action;
 - (void)workflowController:(AMWorkflowController *)controller didRunAction:(AMAction *)action;
 - (void)workflowController:(AMWorkflowController *)controller didError:(NSError *)error;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h	2016-07-30 21:39:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h	2017-05-16 18:42:48.000000000 -0400
@@ -14,8 +14,8 @@
 @class AMWorkflowController;
 
 @interface AMWorkflowView : NSView {
-@private
-	AMWorkflowController *_workflowController;
+   @private
+	__weak AMWorkflowController *_workflowController;
 	NSMutableArray *_actionViewControllers;
 	NSArray *_draggedActionViews;
 	NSString *_messageString;
@@ -23,19 +23,19 @@
 	id _variablesEditorController;
 	AM_UNUSED_FOR_ANALYZER id _showWhenRunController;
 	struct __AMWorkflowViewFlags {
-		BOOL ignoreSubviewFrameChanges:1;
-		BOOL editingEnabled:1;
-        NSUInteger reserved:30;
-    } _flags;
+		NSUInteger ignoreSubviewFrameChanges : 1;
+		NSUInteger editingEnabled : 1;
+		NSUInteger reserved : 30;
+	} _flags;
 	NSUInteger _draggingIndex;
 	NSRect _selectionRect;
-	
+
 	id _future[4];
 }
 
-@property (getter=isEditable) BOOL editable;
+@property (getter=isEditable, atomic) BOOL editable;
 
-@property (nullable, strong) AMWorkflowController *workflowController;
+@property (nullable, weak, nonatomic) AMWorkflowController *workflowController;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkspace.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkspace.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkspace.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkspace.h	2017-05-16 18:42:48.000000000 -0400
@@ -0,0 +1,24 @@
+/*	
+    AMWorkspace.h
+    Copyright (C) 2006 Apple Inc. All rights reserved.    
+    
+    Public header file.
+*/
+
+#import <Cocoa/Cocoa.h>
+
+@interface AMWorkspace : NSObject {
+   @private
+	id _reserved;
+	id _reserved2;
+	id _reserved3;
+	NSError *_error;
+	BOOL _didStart;
+	BOOL _finishedRunning;
+}
+
+@property (class, readonly, nonatomic) AMWorkspace *sharedWorkspace;
+
+- (id)runWorkflowAtPath:(NSString *)path withInput:(id)input error:(NSError **)error;
+
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/Automator.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/Automator.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/Automator.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/Automator.apinotes	2017-05-16 18:42:48.000000000 -0400
@@ -0,0 +1,26 @@
+---
+Name: Automator
+Tags:
+- Name: AMErrorCode
+  NSErrorDomain: AMAutomatorErrorDomain
+SwiftVersions:
+- Version: 3
+  Tags:
+  - Name: AMErrorCode
+    EnumKind: none
+    NSErrorDomain: ""
+  Classes:
+  - Name: AMWorkflow
+    Methods:
+    - Selector: "valueForVariableWithName:"
+      MethodKind: Instance
+      NullabilityOfRet: N
+  - Name: AMAppleScriptAction
+    Properties:
+    - Name: script
+      Nullability: N
+  - Name: AMWorkflowController
+    Properties:
+    - Name: delegate
+      Type: id
+      Nullability: O
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/Automator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/Automator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/Automator.h	2016-07-30 21:39:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/Automator.h	2017-05-16 18:42:48.000000000 -0400
@@ -13,3 +13,4 @@
 #import <Automator/AMWorkflowController.h>
 #import <Automator/AMWorkflowView.h>
 #import <Automator/AutomatorErrors.h>
+#import <Automator/AMWorkspace.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h	2016-07-30 21:39:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AutomatorErrors.h	2017-05-16 18:42:48.000000000 -0400
@@ -5,52 +5,52 @@
     Public header file.
 */
 
-#define AMAutomatorErrorDomain			@"com.apple.Automator"
+// Domain for all Automator Errors
+extern NSString *const AMAutomatorErrorDomain;
 
 // NSError keys in userInfo
 
 // AMAction, returns a pointer to the action which caused the error
-#define AMActionErrorKey				@"AMActionErrorKey"
+extern NSString *const AMActionErrorKey;
 
 // NSError codes in AMAutomatorErrorDomain
-enum {
+typedef NS_ENUM(NSInteger, AMErrorCode) {
 
 	// Workflow errors
-	AMWorkflowNewerVersionError							= -100,		// The workflow was saved with a newer version of Automator
-	AMWorkflowPropertyListInvalidError					= -101,		// The workflow's property list is invalid
-	AMWorkflowNewerActionVersionError					= -111,		// A newer version of the action is installed
-	AMWorkflowOlderActionVersionError					= -112,		// An older version of the action is installed
-	
+	AMWorkflowNewerVersionError = -100,			// The workflow was saved with a newer version of Automator
+	AMWorkflowPropertyListInvalidError = -101,  // The workflow's property list is invalid
+	AMWorkflowNewerActionVersionError = -111,   // A newer version of the action is installed
+	AMWorkflowOlderActionVersionError = -112,   // An older version of the action is installed
+
 	// Workflow runtime errors
-	AMUserCanceledError									= -128,		// Same as userCanceledErr in MacErrors.h
-	
+	AMUserCanceledError = -128,  // Same as userCanceledErr in MacErrors.h
+
 	// Action errors
-	AMNoSuchActionError									= -200,		// The action could not be located.
-	AMActionNotLoadableError							= -201,		// The action could not be loaded because its executable is not loadable.
-	AMActionArchitectureMismatchError					= -202,		// The action does not contain a version for the current architecture.
-	AMActionRuntimeMismatchError						= -203,		// The action is not compatible with the current application.
-	AMActionLoadError									= -204,		// The action could not be loaded because it is damaged or missing necessary resources.
-	AMActionLinkError									= -205,		// The action could not be loaded.
-	AMActionApplicationResourceError					= -206,		// The action could not be loaded because the required application is missing
-	AMActionApplicationVersionResourceError				= -207,		// The action could not be loaded because the required application is the wrong version
-	AMActionFileResourceError							= -208,		// The action could not be loaded because the required file is missing or is the wrong version
-	AMActionLicenseResourceError						= -209,		// The action could not be loaded because the required license is missing
-	AMActionRequiredActionResourceError					= -210,		// The action could not be loaded because the required action is missing or has the wrong version
-	AMActionInitializationError							= -211,		// The action could not be instantiated (reason unknown)
-	AMActionExecutionError								= -212,		// The action received an error while executing (reason unknown)
-	AMActionExceptionError								= -213,		// The action received an exception while executing
-	AMActionPropertyListInvalidError					= -214,		// The action's property list is invalid
-	AMActionInsufficientDataError						= -215,		// The action requires input data to run but none was supplied
-	AMActionIsDeprecatedError							= -216,		// The action is deprecated
-    AMActionFailedGatekeeperError                       = -217,     // The action signature doesn't meet Gatekeeper policy
-    AMActionSignatureCorruptError                       = -218,     // The action signature is corrupt
-    AMActionQuarantineError                             = -219,     // The action is quarantined
-    AMActionXProtectError                               = -220,     // The action could not be analyzed by XProtect
-    AMActionMalwareError                                = -221,     // The action has been detected as malware by XProtect
-	
+	AMNoSuchActionError = -200,						 // The action could not be located.
+	AMActionNotLoadableError = -201,				 // The action could not be loaded because its executable is not loadable.
+	AMActionArchitectureMismatchError = -202,		 // The action does not contain a version for the current architecture.
+	AMActionRuntimeMismatchError = -203,			 // The action is not compatible with the current application.
+	AMActionLoadError = -204,						 // The action could not be loaded because it is damaged or missing necessary resources.
+	AMActionLinkError = -205,						 // The action could not be loaded.
+	AMActionApplicationResourceError = -206,		 // The action could not be loaded because the required application is missing
+	AMActionApplicationVersionResourceError = -207,  // The action could not be loaded because the required application is the wrong version
+	AMActionFileResourceError = -208,				 // The action could not be loaded because the required file is missing or is the wrong version
+	AMActionLicenseResourceError = -209,			 // The action could not be loaded because the required license is missing
+	AMActionRequiredActionResourceError = -210,		 // The action could not be loaded because the required action is missing or has the wrong version
+	AMActionInitializationError = -211,				 // The action could not be instantiated (reason unknown)
+	AMActionExecutionError = -212,					 // The action received an error while executing (reason unknown)
+	AMActionExceptionError = -213,					 // The action received an exception while executing
+	AMActionPropertyListInvalidError = -214,		 // The action's property list is invalid
+	AMActionInsufficientDataError = -215,			 // The action requires input data to run but none was supplied
+	AMActionIsDeprecatedError = -216,				 // The action is deprecated
+	AMActionFailedGatekeeperError = -217,			 // The action signature doesn't meet Gatekeeper policy
+	AMActionSignatureCorruptError = -218,			 // The action signature is corrupt
+	AMActionQuarantineError = -219,					 // The action is quarantined
+	AMActionXProtectError = -220,					 // The action could not be analyzed by XProtect
+	AMActionMalwareError = -221,					 // The action has been detected as malware by XProtect
+
 	// Data conversion errors
-	AMConversionNotPossibleError						= -300,		// Conversion not possible
-	AMConversionNoDataError								= -301,		// Conversion returns no data
-	AMConversionFailedError								= -302		// Conversion failed (reason unknown)
+	AMConversionNotPossibleError = -300,  // Conversion not possible
+	AMConversionNoDataError = -301,		  // Conversion returns no data
+	AMConversionFailedError = -302		  // Conversion failed (reason unknown)
 };
-

```