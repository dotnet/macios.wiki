#Intents.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-06-10 21:02:48.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-06-29 23:31:39.000000000 -0400
@@ -19,8 +19,6 @@
 + (nullable instancetype)imageWithURL:(NSURL *)URL;
 + (nullable instancetype)imageWithURL:(NSURL *)URL width:(double)width height:(double)height API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
 
-+ (nullable instancetype)imageWithURL:(NSURL *)URL desiredWidth:(double)width height:(double)height API_DEPRECATED("imageWithURL:desiredWidth:height: is deprecated. Use imageWithURL:width:height: instead", ios(11.0, 11.0), watchos(4.0, 4.0), macosx(10.13, 10.13));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2017-06-10 21:02:48.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2017-06-29 23:31:39.000000000 -0400
@@ -5,11 +5,10 @@
 //  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
-// Calls Intent Responses
+#import <Intents/INSearchCallHistoryIntentResponse.h>
 #import <Intents/INStartAudioCallIntentResponse.h>
 #import <Intents/INStartVideoCallIntentResponse.h>
-#import <Intents/INSearchCallHistoryIntentResponse.h>
 
-// Messages Intent Responses
-#import <Intents/INSendMessageIntentResponse.h>
 #import <Intents/INSearchForMessagesIntentResponse.h>
+#import <Intents/INSendMessageIntentResponse.h>
+
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2017-06-10 21:02:48.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2017-06-29 23:31:39.000000000 -0400
@@ -5,11 +5,10 @@
 //  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
-// Calls Intents
+#import <Intents/INSearchCallHistoryIntent.h>
 #import <Intents/INStartAudioCallIntent.h>
 #import <Intents/INStartVideoCallIntent.h>
-#import <Intents/INSearchCallHistoryIntent.h>
 
-// Messages Intents
-#import <Intents/INSendMessageIntent.h>
 #import <Intents/INSearchForMessagesIntent.h>
+#import <Intents/INSendMessageIntent.h>
+
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2017-06-10 21:02:48.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2017-06-29 23:31:39.000000000 -0400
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
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h	2017-06-10 21:02:48.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h	2017-06-29 23:31:39.000000000 -0400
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
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	2017-06-10 21:02:48.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntentResponse.h	2017-06-29 23:31:39.000000000 -0400
@@ -16,7 +16,7 @@
     INStartAudioCallIntentResponseCodeFailureAppConfigurationRequired,
     INStartAudioCallIntentResponseCodeFailureCallingServiceNotAvailable,
     INStartAudioCallIntentResponseCodeFailureContactNotSupportedByApp,
-    INStartAudioCallIntentResponseCodeFailureInvalidNumber API_AVAILABLE(ios(11.0), macosx(10.13)),
+    INStartAudioCallIntentResponseCodeFailureNoValidNumber API_AVAILABLE(ios(11.0), macosx(10.13)),
 } API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 NS_ASSUME_NONNULL_BEGIN

```