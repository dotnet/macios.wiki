#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/9329

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-07-17 21:41:43.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-07-31 13:11:54.000000000 -0400
@@ -12,6 +12,11 @@
 INTENTS_EXTERN NSString * const INIntentErrorDomain API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0));
 
 typedef NS_ENUM(NSInteger, INIntentErrorCode) {
+    // Handling
+    INIntentErrorHandlingApplicationExitedUnexpectedly = 1312,
+    INIntentErrorHandlingApplicationRequestTimeout = 1314,
+    INIntentErrorHandlingNotSupportedOnPlatform = 1316,
+    
     // Interactions
     INIntentErrorInteractionOperationNotSupported = 1900,
     INIntentErrorDonatingInteraction = 1901,
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	2020-07-17 21:41:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	2020-07-31 13:11:56.000000000 -0400
@@ -17,8 +17,9 @@
     INShortcutAvailabilityOptionSleepMusic = (1UL << 2),
     INShortcutAvailabilityOptionSleepPodcasts = (1UL << 3),
     INShortcutAvailabilityOptionSleepReading = (1UL << 4),
-    INShortcutAvailabilityOptionSleepPrepareForTomorrow = (1UL << 5),
+    INShortcutAvailabilityOptionSleepPrepareForTomorrow API_DEPRECATED("Use INShortcutAvailabilityOptionSleepWrapUpYourDay instead", ios(14.0, 14.0), watchos(7.0, 7.0)) = (1UL << 5),
     INShortcutAvailabilityOptionSleepYogaAndStretching = (1UL << 6),
+    INShortcutAvailabilityOptionSleepWrapUpYourDay = (1UL << 7),
 } API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INShortcutAvailabilityOptions_h

```