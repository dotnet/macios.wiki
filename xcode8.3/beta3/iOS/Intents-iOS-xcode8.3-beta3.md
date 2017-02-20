#Intents.framework
##Alex

``` diff
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayeeResolutionResult.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayeeResolutionResult.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayeeResolutionResult.h	2017-01-30 00:36:16.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayeeResolutionResult.h	2017-02-12 23:27:04.000000000 -0500
@@ -14,15 +14,15 @@
 API_AVAILABLE(ios(10.3), watchos(3.2))
 @interface INBillPayeeResolutionResult : INIntentResolutionResult
 
-// This resolution result is for when the app extension wants to tell Siri to proceed, with a given value. The resolvedValue can be different than the original value. This allows app extensions to apply business logic constraints.
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given bill payee. The resolvedBillPayee can be different than the original bill payee. This allows app extensions to apply business logic constraints.
 // Use +notRequired to continue with a 'nil' value.
-+ (instancetype)successWithResolvedValue:(INBillPayee *)resolvedValue NS_SWIFT_NAME(success(with:));
++ (instancetype)successWithResolvedBillPayee:(INBillPayee *)resolvedBillPayee NS_SWIFT_NAME(success(with:));
 
-// This resolution result is to ask Siri to disambiguate between the provided currency amounts.
-+ (instancetype)disambiguationWithBillPayeesToDisambiguate:(NSArray<INBillPayee *> *)valuesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+// This resolution result is to ask Siri to disambiguate between the provided bill payees.
++ (instancetype)disambiguationWithBillPayeesToDisambiguate:(NSArray<INBillPayee *> *)billPayeesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
 
-// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
-+ (instancetype)confirmationRequiredWithBillPayeeToConfirm:(nullable INBillPayee *)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+// This resolution result is to ask Siri to confirm if this is the bill payee with which the user wants to continue.
++ (instancetype)confirmationRequiredWithBillPayeeToConfirm:(nullable INBillPayee *)billPayeeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
 @end
 
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-01-30 00:36:15.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-02-12 23:27:04.000000000 -0500
@@ -16,7 +16,9 @@
 
 + (instancetype)imageNamed:(NSString *)name;
 + (instancetype)imageWithImageData:(NSData *)imageData;
-+ (nullable instancetype)imageWithURL:(NSURL *)URL;
+
+// This method will throw NSInvalidArgumentException for invalid URLs
++ (instancetype)imageWithURL:(NSURL *)URL;
 
 @end
 
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccountResolutionResult.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccountResolutionResult.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccountResolutionResult.h	2017-01-30 00:36:16.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccountResolutionResult.h	2017-02-12 23:27:05.000000000 -0500
@@ -14,15 +14,15 @@
 API_AVAILABLE(ios(10.3), watchos(3.2))
 @interface INPaymentAccountResolutionResult : INIntentResolutionResult
 
-// This resolution result is for when the app extension wants to tell Siri to proceed, with a given value. The resolvedValue can be different than the original value. This allows app extensions to apply business logic constraints.
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given payment account. The resolvedPaymentAccount can be different than the original payment account. This allows app extensions to apply business logic constraints.
 // Use +notRequired to continue with a 'nil' value.
-+ (instancetype)successWithResolvedValue:(INPaymentAccount *)resolvedValue NS_SWIFT_NAME(success(with:));
++ (instancetype)successWithResolvedPaymentAccount:(INPaymentAccount *)resolvedPaymentAccount NS_SWIFT_NAME(success(with:));
 
-// This resolution result is to ask Siri to disambiguate between the provided currency amounts.
-+ (instancetype)disambiguationWithPaymentAccountsToDisambiguate:(NSArray<INPaymentAccount *> *)valuesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+// This resolution result is to ask Siri to disambiguate between the provided payment accounts.
++ (instancetype)disambiguationWithPaymentAccountsToDisambiguate:(NSArray<INPaymentAccount *> *)paymentAccountsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
 
-// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
-+ (instancetype)confirmationRequiredWithPaymentAccountToConfirm:(nullable INPaymentAccount *)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+// This resolution result is to ask Siri to confirm if this is the payment account with which the user wants to continue.
++ (instancetype)confirmationRequiredWithPaymentAccountToConfirm:(nullable INPaymentAccount *)paymentAccountToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
 @end
 
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmountResolutionResult.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmountResolutionResult.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmountResolutionResult.h	2017-01-30 00:36:16.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmountResolutionResult.h	2017-02-12 23:27:05.000000000 -0500
@@ -14,15 +14,15 @@
 API_AVAILABLE(ios(10.3), watchos(3.2))
 @interface INPaymentAmountResolutionResult : INIntentResolutionResult
 
-// This resolution result is for when the app extension wants to tell Siri to proceed, with a given value. The resolvedValue can be different than the original value. This allows app extensions to apply business logic constraints.
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given payment amount. The resolvedPaymentAmount can be different than the original payment amount. This allows app extensions to apply business logic constraints.
 // Use +notRequired to continue with a 'nil' value.
-+ (instancetype)successWithResolvedValue:(INPaymentAmount *)resolvedValue NS_SWIFT_NAME(success(with:));
++ (instancetype)successWithResolvedPaymentAmount:(INPaymentAmount *)resolvedPaymentAmount NS_SWIFT_NAME(success(with:));
 
-// This resolution result is to ask Siri to disambiguate between the provided currency amounts.
-+ (instancetype)disambiguationWithPaymentAmountsToDisambiguate:(NSArray<INPaymentAmount *> *)valuesToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+// This resolution result is to ask Siri to disambiguate between the provided payment amounts.
++ (instancetype)disambiguationWithPaymentAmountsToDisambiguate:(NSArray<INPaymentAmount *> *)paymentAmountsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
 
-// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
-+ (instancetype)confirmationRequiredWithPaymentAmountToConfirm:(nullable INPaymentAmount *)valueToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+// This resolution result is to ask Siri to confirm if this is the payment amount with which the user wants to continue.
++ (instancetype)confirmationRequiredWithPaymentAmountToConfirm:(nullable INPaymentAmount *)paymentAmountToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
 @end
 
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	2017-01-30 00:36:16.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	2017-02-12 23:27:04.000000000 -0500
@@ -13,7 +13,7 @@
 
 @interface INPerson (SiriAdditions) <INSpeakable>
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *alternativeSiriMatches API_AVAILABLE(ios(10.3), watchos(3.2));
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *siriMatches API_AVAILABLE(ios(10.3), watchos(3.2));
 
 @end
 
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h	2017-02-12 23:27:05.000000000 -0500
@@ -0,0 +1,38 @@
+//
+//  INPerson_Deprecated.h
+//  Intents
+//
+//  Copyright © 2016 Apple. All rights reserved.
+//
+
+#import <Intents/INPerson.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INPerson (Deprecated)
+
+// The identity of the person in the application (e.g. email address, phone number, user handle, etc.)
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *handle  API_DEPRECATED("Use personHandle instead", ios(10.0, 10.0), macosx(10.12, 10.12));
+
+//  This is the preferred convenience initializer if the app knows the name components of the person (e.g. given name, family name, etc).
+- (instancetype)initWithHandle:(NSString *)handle
+                nameComponents:(NSPersonNameComponents *)nameComponents
+             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macosx(10.12, 10.12));
+
+// Use this convenience initializer if the person's name is unknown
+- (instancetype)initWithHandle:(NSString *)handle
+                   displayName:(nullable NSString *)displayName
+             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macosx(10.12, 10.12));
+
+- (instancetype)initWithHandle:(NSString *)handle
+                nameComponents:(nullable NSPersonNameComponents *)nameComponents
+                   displayName:(nullable NSString *)displayName
+                         image:(nullable INImage *)image
+             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macosx(10.12, 10.12));
+
+
+
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h	2017-01-30 00:36:16.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h	2017-02-12 23:27:05.000000000 -0500
@@ -17,6 +17,15 @@
                              partySize:(nullable NSNumber *)partySize
                          paymentMethod:(nullable INPaymentMethod *)paymentMethod NS_REFINED_FOR_SWIFT;
 
+- (instancetype)initWithPickupLocation:(nullable CLPlacemark *)pickupLocation
+                       dropOffLocation:(nullable CLPlacemark *)dropOffLocation
+                        rideOptionName:(nullable INSpeakableString *)rideOptionName
+                             partySize:(nullable NSNumber *)partySize
+                         paymentMethod:(nullable INPaymentMethod *)paymentMethod
+                            pickupTime:(nullable INDateComponentsRange *)scheduledPickupTime NS_REFINED_FOR_SWIFT;
+
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *pickupTime;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	2017-01-30 00:36:16.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	2017-02-12 23:27:04.000000000 -0500
@@ -9,8 +9,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if !(defined(TARGET_OS_OSX) && TARGET_OS_OSX) // TODO: <rdar://problem/30021269> Remove macOS check in INVocabulary.h once symbols are removed from build
-
 typedef NS_ENUM(NSInteger, INVocabularyStringType) {
     /// The name of a contact as a person will say it, for example “Jon Smith”, “Apple”.
     INVocabularyStringTypeContactName = 1,
@@ -58,6 +56,4 @@
 
 @end
 
-#endif
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2017-01-30 00:44:08.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2017-02-12 23:27:05.000000000 -0500
@@ -193,7 +193,8 @@
 #import <Intents/INPerson+SiriAdditions.h>
 
 // Deprecated
+#import <Intents/INPerson_Deprecated.h>
+#import <Intents/INRequestRideIntent_Deprecated.h>
 #import <Intents/INRideDriver_Deprecated.h>
 #import <Intents/INSaveProfileInCarIntent_Deprecated.h>
 #import <Intents/INSetProfileInCarIntent_Deprecated.h>
-#import <Intents/INRequestRideIntent_Deprecated.h>

```