#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/9521

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h	2020-08-13 07:34:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h	2020-08-21 13:03:49.000000000 -0400
@@ -16,7 +16,7 @@
 
 + (instancetype)placemarkWithLocation:(CLLocation *)location
                                  name:(nullable NSString *)name
-                        postalAddress:(nullable CNPostalAddress *)postalAddress API_AVAILABLE(ios(10.0), watchos(3.2));
+                        postalAddress:(nullable CNPostalAddress *)postalAddress API_AVAILABLE(ios(10.0), watchos(3.2), macos(11.0)) API_UNAVAILABLE(tvos);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h	2020-08-13 07:34:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h	2020-08-21 13:03:33.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @interface INCancelRideIntent : INIntent
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -28,7 +28,7 @@
  */
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @protocol INCancelRideIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	2020-08-13 07:34:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	2020-08-21 13:03:39.000000000 -0400
@@ -14,12 +14,12 @@
     INCancelRideIntentResponseCodeReady,
     INCancelRideIntentResponseCodeSuccess,
     INCancelRideIntentResponseCodeFailure,
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @interface INCancelRideIntentResponse : INIntentResponse
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	2020-08-13 07:34:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	2020-08-21 13:03:49.000000000 -0400
@@ -69,7 +69,7 @@
 @end
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macosx)
+API_UNAVAILABLE(macos, tvos)
 @protocol INGetRideStatusIntentResponseObserver <NSObject>
 
 - (void)getRideStatusResponseDidUpdate:(INGetRideStatusIntentResponse *)response NS_SWIFT_NAME(didUpdate(getRideStatus:));
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-08-13 07:34:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-08-21 13:03:43.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h	2020-08-13 07:34:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h	2020-08-21 13:03:37.000000000 -0400
@@ -11,8 +11,8 @@
 
 @interface INIntentResolutionResult (Custom)
 
-+ (instancetype)unsupportedWithReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0));
-+ (instancetype)confirmationRequiredWithItemToConfirm:(id)itemToConfirm forReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0));
++ (instancetype)unsupportedWithReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0), tvos(14.0));
++ (instancetype)confirmationRequiredWithItemToConfirm:(id)itemToConfirm forReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0), tvos(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h	2020-08-13 07:34:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h	2020-08-21 13:03:38.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @interface INSendRideFeedbackIntent : INIntent
 
 - (id)init NS_UNAVAILABLE;
@@ -31,7 +31,7 @@
  */
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @protocol INSendRideFeedbackIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h	2020-08-13 07:34:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h	2020-08-21 13:03:41.000000000 -0400
@@ -12,12 +12,12 @@
     INSendRideFeedbackIntentResponseCodeReady,
     INSendRideFeedbackIntentResponseCodeSuccess,
     INSendRideFeedbackIntentResponseCodeFailure,
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @interface INSendRideFeedbackIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	2020-08-13 07:34:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	2020-08-21 13:03:45.000000000 -0400
@@ -17,9 +17,8 @@
     INShortcutAvailabilityOptionSleepMusic = (1UL << 2),
     INShortcutAvailabilityOptionSleepPodcasts = (1UL << 3),
     INShortcutAvailabilityOptionSleepReading = (1UL << 4),
-    INShortcutAvailabilityOptionSleepPrepareForTomorrow API_DEPRECATED("Use INShortcutAvailabilityOptionSleepWrapUpYourDay instead", ios(14.0, 14.0), watchos(7.0, 7.0)) = (1UL << 5),
+    INShortcutAvailabilityOptionSleepWrapUpYourDay = (1UL << 5),
     INShortcutAvailabilityOptionSleepYogaAndStretching = (1UL << 6),
-    INShortcutAvailabilityOptionSleepWrapUpYourDay = (1UL << 7),
 } API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INShortcutAvailabilityOptions_h

```