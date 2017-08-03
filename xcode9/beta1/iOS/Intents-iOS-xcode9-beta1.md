#Intents.framework
## Alex
``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAccountTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAccountTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAccountTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAccountTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INAccountTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INAccountType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INAccountTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INAccountType. The resolvedValue can be different than the original INAccountType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INAccountType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INAccountType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INActivateCarSignalIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -32,8 +32,7 @@
 @class INActivateCarSignalIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INActivateCarSignalIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INActivateCarSignalIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -44,12 +43,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INActivateCarSignalIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INActivateCarSignalIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  activateCarSignalIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INActivateCarSignalIntentResponse containing the details of the result of having executed the intent
 
  @see  INActivateCarSignalIntentResponse
@@ -61,11 +58,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  activateCarSignalIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INActivateCarSignalIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INActivateCarSignalIntentResponse
@@ -76,11 +72,10 @@
                       completion:(void (^)(INActivateCarSignalIntentResponse *response))completion NS_SWIFT_NAME(confirm(activateCarSignal:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  activateCarSignalIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h	2017-05-20 02:04:50.000000000 -0400
@@ -0,0 +1,107 @@
+//
+//  INAddTasksIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INTaskList;
+@class INTaskListResolutionResult;
+@class INStringResolutionResult;
+@class INSpatialEventTrigger;
+@class INSpatialEventTriggerResolutionResult;
+@class INTemporalEventTrigger;
+@class INTemporalEventTriggerResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INAddTasksIntent : INIntent
+
+- (instancetype)initWithTargetTaskList:(nullable INTaskList *)targetTaskList
+                            taskTitles:(nullable NSArray<NSString *> *)taskTitles
+                   spatialEventTrigger:(nullable INSpatialEventTrigger *)spatialEventTrigger
+                  temporalEventTrigger:(nullable INTemporalEventTrigger *)temporalEventTrigger NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INTaskList *targetTaskList;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *taskTitles;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpatialEventTrigger *spatialEventTrigger;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INTemporalEventTrigger *temporalEventTrigger;
+
+@end
+
+@class INAddTasksIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INAddTasksIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INAddTasksIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INAddTasksIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INAddTasksIntentResponse containing the details of the result of having executed the intent
+
+ @see  INAddTasksIntentResponse
+ */
+
+- (void)handleAddTasks:(INAddTasksIntent *)intent
+            completion:(void (^)(INAddTasksIntentResponse *response))completion NS_SWIFT_NAME(handle(addTasks:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INAddTasksIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INAddTasksIntentResponse
+
+ */
+
+- (void)confirmAddTasks:(INAddTasksIntent *)intent
+             completion:(void (^)(INAddTasksIntentResponse *response))completion NS_SWIFT_NAME(confirm(addTasks:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveTargetTaskListForAddTasks:(INAddTasksIntent *)intent
+                          withCompletion:(void (^)(INTaskListResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTargetTaskList(forAddTasks:with:));
+
+- (void)resolveTaskTitlesForAddTasks:(INAddTasksIntent *)intent
+                      withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveTaskTitles(forAddTasks:with:));
+
+- (void)resolveSpatialEventTriggerForAddTasks:(INAddTasksIntent *)intent
+                               withCompletion:(void (^)(INSpatialEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSpatialEventTrigger(forAddTasks:with:));
+
+- (void)resolveTemporalEventTriggerForAddTasks:(INAddTasksIntent *)intent
+                                withCompletion:(void (^)(INTemporalEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTemporalEventTrigger(forAddTasks:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,42 @@
+//
+//  INAddTasksIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INTaskList;
+@class INTask;
+
+typedef NS_ENUM(NSInteger, INAddTasksIntentResponseCode) {
+    INAddTasksIntentResponseCodeUnspecified = 0,
+    INAddTasksIntentResponseCodeReady,
+    INAddTasksIntentResponseCodeInProgress,
+    INAddTasksIntentResponseCodeSuccess,
+    INAddTasksIntentResponseCodeFailure,
+    INAddTasksIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INAddTasksIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INAddTasksIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INAddTasksIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INTaskList *modifiedTaskList;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INTask *> *addedTasks;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAmountType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAmountType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAmountType.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAmountType.h	2017-05-20 02:24:24.000000000 -0400
@@ -16,6 +16,8 @@
     INAmountTypeMinimumDue,
     INAmountTypeAmountDue,
     INAmountTypeCurrentBalance,
+    INAmountTypeMaximumTransferAmount API_AVAILABLE(ios(11.0), watchos(4.0)),
+    INAmountTypeMinimumTransferAmount API_AVAILABLE(ios(11.0), watchos(4.0)),
 } API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 #endif // INAmountType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAppendToNoteIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAppendToNoteIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAppendToNoteIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAppendToNoteIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,92 @@
+//
+//  INAppendToNoteIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INNote;
+@class INNoteResolutionResult;
+@class INNoteContent;
+@class INNoteContentResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INAppendToNoteIntent : INIntent
+
+- (instancetype)initWithTargetNote:(nullable INNote *)targetNote
+                           content:(nullable INNoteContent *)content NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INNote *targetNote;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INNoteContent *content;
+
+@end
+
+@class INAppendToNoteIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INAppendToNoteIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INAppendToNoteIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INAppendToNoteIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INAppendToNoteIntentResponse containing the details of the result of having executed the intent
+
+ @see  INAppendToNoteIntentResponse
+ */
+
+- (void)handleAppendToNote:(INAppendToNoteIntent *)intent
+                completion:(void (^)(INAppendToNoteIntentResponse *response))completion NS_SWIFT_NAME(handle(appendToNote:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INAppendToNoteIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INAppendToNoteIntentResponse
+
+ */
+
+- (void)confirmAppendToNote:(INAppendToNoteIntent *)intent
+                 completion:(void (^)(INAppendToNoteIntentResponse *response))completion NS_SWIFT_NAME(confirm(appendToNote:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveTargetNoteForAppendToNote:(INAppendToNoteIntent *)intent
+                          withCompletion:(void (^)(INNoteResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTargetNote(forAppendToNote:with:));
+
+- (void)resolveContentForAppendToNote:(INAppendToNoteIntent *)intent
+                       withCompletion:(void (^)(INNoteContentResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveContent(forAppendToNote:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAppendToNoteIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAppendToNoteIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAppendToNoteIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAppendToNoteIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,40 @@
+//
+//  INAppendToNoteIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INNote;
+
+typedef NS_ENUM(NSInteger, INAppendToNoteIntentResponseCode) {
+    INAppendToNoteIntentResponseCodeUnspecified = 0,
+    INAppendToNoteIntentResponseCodeReady,
+    INAppendToNoteIntentResponseCodeInProgress,
+    INAppendToNoteIntentResponseCodeSuccess,
+    INAppendToNoteIntentResponseCodeFailure,
+    INAppendToNoteIntentResponseCodeFailureRequiringAppLaunch,
+    INAppendToNoteIntentResponseCodeFailureCannotUpdatePasswordProtectedNote,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INAppendToNoteIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INAppendToNoteIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INAppendToNoteIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INNote *note;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceAmount.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceAmount.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceAmount.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceAmount.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  INBalanceAmount.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INBalanceType.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx)
+@interface INBalanceAmount : NSObject <NSCopying, NSSecureCoding>
+
+- (id)init NS_UNAVAILABLE;
+
+- (nullable instancetype)initWithAmount:(NSDecimalNumber *)amount
+                            balanceType:(INBalanceType)balanceType NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)initWithAmount:(NSDecimalNumber *)amount
+                           currencyCode:(NSString *)currencyCode NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDecimalNumber *amount;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INBalanceType balanceType;
+
+// The ISO 4217 currency code that applies to the monetary amount.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *currencyCode;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceType.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  INBalanceType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INBalanceType_h
+#define INBalanceType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INBalanceType) {
+    INBalanceTypeUnknown = 0,
+    INBalanceTypeMoney,
+    INBalanceTypePoints,
+    INBalanceTypeMiles,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INBalanceType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INBalanceTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INBalanceType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INBalanceTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INBalanceType. The resolvedValue can be different than the original INBalanceType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INBalanceType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INBalanceType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h	2017-02-17 18:28:34.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h	2017-05-25 05:45:58.000000000 -0400
@@ -25,6 +25,14 @@
 API_UNAVAILABLE(macosx, watchos)
 @interface INBookRestaurantReservationIntent : INIntent <NSCopying>
 
+- (instancetype)initWithRestaurant:(INRestaurant *)restaurant
+             bookingDateComponents:(NSDateComponents *)bookingDateComponents
+                         partySize:(NSUInteger)partySize
+                 bookingIdentifier:(nullable NSString *)bookingIdentifier
+                             guest:(nullable INRestaurantGuest *)guest
+                     selectedOffer:(nullable INRestaurantOffer *)selectedOffer
+   guestProvidedSpecialRequestText:(nullable NSString *)guestProvidedSpecialRequestText API_AVAILABLE(ios(11.0));
+
 @property (copy, NS_NONATOMIC_IOSONLY) INRestaurant *restaurant;
 @property (copy, NS_NONATOMIC_IOSONLY) NSDateComponents *bookingDateComponents;
 @property (NS_NONATOMIC_IOSONLY) NSUInteger partySize;
@@ -42,12 +50,10 @@
 @protocol INBookRestaurantReservationIntentHandling <NSObject>
 
 /*!
- @brief handling method
- 
- @abstract Execute the task represented by the INBookRestaurantReservationIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INBookRestaurantReservationIntent that's passed in
  @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
  
- @param  bookingIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block to invoke with the response to handling the intent.
  
  @see  INBookRestaurantReservationIntentResponse
@@ -59,11 +65,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
  
- @param  bookingIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INBookRestaurantReservationIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
  
  @see INEndWorkoutIntentResponse
@@ -73,11 +78,10 @@
 - (void)confirmBookRestaurantReservation:(INBookRestaurantReservationIntent *)intent completion:(void (^)(INBookRestaurantReservationIntentResponse *response))completion  NS_SWIFT_NAME(confirm(bookRestaurantReservation:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion These methods are called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
  
- @param  bookingIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
  
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapability.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapability.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapability.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapability.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  INCallCapability.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCallCapability_h
+#define INCallCapability_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INCallCapability) {
+    INCallCapabilityUnknown = 0,
+    INCallCapabilityAudioCall,
+    INCallCapabilityVideoCall,
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
+
+#endif // INCallCapability_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapabilityOptions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapabilityOptions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapabilityOptions.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallCapabilityOptions.h	2017-05-20 02:24:24.000000000 -0400
@@ -14,6 +14,6 @@
 typedef NS_OPTIONS(NSUInteger, INCallCapabilityOptions) {
     INCallCapabilityOptionAudioCall = (1UL << 0),
     INCallCapabilityOptionVideoCall = (1UL << 1),
-} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 #endif // INCallCapabilityOptions_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationType.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  INCallDestinationType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCallDestinationType_h
+#define INCallDestinationType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INCallDestinationType) {
+    INCallDestinationTypeUnknown = 0,
+    INCallDestinationTypeNormalDestination,
+    INCallDestinationTypeEmergencyDestination,
+    INCallDestinationTypeVoicemailDestination,
+    INCallDestinationTypeRedialDestination,
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
+
+#endif // INCallDestinationType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  INCallDestinationTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCallDestinationType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
+@interface INCallDestinationTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCallDestinationType. The resolvedValue can be different than the original INCallDestinationType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INCallDestinationType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INCallDestinationType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,46 @@
+//
+//  INCallRecord.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INCallRecordType.h>
+#import <Intents/INCallCapability.h>
+
+@class INPerson;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INCallRecord : NSObject <NSCopying, NSSecureCoding>
+
+- (id)init NS_UNAVAILABLE;
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                       dateCreated:(nullable NSDate *)dateCreated
+                            caller:(nullable INPerson *)caller
+                    callRecordType:(INCallRecordType)callRecordType
+                    callCapability:(INCallCapability)callCapability
+                      callDuration:(nullable NSNumber *)callDuration
+                            unseen:(nullable NSNumber *)unseen NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *identifier;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *dateCreated;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *caller;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INCallRecordType callRecordType;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INCallCapability callCapability;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *callDuration NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *unseen NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordType.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordType.h	2017-05-20 02:24:24.000000000 -0400
@@ -16,6 +16,9 @@
     INCallRecordTypeOutgoing,
     INCallRecordTypeMissed,
     INCallRecordTypeReceived,
-} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+    INCallRecordTypeLatest API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)),
+    INCallRecordTypeUnseen API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)),
+    INCallRecordTypeVoicemail API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)),
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 #endif // INCallRecordType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptions.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  INCallRecordTypeOptions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INCallRecordTypeOptions_h
+#define INCallRecordTypeOptions_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_OPTIONS(NSUInteger, INCallRecordTypeOptions) {
+    INCallRecordTypeOptionOutgoing = (1UL << 0),
+    INCallRecordTypeOptionMissed = (1UL << 1),
+    INCallRecordTypeOptionReceived = (1UL << 2),
+    INCallRecordTypeOptionLatest = (1UL << 3),
+    INCallRecordTypeOptionUnseen = (1UL << 4),
+    INCallRecordTypeOptionVoicemail = (1UL << 5),
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
+
+#endif // INCallRecordTypeOptions_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptionsResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptionsResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptionsResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptionsResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  INCallRecordTypeOptionsResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INCallRecordTypeOptions.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
+@interface INCallRecordTypeOptionsResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCallRecordTypeOptions. The resolvedValue can be different than the original INCallRecordTypeOptions. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INCallRecordTypeOptions)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INCallRecordTypeOptions)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeResolutionResult.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INCallRecordTypeResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCallRecordType. The resolvedValue can be different than the original INCallRecordType. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,67 @@
+//
+//  INCancelRideIntent.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macos)
+@interface INCancelRideIntent : INIntent
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithRideIdentifier:(NSString *)rideIdentifier NS_DESIGNATED_INITIALIZER;
+// Specifies the identifier of the ride to cancel.
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *rideIdentifier;
+
+@end
+
+@class INCancelRideIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INCancelRideIntent. By implementing this protocol, a class can provide logic for confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to confirm and handle the intent. The handling method is always called last, after confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macos)
+@protocol INCancelRideIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INCancelRideIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+ 
+ @param  intent The input intent
+ @param  completion The response handling block takes a INCancelRideIntentResponse containing the details of the result of having executed the intent
+ 
+ @see  INCancelRideIntentResponse
+ */
+
+- (void)handleCancelRide:(INCancelRideIntent *)intent
+              completion:(void (^)(INCancelRideIntentResponse *response))completion NS_SWIFT_NAME(handle(cancelRide:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system may not use the cancel ride intent.
+ 
+ @param  intent The input intent
+ @param  completion The response block contains an INCancelRideIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+ 
+ @see INCancelRideIntentResponse
+ 
+ */
+
+- (void)confirmCancelRide:(INCancelRideIntent *)intent
+               completion:(void (^)(INCancelRideIntentResponse *response))completion NS_SWIFT_NAME(confirm(cancelRide:completion:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,38 @@
+//
+//  INCancelRideIntentResponse.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INCurrencyAmount;
+
+typedef NS_ENUM(NSInteger, INCancelRideIntentResponseCode) {
+    INCancelRideIntentResponseCodeUnspecified = 0,
+    INCancelRideIntentResponseCodeReady,
+    INCancelRideIntentResponseCodeSuccess,
+    INCancelRideIntentResponseCodeFailure,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macos);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macos)
+@interface INCancelRideIntentResponse : INIntentResponse
+
+- (instancetype)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INCancelRideIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INCancelRideIntentResponseCode code;
+@property (readwrite, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *cancellationFee; // Used during confirmation to warn the user about any cancellation fees
+@property (readwrite, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *cancellationFeeThreshold; // The time after which canceling the ride will incur the cancellation fee
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -27,8 +27,7 @@
 @class INCancelWorkoutIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INCancelWorkoutIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INCancelWorkoutIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -39,12 +38,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INCancelWorkoutIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INCancelWorkoutIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  cancelWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INCancelWorkoutIntentResponse containing the details of the result of having executed the intent
 
  @see  INCancelWorkoutIntentResponse
@@ -56,11 +53,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  cancelWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INCancelWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INCancelWorkoutIntentResponse
@@ -71,11 +67,10 @@
                   completion:(void (^)(INCancelWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(cancelWorkout:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  cancelWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -10,10 +10,12 @@
 typedef NS_ENUM(NSInteger, INCancelWorkoutIntentResponseCode) {
     INCancelWorkoutIntentResponseCodeUnspecified = 0,
     INCancelWorkoutIntentResponseCodeReady,
-    INCancelWorkoutIntentResponseCodeContinueInApp,
+    INCancelWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INCancelWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INCancelWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INCancelWorkoutIntentResponseCodeFailure,
     INCancelWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INCancelWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+    INCancelWorkoutIntentResponseCodeSuccess NS_EXTENSION_UNAVAILABLE("INCancelWorkoutIntentResponseCodeSuccess is not available to extensions. This can only be returned from the app.") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
+    INCancelWorkoutIntentResponseCodeHandleInApp API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
 } API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationModeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationModeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationModeResolutionResult.h	2016-10-29 03:43:43.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAirCirculationModeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macosx)
+API_UNAVAILABLE(watchos, macosx)
 @interface INCarAirCirculationModeResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCarAirCirculationMode. The resolvedValue can be different than the original INCarAirCirculationMode. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSourceResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSourceResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSourceResolutionResult.h	2016-10-29 03:43:43.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarAudioSourceResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macosx)
+API_UNAVAILABLE(watchos, macosx)
 @interface INCarAudioSourceResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCarAudioSource. The resolvedValue can be different than the original INCarAudioSource. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefrosterResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefrosterResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefrosterResolutionResult.h	2016-10-29 03:43:43.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarDefrosterResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macosx)
+API_UNAVAILABLE(watchos, macosx)
 @interface INCarDefrosterResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCarDefroster. The resolvedValue can be different than the original INCarDefroster. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeatResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeatResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeatResolutionResult.h	2016-10-29 03:43:42.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarSeatResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macosx)
+API_UNAVAILABLE(watchos, macosx)
 @interface INCarSeatResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCarSeat. The resolvedValue can be different than the original INCarSeat. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -0,0 +1,99 @@
+//
+//  INCreateNoteIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INStringResolutionResult;
+@class INNoteContent;
+@class INNoteContentResolutionResult;
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INCreateNoteIntent : INIntent
+
+- (instancetype)initWithTitle:(nullable NSString *)title
+                      content:(nullable INNoteContent *)content
+                    groupName:(nullable INSpeakableString *)groupName NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *title;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INNoteContent *content;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *groupName;
+
+@end
+
+@class INCreateNoteIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INCreateNoteIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INCreateNoteIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INCreateNoteIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INCreateNoteIntentResponse containing the details of the result of having executed the intent
+
+ @see  INCreateNoteIntentResponse
+ */
+
+- (void)handleCreateNote:(INCreateNoteIntent *)intent
+              completion:(void (^)(INCreateNoteIntentResponse *response))completion NS_SWIFT_NAME(handle(createNote:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INCreateNoteIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INCreateNoteIntentResponse
+
+ */
+
+- (void)confirmCreateNote:(INCreateNoteIntent *)intent
+               completion:(void (^)(INCreateNoteIntentResponse *response))completion NS_SWIFT_NAME(confirm(createNote:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveTitleForCreateNote:(INCreateNoteIntent *)intent
+                   withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTitle(forCreateNote:with:));
+
+- (void)resolveContentForCreateNote:(INCreateNoteIntent *)intent
+                     withCompletion:(void (^)(INNoteContentResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveContent(forCreateNote:with:));
+
+- (void)resolveGroupNameForCreateNote:(INCreateNoteIntent *)intent
+                       withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGroupName(forCreateNote:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  INCreateNoteIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INNote;
+
+typedef NS_ENUM(NSInteger, INCreateNoteIntentResponseCode) {
+    INCreateNoteIntentResponseCodeUnspecified = 0,
+    INCreateNoteIntentResponseCodeReady,
+    INCreateNoteIntentResponseCodeInProgress,
+    INCreateNoteIntentResponseCodeSuccess,
+    INCreateNoteIntentResponseCodeFailure,
+    INCreateNoteIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INCreateNoteIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INCreateNoteIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INCreateNoteIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INNote *createdNote;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,97 @@
+//
+//  INCreateTaskListIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INStringResolutionResult;
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INCreateTaskListIntent : INIntent
+
+- (instancetype)initWithTitle:(nullable NSString *)title
+                   taskTitles:(nullable NSArray<NSString *> *)taskTitles
+                    groupName:(nullable INSpeakableString *)groupName NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *title;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *taskTitles;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *groupName;
+
+@end
+
+@class INCreateTaskListIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INCreateTaskListIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INCreateTaskListIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INCreateTaskListIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INCreateTaskListIntentResponse containing the details of the result of having executed the intent
+
+ @see  INCreateTaskListIntentResponse
+ */
+
+- (void)handleCreateTaskList:(INCreateTaskListIntent *)intent
+                  completion:(void (^)(INCreateTaskListIntentResponse *response))completion NS_SWIFT_NAME(handle(createTaskList:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INCreateTaskListIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INCreateTaskListIntentResponse
+
+ */
+
+- (void)confirmCreateTaskList:(INCreateTaskListIntent *)intent
+                   completion:(void (^)(INCreateTaskListIntentResponse *response))completion NS_SWIFT_NAME(confirm(createTaskList:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveTitleForCreateTaskList:(INCreateTaskListIntent *)intent
+                       withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTitle(forCreateTaskList:with:));
+
+- (void)resolveTaskTitlesForCreateTaskList:(INCreateTaskListIntent *)intent
+                            withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveTaskTitles(forCreateTaskList:with:));
+
+- (void)resolveGroupNameForCreateTaskList:(INCreateTaskListIntent *)intent
+                           withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGroupName(forCreateTaskList:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  INCreateTaskListIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INTaskList;
+
+typedef NS_ENUM(NSInteger, INCreateTaskListIntentResponseCode) {
+    INCreateTaskListIntentResponseCodeUnspecified = 0,
+    INCreateTaskListIntentResponseCodeReady,
+    INCreateTaskListIntentResponseCodeInProgress,
+    INCreateTaskListIntentResponseCodeSuccess,
+    INCreateTaskListIntentResponseCodeFailure,
+    INCreateTaskListIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INCreateTaskListIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INCreateTaskListIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INCreateTaskListIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INTaskList *createdTaskList;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h	2017-05-20 02:24:24.000000000 -0400
@@ -7,6 +7,8 @@
 
 #import <Foundation/Foundation.h>
 
+@class INRecurrenceRule;
+
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
@@ -15,12 +17,18 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 - (instancetype)initWithStartDateComponents:(nullable NSDateComponents *)startDateComponents
-                          endDateComponents:(nullable NSDateComponents *)endDateComponents NS_DESIGNATED_INITIALIZER;
+                          endDateComponents:(nullable NSDateComponents *)endDateComponents;
+
+- (instancetype)initWithStartDateComponents:(nullable NSDateComponents *)startDateComponents
+                          endDateComponents:(nullable NSDateComponents *)endDateComponents
+                             recurrenceRule:(nullable INRecurrenceRule *)recurrenceRule NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *startDateComponents;
 
 @property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *endDateComponents;
 
+@property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) INRecurrenceRule *recurrenceRule API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchType.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  INDateSearchType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INDateSearchType_h
+#define INDateSearchType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INDateSearchType) {
+    INDateSearchTypeUnknown = 0,
+    INDateSearchTypeByDueDate,
+    INDateSearchTypeByModifiedDate,
+    INDateSearchTypeByCreatedDate,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INDateSearchType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INDateSearchTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INDateSearchType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INDateSearchTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INDateSearchType. The resolvedValue can be different than the original INDateSearchType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INDateSearchType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INDateSearchType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h	2017-05-25 05:45:58.000000000 -0400
@@ -8,14 +8,26 @@
 #import <Intents/INIntents.h>
 
 #if !TARGET_OS_WATCH
+#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 110000
+API_AVAILABLE(macosx(10.13), ios(11.0))
+@protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INStartVideoCallIntentHandling, INSearchCallHistoryIntentHandling>
+@end
+#else
 API_AVAILABLE(macosx(10.12), ios(10.0))
 @protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INStartVideoCallIntentHandling, INSearchCallHistoryIntentHandling>
 @end
+#endif
+#else
+#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 110000
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INSearchCallHistoryIntentHandling>
+@end
 #else
 API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
 @protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INSearchCallHistoryIntentHandling>
 @end
 #endif
+#endif
 
 API_AVAILABLE(ios(10.3), watchos(3.2))
 API_UNAVAILABLE(macosx)
@@ -38,16 +50,35 @@
 @end
 
 #if !TARGET_OS_WATCH
+#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 110000
+API_AVAILABLE(macosx(10.13), ios(11.0))
+@protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling, INSetMessageAttributeIntentHandling>
+@end
+#else
 API_AVAILABLE(macosx(10.12), ios(10.0))
 @protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling, INSetMessageAttributeIntentHandling>
 @end
+#endif
+#else
+#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 110000
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling>
+@end
 #else
 API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
 @protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling>
 @end
 #endif
+#endif
+
+#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 110000
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INPaymentsDomainHandling <INSendPaymentIntentHandling, INRequestPaymentIntentHandling, INPayBillIntentHandling, INSearchForBillsIntentHandling, INSearchForAccountsIntentHandling, INTransferMoneyIntentHandling>
+@end
 
-#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 100300
+#elif __IPHONE_OS_VERSION_MAX_ALLOWED >= 100300
 
 API_AVAILABLE(ios(10.3), watchos(3.2))
 API_UNAVAILABLE(macosx)
@@ -70,5 +101,15 @@
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
 API_UNAVAILABLE(macosx)
-@protocol INRidesharingDomainHandling <INListRideOptionsIntentHandling, INRequestRideIntentHandling, INGetRideStatusIntentHandling>
+@protocol INRidesharingDomainHandling <INListRideOptionsIntentHandling, INRequestRideIntentHandling, INGetRideStatusIntentHandling, INCancelRideIntentHandling, INSendRideFeedbackIntentHandling>
+@end
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INNotebookDomainHandling <INCreateNoteIntentHandling, INAppendToNoteIntentHandling, INAddTasksIntentHandling, INCreateTaskListIntentHandling, INSetTaskAttributeIntentHandling, INSearchForNotebookItemsIntentHandling>
+@end
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INVisualCodeDomainHandling <INGetVisualCodeIntentHandling>
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -27,8 +27,7 @@
 @class INEndWorkoutIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INEndWorkoutIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INEndWorkoutIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -39,12 +38,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INEndWorkoutIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INEndWorkoutIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  endWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INEndWorkoutIntentResponse containing the details of the result of having executed the intent
 
  @see  INEndWorkoutIntentResponse
@@ -56,11 +53,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  endWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INEndWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INEndWorkoutIntentResponse
@@ -71,11 +67,10 @@
                completion:(void (^)(INEndWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(endWorkout:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  endWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -10,10 +10,12 @@
 typedef NS_ENUM(NSInteger, INEndWorkoutIntentResponseCode) {
     INEndWorkoutIntentResponseCodeUnspecified = 0,
     INEndWorkoutIntentResponseCodeReady,
-    INEndWorkoutIntentResponseCodeContinueInApp,
+    INEndWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INEndWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INEndWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INEndWorkoutIntentResponseCodeFailure,
     INEndWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INEndWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+    INEndWorkoutIntentResponseCodeSuccess NS_EXTENSION_UNAVAILABLE("INEndWorkoutIntentResponseCodeSuccess is not available to extensions. This can only be returned from the app.") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
+    INEndWorkoutIntentResponseCodeHandleInApp API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
 } API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -19,6 +19,8 @@
 API_UNAVAILABLE(macosx, watchos)
 @interface INGetAvailableRestaurantReservationBookingDefaultsIntent : INIntent
 
+- (instancetype)initWithRestaurant:(nullable INRestaurant *)restaurant API_AVAILABLE(ios(11.0));
+
 @property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurant *restaurant; // an optional restaurant that the extension may or may not use to tailor reservation defaults
 
 @end
@@ -30,12 +32,10 @@
 @protocol INGetAvailableRestaurantReservationBookingDefaultsIntentHandling <NSObject>
 
 /*!
- @brief handling method
- 
- @abstract Execute the task represented by the INGetAvailableRestaurantReservationBookingDefaultsIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INGetAvailableRestaurantReservationBookingDefaultsIntent that's passed in
  @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
  
- @param  bookingDefaultsIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block to invoke with the response to handling the intent.
  
  @see  INGetAvailableRestaurantReservationBookingDefaultsIntentResponse
@@ -47,11 +47,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
  
- @param  bookingDefaultsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INGetAvailableRestaurantReservationBookingDefaultsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
  
  @see INGetAvailableRestaurantReservationBookingDefaultsIntentResponse
@@ -61,11 +60,10 @@
 - (void)confirmGetAvailableRestaurantReservationBookingDefaults:(INGetAvailableRestaurantReservationBookingDefaultsIntent *)intent completion:(void (^)(INGetAvailableRestaurantReservationBookingDefaultsIntentResponse *response))completion NS_SWIFT_NAME(confirm(getAvailableRestaurantReservationBookingDefaults:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion These methods are called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
  
- @param  bookingDefaultsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
  
  @see INGetAvailableRestaurantReservationBookingDefaultsIntentResponse
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h	2017-02-17 19:59:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -21,6 +21,13 @@
 API_UNAVAILABLE(macosx, watchos)
 @interface INGetAvailableRestaurantReservationBookingsIntent : INIntent <NSCopying>
 
+- (instancetype)initWithRestaurant:(INRestaurant *)restaurant
+                         partySize:(NSUInteger)partySize
+    preferredBookingDateComponents:(nullable NSDateComponents *)preferredBookingDateComponents
+            maximumNumberOfResults:(nullable NSNumber *)maximumNumberOfResults
+     earliestBookingDateForResults:(nullable NSDate *)earliestBookingDateForResults
+       latestBookingDateForResults:(nullable NSDate *)latestBookingDateForResults API_AVAILABLE(ios(11.0));
+
 @property (copy, NS_NONATOMIC_IOSONLY) INRestaurant *restaurant;
 @property (NS_NONATOMIC_IOSONLY) NSUInteger partySize;
 
@@ -40,12 +47,10 @@
 @protocol INGetAvailableRestaurantReservationBookingsIntentHandling <NSObject>
 
 /*!
- @brief handling method
- 
- @abstract Execute the task represented by the INGetAvailableRestaurantReservationBookingsIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INGetAvailableRestaurantReservationBookingsIntent that's passed in
  @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
  
- @param  showBookingsIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block to invoke with the response to handling the intent.
  
  @see  INGetAvailableRestaurantReservationBookingsIntentResponse
@@ -57,11 +62,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
  
- @param  bookingDefaultsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INGetAvailableRestaurantReservationBookingDefaultsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
  
  @see INGetAvailableRestaurantReservationBookingsIntentResponse
@@ -71,11 +75,10 @@
 - (void)confirmGetAvailableRestaurantReservationBookings:(INGetAvailableRestaurantReservationBookingsIntent *)intent completion:(void (^)(INGetAvailableRestaurantReservationBookingsIntentResponse *response))completion NS_SWIFT_NAME(confirm(getAvailableRestaurantReservationBookings:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion These methods are called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
  
- @param  bookingDefaultsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
  
  @see INGetAvailableRestaurantReservationBookingsIntentResponse
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntent.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarLockStatusIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -26,8 +26,7 @@
 @class INGetCarLockStatusIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INGetCarLockStatusIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INGetCarLockStatusIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -38,12 +37,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INGetCarLockStatusIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INGetCarLockStatusIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  getCarLockStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INGetCarLockStatusIntentResponse containing the details of the result of having executed the intent
 
  @see  INGetCarLockStatusIntentResponse
@@ -55,11 +52,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  getCarLockStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INGetCarLockStatusIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INGetCarLockStatusIntentResponse
@@ -70,11 +66,10 @@
                      completion:(void (^)(INGetCarLockStatusIntentResponse *response))completion NS_SWIFT_NAME(confirm(getCarLockStatus:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  getCarLockStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -26,8 +26,7 @@
 @class INGetCarPowerLevelStatusIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INGetCarPowerLevelStatusIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INGetCarPowerLevelStatusIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -38,12 +37,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INGetCarPowerLevelStatusIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INGetCarPowerLevelStatusIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  getCarPowerLevelStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INGetCarPowerLevelStatusIntentResponse containing the details of the result of having executed the intent
 
  @see  INGetCarPowerLevelStatusIntentResponse
@@ -55,11 +52,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  getCarPowerLevelStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INGetCarPowerLevelStatusIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INGetCarPowerLevelStatusIntentResponse
@@ -70,11 +66,10 @@
                            completion:(void (^)(INGetCarPowerLevelStatusIntentResponse *response))completion NS_SWIFT_NAME(confirm(getCarPowerLevelStatus:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  getCarPowerLevelStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -26,12 +26,10 @@
 @protocol INGetRestaurantGuestIntentHandling <NSObject>
 
 /*!
- @brief handling method
- 
- @abstract Execute the task represented by the INGetRestaurantGuestIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INGetRestaurantGuestIntent that's passed in
  @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
  
- @param  guestIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block to invoke with the response to handling the intent.
  
  @see  INGetRestaurantGuestIntentResponse
@@ -42,8 +40,7 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
  
  @param  guestIntent The input intent
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -23,8 +23,7 @@
 @protocol INGetRideStatusIntentResponseObserver;
 
 /*!
- @brief Protocol to declare support for handling an INGetRideStatusIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INGetRideStatusIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -35,12 +34,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INGetRideStatusIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INGetRideStatusIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  getRideStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INGetRideStatusIntentResponse containing the details of the result of having executed the intent
 
  @see  INGetRideStatusIntentResponse
@@ -57,11 +54,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  getRideStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INGetRideStatusIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INGetRideStatusIntentResponse
@@ -72,11 +68,10 @@
                   completion:(void (^)(INGetRideStatusIntentResponse *response))completion NS_SWIFT_NAME(confirm(getRideStatus:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  getRideStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntentResponse.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,7 +12,7 @@
 typedef NS_ENUM(NSInteger, INGetRideStatusIntentResponseCode) {
     INGetRideStatusIntentResponseCodeUnspecified = 0,
     INGetRideStatusIntentResponseCodeReady,
-    INGetRideStatusIntentResponseCodeInProgress,
+    INGetRideStatusIntentResponseCodeInProgress API_DEPRECATED("INGetRideStatusIntentResponseCodeInProgress is deprecated.", ios(10.0, 11.0), watchos(3.2, 4.0)),
     INGetRideStatusIntentResponseCodeSuccess,
     INGetRideStatusIntentResponseCodeFailure,
     INGetRideStatusIntentResponseCodeFailureRequiringAppLaunch,
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h	2017-05-25 05:45:58.000000000 -0400
@@ -19,6 +19,11 @@
 API_UNAVAILABLE(macosx, watchos)
 @interface INGetUserCurrentRestaurantReservationBookingsIntent : INIntent <NSCopying>
 
+- (instancetype)initWithRestaurant:(nullable INRestaurant *)restaurant
+             reservationIdentifier:(nullable NSString *)reservationIdentifier
+            maximumNumberOfResults:(nullable NSNumber *)maximumNumberOfResults
+     earliestBookingDateForResults:(nullable NSDate *)earliestBookingDateForResults API_AVAILABLE(ios(11.0));
+
 @property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurant *restaurant; // optional filter to just reservations at restaurant
 @property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *reservationIdentifier; // optional filter to reservation with exact ID
 
@@ -34,12 +39,10 @@
 @protocol INGetUserCurrentRestaurantReservationBookingsIntentHandling <NSObject>
 
 /*!
- @brief handling method
- 
- @abstract Execute the task represented by the INGetUserCurrentRestaurantReservationBookingsIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INGetUserCurrentRestaurantReservationBookingsIntent that's passed in
  @discussion This method is called to actually execute the intent, the app must return a response for this intent and an NSUserActivity capturing the state that the app must be restored to at the end of handling this intent
  
- @param  showCurrentBookingsIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block to invoke with the response to handling the intent.
  
  @see  INGetUserCurrentRestaurantReservationBookingsIntentResponse
@@ -51,11 +54,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion These methods are called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
  
- @param  showCurrentBookingsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INGetUserCurrentRestaurantReservationBookingsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
  
  @see INGetUserCurrentRestaurantReservationBookingsIntentResponse
@@ -65,11 +67,10 @@
 - (void)confirmGetUserCurrentRestaurantReservationBookings:(INGetUserCurrentRestaurantReservationBookingsIntent *)intent completion:(void (^)(INGetUserCurrentRestaurantReservationBookingsIntentResponse *response))completion NS_SWIFT_NAME(confirm(getUserCurrentRestaurantReservationBookings:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion These methods are called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
  
- @param  showCurrentBookingsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
  
  @see INGetUserCurrentRestaurantReservationBookingsIntentResponse
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetVisualCodeIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetVisualCodeIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetVisualCodeIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetVisualCodeIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,85 @@
+//
+//  INGetVisualCodeIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INVisualCodeType.h>
+
+@class INVisualCodeTypeResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INGetVisualCodeIntent : INIntent
+
+- (instancetype)initWithVisualCodeType:(INVisualCodeType)visualCodeType NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INVisualCodeType visualCodeType;
+
+@end
+
+@class INGetVisualCodeIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INGetVisualCodeIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INGetVisualCodeIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INGetVisualCodeIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INGetVisualCodeIntentResponse containing the details of the result of having executed the intent
+
+ @see  INGetVisualCodeIntentResponse
+ */
+
+- (void)handleGetVisualCode:(INGetVisualCodeIntent *)intent
+                 completion:(void (^)(INGetVisualCodeIntentResponse *response))completion NS_SWIFT_NAME(handle(getVisualCode:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INGetVisualCodeIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INGetVisualCodeIntentResponse
+
+ */
+
+- (void)confirmGetVisualCode:(INGetVisualCodeIntent *)intent
+                  completion:(void (^)(INGetVisualCodeIntentResponse *response))completion NS_SWIFT_NAME(confirm(getVisualCode:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveVisualCodeTypeForGetVisualCode:(INGetVisualCodeIntent *)intent
+                               withCompletion:(void (^)(INVisualCodeTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveVisualCodeType(forGetVisualCode:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetVisualCodeIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetVisualCodeIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetVisualCodeIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetVisualCodeIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,41 @@
+//
+//  INGetVisualCodeIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INImage;
+
+typedef NS_ENUM(NSInteger, INGetVisualCodeIntentResponseCode) {
+    INGetVisualCodeIntentResponseCodeUnspecified = 0,
+    INGetVisualCodeIntentResponseCodeReady,
+    INGetVisualCodeIntentResponseCodeContinueInApp,
+    INGetVisualCodeIntentResponseCodeInProgress,
+    INGetVisualCodeIntentResponseCodeSuccess,
+    INGetVisualCodeIntentResponseCodeFailure,
+    INGetVisualCodeIntentResponseCodeFailureRequiringAppLaunch,
+    INGetVisualCodeIntentResponseCodeFailureAppConfigurationRequired,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INGetVisualCodeIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INGetVisualCodeIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INGetVisualCodeIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INImage *visualCodeImage;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-05-20 02:24:24.000000000 -0400
@@ -19,6 +19,7 @@
 
 // This method will throw NSInvalidArgumentException for invalid URLs
 + (instancetype)imageWithURL:(NSURL *)URL;
++ (nullable instancetype)imageWithURL:(NSURL *)URL desiredWidth:(double)desiredWidth height:(double)desiredHeight;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImageNoteContent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImageNoteContent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImageNoteContent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImageNoteContent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  INImageNoteContent.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INNoteContent.h>
+
+@class INImage;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INImageNoteContent : INNoteContent <NSSecureCoding, NSCopying>
+
+- (instancetype)initWithImage:(INImage *)image;
+
+// The image that comprises the note content
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INImage *image;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2017-05-20 02:24:24.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  INIntentResponses.h
-//  Intent Responses
+//  Intents
 //
 //  Copyright © 2016 Apple. All rights reserved.
 //
@@ -11,30 +11,47 @@
 #import <Intents/INSearchCallHistoryIntentResponse.h>
 
 // CarPlay Intent Responses
-#import <Intents/INActivateCarSignalIntentResponse.h>
-#import <Intents/INGetCarLockStatusIntentResponse.h>
-#import <Intents/INGetCarPowerLevelStatusIntentResponse.h>
-#import <Intents/INSaveProfileInCarIntentResponse.h>
 #import <Intents/INSetAudioSourceInCarIntentResponse.h>
-#import <Intents/INSetCarLockStatusIntentResponse.h>
 #import <Intents/INSetClimateSettingsInCarIntentResponse.h>
 #import <Intents/INSetDefrosterSettingsInCarIntentResponse.h>
-#import <Intents/INSetProfileInCarIntentResponse.h>
 #import <Intents/INSetSeatSettingsInCarIntentResponse.h>
+#import <Intents/INSetProfileInCarIntentResponse.h>
+#import <Intents/INSaveProfileInCarIntentResponse.h>
+#import <Intents/INSetCarLockStatusIntentResponse.h>
+#import <Intents/INGetCarLockStatusIntentResponse.h>
+#import <Intents/INActivateCarSignalIntentResponse.h>
+#import <Intents/INGetCarPowerLevelStatusIntentResponse.h>
+
+// Workouts Intent Responses
+#import <Intents/INStartWorkoutIntentResponse.h>
+#import <Intents/INPauseWorkoutIntentResponse.h>
+#import <Intents/INEndWorkoutIntentResponse.h>
+#import <Intents/INCancelWorkoutIntentResponse.h>
+#import <Intents/INResumeWorkoutIntentResponse.h>
+
+// Radio Intent Responses
+#import <Intents/INSetRadioStationIntentResponse.h>
 
 // Messages Intent Responses
 #import <Intents/INSendMessageIntentResponse.h>
 #import <Intents/INSearchForMessagesIntentResponse.h>
 #import <Intents/INSetMessageAttributeIntentResponse.h>
 
-// Radio Intent Responses
-#import <Intents/INSetRadioStationIntentResponse.h>
+// Notebook Intent Responses
+#import <Intents/INCreateNoteIntentResponse.h>
+#import <Intents/INCreateTaskListIntentResponse.h>
+#import <Intents/INAddTasksIntentResponse.h>
+#import <Intents/INAppendToNoteIntentResponse.h>
+#import <Intents/INSetTaskAttributeIntentResponse.h>
+#import <Intents/INSearchForNotebookItemsIntentResponse.h>
 
 // Payments Intent Responses
 #import <Intents/INSendPaymentIntentResponse.h>
 #import <Intents/INRequestPaymentIntentResponse.h>
 #import <Intents/INPayBillIntentResponse.h>
 #import <Intents/INSearchForBillsIntentResponse.h>
+#import <Intents/INSearchForAccountsIntentResponse.h>
+#import <Intents/INTransferMoneyIntentResponse.h>
 
 // Photos Intent Responses
 #import <Intents/INSearchForPhotosIntentResponse.h>
@@ -44,10 +61,8 @@
 #import <Intents/INListRideOptionsIntentResponse.h>
 #import <Intents/INRequestRideIntentResponse.h>
 #import <Intents/INGetRideStatusIntentResponse.h>
+#import <Intents/INCancelRideIntentResponse.h>
+#import <Intents/INSendRideFeedbackIntentResponse.h>
 
-// Workouts Intent Responses
-#import <Intents/INStartWorkoutIntentResponse.h>
-#import <Intents/INPauseWorkoutIntentResponse.h>
-#import <Intents/INEndWorkoutIntentResponse.h>
-#import <Intents/INCancelWorkoutIntentResponse.h>
-#import <Intents/INResumeWorkoutIntentResponse.h>
+// VisualCode Intent Responses
+#import <Intents/INGetVisualCodeIntentResponse.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,29 +12,46 @@
 
 // CarPlay Intents
 #import <Intents/INSetAudioSourceInCarIntent.h>
-#import <Intents/INActivateCarSignalIntent.h>
-#import <Intents/INGetCarLockStatusIntent.h>
-#import <Intents/INGetCarPowerLevelStatusIntent.h>
-#import <Intents/INSaveProfileInCarIntent.h>
-#import <Intents/INSetCarLockStatusIntent.h>
 #import <Intents/INSetClimateSettingsInCarIntent.h>
 #import <Intents/INSetDefrosterSettingsInCarIntent.h>
-#import <Intents/INSetProfileInCarIntent.h>
 #import <Intents/INSetSeatSettingsInCarIntent.h>
+#import <Intents/INSetProfileInCarIntent.h>
+#import <Intents/INSaveProfileInCarIntent.h>
+#import <Intents/INSetCarLockStatusIntent.h>
+#import <Intents/INGetCarLockStatusIntent.h>
+#import <Intents/INActivateCarSignalIntent.h>
+#import <Intents/INGetCarPowerLevelStatusIntent.h>
+
+// Workouts Intents
+#import <Intents/INStartWorkoutIntent.h>
+#import <Intents/INPauseWorkoutIntent.h>
+#import <Intents/INEndWorkoutIntent.h>
+#import <Intents/INCancelWorkoutIntent.h>
+#import <Intents/INResumeWorkoutIntent.h>
+
+// Radio Intents
+#import <Intents/INSetRadioStationIntent.h>
 
 // Messages Intents
 #import <Intents/INSendMessageIntent.h>
 #import <Intents/INSearchForMessagesIntent.h>
 #import <Intents/INSetMessageAttributeIntent.h>
 
-// Radio Intents
-#import <Intents/INSetRadioStationIntent.h>
+// Notebook Intents
+#import <Intents/INCreateNoteIntent.h>
+#import <Intents/INCreateTaskListIntent.h>
+#import <Intents/INAddTasksIntent.h>
+#import <Intents/INAppendToNoteIntent.h>
+#import <Intents/INSetTaskAttributeIntent.h>
+#import <Intents/INSearchForNotebookItemsIntent.h>
 
 // Payments Intents
 #import <Intents/INSendPaymentIntent.h>
 #import <Intents/INRequestPaymentIntent.h>
 #import <Intents/INPayBillIntent.h>
 #import <Intents/INSearchForBillsIntent.h>
+#import <Intents/INSearchForAccountsIntent.h>
+#import <Intents/INTransferMoneyIntent.h>
 
 // Photos Intents
 #import <Intents/INSearchForPhotosIntent.h>
@@ -44,10 +61,8 @@
 #import <Intents/INListRideOptionsIntent.h>
 #import <Intents/INRequestRideIntent.h>
 #import <Intents/INGetRideStatusIntent.h>
+#import <Intents/INCancelRideIntent.h>
+#import <Intents/INSendRideFeedbackIntent.h>
 
-// Workouts Intents
-#import <Intents/INStartWorkoutIntent.h>
-#import <Intents/INPauseWorkoutIntent.h>
-#import <Intents/INEndWorkoutIntent.h>
-#import <Intents/INCancelWorkoutIntent.h>
-#import <Intents/INResumeWorkoutIntent.h>
+// VisualCode Intents
+#import <Intents/INGetVisualCodeIntent.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntent.h	2017-02-17 20:08:15.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -29,8 +29,7 @@
 @class INListRideOptionsIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INListRideOptionsIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INListRideOptionsIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -41,12 +40,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INListRideOptionsIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INListRideOptionsIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  listRideOptionsIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INListRideOptionsIntentResponse containing the details of the result of having executed the intent
 
  @see  INListRideOptionsIntentResponse
@@ -58,11 +55,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  listRideOptionsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INListRideOptionsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INListRideOptionsIntentResponse
@@ -73,11 +69,10 @@
                     completion:(void (^)(INListRideOptionsIntentResponse *response))completion NS_SWIFT_NAME(confirm(listRideOptions:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  listRideOptionsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListRideOptionsIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -13,7 +13,7 @@
 typedef NS_ENUM(NSInteger, INListRideOptionsIntentResponseCode) {
     INListRideOptionsIntentResponseCodeUnspecified = 0,
     INListRideOptionsIntentResponseCodeReady,
-    INListRideOptionsIntentResponseCodeInProgress,
+    INListRideOptionsIntentResponseCodeInProgress API_DEPRECATED("INListRideOptionsIntentResponseCodeInProgress is deprecated.", ios(10.0, 11.0), watchos(3.2, 4.0)),
     INListRideOptionsIntentResponseCodeSuccess,
     INListRideOptionsIntentResponseCodeFailure,
     INListRideOptionsIntentResponseCodeFailureRequiringAppLaunch,
@@ -21,6 +21,7 @@
     INListRideOptionsIntentResponseCodeFailureRequiringAppLaunchNoServiceInArea,
     INListRideOptionsIntentResponseCodeFailureRequiringAppLaunchServiceTemporarilyUnavailable,
     INListRideOptionsIntentResponseCodeFailureRequiringAppLaunchPreviousRideNeedsCompletion,
+    INListRideOptionsIntentResponseCodeFailurePreviousRideNeedsFeedback API_AVAILABLE(ios(11.0), watchos(4.0)),
 } API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchType.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,19 @@
+//
+//  INLocationSearchType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INLocationSearchType_h
+#define INLocationSearchType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INLocationSearchType) {
+    INLocationSearchTypeUnknown = 0,
+    INLocationSearchTypeByLocationTrigger,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INLocationSearchType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INLocationSearchTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INLocationSearchType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INLocationSearchTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INLocationSearchType. The resolvedValue can be different than the original INLocationSearchType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INLocationSearchType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INLocationSearchType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2017-05-20 02:24:24.000000000 -0400
@@ -11,19 +11,51 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NS_ENUM(NSInteger, INMessageType) {
+    INMessageTypeUnspecified = 0,
+    INMessageTypeText,
+    INMessageTypeAudio,
+    INMessageTypeDigitalTouch,
+    INMessageTypeHandwriting,
+    INMessageTypeSticker,
+    INMessageTypeTapbackLiked,
+    INMessageTypeTapbackDisliked,
+    INMessageTypeTapbackEmphasized,
+    INMessageTypeTapbackLoved,
+    INMessageTypeTapbackQuestioned,
+    INMessageTypeTapbackLaughed,
+    INMessageTypeMediaCalendar,
+    INMessageTypeMediaLocation,
+    INMessageTypeMediaAddressCard,
+    INMessageTypeMediaImage,
+    INMessageTypeMediaVideo,
+    INMessageTypeMediaPass,
+    INMessageTypeMediaAudio,
+} API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
+
 API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
 @interface INMessage : NSObject <NSCopying, NSSecureCoding>
 
 - (id)init NS_UNAVAILABLE;
 
 - (instancetype)initWithIdentifier:(NSString *)identifier
+            conversationIdentifier:(nullable NSString *)conversationIdentifier
+                           content:(nullable NSString *)content
+                          dateSent:(nullable NSDate *)dateSent
+                            sender:(nullable INPerson *)sender
+                        recipients:(nullable NSArray<INPerson *> *)recipients
+                       messageType:(INMessageType)messageType NS_DESIGNATED_INITIALIZER API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
                            content:(nullable NSString *)content
                           dateSent:(nullable NSDate *)dateSent
                             sender:(nullable INPerson *)sender
-                        recipients:(nullable NSArray<INPerson *> *)recipients NS_DESIGNATED_INITIALIZER;
+                        recipients:(nullable NSArray<INPerson *> *)recipients;
 
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *identifier;
 
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *conversationIdentifier API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
+
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *content;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *dateSent;
@@ -32,6 +64,8 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
 
+@property (readonly, NS_NONATOMIC_IOSONLY) INMessageType messageType API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h	2017-05-20 02:24:24.000000000 -0400
@@ -17,6 +17,7 @@
     INMessageAttributeUnread,
     INMessageAttributeFlagged,
     INMessageAttributeUnflagged,
-} API_AVAILABLE(ios(10.0), watchos(3.2));
+    INMessageAttributePlayed API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)),
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 #endif // INMessageAttribute_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h	2017-05-20 02:24:24.000000000 -0400
@@ -16,6 +16,7 @@
     INMessageAttributeOptionUnread = (1UL << 1),
     INMessageAttributeOptionFlagged = (1UL << 2),
     INMessageAttributeOptionUnflagged = (1UL << 3),
-} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+    INMessageAttributeOptionPlayed = (1UL << 4),
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 #endif // INMessageAttributeOptions_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptionsResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptionsResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptionsResolutionResult.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptionsResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INMessageAttributeOptionsResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INMessageAttributeOptions. The resolvedValue can be different than the original INMessageAttributeOptions. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INMessageAttributeResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INMessageAttribute. The resolvedValue can be different than the original INMessageAttribute. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  INNote.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class NSDateComponents;
+@class INNoteContent;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INNote : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)initWithTitle:(NSString *)title contents:(NSArray <INNoteContent *> *)contents groupName:(nullable NSString *)groupName createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
+
+@property (readonly, copy) NSString *title;
+@property (readonly, copy) NSArray <INNoteContent *> *contents;
+@property (readonly, copy, nullable) NSString *groupName;
+@property (readonly, copy, nullable) NSDateComponents *createdDateComponents;
+@property (readonly, copy, nullable) NSDateComponents *modifiedDateComponents;
+@property (readonly, copy, nullable) NSString *identifier;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,16 @@
+//
+//  INNoteContent.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INNoteContent : NSObject <NSSecureCoding, NSCopying>
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  INNoteContentResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INNoteContent;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INNoteContentResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given note content. The resolvedNoteContents can be different than the original note content. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedNoteContent:(INNoteContent *)resolvedNoteContent NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided note contents.
++ (instancetype)disambiguationWithNoteContentsToDisambiguate:(NSArray<INNoteContent *> *)noteContentsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the note content with which the user wants to continue.
++ (instancetype)confirmationRequiredWithNoteContentToConfirm:(nullable INNoteContent *)noteContentToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentType.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  INNoteContentType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INNoteContentType_h
+#define INNoteContentType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INNoteContentType) {
+    INNoteContentTypeUnknown = 0,
+    INNoteContentTypeText,
+    INNoteContentTypeImage,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INNoteContentType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INNoteContentTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INNoteContentType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INNoteContentTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INNoteContentType. The resolvedValue can be different than the original INNoteContentType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INNoteContentType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INNoteContentType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  INNoteResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INNote;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INNoteResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given note. The resolvedNotes can be different than the original note. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedNote:(INNote *)resolvedNote NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided notes.
++ (instancetype)disambiguationWithNotesToDisambiguate:(NSArray<INNote *> *)notesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the note with which the user wants to continue.
++ (instancetype)confirmationRequiredWithNoteToConfirm:(nullable INNote *)noteToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemType.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  INNotebookItemType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INNotebookItemType_h
+#define INNotebookItemType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INNotebookItemType) {
+    INNotebookItemTypeUnknown = 0,
+    INNotebookItemTypeNote,
+    INNotebookItemTypeTaskList,
+    INNotebookItemTypeTask,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INNotebookItemType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INNotebookItemTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INNotebookItemType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INNotebookItemTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INNotebookItemType. The resolvedValue can be different than the original INNotebookItemType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INNotebookItemType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INNotebookItemType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,67 @@
+//
+//  INParameter.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INInteraction.h>
+
+@class INParameter;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INInteraction ()
+
+- (nullable id)parameterValueForParameter:(INParameter *)parameter;
+
+@end
+
+API_AVAILABLE(ios(11.0))
+@interface INParameter : NSObject <NSSecureCoding>
+
++ (instancetype)parameterForClass:(Class)aClass keyPath:(NSString *)keyPath;
+
+@property (nonatomic, readonly) Class parameterClass;
+@property (nonatomic, copy, readonly) NSString *parameterKeyPath;
+
+- (BOOL)isEqualToParameter:(INParameter *)parameter;
+
+- (void)setIndex:(NSUInteger)index forSubKeyPath:(NSString *)subKeyPath;
+- (NSUInteger)indexForSubKeyPath:(NSString *)subKeyPath;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+/* WARNING: These APIs will be removed after Seed 1. Please use the INParameter class. */
+NS_ASSUME_NONNULL_BEGIN
+
+API_DEPRECATED("These APIs will be removed after Seed 1. Please use the INParameter class.", ios(11.0, 11.0))
+@protocol INParameter <NSObject>
+
+@property (nonatomic, readonly) id parameterizedObject;
+@property (nonatomic, copy, readonly) NSString *parameterKeyPath;
+
+@property (nonatomic, readonly) id parameterValue;
+
+- (BOOL)isEqualToParameter:(id<INParameter>)parameter;
+
+// Will fail if the value at the subKeyPath is not an ordered collection
+- (void)setIndex:(NSUInteger)index forSubKeyPath:(NSString *)subKeyPath;
+- (NSUInteger)indexForSubKeyPath:(NSString *)subKeyPath;
+
+@end
+
+API_DEPRECATED("These APIs will be removed after Seed 1. Please use the INParameter class.", ios(11.0, 11.0))
+@interface INIntentParameter : NSObject <INParameter>
+@property (nonatomic, readonly) INIntent *parameterizedIntent;
++ (instancetype)intentParameterWithIntent:(INIntent *)intent parameterKeyPath:(NSString *)parameterKeyPath;
+@end
+
+API_DEPRECATED("These APIs will be removed after Seed 1. Please use the INParameter class.", ios(11.0, 11.0))
+@interface INIntentResponseParameter : NSObject <INParameter>
+@property (nonatomic, readonly) INIntentResponse *parameterizedIntentResponse;
++ (instancetype)intentResponseParameterWithIntentResponse:(INIntentResponse *)intent parameterKeyPath:(NSString *)parameterKeyPath;
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -27,8 +27,7 @@
 @class INPauseWorkoutIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INPauseWorkoutIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INPauseWorkoutIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -39,12 +38,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INPauseWorkoutIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INPauseWorkoutIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  pauseWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INPauseWorkoutIntentResponse containing the details of the result of having executed the intent
 
  @see  INPauseWorkoutIntentResponse
@@ -56,11 +53,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  pauseWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INPauseWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INPauseWorkoutIntentResponse
@@ -71,11 +67,10 @@
                  completion:(void (^)(INPauseWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(pauseWorkout:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  pauseWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -10,10 +10,12 @@
 typedef NS_ENUM(NSInteger, INPauseWorkoutIntentResponseCode) {
     INPauseWorkoutIntentResponseCodeUnspecified = 0,
     INPauseWorkoutIntentResponseCodeReady,
-    INPauseWorkoutIntentResponseCodeContinueInApp,
+    INPauseWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INPauseWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INPauseWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INPauseWorkoutIntentResponseCodeFailure,
     INPauseWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INPauseWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+    INPauseWorkoutIntentResponseCodeSuccess NS_EXTENSION_UNAVAILABLE("INPauseWorkoutIntentResponseCodeSuccess is not available to extensions. This can only be returned from the app.") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
+    INPauseWorkoutIntentResponseCodeHandleInApp API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
 } API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPayBillIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -54,8 +54,7 @@
 @class INPayBillIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INPayBillIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INPayBillIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -66,12 +65,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INPayBillIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INPayBillIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  payBillIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INPayBillIntentResponse containing the details of the result of having executed the intent
 
  @see  INPayBillIntentResponse
@@ -83,11 +80,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  payBillIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INPayBillIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INPayBillIntentResponse
@@ -98,11 +94,10 @@
             completion:(void (^)(INPayBillIntentResponse *response))completion NS_SWIFT_NAME(confirm(payBill:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  payBillIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h	2017-05-20 02:24:24.000000000 -0400
@@ -13,16 +13,24 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class INSpeakableString;
+@class INBalanceAmount;
 
 API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INPaymentAccount : NSObject <NSCopying, NSSecureCoding>
 
 - (id)init NS_UNAVAILABLE;
 
+- (instancetype)initWithNickname:(INSpeakableString *)nickname
+                          number:(nullable NSString *)accountNumber
+                     accountType:(INAccountType)accountType
+                organizationName:(nullable INSpeakableString *)organizationName
+                         balance:(nullable INBalanceAmount *)balance
+                secondaryBalance:(nullable INBalanceAmount *)secondaryBalance NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0));
+
 - (nullable instancetype)initWithNickname:(INSpeakableString *)nickname
-                                   number:(nullable NSString *)accountNumber
-                              accountType:(INAccountType)accountType
-                         organizationName:(nullable INSpeakableString *)organizationName NS_DESIGNATED_INITIALIZER;
+                          number:(nullable NSString *)accountNumber
+                     accountType:(INAccountType)accountType
+                organizationName:(nullable INSpeakableString *)organizationName API_DEPRECATED("Please use 'initWithNickname:number:accountType:organizationName:balance:secondaryBalance:' instead", ios(10.3, 11.0), watchos(3.2, 4.0));
 
 // e.g. "Salary deposit account"
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *nickname;
@@ -34,6 +42,10 @@
 // e.g. "Bank of Narnia"
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *organizationName;
 
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INBalanceAmount *balance API_AVAILABLE(ios(11.0), watchos(4.0));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INBalanceAmount *secondaryBalance API_AVAILABLE(ios(11.0), watchos(4.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h	2017-05-20 02:24:24.000000000 -0400
@@ -21,6 +21,6 @@
     INPaymentMethodTypePrepaid,
     INPaymentMethodTypeStore,
     INPaymentMethodTypeApplePay,
-} API_AVAILABLE(ios(10.0), watchos(3.2));
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 #endif // INPaymentMethodType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	2017-05-20 02:24:24.000000000 -0400
@@ -13,8 +13,12 @@
 
 @interface INPerson (SiriAdditions) <INSpeakable>
 
+// This property is filled in with what Siri thinks are close matches to what the user said
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *siriMatches API_AVAILABLE(ios(10.3), watchos(3.2));
 
+// This property is set to YES when the user says things like "Search for messages from me", etc.
+@property (readonly, NS_NONATOMIC_IOSONLY) BOOL isMe API_AVAILABLE(ios(11.0), macosx(10.13));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	2017-05-20 02:24:24.000000000 -0400
@@ -42,6 +42,7 @@
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *contactIdentifier;
 
 // This property can be set to the app's identifier for this person
+// It is also used as the vocabulary identifier for this person
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *customIdentifier;
 
 // This person's relationship to the user
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h	2017-05-20 02:24:24.000000000 -0400
@@ -10,12 +10,12 @@
 
 typedef NSString *INPersonHandleLabel NS_EXTENSIBLE_STRING_ENUM;
 
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHome NS_SWIFT_NAME(INPersonHandleLabel.home) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWork NS_SWIFT_NAME(INPersonHandleLabel.work) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabeliPhone NS_SWIFT_NAME(INPersonHandleLabel.iPhone) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMobile NS_SWIFT_NAME(INPersonHandleLabel.mobile) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMain NS_SWIFT_NAME(INPersonHandleLabel.main) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHomeFax NS_SWIFT_NAME(INPersonHandleLabel.homeFax) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWorkFax NS_SWIFT_NAME(INPersonHandleLabel.workFax) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelPager NS_SWIFT_NAME(INPersonHandleLabel.pager) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelOther NS_SWIFT_NAME(INPersonHandleLabel.other) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHome NS_SWIFT_NAME(INPersonHandleLabel.home) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWork NS_SWIFT_NAME(INPersonHandleLabel.work) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabeliPhone NS_SWIFT_NAME(INPersonHandleLabel.iPhone) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMobile NS_SWIFT_NAME(INPersonHandleLabel.mobile) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMain NS_SWIFT_NAME(INPersonHandleLabel.main) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHomeFax NS_SWIFT_NAME(INPersonHandleLabel.homeFax) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWorkFax NS_SWIFT_NAME(INPersonHandleLabel.workFax) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelPager NS_SWIFT_NAME(INPersonHandleLabel.pager) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelOther NS_SWIFT_NAME(INPersonHandleLabel.other) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h	2017-05-20 02:24:24.000000000 -0400
@@ -10,14 +10,14 @@
 
 typedef NSString *INPersonRelationship NS_EXTENSIBLE_STRING_ENUM;
 
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipFather NS_SWIFT_NAME(INPersonRelationship.father) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipMother NS_SWIFT_NAME(INPersonRelationship.mother) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipParent NS_SWIFT_NAME(INPersonRelationship.parent) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipBrother NS_SWIFT_NAME(INPersonRelationship.brother) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipSister NS_SWIFT_NAME(INPersonRelationship.sister) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipChild NS_SWIFT_NAME(INPersonRelationship.child) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipFriend NS_SWIFT_NAME(INPersonRelationship.friend) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipSpouse NS_SWIFT_NAME(INPersonRelationship.spouse) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipPartner NS_SWIFT_NAME(INPersonRelationship.partner) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipAssistant NS_SWIFT_NAME(INPersonRelationship.assistant) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
-INTENTS_EXTERN INPersonRelationship const INPersonRelationshipManager NS_SWIFT_NAME(INPersonRelationship.manager) API_AVAILABLE(ios(10.2), macosx(10.12.2), watchos(3.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipFather NS_SWIFT_NAME(INPersonRelationship.father) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipMother NS_SWIFT_NAME(INPersonRelationship.mother) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipParent NS_SWIFT_NAME(INPersonRelationship.parent) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipBrother NS_SWIFT_NAME(INPersonRelationship.brother) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipSister NS_SWIFT_NAME(INPersonRelationship.sister) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipChild NS_SWIFT_NAME(INPersonRelationship.child) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipFriend NS_SWIFT_NAME(INPersonRelationship.friend) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipSpouse NS_SWIFT_NAME(INPersonRelationship.spouse) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipPartner NS_SWIFT_NAME(INPersonRelationship.partner) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipAssistant NS_SWIFT_NAME(INPersonRelationship.assistant) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
+INTENTS_EXTERN INPersonRelationship const INPersonRelationshipManager NS_SWIFT_NAME(INPersonRelationship.manager) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioTypeResolutionResult.h	2016-10-29 03:43:43.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRadioTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macosx)
+API_UNAVAILABLE(watchos, macosx)
 @interface INRadioTypeResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INRadioType. The resolvedValue can be different than the original INRadioType. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceFrequency.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceFrequency.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceFrequency.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceFrequency.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,24 @@
+//
+//  INRecurrenceFrequency.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INRecurrenceFrequency_h
+#define INRecurrenceFrequency_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INRecurrenceFrequency) {
+    INRecurrenceFrequencyUnknown = 0,
+    INRecurrenceFrequencyMinute,
+    INRecurrenceFrequencyHourly,
+    INRecurrenceFrequencyDaily,
+    INRecurrenceFrequencyWeekly,
+    INRecurrenceFrequencyMonthly,
+    INRecurrenceFrequencyYearly,
+} API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
+#endif // INRecurrenceFrequency_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceRule.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceRule.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceRule.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceRule.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  INRecurrenceRule.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INRecurrenceFrequency.h>
+
+NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INRecurrenceRule : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)initWithInterval:(NSUInteger)interval frequency:(INRecurrenceFrequency)frequency;
+
+@property (readonly) NSUInteger interval;
+@property (readonly) INRecurrenceFrequency frequency;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReferenceResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReferenceResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReferenceResolutionResult.h	2016-10-29 03:43:42.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeReferenceResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macosx)
+API_UNAVAILABLE(watchos, macosx)
 @interface INRelativeReferenceResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INRelativeReference. The resolvedValue can be different than the original INRelativeReference. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSettingResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSettingResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSettingResolutionResult.h	2016-10-29 03:43:42.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelativeSettingResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macosx)
+API_UNAVAILABLE(watchos, macosx)
 @interface INRelativeSettingResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INRelativeSetting. The resolvedValue can be different than the original INRelativeSetting. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentCurrencyAmountResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentCurrencyAmountResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentCurrencyAmountResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentCurrencyAmountResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  INRequestPaymentCurrencyAmountResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INCurrencyAmountResolutionResult.h>
+
+typedef NS_ENUM(NSInteger, INRequestPaymentCurrencyAmountUnsupportedReason) {
+    INRequestPaymentCurrencyAmountUnsupportedReasonPaymentsAmountBelowMinimum = 1,
+    INRequestPaymentCurrencyAmountUnsupportedReasonPaymentsAmountAboveMaximum,
+    INRequestPaymentCurrencyAmountUnsupportedReasonPaymentsCurrencyUnsupported,
+} API_AVAILABLE(ios(11.0), watchos(4.0));
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INRequestPaymentCurrencyAmountResolutionResult : INCurrencyAmountResolutionResult
+
++ (instancetype)unsupportedForReason:(INRequestPaymentCurrencyAmountUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
+
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -10,8 +10,10 @@
 
 @class INPerson;
 @class INPersonResolutionResult;
+@class INRequestPaymentPayerResolutionResult;
 @class INCurrencyAmount;
 @class INCurrencyAmountResolutionResult;
+@class INRequestPaymentCurrencyAmountResolutionResult;
 @class INStringResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
@@ -35,8 +37,7 @@
 @class INRequestPaymentIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INRequestPaymentIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INRequestPaymentIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -47,12 +48,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INRequestPaymentIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INRequestPaymentIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  requestPaymentIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INRequestPaymentIntentResponse containing the details of the result of having executed the intent
 
  @see  INRequestPaymentIntentResponse
@@ -64,11 +63,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  requestPaymentIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INRequestPaymentIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INRequestPaymentIntentResponse
@@ -79,11 +77,10 @@
                    completion:(void (^)(INRequestPaymentIntentResponse *response))completion NS_SWIFT_NAME(confirm(requestPayment:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  requestPaymentIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
@@ -91,10 +88,16 @@
  */
 
 - (void)resolvePayerForRequestPayment:(INRequestPaymentIntent *)intent
-                       withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePayer(forRequestPayment:with:));
+                       withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePayer(forRequestPayment:with:)) API_DEPRECATED("resolvePayerForRequestPayment:withCompletion: is deprecated. Use resolvePayerForRequestPayment:completion: instead", ios(10.0, 11.0), watchos(3.2, 4.0));
+
+- (void)resolvePayerForRequestPayment:(INRequestPaymentIntent *)intent
+                           completion:(void (^)(INRequestPaymentPayerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePayer(forRequestPayment:with:)) API_AVAILABLE(ios(11.0), watchos(4.0));
+
+- (void)resolveCurrencyAmountForRequestPayment:(INRequestPaymentIntent *)intent
+                                withCompletion:(void (^)(INCurrencyAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCurrencyAmount(forRequestPayment:with:)) API_DEPRECATED("resolveCurrencyAmountForRequestPayment:withCompletion: is deprecated. Use resolveCurrencyAmountForRequestPayment:completion: instead", ios(10.0, 11.0), watchos(3.2, 4.0));
 
 - (void)resolveCurrencyAmountForRequestPayment:(INRequestPaymentIntent *)intent
-                                withCompletion:(void (^)(INCurrencyAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCurrencyAmount(forRequestPayment:with:));
+                                    completion:(void (^)(INRequestPaymentCurrencyAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCurrencyAmount(forRequestPayment:with:)) API_AVAILABLE(ios(11.0), watchos(4.0));
 
 - (void)resolveNoteForRequestPayment:(INRequestPaymentIntent *)intent
                       withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveNote(forRequestPayment:with:));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntentResponse.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -21,6 +21,7 @@
     INRequestPaymentIntentResponseCodeFailurePaymentsAmountAboveMaximum,
     INRequestPaymentIntentResponseCodeFailurePaymentsCurrencyUnsupported,
     INRequestPaymentIntentResponseCodeFailureNoBankAccount,
+    INRequestPaymentIntentResponseCodeFailureNotEligible,
 } API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentPayerResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentPayerResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentPayerResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentPayerResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  INRequestPaymentPayerResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INPersonResolutionResult.h>
+
+typedef NS_ENUM(NSInteger, INRequestPaymentPayerUnsupportedReason) {
+    INRequestPaymentPayerUnsupportedReasonCredentialsUnverified = 1,
+    INRequestPaymentPayerUnsupportedReasonNoAccount,
+} API_AVAILABLE(ios(11.0), watchos(4.0));
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INRequestPaymentPayerResolutionResult : INPersonResolutionResult
+
++ (instancetype)unsupportedForReason:(INRequestPaymentPayerUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
+
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent.h	2017-02-17 19:58:59.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -50,8 +50,7 @@
 @class INRequestRideIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INRequestRideIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INRequestRideIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -62,12 +61,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INRequestRideIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INRequestRideIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  requestRideIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INRequestRideIntentResponse containing the details of the result of having executed the intent
 
  @see  INRequestRideIntentResponse
@@ -79,11 +76,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  requestRideIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INRequestRideIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INRequestRideIntentResponse
@@ -94,11 +90,10 @@
                 completion:(void (^)(INRequestRideIntentResponse *response))completion NS_SWIFT_NAME(confirm(requestRide:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  requestRideIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
@@ -118,7 +113,7 @@
                         withCompletion:(void (^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePartySize(forRequestRide:with:));
 
 - (void)resolveScheduledPickupTimeForRequestRide:(INRequestRideIntent *)intent
-                                  withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveScheduledPickupTime(forRequestRide:with:))API_AVAILABLE(ios(10.3), watchos(3.2));
+                                  withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveScheduledPickupTime(forRequestRide:with:)) API_AVAILABLE(ios(10.3), watchos(3.2));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -12,7 +12,7 @@
 typedef NS_ENUM(NSInteger, INRequestRideIntentResponseCode) {
     INRequestRideIntentResponseCodeUnspecified = 0,
     INRequestRideIntentResponseCodeReady,
-    INRequestRideIntentResponseCodeInProgress,
+    INRequestRideIntentResponseCodeInProgress API_DEPRECATED("INRequestRideIntentResponseCodeInProgress is deprecated.", ios(10.0, 11.0), watchos(3.2, 4.0)),
     INRequestRideIntentResponseCodeSuccess,
     INRequestRideIntentResponseCodeFailure,
     INRequestRideIntentResponseCodeFailureRequiringAppLaunch,
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h	2017-05-20 02:24:24.000000000 -0400
@@ -13,13 +13,11 @@
 
 @interface INRequestRideIntent (Deprecated)
 
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *pickupTime;
-
 - (instancetype)initWithPickupLocation:(nullable CLPlacemark *)pickupLocation
                        dropOffLocation:(nullable CLPlacemark *)dropOffLocation
                         rideOptionName:(nullable INSpeakableString *)rideOptionName
                              partySize:(nullable NSNumber *)partySize
-                         paymentMethod:(nullable INPaymentMethod *)paymentMethod NS_REFINED_FOR_SWIFT;
+                         paymentMethod:(nullable INPaymentMethod *)paymentMethod NS_REFINED_FOR_SWIFT API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.3));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -18,10 +18,14 @@
 API_UNAVAILABLE(watchos)
 @interface INRestaurantGuestResolutionResult : INIntentResolutionResult
 
+// This resolution result is for when the app extension wants to proceed, with a given restaurant guest. The resolvedRestaurantGuest can be different than the original restaurant guest. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedRestaurantGuest:(INRestaurantGuest *)resolvedRestaurantGuest NS_SWIFT_NAME(success(with:));
 
+// This resolution result is to disambiguate between the provided restaurant guests.
 + (instancetype)disambiguationWithRestaurantGuestsToDisambiguate:(NSArray<INRestaurantGuest *> *)restaurantGuestsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
 
+// This resolution result is to confirm if this is the restaurant guest with which the user wants to continue.
 + (instancetype)confirmationRequiredWithRestaurantGuestToConfirm:(nullable INRestaurantGuest *)restaurantGuestToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -18,10 +18,14 @@
 API_UNAVAILABLE(watchos)
 @interface INRestaurantResolutionResult : INIntentResolutionResult
 
+// This resolution result is for when the app extension wants to proceed, with a given restaurant. The resolvedRestaurant can be different than the original restaurant. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedRestaurant:(INRestaurant *)resolvedRestaurant NS_SWIFT_NAME(success(with:));
 
+// This resolution result is to disambiguate between the provided restaurants.
 + (instancetype)disambiguationWithRestaurantsToDisambiguate:(NSArray<INRestaurant *> *)restaurantsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
 
+// This resolution result is to confirm if this is the restaurant with which the user wants to continue.
 + (instancetype)confirmationRequiredWithRestaurantToConfirm:(nullable INRestaurant *)restaurantToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntent.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -27,8 +27,7 @@
 @class INResumeWorkoutIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INResumeWorkoutIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INResumeWorkoutIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -39,12 +38,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INResumeWorkoutIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INResumeWorkoutIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  resumeWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INResumeWorkoutIntentResponse containing the details of the result of having executed the intent
 
  @see  INResumeWorkoutIntentResponse
@@ -56,11 +53,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  resumeWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INResumeWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INResumeWorkoutIntentResponse
@@ -71,11 +67,10 @@
                   completion:(void (^)(INResumeWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(resumeWorkout:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  resumeWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -10,10 +10,12 @@
 typedef NS_ENUM(NSInteger, INResumeWorkoutIntentResponseCode) {
     INResumeWorkoutIntentResponseCodeUnspecified = 0,
     INResumeWorkoutIntentResponseCodeReady,
-    INResumeWorkoutIntentResponseCodeContinueInApp,
+    INResumeWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INResumeWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INResumeWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INResumeWorkoutIntentResponseCodeFailure,
     INResumeWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INResumeWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+    INResumeWorkoutIntentResponseCodeSuccess NS_EXTENSION_UNAVAILABLE("INResumeWorkoutIntentResponseCodeSuccess is not available to extensions. This can only be returned from the app.") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
+    INResumeWorkoutIntentResponseCodeHandleInApp API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
 } API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h	2017-05-20 02:24:24.000000000 -0400
@@ -6,11 +6,13 @@
 //
 
 #import <Foundation/Foundation.h>
+#import "INRideFeedbackTypeOptions.h"
 
-@class INCurrencyAmount;
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class INCurrencyAmount;
+
 API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
 @interface INRideCompletionStatus: NSObject <NSCopying, NSSecureCoding>
 
@@ -26,6 +28,10 @@
 // The .completionUserActivity should be set, and will be continued in your application to perform payment tasks.
 + (instancetype)completedWithOutstandingPaymentAmount:(INCurrencyAmount *)outstandingPaymentAmount NS_SWIFT_NAME(completed(outstanding:));
 
+// The ride completed but there is feedback outstanding that the user may provide to the system. See INSendRideFeedbackIntent.
+// If feedbackType includes INRideFeedbackTypeOptionTip, the .defaultTippingOptions should be set.
++ (instancetype)completedWithOutstandingFeedbackType:(INRideFeedbackTypeOptions)feedbackType API_AVAILABLE(ios(11.0), watchos(4.0)) NS_SWIFT_NAME(completed(feedbackType:));
+
 // The ride was canceled by the service (e.g. because the driver asked to cancel)
 + (instancetype)canceledByService;
 
@@ -35,7 +41,7 @@
 // The ride was canceled by the service because the passenger was not present for pickup and the vehicle maximum wait time elapsed.
 + (instancetype)canceledMissedPickup;
 
-// If this property is set, UI may be shown to the user to complete post-ride tasks (e.g. for feedback or settling outstanding payment). Acting on that UI will continue this activity in your application.
+// If this property is set, UI may be shown to the user to complete post-ride tasks (e.g. for settling outstanding payment). Acting on that UI will continue this activity in your application.
 @property (readwrite, strong, nullable, NS_NONATOMIC_IOSONLY) NSUserActivity *completionUserActivity;
 
 // YES if the ride was completed.
@@ -50,9 +56,15 @@
 // The payment amount, if any.
 @property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *paymentAmount;
 
+// The type of feedback requested, if any.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INRideFeedbackTypeOptions feedbackType API_AVAILABLE(ios(11.0), watchos(4.0));
+
 // Whether the payment is outstanding (YES) or settled (NO).
 @property (readonly, NS_NONATOMIC_IOSONLY, getter=isOutstanding) BOOL outstanding;
 
+// Default options the user can choose from when adding a tip.
+@property (readwrite, strong, nullable, NS_NONATOMIC_IOSONLY) NSSet<INCurrencyAmount *> *defaultTippingOptions API_AVAILABLE(ios(11.0), watchos(4.0));
+                                                                                                           
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFeedbackTypeOptions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFeedbackTypeOptions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFeedbackTypeOptions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFeedbackTypeOptions.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,19 @@
+//
+//  INRideFeedbackTypeOptions.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INRideFeedbackTypeOptions_h
+#define INRideFeedbackTypeOptions_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_OPTIONS(NSUInteger, INRideFeedbackTypeOptions) {
+    INRideFeedbackTypeOptionRate = (1UL << 0),
+    INRideFeedbackTypeOptionTip = (1UL << 1),
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INRideFeedbackTypeOptions_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent.h	2016-10-29 03:23:06.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSaveProfileInCarIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -29,8 +29,7 @@
 @class INSaveProfileInCarIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSaveProfileInCarIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSaveProfileInCarIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -41,12 +40,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSaveProfileInCarIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSaveProfileInCarIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  saveProfileInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSaveProfileInCarIntentResponse containing the details of the result of having executed the intent
 
  @see  INSaveProfileInCarIntentResponse
@@ -58,11 +55,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  saveProfileInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSaveProfileInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSaveProfileInCarIntentResponse
@@ -73,11 +69,10 @@
                      completion:(void (^)(INSaveProfileInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(saveProfileInCar:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  saveProfileInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
@@ -88,7 +83,7 @@
                                  withCompletion:(void (^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileNumber(forSaveProfileInCar:with:));
 
 - (void)resolveProfileNameForSaveProfileInCar:(INSaveProfileInCarIntent *)intent
-                               withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileName(forSaveProfileInCar:with:))API_AVAILABLE(ios(10.2));
+                               withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileName(forSaveProfileInCar:with:)) API_AVAILABLE(ios(10.2));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h	2017-05-25 05:45:58.000000000 -0400
@@ -9,26 +9,26 @@
 #import <Intents/INIntentResolutionResult.h>
 
 #import <Intents/INCallCapabilityOptions.h>
-#import <Intents/INCallRecordType.h>
+#import <Intents/INCallRecordTypeOptions.h>
 
-@class INCallRecordTypeResolutionResult;
 @class INDateComponentsRange;
 @class INDateComponentsRangeResolutionResult;
 @class INPerson;
 @class INPersonResolutionResult;
+@class INCallRecordTypeOptionsResolutionResult;
+@class INBooleanResolutionResult;
+@class INCallRecordTypeResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2))
 @interface INSearchCallHistoryIntent : INIntent
 
-- (instancetype)initWithCallType:(INCallRecordType)callType
-                     dateCreated:(nullable INDateComponentsRange *)dateCreated
-                       recipient:(nullable INPerson *)recipient
-                callCapabilities:(INCallCapabilityOptions)callCapabilities NS_DESIGNATED_INITIALIZER;
-
-// What type of call record to search for.
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType callType;
+- (instancetype)initWithDateCreated:(nullable INDateComponentsRange *)dateCreated
+                          recipient:(nullable INPerson *)recipient
+                   callCapabilities:(INCallCapabilityOptions)callCapabilities
+                          callTypes:(INCallRecordTypeOptions)callTypes
+                             unseen:(nullable NSNumber *)unseen NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
 
 // Date of the call to search for in the call history.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dateCreated;
@@ -37,28 +37,29 @@
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallCapabilityOptions callCapabilities;
 
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordTypeOptions callTypes API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *unseen NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
 @end
 
 @class INSearchCallHistoryIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSearchCallHistoryIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSearchCallHistoryIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2))
 @protocol INSearchCallHistoryIntentHandling <NSObject>
 
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSearchCallHistoryIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSearchCallHistoryIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  searchCallHistoryIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSearchCallHistoryIntentResponse containing the details of the result of having executed the intent
 
  @see  INSearchCallHistoryIntentResponse
@@ -70,11 +71,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  searchCallHistoryIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSearchCallHistoryIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSearchCallHistoryIntentResponse
@@ -85,26 +85,31 @@
                       completion:(void (^)(INSearchCallHistoryIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchCallHistory:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  searchCallHistoryIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
 
  */
 
-- (void)resolveCallTypeForSearchCallHistory:(INSearchCallHistoryIntent *)intent
-                             withCompletion:(void (^)(INCallRecordTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallType(forSearchCallHistory:with:));
-
 - (void)resolveDateCreatedForSearchCallHistory:(INSearchCallHistoryIntent *)intent
                                 withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateCreated(forSearchCallHistory:with:));
 
 - (void)resolveRecipientForSearchCallHistory:(INSearchCallHistoryIntent *)intent
                               withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRecipient(forSearchCallHistory:with:));
 
+- (void)resolveCallTypeForSearchCallHistory:(INSearchCallHistoryIntent *)intent
+                             withCompletion:(void (^)(INCallRecordTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallType(forSearchCallHistory:with:)) API_DEPRECATED("resolveCallTypeForSearchCallHistory:withCompletion: is deprecated. Use resolveCallTypesForSearchCallHistory:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+- (void)resolveCallTypesForSearchCallHistory:(INSearchCallHistoryIntent *)intent
+                              withCompletion:(void (^)(INCallRecordTypeOptionsResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallTypes(forSearchCallHistory:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
+- (void)resolveUnseenForSearchCallHistory:(INSearchCallHistoryIntent *)intent
+                           withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveUnseen(forSearchCallHistory:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -7,6 +7,8 @@
 
 #import <Intents/INIntentResponse.h>
 
+@class INCallRecord;
+
 typedef NS_ENUM(NSInteger, INSearchCallHistoryIntentResponseCode) {
     INSearchCallHistoryIntentResponseCodeUnspecified = 0,
     INSearchCallHistoryIntentResponseCodeReady,
@@ -14,11 +16,13 @@
     INSearchCallHistoryIntentResponseCodeFailure,
     INSearchCallHistoryIntentResponseCodeFailureRequiringAppLaunch,
     INSearchCallHistoryIntentResponseCodeFailureAppConfigurationRequired,
-} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+    INSearchCallHistoryIntentResponseCodeInProgress API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)),
+    INSearchCallHistoryIntentResponseCodeSuccess API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)),
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INSearchCallHistoryIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
@@ -29,6 +33,8 @@
 - (instancetype)initWithCode:(INSearchCallHistoryIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, NS_NONATOMIC_IOSONLY) INSearchCallHistoryIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INCallRecord *> *callRecords API_AVAILABLE(ios(11.0), macosx(10.13));
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent_Deprecated.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent_Deprecated.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent_Deprecated.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,25 @@
+//
+//  INSearchCallHistoryIntent_Deprecated.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INCallRecordType.h>
+#import <Intents/INSearchCallHistoryIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INSearchCallHistoryIntent (Deprecated)
+
+- (instancetype)initWithCallType:(INCallRecordType)callType
+                     dateCreated:(nullable INDateComponentsRange *)dateCreated
+                       recipient:(nullable INPerson *)recipient
+                callCapabilities:(INCallCapabilityOptions)callCapabilities API_DEPRECATED("Use the designated initializer instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+// What type of call record to search for.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType callType API_DEPRECATED("Use callTypes instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -0,0 +1,107 @@
+//
+//  INSearchForAccountsIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INAccountType.h>
+#import <Intents/INBalanceType.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+@class INAccountTypeResolutionResult;
+@class INBalanceTypeResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INSearchForAccountsIntent : INIntent
+
+- (instancetype)initWithAccountNickname:(nullable INSpeakableString *)accountNickname
+                            accountType:(INAccountType)accountType
+                       organizationName:(nullable INSpeakableString *)organizationName
+                   requestedBalanceType:(INBalanceType)requestedBalanceType NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *accountNickname;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INAccountType accountType;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *organizationName;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INBalanceType requestedBalanceType;
+
+@end
+
+@class INSearchForAccountsIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INSearchForAccountsIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INSearchForAccountsIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INSearchForAccountsIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INSearchForAccountsIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSearchForAccountsIntentResponse
+ */
+
+- (void)handleSearchForAccounts:(INSearchForAccountsIntent *)intent
+                     completion:(void (^)(INSearchForAccountsIntentResponse *response))completion NS_SWIFT_NAME(handle(searchForAccounts:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INSearchForAccountsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSearchForAccountsIntentResponse
+
+ */
+
+- (void)confirmSearchForAccounts:(INSearchForAccountsIntent *)intent
+                      completion:(void (^)(INSearchForAccountsIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchForAccounts:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveAccountNicknameForSearchForAccounts:(INSearchForAccountsIntent *)intent
+                                    withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAccountNickname(forSearchForAccounts:with:));
+
+- (void)resolveAccountTypeForSearchForAccounts:(INSearchForAccountsIntent *)intent
+                                withCompletion:(void (^)(INAccountTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAccountType(forSearchForAccounts:with:));
+
+- (void)resolveOrganizationNameForSearchForAccounts:(INSearchForAccountsIntent *)intent
+                                     withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveOrganizationName(forSearchForAccounts:with:));
+
+- (void)resolveRequestedBalanceTypeForSearchForAccounts:(INSearchForAccountsIntent *)intent
+                                         withCompletion:(void (^)(INBalanceTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRequestedBalanceType(forSearchForAccounts:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,41 @@
+//
+//  INSearchForAccountsIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INPaymentAccount;
+
+typedef NS_ENUM(NSInteger, INSearchForAccountsIntentResponseCode) {
+    INSearchForAccountsIntentResponseCodeUnspecified = 0,
+    INSearchForAccountsIntentResponseCodeReady,
+    INSearchForAccountsIntentResponseCodeInProgress,
+    INSearchForAccountsIntentResponseCodeSuccess,
+    INSearchForAccountsIntentResponseCodeFailure,
+    INSearchForAccountsIntentResponseCodeFailureRequiringAppLaunch,
+    INSearchForAccountsIntentResponseCodeFailureCredentialsUnverified,
+    INSearchForAccountsIntentResponseCodeFailureAccountNotFound,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INSearchForAccountsIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSearchForAccountsIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSearchForAccountsIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPaymentAccount *> *accounts;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntent.h	2017-02-17 20:08:15.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForBillsIntent.h	2017-05-25 05:45:58.000000000 -0400
@@ -45,8 +45,7 @@
 @class INSearchForBillsIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSearchForBillsIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSearchForBillsIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -57,12 +56,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSearchForBillsIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSearchForBillsIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  searchForBillsIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSearchForBillsIntentResponse containing the details of the result of having executed the intent
 
  @see  INSearchForBillsIntentResponse
@@ -74,11 +71,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  searchForBillsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSearchForBillsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSearchForBillsIntentResponse
@@ -89,11 +85,10 @@
                    completion:(void (^)(INSearchForBillsIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchForBills:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  searchForBillsIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h	2017-02-17 18:28:34.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h	2017-05-19 21:34:50.000000000 -0400
@@ -17,10 +17,12 @@
 @class INDateComponentsRange;
 @class INDateComponentsRangeResolutionResult;
 @class INStringResolutionResult;
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2))
 @interface INSearchForMessagesIntent : INIntent
 
 - (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
@@ -30,7 +32,7 @@
                      dateTimeRange:(nullable INDateComponentsRange *)dateTimeRange
                        identifiers:(nullable NSArray<NSString *> *)identifiers
            notificationIdentifiers:(nullable NSArray<NSString *> *)notificationIdentifiers
-                        groupNames:(nullable NSArray<NSString *> *)groupNames NS_DESIGNATED_INITIALIZER;
+               speakableGroupNames:(nullable NSArray<INSpeakableString *> *)speakableGroupNames NS_DESIGNATED_INITIALIZER;
 
 // Contact that received the messages to be found.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
@@ -61,32 +63,29 @@
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator notificationIdentifiersOperator;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *groupNames;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INSpeakableString *> *speakableGroupNames API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator groupNamesOperator;
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator speakableGroupNamesOperator API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
 
 @class INSearchForMessagesIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSearchForMessagesIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSearchForMessagesIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2))
 @protocol INSearchForMessagesIntentHandling <NSObject>
 
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSearchForMessagesIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSearchForMessagesIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  searchForMessagesIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSearchForMessagesIntentResponse containing the details of the result of having executed the intent
 
  @see  INSearchForMessagesIntentResponse
@@ -98,11 +97,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  searchForMessagesIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSearchForMessagesIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSearchForMessagesIntentResponse
@@ -113,11 +111,10 @@
                       completion:(void (^)(INSearchForMessagesIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchForMessages:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  searchForMessagesIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
@@ -137,7 +134,10 @@
                                   withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateTimeRange(forSearchForMessages:with:));
 
 - (void)resolveGroupNamesForSearchForMessages:(INSearchForMessagesIntent *)intent
-                               withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveGroupNames(forSearchForMessages:with:));
+                               withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResult))completion NS_SWIFT_NAME(resolveGroupNames(forSearchForMessages:with:)) API_DEPRECATED("resolveGroupNamesForSearchForMessages:withCompletion: is deprecated. Use resolveSpeakableGroupNamesForSearchForMessages:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+- (void)resolveSpeakableGroupNamesForSearchForMessages:(INSearchForMessagesIntent *)intent
+                                        withCompletion:(void (^)(NSArray<INSpeakableStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveSpeakableGroupNames(forSearchForMessages:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -17,11 +17,12 @@
     INSearchForMessagesIntentResponseCodeFailure,
     INSearchForMessagesIntentResponseCodeFailureRequiringAppLaunch,
     INSearchForMessagesIntentResponseCodeFailureMessageServiceNotAvailable,
-} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+    INSearchForMessagesIntentResponseCodeFailureMessageTooManyResults,
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INSearchForMessagesIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent_Deprecated.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent_Deprecated.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent_Deprecated.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  INRequestRideIntent_Deprecated.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INSearchForMessagesIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INSearchForMessagesIntent (DeprecatedSearchForMessages)
+
+- (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
+                           senders:(nullable NSArray<INPerson *> *)senders
+                       searchTerms:(nullable NSArray<NSString *> *)searchTerms
+                        attributes:(INMessageAttributeOptions)attributes
+                     dateTimeRange:(nullable INDateComponentsRange *)dateTimeRange
+                       identifiers:(nullable NSArray<NSString *> *)identifiers
+           notificationIdentifiers:(nullable NSArray<NSString *> *)notificationIdentifiers
+                        groupNames:(nullable NSArray<NSString *> *)groupNames API_DEPRECATED("Use the designated initializer instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *groupNames API_DEPRECATED("Use speakableGroupNames instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator groupNamesOperator API_DEPRECATED("Use speakableGroupNamesOperator instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -0,0 +1,140 @@
+//
+//  INSearchForNotebookItemsIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INDateSearchType.h>
+#import <Intents/INLocationSearchType.h>
+#import <Intents/INNotebookItemType.h>
+#import <Intents/INTaskStatus.h>
+
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
+@class INStringResolutionResult;
+@class INNotebookItemTypeResolutionResult;
+@class INTaskStatusResolutionResult;
+@class CLPlacemark;
+@class INPlacemarkResolutionResult;
+@class INLocationSearchTypeResolutionResult;
+@class INDateComponentsRange;
+@class INDateComponentsRangeResolutionResult;
+@class INDateSearchTypeResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INSearchForNotebookItemsIntent : INIntent
+
+- (instancetype)initWithTitle:(nullable INSpeakableString *)title
+                      content:(nullable NSString *)content
+                     itemType:(INNotebookItemType)itemType
+                       status:(INTaskStatus)status
+                     location:(nullable CLPlacemark *)location
+           locationSearchType:(INLocationSearchType)locationSearchType
+                     dateTime:(nullable INDateComponentsRange *)dateTime
+               dateSearchType:(INDateSearchType)dateSearchType NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *title;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *content;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INNotebookItemType itemType;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INTaskStatus status;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *location;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INLocationSearchType locationSearchType;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dateTime;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INDateSearchType dateSearchType;
+
+@end
+
+@class INSearchForNotebookItemsIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INSearchForNotebookItemsIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INSearchForNotebookItemsIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INSearchForNotebookItemsIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INSearchForNotebookItemsIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSearchForNotebookItemsIntentResponse
+ */
+
+- (void)handleSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                          completion:(void (^)(INSearchForNotebookItemsIntentResponse *response))completion NS_SWIFT_NAME(handle(searchForNotebookItems:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INSearchForNotebookItemsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSearchForNotebookItemsIntentResponse
+
+ */
+
+- (void)confirmSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                           completion:(void (^)(INSearchForNotebookItemsIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchForNotebookItems:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveTitleForSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                               withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTitle(forSearchForNotebookItems:with:));
+
+- (void)resolveContentForSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                                 withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveContent(forSearchForNotebookItems:with:));
+
+- (void)resolveItemTypeForSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                                  withCompletion:(void (^)(INNotebookItemTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveItemType(forSearchForNotebookItems:with:));
+
+- (void)resolveStatusForSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                                withCompletion:(void (^)(INTaskStatusResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveStatus(forSearchForNotebookItems:with:));
+
+- (void)resolveLocationForSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                                  withCompletion:(void (^)(INPlacemarkResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveLocation(forSearchForNotebookItems:with:));
+
+- (void)resolveLocationSearchTypeForSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                                            withCompletion:(void (^)(INLocationSearchTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveLocationSearchType(forSearchForNotebookItems:with:));
+
+- (void)resolveDateTimeForSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                                  withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateTime(forSearchForNotebookItems:with:));
+
+- (void)resolveDateSearchTypeForSearchForNotebookItems:(INSearchForNotebookItemsIntent *)intent
+                                        withCompletion:(void (^)(INDateSearchTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateSearchType(forSearchForNotebookItems:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,49 @@
+//
+//  INSearchForNotebookItemsIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+#import <Intents/INSortType.h>
+
+@class INNote;
+@class INTaskList;
+@class INTask;
+
+typedef NS_ENUM(NSInteger, INSearchForNotebookItemsIntentResponseCode) {
+    INSearchForNotebookItemsIntentResponseCodeUnspecified = 0,
+    INSearchForNotebookItemsIntentResponseCodeReady,
+    INSearchForNotebookItemsIntentResponseCodeInProgress,
+    INSearchForNotebookItemsIntentResponseCodeSuccess,
+    INSearchForNotebookItemsIntentResponseCodeFailure,
+    INSearchForNotebookItemsIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INSearchForNotebookItemsIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSearchForNotebookItemsIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSearchForNotebookItemsIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INNote *> *notes;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INTaskList *> *taskLists;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INTask *> *tasks;
+
+@property (readwrite, NS_NONATOMIC_IOSONLY) INSortType sortType;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h	2017-02-17 19:59:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -65,8 +65,7 @@
 @class INSearchForPhotosIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSearchForPhotosIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSearchForPhotosIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -77,12 +76,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSearchForPhotosIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSearchForPhotosIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  searchForPhotosIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSearchForPhotosIntentResponse containing the details of the result of having executed the intent
 
  @see  INSearchForPhotosIntentResponse
@@ -94,11 +91,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  searchForPhotosIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSearchForPhotosIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSearchForPhotosIntentResponse
@@ -109,11 +105,10 @@
                     completion:(void (^)(INSearchForPhotosIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchForPhotos:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  searchForPhotosIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
@@ -129,6 +124,9 @@
 - (void)resolveAlbumNameForSearchForPhotos:(INSearchForPhotosIntent *)intent
                             withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAlbumName(forSearchForPhotos:with:));
 
+- (void)resolveSearchTermsForSearchForPhotos:(INSearchForPhotosIntent *)intent
+                              withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveSearchTerms(forSearchForPhotos:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
 - (void)resolvePeopleInPhotoForSearchForPhotos:(INSearchForPhotosIntent *)intent
                                 withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolvePeopleInPhoto(forSearchForPhotos:with:));
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -14,11 +14,12 @@
     INSearchForPhotosIntentResponseCodeFailure,
     INSearchForPhotosIntentResponseCodeFailureRequiringAppLaunch,
     INSearchForPhotosIntentResponseCodeFailureAppConfigurationRequired,
-} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INSearchForPhotosIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	2017-02-17 18:28:34.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	2017-05-25 05:45:58.000000000 -0400
@@ -11,15 +11,18 @@
 @class INPerson;
 @class INPersonResolutionResult;
 @class INStringResolutionResult;
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INSendMessageIntent : INIntent
 
 - (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
                            content:(nullable NSString *)content
-                         groupName:(nullable NSString *)groupName
+                speakableGroupName:(nullable INSpeakableString *)speakableGroupName
+            conversationIdentifier:(nullable NSString *)conversationIdentifier
                        serviceName:(nullable NSString *)serviceName
                             sender:(nullable INPerson *)sender NS_DESIGNATED_INITIALIZER;
 
@@ -29,7 +32,9 @@
 // Body text of the message.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *content;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *groupName;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *speakableGroupName API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *conversationIdentifier API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 // Specified service for the message.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *serviceName;
@@ -42,23 +47,20 @@
 @class INSendMessageIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSendMessageIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSendMessageIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2))
 @protocol INSendMessageIntentHandling <NSObject>
 
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSendMessageIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSendMessageIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  sendMessageIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSendMessageIntentResponse containing the details of the result of having executed the intent
 
  @see  INSendMessageIntentResponse
@@ -70,11 +72,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  sendMessageIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSendMessageIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSendMessageIntentResponse
@@ -85,11 +86,10 @@
                 completion:(void (^)(INSendMessageIntentResponse *response))completion NS_SWIFT_NAME(confirm(sendMessage:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  sendMessageIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
@@ -103,7 +103,10 @@
                       withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveContent(forSendMessage:with:));
 
 - (void)resolveGroupNameForSendMessage:(INSendMessageIntent *)intent
-                        withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGroupName(forSendMessage:with:));
+                        withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGroupName(forSendMessage:with:)) API_DEPRECATED("resolveGroupNameForSendMessage:withCompletion: is deprecated. Use resolveSpeakableGroupNameForSendMessage:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+- (void)resolveSpeakableGroupNameForSendMessage:(INSendMessageIntent *)intent
+                                 withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSpeakableGroupName(forSendMessage:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -7,6 +7,8 @@
 
 #import <Intents/INIntentResponse.h>
 
+@class INMessage;
+
 typedef NS_ENUM(NSInteger, INSendMessageIntentResponseCode) {
     INSendMessageIntentResponseCodeUnspecified = 0,
     INSendMessageIntentResponseCodeReady,
@@ -15,11 +17,11 @@
     INSendMessageIntentResponseCodeFailure,
     INSendMessageIntentResponseCodeFailureRequiringAppLaunch,
     INSendMessageIntentResponseCodeFailureMessageServiceNotAvailable,
-} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INSendMessageIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
@@ -30,6 +32,8 @@
 - (instancetype)initWithCode:(INSendMessageIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, NS_NONATOMIC_IOSONLY) INSendMessageIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INMessage *sentMessage API_AVAILABLE(ios(10.3), watchos(3.2), macosx(10.13));
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent_Deprecated.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent_Deprecated.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent_Deprecated.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,24 @@
+//
+//  INRequestRideIntent_Deprecated.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INSendMessageIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INSendMessageIntent (Deprecated)
+
+- (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
+                           content:(nullable NSString *)content
+                         groupName:(nullable NSString *)groupName
+                       serviceName:(nullable NSString *)serviceName
+                            sender:(nullable INPerson *)sender API_DEPRECATED("Use the designated initializer instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *groupName API_DEPRECATED("Use speakableGroupNames instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentCurrencyAmountResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentCurrencyAmountResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentCurrencyAmountResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentCurrencyAmountResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  INSendPaymentCurrencyAmountResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INCurrencyAmountResolutionResult.h>
+
+typedef NS_ENUM(NSInteger, INSendPaymentCurrencyAmountUnsupportedReason) {
+    INSendPaymentCurrencyAmountUnsupportedReasonPaymentsAmountBelowMinimum = 1,
+    INSendPaymentCurrencyAmountUnsupportedReasonPaymentsAmountAboveMaximum,
+    INSendPaymentCurrencyAmountUnsupportedReasonPaymentsCurrencyUnsupported,
+} API_AVAILABLE(ios(11.0), watchos(4.0));
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INSendPaymentCurrencyAmountResolutionResult : INCurrencyAmountResolutionResult
+
++ (instancetype)unsupportedForReason:(INSendPaymentCurrencyAmountUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
+
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntent.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntent.h	2017-05-20 02:04:51.000000000 -0400
@@ -10,8 +10,10 @@
 
 @class INPerson;
 @class INPersonResolutionResult;
+@class INSendPaymentPayeeResolutionResult;
 @class INCurrencyAmount;
 @class INCurrencyAmountResolutionResult;
+@class INSendPaymentCurrencyAmountResolutionResult;
 @class INStringResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
@@ -35,8 +37,7 @@
 @class INSendPaymentIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSendPaymentIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSendPaymentIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -47,12 +48,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSendPaymentIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSendPaymentIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  sendPaymentIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSendPaymentIntentResponse containing the details of the result of having executed the intent
 
  @see  INSendPaymentIntentResponse
@@ -64,11 +63,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  sendPaymentIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSendPaymentIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSendPaymentIntentResponse
@@ -79,11 +77,10 @@
                 completion:(void (^)(INSendPaymentIntentResponse *response))completion NS_SWIFT_NAME(confirm(sendPayment:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  sendPaymentIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
@@ -91,10 +88,16 @@
  */
 
 - (void)resolvePayeeForSendPayment:(INSendPaymentIntent *)intent
-                    withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePayee(forSendPayment:with:));
+                    withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePayee(forSendPayment:with:)) API_DEPRECATED("resolvePayeeForSendPayment:withCompletion: is deprecated. Use resolvePayeeForSendPayment:completion: instead", ios(10.0, 11.0), watchos(3.2, 4.0));
+
+- (void)resolvePayeeForSendPayment:(INSendPaymentIntent *)intent
+                        completion:(void (^)(INSendPaymentPayeeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolvePayee(forSendPayment:with:)) API_AVAILABLE(ios(11.0), watchos(4.0));
+
+- (void)resolveCurrencyAmountForSendPayment:(INSendPaymentIntent *)intent
+                             withCompletion:(void (^)(INCurrencyAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCurrencyAmount(forSendPayment:with:)) API_DEPRECATED("resolveCurrencyAmountForSendPayment:withCompletion: is deprecated. Use resolveCurrencyAmountForSendPayment:completion: instead", ios(10.0, 11.0), watchos(3.2, 4.0));
 
 - (void)resolveCurrencyAmountForSendPayment:(INSendPaymentIntent *)intent
-                             withCompletion:(void (^)(INCurrencyAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCurrencyAmount(forSendPayment:with:));
+                                 completion:(void (^)(INSendPaymentCurrencyAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCurrencyAmount(forSendPayment:with:)) API_AVAILABLE(ios(11.0), watchos(4.0));
 
 - (void)resolveNoteForSendPayment:(INSendPaymentIntent *)intent
                    withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveNote(forSendPayment:with:));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntentResponse.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -22,6 +22,7 @@
     INSendPaymentIntentResponseCodeFailurePaymentsCurrencyUnsupported,
     INSendPaymentIntentResponseCodeFailureInsufficientFunds,
     INSendPaymentIntentResponseCodeFailureNoBankAccount,
+    INSendPaymentIntentResponseCodeFailureNotEligible,
 } API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentPayeeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentPayeeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentPayeeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentPayeeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  INSendPaymentPayeeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INPersonResolutionResult.h>
+
+typedef NS_ENUM(NSInteger, INSendPaymentPayeeUnsupportedReason) {
+    INSendPaymentPayeeUnsupportedReasonCredentialsUnverified = 1,
+    INSendPaymentPayeeUnsupportedReasonInsufficientFunds,
+    INSendPaymentPayeeUnsupportedReasonNoAccount,
+} API_AVAILABLE(ios(11.0), watchos(4.0));
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INSendPaymentPayeeResolutionResult : INPersonResolutionResult
+
++ (instancetype)unsupportedForReason:(INSendPaymentPayeeUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
+
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,70 @@
+//
+//  INSendRideFeedbackIntent.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+
+@class INSendRideFeedbackIntentResponse, INCurrencyAmount;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macos)
+@interface INSendRideFeedbackIntent : INIntent
+
+- (id)init NS_UNAVAILABLE;
+
+- (instancetype)initWithRideIdentifier:(NSString *)rideIdentifier NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(11.0), watchos(4.0));
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *rideIdentifier; // Specifies the identifier of the ride to send feedback for.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *rating; // Will be between 0 and 10 inclusive.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *tip;
+
+@end
+
+/*!
+ @abstract Protocol to declare support for handling an INSendRideFeedbackIntent. By implementing this protocol, a class can provide logic for confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The handling method is always called last, after confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macos)
+@protocol INSendRideFeedbackIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INSendRideFeedbackIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+ 
+ @param  sendRideFeedbackintent The input intent
+ @param  completion The response handling block takes a INSendRideFeedbackIntentResponse containing the details of the result of having executed the intent
+ 
+ @see  INSendRideFeedbackIntentResponse
+ */
+
+- (void)handleSendRideFeedback:(INSendRideFeedbackIntent *)sendRideFeedbackintent
+                    completion:(void (^)(INSendRideFeedbackIntentResponse *response))completion NS_SWIFT_NAME(handle(sendRideFeedback:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will not allow calling of the handle method.
+ 
+ @param  sendRideFeedbackIntent The input intent
+ @param  completion The response block contains an INSendRideFeedbackIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+ 
+ @see INSendRideFeedbackIntentResponse
+ 
+ */
+
+- (void)confirmSendRideFeedback:(INSendRideFeedbackIntent *)sendRideFeedbackIntent
+                     completion:(void (^)(INSendRideFeedbackIntentResponse *response))completion NS_SWIFT_NAME(confirm(sendRideFeedback:completion:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,34 @@
+//
+//  INSendRideFeedbackIntentResponse.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INSendRideFeedbackIntentResponseCode) {
+    INSendRideFeedbackIntentResponseCodeUnspecified = 0,
+    INSendRideFeedbackIntentResponseCodeReady,
+    INSendRideFeedbackIntentResponseCodeSuccess,
+    INSendRideFeedbackIntentResponseCodeFailure,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macos);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macos)
+@interface INSendRideFeedbackIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSendRideFeedbackIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSendRideFeedbackIntentResponseCode code;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntent.h	2016-10-29 03:23:06.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetAudioSourceInCarIntent.h	2017-05-25 05:45:58.000000000 -0400
@@ -32,8 +32,7 @@
 @class INSetAudioSourceInCarIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSetAudioSourceInCarIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSetAudioSourceInCarIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -44,12 +43,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSetAudioSourceInCarIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSetAudioSourceInCarIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  setAudioSourceInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSetAudioSourceInCarIntentResponse containing the details of the result of having executed the intent
 
  @see  INSetAudioSourceInCarIntentResponse
@@ -61,11 +58,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  setAudioSourceInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSetAudioSourceInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSetAudioSourceInCarIntentResponse
@@ -76,11 +72,10 @@
                         completion:(void (^)(INSetAudioSourceInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setAudioSourceInCar:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  setAudioSourceInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntent.h	2017-02-17 20:08:15.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetCarLockStatusIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -30,8 +30,7 @@
 @class INSetCarLockStatusIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSetCarLockStatusIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSetCarLockStatusIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -42,12 +41,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSetCarLockStatusIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSetCarLockStatusIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  setCarLockStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSetCarLockStatusIntentResponse containing the details of the result of having executed the intent
 
  @see  INSetCarLockStatusIntentResponse
@@ -59,11 +56,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  setCarLockStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSetCarLockStatusIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSetCarLockStatusIntentResponse
@@ -74,11 +70,10 @@
                      completion:(void (^)(INSetCarLockStatusIntentResponse *response))completion NS_SWIFT_NAME(confirm(setCarLockStatus:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  setCarLockStatusIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntent.h	2016-10-29 03:43:43.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetClimateSettingsInCarIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -65,8 +65,7 @@
 @class INSetClimateSettingsInCarIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSetClimateSettingsInCarIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSetClimateSettingsInCarIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -77,12 +76,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSetClimateSettingsInCarIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSetClimateSettingsInCarIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  setClimateSettingsInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSetClimateSettingsInCarIntentResponse containing the details of the result of having executed the intent
 
  @see  INSetClimateSettingsInCarIntentResponse
@@ -94,11 +91,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  setClimateSettingsInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSetClimateSettingsInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSetClimateSettingsInCarIntentResponse
@@ -109,11 +105,10 @@
                             completion:(void (^)(INSetClimateSettingsInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setClimateSettingsInCar:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  setClimateSettingsInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntent.h	2016-10-29 03:23:05.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetDefrosterSettingsInCarIntent.h	2017-05-25 05:45:58.000000000 -0400
@@ -31,8 +31,7 @@
 @class INSetDefrosterSettingsInCarIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSetDefrosterSettingsInCarIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSetDefrosterSettingsInCarIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -43,12 +42,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSetDefrosterSettingsInCarIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSetDefrosterSettingsInCarIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  setDefrosterSettingsInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSetDefrosterSettingsInCarIntentResponse containing the details of the result of having executed the intent
 
  @see  INSetDefrosterSettingsInCarIntentResponse
@@ -60,11 +57,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  setDefrosterSettingsInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSetDefrosterSettingsInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSetDefrosterSettingsInCarIntentResponse
@@ -75,11 +71,10 @@
                               completion:(void (^)(INSetDefrosterSettingsInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setDefrosterSettingsInCar:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  setDefrosterSettingsInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -15,7 +15,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0))
+API_AVAILABLE(ios(10.0))
 API_UNAVAILABLE(watchos)
 @interface INSetMessageAttributeIntent : INIntent
 
@@ -31,24 +31,21 @@
 @class INSetMessageAttributeIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSetMessageAttributeIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSetMessageAttributeIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(macosx(10.12), ios(10.0))
+API_AVAILABLE(ios(10.0))
 API_UNAVAILABLE(watchos)
 @protocol INSetMessageAttributeIntentHandling <NSObject>
 
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSetMessageAttributeIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSetMessageAttributeIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  setMessageAttributeIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSetMessageAttributeIntentResponse containing the details of the result of having executed the intent
 
  @see  INSetMessageAttributeIntentResponse
@@ -60,11 +57,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  setMessageAttributeIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSetMessageAttributeIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSetMessageAttributeIntentResponse
@@ -75,11 +71,10 @@
                         completion:(void (^)(INSetMessageAttributeIntentResponse *response))completion NS_SWIFT_NAME(confirm(setMessageAttribute:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  setMessageAttributeIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -16,11 +16,11 @@
     INSetMessageAttributeIntentResponseCodeFailureRequiringAppLaunch,
     INSetMessageAttributeIntentResponseCodeFailureMessageNotFound,
     INSetMessageAttributeIntentResponseCodeFailureMessageAttributeNotSet,
-} API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos);
+} API_AVAILABLE(ios(10.0), macosx(10.12)) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0))
+API_AVAILABLE(ios(10.0), macosx(10.12))
 API_UNAVAILABLE(watchos)
 @interface INSetMessageAttributeIntentResponse : INIntentResponse
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent.h	2016-10-29 03:43:42.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetProfileInCarIntent.h	2017-05-20 02:04:50.000000000 -0400
@@ -33,8 +33,7 @@
 @class INSetProfileInCarIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSetProfileInCarIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSetProfileInCarIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -45,12 +44,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSetProfileInCarIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSetProfileInCarIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  setProfileInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSetProfileInCarIntentResponse containing the details of the result of having executed the intent
 
  @see  INSetProfileInCarIntentResponse
@@ -62,11 +59,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  setProfileInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSetProfileInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSetProfileInCarIntentResponse
@@ -77,11 +73,10 @@
                     completion:(void (^)(INSetProfileInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setProfileInCar:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  setProfileInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
@@ -92,7 +87,7 @@
                                 withCompletion:(void (^)(INIntegerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileNumber(forSetProfileInCar:with:));
 
 - (void)resolveProfileNameForSetProfileInCar:(INSetProfileInCarIntent *)intent
-                              withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileName(forSetProfileInCar:with:))API_AVAILABLE(ios(10.2));
+                              withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveProfileName(forSetProfileInCar:with:)) API_AVAILABLE(ios(10.2));
 
 - (void)resolveDefaultProfileForSetProfileInCar:(INSetProfileInCarIntent *)intent
                                  withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDefaultProfile(forSetProfileInCar:with:));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntent.h	2016-10-29 03:43:43.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetRadioStationIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -42,8 +42,7 @@
 @class INSetRadioStationIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSetRadioStationIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSetRadioStationIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -54,12 +53,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSetRadioStationIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSetRadioStationIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  setRadioStationIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSetRadioStationIntentResponse containing the details of the result of having executed the intent
 
  @see  INSetRadioStationIntentResponse
@@ -71,11 +68,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  setRadioStationIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSetRadioStationIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSetRadioStationIntentResponse
@@ -86,11 +82,10 @@
                     completion:(void (^)(INSetRadioStationIntentResponse *response))completion NS_SWIFT_NAME(confirm(setRadioStation:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  setRadioStationIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntent.h	2016-10-29 03:43:43.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetSeatSettingsInCarIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -46,8 +46,7 @@
 @class INSetSeatSettingsInCarIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INSetSeatSettingsInCarIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INSetSeatSettingsInCarIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -58,12 +57,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INSetSeatSettingsInCarIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INSetSeatSettingsInCarIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  setSeatSettingsInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INSetSeatSettingsInCarIntentResponse containing the details of the result of having executed the intent
 
  @see  INSetSeatSettingsInCarIntentResponse
@@ -75,11 +72,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  setSeatSettingsInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INSetSeatSettingsInCarIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSetSeatSettingsInCarIntentResponse
@@ -90,11 +86,10 @@
                          completion:(void (^)(INSetSeatSettingsInCarIntentResponse *response))completion NS_SWIFT_NAME(confirm(setSeatSettingsInCar:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  setSeatSettingsInCarIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -0,0 +1,109 @@
+//
+//  INSetTaskAttributeIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INTaskStatus.h>
+
+@class INTask;
+@class INTaskResolutionResult;
+@class INTaskStatusResolutionResult;
+@class INSpatialEventTrigger;
+@class INSpatialEventTriggerResolutionResult;
+@class INTemporalEventTrigger;
+@class INTemporalEventTriggerResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INSetTaskAttributeIntent : INIntent
+
+- (instancetype)initWithTargetTask:(nullable INTask *)targetTask
+                            status:(INTaskStatus)status
+               spatialEventTrigger:(nullable INSpatialEventTrigger *)spatialEventTrigger
+              temporalEventTrigger:(nullable INTemporalEventTrigger *)temporalEventTrigger NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INTask *targetTask;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INTaskStatus status;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpatialEventTrigger *spatialEventTrigger;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INTemporalEventTrigger *temporalEventTrigger;
+
+@end
+
+@class INSetTaskAttributeIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INSetTaskAttributeIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INSetTaskAttributeIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INSetTaskAttributeIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INSetTaskAttributeIntentResponse containing the details of the result of having executed the intent
+
+ @see  INSetTaskAttributeIntentResponse
+ */
+
+- (void)handleSetTaskAttribute:(INSetTaskAttributeIntent *)intent
+                    completion:(void (^)(INSetTaskAttributeIntentResponse *response))completion NS_SWIFT_NAME(handle(setTaskAttribute:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INSetTaskAttributeIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INSetTaskAttributeIntentResponse
+
+ */
+
+- (void)confirmSetTaskAttribute:(INSetTaskAttributeIntent *)intent
+                     completion:(void (^)(INSetTaskAttributeIntentResponse *response))completion NS_SWIFT_NAME(confirm(setTaskAttribute:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveTargetTaskForSetTaskAttribute:(INSetTaskAttributeIntent *)intent
+                              withCompletion:(void (^)(INTaskResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTargetTask(forSetTaskAttribute:with:));
+
+- (void)resolveStatusForSetTaskAttribute:(INSetTaskAttributeIntent *)intent
+                          withCompletion:(void (^)(INTaskStatusResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveStatus(forSetTaskAttribute:with:));
+
+- (void)resolveSpatialEventTriggerForSetTaskAttribute:(INSetTaskAttributeIntent *)intent
+                                       withCompletion:(void (^)(INSpatialEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSpatialEventTrigger(forSetTaskAttribute:with:));
+
+- (void)resolveTemporalEventTriggerForSetTaskAttribute:(INSetTaskAttributeIntent *)intent
+                                        withCompletion:(void (^)(INTemporalEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTemporalEventTrigger(forSetTaskAttribute:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetTaskAttributeIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  INSetTaskAttributeIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INTask;
+
+typedef NS_ENUM(NSInteger, INSetTaskAttributeIntentResponseCode) {
+    INSetTaskAttributeIntentResponseCodeUnspecified = 0,
+    INSetTaskAttributeIntentResponseCodeReady,
+    INSetTaskAttributeIntentResponseCodeInProgress,
+    INSetTaskAttributeIntentResponseCodeSuccess,
+    INSetTaskAttributeIntentResponseCodeFailure,
+    INSetTaskAttributeIntentResponseCodeFailureRequiringAppLaunch,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INSetTaskAttributeIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INSetTaskAttributeIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INSetTaskAttributeIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INTask *modifiedTask;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSortType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSortType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSortType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSortType.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  INSortType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INSortType_h
+#define INSortType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INSortType) {
+    INSortTypeUnknown = 0,
+    INSortTypeAsIs,
+    INSortTypeByDate,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INSortType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEvent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEvent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEvent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEvent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  INSpatialEvent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INSpatialEvent_h
+#define INSpatialEvent_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INSpatialEvent) {
+    INSpatialEventUnknown = 0,
+    INSpatialEventArrive,
+    INSpatialEventDepart,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INSpatialEvent_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,25 @@
+//
+//  INSpatialEventTrigger.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INSpatialEvent.h>
+
+@class CLPlacemark;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INSpatialEventTrigger : NSObject
+
+- (instancetype)initWithPlacemark:(CLPlacemark *)placemark event:(INSpatialEvent)event;
+
+@property (readonly) CLPlacemark *placemark;
+@property (readonly) INSpatialEvent event;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTriggerResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTriggerResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTriggerResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTriggerResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  INSpatialEventTriggerResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INSpatialEventTrigger;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INSpatialEventTriggerResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given spatialEventTrigger. The resolvedSpatialEventTriggers can be different than the original spatialEventTrigger. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedSpatialEventTrigger:(INSpatialEventTrigger *)resolvedSpatialEventTrigger NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided spatialEventTriggers.
++ (instancetype)disambiguationWithSpatialEventTriggersToDisambiguate:(NSArray<INSpatialEventTrigger *> *)spatialEventTriggersToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the spatialEventTrigger with which the user wants to continue.
++ (instancetype)confirmationRequiredWithSpatialEventTriggerToConfirm:(nullable INSpatialEventTrigger *)spatialEventTriggerToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h	2016-09-28 03:41:01.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h	2017-05-20 02:24:24.000000000 -0400
@@ -9,8 +9,14 @@
 
 @protocol INSpeakable <NSObject>
 
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *spokenPhrase;
+@property (readonly, nonnull, NS_NONATOMIC_IOSONLY) NSString *spokenPhrase;
 @property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *pronunciationHint;
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *vocabularyIdentifier;
+
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSArray<id<INSpeakable>> *alternativeSpeakableMatches;
+
+@optional
+
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier API_DEPRECATED("Please use vocabularyIdentifier", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	2017-05-20 02:24:24.000000000 -0400
@@ -16,9 +16,13 @@
 
 - (instancetype)init NS_UNAVAILABLE;
 
+- (instancetype)initWithVocabularyIdentifier:(NSString *)vocabularyIdentifier
+                                spokenPhrase:(NSString *)spokenPhrase
+                           pronunciationHint:(nullable NSString *)pronunciationHint NS_DESIGNATED_INITIALIZER;
+
 - (instancetype)initWithIdentifier:(NSString *)identifier
                       spokenPhrase:(NSString *)spokenPhrase
-                 pronunciationHint:(nullable NSString *)pronunciationHint NS_DESIGNATED_INITIALIZER;
+                 pronunciationHint:(nullable NSString *)pronunciationHint API_DEPRECATED("Please use -initWithVocabularyIdentifier:spokenPhrase:pronunciationHint:", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
 
 - (instancetype)initWithSpokenPhrase:(NSString *)spokenPhrase API_AVAILABLE(ios(10.2), macosx(10.12.2));
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h	2017-05-20 02:04:50.000000000 -0400
@@ -8,15 +8,21 @@
 #import <Intents/INIntent.h>
 #import <Intents/INIntentResolutionResult.h>
 
+#import <Intents/INCallDestinationType.h>
+
+@class INCallDestinationTypeResolutionResult;
 @class INPerson;
 @class INPersonResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INStartAudioCallIntent : INIntent
 
-- (instancetype)initWithContacts:(nullable NSArray<INPerson *> *)contacts NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithDestinationType:(INCallDestinationType)destinationType
+                               contacts:(nullable NSArray<INPerson *> *)contacts NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallDestinationType destinationType API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 // Recipients of the audio call.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *contacts;
@@ -26,23 +32,20 @@
 @class INStartAudioCallIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INStartAudioCallIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INStartAudioCallIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2))
 @protocol INStartAudioCallIntentHandling <NSObject>
 
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INStartAudioCallIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INStartAudioCallIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  startAudioCallIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INStartAudioCallIntentResponse containing the details of the result of having executed the intent
 
  @see  INStartAudioCallIntentResponse
@@ -54,11 +57,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  startAudioCallIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INStartAudioCallIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INStartAudioCallIntentResponse
@@ -69,17 +71,19 @@
                    completion:(void (^)(INStartAudioCallIntentResponse *response))completion NS_SWIFT_NAME(confirm(startAudioCall:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  startAudioCallIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
 
  */
 
+- (void)resolveDestinationTypeForStartAudioCall:(INStartAudioCallIntent *)intent
+                                 withCompletion:(void (^)(INCallDestinationTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDestinationType(forStartAudioCall:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
 - (void)resolveContactsForStartAudioCall:(INStartAudioCallIntent *)intent
                           withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveContacts(forStartAudioCall:with:));
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -15,11 +15,13 @@
     INStartAudioCallIntentResponseCodeFailureRequiringAppLaunch,
     INStartAudioCallIntentResponseCodeFailureAppConfigurationRequired,
     INStartAudioCallIntentResponseCodeFailureCallingServiceNotAvailable,
-} API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
+    INStartAudioCallIntentResponseCodeFailureContactNotSupportedByApp,
+    INStartAudioCallIntentResponseCodeFailureInvalidNumber API_AVAILABLE(ios(11.0), macosx(10.13)),
+} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INStartAudioCallIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent_Deprecated.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent_Deprecated.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent_Deprecated.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,18 @@
+//
+//  INStartAudioCallIntent_Deprecated.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INStartAudioCallIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INStartAudioCallIntent (Deprecated)
+
+- (instancetype)initWithContacts:(nullable NSArray<INPerson *> *)contacts API_DEPRECATED("Use the designated initializer instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h	2017-02-17 19:58:59.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h	2017-05-25 05:45:58.000000000 -0400
@@ -65,8 +65,7 @@
 @class INStartPhotoPlaybackIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INStartPhotoPlaybackIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INStartPhotoPlaybackIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -77,12 +76,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INStartPhotoPlaybackIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INStartPhotoPlaybackIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  startPhotoPlaybackIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INStartPhotoPlaybackIntentResponse containing the details of the result of having executed the intent
 
  @see  INStartPhotoPlaybackIntentResponse
@@ -94,11 +91,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  startPhotoPlaybackIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INStartPhotoPlaybackIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INStartPhotoPlaybackIntentResponse
@@ -109,11 +105,10 @@
                        completion:(void (^)(INStartPhotoPlaybackIntentResponse *response))completion NS_SWIFT_NAME(confirm(startPhotoPlayback:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  startPhotoPlaybackIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -14,11 +14,12 @@
     INStartPhotoPlaybackIntentResponseCodeFailure,
     INStartPhotoPlaybackIntentResponseCodeFailureRequiringAppLaunch,
     INStartPhotoPlaybackIntentResponseCodeFailureAppConfigurationRequired,
-} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INStartPhotoPlaybackIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -13,7 +13,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0))
+API_AVAILABLE(ios(10.0), macosx(10.12))
 API_UNAVAILABLE(watchos)
 @interface INStartVideoCallIntent : INIntent
 
@@ -27,24 +27,21 @@
 @class INStartVideoCallIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INStartVideoCallIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INStartVideoCallIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(macosx(10.12), ios(10.0))
+API_AVAILABLE(ios(10.0))
 API_UNAVAILABLE(watchos)
 @protocol INStartVideoCallIntentHandling <NSObject>
 
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INStartVideoCallIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INStartVideoCallIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  startVideoCallIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INStartVideoCallIntentResponse containing the details of the result of having executed the intent
 
  @see  INStartVideoCallIntentResponse
@@ -56,11 +53,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  startVideoCallIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INStartVideoCallIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INStartVideoCallIntentResponse
@@ -71,11 +67,10 @@
                    completion:(void (^)(INStartVideoCallIntentResponse *response))completion NS_SWIFT_NAME(confirm(startVideoCall:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  startVideoCallIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -15,11 +15,13 @@
     INStartVideoCallIntentResponseCodeFailureRequiringAppLaunch,
     INStartVideoCallIntentResponseCodeFailureAppConfigurationRequired,
     INStartVideoCallIntentResponseCodeFailureCallingServiceNotAvailable,
-} API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos);
+    INStartVideoCallIntentResponseCodeFailureContactNotSupportedByApp,
+    INStartVideoCallIntentResponseCodeFailureInvalidNumber API_AVAILABLE(ios(11.0), macosx(10.13)),
+} API_AVAILABLE(ios(10.0), macosx(10.12)) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.12), ios(10.0))
+API_AVAILABLE(ios(10.0), macosx(10.12))
 API_UNAVAILABLE(watchos)
 @interface INStartVideoCallIntentResponse : INIntentResponse
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntent.h	2017-02-17 20:08:15.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntent.h	2017-05-25 06:02:06.000000000 -0400
@@ -46,8 +46,7 @@
 @class INStartWorkoutIntentResponse;
 
 /*!
- @brief Protocol to declare support for handling an INStartWorkoutIntent 
- @abstract By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @abstract Protocol to declare support for handling an INStartWorkoutIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
@@ -58,12 +57,10 @@
 @required
 
 /*!
- @brief handling method
-
- @abstract Execute the task represented by the INStartWorkoutIntent that's passed in
+ @abstract Handling method - Execute the task represented by the INStartWorkoutIntent that's passed in
  @discussion Called to actually execute the intent. The app must return a response for this intent.
 
- @param  startWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response handling block takes a INStartWorkoutIntentResponse containing the details of the result of having executed the intent
 
  @see  INStartWorkoutIntentResponse
@@ -75,11 +72,10 @@
 @optional
 
 /*!
- @brief Confirmation method
- @abstract Validate that this intent is ready for the next step (i.e. handling)
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
 
- @param  startWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INStartWorkoutIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INStartWorkoutIntentResponse
@@ -90,11 +86,10 @@
                  completion:(void (^)(INStartWorkoutIntentResponse *response))completion NS_SWIFT_NAME(confirm(startWorkout:completion:));
 
 /*!
- @brief Resolution methods
- @abstract Determine if this intent is ready for the next step (confirmation)
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
  @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
 
- @param  startWorkoutIntent The input intent
+ @param  intent The input intent
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -10,11 +10,13 @@
 typedef NS_ENUM(NSInteger, INStartWorkoutIntentResponseCode) {
     INStartWorkoutIntentResponseCodeUnspecified = 0,
     INStartWorkoutIntentResponseCodeReady,
-    INStartWorkoutIntentResponseCodeContinueInApp,
+    INStartWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INStartWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INStartWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INStartWorkoutIntentResponseCodeFailure,
     INStartWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INStartWorkoutIntentResponseCodeFailureOngoingWorkout,
     INStartWorkoutIntentResponseCodeFailureNoMatchingWorkout,
+    INStartWorkoutIntentResponseCodeSuccess NS_EXTENSION_UNAVAILABLE("INStartWorkoutIntentResponseCodeSuccess is not available to extensions. This can only be returned from the app.") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
+    INStartWorkoutIntentResponseCodeHandleInApp API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos),
 } API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,33 @@
+//
+//  INTask.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INTaskStatus.h>
+#import <Intents/INTaskType.h>
+
+@class INSpatialEventTrigger;
+@class INTemporalEventTrigger;
+@class NSDateComponents;
+
+NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INTask : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)initWithTitle:(NSString *)title status:(INTaskStatus)status taskType:(INTaskType)taskType spatialEventTrigger:(nullable INSpatialEventTrigger *)spatialEventTrigger temporalEventTrigger:(nullable INTemporalEventTrigger *)temporalEventTrigger createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
+
+@property (readonly, copy) NSString *title;
+@property (readonly) INTaskStatus status;
+@property (readonly) INTaskType taskType;
+@property (readonly, copy, nullable) INSpatialEventTrigger *spatialEventTrigger;
+@property (readonly, copy, nullable) INTemporalEventTrigger *temporalEventTrigger;
+@property (readonly, copy, nullable) NSDateComponents *createdDateComponents;
+@property (readonly, copy, nullable) NSDateComponents *modifiedDateComponents;
+@property (readonly, copy, nullable) NSString *identifier;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  INTaskList.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INTask;
+@class NSDateComponents;
+
+NS_ASSUME_NONNULL_BEGIN
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INTaskList : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)initWithTitle:(NSString *)title tasks:(NSArray <INTask *> *)tasks groupName:(nullable NSString *)groupName createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
+
+@property (readonly, copy) NSString *title;
+@property (readonly, copy) NSArray <INTask *> *tasks;
+@property (readonly, copy, nullable) NSString *groupName;
+@property (readonly, copy, nullable) NSDateComponents *createdDateComponents;
+@property (readonly, copy, nullable) NSDateComponents *modifiedDateComponents;
+@property (readonly, copy, nullable) NSString *identifier;
+
+@end
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskListResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskListResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskListResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskListResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  INTaskListResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INTaskList;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INTaskListResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given taskList. The resolvedTaskLists can be different than the original taskList. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedTaskList:(INTaskList *)resolvedTaskList NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided taskLists.
++ (instancetype)disambiguationWithTaskListsToDisambiguate:(NSArray<INTaskList *> *)taskListsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the taskList with which the user wants to continue.
++ (instancetype)confirmationRequiredWithTaskListToConfirm:(nullable INTaskList *)taskListToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  INTaskResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INTask;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INTaskResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given task. The resolvedTasks can be different than the original task. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedTask:(INTask *)resolvedTask NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided tasks.
++ (instancetype)disambiguationWithTasksToDisambiguate:(NSArray<INTask *> *)tasksToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the task with which the user wants to continue.
++ (instancetype)confirmationRequiredWithTaskToConfirm:(nullable INTask *)taskToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatus.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatus.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatus.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatus.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  INTaskStatus.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INTaskStatus_h
+#define INTaskStatus_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INTaskStatus) {
+    INTaskStatusUnknown = 0,
+    INTaskStatusNotCompleted,
+    INTaskStatusCompleted,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INTaskStatus_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatusResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatusResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatusResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatusResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INTaskStatusResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INTaskStatus.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INTaskStatusResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INTaskStatus. The resolvedValue can be different than the original INTaskStatus. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INTaskStatus)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INTaskStatus)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskType.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  INTaskType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INTaskType_h
+#define INTaskType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INTaskType) {
+    INTaskTypeUnknown = 0,
+    INTaskTypeNotCompletable,
+    INTaskTypeCompletable,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INTaskType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTrigger.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTrigger.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTrigger.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTrigger.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  INTemporalEventTrigger.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INDateComponentsRange;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INTemporalEventTrigger : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)initWithDateComponentsRange:(INDateComponentsRange *)dateComponentsRange;
+
+@property (readonly) INDateComponentsRange *dateComponentsRange;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTriggerResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTriggerResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTriggerResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTriggerResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  INTemporalEventTriggerResolutionResult.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INTemporalEventTrigger;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+@interface INTemporalEventTriggerResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given temporalEventTrigger. The resolvedTemporalEventTriggers can be different than the original temporalEventTrigger. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedTemporalEventTrigger:(INTemporalEventTrigger *)resolvedTemporalEventTrigger NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided temporalEventTriggers.
++ (instancetype)disambiguationWithTemporalEventTriggersToDisambiguate:(NSArray<INTemporalEventTrigger *> *)temporalEventTriggersToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the temporalEventTrigger with which the user wants to continue.
++ (instancetype)confirmationRequiredWithTemporalEventTriggerToConfirm:(nullable INTemporalEventTrigger *)temporalEventTriggerToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTextNoteContent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTextNoteContent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTextNoteContent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTextNoteContent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  INTextNoteContent.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INNoteContent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+@interface INTextNoteContent : INNoteContent <NSSecureCoding, NSCopying>
+
+- (instancetype)initWithText:(NSString *)text;
+
+// The text that comprises the note content
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *text;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntent.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,113 @@
+//
+//  INTransferMoneyIntent.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+@class INPaymentAccount;
+@class INPaymentAccountResolutionResult;
+@class INPaymentAmount;
+@class INPaymentAmountResolutionResult;
+@class INDateComponentsRange;
+@class INDateComponentsRangeResolutionResult;
+@class INStringResolutionResult;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INTransferMoneyIntent : INIntent
+
+- (instancetype)initWithFromAccount:(nullable INPaymentAccount *)fromAccount
+                          toAccount:(nullable INPaymentAccount *)toAccount
+                  transactionAmount:(nullable INPaymentAmount *)transactionAmount
+           transactionScheduledDate:(nullable INDateComponentsRange *)transactionScheduledDate
+                    transactionNote:(nullable NSString *)transactionNote NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAccount *fromAccount;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAccount *toAccount;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAmount *transactionAmount;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *transactionScheduledDate;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *transactionNote;
+
+@end
+
+@class INTransferMoneyIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INTransferMoneyIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@protocol INTransferMoneyIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INTransferMoneyIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INTransferMoneyIntentResponse containing the details of the result of having executed the intent
+
+ @see  INTransferMoneyIntentResponse
+ */
+
+- (void)handleTransferMoney:(INTransferMoneyIntent *)intent
+                 completion:(void (^)(INTransferMoneyIntentResponse *response))completion NS_SWIFT_NAME(handle(transferMoney:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INTransferMoneyIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INTransferMoneyIntentResponse
+
+ */
+
+- (void)confirmTransferMoney:(INTransferMoneyIntent *)intent
+                  completion:(void (^)(INTransferMoneyIntentResponse *response))completion NS_SWIFT_NAME(confirm(transferMoney:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+
+ */
+
+- (void)resolveFromAccountForTransferMoney:(INTransferMoneyIntent *)intent
+                            withCompletion:(void (^)(INPaymentAccountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveFromAccount(forTransferMoney:with:));
+
+- (void)resolveToAccountForTransferMoney:(INTransferMoneyIntent *)intent
+                          withCompletion:(void (^)(INPaymentAccountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveToAccount(forTransferMoney:with:));
+
+- (void)resolveTransactionAmountForTransferMoney:(INTransferMoneyIntent *)intent
+                                  withCompletion:(void (^)(INPaymentAmountResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTransactionAmount(forTransferMoney:with:));
+
+- (void)resolveTransactionScheduledDateForTransferMoney:(INTransferMoneyIntent *)intent
+                                         withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTransactionScheduledDate(forTransferMoney:with:));
+
+- (void)resolveTransactionNoteForTransferMoney:(INTransferMoneyIntent *)intent
+                                withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTransactionNote(forTransferMoney:with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntentResponse.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntentResponse.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntentResponse.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,51 @@
+//
+//  INTransferMoneyIntentResponse.h
+//  Intents
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+@class INPaymentAccount;
+@class INPaymentAmount;
+@class INDateComponentsRange;
+
+typedef NS_ENUM(NSInteger, INTransferMoneyIntentResponseCode) {
+    INTransferMoneyIntentResponseCodeUnspecified = 0,
+    INTransferMoneyIntentResponseCodeReady,
+    INTransferMoneyIntentResponseCodeInProgress,
+    INTransferMoneyIntentResponseCodeSuccess,
+    INTransferMoneyIntentResponseCodeFailure,
+    INTransferMoneyIntentResponseCodeFailureRequiringAppLaunch,
+    INTransferMoneyIntentResponseCodeFailureCredentialsUnverified,
+    INTransferMoneyIntentResponseCodeFailureInsufficientFunds,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INTransferMoneyIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INTransferMoneyIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INTransferMoneyIntentResponseCode code;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAccount *fromAccount;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAccount *toAccount;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentAmount *transactionAmount;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *transactionScheduledDate;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *transactionNote;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeType.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  INVisualCodeType.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#ifndef INVisualCodeType_h
+#define INVisualCodeType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INVisualCodeType) {
+    INVisualCodeTypeUnknown = 0,
+    INVisualCodeTypeContact,
+    INVisualCodeTypeRequestPayment,
+    INVisualCodeTypeSendPayment,
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
+
+#endif // INVisualCodeType_h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeTypeResolutionResult.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeTypeResolutionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeTypeResolutionResult.h	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INVisualCodeTypeResolutionResult.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INVisualCodeType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INVisualCodeTypeResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INVisualCodeType. The resolvedValue can be different than the original INVisualCodeType. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedValue:(INVisualCodeType)resolvedValue NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
++ (instancetype)confirmationRequiredWithValueToConfirm:(INVisualCodeType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	2017-02-17 18:28:35.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	2017-05-20 02:24:24.000000000 -0400
@@ -9,6 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@protocol INSpeakable;
+
 typedef NS_ENUM(NSInteger, INVocabularyStringType) {
     /// The name of a contact as a person will say it, for example “Jon Smith”, “Apple”.
     INVocabularyStringTypeContactName = 1,
@@ -38,6 +40,12 @@
     
     /// The name of an account nick name as a person will say it, for example “Checking”, “Rainy day savings”.
     INVocabularyStringTypePaymentsAccountNickname NS_ENUM_AVAILABLE_IOS(10_3),
+    
+    /// The title of a note, task, or task list as a person will say it; for example, "Grocery list" or "Weekly meeting minutes".
+    INVocabularyStringTypeNotebookItemTitle NS_ENUM_AVAILABLE_IOS(11_0) = 500,
+    
+    /// The name of the note or task list's group (folder, directory, account); for example, "iCloud" or "Shopping"
+    INVocabularyStringTypeNotebookItemGroupName NS_ENUM_AVAILABLE_IOS(11_0),
 } __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos, tvos)
@@ -51,6 +59,8 @@
 /// Any strings larger than 1024 bytes when encoded as UTF-16 (roughly 500 characters) will be discarded.
 - (void)setVocabularyStrings:(NSOrderedSet<NSString *> *)vocabulary ofType:(INVocabularyStringType)type NS_EXTENSION_UNAVAILABLE("INVocabulary is not available to extensions. The main app is responsible for providing all vocabulary.");
 
+- (void)setVocabulary:(NSOrderedSet<id<INSpeakable>> *)vocabulary ofType:(INVocabularyStringType)type API_AVAILABLE(ios(11.0)) NS_EXTENSION_UNAVAILABLE("INVocabulary is not available to extensions. The main app is responsible for providing all vocabulary.");
+
 /// Removes all vocabulary strings for every INVocabularyStringType the calling app has previously registered.
 - (void)removeAllVocabularyStrings NS_EXTENSION_UNAVAILABLE("INVocabulary is not available to extensions. The main app is responsible for providing all vocabulary.");
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2017-05-20 02:24:24.000000000 -0400
@@ -0,0 +1,18 @@
+---
+Name: Intents
+Tags:
+- Name: INIntentErrorCode
+  NSErrorDomain: INIntentErrorDomain
+Classes:
+- Name: INRequestRideIntent
+  Methods:
+  - Selector: 'initWithPickupLocation:dropOffLocation:rideOptionName:partySize:paymentMethod:'
+    MethodKind: Instance
+    SwiftPrivate: true
+SwiftVersions:
+- Version: 3
+  Protocols:
+  - Name: INSpeakable
+    Properties:
+    - Name: spokenPhrase
+      Nullability: O
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2017-02-17 18:28:36.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2017-05-25 05:45:58.000000000 -0400
@@ -27,6 +27,7 @@
 #import <Intents/INDomainHandling.h>
 #import <Intents/INInteraction.h>
 #import <Intents/INSpeakable.h>
+#import <Intents/INParameter.h>
 
 // Intents & Intent Responses
 #import <Intents/INIntents.h>
@@ -43,6 +44,7 @@
 #import <Intents/INPaymentMethod.h>
 #import <Intents/INPaymentMethodType.h>
 #import <Intents/INPerson.h>
+#import <Intents/INRecurrenceRule.h>
 #import <Intents/INSpeakableString.h>
 #import <Intents/INPersonHandleLabel.h>
 #import <Intents/INPersonRelationship.h>
@@ -70,9 +72,14 @@
 #import <Intents/INStartVideoCallIntent.h>
 #import <Intents/INStartVideoCallIntentResponse.h>
 
+#import <Intents/INCallRecord.h>
 #import <Intents/INCallRecordType.h>
 #import <Intents/INCallRecordTypeResolutionResult.h>
+#import <Intents/INCallDestinationType.h>
+#import <Intents/INCallDestinationTypeResolutionResult.h>
+#import <Intents/INCallCapability.h>
 #import <Intents/INCallCapabilityOptions.h>
+#import <Intents/INCallRecordTypeOptionsResolutionResult.h>
 
 // CarPlay & Radio Domains
 #import <Intents/INSetAudioSourceInCarIntent.h>
@@ -122,6 +129,9 @@
 #import <Intents/INMessageAttributeOptionsResolutionResult.h>
 
 // Payments Domain
+#import <Intents/INAccountTypeResolutionResult.h>
+#import <Intents/INBalanceAmount.h>
+#import <Intents/INBalanceTypeResolutionResult.h>
 #import <Intents/INBillDetails.h>
 #import <Intents/INBillPayee.h>
 #import <Intents/INBillPayeeResolutionResult.h>
@@ -134,6 +144,10 @@
 #import <Intents/INPaymentAmountResolutionResult.h>
 #import <Intents/INBillTypeResolutionResult.h>
 #import <Intents/INPaymentStatusResolutionResult.h>
+#import <Intents/INSendPaymentCurrencyAmountResolutionResult.h>
+#import <Intents/INRequestPaymentCurrencyAmountResolutionResult.h>
+#import <Intents/INSendPaymentPayeeResolutionResult.h>
+#import <Intents/INRequestPaymentPayerResolutionResult.h>
 
 // Photos Domain
 #import <Intents/INSearchForPhotosIntent.h>
@@ -150,6 +164,10 @@
 #import <Intents/INRequestRideIntentResponse.h>
 #import <Intents/INGetRideStatusIntent.h>
 #import <Intents/INGetRideStatusIntentResponse.h>
+#import <Intents/INCancelRideIntent.h>
+#import <Intents/INCancelRideIntentResponse.h>
+#import <Intents/INSendRideFeedbackIntent.h>
+#import <Intents/INSendRideFeedbackIntentResponse.h>
 
 #import <Intents/INPriceRange.h>
 #import <Intents/INRideOption.h>
@@ -160,6 +178,13 @@
 #import <Intents/INRideFareLineItem.h>
 #import <Intents/INRidePartySizeOption.h>
 #import <Intents/INRideCompletionStatus.h>
+#import <Intents/INRideFeedbackTypeOptions.h>
+
+// Visual Code Domain
+#import <Intents/INGetVisualCodeIntent.h>
+#import <Intents/INGetVisualCodeIntentResponse.h>
+#import <Intents/INVisualCodeType.h>
+#import <Intents/INVisualCodeTypeResolutionResult.h>
 
 // Workouts Domain
 #import <Intents/INStartWorkoutIntent.h>
@@ -192,9 +217,54 @@
 #import <Intents/NSUserActivity+IntentsAdditions.h>
 #import <Intents/INPerson+SiriAdditions.h>
 
+// Notes
+#import <Intents/INCreateNoteIntent.h>
+#import <Intents/INCreateTaskListIntent.h>
+#import <Intents/INAddTasksIntent.h>
+#import <Intents/INAppendToNoteIntent.h>
+#import <Intents/INSetTaskAttributeIntent.h>
+#import <Intents/INSearchForNotebookItemsIntent.h>
+
+#import <Intents/INAddTasksIntentResponse.h>
+#import <Intents/INAppendToNoteIntentResponse.h>
+#import <Intents/INCreateNoteIntentResponse.h>
+#import <Intents/INCreateTaskListIntentResponse.h>
+#import <Intents/INSetTaskAttributeIntentResponse.h>
+#import <Intents/INSearchForNotebookItemsIntentResponse.h>
+
+#import <Intents/INNoteContent.h>
+#import <Intents/INTextNoteContent.h>
+#import <Intents/INNote.h>
+#import <Intents/INTask.h>
+#import <Intents/INTaskList.h>
+#import <Intents/INSpatialEventTrigger.h>
+#import <Intents/INTemporalEventTrigger.h>
+#import <Intents/INDateSearchType.h>
+#import <Intents/INLocationSearchType.h>
+#import <Intents/INNoteContentType.h>
+#import <Intents/INNotebookItemType.h>
+#import <Intents/INImageNoteContent.h>
+#import <Intents/INSortType.h>
+
+#import <Intents/INDateSearchTypeResolutionResult.h>
+#import <Intents/INLocationSearchTypeResolutionResult.h>
+#import <Intents/INNoteResolutionResult.h>
+#import <Intents/INNoteContentResolutionResult.h>
+#import <Intents/INNoteContentTypeResolutionResult.h>
+#import <Intents/INNotebookItemTypeResolutionResult.h>
+#import <Intents/INTaskResolutionResult.h>
+#import <Intents/INTaskListResolutionResult.h>
+#import <Intents/INTaskStatusResolutionResult.h>
+#import <Intents/INSpatialEventTriggerResolutionResult.h>
+#import <Intents/INTemporalEventTriggerResolutionResult.h>
+
 // Deprecated
 #import <Intents/INPerson_Deprecated.h>
 #import <Intents/INRequestRideIntent_Deprecated.h>
 #import <Intents/INRideDriver_Deprecated.h>
 #import <Intents/INSaveProfileInCarIntent_Deprecated.h>
+#import <Intents/INSearchCallHistoryIntent_Deprecated.h>
+#import <Intents/INStartAudioCallIntent_Deprecated.h>
+#import <Intents/INSearchForMessagesIntent_Deprecated.h>
+#import <Intents/INSendMessageIntent_Deprecated.h>
 #import <Intents/INSetProfileInCarIntent_Deprecated.h>

```