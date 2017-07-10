#Intents.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddTasksIntent.h	2017-06-30 02:43:41.000000000 -0400
@@ -10,7 +10,8 @@
 
 @class INTaskList;
 @class INTaskListResolutionResult;
-@class INStringResolutionResult;
+@class INSpeakableString;
+@class INSpeakableStringResolutionResult;
 @class INSpatialEventTrigger;
 @class INSpatialEventTriggerResolutionResult;
 @class INTemporalEventTrigger;
@@ -23,13 +24,13 @@
 @interface INAddTasksIntent : INIntent
 
 - (instancetype)initWithTargetTaskList:(nullable INTaskList *)targetTaskList
-                            taskTitles:(nullable NSArray<NSString *> *)taskTitles
+                            taskTitles:(nullable NSArray<INSpeakableString *> *)taskTitles
                    spatialEventTrigger:(nullable INSpatialEventTrigger *)spatialEventTrigger
                   temporalEventTrigger:(nullable INTemporalEventTrigger *)temporalEventTrigger NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INTaskList *targetTaskList;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *taskTitles;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INSpeakableString *> *taskTitles;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpatialEventTrigger *spatialEventTrigger;
 
@@ -94,7 +95,7 @@
                           withCompletion:(void (^)(INTaskListResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTargetTaskList(forAddTasks:with:));
 
 - (void)resolveTaskTitlesForAddTasks:(INAddTasksIntent *)intent
-                      withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveTaskTitles(forAddTasks:with:));
+                      withCompletion:(void (^)(NSArray<INSpeakableStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveTaskTitles(forAddTasks:with:));
 
 - (void)resolveSpatialEventTriggerForAddTasks:(INAddTasksIntent *)intent
                                withCompletion:(void (^)(INSpatialEventTriggerResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSpatialEventTrigger(forAddTasks:with:));
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntent.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntent.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntent.h	2017-06-14 05:28:07.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateNoteIntent.h	2017-06-30 02:43:41.000000000 -0400
@@ -8,11 +8,10 @@
 #import <Intents/INIntent.h>
 #import <Intents/INIntentResolutionResult.h>
 
-@class INStringResolutionResult;
-@class INNoteContent;
-@class INNoteContentResolutionResult;
 @class INSpeakableString;
 @class INSpeakableStringResolutionResult;
+@class INNoteContent;
+@class INNoteContentResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -20,11 +19,11 @@
 API_UNAVAILABLE(macosx)
 @interface INCreateNoteIntent : INIntent
 
-- (instancetype)initWithTitle:(nullable NSString *)title
+- (instancetype)initWithTitle:(nullable INSpeakableString *)title
                       content:(nullable INNoteContent *)content
                     groupName:(nullable INSpeakableString *)groupName NS_DESIGNATED_INITIALIZER;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *title;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *title;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INNoteContent *content;
 
@@ -86,7 +85,7 @@
  */
 
 - (void)resolveTitleForCreateNote:(INCreateNoteIntent *)intent
-                   withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTitle(forCreateNote:with:));
+                   withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTitle(forCreateNote:with:));
 
 - (void)resolveContentForCreateNote:(INCreateNoteIntent *)intent
                      withCompletion:(void (^)(INNoteContentResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveContent(forCreateNote:with:));
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntent.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntent.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntent.h	2017-06-11 02:36:47.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCreateTaskListIntent.h	2017-06-30 02:59:17.000000000 -0400
@@ -8,7 +8,6 @@
 #import <Intents/INIntent.h>
 #import <Intents/INIntentResolutionResult.h>
 
-@class INStringResolutionResult;
 @class INSpeakableString;
 @class INSpeakableStringResolutionResult;
 
@@ -18,13 +17,13 @@
 API_UNAVAILABLE(macosx)
 @interface INCreateTaskListIntent : INIntent
 
-- (instancetype)initWithTitle:(nullable NSString *)title
-                   taskTitles:(nullable NSArray<NSString *> *)taskTitles
+- (instancetype)initWithTitle:(nullable INSpeakableString *)title
+                   taskTitles:(nullable NSArray<INSpeakableString *> *)taskTitles
                     groupName:(nullable INSpeakableString *)groupName NS_DESIGNATED_INITIALIZER;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *title;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *title;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *taskTitles;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INSpeakableString *> *taskTitles;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *groupName;
 
@@ -84,10 +83,10 @@
  */
 
 - (void)resolveTitleForCreateTaskList:(INCreateTaskListIntent *)intent
-                       withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTitle(forCreateTaskList:with:));
+                       withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveTitle(forCreateTaskList:with:));
 
 - (void)resolveTaskTitlesForCreateTaskList:(INCreateTaskListIntent *)intent
-                            withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveTaskTitles(forCreateTaskList:with:));
+                            withCompletion:(void (^)(NSArray<INSpeakableStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveTaskTitles(forCreateTaskList:with:));
 
 - (void)resolveGroupNameForCreateTaskList:(INCreateTaskListIntent *)intent
                            withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGroupName(forCreateTaskList:with:));
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-06-30 02:19:23.000000000 -0400
@@ -19,8 +19,6 @@
 + (nullable instancetype)imageWithURL:(NSURL *)URL;
 + (nullable instancetype)imageWithURL:(NSURL *)URL width:(double)width height:(double)height API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
 
-+ (nullable instancetype)imageWithURL:(NSURL *)URL desiredWidth:(double)width height:(double)height API_DEPRECATED("imageWithURL:desiredWidth:height: is deprecated. Use imageWithURL:width:height: instead", ios(11.0, 11.0), watchos(4.0, 4.0), macosx(10.13, 10.13));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2017-06-30 02:19:23.000000000 -0400
@@ -5,64 +5,55 @@
 //  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
-// Calls Intent Responses
+#import <Intents/INSearchCallHistoryIntentResponse.h>
 #import <Intents/INStartAudioCallIntentResponse.h>
 #import <Intents/INStartVideoCallIntentResponse.h>
-#import <Intents/INSearchCallHistoryIntentResponse.h>
 
-// CarPlay Intent Responses
+#import <Intents/INActivateCarSignalIntentResponse.h>
+#import <Intents/INGetCarLockStatusIntentResponse.h>
+#import <Intents/INGetCarPowerLevelStatusIntentResponse.h>
+#import <Intents/INSaveProfileInCarIntentResponse.h>
 #import <Intents/INSetAudioSourceInCarIntentResponse.h>
+#import <Intents/INSetCarLockStatusIntentResponse.h>
 #import <Intents/INSetClimateSettingsInCarIntentResponse.h>
 #import <Intents/INSetDefrosterSettingsInCarIntentResponse.h>
-#import <Intents/INSetSeatSettingsInCarIntentResponse.h>
 #import <Intents/INSetProfileInCarIntentResponse.h>
-#import <Intents/INSaveProfileInCarIntentResponse.h>
-#import <Intents/INSetCarLockStatusIntentResponse.h>
-#import <Intents/INGetCarLockStatusIntentResponse.h>
-#import <Intents/INActivateCarSignalIntentResponse.h>
-#import <Intents/INGetCarPowerLevelStatusIntentResponse.h>
+#import <Intents/INSetSeatSettingsInCarIntentResponse.h>
 
-// Workouts Intent Responses
-#import <Intents/INStartWorkoutIntentResponse.h>
-#import <Intents/INPauseWorkoutIntentResponse.h>
-#import <Intents/INEndWorkoutIntentResponse.h>
 #import <Intents/INCancelWorkoutIntentResponse.h>
+#import <Intents/INEndWorkoutIntentResponse.h>
+#import <Intents/INPauseWorkoutIntentResponse.h>
 #import <Intents/INResumeWorkoutIntentResponse.h>
+#import <Intents/INStartWorkoutIntentResponse.h>
 
-// Radio Intent Responses
 #import <Intents/INSetRadioStationIntentResponse.h>
 
-// Messages Intent Responses
-#import <Intents/INSendMessageIntentResponse.h>
 #import <Intents/INSearchForMessagesIntentResponse.h>
+#import <Intents/INSendMessageIntentResponse.h>
 #import <Intents/INSetMessageAttributeIntentResponse.h>
 
-// Notebook Intent Responses
-#import <Intents/INCreateNoteIntentResponse.h>
-#import <Intents/INCreateTaskListIntentResponse.h>
 #import <Intents/INAddTasksIntentResponse.h>
 #import <Intents/INAppendToNoteIntentResponse.h>
-#import <Intents/INSetTaskAttributeIntentResponse.h>
+#import <Intents/INCreateNoteIntentResponse.h>
+#import <Intents/INCreateTaskListIntentResponse.h>
 #import <Intents/INSearchForNotebookItemsIntentResponse.h>
+#import <Intents/INSetTaskAttributeIntentResponse.h>
 
-// Payments Intent Responses
-#import <Intents/INSendPaymentIntentResponse.h>
-#import <Intents/INRequestPaymentIntentResponse.h>
 #import <Intents/INPayBillIntentResponse.h>
-#import <Intents/INSearchForBillsIntentResponse.h>
+#import <Intents/INRequestPaymentIntentResponse.h>
 #import <Intents/INSearchForAccountsIntentResponse.h>
+#import <Intents/INSearchForBillsIntentResponse.h>
+#import <Intents/INSendPaymentIntentResponse.h>
 #import <Intents/INTransferMoneyIntentResponse.h>
 
-// Photos Intent Responses
 #import <Intents/INSearchForPhotosIntentResponse.h>
 #import <Intents/INStartPhotoPlaybackIntentResponse.h>
 
-// Ridesharing Intent Responses
+#import <Intents/INGetRideStatusIntentResponse.h>
 #import <Intents/INListRideOptionsIntentResponse.h>
 #import <Intents/INRequestRideIntentResponse.h>
-#import <Intents/INGetRideStatusIntentResponse.h>
 #import <Intents/INCancelRideIntentResponse.h>
 #import <Intents/INSendRideFeedbackIntentResponse.h>
 
-// VisualCode Intent Responses
 #import <Intents/INGetVisualCodeIntentResponse.h>
+
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2017-06-30 02:19:23.000000000 -0400
@@ -5,64 +5,55 @@
 //  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
-// Calls Intents
+#import <Intents/INSearchCallHistoryIntent.h>
 #import <Intents/INStartAudioCallIntent.h>
 #import <Intents/INStartVideoCallIntent.h>
-#import <Intents/INSearchCallHistoryIntent.h>
 
-// CarPlay Intents
+#import <Intents/INActivateCarSignalIntent.h>
+#import <Intents/INGetCarLockStatusIntent.h>
+#import <Intents/INGetCarPowerLevelStatusIntent.h>
+#import <Intents/INSaveProfileInCarIntent.h>
 #import <Intents/INSetAudioSourceInCarIntent.h>
+#import <Intents/INSetCarLockStatusIntent.h>
 #import <Intents/INSetClimateSettingsInCarIntent.h>
 #import <Intents/INSetDefrosterSettingsInCarIntent.h>
-#import <Intents/INSetSeatSettingsInCarIntent.h>
 #import <Intents/INSetProfileInCarIntent.h>
-#import <Intents/INSaveProfileInCarIntent.h>
-#import <Intents/INSetCarLockStatusIntent.h>
-#import <Intents/INGetCarLockStatusIntent.h>
-#import <Intents/INActivateCarSignalIntent.h>
-#import <Intents/INGetCarPowerLevelStatusIntent.h>
+#import <Intents/INSetSeatSettingsInCarIntent.h>
 
-// Workouts Intents
-#import <Intents/INStartWorkoutIntent.h>
-#import <Intents/INPauseWorkoutIntent.h>
-#import <Intents/INEndWorkoutIntent.h>
 #import <Intents/INCancelWorkoutIntent.h>
+#import <Intents/INEndWorkoutIntent.h>
+#import <Intents/INPauseWorkoutIntent.h>
 #import <Intents/INResumeWorkoutIntent.h>
+#import <Intents/INStartWorkoutIntent.h>
 
-// Radio Intents
 #import <Intents/INSetRadioStationIntent.h>
 
-// Messages Intents
-#import <Intents/INSendMessageIntent.h>
 #import <Intents/INSearchForMessagesIntent.h>
+#import <Intents/INSendMessageIntent.h>
 #import <Intents/INSetMessageAttributeIntent.h>
 
-// Notebook Intents
-#import <Intents/INCreateNoteIntent.h>
-#import <Intents/INCreateTaskListIntent.h>
 #import <Intents/INAddTasksIntent.h>
 #import <Intents/INAppendToNoteIntent.h>
-#import <Intents/INSetTaskAttributeIntent.h>
+#import <Intents/INCreateNoteIntent.h>
+#import <Intents/INCreateTaskListIntent.h>
 #import <Intents/INSearchForNotebookItemsIntent.h>
+#import <Intents/INSetTaskAttributeIntent.h>
 
-// Payments Intents
-#import <Intents/INSendPaymentIntent.h>
-#import <Intents/INRequestPaymentIntent.h>
 #import <Intents/INPayBillIntent.h>
-#import <Intents/INSearchForBillsIntent.h>
+#import <Intents/INRequestPaymentIntent.h>
 #import <Intents/INSearchForAccountsIntent.h>
+#import <Intents/INSearchForBillsIntent.h>
+#import <Intents/INSendPaymentIntent.h>
 #import <Intents/INTransferMoneyIntent.h>
 
-// Photos Intents
 #import <Intents/INSearchForPhotosIntent.h>
 #import <Intents/INStartPhotoPlaybackIntent.h>
 
-// Ridesharing Intents
+#import <Intents/INGetRideStatusIntent.h>
 #import <Intents/INListRideOptionsIntent.h>
 #import <Intents/INRequestRideIntent.h>
-#import <Intents/INGetRideStatusIntent.h>
 #import <Intents/INCancelRideIntent.h>
 #import <Intents/INSendRideFeedbackIntent.h>
 
-// VisualCode Intents
 #import <Intents/INGetVisualCodeIntent.h>
+
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2017-06-30 02:19:23.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 
 @class INPerson;
+@class INSpeakableString;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -44,9 +45,18 @@
                           dateSent:(nullable NSDate *)dateSent
                             sender:(nullable INPerson *)sender
                         recipients:(nullable NSArray<INPerson *> *)recipients
+                         groupName:(nullable INSpeakableString *)groupName
                        messageType:(INMessageType)messageType NS_DESIGNATED_INITIALIZER API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
 
 - (instancetype)initWithIdentifier:(NSString *)identifier
+            conversationIdentifier:(nullable NSString *)conversationIdentifier
+                           content:(nullable NSString *)content
+                          dateSent:(nullable NSDate *)dateSent
+                            sender:(nullable INPerson *)sender
+                        recipients:(nullable NSArray<INPerson *> *)recipients
+                       messageType:(INMessageType)messageType API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
                            content:(nullable NSString *)content
                           dateSent:(nullable NSDate *)dateSent
                             sender:(nullable INPerson *)sender
@@ -64,6 +74,8 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
 
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *groupName API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
+
 @property (readonly, NS_NONATOMIC_IOSONLY) INMessageType messageType API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
 
 @end
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h	2017-06-30 02:19:23.000000000 -0400
@@ -9,17 +9,18 @@
 
 @class NSDateComponents;
 @class INNoteContent;
+@class INSpeakableString;
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
 @interface INNote : NSObject <NSCopying, NSSecureCoding>
 
-- (instancetype)initWithTitle:(NSString *)title contents:(NSArray <INNoteContent *> *)contents groupName:(nullable NSString *)groupName createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
+- (instancetype)initWithTitle:(INSpeakableString *)title contents:(NSArray <INNoteContent *> *)contents groupName:(nullable INSpeakableString *)groupName createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
 
-@property (readonly, copy) NSString *title;
+@property (readonly, copy) INSpeakableString *title;
 @property (readonly, copy) NSArray <INNoteContent *> *contents;
-@property (readonly, copy, nullable) NSString *groupName;
+@property (readonly, copy, nullable) INSpeakableString *groupName;
 @property (readonly, copy, nullable) NSDateComponents *createdDateComponents;
 @property (readonly, copy, nullable) NSDateComponents *modifiedDateComponents;
 @property (readonly, copy, nullable) NSString *identifier;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h	2017-06-30 02:19:23.000000000 -0400
@@ -19,6 +19,9 @@
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedValue:(INNotebookItemType)resolvedValue NS_SWIFT_NAME(success(with:));
 
+// This resolution result is to ask Siri to disambiguate between the provided values.
++ (instancetype)disambiguationWithValuesToDisambiguate:(NSArray<NSNumber *> *)valuesToDisambiguate NS_REFINED_FOR_SWIFT;
+
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithValueToConfirm:(INNotebookItemType)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentCurrencyAmountResolutionResult.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentCurrencyAmountResolutionResult.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentCurrencyAmountResolutionResult.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentCurrencyAmountResolutionResult.h	2017-06-30 02:19:23.000000000 -0400
@@ -13,6 +13,8 @@
     INRequestPaymentCurrencyAmountUnsupportedReasonPaymentsCurrencyUnsupported,
 } API_AVAILABLE(ios(11.0), watchos(4.0));
 
+NS_ASSUME_NONNULL_BEGIN
+
 API_AVAILABLE(ios(11.0), watchos(4.0))
 @interface INRequestPaymentCurrencyAmountResolutionResult : INCurrencyAmountResolutionResult
 
@@ -21,3 +23,5 @@
 - (instancetype)initWithCurrencyAmountResolutionResult:(INCurrencyAmountResolutionResult *)currencyAmountResolutionResult;
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentPayerResolutionResult.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentPayerResolutionResult.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentPayerResolutionResult.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestPaymentPayerResolutionResult.h	2017-06-30 02:19:23.000000000 -0400
@@ -12,6 +12,8 @@
     INRequestPaymentPayerUnsupportedReasonNoAccount,
 } API_AVAILABLE(ios(11.0), watchos(4.0));
 
+NS_ASSUME_NONNULL_BEGIN
+
 API_AVAILABLE(ios(11.0), watchos(4.0))
 @interface INRequestPaymentPayerResolutionResult : INPersonResolutionResult
 
@@ -20,3 +22,5 @@
 - (instancetype)initWithPersonResolutionResult:(INPersonResolutionResult *)personResolutionResult;
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h	2017-06-30 02:19:23.000000000 -0400
@@ -13,6 +13,8 @@
     INSendMessageRecipientUnsupportedReasonMessagingServiceNotEnabledForRecipient,
 } API_AVAILABLE(ios(11.0), watchos(4.0));
 
+NS_ASSUME_NONNULL_BEGIN
+
 API_AVAILABLE(ios(11.0), watchos(4.0))
 @interface INSendMessageRecipientResolutionResult : INPersonResolutionResult
 
@@ -21,3 +23,5 @@
 - (instancetype)initWithPersonResolutionResult:(INPersonResolutionResult *)personResolutionResult;
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentCurrencyAmountResolutionResult.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentCurrencyAmountResolutionResult.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentCurrencyAmountResolutionResult.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentCurrencyAmountResolutionResult.h	2017-06-30 02:19:23.000000000 -0400
@@ -13,6 +13,8 @@
     INSendPaymentCurrencyAmountUnsupportedReasonPaymentsCurrencyUnsupported,
 } API_AVAILABLE(ios(11.0), watchos(4.0));
 
+NS_ASSUME_NONNULL_BEGIN
+
 API_AVAILABLE(ios(11.0), watchos(4.0))
 @interface INSendPaymentCurrencyAmountResolutionResult : INCurrencyAmountResolutionResult
 
@@ -21,3 +23,5 @@
 - (instancetype)initWithCurrencyAmountResolutionResult:(INCurrencyAmountResolutionResult *)currencyAmountResolutionResult;
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentPayeeResolutionResult.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentPayeeResolutionResult.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentPayeeResolutionResult.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendPaymentPayeeResolutionResult.h	2017-06-30 02:19:23.000000000 -0400
@@ -13,6 +13,8 @@
     INSendPaymentPayeeUnsupportedReasonNoAccount,
 } API_AVAILABLE(ios(11.0), watchos(4.0));
 
+NS_ASSUME_NONNULL_BEGIN
+
 API_AVAILABLE(ios(11.0), watchos(4.0))
 @interface INSendPaymentPayeeResolutionResult : INPersonResolutionResult
 
@@ -21,3 +23,5 @@
 - (instancetype)initWithPersonResolutionResult:(INPersonResolutionResult *)personResolutionResult;
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	2017-06-30 02:19:23.000000000 -0400
@@ -16,7 +16,7 @@
     INStartAudioCallIntentResponseCodeFailureAppConfigurationRequired,
     INStartAudioCallIntentResponseCodeFailureCallingServiceNotAvailable,
     INStartAudioCallIntentResponseCodeFailureContactNotSupportedByApp,
-    INStartAudioCallIntentResponseCodeFailureInvalidNumber API_AVAILABLE(ios(11.0), macosx(10.13)),
+    INStartAudioCallIntentResponseCodeFailureNoValidNumber API_AVAILABLE(ios(11.0), macosx(10.13)),
 } API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h	2017-06-30 02:19:23.000000000 -0400
@@ -11,6 +11,7 @@
 #import <Intents/INTaskType.h>
 
 @class INSpatialEventTrigger;
+@class INSpeakableString;
 @class INTemporalEventTrigger;
 @class NSDateComponents;
 
@@ -18,9 +19,9 @@
 API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
 @interface INTask : NSObject <NSCopying, NSSecureCoding>
 
-- (instancetype)initWithTitle:(NSString *)title status:(INTaskStatus)status taskType:(INTaskType)taskType spatialEventTrigger:(nullable INSpatialEventTrigger *)spatialEventTrigger temporalEventTrigger:(nullable INTemporalEventTrigger *)temporalEventTrigger createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
+- (instancetype)initWithTitle:(INSpeakableString *)title status:(INTaskStatus)status taskType:(INTaskType)taskType spatialEventTrigger:(nullable INSpatialEventTrigger *)spatialEventTrigger temporalEventTrigger:(nullable INTemporalEventTrigger *)temporalEventTrigger createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
 
-@property (readonly, copy) NSString *title;
+@property (readonly, copy) INSpeakableString *title;
 @property (readonly) INTaskStatus status;
 @property (readonly) INTaskType taskType;
 @property (readonly, copy, nullable) INSpatialEventTrigger *spatialEventTrigger;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h	2017-06-30 02:19:23.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 
+@class INSpeakableString;
 @class INTask;
 @class NSDateComponents;
 
@@ -14,11 +15,11 @@
 API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
 @interface INTaskList : NSObject <NSCopying, NSSecureCoding>
 
-- (instancetype)initWithTitle:(NSString *)title tasks:(NSArray <INTask *> *)tasks groupName:(nullable NSString *)groupName createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
+- (instancetype)initWithTitle:(INSpeakableString *)title tasks:(NSArray <INTask *> *)tasks groupName:(nullable INSpeakableString *)groupName createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
 
-@property (readonly, copy) NSString *title;
+@property (readonly, copy) INSpeakableString *title;
 @property (readonly, copy) NSArray <INTask *> *tasks;
-@property (readonly, copy, nullable) NSString *groupName;
+@property (readonly, copy, nullable) INSpeakableString *groupName;
 @property (readonly, copy, nullable) NSDateComponents *createdDateComponents;
 @property (readonly, copy, nullable) NSDateComponents *modifiedDateComponents;
 @property (readonly, copy, nullable) NSString *identifier;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntentResponse.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntentResponse.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntentResponse.h	2017-06-11 02:37:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTransferMoneyIntentResponse.h	2017-06-30 02:19:23.000000000 -0400
@@ -10,6 +10,7 @@
 @class INPaymentAccount;
 @class INPaymentAmount;
 @class INDateComponentsRange;
+@class INCurrencyAmount;
 
 typedef NS_ENUM(NSInteger, INTransferMoneyIntentResponseCode) {
     INTransferMoneyIntentResponseCodeUnspecified = 0,
@@ -46,6 +47,8 @@
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *transactionScheduledDate;
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *transactionNote;
+
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *transferFee;
 @end
 
 NS_ASSUME_NONNULL_END

```