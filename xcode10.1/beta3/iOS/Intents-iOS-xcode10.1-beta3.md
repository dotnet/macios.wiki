#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/4999

``` diff
diff -ruN /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h
--- /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2018-09-28 12:06:15.000000000 -0400
+++ /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2018-10-11 09:33:18.000000000 -0400
@@ -28,6 +28,7 @@
     
     // Requests
     INIntentErrorRequestTimedOut = 3001,
+    INIntentErrorMissingInformation = 3002,
     
     // User Vocabulary Sync
     INIntentErrorInvalidUserVocabularyFileLocation = 4000,
diff -ruN /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2018-09-24 00:29:39.000000000 -0400
+++ /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2018-10-07 17:41:13.000000000 -0400
@@ -1,13 +1,13 @@
 ---
 Classes:
-- Name: INShortcut
-  SwiftName: INShortcutReference
-  SwiftBridge: INShortcut
 - Name: INRequestRideIntent
   Methods:
   - Selector: 'initWithPickupLocation:dropOffLocation:rideOptionName:partySize:paymentMethod:'
     MethodKind: Instance
     SwiftPrivate: true
+- Name: INShortcut
+  SwiftBridge: INShortcut
+  SwiftName: INShortcutReference
 Name: Intents
 SwiftVersions:
 - Version: 3

```