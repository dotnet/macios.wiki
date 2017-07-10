#Automator.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h	2017-06-10 21:06:15.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowController.h	2017-06-24 14:37:59.000000000 -0400
@@ -61,6 +61,8 @@
 
 @property (nullable, strong, nonatomic) AMWorkflow *workflow;
 @property (nullable, strong, nonatomic) IBOutlet AMWorkflowView *workflowView;
+
+// This property was previously "assign" in 10.12. It is now "weak" in 10.13 and above.
 @property (nullable, weak, nonatomic) id<AMWorkflowControllerDelegate> delegate;
 
 @property (readonly, nonatomic) BOOL canRun;
@@ -89,4 +91,17 @@
 
 @end
 
+// The AMWorkflowControllerDelegate protocol was introduced in 10.13, but but we are leaving these here for source compatibility with macOS 10.12 and below.
+@interface NSObject (AMWorkflowControllerDelegate)
+
+- (void)workflowControllerWillRun:(AMWorkflowController *)controller NS_DEPRECATED_MAC(10_4, 10_13, "Use AMWorkflowControllerDelegate protocol.");
+- (void)workflowControllerWillStop:(AMWorkflowController *)controller NS_DEPRECATED_MAC(10_4, 10_13, "Use AMWorkflowControllerDelegate protocol.");
+- (void)workflowControllerDidRun:(AMWorkflowController *)controller NS_DEPRECATED_MAC(10_4, 10_13, "Use AMWorkflowControllerDelegate protocol.");
+- (void)workflowControllerDidStop:(AMWorkflowController *)controller NS_DEPRECATED_MAC(10_4, 10_13, "Use AMWorkflowControllerDelegate protocol.");
+- (void)workflowController:(AMWorkflowController *)controller willRunAction:(AMAction *)action NS_DEPRECATED_MAC(10_4, 10_13, "Use AMWorkflowControllerDelegate protocol.");
+- (void)workflowController:(AMWorkflowController *)controller didRunAction:(AMAction *)action NS_DEPRECATED_MAC(10_4, 10_13, "Use AMWorkflowControllerDelegate protocol.");
+- (void)workflowController:(AMWorkflowController *)controller didError:(NSError *)error NS_DEPRECATED_MAC(10_4, 10_13, "Use AMWorkflowControllerDelegate protocol.");
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h	2017-06-10 21:06:15.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMWorkflowView.h	2017-06-24 14:37:59.000000000 -0400
@@ -35,6 +35,7 @@
 
 @property (getter=isEditable, atomic) BOOL editable;
 
+// This property was labeled "strong" in 10.12, even though it was really implemented as "assign". In 10.3 and above, this is now labeled and correctly implemented as "weak".
 @property (nullable, weak, nonatomic) AMWorkflowController *workflowController;
 
 @end

```