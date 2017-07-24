#Intents.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	2017-07-13 19:52:24.000000000 -0400
@@ -16,6 +16,9 @@
 // Could be used to keep track of the entire transaction for resolve, confirm and handleIntent
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
 
+// A human-understandable string representation of the intent's user-facing behavior
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *intentDescription API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h	2017-07-14 18:57:33.000000000 -0400
@@ -9,15 +9,16 @@
 #import <Intents/INIntentResolutionResult.h>
 
 #import <Intents/INCallCapabilityOptions.h>
+#import <Intents/INCallRecordType.h>
 #import <Intents/INCallRecordTypeOptions.h>
 
+@class INBooleanResolutionResult;
+@class INCallRecordTypeOptionsResolutionResult;
+@class INCallRecordTypeResolutionResult;
 @class INDateComponentsRange;
 @class INDateComponentsRangeResolutionResult;
 @class INPerson;
 @class INPersonResolutionResult;
-@class INCallRecordTypeOptionsResolutionResult;
-@class INBooleanResolutionResult;
-@class INCallRecordTypeResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -28,7 +29,7 @@
                           recipient:(nullable INPerson *)recipient
                    callCapabilities:(INCallCapabilityOptions)callCapabilities
                           callTypes:(INCallRecordTypeOptions)callTypes
-                             unseen:(nullable NSNumber *)unseen NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+                             unseen:(nullable NSNumber *)unseen NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 // Date of the call to search for in the call history.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dateCreated;
@@ -66,7 +67,7 @@
  */
 
 - (void)handleSearchCallHistory:(INSearchCallHistoryIntent *)intent
-                     completion:(void (^)(INSearchCallHistoryIntentResponse *response))completion NS_SWIFT_NAME(handle(searchCallHistory:completion:));
+                     completion:(void (^)(INSearchCallHistoryIntentResponse *response))completion NS_SWIFT_NAME(handle(intent:completion:));
 
 @optional
 
@@ -78,11 +79,10 @@
  @param  completion The response block contains an INSearchCallHistoryIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSearchCallHistoryIntentResponse
-
  */
 
 - (void)confirmSearchCallHistory:(INSearchCallHistoryIntent *)intent
-                      completion:(void (^)(INSearchCallHistoryIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchCallHistory:completion:));
+                      completion:(void (^)(INSearchCallHistoryIntentResponse *response))completion NS_SWIFT_NAME(confirm(intent:completion:));
 
 /*!
  @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
@@ -92,23 +92,22 @@
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
-
  */
 
+- (void)resolveCallTypeForSearchCallHistory:(INSearchCallHistoryIntent *)intent
+                    withCompletion:(void (^)(INCallRecordTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallType(for:with:)) API_DEPRECATED("resolveCallTypeForSearchCallHistory:withCompletion: is deprecated. Use resolveCallTypesForSearchCallHistory:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
 - (void)resolveDateCreatedForSearchCallHistory:(INSearchCallHistoryIntent *)intent
-                                withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateCreated(forSearchCallHistory:with:));
+                    withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateCreated(for:with:));
 
 - (void)resolveRecipientForSearchCallHistory:(INSearchCallHistoryIntent *)intent
-                              withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRecipient(forSearchCallHistory:with:));
-
-- (void)resolveCallTypeForSearchCallHistory:(INSearchCallHistoryIntent *)intent
-                             withCompletion:(void (^)(INCallRecordTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallType(forSearchCallHistory:with:)) API_DEPRECATED("resolveCallTypeForSearchCallHistory:withCompletion: is deprecated. Use resolveCallTypesForSearchCallHistory:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+                    withCompletion:(void (^)(INPersonResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveRecipient(for:with:));
 
 - (void)resolveCallTypesForSearchCallHistory:(INSearchCallHistoryIntent *)intent
-                              withCompletion:(void (^)(INCallRecordTypeOptionsResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallTypes(forSearchCallHistory:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+                    withCompletion:(void (^)(INCallRecordTypeOptionsResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallTypes(for:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 - (void)resolveUnseenForSearchCallHistory:(INSearchCallHistoryIntent *)intent
-                           withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveUnseen(forSearchCallHistory:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+                    withCompletion:(void (^)(INBooleanResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveUnseen(for:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntentResponse.h	2017-07-13 19:52:24.000000000 -0400
@@ -35,6 +35,7 @@
 @property (readonly, NS_NONATOMIC_IOSONLY) INSearchCallHistoryIntentResponseCode code;
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INCallRecord *> *callRecords API_AVAILABLE(ios(11.0), macosx(10.13));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h	2017-06-30 02:30:24.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h	2017-07-14 15:42:57.000000000 -0400
@@ -11,14 +11,14 @@
 #import <Intents/INConditionalOperator.h>
 #import <Intents/INMessageAttributeOptions.h>
 
-@class INPerson;
-@class INPersonResolutionResult;
-@class INMessageAttributeOptionsResolutionResult;
 @class INDateComponentsRange;
 @class INDateComponentsRangeResolutionResult;
-@class INStringResolutionResult;
+@class INMessageAttributeOptionsResolutionResult;
+@class INPerson;
+@class INPersonResolutionResult;
 @class INSpeakableString;
 @class INSpeakableStringResolutionResult;
+@class INStringResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -32,20 +32,23 @@
                      dateTimeRange:(nullable INDateComponentsRange *)dateTimeRange
                        identifiers:(nullable NSArray<NSString *> *)identifiers
            notificationIdentifiers:(nullable NSArray<NSString *> *)notificationIdentifiers
-               speakableGroupNames:(nullable NSArray<INSpeakableString *> *)speakableGroupNames NS_DESIGNATED_INITIALIZER;
+               speakableGroupNames:(nullable NSArray<INSpeakableString *> *)speakableGroupNames NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 // Contact that received the messages to be found.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
 
+// Describes how to combine the contents of the recipient array.
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator recipientsOperator;
 
 // Sender of the messages to be found.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *senders;
 
+// Describes how to combine the contents of the sender array.
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator sendersOperator;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *searchTerms;
 
+// Describes how to combine the contents of the searchTerm array.
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator searchTermsOperator;
 
 // Attributes of the message to be found.
@@ -57,14 +60,17 @@
 // If available, the identifier of a particular message to be found.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *identifiers;
 
+// Describes how to combine the contents of the identifier array.
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator identifiersOperator;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *notificationIdentifiers;
 
+// Describes how to combine the contents of the notificationIdentifier array.
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator notificationIdentifiersOperator;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INSpeakableString *> *speakableGroupNames API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
+// Describes how to combine the contents of the speakableGroupName array.
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator speakableGroupNamesOperator API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
@@ -92,7 +98,7 @@
  */
 
 - (void)handleSearchForMessages:(INSearchForMessagesIntent *)intent
-                     completion:(void (^)(INSearchForMessagesIntentResponse *response))completion NS_SWIFT_NAME(handle(searchForMessages:completion:));
+                     completion:(void (^)(INSearchForMessagesIntentResponse *response))completion NS_SWIFT_NAME(handle(intent:completion:));
 
 @optional
 
@@ -104,11 +110,10 @@
  @param  completion The response block contains an INSearchForMessagesIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSearchForMessagesIntentResponse
-
  */
 
 - (void)confirmSearchForMessages:(INSearchForMessagesIntent *)intent
-                      completion:(void (^)(INSearchForMessagesIntentResponse *response))completion NS_SWIFT_NAME(confirm(searchForMessages:completion:));
+                      completion:(void (^)(INSearchForMessagesIntentResponse *response))completion NS_SWIFT_NAME(confirm(intent:completion:));
 
 /*!
  @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
@@ -118,26 +123,25 @@
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
-
  */
 
 - (void)resolveRecipientsForSearchForMessages:(INSearchForMessagesIntent *)intent
-                               withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveRecipients(forSearchForMessages:with:));
+                    withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveRecipients(for:with:));
 
 - (void)resolveSendersForSearchForMessages:(INSearchForMessagesIntent *)intent
-                            withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveSenders(forSearchForMessages:with:));
+                    withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveSenders(for:with:));
 
 - (void)resolveAttributesForSearchForMessages:(INSearchForMessagesIntent *)intent
-                               withCompletion:(void (^)(INMessageAttributeOptionsResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAttributes(forSearchForMessages:with:));
+                    withCompletion:(void (^)(INMessageAttributeOptionsResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAttributes(for:with:));
 
 - (void)resolveDateTimeRangeForSearchForMessages:(INSearchForMessagesIntent *)intent
-                                  withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateTimeRange(forSearchForMessages:with:));
+                    withCompletion:(void (^)(INDateComponentsRangeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDateTimeRange(for:with:));
 
 - (void)resolveGroupNamesForSearchForMessages:(INSearchForMessagesIntent *)intent
-                               withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResult))completion NS_SWIFT_NAME(resolveGroupNames(forSearchForMessages:with:)) API_DEPRECATED("resolveGroupNamesForSearchForMessages:withCompletion: is deprecated. Use resolveSpeakableGroupNamesForSearchForMessages:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+                    withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveGroupNames(for:with:)) API_DEPRECATED("resolveGroupNamesForSearchForMessages:withCompletion: is deprecated. Use resolveSpeakableGroupNamesForSearchForMessages:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
 
 - (void)resolveSpeakableGroupNamesForSearchForMessages:(INSearchForMessagesIntent *)intent
-                                        withCompletion:(void (^)(NSArray<INSpeakableStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveSpeakableGroupNames(forSearchForMessages:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+                    withCompletion:(void (^)(NSArray<INSpeakableStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveSpeakableGroupNames(for:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntentResponse.h	2017-07-13 19:52:24.000000000 -0400
@@ -35,6 +35,7 @@
 @property (readonly, NS_NONATOMIC_IOSONLY) INSearchForMessagesIntentResponseCode code;
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INMessage *> *messages;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	2017-06-30 02:43:41.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	2017-07-14 18:56:46.000000000 -0400
@@ -9,12 +9,11 @@
 #import <Intents/INIntentResolutionResult.h>
 
 @class INPerson;
+@class INPersonResolutionResult;
 @class INSendMessageRecipientResolutionResult;
-@class INStringResolutionResult;
 @class INSpeakableString;
 @class INSpeakableStringResolutionResult;
-@class INPerson;
-@class INPersonResolutionResult;
+@class INStringResolutionResult;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -26,7 +25,7 @@
                 speakableGroupName:(nullable INSpeakableString *)speakableGroupName
             conversationIdentifier:(nullable NSString *)conversationIdentifier
                        serviceName:(nullable NSString *)serviceName
-                            sender:(nullable INPerson *)sender NS_DESIGNATED_INITIALIZER;
+                            sender:(nullable INPerson *)sender NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 // Contacts to whom the message should be sent.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
@@ -69,7 +68,7 @@
  */
 
 - (void)handleSendMessage:(INSendMessageIntent *)intent
-               completion:(void (^)(INSendMessageIntentResponse *response))completion NS_SWIFT_NAME(handle(sendMessage:completion:));
+               completion:(void (^)(INSendMessageIntentResponse *response))completion NS_SWIFT_NAME(handle(intent:completion:));
 
 @optional
 
@@ -81,11 +80,10 @@
  @param  completion The response block contains an INSendMessageIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INSendMessageIntentResponse
-
  */
 
 - (void)confirmSendMessage:(INSendMessageIntent *)intent
-                completion:(void (^)(INSendMessageIntentResponse *response))completion NS_SWIFT_NAME(confirm(sendMessage:completion:));
+                completion:(void (^)(INSendMessageIntentResponse *response))completion NS_SWIFT_NAME(confirm(intent:completion:));
 
 /*!
  @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
@@ -95,23 +93,22 @@
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
-
  */
 
 - (void)resolveRecipientsForSendMessage:(INSendMessageIntent *)intent
-                         withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveRecipients(forSendMessage:with:)) API_DEPRECATED("resolveRecipientForSendMessage:withCompletion: is deprecated. Use resolveRecipientForSendMessage:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+                    withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveRecipients(for:with:)) API_DEPRECATED("resolveRecipientsForSendMessage:withCompletion: is deprecated. Use resolveRecipientsForSendMessage:completion: instead", ios(10.0, 11.0), watchos(3.2, 4.0));
 
 - (void)resolveRecipientsForSendMessage:(INSendMessageIntent *)intent
-                             completion:(void (^)(NSArray<INSendMessageRecipientResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveRecipients(forSendMessage:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
-
-- (void)resolveContentForSendMessage:(INSendMessageIntent *)intent
-                      withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveContent(forSendMessage:with:));
+                    completion:(void (^)(NSArray<INSendMessageRecipientResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveRecipients(for:with:)) API_AVAILABLE(ios(11.0), watchos(4.0));
 
 - (void)resolveGroupNameForSendMessage:(INSendMessageIntent *)intent
-                        withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGroupName(forSendMessage:with:)) API_DEPRECATED("resolveGroupNameForSendMessage:withCompletion: is deprecated. Use resolveSpeakableGroupNameForSendMessage:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+                    withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGroupName(for:with:)) API_DEPRECATED("resolveGroupNameForSendMessage:withCompletion: is deprecated. Use resolveSpeakableGroupNameForSendMessage:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+
+- (void)resolveContentForSendMessage:(INSendMessageIntent *)intent
+                    withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveContent(for:with:));
 
 - (void)resolveSpeakableGroupNameForSendMessage:(INSendMessageIntent *)intent
-                                 withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSpeakableGroupName(forSendMessage:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+                    withCompletion:(void (^)(INSpeakableStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveSpeakableGroupName(for:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntentResponse.h	2017-07-13 19:52:24.000000000 -0400
@@ -34,6 +34,7 @@
 @property (readonly, NS_NONATOMIC_IOSONLY) INSendMessageIntentResponseCode code;
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INMessage *sentMessage API_AVAILABLE(ios(10.3), watchos(3.2), macosx(10.13));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h	2017-07-13 19:52:24.000000000 -0400
@@ -2,7 +2,7 @@
 //  INSendMessageRecipientResolutionResult.h
 //  Intents
 //
-//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
 #import <Intents/INPersonResolutionResult.h>
@@ -11,11 +11,11 @@
     INSendMessageRecipientUnsupportedReasonNoAccount = 1,
     INSendMessageRecipientUnsupportedReasonOffline,
     INSendMessageRecipientUnsupportedReasonMessagingServiceNotEnabledForRecipient,
-} API_AVAILABLE(ios(11.0), watchos(4.0));
+} API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(11.0), watchos(4.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13))
 @interface INSendMessageRecipientResolutionResult : INPersonResolutionResult
 
 + (instancetype)unsupportedForReason:(INSendMessageRecipientUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h	2017-06-30 02:19:23.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h	2017-07-14 15:42:57.000000000 -0400
@@ -52,7 +52,7 @@
  */
 
 - (void)handleStartAudioCall:(INStartAudioCallIntent *)intent
-                  completion:(void (^)(INStartAudioCallIntentResponse *response))completion NS_SWIFT_NAME(handle(startAudioCall:completion:));
+                  completion:(void (^)(INStartAudioCallIntentResponse *response))completion NS_SWIFT_NAME(handle(intent:completion:));
 
 @optional
 
@@ -64,11 +64,10 @@
  @param  completion The response block contains an INStartAudioCallIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INStartAudioCallIntentResponse
-
  */
 
 - (void)confirmStartAudioCall:(INStartAudioCallIntent *)intent
-                   completion:(void (^)(INStartAudioCallIntentResponse *response))completion NS_SWIFT_NAME(confirm(startAudioCall:completion:));
+                   completion:(void (^)(INStartAudioCallIntentResponse *response))completion NS_SWIFT_NAME(confirm(intent:completion:));
 
 /*!
  @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
@@ -78,14 +77,13 @@
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
-
  */
 
 - (void)resolveDestinationTypeForStartAudioCall:(INStartAudioCallIntent *)intent
-                                 withCompletion:(void (^)(INCallDestinationTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDestinationType(forStartAudioCall:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+                    withCompletion:(void (^)(INCallDestinationTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDestinationType(for:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 - (void)resolveContactsForStartAudioCall:(INStartAudioCallIntent *)intent
-                          withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveContacts(forStartAudioCall:with:));
+                    withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveContacts(for:with:));
 
 @end
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	2017-07-13 19:52:24.000000000 -0400
@@ -32,6 +32,7 @@
 - (instancetype)initWithCode:(INStartAudioCallIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, NS_NONATOMIC_IOSONLY) INStartAudioCallIntentResponseCode code;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h	2017-07-13 19:52:24.000000000 -0400
@@ -48,7 +48,7 @@
  */
 
 - (void)handleStartVideoCall:(INStartVideoCallIntent *)intent
-                  completion:(void (^)(INStartVideoCallIntentResponse *response))completion NS_SWIFT_NAME(handle(startVideoCall:completion:));
+                  completion:(void (^)(INStartVideoCallIntentResponse *response))completion NS_SWIFT_NAME(handle(intent:completion:));
 
 @optional
 
@@ -60,11 +60,10 @@
  @param  completion The response block contains an INStartVideoCallIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
 
  @see INStartVideoCallIntentResponse
-
  */
 
 - (void)confirmStartVideoCall:(INStartVideoCallIntent *)intent
-                   completion:(void (^)(INStartVideoCallIntentResponse *response))completion NS_SWIFT_NAME(confirm(startVideoCall:completion:));
+                   completion:(void (^)(INStartVideoCallIntentResponse *response))completion NS_SWIFT_NAME(confirm(intent:completion:));
 
 /*!
  @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
@@ -74,11 +73,10 @@
  @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
 
  @see INIntentResolutionResult
-
  */
 
 - (void)resolveContactsForStartVideoCall:(INStartVideoCallIntent *)intent
-                          withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveContacts(forStartVideoCall:with:));
+                    withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveContacts(for:with:));
 
 @end
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntentResponse.h	2017-07-13 19:52:24.000000000 -0400
@@ -33,6 +33,7 @@
 - (instancetype)initWithCode:(INStartVideoCallIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, NS_NONATOMIC_IOSONLY) INStartVideoCallIntentResponseCode code;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2017-06-29 23:31:39.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2017-07-14 18:56:46.000000000 -0400
@@ -1,21 +1,13 @@
 ---
-Name: Intents
-Tags:
-- Name: INIntentErrorCode
-  NSErrorDomain: INIntentErrorDomain
 Classes:
 - Name: INRequestRideIntent
   Methods:
   - Selector: 'initWithPickupLocation:dropOffLocation:rideOptionName:partySize:paymentMethod:'
     MethodKind: Instance
     SwiftPrivate: true
+Name: Intents
 SwiftVersions:
 - Version: 3
-  Protocols:
-  - Name: INSpeakable
-    Properties:
-    - Name: spokenPhrase
-      Nullability: O
   Classes:
   - Name: INImage
     Methods:
@@ -23,17 +15,1028 @@
       MethodKind: Class
       NullabilityOfRet: N
   - Name: INPersonHandle
-    Properties:
-    - Name: value
-      Nullability: N
     Methods:
-    - Selector: 'initWithValue:type:label:'
+    - Selector: 'initWithValue:type:'
       MethodKind: Instance
       Parameters:
       - Position: 0
         Nullability: N
-    - Selector: 'initWithValue:type:'
+    - Selector: 'initWithValue:type:label:'
       MethodKind: Instance
       Parameters:
       - Position: 0
         Nullability: N
+    Properties:
+    - Name: value
+      Nullability: N
+  Protocols:
+  - Name: INActivateCarSignalIntentHandling
+    Methods:
+    - Selector: 'confirmActivateCarSignal:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(activateCarSignal:completion:)'
+    - Selector: 'handleActivateCarSignal:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(activateCarSignal:completion:)'
+    - Selector: 'resolveCarNameForActivateCarSignal:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCarName(forActivateCarSignal:with:)'
+    - Selector: 'resolveSignalsForActivateCarSignal:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSignals(forActivateCarSignal:with:)'
+  - Name: INAddTasksIntentHandling
+    Methods:
+    - Selector: 'confirmAddTasks:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(addTasks:completion:)'
+    - Selector: 'handleAddTasks:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(addTasks:completion:)'
+    - Selector: 'resolveSpatialEventTriggerForAddTasks:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSpatialEventTrigger(forAddTasks:with:)'
+    - Selector: 'resolveTargetTaskListForAddTasks:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTargetTaskList(forAddTasks:with:)'
+    - Selector: 'resolveTaskTitlesForAddTasks:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTaskTitles(forAddTasks:with:)'
+    - Selector: 'resolveTemporalEventTriggerForAddTasks:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTemporalEventTrigger(forAddTasks:with:)'
+  - Name: INAppendToNoteIntentHandling
+    Methods:
+    - Selector: 'confirmAppendToNote:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(appendToNote:completion:)'
+    - Selector: 'handleAppendToNote:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(appendToNote:completion:)'
+    - Selector: 'resolveContentForAppendToNote:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveContent(forAppendToNote:with:)'
+    - Selector: 'resolveTargetNoteForAppendToNote:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTargetNote(forAppendToNote:with:)'
+  - Name: INCancelWorkoutIntentHandling
+    Methods:
+    - Selector: 'confirmCancelWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(cancelWorkout:completion:)'
+    - Selector: 'handleCancelWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(cancelWorkout:completion:)'
+    - Selector: 'resolveWorkoutNameForCancelWorkout:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveWorkoutName(forCancelWorkout:with:)'
+  - Name: INCompressFileIntentHandling
+    Methods:
+    - Selector: 'confirmCompressFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(compressFile:completion:)'
+    - Selector: 'handleCompressFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(compressFile:completion:)'
+    - Selector: 'resolveEntityNameForCompressFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityName(forCompressFile:with:)'
+    - Selector: 'resolveEntityTypeForCompressFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityType(forCompressFile:with:)'
+  - Name: INConfigureHomeIntentHandling
+    Methods:
+    - Selector: 'confirmConfigureHome:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(configureHome:completion:)'
+    - Selector: 'handleConfigureHome:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(configureHome:completion:)'
+    - Selector: 'resolveEntitiesForConfigureHome:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntities(forConfigureHome:with:)'
+  - Name: INControlHomeIntentHandling
+    Methods:
+    - Selector: 'confirmControlHome:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(controlHome:completion:)'
+    - Selector: 'handleControlHome:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(controlHome:completion:)'
+    - Selector: 'resolveAttributeForControlHome:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAttribute(forControlHome:with:)'
+    - Selector: 'resolveEntitiesForControlHome:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntities(forControlHome:with:)'
+  - Name: INCopyFileIntentHandling
+    Methods:
+    - Selector: 'confirmCopyFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(copyFile:completion:)'
+    - Selector: 'handleCopyFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(copyFile:completion:)'
+    - Selector: 'resolveDestinationNameForCopyFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDestinationName(forCopyFile:with:)'
+    - Selector: 'resolveDestinationTypeForCopyFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDestinationType(forCopyFile:with:)'
+    - Selector: 'resolveEntityNameForCopyFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityName(forCopyFile:with:)'
+    - Selector: 'resolveEntityTypeForCopyFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityType(forCopyFile:with:)'
+    - Selector: 'resolvePropertiesForCopyFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveProperties(forCopyFile:with:)'
+    - Selector: 'resolveSourceNameForCopyFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSourceName(forCopyFile:with:)'
+    - Selector: 'resolveSourceTypeForCopyFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSourceType(forCopyFile:with:)'
+  - Name: INCreateFileIntentHandling
+    Methods:
+    - Selector: 'confirmCreateFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(createFile:completion:)'
+    - Selector: 'handleCreateFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(createFile:completion:)'
+    - Selector: 'resolveDestinationNameForCreateFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDestinationName(forCreateFile:with:)'
+    - Selector: 'resolveDestinationTypeForCreateFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDestinationType(forCreateFile:with:)'
+    - Selector: 'resolveEntityNameForCreateFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityName(forCreateFile:with:)'
+    - Selector: 'resolveEntityTypeForCreateFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityType(forCreateFile:with:)'
+  - Name: INCreateNoteIntentHandling
+    Methods:
+    - Selector: 'confirmCreateNote:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(createNote:completion:)'
+    - Selector: 'handleCreateNote:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(createNote:completion:)'
+    - Selector: 'resolveContentForCreateNote:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveContent(forCreateNote:with:)'
+    - Selector: 'resolveGroupNameForCreateNote:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveGroupName(forCreateNote:with:)'
+    - Selector: 'resolveTitleForCreateNote:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTitle(forCreateNote:with:)'
+  - Name: INCreateTaskListIntentHandling
+    Methods:
+    - Selector: 'confirmCreateTaskList:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(createTaskList:completion:)'
+    - Selector: 'handleCreateTaskList:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(createTaskList:completion:)'
+    - Selector: 'resolveGroupNameForCreateTaskList:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveGroupName(forCreateTaskList:with:)'
+    - Selector: 'resolveTaskTitlesForCreateTaskList:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTaskTitles(forCreateTaskList:with:)'
+    - Selector: 'resolveTitleForCreateTaskList:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTitle(forCreateTaskList:with:)'
+  - Name: INDeleteFilePermanentlyIntentHandling
+    Methods:
+    - Selector: 'confirmDeleteFilePermanently:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(deleteFilePermanently:completion:)'
+    - Selector: 'handleDeleteFilePermanently:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(deleteFilePermanently:completion:)'
+  - Name: INEndWorkoutIntentHandling
+    Methods:
+    - Selector: 'confirmEndWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(endWorkout:completion:)'
+    - Selector: 'handleEndWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(endWorkout:completion:)'
+    - Selector: 'resolveWorkoutNameForEndWorkout:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveWorkoutName(forEndWorkout:with:)'
+  - Name: INGetCarLockStatusIntentHandling
+    Methods:
+    - Selector: 'confirmGetCarLockStatus:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(getCarLockStatus:completion:)'
+    - Selector: 'handleGetCarLockStatus:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(getCarLockStatus:completion:)'
+    - Selector: 'resolveCarNameForGetCarLockStatus:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCarName(forGetCarLockStatus:with:)'
+  - Name: INGetCarPowerLevelStatusIntentHandling
+    Methods:
+    - Selector: 'confirmGetCarPowerLevelStatus:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(getCarPowerLevelStatus:completion:)'
+    - Selector: 'handleGetCarPowerLevelStatus:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(getCarPowerLevelStatus:completion:)'
+    - Selector: 'resolveCarNameForGetCarPowerLevelStatus:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCarName(forGetCarPowerLevelStatus:with:)'
+  - Name: INGetFileInformationIntentHandling
+    Methods:
+    - Selector: 'confirmGetFileInformation:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(getFileInformation:completion:)'
+    - Selector: 'handleGetFileInformation:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(getFileInformation:completion:)'
+    - Selector: 'resolveEntityNameForGetFileInformation:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityName(forGetFileInformation:with:)'
+    - Selector: 'resolveEntityTypeForGetFileInformation:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityType(forGetFileInformation:with:)'
+    - Selector: 'resolvePropertyNameForGetFileInformation:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePropertyName(forGetFileInformation:with:)'
+    - Selector: 'resolveQualifierForGetFileInformation:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveQualifier(forGetFileInformation:with:)'
+  - Name: INGetRideStatusIntentHandling
+    Methods:
+    - Selector: 'confirmGetRideStatus:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(getRideStatus:completion:)'
+    - Selector: 'handleGetRideStatus:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(getRideStatus:completion:)'
+    - Selector: 'startSendingUpdatesForGetRideStatus:toObserver:'
+      MethodKind: Instance
+      SwiftName: 'startSendingUpdates(forGetRideStatus:to:)'
+    - Selector: 'stopSendingUpdatesForGetRideStatus:'
+      MethodKind: Instance
+      SwiftName: 'stopSendingUpdates(forGetRideStatus:)'
+  - Name: INGetVisualCodeIntentHandling
+    Methods:
+    - Selector: 'confirmGetVisualCode:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(getVisualCode:completion:)'
+    - Selector: 'handleGetVisualCode:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(getVisualCode:completion:)'
+    - Selector: 'resolveVisualCodeTypeForGetVisualCode:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveVisualCodeType(forGetVisualCode:with:)'
+  - Name: INListRideOptionsIntentHandling
+    Methods:
+    - Selector: 'confirmListRideOptions:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(listRideOptions:completion:)'
+    - Selector: 'handleListRideOptions:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(listRideOptions:completion:)'
+    - Selector: 'resolveDropOffLocationForListRideOptions:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDropOffLocation(forListRideOptions:with:)'
+    - Selector: 'resolvePickupLocationForListRideOptions:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePickupLocation(forListRideOptions:with:)'
+  - Name: INMoveFileIntentHandling
+    Methods:
+    - Selector: 'confirmMoveFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(moveFile:completion:)'
+    - Selector: 'handleMoveFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(moveFile:completion:)'
+    - Selector: 'resolveDestinationNameForMoveFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDestinationName(forMoveFile:with:)'
+    - Selector: 'resolveDestinationTypeForMoveFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDestinationType(forMoveFile:with:)'
+    - Selector: 'resolveEntityNamesForMoveFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityNames(forMoveFile:with:)'
+    - Selector: 'resolveEntityTypesForMoveFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityTypes(forMoveFile:with:)'
+    - Selector: 'resolvePropertiesForMoveFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveProperties(forMoveFile:with:)'
+    - Selector: 'resolveSourceNameForMoveFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSourceName(forMoveFile:with:)'
+    - Selector: 'resolveSourceTypeForMoveFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSourceType(forMoveFile:with:)'
+  - Name: INOpenFileIntentHandling
+    Methods:
+    - Selector: 'confirmOpenFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(openFile:completion:)'
+    - Selector: 'handleOpenFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(openFile:completion:)'
+    - Selector: 'resolveAppIdForOpenFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAppId(forOpenFile:with:)'
+    - Selector: 'resolveEntityNameForOpenFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityName(forOpenFile:with:)'
+    - Selector: 'resolveEntityTypeForOpenFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityType(forOpenFile:with:)'
+    - Selector: 'resolvePropertiesForOpenFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveProperties(forOpenFile:with:)'
+    - Selector: 'resolveScopeEntityNameForOpenFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveScopeEntityName(forOpenFile:with:)'
+    - Selector: 'resolveScopeForOpenFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveScope(forOpenFile:with:)'
+  - Name: INPauseWorkoutIntentHandling
+    Methods:
+    - Selector: 'confirmPauseWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(pauseWorkout:completion:)'
+    - Selector: 'handlePauseWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(pauseWorkout:completion:)'
+    - Selector: 'resolveWorkoutNameForPauseWorkout:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveWorkoutName(forPauseWorkout:with:)'
+  - Name: INPayBillIntentHandling
+    Methods:
+    - Selector: 'confirmPayBill:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(payBill:completion:)'
+    - Selector: 'handlePayBill:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(payBill:completion:)'
+    - Selector: 'resolveBillPayeeForPayBill:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveBillPayee(forPayBill:with:)'
+    - Selector: 'resolveBillTypeForPayBill:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveBillType(forPayBill:with:)'
+    - Selector: 'resolveDueDateForPayBill:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDueDate(forPayBill:with:)'
+    - Selector: 'resolveFromAccountForPayBill:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveFromAccount(forPayBill:with:)'
+    - Selector: 'resolveTransactionAmountForPayBill:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTransactionAmount(forPayBill:with:)'
+    - Selector: 'resolveTransactionNoteForPayBill:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTransactionNote(forPayBill:with:)'
+    - Selector: 'resolveTransactionScheduledDateForPayBill:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTransactionScheduledDate(forPayBill:with:)'
+  - Name: INPlayAudioMessageIntentHandling
+    Methods:
+    - Selector: 'confirmPlayAudioMessage:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(playAudioMessage:completion:)'
+    - Selector: 'handlePlayAudioMessage:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(playAudioMessage:completion:)'
+  - Name: INPlayVoicemailIntentHandling
+    Methods:
+    - Selector: 'confirmPlayVoicemail:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(playVoicemail:completion:)'
+    - Selector: 'handlePlayVoicemail:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(playVoicemail:completion:)'
+    - Selector: 'resolveCallRecordIdentifierForPlayVoicemail:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCallRecordIdentifier(forPlayVoicemail:with:)'
+  - Name: INQueryHomeIntentHandling
+    Methods:
+    - Selector: 'confirmQueryHome:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(queryHome:completion:)'
+    - Selector: 'handleQueryHome:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(queryHome:completion:)'
+    - Selector: 'resolveEntitiesForQueryHome:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntities(forQueryHome:with:)'
+  - Name: INRequestPaymentIntentHandling
+    Methods:
+    - Selector: 'confirmRequestPayment:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(requestPayment:completion:)'
+    - Selector: 'handleRequestPayment:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(requestPayment:completion:)'
+    - Selector: 'resolveCurrencyAmountForRequestPayment:completion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCurrencyAmount(forRequestPayment:with:)'
+    - Selector: 'resolveCurrencyAmountForRequestPayment:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCurrencyAmount(forRequestPayment:with:)'
+    - Selector: 'resolveNoteForRequestPayment:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveNote(forRequestPayment:with:)'
+    - Selector: 'resolvePayerForRequestPayment:completion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePayer(forRequestPayment:with:)'
+    - Selector: 'resolvePayerForRequestPayment:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePayer(forRequestPayment:with:)'
+  - Name: INRequestRideIntentHandling
+    Methods:
+    - Selector: 'confirmRequestRide:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(requestRide:completion:)'
+    - Selector: 'handleRequestRide:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(requestRide:completion:)'
+    - Selector: 'resolveDropOffLocationForRequestRide:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDropOffLocation(forRequestRide:with:)'
+    - Selector: 'resolvePartySizeForRequestRide:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePartySize(forRequestRide:with:)'
+    - Selector: 'resolvePickupLocationForRequestRide:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePickupLocation(forRequestRide:with:)'
+    - Selector: 'resolveRideOptionNameForRequestRide:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRideOptionName(forRequestRide:with:)'
+    - Selector: 'resolveScheduledPickupTimeForRequestRide:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveScheduledPickupTime(forRequestRide:with:)'
+  - Name: INResumeWorkoutIntentHandling
+    Methods:
+    - Selector: 'confirmResumeWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(resumeWorkout:completion:)'
+    - Selector: 'handleResumeWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(resumeWorkout:completion:)'
+    - Selector: 'resolveWorkoutNameForResumeWorkout:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveWorkoutName(forResumeWorkout:with:)'
+  - Name: INSaveProfileInCarIntentHandling
+    Methods:
+    - Selector: 'confirmSaveProfileInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(saveProfileInCar:completion:)'
+    - Selector: 'handleSaveProfileInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(saveProfileInCar:completion:)'
+    - Selector: 'resolveProfileNameForSaveProfileInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveProfileName(forSaveProfileInCar:with:)'
+    - Selector: 'resolveProfileNumberForSaveProfileInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveProfileNumber(forSaveProfileInCar:with:)'
+  - Name: INScanVisualCodeIntentHandling
+    Methods:
+    - Selector: 'confirmScanVisualCode:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(scanVisualCode:completion:)'
+    - Selector: 'handleScanVisualCode:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(scanVisualCode:completion:)'
+  - Name: INSearchCallHistoryIntentHandling
+    Methods:
+    - Selector: 'confirmSearchCallHistory:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(searchCallHistory:completion:)'
+    - Selector: 'handleSearchCallHistory:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(searchCallHistory:completion:)'
+    - Selector: 'resolveCallTypeForSearchCallHistory:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCallType(forSearchCallHistory:with:)'
+    - Selector: 'resolveCallTypesForSearchCallHistory:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCallTypes(forSearchCallHistory:with:)'
+    - Selector: 'resolveDateCreatedForSearchCallHistory:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDateCreated(forSearchCallHistory:with:)'
+    - Selector: 'resolveRecipientForSearchCallHistory:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRecipient(forSearchCallHistory:with:)'
+    - Selector: 'resolveUnseenForSearchCallHistory:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveUnseen(forSearchCallHistory:with:)'
+  - Name: INSearchForAccountsIntentHandling
+    Methods:
+    - Selector: 'confirmSearchForAccounts:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(searchForAccounts:completion:)'
+    - Selector: 'handleSearchForAccounts:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(searchForAccounts:completion:)'
+    - Selector: 'resolveAccountNicknameForSearchForAccounts:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAccountNickname(forSearchForAccounts:with:)'
+    - Selector: 'resolveAccountTypeForSearchForAccounts:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAccountType(forSearchForAccounts:with:)'
+    - Selector: 'resolveOrganizationNameForSearchForAccounts:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveOrganizationName(forSearchForAccounts:with:)'
+    - Selector: 'resolveRequestedBalanceTypeForSearchForAccounts:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRequestedBalanceType(forSearchForAccounts:with:)'
+  - Name: INSearchForBillsIntentHandling
+    Methods:
+    - Selector: 'confirmSearchForBills:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(searchForBills:completion:)'
+    - Selector: 'handleSearchForBills:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(searchForBills:completion:)'
+    - Selector: 'resolveBillPayeeForSearchForBills:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveBillPayee(forSearchForBills:with:)'
+    - Selector: 'resolveBillTypeForSearchForBills:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveBillType(forSearchForBills:with:)'
+    - Selector: 'resolveDueDateRangeForSearchForBills:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDueDateRange(forSearchForBills:with:)'
+    - Selector: 'resolvePaymentDateRangeForSearchForBills:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePaymentDateRange(forSearchForBills:with:)'
+    - Selector: 'resolveStatusForSearchForBills:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveStatus(forSearchForBills:with:)'
+  - Name: INSearchForFilesIntentHandling
+    Methods:
+    - Selector: 'confirmSearchForFiles:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(searchForFiles:completion:)'
+    - Selector: 'handleSearchForFiles:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(searchForFiles:completion:)'
+    - Selector: 'resolveAppIdForSearchForFiles:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAppId(forSearchForFiles:with:)'
+    - Selector: 'resolveEntityNameForSearchForFiles:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityName(forSearchForFiles:with:)'
+    - Selector: 'resolveEntityTypeForSearchForFiles:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityType(forSearchForFiles:with:)'
+    - Selector: 'resolvePropertiesForSearchForFiles:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveProperties(forSearchForFiles:with:)'
+    - Selector: 'resolveScopeEntityNameForSearchForFiles:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveScopeEntityName(forSearchForFiles:with:)'
+    - Selector: 'resolveScopeForSearchForFiles:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveScope(forSearchForFiles:with:)'
+  - Name: INSearchForMessagesIntentHandling
+    Methods:
+    - Selector: 'confirmSearchForMessages:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(searchForMessages:completion:)'
+    - Selector: 'handleSearchForMessages:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(searchForMessages:completion:)'
+    - Selector: 'resolveAttributesForSearchForMessages:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAttributes(forSearchForMessages:with:)'
+    - Selector: 'resolveDateTimeRangeForSearchForMessages:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDateTimeRange(forSearchForMessages:with:)'
+    - Selector: 'resolveGroupNamesForSearchForMessages:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveGroupNames(forSearchForMessages:with:)'
+    - Selector: 'resolveRecipientsForSearchForMessages:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRecipients(forSearchForMessages:with:)'
+    - Selector: 'resolveSendersForSearchForMessages:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSenders(forSearchForMessages:with:)'
+    - Selector: 'resolveSpeakableGroupNamesForSearchForMessages:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSpeakableGroupNames(forSearchForMessages:with:)'
+  - Name: INSearchForNotebookItemsIntentHandling
+    Methods:
+    - Selector: 'confirmSearchForNotebookItems:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(searchForNotebookItems:completion:)'
+    - Selector: 'handleSearchForNotebookItems:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(searchForNotebookItems:completion:)'
+    - Selector: 'resolveContentForSearchForNotebookItems:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveContent(forSearchForNotebookItems:with:)'
+    - Selector: 'resolveDateSearchTypeForSearchForNotebookItems:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDateSearchType(forSearchForNotebookItems:with:)'
+    - Selector: 'resolveDateTimeForSearchForNotebookItems:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDateTime(forSearchForNotebookItems:with:)'
+    - Selector: 'resolveItemTypeForSearchForNotebookItems:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveItemType(forSearchForNotebookItems:with:)'
+    - Selector: 'resolveLocationForSearchForNotebookItems:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveLocation(forSearchForNotebookItems:with:)'
+    - Selector: 'resolveLocationSearchTypeForSearchForNotebookItems:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveLocationSearchType(forSearchForNotebookItems:with:)'
+    - Selector: 'resolveStatusForSearchForNotebookItems:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveStatus(forSearchForNotebookItems:with:)'
+    - Selector: 'resolveTitleForSearchForNotebookItems:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTitle(forSearchForNotebookItems:with:)'
+  - Name: INSearchForPhotosIntentHandling
+    Methods:
+    - Selector: 'confirmSearchForPhotos:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(searchForPhotos:completion:)'
+    - Selector: 'handleSearchForPhotos:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(searchForPhotos:completion:)'
+    - Selector: 'resolveAlbumNameForSearchForPhotos:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAlbumName(forSearchForPhotos:with:)'
+    - Selector: 'resolveDateCreatedForSearchForPhotos:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDateCreated(forSearchForPhotos:with:)'
+    - Selector: 'resolveLocationCreatedForSearchForPhotos:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveLocationCreated(forSearchForPhotos:with:)'
+    - Selector: 'resolvePeopleInPhotoForSearchForPhotos:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePeopleInPhoto(forSearchForPhotos:with:)'
+    - Selector: 'resolveSearchTermsForSearchForPhotos:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSearchTerms(forSearchForPhotos:with:)'
+  - Name: INSendMessageIntentHandling
+    Methods:
+    - Selector: 'confirmSendMessage:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(sendMessage:completion:)'
+    - Selector: 'handleSendMessage:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(sendMessage:completion:)'
+    - Selector: 'resolveContentForSendMessage:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveContent(forSendMessage:with:)'
+    - Selector: 'resolveGroupNameForSendMessage:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveGroupName(forSendMessage:with:)'
+    - Selector: 'resolveRecipientsForSendMessage:completion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRecipients(forSendMessage:with:)'
+    - Selector: 'resolveRecipientsForSendMessage:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRecipients(forSendMessage:with:)'
+    - Selector: 'resolveSpeakableGroupNameForSendMessage:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSpeakableGroupName(forSendMessage:with:)'
+  - Name: INSendPaymentIntentHandling
+    Methods:
+    - Selector: 'confirmSendPayment:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(sendPayment:completion:)'
+    - Selector: 'handleSendPayment:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(sendPayment:completion:)'
+    - Selector: 'resolveCurrencyAmountForSendPayment:completion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCurrencyAmount(forSendPayment:with:)'
+    - Selector: 'resolveCurrencyAmountForSendPayment:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCurrencyAmount(forSendPayment:with:)'
+    - Selector: 'resolveNoteForSendPayment:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveNote(forSendPayment:with:)'
+    - Selector: 'resolvePayeeForSendPayment:completion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePayee(forSendPayment:with:)'
+    - Selector: 'resolvePayeeForSendPayment:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePayee(forSendPayment:with:)'
+  - Name: INSetAudioSourceInCarIntentHandling
+    Methods:
+    - Selector: 'confirmSetAudioSourceInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setAudioSourceInCar:completion:)'
+    - Selector: 'handleSetAudioSourceInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setAudioSourceInCar:completion:)'
+    - Selector: 'resolveAudioSourceForSetAudioSourceInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAudioSource(forSetAudioSourceInCar:with:)'
+    - Selector: 'resolveRelativeAudioSourceReferenceForSetAudioSourceInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRelativeAudioSourceReference(forSetAudioSourceInCar:with:)'
+  - Name: INSetCarLockStatusIntentHandling
+    Methods:
+    - Selector: 'confirmSetCarLockStatus:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setCarLockStatus:completion:)'
+    - Selector: 'handleSetCarLockStatus:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setCarLockStatus:completion:)'
+    - Selector: 'resolveCarNameForSetCarLockStatus:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCarName(forSetCarLockStatus:with:)'
+    - Selector: 'resolveLockedForSetCarLockStatus:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveLocked(forSetCarLockStatus:with:)'
+  - Name: INSetClimateSettingsInCarIntentHandling
+    Methods:
+    - Selector: 'confirmSetClimateSettingsInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setClimateSettingsInCar:completion:)'
+    - Selector: 'handleSetClimateSettingsInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setClimateSettingsInCar:completion:)'
+    - Selector: 'resolveAirCirculationModeForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAirCirculationMode(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveClimateZoneForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveClimateZone(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveEnableAirConditionerForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEnableAirConditioner(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveEnableAutoModeForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEnableAutoMode(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveEnableClimateControlForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEnableClimateControl(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveEnableFanForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEnableFan(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveFanSpeedIndexForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveFanSpeedIndex(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveFanSpeedPercentageForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveFanSpeedPercentage(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveRelativeFanSpeedSettingForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRelativeFanSpeedSetting(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveRelativeTemperatureSettingForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRelativeTemperatureSetting(forSetClimateSettingsInCar:with:)'
+    - Selector: 'resolveTemperatureForSetClimateSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTemperature(forSetClimateSettingsInCar:with:)'
+  - Name: INSetDefrosterSettingsInCarIntentHandling
+    Methods:
+    - Selector: 'confirmSetDefrosterSettingsInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setDefrosterSettingsInCar:completion:)'
+    - Selector: 'handleSetDefrosterSettingsInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setDefrosterSettingsInCar:completion:)'
+    - Selector: 'resolveDefrosterForSetDefrosterSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDefroster(forSetDefrosterSettingsInCar:with:)'
+    - Selector: 'resolveEnableForSetDefrosterSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEnable(forSetDefrosterSettingsInCar:with:)'
+  - Name: INSetMessageAttributeIntentHandling
+    Methods:
+    - Selector: 'confirmSetMessageAttribute:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setMessageAttribute:completion:)'
+    - Selector: 'handleSetMessageAttribute:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setMessageAttribute:completion:)'
+    - Selector: 'resolveAttributeForSetMessageAttribute:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAttribute(forSetMessageAttribute:with:)'
+  - Name: INSetProfileInCarIntentHandling
+    Methods:
+    - Selector: 'confirmSetProfileInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setProfileInCar:completion:)'
+    - Selector: 'handleSetProfileInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setProfileInCar:completion:)'
+    - Selector: 'resolveProfileNameForSetProfileInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveProfileName(forSetProfileInCar:with:)'
+    - Selector: 'resolveProfileNumberForSetProfileInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveProfileNumber(forSetProfileInCar:with:)'
+  - Name: INSetRadioStationIntentHandling
+    Methods:
+    - Selector: 'confirmSetRadioStation:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setRadioStation:completion:)'
+    - Selector: 'handleSetRadioStation:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setRadioStation:completion:)'
+    - Selector: 'resolveChannelForSetRadioStation:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveChannel(forSetRadioStation:with:)'
+    - Selector: 'resolveFrequencyForSetRadioStation:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveFrequency(forSetRadioStation:with:)'
+    - Selector: 'resolvePresetNumberForSetRadioStation:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePresetNumber(forSetRadioStation:with:)'
+    - Selector: 'resolveRadioTypeForSetRadioStation:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRadioType(forSetRadioStation:with:)'
+    - Selector: 'resolveStationNameForSetRadioStation:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveStationName(forSetRadioStation:with:)'
+  - Name: INSetSeatSettingsInCarIntentHandling
+    Methods:
+    - Selector: 'confirmSetSeatSettingsInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setSeatSettingsInCar:completion:)'
+    - Selector: 'handleSetSeatSettingsInCar:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setSeatSettingsInCar:completion:)'
+    - Selector: 'resolveEnableCoolingForSetSeatSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEnableCooling(forSetSeatSettingsInCar:with:)'
+    - Selector: 'resolveEnableHeatingForSetSeatSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEnableHeating(forSetSeatSettingsInCar:with:)'
+    - Selector: 'resolveEnableMassageForSetSeatSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEnableMassage(forSetSeatSettingsInCar:with:)'
+    - Selector: 'resolveLevelForSetSeatSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveLevel(forSetSeatSettingsInCar:with:)'
+    - Selector: 'resolveRelativeLevelSettingForSetSeatSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRelativeLevelSetting(forSetSeatSettingsInCar:with:)'
+    - Selector: 'resolveSeatForSetSeatSettingsInCar:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSeat(forSetSeatSettingsInCar:with:)'
+  - Name: INSetTaskAttributeIntentHandling
+    Methods:
+    - Selector: 'confirmSetTaskAttribute:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setTaskAttribute:completion:)'
+    - Selector: 'handleSetTaskAttribute:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setTaskAttribute:completion:)'
+    - Selector: 'resolveSpatialEventTriggerForSetTaskAttribute:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveSpatialEventTrigger(forSetTaskAttribute:with:)'
+    - Selector: 'resolveStatusForSetTaskAttribute:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveStatus(forSetTaskAttribute:with:)'
+    - Selector: 'resolveTargetTaskForSetTaskAttribute:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTargetTask(forSetTaskAttribute:with:)'
+    - Selector: 'resolveTemporalEventTriggerForSetTaskAttribute:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTemporalEventTrigger(forSetTaskAttribute:with:)'
+  - Name: INShareFileIntentHandling
+    Methods:
+    - Selector: 'confirmShareFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(shareFile:completion:)'
+    - Selector: 'handleShareFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(shareFile:completion:)'
+    - Selector: 'resolveEntityNamesForShareFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityNames(forShareFile:with:)'
+    - Selector: 'resolveRecipientsForShareFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveRecipients(forShareFile:with:)'
+    - Selector: 'resolveShareModeForShareFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveShareMode(forShareFile:with:)'
+  - Name: INSpeakable
+    Properties:
+    - Name: spokenPhrase
+      Nullability: O
+  - Name: INStartAudioCallIntentHandling
+    Methods:
+    - Selector: 'confirmStartAudioCall:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(startAudioCall:completion:)'
+    - Selector: 'handleStartAudioCall:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(startAudioCall:completion:)'
+    - Selector: 'resolveContactsForStartAudioCall:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveContacts(forStartAudioCall:with:)'
+    - Selector: 'resolveDestinationTypeForStartAudioCall:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDestinationType(forStartAudioCall:with:)'
+  - Name: INStartPhotoPlaybackIntentHandling
+    Methods:
+    - Selector: 'confirmStartPhotoPlayback:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(startPhotoPlayback:completion:)'
+    - Selector: 'handleStartPhotoPlayback:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(startPhotoPlayback:completion:)'
+    - Selector: 'resolveAlbumNameForStartPhotoPlayback:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAlbumName(forStartPhotoPlayback:with:)'
+    - Selector: 'resolveDateCreatedForStartPhotoPlayback:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDateCreated(forStartPhotoPlayback:with:)'
+    - Selector: 'resolveLocationCreatedForStartPhotoPlayback:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveLocationCreated(forStartPhotoPlayback:with:)'
+    - Selector: 'resolvePeopleInPhotoForStartPhotoPlayback:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePeopleInPhoto(forStartPhotoPlayback:with:)'
+  - Name: INStartVideoCallIntentHandling
+    Methods:
+    - Selector: 'confirmStartVideoCall:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(startVideoCall:completion:)'
+    - Selector: 'handleStartVideoCall:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(startVideoCall:completion:)'
+    - Selector: 'resolveContactsForStartVideoCall:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveContacts(forStartVideoCall:with:)'
+  - Name: INStartWorkoutIntentHandling
+    Methods:
+    - Selector: 'confirmStartWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(startWorkout:completion:)'
+    - Selector: 'handleStartWorkout:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(startWorkout:completion:)'
+    - Selector: 'resolveGoalValueForStartWorkout:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveGoalValue(forStartWorkout:with:)'
+    - Selector: 'resolveIsOpenEndedForStartWorkout:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveIsOpenEnded(forStartWorkout:with:)'
+    - Selector: 'resolveWorkoutGoalUnitTypeForStartWorkout:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveWorkoutGoalUnitType(forStartWorkout:with:)'
+    - Selector: 'resolveWorkoutLocationTypeForStartWorkout:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveWorkoutLocationType(forStartWorkout:with:)'
+    - Selector: 'resolveWorkoutNameForStartWorkout:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveWorkoutName(forStartWorkout:with:)'
+  - Name: INTransferMoneyIntentHandling
+    Methods:
+    - Selector: 'confirmTransferMoney:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(transferMoney:completion:)'
+    - Selector: 'handleTransferMoney:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(transferMoney:completion:)'
+    - Selector: 'resolveFromAccountForTransferMoney:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveFromAccount(forTransferMoney:with:)'
+    - Selector: 'resolveToAccountForTransferMoney:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveToAccount(forTransferMoney:with:)'
+    - Selector: 'resolveTransactionAmountForTransferMoney:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTransactionAmount(forTransferMoney:with:)'
+    - Selector: 'resolveTransactionNoteForTransferMoney:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTransactionNote(forTransferMoney:with:)'
+    - Selector: 'resolveTransactionScheduledDateForTransferMoney:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTransactionScheduledDate(forTransferMoney:with:)'
+  - Name: INUncompressFileIntentHandling
+    Methods:
+    - Selector: 'confirmUncompressFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(uncompressFile:completion:)'
+    - Selector: 'handleUncompressFile:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(uncompressFile:completion:)'
+    - Selector: 'resolveEntityNameForUncompressFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityName(forUncompressFile:with:)'
+    - Selector: 'resolveEntityTypeForUncompressFile:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveEntityType(forUncompressFile:with:)'
+Tags:
+- Name: INIntentErrorCode
+  NSErrorDomain: INIntentErrorDomain

```