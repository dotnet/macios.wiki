#Intents.framework

``` diff
diff -ruN /tmp/17156-27388/Intents.framework/Headers/Intents.apinotes /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /tmp/17156-27388/Intents.framework/Headers/Intents.apinotes	2019-06-24 04:38:45.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2019-07-06 16:41:25.000000000 -0400
@@ -580,6 +580,14 @@
     - Selector: 'resolveResumePlaybackForPlayMedia:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveResumePlayback(forPlayMedia:with:)'
+  - Name: INPlayMessageSoundIntentHandling
+    Methods:
+    - Selector: 'confirmPlayMessageSound:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(playMessageSound:completion:)'
+    - Selector: 'handlePlayMessageSound:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(playMessageSound:completion:)'
   - Name: INPlayVoicemailIntentHandling
     Methods:
     - Selector: 'confirmPlayVoicemail:completion:'

```