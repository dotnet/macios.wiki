#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/4243

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceTypeResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceTypeResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceTypeResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBalanceTypeResolutionResult.h	2018-05-31 01:40:31.000000000 -0700
@@ -19,13 +19,9 @@
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedBalanceType:(INBalanceType)resolvedBalanceType NS_SWIFT_NAME(success(with:));
 
-+ (instancetype)successWithResolvedValue:(INBalanceType)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedBalanceType:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithBalanceTypeToConfirm:(INBalanceType)balanceTypeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
-+ (instancetype)confirmationRequiredWithValueToConfirm:(INBalanceType)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithBalanceTypeToConfirm:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillDetails.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillDetails.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillDetails.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillDetails.h	2018-05-31 01:40:31.000000000 -0700
@@ -12,14 +12,14 @@
 
 @class INBillPayee;
 @class INCurrencyAmount;
-@class INSpeakableString;
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx)
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INBillDetails : NSObject <NSCopying, NSSecureCoding>
 
-- (id)init NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
 
 - (nullable instancetype)initWithBillType:(INBillType)billType
                             paymentStatus:(INPaymentStatus)paymentStatus
@@ -30,21 +30,22 @@
                                   dueDate:(nullable NSDateComponents *)dueDate
                               paymentDate:(nullable NSDateComponents *)paymentDate NS_DESIGNATED_INITIALIZER;
 
-@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INBillType billType;
-
-@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INPaymentStatus paymentStatus;
-
-// e.g. "Internet bill"
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INBillPayee *billPayee;
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *amountDue;
+
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *minimumDue;
+
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *lateFee;
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *dueDate;
+
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *paymentDate;
 
+@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INBillType billType;
+
+@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INPaymentStatus paymentStatus;
+
 @end
 
 NS_ASSUME_NONNULL_END
-
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayee.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayee.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayee.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INBillPayee.h	2018-05-31 01:40:31.000000000 -0700
@@ -11,24 +11,22 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx)
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INBillPayee : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
 
 - (nullable instancetype)initWithNickname:(INSpeakableString *)nickname
-                                   number:(nullable NSString *)accountNumber
+                                   number:(nullable NSString *)number
                          organizationName:(nullable INSpeakableString *)organizationName NS_DESIGNATED_INITIALIZER;
 
-// e.g. "Internet bill"
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *nickname;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *accountNumber;
 
-// e.g. "Skylab Internet services"
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *organizationName;
 
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationTypeResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationTypeResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationTypeResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallDestinationTypeResolutionResult.h	2018-05-31 01:40:32.000000000 -0700
@@ -18,13 +18,9 @@
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedCallDestinationType:(INCallDestinationType)resolvedCallDestinationType NS_SWIFT_NAME(success(with:));
 
-+ (instancetype)successWithResolvedValue:(INCallDestinationType)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedCallDestinationType:", ios(10.0, 11.0), watchos(3.2, 4.0), macos(10.12, 10.13));
-
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithCallDestinationTypeToConfirm:(INCallDestinationType)callDestinationTypeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
-+ (instancetype)confirmationRequiredWithValueToConfirm:(INCallDestinationType)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithCallDestinationTypeToConfirm:", ios(10.0, 11.0), watchos(3.2, 4.0), macos(10.12, 10.13));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h	2018-05-31 01:40:32.000000000 -0700
@@ -7,17 +7,17 @@
 
 #import <Foundation/Foundation.h>
 
-#import <Intents/INCallRecordType.h>
 #import <Intents/INCallCapability.h>
+#import <Intents/INCallRecordType.h>
 
 @class INPerson;
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13))
 @interface INCallRecord : NSObject <NSCopying, NSSecureCoding>
 
-- (id)init NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
 
 - (instancetype)initWithIdentifier:(NSString *)identifier
                        dateCreated:(nullable NSDate *)dateCreated
@@ -33,14 +33,14 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *caller;
 
-@property (readonly, NS_NONATOMIC_IOSONLY) INCallRecordType callRecordType;
-
-@property (readonly, NS_NONATOMIC_IOSONLY) INCallCapability callCapability;
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType callRecordType;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *callDuration NS_REFINED_FOR_SWIFT;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *unseen NS_REFINED_FOR_SWIFT;
 
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallCapability callCapability;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptions.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordTypeOptions.h	2018-05-31 01:40:32.000000000 -0700
@@ -15,8 +15,8 @@
     INCallRecordTypeOptionOutgoing = (1UL << 0),
     INCallRecordTypeOptionMissed = (1UL << 1),
     INCallRecordTypeOptionReceived = (1UL << 2),
-    INCallRecordTypeOptionLatest = (1UL << 3),
-    INCallRecordTypeOptionVoicemail = (1UL << 4),
+    INCallRecordTypeOptionLatest API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)) = (1UL << 3),
+    INCallRecordTypeOptionVoicemail API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)) = (1UL << 4),
 } API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 #endif // INCallRecordTypeOptions_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	2018-05-31 01:40:32.000000000 -0700
@@ -30,8 +30,8 @@
 - (instancetype)initWithCode:(INCancelRideIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, NS_NONATOMIC_IOSONLY) INCancelRideIntentResponseCode code;
-@property (readwrite, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *cancellationFee; // Used during confirmation to warn the user about any cancellation fees
-@property (readwrite, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *cancellationFeeThreshold; // The time after which canceling the ride will incur the cancellation fee
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *cancellationFee; // Used during confirmation to warn the user about any cancellation fees
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *cancellationFeeThreshold; // The time after which canceling the ride will incur the cancellation fee
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmount.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmount.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmount.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmount.h	2018-05-31 01:40:32.000000000 -0700
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_PROHIBITED(macosx)
 @interface INCurrencyAmount : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchTypeResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchTypeResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchTypeResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateSearchTypeResolutionResult.h	2018-05-31 01:40:32.000000000 -0700
@@ -19,13 +19,9 @@
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedDateSearchType:(INDateSearchType)resolvedDateSearchType NS_SWIFT_NAME(success(with:));
 
-+ (instancetype)successWithResolvedValue:(INDateSearchType)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedDateSearchType:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithDateSearchTypeToConfirm:(INDateSearchType)dateSearchTypeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
-+ (instancetype)confirmationRequiredWithValueToConfirm:(INDateSearchType)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithDateSearchTypeToConfirm:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDefaultCardTemplate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDefaultCardTemplate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDefaultCardTemplate.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDefaultCardTemplate.h	2018-05-31 01:40:32.000000000 -0700
@@ -0,0 +1,25 @@
+//
+//  INDefaultCardTemplate.h
+//  Intents
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Intents/INImage.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_PROHIBITED(macosx)
+@interface INDefaultCardTemplate : NSObject <NSCopying, NSSecureCoding>
+
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *title;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *subtitle;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INImage *image;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithTitle:(NSString *)title NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h	2018-05-31 01:40:32.000000000 -0700
@@ -8,11 +8,11 @@
 #import <Intents/INIntents.h>
 
 #if !TARGET_OS_WATCH
-API_AVAILABLE(macosx(10.13), ios(11.0))
+API_AVAILABLE(ios(11.0)) API_PROHIBITED(macosx)
 @protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INStartVideoCallIntentHandling, INSearchCallHistoryIntentHandling>
 @end
 #else
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_PROHIBITED(macosx)
 @protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INSearchCallHistoryIntentHandling>
 @end
 #endif
@@ -38,23 +38,23 @@
 @end
 
 #if !TARGET_OS_WATCH
-API_AVAILABLE(macosx(10.12), ios(10.0))
+API_AVAILABLE(ios(10.0)) API_PROHIBITED(macosx)
 @protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling, INSetMessageAttributeIntentHandling>
 @end
 #else
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_PROHIBITED(macosx)
 @protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling>
 @end
 #endif
 
-#if __IPHONE_OS_VERSION_MIN_REQUIRED >= 110000
+#if TARGET_OS_IPHONE && __IPHONE_OS_VERSION_MIN_REQUIRED >= 110000
 
 API_AVAILABLE(ios(11.0), watchos(4.0))
 API_UNAVAILABLE(macosx)
 @protocol INPaymentsDomainHandling <INSendPaymentIntentHandling, INRequestPaymentIntentHandling, INPayBillIntentHandling, INSearchForBillsIntentHandling, INSearchForAccountsIntentHandling, INTransferMoneyIntentHandling>
 @end
 
-#elif __IPHONE_OS_VERSION_MIN_REQUIRED >= 100300
+#elif TARGET_OS_IPHONE && __IPHONE_OS_VERSION_MIN_REQUIRED >= 100300
 
 API_AVAILABLE(ios(10.3), watchos(3.2))
 API_UNAVAILABLE(macosx)
@@ -71,12 +71,12 @@
 #endif
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macosx)
+API_PROHIBITED(macosx)
 @protocol INPhotosDomainHandling <INSearchForPhotosIntentHandling, INStartPhotoPlaybackIntentHandling>
 @end
 
 #if !TARGET_OS_WATCH
-#if __IPHONE_OS_VERSION_MIN_REQUIRED >= 110000
+#if TARGET_OS_IPHONE && __IPHONE_OS_VERSION_MIN_REQUIRED >= 110000
 
 API_AVAILABLE(ios(11.0), watchos(4.0))
 API_UNAVAILABLE(macosx)
@@ -107,3 +107,4 @@
 API_UNAVAILABLE(macosx)
 @protocol INVisualCodeDomainHandling <INGetVisualCodeIntentHandling>
 @end
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h	2018-05-31 01:40:32.000000000 -0700
@@ -11,6 +11,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
+API_PROHIBITED(macosx)
 @interface INExtension : NSObject <INIntentHandlerProviding>
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h	2018-05-31 01:40:32.000000000 -0700
@@ -25,8 +25,8 @@
 
 @property (readonly, NS_NONATOMIC_IOSONLY) NSUInteger defaultPartySize; // default party size for an available bookings request
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSDate *defaultBookingDate; // default booking time for an available bookings request
-@property (nullable, NS_NONATOMIC_IOSONLY) NSNumber *maximumPartySize;
-@property (nullable, NS_NONATOMIC_IOSONLY) NSNumber *minimumPartySize;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *maximumPartySize;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *minimumPartySize;
 @property (copy, NS_NONATOMIC_IOSONLY) INImage *providerImage;
 
 - (instancetype)initWithDefaultPartySize:(NSUInteger)defaultPartySize defaultBookingDate:(NSDate *)defaultBookingDate code:(INGetAvailableRestaurantReservationBookingDefaultsIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h	2018-05-31 01:40:32.000000000 -0700
@@ -9,7 +9,6 @@
 // http://mapsconnect.apple.com/info/extensions
 
 #import <Intents/INIntent.h>
-#import <Intents/INIntentResolutionResult.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h	2018-05-31 01:40:32.000000000 -0700
@@ -8,7 +8,7 @@
 //
 // http://mapsconnect.apple.com/info/extensions
 
-#import <Intents/Intents.h>
+#import <Intents/INIntentResponse.h>
 #import <Intents/INRestaurantGuest.h>
 #import <Intents/INRestaurantGuestDisplayPreferences.h>
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIdentifierString.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIdentifierString.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIdentifierString.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIdentifierString.h	2018-05-31 01:40:32.000000000 -0700
@@ -0,0 +1,25 @@
+//
+//  INIdentifierString.h
+//  Intents
+//
+//  Copyright (c) 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INSpeakable.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_DEPRECATED_WITH_REPLACEMENT("INObject", macosx(10.14, 10.14), ios(12.0, 12.0), watchos(5.0, 5.0))
+@interface INIdentifierString : NSObject <INSpeakable, NSCopying, NSSecureCoding>
+
+- (instancetype)initWithString:(NSString *)string;
+- (instancetype)initWithIdentifier:(nullable NSString *)identifier string:(NSString *)string;
+
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
+@property (readonly, strong, NS_NONATOMIC_IOSONLY) NSString *string;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	2018-05-31 01:40:32.000000000 -0700
@@ -9,6 +9,10 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class INImage;
+@class INParameter;
+@class INParameterImage;
+
 API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
 @interface INIntent : NSObject <NSCopying, NSSecureCoding>
 
@@ -19,6 +23,16 @@
 // A human-understandable string representation of the intent's user-facing behavior
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *intentDescription API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
+// A human-understandable string that can be shown to the user as an suggestion of the phrase they might want to use when adding intent as a shortcut to Siri.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *suggestedInvocationPhrase API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
+
+// Set an image associated with a parameter on the receiver. This image will be used in display of the receiver throughout the system.
+- (void)setImage:(INImage * _Nullable)image forParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14));
+- (INImage * _Nullable)imageForParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14));
+
+// The image most relevant for display to the receiver, accounting for both parameter-associated images and other images defined in the receiver.
+- (INImage * _Nullable)keyImage;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2018-05-31 01:40:32.000000000 -0700
@@ -24,6 +24,7 @@
     INIntentErrorRestrictedIntentsNotSupportedByExtension = 2002,
     INIntentErrorNoHandlerProvidedForIntent = 2003,
     INIntentErrorInvalidIntentName = 2004,
+    INIntentErrorNoAppAvailable = 2005,
     
     // Requests
     INIntentErrorRequestTimedOut = 3001,
@@ -35,5 +36,27 @@
     INIntentErrorExtensionLaunchingTimeout = 5000,
     INIntentErrorExtensionBringUpFailed = 5001,
     
+    // Image loading, storage, and retrieval
+    INIntentErrorImageGeneric = 6000,
+    INIntentErrorImageNoServiceAvailable = 6001,
+    INIntentErrorImageStorageFailed = 6002,
+    INIntentErrorImageLoadingFailed = 6003,
+    INIntentErrorImageRetrievalFailed = 6004,
+    INIntentErrorImageProxyLoop = 6005,
+    INIntentErrorImageProxyInvalid = 6006,
+    INIntentErrorImageProxyTimeout = 6007,
+    INIntentErrorImageServiceFailure = 6008,
+    
+    // Voice Shortcuts
+    INIntentErrorVoiceShortcutCreationFailed = 7000,
+    INIntentErrorVoiceShortcutGetFailed = 7001,
+    INIntentErrorVoiceShortcutDeleteFailed = 7002,
+    
+    // Encoding
+    INIntentErrorEncodingGeneric = 8000,
+    INIntentErrorEncodingFailed = 8001,
+    
+    // Decoding
+    INIntentErrorDecodingGeneric = 9000,
     
 } API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h	2018-05-31 01:40:32.000000000 -0700
@@ -11,6 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_PROHIBITED(macosx)
 @protocol INIntentHandlerProviding <NSObject>
 
 // Override this function to provide classes other than the extension's principal class to handle a given intent
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h	2018-05-31 01:40:32.000000000 -0700
@@ -14,7 +14,7 @@
 
 // This user activity will be used to launch the containing application when host application finds appropriate or when users request so.
 // The containing application should implement the continuity app delegate method(s) to consume this user activity.
-@property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSUserActivity *userActivity;
+@property (copy, readwrite, nullable, NS_NONATOMIC_IOSONLY) NSUserActivity *userActivity;
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2018-05-31 01:40:32.000000000 -0700
@@ -26,6 +26,8 @@
 #import <Intents/INResumeWorkoutIntentResponse.h>
 #import <Intents/INStartWorkoutIntentResponse.h>
 
+#import <Intents/INPlayMediaIntentResponse.h>
+
 #import <Intents/INSetRadioStationIntentResponse.h>
 
 #import <Intents/INSearchForMessagesIntentResponse.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2018-05-31 01:40:32.000000000 -0700
@@ -26,6 +26,8 @@
 #import <Intents/INResumeWorkoutIntent.h>
 #import <Intents/INStartWorkoutIntent.h>
 
+#import <Intents/INPlayMediaIntent.h>
+
 #import <Intents/INSetRadioStationIntent.h>
 
 #import <Intents/INSearchForMessagesIntent.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h	2018-05-31 01:40:32.000000000 -0700
@@ -17,6 +17,7 @@
     INIntentHandlingStatusSuccess,
     INIntentHandlingStatusFailure,
     INIntentHandlingStatusDeferredToApplication,
+    INIntentHandlingStatusUserConfirmationRequired API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0)),
 } API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
 
 typedef NS_ENUM(NSInteger, INInteractionDirection) {
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchTypeResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchTypeResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchTypeResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLocationSearchTypeResolutionResult.h	2018-05-31 01:40:32.000000000 -0700
@@ -19,13 +19,9 @@
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedLocationSearchType:(INLocationSearchType)resolvedLocationSearchType NS_SWIFT_NAME(success(with:));
 
-+ (instancetype)successWithResolvedValue:(INLocationSearchType)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedLocationSearchType:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithLocationSearchTypeToConfirm:(INLocationSearchType)locationSearchTypeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
-+ (instancetype)confirmationRequiredWithValueToConfirm:(INLocationSearchType)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithLocationSearchTypeToConfirm:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItem.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItem.h	2018-05-31 01:40:32.000000000 -0700
@@ -0,0 +1,37 @@
+//
+//  INMediaItem.h
+//  Intents
+//
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INMediaItemType.h>
+
+@class INImage;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macosx)
+@interface INMediaItem : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithIdentifier:(nullable NSString *)identifier
+                             title:(nullable NSString *)title
+                              type:(INMediaItemType)type
+                           artwork:(nullable INImage *)artwork NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *title;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INMediaItemType type;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INImage *artwork;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h	2018-05-31 01:40:32.000000000 -0700
@@ -0,0 +1,32 @@
+//
+//  INMediaItemType.h
+//  Intents
+//
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//
+
+#ifndef INMediaItemType_h
+#define INMediaItemType_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INMediaItemType) {
+    INMediaItemTypeUnknown = 0,
+    INMediaItemTypeSong,
+    INMediaItemTypeAlbum,
+    INMediaItemTypeArtist,
+    INMediaItemTypeGenre,
+    INMediaItemTypePlaylist,
+    INMediaItemTypePodcastShow,
+    INMediaItemTypePodcastEpisode,
+    INMediaItemTypePodcastPlaylist,
+    INMediaItemTypeMusicStation,
+    INMediaItemTypeAudioBook,
+    INMediaItemTypeMovie,
+    INMediaItemTypeTVShow,
+    INMediaItemTypeTVShowEpisode,
+    INMediaItemTypeMusicVideo,
+} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
+
+#endif // INMediaItemType_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2018-05-31 01:40:32.000000000 -0700
@@ -32,6 +32,13 @@
     INMessageTypeMediaVideo,
     INMessageTypeMediaPass,
     INMessageTypeMediaAudio,
+    INMessageTypePaymentSent API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0)),
+    INMessageTypePaymentRequest API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0)),
+    INMessageTypePaymentNote API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0)),
+    INMessageTypeAnimoji API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0)),
+    INMessageTypeActivitySnippet API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0)),
+    INMessageTypeFile API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0)),
+    INMessageTypeLink API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0)),
 } API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0));
 
 API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttribute.h	2018-05-31 01:40:32.000000000 -0700
@@ -17,7 +17,7 @@
     INMessageAttributeUnread,
     INMessageAttributeFlagged,
     INMessageAttributeUnflagged,
-    INMessageAttributePlayed API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)),
-} API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
+    INMessageAttributePlayed API_AVAILABLE(ios(11.0), watchos(4.0)),
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_PROHIBITED(macosx);
 
 #endif // INMessageAttribute_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeOptions.h	2018-05-31 01:40:32.000000000 -0700
@@ -16,7 +16,7 @@
     INMessageAttributeOptionUnread = (1UL << 1),
     INMessageAttributeOptionFlagged = (1UL << 2),
     INMessageAttributeOptionUnflagged = (1UL << 3),
-    INMessageAttributeOptionPlayed = (1UL << 4),
+    INMessageAttributeOptionPlayed API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13)) = (1UL << 4),
 } API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12));
 
 #endif // INMessageAttributeOptions_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessageAttributeResolutionResult.h	2018-05-31 01:40:32.000000000 -0700
@@ -11,19 +11,20 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_PROHIBITED(macosx)
 @interface INMessageAttributeResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INMessageAttribute. The resolvedValue can be different than the original INMessageAttribute. This allows app extensions to apply business logic constraints.
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedMessageAttribute:(INMessageAttribute)resolvedMessageAttribute NS_SWIFT_NAME(success(with:));
 
-+ (instancetype)successWithResolvedValue:(INMessageAttribute)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedMessageAttribute:", ios(10.0, 11.0), watchos(3.2, 4.0), macos(10.12, 10.13));
++ (instancetype)successWithResolvedValue:(INMessageAttribute)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedMessageAttribute:", ios(10.0, 11.0), watchos(3.2, 4.0));
 
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithMessageAttributeToConfirm:(INMessageAttribute)messageAttributeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
-+ (instancetype)confirmationRequiredWithValueToConfirm:(INMessageAttribute)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithMessageAttributeToConfirm:", ios(10.0, 11.0), watchos(3.2, 4.0), macos(10.12, 10.13));
++ (instancetype)confirmationRequiredWithValueToConfirm:(INMessageAttribute)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithMessageAttributeToConfirm:", ios(10.0, 11.0), watchos(3.2, 4.0));
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNote.h	2018-05-31 01:40:32.000000000 -0700
@@ -2,28 +2,39 @@
 //  INNote.h
 //  Intents
 //
-//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 
-@class NSDateComponents;
 @class INNoteContent;
 @class INSpeakableString;
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
 @interface INNote : NSObject <NSCopying, NSSecureCoding>
 
-- (instancetype)initWithTitle:(INSpeakableString *)title contents:(NSArray <INNoteContent *> *)contents groupName:(nullable INSpeakableString *)groupName createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
+- (instancetype)initWithTitle:(INSpeakableString *)title
+                     contents:(NSArray<INNoteContent *> *)contents
+                    groupName:(nullable INSpeakableString *)groupName
+        createdDateComponents:(nullable NSDateComponents *)createdDateComponents
+       modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents
+                   identifier:(nullable NSString *)identifier NS_DESIGNATED_INITIALIZER;
 
-@property (readonly, copy) INSpeakableString *title;
-@property (readonly, copy) NSArray <INNoteContent *> *contents;
-@property (readonly, copy, nullable) INSpeakableString *groupName;
-@property (readonly, copy, nullable) NSDateComponents *createdDateComponents;
-@property (readonly, copy, nullable) NSDateComponents *modifiedDateComponents;
-@property (readonly, copy, nullable) NSString *identifier;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INSpeakableString *title;
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSArray<INNoteContent *> *contents;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *groupName;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *createdDateComponents;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *modifiedDateComponents;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
 
 @end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentTypeResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentTypeResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentTypeResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContentTypeResolutionResult.h	2018-05-31 01:40:33.000000000 -0700
@@ -19,13 +19,9 @@
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedNoteContentType:(INNoteContentType)resolvedNoteContentType NS_SWIFT_NAME(success(with:));
 
-+ (instancetype)successWithResolvedValue:(INNoteContentType)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedNoteContentType:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithNoteContentTypeToConfirm:(INNoteContentType)noteContentTypeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
-+ (instancetype)confirmationRequiredWithValueToConfirm:(INNoteContentType)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithNoteContentTypeToConfirm:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INNotebookItemTypeResolutionResult.h	2018-05-31 01:40:33.000000000 -0700
@@ -19,18 +19,12 @@
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedNotebookItemType:(INNotebookItemType)resolvedNotebookItemType NS_SWIFT_NAME(success(with:));
 
-+ (instancetype)successWithResolvedValue:(INNotebookItemType)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedNotebookItemType:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 // This resolution result is to ask Siri to disambiguate between the provided values.
 + (instancetype)disambiguationWithNotebookItemTypesToDisambiguate:(NSArray<NSNumber *> *)notebookItemTypesToDisambiguate NS_REFINED_FOR_SWIFT;
 
-+ (instancetype)disambiguationWithValuesToDisambiguate:(NSArray<NSNumber *> *)valuesToDisambiguate NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("+disambiguationWithNotebookItemTypesToDisambiguate:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithNotebookItemTypeToConfirm:(INNotebookItemType)notebookItemTypeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
-+ (instancetype)confirmationRequiredWithValueToConfirm:(INNotebookItemType)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithNotebookItemTypeToConfirm:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INObject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INObject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INObject.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INObject.h	2018-05-31 01:40:33.000000000 -0700
@@ -0,0 +1,35 @@
+//
+//  INObject.h
+//  Intents
+//
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INSpeakable.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macosx)
+@interface INObject : NSObject <INSpeakable, NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithIdentifier:(nullable NSString *)identifier
+                     displayString:(NSString *)displayString
+                 pronunciationHint:(nullable NSString *)pronunciationHint NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)initWithIdentifier:(nullable NSString *)identifier
+                     displayString:(NSString *)displayString;
+
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *displayString;
+
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSString *pronunciationHint;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h	2018-05-31 01:40:33.000000000 -0700
@@ -13,12 +13,12 @@
 
 @interface INInteraction ()
 
-- (nullable id)parameterValueForParameter:(INParameter *)parameter;
+- (nullable id)parameterValueForParameter:(INParameter *)parameter API_AVAILABLE(ios(11.0));
 
 @end
 
 API_AVAILABLE(ios(11.0))
-@interface INParameter : NSObject <NSSecureCoding>
+@interface INParameter : NSObject <NSSecureCoding, NSCopying>
 
 + (instancetype)parameterForClass:(Class)aClass keyPath:(NSString *)keyPath;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAccount.h	2018-05-31 01:40:33.000000000 -0700
@@ -9,37 +9,35 @@
 
 #import <Intents/INAccountType.h>
 
+@class INBalanceAmount;
+@class INSpeakableString;
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class INSpeakableString;
-@class INBalanceAmount;
-
-API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx)
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INPaymentAccount : NSObject <NSCopying, NSSecureCoding>
 
-- (id)init NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
 
 - (instancetype)initWithNickname:(INSpeakableString *)nickname
-                          number:(nullable NSString *)accountNumber
+                          number:(nullable NSString *)number
                      accountType:(INAccountType)accountType
                 organizationName:(nullable INSpeakableString *)organizationName
                          balance:(nullable INBalanceAmount *)balance
                 secondaryBalance:(nullable INBalanceAmount *)secondaryBalance NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0));
 
 - (nullable instancetype)initWithNickname:(INSpeakableString *)nickname
-                          number:(nullable NSString *)accountNumber
-                     accountType:(INAccountType)accountType
-                organizationName:(nullable INSpeakableString *)organizationName API_DEPRECATED("Please use 'initWithNickname:number:accountType:organizationName:balance:secondaryBalance:' instead", ios(10.3, 11.0), watchos(3.2, 4.0));
+                                   number:(nullable NSString *)number
+                              accountType:(INAccountType)accountType
+                         organizationName:(nullable INSpeakableString *)organizationName API_DEPRECATED("Please use 'initWithNickname:number:accountType:organizationName:balance:secondaryBalance:' instead", ios(10.3, 11.0), watchos(3.2, 4.0));
 
-// e.g. "Salary deposit account"
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *nickname;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *accountNumber;
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INAccountType accountType;
 
-// e.g. "Bank of Narnia"
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *organizationName;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INBalanceAmount *balance API_AVAILABLE(ios(11.0), watchos(4.0));
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmount.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmount.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmount.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentAmount.h	2018-05-31 01:40:33.000000000 -0700
@@ -6,13 +6,15 @@
 //
 
 #import <Foundation/Foundation.h>
+
 #import <Intents/INAmountType.h>
 
 @class INCurrencyAmount;
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx)
+API_AVAILABLE(ios(10.3), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INPaymentAmount : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -22,7 +24,7 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *amount;
 
-@property (readonly, NS_NONATOMIC_IOSONLY) INAmountType amountType;
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INAmountType amountType;
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h	2018-05-31 01:40:33.000000000 -0700
@@ -13,7 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INPaymentMethod : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -25,15 +26,12 @@
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INPaymentMethodType type;
 
-// The name of this payment method, e.g. "Flyover Rewards".
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *name;
 
-// The identification hint for this payment method, e.g. "(···· 1259)"
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identificationHint;
-
-// An image that represents this payment method (e.g. the card's brand).
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INImage *icon;
 
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identificationHint;
+
 // This payment method represents Apple Pay. Its .type will be INPaymentMethodTypeApplePay. The .name, .identificationHint and .icon properties are not significant for this type of payment method.
 + (instancetype)applePayPaymentMethod;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentRecord.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentRecord.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentRecord.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentRecord.h	2018-05-31 01:40:33.000000000 -0700
@@ -9,17 +9,17 @@
 
 #import <Intents/INPaymentStatus.h>
 
-NS_ASSUME_NONNULL_BEGIN
-
 @class INCurrencyAmount;
-@class INImage;
 @class INPaymentMethod;
 @class INPerson;
 
-API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INPaymentRecord : NSObject <NSCopying, NSSecureCoding>
 
-- (id)init NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
 
 - (nullable instancetype)initWithPayee:(nullable INPerson *)payee
                                  payer:(nullable INPerson *)payer
@@ -40,17 +40,14 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *payer;
 
-// The currency amount of the payment being sent or received.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *currencyAmount;
 
-// The payment method being used.
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentMethod *paymentMethod;
-
-// Note of the payment being sent or received.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *note;
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INPaymentStatus status;
 
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPaymentMethod *paymentMethod;
+
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCurrencyAmount *feeAmount;
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	2018-05-31 01:40:33.000000000 -0700
@@ -14,10 +14,10 @@
 @interface INPerson (SiriAdditions) <INSpeakable>
 
 // This property is filled in with what Siri thinks are close matches to what the user said
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *siriMatches API_AVAILABLE(ios(10.3), watchos(3.2));
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *siriMatches API_AVAILABLE(ios(10.3), watchos(3.2)) API_PROHIBITED(macosx);
 
 // This property is set to YES when the user says things like "Search for messages from me", etc.
-@property (readonly, NS_NONATOMIC_IOSONLY) BOOL isMe API_AVAILABLE(ios(11.0), macosx(10.13));
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) BOOL isMe API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	2018-05-31 01:40:33.000000000 -0700
@@ -24,7 +24,15 @@
                          displayName:(nullable NSString *)displayName
                                image:(nullable INImage *)image
                    contactIdentifier:(nullable NSString *)contactIdentifier
-                    customIdentifier:(nullable NSString *)customIdentifier NS_DESIGNATED_INITIALIZER;
+                    customIdentifier:(nullable NSString *)customIdentifier;
+
+- (instancetype)initWithPersonHandle:(INPersonHandle *)personHandle
+                      nameComponents:(nullable NSPersonNameComponents *)nameComponents
+                         displayName:(nullable NSString *)displayName
+                               image:(nullable INImage *)image
+                   contactIdentifier:(nullable NSString *)contactIdentifier
+                    customIdentifier:(nullable NSString *)customIdentifier
+                                isMe:(BOOL)isMe NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14));
 
 // The identity of the person in the application
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPersonHandle *personHandle;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h	2018-05-31 01:40:33.000000000 -0700
@@ -8,7 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <Intents/IntentsDefines.h>
 
-typedef NSString *INPersonHandleLabel NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString *INPersonHandleLabel NS_TYPED_EXTENSIBLE_ENUM;
 
 INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHome NS_SWIFT_NAME(INPersonHandleLabel.home) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
 INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWork NS_SWIFT_NAME(INPersonHandleLabel.work) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonRelationship.h	2018-05-31 01:40:33.000000000 -0700
@@ -8,7 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <Intents/IntentsDefines.h>
 
-typedef NSString *INPersonRelationship NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString *INPersonRelationship NS_TYPED_EXTENSIBLE_ENUM;
 
 INTENTS_EXTERN INPersonRelationship const INPersonRelationshipFather NS_SWIFT_NAME(INPersonRelationship.father) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
 INTENTS_EXTERN INPersonRelationship const INPersonRelationshipMother NS_SWIFT_NAME(INPersonRelationship.mother) API_AVAILABLE(ios(10.2), watchos(3.2), macosx(10.12.2));
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPhotoAttributeOptions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPhotoAttributeOptions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPhotoAttributeOptions.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPhotoAttributeOptions.h	2018-05-31 01:40:33.000000000 -0700
@@ -36,6 +36,11 @@
     INPhotoAttributeOptionMonoFilter = (1UL << 21),
     INPhotoAttributeOptionFadeFilter = (1UL << 22),
     INPhotoAttributeOptionProcessFilter = (1UL << 23),
-} API_AVAILABLE(ios(10.0), watchos(3.2));
+    INPhotoAttributeOptionPortraitPhoto API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)) = (1UL << 24),
+    INPhotoAttributeOptionLivePhoto API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)) = (1UL << 25),
+    INPhotoAttributeOptionLoopPhoto API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)) = (1UL << 26),
+    INPhotoAttributeOptionBouncePhoto API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)) = (1UL << 27),
+    INPhotoAttributeOptionLongExposurePhoto API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)) = (1UL << 28),
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_PROHIBITED(macosx);
 
 #endif // INPhotoAttributeOptions_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntent.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntent.h	2018-05-31 01:41:09.000000000 -0700
@@ -0,0 +1,94 @@
+//
+//  INPlayMediaIntent.h
+//  Intents
+//
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+#import <Intents/INIntentResolutionResult.h>
+
+#import <Intents/INPlaybackRepeatMode.h>
+
+@class INMediaItem;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macosx)
+@interface INPlayMediaIntent : INIntent
+
+- (instancetype)initWithMediaItems:(nullable NSArray<INMediaItem *> *)mediaItems
+                    mediaContainer:(nullable INMediaItem *)mediaContainer
+                      playShuffled:(nullable NSNumber *)playShuffled
+                playbackRepeatMode:(INPlaybackRepeatMode)playbackRepeatMode
+                    resumePlayback:(nullable NSNumber *)resumePlayback NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INMediaItem *> *mediaItems;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INMediaItem *mediaContainer;
+
+// An NSNumber representing a boolean value where true indicates that the media should be shuffled
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *playShuffled NS_REFINED_FOR_SWIFT;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INPlaybackRepeatMode playbackRepeatMode;
+
+// An NSNumber representing a boolean value where true indicates that the media should be resumed
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *resumePlayback NS_REFINED_FOR_SWIFT;
+
+@end
+
+@class INPlayMediaIntentResponse;
+
+/*!
+ @abstract Protocol to declare support for handling an INPlayMediaIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
+ @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
+ */
+
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macosx)
+@protocol INPlayMediaIntentHandling <NSObject>
+
+@required
+
+/*!
+ @abstract Handling method - Execute the task represented by the INPlayMediaIntent that's passed in
+ @discussion Called to actually execute the intent. The app must return a response for this intent.
+
+ @param  intent The input intent
+ @param  completion The response handling block takes a INPlayMediaIntentResponse containing the details of the result of having executed the intent
+
+ @see  INPlayMediaIntentResponse
+ */
+
+- (void)handlePlayMedia:(INPlayMediaIntent *)intent
+             completion:(void (^)(INPlayMediaIntentResponse *response))completion NS_SWIFT_NAME(handle(intent:completion:));
+
+@optional
+
+/*!
+ @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
+ @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INPlayMediaIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
+
+ @see INPlayMediaIntentResponse
+ */
+
+- (void)confirmPlayMedia:(INPlayMediaIntent *)intent
+              completion:(void (^)(INPlayMediaIntentResponse *response))completion NS_SWIFT_NAME(confirm(intent:completion:));
+
+/*!
+ @abstract Resolution methods - Determine if this intent is ready for the next step (confirmation)
+ @discussion Called to make sure the app extension is capable of handling this intent in its current form. This method is for validating if the intent needs any further fleshing out.
+
+ @param  intent The input intent
+ @param  completion The response block contains an INIntentResolutionResult for the parameter being resolved
+
+ @see INIntentResolutionResult
+ */
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h	2018-05-31 01:40:33.000000000 -0700
@@ -0,0 +1,43 @@
+//
+//  INPlayMediaIntentResponse.h
+//  Intents
+//
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResponse.h>
+
+typedef NS_ENUM(NSInteger, INPlayMediaIntentResponseCode) {
+    INPlayMediaIntentResponseCodeUnspecified = 0,
+    INPlayMediaIntentResponseCodeReady,
+    INPlayMediaIntentResponseCodeContinueInApp,
+    INPlayMediaIntentResponseCodeInProgress,
+    INPlayMediaIntentResponseCodeSuccess,
+    INPlayMediaIntentResponseCodeHandleInApp API_UNAVAILABLE(watchos),
+    INPlayMediaIntentResponseCodeFailure,
+    INPlayMediaIntentResponseCodeFailureRequiringAppLaunch,
+    INPlayMediaIntentResponseCodeFailureUnknownMediaType,
+    INPlayMediaIntentResponseCodeFailureNoUnplayedContent,
+} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macosx)
+@interface INPlayMediaIntentResponse : INIntentResponse
+
+- (id)init NS_UNAVAILABLE;
+
+// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
+// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
+// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
+- (instancetype)initWithCode:(INPlayMediaIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INPlayMediaIntentResponseCode code;
+
+// This dictionary should be populated using the keys from MPNowPlayingInfoCenter
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDictionary<NSString *, id> *nowPlayingInfo;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatMode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatMode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatMode.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatMode.h	2018-05-31 01:40:33.000000000 -0700
@@ -0,0 +1,21 @@
+//
+//  INPlaybackRepeatMode.h
+//  Intents
+//
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//
+
+#ifndef INPlaybackRepeatMode_h
+#define INPlaybackRepeatMode_h
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NS_ENUM(NSInteger, INPlaybackRepeatMode) {
+    INPlaybackRepeatModeUnknown = 0,
+    INPlaybackRepeatModeNone,
+    INPlaybackRepeatModeAll,
+    INPlaybackRepeatModeOne,
+} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
+
+#endif // INPlaybackRepeatMode_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h	2018-05-31 01:40:33.000000000 -0700
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_PROHIBITED(macosx)
 @interface INPreferences : NSObject
 
 + (INSiriAuthorizationStatus)siriAuthorizationStatus NS_EXTENSION_UNAVAILABLE("siriAuthorizationStatus is not available to extensions. The main app is responsible for Siri authorization.") API_UNAVAILABLE(watchos);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevanceProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevanceProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevanceProvider.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevanceProvider.h	2018-05-31 01:40:33.000000000 -0700
@@ -0,0 +1,58 @@
+//
+//  INRelevanceProvider.h
+//  Intents
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreLocation/CoreLocation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, INDailyRoutineSituation) {
+    INDailyRoutineSituationMorning,
+    INDailyRoutineSituationEvening,
+    INDailyRoutineSituationHome,
+    INDailyRoutineSituationWork,
+    INDailyRoutineSituationSchool,
+    INDailyRoutineSituationGym,
+} NS_SWIFT_NAME(INDailyRoutineRelevanceProvider.Situation) API_AVAILABLE(ios(12.0), watchos(5.0)) API_PROHIBITED(macosx);
+
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_PROHIBITED(macosx)
+@interface INRelevanceProvider : NSObject <NSCopying, NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_PROHIBITED(macosx)
+@interface INDateRelevanceProvider : INRelevanceProvider
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSDate *startDate;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *endDate;
+
+- (instancetype)initWithStartDate:(NSDate *)startDate endDate:(nullable NSDate *)endDate NS_DESIGNATED_INITIALIZER;
+
+@end
+
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_PROHIBITED(macosx)
+@interface INLocationRelevanceProvider : INRelevanceProvider
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLRegion *region;
+
+- (instancetype)initWithRegion:(CLRegion *)region NS_DESIGNATED_INITIALIZER;
+
+@end
+
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_PROHIBITED(macosx)
+@interface INDailyRoutineRelevanceProvider : INRelevanceProvider
+
+@property (readonly, NS_NONATOMIC_IOSONLY) INDailyRoutineSituation situation;
+
+- (instancetype)initWithSituation:(INDailyRoutineSituation)situation NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcut.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcut.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcut.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcut.h	2018-05-31 01:40:33.000000000 -0700
@@ -0,0 +1,30 @@
+//
+//  INRelevantShortcut.h
+//  Intents
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Intents/INRelevanceProvider.h>
+#import <Intents/INDefaultCardTemplate.h>
+#import <Intents/INShortcut.h>
+
+@class INShortcut;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos) API_PROHIBITED(macos)
+@interface INRelevantShortcut : NSObject <NSSecureCoding, NSCopying>
+
+@property (copy, NS_NONATOMIC_IOSONLY) NSArray<INRelevanceProvider *> *relevanceProviders;
+@property (copy, nullable, NS_NONATOMIC_IOSONLY) INDefaultCardTemplate *watchTemplate;
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INShortcut *shortcut;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithShortcut:(INShortcut *)shortcut NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcutStore.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcutStore.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcutStore.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcutStore.h	2018-05-31 01:40:33.000000000 -0700
@@ -0,0 +1,23 @@
+//
+//  INRelevantShortcutStore.h
+//  Intents
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INRelevantShortcut;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos) API_PROHIBITED(macos)
+@interface INRelevantShortcutStore : NSObject
+
+@property (class, readonly, strong) INRelevantShortcutStore *defaultStore;
+
+- (void)setRelevantShortcuts:(NSArray<INRelevantShortcut *> *)shortcuts completionHandler:(void (^ __nullable)(NSError * __nullable error))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRequestRideIntent_Deprecated.h	2018-05-31 01:40:33.000000000 -0700
@@ -7,8 +7,6 @@
 
 #import <Intents/INRequestRideIntent.h>
 
-#if (defined(TARGET_OS_IOS) && TARGET_OS_IOS)
-
 NS_ASSUME_NONNULL_BEGIN
 
 @interface INRequestRideIntent (Deprecated)
@@ -22,5 +20,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h	2018-05-31 01:40:33.000000000 -0700
@@ -8,6 +8,8 @@
 //
 // http://mapsconnect.apple.com/info/extensions
 
+#import <Foundation/Foundation.h>
+
 API_AVAILABLE(ios(10.0))
 API_UNAVAILABLE(macosx, watchos)
 @interface INRestaurantGuestDisplayPreferences : NSObject <NSSecureCoding, NSCopying>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h	2018-05-31 01:40:33.000000000 -0700
@@ -15,7 +15,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(watchos)
+API_UNAVAILABLE(watchos, macosx)
 @interface INRestaurantGuestResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to proceed, with a given restaurant guest. The resolvedRestaurantGuest can be different than the original restaurant guest. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h	2018-05-31 01:40:33.000000000 -0700
@@ -31,7 +31,7 @@
 @property (copy, nullable, NS_NONATOMIC_IOSONLY) INRestaurantOffer *selectedOffer; // an offer, if any, attached to the booking
 @property (copy, nullable, NS_NONATOMIC_IOSONLY) NSString *guestProvidedSpecialRequestText; // any user-specified special request text submitted with the reservation
 @property (NS_NONATOMIC_IOSONLY) INRestaurantReservationUserBookingStatus status; // an enum indicating whether a booking was denied, pending, or confirmed
-@property (NS_NONATOMIC_IOSONLY) NSDate *dateStatusModified; // date indicating when the status was updated to its current value
+@property (copy, NS_NONATOMIC_IOSONLY) NSDate *dateStatusModified; // date indicating when the status was updated to its current value
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h	2018-05-31 01:40:33.000000000 -0700
@@ -15,7 +15,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(watchos)
+API_UNAVAILABLE(watchos, macosx)
 @interface INRestaurantResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to proceed, with a given restaurant. The resolvedRestaurant can be different than the original restaurant. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideCompletionStatus.h	2018-05-31 01:40:33.000000000 -0700
@@ -6,14 +6,15 @@
 //
 
 #import <Foundation/Foundation.h>
-#import "INRideFeedbackTypeOptions.h"
+#import <Intents/INRideFeedbackTypeOptions.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class INCurrencyAmount;
 
-API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INRideCompletionStatus: NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h	2018-05-31 01:40:33.000000000 -0700
@@ -12,7 +12,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INRideDriver : INPerson <NSCopying, NSSecureCoding>
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *rating;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFareLineItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFareLineItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFareLineItem.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideFareLineItem.h	2018-05-31 01:40:33.000000000 -0700
@@ -7,7 +7,8 @@
 
 #import <Foundation/Foundation.h>
 
-NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+API_AVAILABLE(ios(10.0), watchos(3.0))
+API_UNAVAILABLE(macosx)
 @interface INRideFareLineItem : NSObject <NSCopying, NSSecureCoding>
 
 // A single line item in a set of pricing line items that describes
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideOption.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideOption.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideOption.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideOption.h	2018-05-31 01:40:33.000000000 -0700
@@ -14,7 +14,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+API_AVAILABLE(ios(10.0), watchos(3.0))
+API_UNAVAILABLE(macosx)
 @interface INRideOption : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePartySizeOption.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePartySizeOption.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePartySizeOption.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRidePartySizeOption.h	2018-05-31 01:40:33.000000000 -0700
@@ -11,7 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+API_AVAILABLE(ios(10.0), watchos(3.0))
+API_UNAVAILABLE(macosx)
 @interface INRidePartySizeOption : NSObject <NSCopying, NSSecureCoding>
 
 // A single party size in a set of party size selections. Each size may have a different price range.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideStatus.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideStatus.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideStatus.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideStatus.h	2018-05-31 01:40:33.000000000 -0700
@@ -18,7 +18,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+API_AVAILABLE(ios(10.0), watchos(3.0))
+API_UNAVAILABLE(macosx)
 @interface INRideStatus : NSObject <NSCopying, NSSecureCoding>
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *rideIdentifier;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideVehicle.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideVehicle.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideVehicle.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideVehicle.h	2018-05-31 01:40:33.000000000 -0700
@@ -10,7 +10,8 @@
 @class CLLocation;
 @class INImage;
 
-NS_CLASS_AVAILABLE(NA, 10_0) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0)
+API_AVAILABLE(ios(10.0), watchos(3.0))
+API_UNAVAILABLE(macosx)
 @interface INRideVehicle : NSObject <NSCopying, NSSecureCoding>
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) CLLocation *location; // The course of this location is significant; see below.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h	2018-04-27 19:33:26.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchCallHistoryIntent.h	2018-05-31 01:40:33.000000000 -0700
@@ -22,7 +22,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INSearchCallHistoryIntent : INIntent
 
 - (instancetype)initWithDateCreated:(nullable INDateComponentsRange *)dateCreated
@@ -51,7 +51,7 @@
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @protocol INSearchCallHistoryIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntentResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntentResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntentResponse.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForAccountsIntentResponse.h	2018-05-31 01:40:33.000000000 -0700
@@ -18,6 +18,8 @@
     INSearchForAccountsIntentResponseCodeFailureRequiringAppLaunch,
     INSearchForAccountsIntentResponseCodeFailureCredentialsUnverified,
     INSearchForAccountsIntentResponseCodeFailureAccountNotFound,
+    INSearchForAccountsIntentResponseCodeFailureTermsAndConditionsAcceptanceRequired API_AVAILABLE(ios(12.0), watchos(5.0)),
+    INSearchForAccountsIntentResponseCodeFailureNotEligible API_AVAILABLE(ios(12.0), watchos(5.0)),
 } API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h	2018-03-14 00:45:38.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent.h	2018-05-31 01:41:10.000000000 -0700
@@ -22,7 +22,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @interface INSearchForMessagesIntent : INIntent
 
 - (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
@@ -32,7 +32,8 @@
                      dateTimeRange:(nullable INDateComponentsRange *)dateTimeRange
                        identifiers:(nullable NSArray<NSString *> *)identifiers
            notificationIdentifiers:(nullable NSArray<NSString *> *)notificationIdentifiers
-               speakableGroupNames:(nullable NSArray<INSpeakableString *> *)speakableGroupNames NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+               speakableGroupNames:(nullable NSArray<INSpeakableString *> *)speakableGroupNames
+           conversationIdentifiers:(nullable NSArray<NSString *> *)conversationIdentifiers NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14));
 
 // Contact that received the messages to be found.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
@@ -73,6 +74,11 @@
 // Describes how to combine the contents of the speakableGroupName array.
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator speakableGroupNamesOperator API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *conversationIdentifiers API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14));
+
+// Describes how to combine the contents of the conversationIdentifier array.
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator conversationIdentifiersOperator API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14));
+
 @end
 
 @class INSearchForMessagesIntentResponse;
@@ -82,7 +88,7 @@
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @protocol INSearchForMessagesIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent_Deprecated.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent_Deprecated.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent_Deprecated.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMessagesIntent_Deprecated.h	2018-05-31 01:40:33.000000000 -0700
@@ -20,6 +20,15 @@
            notificationIdentifiers:(nullable NSArray<NSString *> *)notificationIdentifiers
                         groupNames:(nullable NSArray<NSString *> *)groupNames API_DEPRECATED("Use the designated initializer instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
 
+- (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
+                           senders:(nullable NSArray<INPerson *> *)senders
+                       searchTerms:(nullable NSArray<NSString *> *)searchTerms
+                        attributes:(INMessageAttributeOptions)attributes
+                     dateTimeRange:(nullable INDateComponentsRange *)dateTimeRange
+                       identifiers:(nullable NSArray<NSString *> *)identifiers
+           notificationIdentifiers:(nullable NSArray<NSString *> *)notificationIdentifiers
+               speakableGroupNames:(nullable NSArray<INSpeakableString *> *)speakableGroupNames API_DEPRECATED("Use the designated initializer instead", ios(11.0, 12.0), watchos(4.0, 5.0), macosx(10.13, 10.14));
+
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *groupNames API_DEPRECATED("Use speakableGroupNames instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INConditionalOperator groupNamesOperator API_DEPRECATED("Use speakableGroupNamesOperator instead", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h	2018-03-14 00:45:38.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntent.h	2018-05-31 01:40:12.000000000 -0700
@@ -22,7 +22,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macosx)
+API_PROHIBITED(macosx)
 @interface INSearchForPhotosIntent : INIntent
 
 - (instancetype)initWithDateCreated:(nullable INDateComponentsRange *)dateCreated
@@ -70,7 +70,7 @@
  */
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macosx)
+API_PROHIBITED(macosx)
 @protocol INSearchForPhotosIntentHandling <NSObject>
 
 @required
@@ -123,7 +123,7 @@
                     withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveAlbumName(for:with:));
 
 - (void)resolveSearchTermsForSearchForPhotos:(INSearchForPhotosIntent *)intent
-                    withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveSearchTerms(for:with:)) API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+                    withCompletion:(void (^)(NSArray<INStringResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolveSearchTerms(for:with:)) API_AVAILABLE(ios(11.0), watchos(4.0));
 
 - (void)resolvePeopleInPhotoForSearchForPhotos:(INSearchForPhotosIntent *)intent
                     withCompletion:(void (^)(NSArray<INPersonResolutionResult *> *resolutionResults))completion NS_SWIFT_NAME(resolvePeopleInPhoto(for:with:));
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForPhotosIntentResponse.h	2018-05-31 01:40:34.000000000 -0700
@@ -14,12 +14,12 @@
     INSearchForPhotosIntentResponseCodeFailure,
     INSearchForPhotosIntentResponseCodeFailureRequiringAppLaunch,
     INSearchForPhotosIntentResponseCodeFailureAppConfigurationRequired,
-} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_PROHIBITED(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macosx)
+API_PROHIBITED(macosx)
 @interface INSearchForPhotosIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	2017-11-30 18:40:31.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	2018-05-31 01:40:34.000000000 -0700
@@ -52,7 +52,7 @@
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @protocol INSendMessageIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageRecipientResolutionResult.h	2018-05-31 01:40:34.000000000 -0700
@@ -11,6 +11,9 @@
     INSendMessageRecipientUnsupportedReasonNoAccount = 1,
     INSendMessageRecipientUnsupportedReasonOffline,
     INSendMessageRecipientUnsupportedReasonMessagingServiceNotEnabledForRecipient,
+    INSendMessageRecipientUnsupportedReasonNoValidHandle API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)),
+    INSendMessageRecipientUnsupportedReasonRequestedHandleInvalid API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)),
+    INSendMessageRecipientUnsupportedReasonNoHandleForLabel API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)),
 } API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntent.h	2018-05-31 01:40:34.000000000 -0700
@@ -15,7 +15,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(watchos)
+API_PROHIBITED(watchos, macosx)
 @interface INSetMessageAttributeIntent : INIntent
 
 - (instancetype)initWithIdentifiers:(nullable NSArray<NSString *> *)identifiers
@@ -35,7 +35,7 @@
  */
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(watchos)
+API_PROHIBITED(watchos, macosx)
 @protocol INSetMessageAttributeIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSetMessageAttributeIntentResponse.h	2018-05-31 01:40:34.000000000 -0700
@@ -16,12 +16,12 @@
     INSetMessageAttributeIntentResponseCodeFailureRequiringAppLaunch,
     INSetMessageAttributeIntentResponseCodeFailureMessageNotFound,
     INSetMessageAttributeIntentResponseCodeFailureMessageAttributeNotSet,
-} API_AVAILABLE(ios(10.0), macosx(10.12)) API_UNAVAILABLE(watchos);
+} API_AVAILABLE(ios(10.0)) API_PROHIBITED(watchos, macosx);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macosx(10.12))
-API_UNAVAILABLE(watchos)
+API_AVAILABLE(ios(10.0))
+API_PROHIBITED(watchos, macosx)
 @interface INSetMessageAttributeIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcut.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcut.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcut.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcut.h	2018-05-31 01:40:34.000000000 -0700
@@ -0,0 +1,54 @@
+//
+//  INShortcut.h
+//  Intents
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Intents/INIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract A shortcut is an action that can be suggested by the system or added to Siri.
+ */
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos) API_PROHIBITED(macos)
+@interface INShortcut : NSObject <NSSecureCoding, NSCopying>
+
+/*!
+ @abstract The intent that will be performed when this shortcut is invoked.
+ @discussion Is @c nil if the shortcut was created with a @c NSUserActivity.
+ */
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INIntent *intent;
+
+/*!
+ @abstract The user activity that will be performed when this shortcut is invoked.
+ @discussion Is @c nil if the shortcut was created with an @c INIntent.
+ */
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSUserActivity *userActivity;
+
+/*!
+ @note Must be initilaized with either an intent or user activity, using those initializers.
+ */
++ (instancetype)new NS_UNAVAILABLE;
+
+/*!
+ @note Must be initilaized with either an intent or user activity, using those initializers.
+ */
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Creates a shortcut with the given intent.
+ @param intent Must have a title and have valid shortcut types.
+ @return Will return @c nil (and log an error) if the intent isn't valid.
+ */
+- (nullable instancetype)initWithIntent:(INIntent *)intent;
+
+/*!
+ @abstract Creates a shortcut with the given user activity.
+ */
+- (instancetype)initWithUserActivity:(NSUserActivity *)userActivity;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h	2018-05-31 01:40:34.000000000 -0700
@@ -8,6 +8,8 @@
 #ifndef INSiriAuthorizationStatus_h
 #define INSiriAuthorizationStatus_h
 
+#import <Foundation/Foundation.h>
+
 /*
  *  INSiriAuthorizationStatus
  *
@@ -30,6 +32,6 @@
     
     // User has authorized this application to use Siri services.
     INSiriAuthorizationStatusAuthorized
-} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_PROHIBITED(macosx);
 
 #endif /* INSiriAuthorizationStatus_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h	2018-05-31 01:40:34.000000000 -0700
@@ -2,7 +2,7 @@
 //  INSpatialEventTrigger.h
 //  Intents
 //
-//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -13,13 +13,17 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
-@interface INSpatialEventTrigger : NSObject <NSSecureCoding>
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
+@interface INSpatialEventTrigger : NSObject <NSCopying, NSSecureCoding>
 
-- (instancetype)initWithPlacemark:(CLPlacemark *)placemark event:(INSpatialEvent)event;
+- (instancetype)initWithPlacemark:(CLPlacemark *)placemark
+                            event:(INSpatialEvent)event NS_DESIGNATED_INITIALIZER;
 
-@property (readonly) CLPlacemark *placemark;
-@property (readonly) INSpatialEvent event;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *placemark;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INSpatialEvent event;
 
 @end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	2018-05-31 01:40:34.000000000 -0700
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
-@interface INSpeakableString : NSObject <INSpeakable, NSSecureCoding>
+@interface INSpeakableString : NSObject <INSpeakable, NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h	2018-03-14 00:45:37.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartAudioCallIntent.h	2018-05-31 01:40:12.000000000 -0700
@@ -36,7 +36,7 @@
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(ios(10.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2), macosx(10.12))
 @protocol INStartAudioCallIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h	2018-03-14 00:45:38.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntent.h	2018-05-31 01:41:10.000000000 -0700
@@ -22,7 +22,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macosx)
+API_PROHIBITED(macosx)
 @interface INStartPhotoPlaybackIntent : INIntent
 
 - (instancetype)initWithDateCreated:(nullable INDateComponentsRange *)dateCreated
@@ -70,7 +70,7 @@
  */
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macosx)
+API_PROHIBITED(macosx)
 @protocol INStartPhotoPlaybackIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartPhotoPlaybackIntentResponse.h	2018-05-31 01:40:34.000000000 -0700
@@ -14,12 +14,12 @@
     INStartPhotoPlaybackIntentResponseCodeFailure,
     INStartPhotoPlaybackIntentResponseCodeFailureRequiringAppLaunch,
     INStartPhotoPlaybackIntentResponseCodeFailureAppConfigurationRequired,
-} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_PROHIBITED(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macosx)
+API_PROHIBITED(macosx)
 @interface INStartPhotoPlaybackIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartVideoCallIntent.h	2018-05-31 01:40:34.000000000 -0700
@@ -31,7 +31,7 @@
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macosx(10.12))
 API_UNAVAILABLE(watchos)
 @protocol INStartVideoCallIntentHandling <NSObject>
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTask.h	2018-05-31 01:40:34.000000000 -0700
@@ -2,7 +2,7 @@
 //  INTask.h
 //  Intents
 //
-//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -13,22 +13,38 @@
 @class INSpatialEventTrigger;
 @class INSpeakableString;
 @class INTemporalEventTrigger;
-@class NSDateComponents;
 
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
 @interface INTask : NSObject <NSCopying, NSSecureCoding>
 
-- (instancetype)initWithTitle:(INSpeakableString *)title status:(INTaskStatus)status taskType:(INTaskType)taskType spatialEventTrigger:(nullable INSpatialEventTrigger *)spatialEventTrigger temporalEventTrigger:(nullable INTemporalEventTrigger *)temporalEventTrigger createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
+- (instancetype)initWithTitle:(INSpeakableString *)title
+                       status:(INTaskStatus)status
+                     taskType:(INTaskType)taskType
+          spatialEventTrigger:(nullable INSpatialEventTrigger *)spatialEventTrigger
+         temporalEventTrigger:(nullable INTemporalEventTrigger *)temporalEventTrigger
+        createdDateComponents:(nullable NSDateComponents *)createdDateComponents
+       modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents
+                   identifier:(nullable NSString *)identifier NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INSpeakableString *title;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INTaskStatus status;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpatialEventTrigger *spatialEventTrigger;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INTemporalEventTrigger *temporalEventTrigger;
 
-@property (readonly, copy) INSpeakableString *title;
-@property (readonly) INTaskStatus status;
-@property (readonly) INTaskType taskType;
-@property (readonly, copy, nullable) INSpatialEventTrigger *spatialEventTrigger;
-@property (readonly, copy, nullable) INTemporalEventTrigger *temporalEventTrigger;
-@property (readonly, copy, nullable) NSDateComponents *createdDateComponents;
-@property (readonly, copy, nullable) NSDateComponents *modifiedDateComponents;
-@property (readonly, copy, nullable) NSString *identifier;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *createdDateComponents;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *modifiedDateComponents;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INTaskType taskType;
 
 @end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskList.h	2018-05-31 01:40:34.000000000 -0700
@@ -2,28 +2,39 @@
 //  INTaskList.h
 //  Intents
 //
-//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 
 @class INSpeakableString;
 @class INTask;
-@class NSDateComponents;
 
 NS_ASSUME_NONNULL_BEGIN
-API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
 @interface INTaskList : NSObject <NSCopying, NSSecureCoding>
 
-- (instancetype)initWithTitle:(INSpeakableString *)title tasks:(NSArray <INTask *> *)tasks groupName:(nullable INSpeakableString *)groupName createdDateComponents:(nullable NSDateComponents *)createdDateComponents modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents identifier:(nullable NSString *)identifier;
+- (instancetype)initWithTitle:(INSpeakableString *)title
+                        tasks:(NSArray<INTask *> *)tasks
+                    groupName:(nullable INSpeakableString *)groupName
+        createdDateComponents:(nullable NSDateComponents *)createdDateComponents
+       modifiedDateComponents:(nullable NSDateComponents *)modifiedDateComponents
+                   identifier:(nullable NSString *)identifier NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INSpeakableString *title;
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSArray<INTask *> *tasks;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *groupName;
 
-@property (readonly, copy) INSpeakableString *title;
-@property (readonly, copy) NSArray <INTask *> *tasks;
-@property (readonly, copy, nullable) INSpeakableString *groupName;
-@property (readonly, copy, nullable) NSDateComponents *createdDateComponents;
-@property (readonly, copy, nullable) NSDateComponents *modifiedDateComponents;
-@property (readonly, copy, nullable) NSString *identifier;
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *createdDateComponents;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *modifiedDateComponents;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
 
 @end
-NS_ASSUME_NONNULL_END
 
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatusResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatusResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatusResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTaskStatusResolutionResult.h	2018-05-31 01:40:34.000000000 -0700
@@ -19,13 +19,9 @@
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedTaskStatus:(INTaskStatus)resolvedTaskStatus NS_SWIFT_NAME(success(with:));
 
-+ (instancetype)successWithResolvedValue:(INTaskStatus)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedTaskStatus:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithTaskStatusToConfirm:(INTaskStatus)taskStatusToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
-+ (instancetype)confirmationRequiredWithValueToConfirm:(INTaskStatus)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithTaskStatusToConfirm:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTrigger.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTrigger.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTrigger.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemporalEventTrigger.h	2018-05-31 01:40:34.000000000 -0700
@@ -2,7 +2,7 @@
 //  INTemporalEventTrigger.h
 //  Intents
 //
-//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -11,12 +11,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macosx)
 @interface INTemporalEventTrigger : NSObject <NSCopying, NSSecureCoding>
 
-- (instancetype)initWithDateComponentsRange:(INDateComponentsRange *)dateComponentsRange;
+- (instancetype)initWithDateComponentsRange:(INDateComponentsRange *)dateComponentsRange NS_DESIGNATED_INITIALIZER;
 
-@property (readonly) INDateComponentsRange *dateComponentsRange;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *dateComponentsRange;
 
 @end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h	2018-05-31 01:40:34.000000000 -0700
@@ -8,6 +8,8 @@
 //
 // http://mapsconnect.apple.com/info/extensions
 
+#import <Foundation/Foundation.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpcomingMediaManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpcomingMediaManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpcomingMediaManager.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpcomingMediaManager.h	2018-05-31 01:40:34.000000000 -0700
@@ -0,0 +1,29 @@
+//
+//  INUpcomingMediaManager.h
+//  Intents
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Intents/INPlayMediaIntent.h>
+#import <Intents/INMediaItemType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, INUpcomingMediaPredictionMode) {
+    INUpcomingMediaPredictionModeDefault = 0,
+    INUpcomingMediaPredictionModeOnlyPredictSuggestedIntents = 1,
+} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos, macosx);
+
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos, macosx)
+@interface INUpcomingMediaManager : NSObject
+
+@property (class, readonly, NS_NONATOMIC_IOSONLY) INUpcomingMediaManager *sharedManager;
+
+- (void)setSuggestedMediaIntents:(NSOrderedSet<INPlayMediaIntent *> *)intents;
+
+- (void)setPredictionMode:(INUpcomingMediaPredictionMode)mode forType:(INMediaItemType)type;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeType.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeType.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeType.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeType.h	2018-05-31 01:40:34.000000000 -0700
@@ -16,6 +16,9 @@
     INVisualCodeTypeContact,
     INVisualCodeTypeRequestPayment,
     INVisualCodeTypeSendPayment,
+    INVisualCodeTypeTransit API_AVAILABLE(ios(12.0), watchos(5.0)),
+    INVisualCodeTypeBus API_AVAILABLE(ios(12.0), watchos(5.0)),
+    INVisualCodeTypeSubway API_AVAILABLE(ios(12.0), watchos(5.0)),
 } API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
 
 #endif // INVisualCodeType_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeTypeResolutionResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeTypeResolutionResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeTypeResolutionResult.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVisualCodeTypeResolutionResult.h	2018-05-31 01:40:34.000000000 -0700
@@ -19,13 +19,9 @@
 // Use +notRequired to continue with a 'nil' value.
 + (instancetype)successWithResolvedVisualCodeType:(INVisualCodeType)resolvedVisualCodeType NS_SWIFT_NAME(success(with:));
 
-+ (instancetype)successWithResolvedValue:(INVisualCodeType)resolvedValue NS_SWIFT_UNAVAILABLE("Please use 'success(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+successWithResolvedVisualCodeType:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 // This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
 + (instancetype)confirmationRequiredWithVisualCodeTypeToConfirm:(INVisualCodeType)visualCodeTypeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
 
-+ (instancetype)confirmationRequiredWithValueToConfirm:(INVisualCodeType)valueToConfirm NS_SWIFT_UNAVAILABLE("Please use 'confirmationRequired(with:)' instead.") API_DEPRECATED_WITH_REPLACEMENT("+confirmationRequiredWithVisualCodeTypeToConfirm:", ios(11.0, 11.0), watchos(4.0, 4.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	2018-05-31 01:40:34.000000000 -0700
@@ -33,22 +33,22 @@
     INVocabularyStringTypeCarProfileName = 300,
     
     /// The name of a vehicle as a person will say it, for example “BMW”, “My Convertible”.
-    INVocabularyStringTypeCarName NS_ENUM_AVAILABLE_IOS(10_3),
+    INVocabularyStringTypeCarName API_AVAILABLE(ios(10.3)),
     
     /// The name of an organization to pay as a person will say it, for example “PG&E”, “Comcast”.
-    INVocabularyStringTypePaymentsOrganizationName NS_ENUM_AVAILABLE_IOS(10_3) = 400,
+    INVocabularyStringTypePaymentsOrganizationName API_AVAILABLE(ios(10.3)) = 400,
     
     /// The name of an account nick name as a person will say it, for example “Checking”, “Rainy day savings”.
-    INVocabularyStringTypePaymentsAccountNickname NS_ENUM_AVAILABLE_IOS(10_3),
+    INVocabularyStringTypePaymentsAccountNickname API_AVAILABLE(ios(10.3)),
     
     /// The title of a note, task, or task list as a person will say it; for example, "Grocery list" or "Weekly meeting minutes".
-    INVocabularyStringTypeNotebookItemTitle NS_ENUM_AVAILABLE_IOS(11_0) = 500,
+    INVocabularyStringTypeNotebookItemTitle API_AVAILABLE(ios(11.0)) = 500,
     
     /// The name of the note or task list's group (folder, directory, account); for example, "iCloud" or "Shopping"
-    INVocabularyStringTypeNotebookItemGroupName NS_ENUM_AVAILABLE_IOS(11_0),
-} __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+    INVocabularyStringTypeNotebookItemGroupName API_AVAILABLE(ios(11.0)),
+} API_AVAILABLE(ios(10.0)) API_PROHIBITED(watchos, tvos, macosx);
 
-API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos, tvos)
+API_AVAILABLE(ios(10.0)) API_PROHIBITED(watchos, tvos, macosx)
 @interface INVocabulary : NSObject
 
 + (instancetype)sharedVocabulary;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcut.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcut.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcut.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcut.h	2018-05-31 01:40:34.000000000 -0700
@@ -0,0 +1,47 @@
+//
+//  INVoiceShortcut.h
+//  Intents
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INShortcut;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract A shortcut that has been added to Siri
+ */
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos) API_PROHIBITED(macos)
+@interface INVoiceShortcut : NSObject <NSSecureCoding, NSCopying>
+
+/*!
+ @abstract The unique identifier for this voice shortcut
+ */
+@property (readonly, strong, NS_NONATOMIC_IOSONLY) NSUUID *identifier;
+
+/*!
+ @abstract The phrase the user speaks to invoke this shortcut; set by the user when they add it to Siri.
+ */
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *invocationPhrase;
+
+/*!
+ @abstract The shortcut that will be performed when this voice shortcut is invoked via Siri.
+ */
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INShortcut *shortcut NS_REFINED_FOR_SWIFT;
+
+/*!
+ An @c INVoiceShortcut cannot be created directly. Instead, create an @c INShortcut, and add it using @c INUIAddVoiceShortcutViewController.
+ */
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ An @c INVoiceShortcut cannot be created directly. Instead, create an @c INShortcut, and add it using @c INUIAddVoiceShortcutViewController.
+ */
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcutCenter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcutCenter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcutCenter.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcutCenter.h	2018-05-31 01:40:34.000000000 -0700
@@ -0,0 +1,54 @@
+//
+//  INVoiceShortcutCenter.h
+//  Intents
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class INIntent;
+@class INShortcut;
+@class INVoiceShortcut;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Lets you access shortcuts that have been added to Siri
+ @seealso INVoiceShortcut
+ */
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos) API_PROHIBITED(macos)
+@interface INVoiceShortcutCenter : NSObject
+
+@property (class, strong, readonly) INVoiceShortcutCenter *sharedCenter;
+
+/*!
+ @note Use the @c sharedCenter singleton.
+ */
++ (instancetype)new NS_UNAVAILABLE;
+
+/*!
+ @note Use the @c sharedCenter singleton.
+ */
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Get all of the shortcuts associated with this app that have been added to Siri.
+ These could have either been added with `INUIAddVoiceShortcutViewController`, or separately by the user, in the Settings app.
+ */
+- (void)getAllVoiceShortcutsWithCompletion:(void(^)(NSArray<INVoiceShortcut *> * _Nullable voiceShortcuts, NSError * _Nullable error))completionHandler;
+
+/*!
+ @abstract Get a single shortcut (associated with this app) that has been added to Siri, by its identifier.
+ */
+- (void)getVoiceShortcutWithIdentifier:(NSUUID *)identifier completion:(void(^)(INVoiceShortcut * _Nullable voiceShortcut, NSError * _Nullable error))completionHandler NS_SWIFT_NAME(getVoiceShortcut(with:completion:));
+
+/*!
+ @abstract Set some shortcuts that should be suggested to the user to add to Siri.
+ @discussion These suggestions are shown to the user in the Settings app.
+ */
+- (void)setShortcutSuggestions:(NSArray<INShortcut *> *)suggestions;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutNameIdentifier.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutNameIdentifier.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutNameIdentifier.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INWorkoutNameIdentifier.h	2018-05-31 01:40:34.000000000 -0700
@@ -8,7 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <Intents/IntentsDefines.h>
 
-typedef NSString *INWorkoutNameIdentifier NS_STRING_ENUM;
+typedef NSString *INWorkoutNameIdentifier NS_TYPED_ENUM;
 
 INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierRun NS_SWIFT_NAME(INWorkoutNameIdentifier.run) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
 INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierSit NS_SWIFT_NAME(INWorkoutNameIdentifier.sit) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
@@ -28,3 +28,6 @@
 INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierIndoorcycle NS_SWIFT_NAME(INWorkoutNameIdentifier.indoorcycle) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
 INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierIndoorwalk NS_SWIFT_NAME(INWorkoutNameIdentifier.indoorwalk) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
 INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierExercise NS_SWIFT_NAME(INWorkoutNameIdentifier.exercise) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierHike NS_SWIFT_NAME(INWorkoutNameIdentifier.hike) API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierHighIntensityIntervalTraining NS_SWIFT_NAME(INWorkoutNameIdentifier.highIntensityIntervalTraining) API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
+INTENTS_EXTERN INWorkoutNameIdentifier const INWorkoutNameIdentifierSwim NS_SWIFT_NAME(INWorkoutNameIdentifier.swim) API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2018-05-24 23:28:45.000000000 -0700
@@ -125,6 +125,9 @@
     - Selector: 'resolveAttributeForControlHome:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveAttribute(forControlHome:with:)'
+    - Selector: 'resolveContentsForControlHome:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveContents(forControlHome:with:)'
     - Selector: 'resolveEntitiesForControlHome:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveEntities(forControlHome:with:)'
@@ -211,6 +214,20 @@
     - Selector: 'resolveTitleForCreateTaskList:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveTitle(forCreateTaskList:with:)'
+  - Name: INCreateTimerIntentHandling
+    Methods:
+    - Selector: 'confirmCreateTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(createTimer:completion:)'
+    - Selector: 'handleCreateTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(createTimer:completion:)'
+    - Selector: 'resolveDurationForCreateTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDuration(forCreateTimer:with:)'
+    - Selector: 'resolveLabelForCreateTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveLabel(forCreateTimer:with:)'
   - Name: INDeleteFilePermanentlyIntentHandling
     Methods:
     - Selector: 'confirmDeleteFilePermanently:completion:'
@@ -219,6 +236,20 @@
     - Selector: 'handleDeleteFilePermanently:completion:'
       MethodKind: Instance
       SwiftName: 'handle(deleteFilePermanently:completion:)'
+  - Name: INDeleteTimerIntentHandling
+    Methods:
+    - Selector: 'confirmDeleteTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(deleteTimer:completion:)'
+    - Selector: 'handleDeleteTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(deleteTimer:completion:)'
+    - Selector: 'resolveDeleteMultipleForDeleteTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDeleteMultiple(forDeleteTimer:with:)'
+    - Selector: 'resolveTargetTimerForDeleteTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTargetTimer(forDeleteTimer:with:)'
   - Name: INEndWorkoutIntentHandling
     Methods:
     - Selector: 'confirmEndWorkout:completion:'
@@ -366,6 +397,20 @@
     - Selector: 'resolveScopeForOpenFile:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveScope(forOpenFile:with:)'
+  - Name: INPauseTimerIntentHandling
+    Methods:
+    - Selector: 'confirmPauseTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(pauseTimer:completion:)'
+    - Selector: 'handlePauseTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(pauseTimer:completion:)'
+    - Selector: 'resolvePauseMultipleForPauseTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolvePauseMultiple(forPauseTimer:with:)'
+    - Selector: 'resolveTargetTimerForPauseTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTargetTimer(forPauseTimer:with:)'
   - Name: INPauseWorkoutIntentHandling
     Methods:
     - Selector: 'confirmPauseWorkout:completion:'
@@ -414,6 +459,14 @@
     - Selector: 'handlePlayAudioMessage:completion:'
       MethodKind: Instance
       SwiftName: 'handle(playAudioMessage:completion:)'
+  - Name: INPlayMediaIntentHandling
+    Methods:
+    - Selector: 'confirmPlayMedia:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(playMedia:completion:)'
+    - Selector: 'handlePlayMedia:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(playMedia:completion:)'
   - Name: INPlayVoicemailIntentHandling
     Methods:
     - Selector: 'confirmPlayVoicemail:completion:'
@@ -482,6 +535,34 @@
     - Selector: 'resolveScheduledPickupTimeForRequestRide:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveScheduledPickupTime(forRequestRide:with:)'
+  - Name: INResetTimerIntentHandling
+    Methods:
+    - Selector: 'confirmResetTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(resetTimer:completion:)'
+    - Selector: 'handleResetTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(resetTimer:completion:)'
+    - Selector: 'resolveResetMultipleForResetTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveResetMultiple(forResetTimer:with:)'
+    - Selector: 'resolveTargetTimerForResetTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTargetTimer(forResetTimer:with:)'
+  - Name: INResumeTimerIntentHandling
+    Methods:
+    - Selector: 'confirmResumeTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(resumeTimer:completion:)'
+    - Selector: 'handleResumeTimer:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(resumeTimer:completion:)'
+    - Selector: 'resolveResumeMultipleForResumeTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveResumeMultiple(forResumeTimer:with:)'
+    - Selector: 'resolveTargetTimerForResumeTimer:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTargetTimer(forResumeTimer:with:)'
   - Name: INResumeWorkoutIntentHandling
     Methods:
     - Selector: 'confirmResumeWorkout:completion:'
@@ -493,6 +574,17 @@
     - Selector: 'resolveWorkoutNameForResumeWorkout:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveWorkoutName(forResumeWorkout:with:)'
+  - Name: INRunVoiceCommandIntentHandling
+    Methods:
+    - Selector: 'confirmRunVoiceCommand:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(runVoiceCommand:completion:)'
+    - Selector: 'handleRunVoiceCommand:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(runVoiceCommand:completion:)'
+    - Selector: 'resolveVoiceCommandForRunVoiceCommand:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveVoiceCommand(forRunVoiceCommand:with:)'
   - Name: INSaveProfileInCarIntentHandling
     Methods:
     - Selector: 'confirmSaveProfileInCar:completion:'
@@ -688,6 +780,23 @@
     - Selector: 'resolveSearchTermsForSearchForPhotos:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveSearchTerms(forSearchForPhotos:with:)'
+  - Name: INSearchForTimersIntentHandling
+    Methods:
+    - Selector: 'confirmSearchForTimers:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(searchForTimers:completion:)'
+    - Selector: 'handleSearchForTimers:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(searchForTimers:completion:)'
+    - Selector: 'resolveDurationForSearchForTimers:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveDuration(forSearchForTimers:with:)'
+    - Selector: 'resolveLabelForSearchForTimers:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveLabel(forSearchForTimers:with:)'
+    - Selector: 'resolveStateForSearchForTimers:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveState(forSearchForTimers:with:)'
   - Name: INSendMessageIntentHandling
     Methods:
     - Selector: 'confirmSendMessage:completion:'
@@ -911,6 +1020,20 @@
     - Selector: 'resolveTemporalEventTriggerForSetTaskAttribute:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveTemporalEventTrigger(forSetTaskAttribute:with:)'
+  - Name: INSetTimerAttributeIntentHandling
+    Methods:
+    - Selector: 'confirmSetTimerAttribute:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(setTimerAttribute:completion:)'
+    - Selector: 'handleSetTimerAttribute:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(setTimerAttribute:completion:)'
+    - Selector: 'resolveTargetTimerForSetTimerAttribute:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveTargetTimer(forSetTimerAttribute:with:)'
+    - Selector: 'resolveToDurationForSetTimerAttribute:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveToDuration(forSetTimerAttribute:with:)'
   - Name: INShareFileIntentHandling
     Methods:
     - Selector: 'confirmShareFile:completion:'
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2018-05-31 01:40:34.000000000 -0700
@@ -33,6 +33,9 @@
 #import <Intents/INIntents.h>
 #import <Intents/INIntentResponses.h>
 
+// Generated
+#import <Intents/Intents_Generated.h>
+
 // Extension
 #import <Intents/INExtension.h>
 
@@ -40,18 +43,15 @@
 #import <Intents/INPersonHandle.h>
 #import <Intents/INCurrencyAmount.h>
 #import <Intents/INDateComponentsRange.h>
+#import <Intents/INIdentifierString.h>
 #import <Intents/INImage.h>
-#import <Intents/INPaymentMethod.h>
-#import <Intents/INPaymentMethodType.h>
+#import <Intents/INObject.h>
 #import <Intents/INPerson.h>
 #import <Intents/INRecurrenceRule.h>
 #import <Intents/INSpeakableString.h>
-#import <Intents/INPersonHandleLabel.h>
-#import <Intents/INPersonRelationship.h>
 
 // Common Resolution Results
 #import <Intents/INBooleanResolutionResult.h>
-#import <Intents/INCurrencyAmountResolutionResult.h>
 #import <Intents/INDateComponentsRangeResolutionResult.h>
 #import <Intents/INDoubleResolutionResult.h>
 #import <Intents/INIntegerResolutionResult.h>
@@ -64,89 +64,21 @@
 #import <Intents/INRestaurantResolutionResult.h>
 #import <Intents/INRestaurantGuestResolutionResult.h>
 
-// Calls Domain
-#import <Intents/INCallRecord.h>
-#import <Intents/INCallRecordType.h>
-#import <Intents/INCallRecordTypeResolutionResult.h>
-#import <Intents/INCallDestinationType.h>
-#import <Intents/INCallDestinationTypeResolutionResult.h>
-#import <Intents/INCallCapability.h>
-#import <Intents/INCallCapabilityOptions.h>
-#import <Intents/INCallRecordTypeOptionsResolutionResult.h>
-
-// CarPlay & Radio Domains
-#import <Intents/INCarAirCirculationMode.h>
-#import <Intents/INCarAirCirculationModeResolutionResult.h>
-#import <Intents/INCarAudioSource.h>
-#import <Intents/INCarAudioSourceResolutionResult.h>
-#import <Intents/INCarDefroster.h>
-#import <Intents/INCarDefrosterResolutionResult.h>
-#import <Intents/INCarSeat.h>
-#import <Intents/INCarSeatResolutionResult.h>
-#import <Intents/INCarSignalOptions.h>
-#import <Intents/INCarSignalOptionsResolutionResult.h>
-#import <Intents/INRadioType.h>
-#import <Intents/INRadioTypeResolutionResult.h>
-#import <Intents/INRelativeReference.h>
-#import <Intents/INRelativeReferenceResolutionResult.h>
-#import <Intents/INRelativeSetting.h>
-#import <Intents/INRelativeSettingResolutionResult.h>
-
 // Messages Domain
-#import <Intents/INSendMessageRecipientResolutionResult.h>
-
 #import <Intents/INMessage.h>
-#import <Intents/INMessageAttribute.h>
-#import <Intents/INMessageAttributeResolutionResult.h>
-#import <Intents/INMessageAttributeOptions.h>
-#import <Intents/INMessageAttributeOptionsResolutionResult.h>
 
 // Payments Domain
-#import <Intents/INAccountTypeResolutionResult.h>
 #import <Intents/INBalanceAmount.h>
-#import <Intents/INBalanceTypeResolutionResult.h>
-#import <Intents/INBillDetails.h>
-#import <Intents/INBillPayee.h>
-#import <Intents/INBillPayeeResolutionResult.h>
-#import <Intents/INBillType.h>
-#import <Intents/INPaymentRecord.h>
-#import <Intents/INPaymentStatus.h>
-#import <Intents/INPaymentAccount.h>
-#import <Intents/INPaymentAccountResolutionResult.h>
-#import <Intents/INPaymentAmount.h>
-#import <Intents/INPaymentAmountResolutionResult.h>
-#import <Intents/INBillTypeResolutionResult.h>
-#import <Intents/INPaymentStatusResolutionResult.h>
-#import <Intents/INSendPaymentCurrencyAmountResolutionResult.h>
-#import <Intents/INRequestPaymentCurrencyAmountResolutionResult.h>
-#import <Intents/INSendPaymentPayeeResolutionResult.h>
-#import <Intents/INRequestPaymentPayerResolutionResult.h>
-
-// Photos Domain
-#import <Intents/INPhotoAttributeOptions.h>
 
 // Ridesharing Domain
 #import <Intents/INPriceRange.h>
 #import <Intents/INRideOption.h>
 #import <Intents/INRideStatus.h>
-#import <Intents/INRidePhase.h>
 #import <Intents/INRideDriver.h>
 #import <Intents/INRideVehicle.h>
 #import <Intents/INRideFareLineItem.h>
 #import <Intents/INRidePartySizeOption.h>
 #import <Intents/INRideCompletionStatus.h>
-#import <Intents/INRideFeedbackTypeOptions.h>
-
-// Visual Code Domain
-#import <Intents/INVisualCodeType.h>
-#import <Intents/INVisualCodeTypeResolutionResult.h>
-
-// Workouts Domain
-#import <Intents/INWorkoutGoalUnitType.h>
-#import <Intents/INWorkoutGoalUnitTypeResolutionResult.h>
-#import <Intents/INWorkoutLocationType.h>
-#import <Intents/INWorkoutLocationTypeResolutionResult.h>
-#import <Intents/INWorkoutNameIdentifier.h>
 
 // Restaurant Booking
 #import <Intents/INIntentRestaurantReservation.h>
@@ -154,39 +86,27 @@
 // User Vocabulary
 #import <Intents/INVocabulary.h>
 
+#import <Intents/INUpcomingMediaManager.h>
+
 // Utilities
 #import <Intents/INSiriAuthorizationStatus.h>
 #import <Intents/INPreferences.h>
 #import <Intents/CLPlacemark+IntentsAdditions.h>
 #import <Intents/NSUserActivity+IntentsAdditions.h>
 #import <Intents/INPerson+SiriAdditions.h>
+#import <Intents/NSString+Intents.h>
 
 // Notes
 #import <Intents/INNoteContent.h>
 #import <Intents/INTextNoteContent.h>
-#import <Intents/INNote.h>
-#import <Intents/INTask.h>
-#import <Intents/INTaskList.h>
-#import <Intents/INSpatialEventTrigger.h>
-#import <Intents/INTemporalEventTrigger.h>
-#import <Intents/INDateSearchType.h>
-#import <Intents/INLocationSearchType.h>
-#import <Intents/INNoteContentType.h>
-#import <Intents/INNotebookItemType.h>
 #import <Intents/INImageNoteContent.h>
-#import <Intents/INSortType.h>
 
-#import <Intents/INDateSearchTypeResolutionResult.h>
-#import <Intents/INLocationSearchTypeResolutionResult.h>
-#import <Intents/INNoteResolutionResult.h>
-#import <Intents/INNoteContentResolutionResult.h>
-#import <Intents/INNoteContentTypeResolutionResult.h>
-#import <Intents/INNotebookItemTypeResolutionResult.h>
-#import <Intents/INTaskResolutionResult.h>
-#import <Intents/INTaskListResolutionResult.h>
-#import <Intents/INTaskStatusResolutionResult.h>
-#import <Intents/INSpatialEventTriggerResolutionResult.h>
-#import <Intents/INTemporalEventTriggerResolutionResult.h>
+// Shortcuts
+#import <Intents/INRelevantShortcut.h>
+#import <Intents/INRelevantShortcutStore.h>
+#import <Intents/INShortcut.h>
+#import <Intents/INVoiceShortcut.h>
+#import <Intents/INVoiceShortcutCenter.h>
 
 // Deprecated
 #import <Intents/INPerson_Deprecated.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/IntentsDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/IntentsDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/IntentsDefines.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/IntentsDefines.h	2018-05-31 01:40:34.000000000 -0700
@@ -7,8 +7,10 @@
 
 #import <Availability.h>
 
+#ifndef INTENTS_EXTERN
 #ifdef __cplusplus
 #define INTENTS_EXTERN extern "C" __attribute__((visibility ("default")))
 #else
 #define INTENTS_EXTERN extern __attribute__((visibility ("default")))
 #endif
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2018-05-31 01:39:49.000000000 -0700
@@ -0,0 +1,102 @@
+//
+//  Intents_Generated.h
+//  Intents
+//
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INAccountType.h>
+#import <Intents/INAccountTypeResolutionResult.h>
+#import <Intents/INAmountType.h>
+#import <Intents/INBalanceType.h>
+#import <Intents/INBalanceTypeResolutionResult.h>
+#import <Intents/INBillDetails.h>
+#import <Intents/INBillPayee.h>
+#import <Intents/INBillPayeeResolutionResult.h>
+#import <Intents/INBillType.h>
+#import <Intents/INBillTypeResolutionResult.h>
+#import <Intents/INCallCapability.h>
+#import <Intents/INCallCapabilityOptions.h>
+#import <Intents/INCallDestinationType.h>
+#import <Intents/INCallDestinationTypeResolutionResult.h>
+#import <Intents/INCallRecord.h>
+#import <Intents/INCallRecordType.h>
+#import <Intents/INCallRecordTypeOptions.h>
+#import <Intents/INCallRecordTypeOptionsResolutionResult.h>
+#import <Intents/INCallRecordTypeResolutionResult.h>
+#import <Intents/INCarAirCirculationMode.h>
+#import <Intents/INCarAirCirculationModeResolutionResult.h>
+#import <Intents/INCarAudioSource.h>
+#import <Intents/INCarAudioSourceResolutionResult.h>
+#import <Intents/INCarDefroster.h>
+#import <Intents/INCarDefrosterResolutionResult.h>
+#import <Intents/INCarSeat.h>
+#import <Intents/INCarSeatResolutionResult.h>
+#import <Intents/INCarSignalOptions.h>
+#import <Intents/INCarSignalOptionsResolutionResult.h>
+#import <Intents/INCurrencyAmountResolutionResult.h>
+#import <Intents/INDateSearchType.h>
+#import <Intents/INDateSearchTypeResolutionResult.h>
+#import <Intents/INLocationSearchType.h>
+#import <Intents/INLocationSearchTypeResolutionResult.h>
+#import <Intents/INMediaItem.h>
+#import <Intents/INMediaItemType.h>
+#import <Intents/INMessageAttribute.h>
+#import <Intents/INMessageAttributeOptions.h>
+#import <Intents/INMessageAttributeOptionsResolutionResult.h>
+#import <Intents/INMessageAttributeResolutionResult.h>
+#import <Intents/INNote.h>
+#import <Intents/INNoteContentResolutionResult.h>
+#import <Intents/INNoteContentType.h>
+#import <Intents/INNoteContentTypeResolutionResult.h>
+#import <Intents/INNoteResolutionResult.h>
+#import <Intents/INNotebookItemType.h>
+#import <Intents/INNotebookItemTypeResolutionResult.h>
+#import <Intents/INObject.h>
+#import <Intents/INPaymentAccount.h>
+#import <Intents/INPaymentAccountResolutionResult.h>
+#import <Intents/INPaymentAmount.h>
+#import <Intents/INPaymentAmountResolutionResult.h>
+#import <Intents/INPaymentMethod.h>
+#import <Intents/INPaymentMethodType.h>
+#import <Intents/INPaymentRecord.h>
+#import <Intents/INPaymentStatus.h>
+#import <Intents/INPaymentStatusResolutionResult.h>
+#import <Intents/INPersonHandleLabel.h>
+#import <Intents/INPersonRelationship.h>
+#import <Intents/INPhotoAttributeOptions.h>
+#import <Intents/INPlaybackRepeatMode.h>
+#import <Intents/INRadioType.h>
+#import <Intents/INRadioTypeResolutionResult.h>
+#import <Intents/INRecurrenceFrequency.h>
+#import <Intents/INRelativeReference.h>
+#import <Intents/INRelativeReferenceResolutionResult.h>
+#import <Intents/INRelativeSetting.h>
+#import <Intents/INRelativeSettingResolutionResult.h>
+#import <Intents/INRequestPaymentCurrencyAmountResolutionResult.h>
+#import <Intents/INRequestPaymentPayerResolutionResult.h>
+#import <Intents/INRideFeedbackTypeOptions.h>
+#import <Intents/INRidePhase.h>
+#import <Intents/INSendMessageRecipientResolutionResult.h>
+#import <Intents/INSendPaymentCurrencyAmountResolutionResult.h>
+#import <Intents/INSendPaymentPayeeResolutionResult.h>
+#import <Intents/INSortType.h>
+#import <Intents/INSpatialEvent.h>
+#import <Intents/INSpatialEventTrigger.h>
+#import <Intents/INSpatialEventTriggerResolutionResult.h>
+#import <Intents/INTask.h>
+#import <Intents/INTaskList.h>
+#import <Intents/INTaskListResolutionResult.h>
+#import <Intents/INTaskResolutionResult.h>
+#import <Intents/INTaskStatus.h>
+#import <Intents/INTaskStatusResolutionResult.h>
+#import <Intents/INTaskType.h>
+#import <Intents/INTemporalEventTrigger.h>
+#import <Intents/INTemporalEventTriggerResolutionResult.h>
+#import <Intents/INVisualCodeType.h>
+#import <Intents/INVisualCodeTypeResolutionResult.h>
+#import <Intents/INWorkoutGoalUnitType.h>
+#import <Intents/INWorkoutGoalUnitTypeResolutionResult.h>
+#import <Intents/INWorkoutLocationType.h>
+#import <Intents/INWorkoutLocationTypeResolutionResult.h>
+#import <Intents/INWorkoutNameIdentifier.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSString+Intents.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSString+Intents.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSString+Intents.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSString+Intents.h	2018-05-31 01:40:34.000000000 -0700
@@ -0,0 +1,26 @@
+//
+//  NSString+Intents.h
+//  Intents
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14))
+@interface NSString (Intents)
+
+// Reads the string from the Localizable.strings file in the main app's bundle
++ (NSString *)deferredLocalizedIntentsStringWithFormat:(NSString *)format, ... NS_FORMAT_FUNCTION(1,2);
+
+// Reads the string from the provided table file in the main app's bundle
++ (NSString *)deferredLocalizedIntentsStringWithFormat:(NSString *)format fromTable:(nullable NSString *)table, ... NS_FORMAT_FUNCTION(1,3);
+
+// Reads the string from the provided table file in the main app's bundle
++ (NSString *)deferredLocalizedIntentsStringWithFormat:(NSString *)format fromTable:(nullable NSString *)table arguments:(va_list)arguments NS_FORMAT_FUNCTION(1,0) NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h	2018-04-27 19:30:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h	2018-05-31 01:40:34.000000000 -0700
@@ -15,6 +15,9 @@
 
 @property (readonly, nullable, NS_NONATOMIC_IOSONLY) INInteraction *interaction API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2));
 
+// A human-understandable string that can be used to suggest a voice shortcut phrase to the user
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *suggestedInvocationPhrase API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
+
 @end
 
 NS_ASSUME_NONNULL_END

```