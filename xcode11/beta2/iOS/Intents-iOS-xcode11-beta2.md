#Intents.framework

``` diff
diff -ruN /tmp/59035-583/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h
--- /tmp/59035-583/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h	2019-06-17 14:06:57.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h	2019-06-14 04:56:43.000000000 -0400
@@ -13,6 +13,7 @@
     INAddMediaMediaItemUnsupportedReasonUnsupportedMediaType,
     INAddMediaMediaItemUnsupportedReasonExplicitContentSettings,
     INAddMediaMediaItemUnsupportedReasonCellularDataSettings,
+    INAddMediaMediaItemUnsupportedReasonRestrictedContent,
 } API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/59035-583/Intents.framework/Headers/INAddTasksIntent.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h
--- /tmp/59035-583/Intents.framework/Headers/INAddTasksIntent.h	2019-06-17 14:06:57.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h	2019-06-14 04:56:38.000000000 -0400
@@ -11,6 +11,7 @@
 #import <Intents/INTaskPriority.h>
 
 @class INAddTasksTargetTaskListResolutionResult;
+@class INAddTasksTemporalEventTriggerResolutionResult;
 @class INSpatialEventTrigger;
 @class INSpatialEventTriggerResolutionResult;
 @class INSpeakableString;
@@ -109,7 +110,10 @@
                     withCompletion:(void (^)(INSpatialEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSpatialEventTrigger(for:with:));
 
 - (void)resolveTemporalEventTriggerForAddTasks:(INAddTasksIntent *)intent
-                    withCompletion:(void (^)(INTemporalEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTemporalEventTrigger(for:with:));
+                    withCompletion:(void (^)(INTemporalEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTemporalEventTrigger(for:with:)) API_DEPRECATED("resolveTemporalEventTriggerForAddTasks:withCompletion: is deprecated. Use resolveTemporalEventTriggerForAddTasks:completion: instead", ios(11.0, 13.0), watchos(4.0, 6.0));
+
+- (void)resolveTemporalEventTriggerForAddTasks:(INAddTasksIntent *)intent
+                    completion:(void (^)(INAddTasksTemporalEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTemporalEventTrigger(for:with:)) API_AVAILABLE(ios(13.0), watchos(6.0));
 
 - (void)resolvePriorityForAddTasks:(INAddTasksIntent *)intent
                     withCompletion:(void (^)(INTaskPriorityResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePriority(for:with:)) API_AVAILABLE(ios(13.0), watchos(6.0));
diff -ruN /tmp/59035-583/Intents.framework/Headers/INAddTasksTemporalEventTriggerResolutionResult.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksTemporalEventTriggerResolutionResult.h
--- /tmp/59035-583/Intents.framework/Headers/INAddTasksTemporalEventTriggerResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksTemporalEventTriggerResolutionResult.h	2019-06-14 04:56:38.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INAddTasksTemporalEventTriggerResolutionResult.h
+//  Intents
+//
+//  Copyright (c) 2016-2019 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INTemporalEventTriggerResolutionResult.h>
+
+typedef NS_ENUM(NSInteger, INAddTasksTemporalEventTriggerUnsupportedReason) {
+    INAddTasksTemporalEventTriggerUnsupportedReasonTimeInPast = 1,
+    INAddTasksTemporalEventTriggerUnsupportedReasonInvalidRecurrence,
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
+@interface INAddTasksTemporalEventTriggerResolutionResult : INTemporalEventTriggerResolutionResult
+
++ (instancetype)unsupportedForReason:(INAddTasksTemporalEventTriggerUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
+
+- (instancetype)initWithTemporalEventTriggerResolutionResult:(INTemporalEventTriggerResolutionResult *)temporalEventTriggerResolutionResult;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/59035-583/Intents.framework/Headers/INDeleteTasksTaskResolutionResult.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDeleteTasksTaskResolutionResult.h
--- /tmp/59035-583/Intents.framework/Headers/INDeleteTasksTaskResolutionResult.h	2019-06-17 14:06:56.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDeleteTasksTaskResolutionResult.h	2019-06-14 04:56:37.000000000 -0400
@@ -9,6 +9,7 @@
 
 typedef NS_ENUM(NSInteger, INDeleteTasksTaskUnsupportedReason) {
     INDeleteTasksTaskUnsupportedReasonNoTasksFound = 1,
+    INDeleteTasksTaskUnsupportedReasonNoTasksInApp,
 } API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/59035-583/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h
--- /tmp/59035-583/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h	2019-06-17 14:06:57.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h	2019-06-14 04:56:37.000000000 -0400
@@ -13,6 +13,7 @@
     INPlayMediaMediaItemUnsupportedReasonUnsupportedMediaType,
     INPlayMediaMediaItemUnsupportedReasonExplicitContentSettings,
     INPlayMediaMediaItemUnsupportedReasonCellularDataSettings,
+    INPlayMediaMediaItemUnsupportedReasonRestrictedContent,
 } API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/59035-583/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h
--- /tmp/59035-583/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h	2019-06-17 14:06:56.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h	2019-06-14 04:56:42.000000000 -0400
@@ -13,6 +13,7 @@
     INSearchForMediaMediaItemUnsupportedReasonUnsupportedMediaType,
     INSearchForMediaMediaItemUnsupportedReasonExplicitContentSettings,
     INSearchForMediaMediaItemUnsupportedReasonCellularDataSettings,
+    INSearchForMediaMediaItemUnsupportedReasonRestrictedContent,
 } API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/59035-583/Intents.framework/Headers/INSendMessageIntentResponse.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h
--- /tmp/59035-583/Intents.framework/Headers/INSendMessageIntentResponse.h	2019-06-17 14:06:57.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h	2019-06-14 04:56:38.000000000 -0400
@@ -17,8 +17,6 @@
     INSendMessageIntentResponseCodeFailure,
     INSendMessageIntentResponseCodeFailureRequiringAppLaunch,
     INSendMessageIntentResponseCodeFailureMessageServiceNotAvailable,
-    INSendMessageIntentResponseCodeFailureMessageAttachmentError,
-    INSendMessageIntentResponseCodeFailureMessageLocationNotAllowed,
 } API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/59035-583/Intents.framework/Headers/INSetTaskAttributeIntent.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntent.h
--- /tmp/59035-583/Intents.framework/Headers/INSetTaskAttributeIntent.h	2019-06-17 14:06:57.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntent.h	2019-06-08 18:04:59.000000000 -0400
@@ -11,6 +11,7 @@
 #import <Intents/INTaskPriority.h>
 #import <Intents/INTaskStatus.h>
 
+@class INSetTaskAttributeTemporalEventTriggerResolutionResult;
 @class INSpatialEventTrigger;
 @class INSpatialEventTriggerResolutionResult;
 @class INSpeakableString;
@@ -116,7 +117,10 @@
                     withCompletion:(void (^)(INSpatialEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSpatialEventTrigger(for:with:));
 
 - (void)resolveTemporalEventTriggerForSetTaskAttribute:(INSetTaskAttributeIntent *)intent
-                    withCompletion:(void (^)(INTemporalEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTemporalEventTrigger(for:with:));
+                    withCompletion:(void (^)(INTemporalEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTemporalEventTrigger(for:with:)) API_DEPRECATED("resolveTemporalEventTriggerForSetTaskAttribute:withCompletion: is deprecated. Use resolveTemporalEventTriggerForSetTaskAttribute:completion: instead", ios(11.0, 13.0), watchos(4.0, 6.0));
+
+- (void)resolveTemporalEventTriggerForSetTaskAttribute:(INSetTaskAttributeIntent *)intent
+                    completion:(void (^)(INSetTaskAttributeTemporalEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTemporalEventTrigger(for:with:)) API_AVAILABLE(ios(13.0), watchos(6.0));
 
 @end
 
diff -ruN /tmp/59035-583/Intents.framework/Headers/INSetTaskAttributeTemporalEventTriggerResolutionResult.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeTemporalEventTriggerResolutionResult.h
--- /tmp/59035-583/Intents.framework/Headers/INSetTaskAttributeTemporalEventTriggerResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeTemporalEventTriggerResolutionResult.h	2019-06-14 04:56:36.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INSetTaskAttributeTemporalEventTriggerResolutionResult.h
+//  Intents
+//
+//  Copyright (c) 2016-2019 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INTemporalEventTriggerResolutionResult.h>
+
+typedef NS_ENUM(NSInteger, INSetTaskAttributeTemporalEventTriggerUnsupportedReason) {
+    INSetTaskAttributeTemporalEventTriggerUnsupportedReasonTimeInPast = 1,
+    INSetTaskAttributeTemporalEventTriggerUnsupportedReasonInvalidRecurrence,
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
+@interface INSetTaskAttributeTemporalEventTriggerResolutionResult : INTemporalEventTriggerResolutionResult
+
++ (instancetype)unsupportedForReason:(INSetTaskAttributeTemporalEventTriggerUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
+
+- (instancetype)initWithTemporalEventTriggerResolutionResult:(INTemporalEventTriggerResolutionResult *)temporalEventTriggerResolutionResult;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/59035-583/Intents.framework/Headers/INStartCallIntentResponse.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntentResponse.h
--- /tmp/59035-583/Intents.framework/Headers/INStartCallIntentResponse.h	2019-06-17 14:06:56.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntentResponse.h	2019-06-14 04:56:37.000000000 -0400
@@ -19,6 +19,7 @@
     INStartCallIntentResponseCodeFailureAirplaneModeEnabled,
     INStartCallIntentResponseCodeFailureUnableToHandOff,
     INStartCallIntentResponseCodeFailureAppConfigurationRequired,
+    INStartCallIntentResponseCodeFailureCallInProgress,
 } API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/59035-583/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h
--- /tmp/59035-583/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h	2019-06-17 14:06:56.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h	2019-06-14 04:56:40.000000000 -0400
@@ -13,6 +13,7 @@
     INUpdateMediaAffinityMediaItemUnsupportedReasonUnsupportedMediaType,
     INUpdateMediaAffinityMediaItemUnsupportedReasonExplicitContentSettings,
     INUpdateMediaAffinityMediaItemUnsupportedReasonCellularDataSettings,
+    INUpdateMediaAffinityMediaItemUnsupportedReasonRestrictedContent,
 } API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/59035-583/Intents.framework/Headers/Intents.apinotes /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /tmp/59035-583/Intents.framework/Headers/Intents.apinotes	2019-05-29 18:40:52.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2019-06-10 21:52:54.000000000 -0400
@@ -87,6 +87,9 @@
     - Selector: 'resolveTaskTitlesForAddTasks:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveTaskTitles(forAddTasks:with:)'
+    - Selector: 'resolveTemporalEventTriggerForAddTasks:completion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTemporalEventTrigger(forAddTasks:with:)'
     - Selector: 'resolveTemporalEventTriggerForAddTasks:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveTemporalEventTrigger(forAddTasks:with:)'
@@ -1225,6 +1228,9 @@
     - Selector: 'resolveTaskTitleForSetTaskAttribute:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveTaskTitle(forSetTaskAttribute:with:)'
+    - Selector: 'resolveTemporalEventTriggerForSetTaskAttribute:completion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTemporalEventTrigger(forSetTaskAttribute:with:)'
     - Selector: 'resolveTemporalEventTriggerForSetTaskAttribute:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveTemporalEventTrigger(forSetTaskAttribute:with:)'
diff -ruN /tmp/59035-583/Intents.framework/Headers/Intents_Generated.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h
--- /tmp/59035-583/Intents.framework/Headers/Intents_Generated.h	2019-06-17 14:06:57.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2019-06-14 02:39:18.000000000 -0400
@@ -10,6 +10,7 @@
 #import <Intents/INAddMediaMediaDestinationResolutionResult.h>
 #import <Intents/INAddMediaMediaItemResolutionResult.h>
 #import <Intents/INAddTasksTargetTaskListResolutionResult.h>
+#import <Intents/INAddTasksTemporalEventTriggerResolutionResult.h>
 #import <Intents/INAirline.h>
 #import <Intents/INAirport.h>
 #import <Intents/INAirportGate.h>
@@ -110,6 +111,7 @@
 #import <Intents/INSendMessageRecipientResolutionResult.h>
 #import <Intents/INSendPaymentCurrencyAmountResolutionResult.h>
 #import <Intents/INSendPaymentPayeeResolutionResult.h>
+#import <Intents/INSetTaskAttributeTemporalEventTriggerResolutionResult.h>
 #import <Intents/INSnoozeTasksTaskResolutionResult.h>
 #import <Intents/INSortType.h>
 #import <Intents/INSpatialEvent.h>

```