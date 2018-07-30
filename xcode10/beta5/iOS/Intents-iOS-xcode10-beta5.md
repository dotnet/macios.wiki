#Intents.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2018-07-09 00:34:02.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2018-07-25 02:07:17.000000000 -0400
@@ -585,6 +585,17 @@
     - Selector: 'resolveVoiceCommandForRunVoiceCommand:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveVoiceCommand(forRunVoiceCommand:with:)'
+  - Name: INRunWorkflowIntentHandling
+    Methods:
+    - Selector: 'confirmRunWorkflow:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(runWorkflow:completion:)'
+    - Selector: 'handleRunWorkflow:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(runWorkflow:completion:)'
+    - Selector: 'resolveWorkflowForRunWorkflow:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveWorkflow(forRunWorkflow:with:)'
   - Name: INSaveProfileInCarIntentHandling
     Methods:
     - Selector: 'confirmSaveProfileInCar:completion:'

```