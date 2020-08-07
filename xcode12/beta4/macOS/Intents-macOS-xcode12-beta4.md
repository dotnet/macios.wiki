#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/9329

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h	2020-07-17 06:23:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h	2020-07-30 08:14:24.000000000 -0400
@@ -15,6 +15,7 @@
     INAddMediaMediaItemUnsupportedReasonCellularDataSettings,
     INAddMediaMediaItemUnsupportedReasonRestrictedContent,
     INAddMediaMediaItemUnsupportedReasonServiceUnavailable API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
+    INAddMediaMediaItemUnsupportedReasonRegionRestriction API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
 } API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-07-17 06:23:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-07-30 08:14:20.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h	2020-07-17 06:22:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h	2020-07-31 11:54:29.000000000 -0400
@@ -10,14 +10,17 @@
 #import <Intents/IntentsDefines.h>
 
 // Identifier for INStartAudioCallIntent class.
-INTENTS_EXTERN NSString *const INStartAudioCallIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INStartAudioCallIntentIdentifier API_DEPRECATED("INStartAudioCallIntentIdentifier is deprecated. Please adopt INStartCallIntentIdentifier instead", ios(10.0, 13.0), watchos(3.2, 6.0)) API_UNAVAILABLE(macos, tvos);
 
 // Identifier for INStartVideoCallIntent class.
-INTENTS_EXTERN NSString *const INStartVideoCallIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos, tvos);
+INTENTS_EXTERN NSString *const INStartVideoCallIntentIdentifier API_DEPRECATED("INStartVideoCallIntentIdentifier is deprecated. Please adopt INStartCallIntentIdentifier instead", ios(10.0, 13.0), watchos(3.2, 6.0)) API_UNAVAILABLE(macos, tvos);
 
 // Identifier for INSearchCallHistoryIntent class.
 INTENTS_EXTERN NSString *const INSearchCallHistoryIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
 
+// Identifier for INStartCallIntent class.
+INTENTS_EXTERN NSString *const INStartCallIntentIdentifier API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
+
 // Identifier for INSetAudioSourceInCarIntent class.
 INTENTS_EXTERN NSString *const INSetAudioSourceInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h	2020-07-17 06:22:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h	2020-07-30 08:14:14.000000000 -0400
@@ -15,6 +15,7 @@
     INPlayMediaMediaItemUnsupportedReasonCellularDataSettings,
     INPlayMediaMediaItemUnsupportedReasonRestrictedContent,
     INPlayMediaMediaItemUnsupportedReasonServiceUnavailable API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
+    INPlayMediaMediaItemUnsupportedReasonRegionRestriction API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
 } API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h	2020-07-17 06:23:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h	2020-07-30 08:14:23.000000000 -0400
@@ -15,6 +15,7 @@
     INSearchForMediaMediaItemUnsupportedReasonCellularDataSettings,
     INSearchForMediaMediaItemUnsupportedReasonRestrictedContent,
     INSearchForMediaMediaItemUnsupportedReasonServiceUnavailable API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
+    INSearchForMediaMediaItemUnsupportedReasonRegionRestriction API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
 } API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	2020-07-17 06:23:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	2020-07-30 08:14:22.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h	2020-07-17 06:22:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h	2020-07-30 08:14:19.000000000 -0400
@@ -15,6 +15,7 @@
     INUpdateMediaAffinityMediaItemUnsupportedReasonCellularDataSettings,
     INUpdateMediaAffinityMediaItemUnsupportedReasonRestrictedContent,
     INUpdateMediaAffinityMediaItemUnsupportedReasonServiceUnavailable API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
+    INUpdateMediaAffinityMediaItemUnsupportedReasonRegionRestriction API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
 } API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_BEGIN

```