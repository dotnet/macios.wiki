#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/9521

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-08-13 07:54:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-08-21 13:21:48.000000000 -0400
@@ -12,11 +12,7 @@
 INTENTS_EXTERN NSString * const INIntentErrorDomain API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0));
 
 typedef NS_ENUM(NSInteger, INIntentErrorCode) {
-    // Handling
-    INIntentErrorHandlingApplicationExitedUnexpectedly = 1312,
-    INIntentErrorHandlingApplicationRequestTimeout = 1314,
-    INIntentErrorHandlingNotSupportedOnPlatform = 1316,
-    
+
     // Interactions
     INIntentErrorInteractionOperationNotSupported = 1900,
     INIntentErrorDonatingInteraction = 1901,

```